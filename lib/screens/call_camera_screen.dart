import 'dart:async';
import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

enum ActiveCallMode { audio, video, cameraOnly }

class CapturedMediaResult {
  const CapturedMediaResult({required this.file, required this.isVideo});
  final XFile file;
  final bool isVideo;
}

class CallAndCameraScreen extends StatefulWidget {
  const CallAndCameraScreen({
    super.key,
    this.contactName = 'Meron Alemu',
    this.contactHandle = '@meron_addis',
    this.initialMode = ActiveCallMode.video,
    this.codecLabel = 'Opus (HD)',
    this.returnCaptureToCaller = false,
  });

  final String contactName;
  final String contactHandle;
  final ActiveCallMode initialMode;
  final String codecLabel;
  final bool returnCaptureToCaller;

  static Future<CapturedMediaResult?> open(
    BuildContext context, {
    String contactName = 'Meron Alemu',
    String contactHandle = '@meron_addis',
    ActiveCallMode mode = ActiveCallMode.video,
    String codecLabel = 'Opus (HD)',
    bool returnCaptureToCaller = false,
  }) {
    return Navigator.of(context).push<CapturedMediaResult>(
      MaterialPageRoute<CapturedMediaResult>(
        builder: (_) => CallAndCameraScreen(
          contactName: contactName,
          contactHandle: contactHandle,
          initialMode: mode,
          codecLabel: codecLabel,
          returnCaptureToCaller: returnCaptureToCaller,
        ),
      ),
    );
  }

  @override
  State<CallAndCameraScreen> createState() => _CallAndCameraScreenState();
}

class _CallAndCameraScreenState extends State<CallAndCameraScreen> {
  CapturedMediaResult? _pendingCapture;
  static const Color _bgDark = Color(0xFF160B1B);
  static const Color _cardDark = Color(0xFF24132C);
  static const Color _gold = Color(0xFFE5C158);

  late ActiveCallMode _mode;
  bool _micMuted = false;
  bool _speakerOn = true;
  late bool _cameraOn;
  bool _flashOn = false;
  bool _connected = false;
  int _seconds = 0;
  bool _recordingClip = false;
  Timer? _timer;

  // WhatsApp-style PiP state: false = Remote on main stage + Local in PiP; true = swapped
  bool _localExpandedOnMainStage = false;
  bool _pipTopRight = true;

  List<CameraDescription> _cameras = const [];
  int _cameraIndex = 0;
  CameraController? _camController;
  bool _camInitializing = false;
  String? _camError;
  String? _lastThumbPath;

  @override
  void initState() {
    super.initState();
    _mode = widget.initialMode;
    _cameraOn = _mode != ActiveCallMode.audio;

    if (_cameraOn) {
      _initHardwareCamera();
    }

    if (_mode == ActiveCallMode.cameraOnly) {
      _connected = true;
    } else {
      Future<void>.delayed(const Duration(milliseconds: 800), () {
        if (!mounted) return;
        setState(() => _connected = true);
        _startTimer();
      });
    }
  }

  Future<void> _initHardwareCamera({int? index}) async {
    if (_camInitializing) return;
    setState(() {
      _camInitializing = true;
      _camError = null;
    });

    try {
      if (_cameras.isEmpty) {
        _cameras = await availableCameras();
      }
      if (_cameras.isEmpty) {
        if (mounted) {
          setState(() {
            _camError = 'No physical webcam detected on this device';
            _camInitializing = false;
          });
        }
        return;
      }

      _cameraIndex = (index ?? _cameraIndex) % _cameras.length;
      final prev = _camController;
      _camController = null;
      await prev?.dispose();

      final controller = CameraController(
        _cameras[_cameraIndex],
        ResolutionPreset.high,
        enableAudio: false,
      );
      await controller.initialize();
      if (!mounted) {
        await controller.dispose();
        return;
      }
      setState(() {
        _camController = controller;
        _camInitializing = false;
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _camError = 'Camera unavailable: $e';
          _camInitializing = false;
        });
      }
    }
  }

  Future<void> _switchCamera() async {
    if (_cameras.length <= 1) {
      await _initHardwareCamera(index: 0);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _cameras.isEmpty
                ? 'No hardware camera found'
                : 'Only 1 camera detected (${_cameras.first.name})',
          ),
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }
    await _initHardwareCamera(index: (_cameraIndex + 1) % _cameras.length);
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _seconds++);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _camController?.dispose();
    super.dispose();
  }

  String _formatDuration(int total) {
    final m = (total ~/ 60).toString().padLeft(2, '0');
    final s = (total % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  String _contactInitials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  Future<void> _takeSnapshot() async {
    final ctrl = _camController;
    if (ctrl == null || !ctrl.value.isInitialized) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_camError ?? 'Waiting for webcam initialization...'),
        ),
      );
      return;
    }
    try {
      final file = await ctrl.takePicture();
      if (!mounted) return;
      setState(() => _lastThumbPath = file.path);
      if (widget.returnCaptureToCaller) {
        setState(
          () => _pendingCapture = CapturedMediaResult(file: file, isVideo: false),
        );
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Saved photo: ${file.path}'),
          duration: const Duration(seconds: 2),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Photo capture failed: $e')),
      );
    }
  }

  Future<void> _toggleVideoRecording() async {
    final ctrl = _camController;
    if (ctrl == null || !ctrl.value.isInitialized) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_camError ?? 'Waiting for webcam initialization...'),
        ),
      );
      return;
    }
    try {
      if (!_recordingClip) {
        await ctrl.startVideoRecording();
        if (mounted) setState(() => _recordingClip = true);
      } else {
        final file = await ctrl.stopVideoRecording();
        if (!mounted) return;
        setState(() => _recordingClip = false);
        if (widget.returnCaptureToCaller) {
          setState(
            () => _pendingCapture = CapturedMediaResult(file: file, isVideo: true),
          );
          return;
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Saved video: ${file.path}'),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _recordingClip = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Video recording error: $e')),
      );
    }
  }

  /// Renders the live hardware camera feed scaled with BoxFit.cover so there are no black bars.
  Widget _buildCoverCameraPreview({double borderRadius = 0, bool compact = false}) {
    final ctrl = _camController;
    if (_camInitializing) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: compact ? 22 : 34,
              height: compact ? 22 : 34,
              child: const CircularProgressIndicator(color: _gold, strokeWidth: 2.4),
            ),
            if (!compact) ...[
              const SizedBox(height: 12),
              const Text(
                'Opening webcam...',
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ],
        ),
      );
    }

    if (ctrl != null && ctrl.value.isInitialized) {
      final previewSize = ctrl.value.previewSize;
      // CameraPreview on desktop/mobile reports landscape dimensions; compute clean cover box.
      final double w = previewSize?.width ?? 1280;
      final double h = previewSize?.height ?? 720;

      return ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SizedBox(
              width: constraints.maxWidth,
              height: constraints.maxHeight,
              child: FittedBox(
                fit: BoxFit.cover,
                clipBehavior: Clip.hardEdge,
                child: SizedBox(
                  width: w,
                  height: h,
                  child: CameraPreview(ctrl),
                ),
              ),
            );
          },
        ),
      );
    }

    return Center(
      child: Padding(
        padding: EdgeInsets.all(compact ? 8 : 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.videocam_off, color: _gold, size: compact ? 26 : 48),
            if (!compact) ...[
              const SizedBox(height: 10),
              Text(
                _camError ?? 'Camera is turned off',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () => _initHardwareCamera(),
                icon: const Icon(Icons.refresh, color: _gold),
                label: const Text(
                  'Retry Webcam',
                  style: TextStyle(color: _gold),
                ),
              ),
            ] else ...[
              const SizedBox(height: 4),
              const Text(
                'You (Off)',
                style: TextStyle(color: Colors.white70, fontSize: 11),
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// Remote participant stage (WhatsApp full-screen peer canvas, or compact PiP when swapped).
  Widget _buildRemoteParticipantView({bool compact = false}) {
    final initials = _contactInitials(widget.contactName);

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF2B1636),
            Color(0xFF1A0D22),
            Color(0xFF110816),
          ],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Subtle ambient glow behind remote avatar
          Center(
            child: Container(
              width: compact ? 74 : 210,
              height: compact ? 74 : 210,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    _gold.withValues(alpha: 0.18),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.all(compact ? 2.5 : 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: _gold.withValues(alpha: 0.75),
                      width: compact ? 1.5 : 2.2,
                    ),
                  ),
                  child: CircleAvatar(
                    radius: compact ? 24 : 54,
                    backgroundColor: _cardDark,
                    child: Text(
                      initials,
                      style: TextStyle(
                        color: _gold,
                        fontSize: compact ? 16 : 34,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: compact ? 6 : 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    widget.contactName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: compact ? 12 : 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (!compact) ...[
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.28),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white12),
                    ),
                    child: Text(
                      _connected
                          ? (_cameraOn
                              ? '${widget.contactHandle} • Waiting for remote video...'
                              : '${widget.contactHandle} • Voice call active')
                          : 'Ringing ${widget.contactHandle}...',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// WhatsApp-style Video/Voice Call Body with Full-Bleed Main Stage + Floating Local PiP Card
  Widget _buildWhatsAppCallBody() {
    final bool showLocalInMain = _cameraOn && _localExpandedOnMainStage;

    return Stack(
      fit: StackFit.expand,
      children: [
        // 1. FULL-BLEED MAIN STAGE (Remote peer by default; tappable PiP swaps them)
        Positioned.fill(
          child: showLocalInMain
              ? _buildCoverCameraPreview()
              : _buildRemoteParticipantView(compact: false),
        ),

        // 2. TOP WHATSAPP GRADIENT OVERLAY (Contact name, encrypted badge, timer, back button)
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Container(
            padding: EdgeInsets.fromLTRB(
              8,
              MediaQuery.of(context).padding.top + 8,
              14,
              18,
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.72),
                  Colors.transparent,
                ],
              ),
            ),
            child: Row(
              children: [
                IconButton(
                  tooltip: 'Back',
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.lock, size: 12, color: Colors.white60),
                          const SizedBox(width: 4),
                          Text(
                            'End-to-end encrypted • ${widget.codecLabel}',
                            style: const TextStyle(
                              color: Colors.white60,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        widget.contactName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        _connected ? _formatDuration(_seconds) : 'Calling...',
                        style: const TextStyle(
                          color: _gold,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 40), // balances leading back button so title is centered
              ],
            ),
          ),
        ),

        // 3. FLOATING PICTURE-IN-PICTURE (PiP) PREVIEW CARD FOR YOUR OWN CAMERA
        if (_cameraOn)
          AnimatedPositioned(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            top: _pipTopRight ? 88 : null,
            bottom: _pipTopRight ? null : 112,
            right: 16,
            width: 118,
            height: 168,
            child: GestureDetector(
              onTap: () {
                // Tap PiP to swap local & remote views just like WhatsApp
                setState(() {
                  _localExpandedOnMainStage = !_localExpandedOnMainStage;
                });
              },
              onVerticalDragEnd: (details) {
                // Swipe PiP up or down to dock top-right or bottom-right
                final vy = details.primaryVelocity ?? 0;
                if (vy > 150 && _pipTopRight) {
                  setState(() => _pipTopRight = false);
                } else if (vy < -150 && !_pipTopRight) {
                  setState(() => _pipTopRight = true);
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  color: _cardDark,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: _gold.withValues(alpha: 0.85),
                    width: 1.6,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.5),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16.4),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      showLocalInMain
                          ? _buildRemoteParticipantView(compact: true)
                          : _buildCoverCameraPreview(compact: true),
                      // Subtle bottom label + quick swap hint
                      Positioned(
                        left: 8,
                        right: 8,
                        bottom: 6,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.55),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.swap_horiz,
                                color: Colors.white70,
                                size: 12,
                              ),
                              const SizedBox(width: 3),
                              Flexible(
                                child: Text(
                                  showLocalInMain ? widget.contactName : 'You',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

        // 4. FLOATING WHATSAPP-STYLE BOTTOM CALL CONTROLS PILL
        Positioned(
          left: 16,
          right: 16,
          bottom: 22,
          child: Material(
            color: _cardDark.withValues(alpha: 0.92),
            borderRadius: BorderRadius.circular(32),
            elevation: 8,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: _buildCallControls(),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final isCameraOnly = _mode == ActiveCallMode.cameraOnly;

    // WhatsApp-style full-bleed screen for Video & Voice Calls
    if (!isCameraOnly) {
      return Scaffold(
        backgroundColor: _bgDark,
        body: _buildWhatsAppCallBody(),
      );
    }

    // Dedicated Live Camera capture mode (Take Photo / Record Video Clip)
    return Scaffold(
      backgroundColor: _bgDark,
      appBar: AppBar(
        backgroundColor: _cardDark,
        foregroundColor: Colors.white,
        title: const Text(
          'Live Camera',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: _bgDark,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _gold.withValues(alpha: 0.6)),
            ),
            child: Text(
              _recordingClip ? 'REC LIVE' : 'WEBCAM LIVE',
              style: TextStyle(
                color: _recordingClip ? Colors.redAccent : _gold,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            margin: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: _cardDark,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: _gold.withValues(alpha: 0.6),
                width: 1.4,
              ),
            ),
            child: _buildCoverCameraPreview(borderRadius: 20),
          ),

          if (_lastThumbPath != null && File(_lastThumbPath!).existsSync())
            Positioned(
              left: 28,
              bottom: 104,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    border: Border.all(color: _gold, width: 2),
                  ),
                  child: Image.file(
                    File(_lastThumbPath!),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

          Positioned(
            left: 16,
            right: 16,
            bottom: 22,
            child: Material(
              color: _cardDark.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(24),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                child: _buildCameraControls(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCameraControls() {
    if (_pendingCapture != null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(color: Colors.white54),
            ),
            onPressed: () => setState(() => _pendingCapture = null),
            icon: const Icon(Icons.refresh, size: 18),
            label: const Text('Retake'),
          ),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: _gold,
              foregroundColor: Colors.black,
            ),
            onPressed: () => Navigator.of(context).pop(_pendingCapture),
            icon: const Icon(Icons.send, size: 18),
            label: const Text('Send'),
          ),
        ],
      );
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        IconButton(
          tooltip: 'Toggle flash',
          icon: Icon(
            _flashOn ? Icons.flash_on : Icons.flash_off,
            color: _flashOn ? _gold : Colors.white70,
          ),
          onPressed: () => setState(() => _flashOn = !_flashOn),
        ),
        FloatingActionButton(
          heroTag: 'shutter_btn',
          backgroundColor: _gold,
          foregroundColor: _cardDark,
          onPressed: _takeSnapshot,
          child: const Icon(Icons.camera_alt, size: 28),
        ),
        IconButton(
          tooltip: _recordingClip ? 'Stop recording' : 'Record video clip',
          icon: Icon(
            _recordingClip ? Icons.stop_circle : Icons.fiber_manual_record,
            color: _recordingClip ? Colors.redAccent : Colors.white,
            size: 32,
          ),
          onPressed: _toggleVideoRecording,
        ),
        IconButton(
          tooltip: 'Switch camera',
          icon: const Icon(Icons.cameraswitch, color: _gold),
          onPressed: _switchCamera,
        ),
        IconButton(
          tooltip: 'Close camera',
          icon: const Icon(Icons.close, color: Colors.white70),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }

  Widget _buildCallControls() {
    Widget circleBtn({
      required String tooltip,
      required IconData icon,
      required VoidCallback? onPressed,
      Color bg = const Color(0xFF352040),
      Color fg = Colors.white,
    }) {
      return Tooltip(
        message: tooltip,
        child: InkWell(
          onTap: onPressed,
          customBorder: const CircleBorder(),
          child: Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: bg,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: fg, size: 22),
          ),
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        if (_cameraOn)
            circleBtn(
          tooltip: 'Switch camera',
          icon: Icons.cameraswitch,
          bg: _cameraOn ? const Color(0xFF352040) : Colors.white10,
          fg: _cameraOn ? Colors.white : Colors.white38,
          onPressed: _cameraOn ? _switchCamera : null,
        ),
        circleBtn(
          tooltip: _cameraOn ? 'Turn camera off' : 'Turn camera on',
          icon: _cameraOn ? Icons.videocam : Icons.videocam_off,
          bg: _cameraOn ? const Color(0xFF352040) : Colors.white24,
          fg: _cameraOn ? _gold : Colors.white,
          onPressed: () async {
            if (_cameraOn) {
              final prev = _camController;
              setState(() {
                _cameraOn = false;
                _localExpandedOnMainStage = false;
                _camController = null;
                _mode = ActiveCallMode.audio;
              });
              await prev?.dispose();
            } else {
              setState(() {
                _cameraOn = true;
                _mode = ActiveCallMode.video;
              });
              await _initHardwareCamera();
            }
          },
        ),
        circleBtn(
          tooltip: _speakerOn ? 'Loudspeaker on (tap for earpiece)' : 'Earpiece mode (tap for loudspeaker)',
          icon: _speakerOn ? Icons.volume_up : Icons.phone_in_talk,
          bg: _speakerOn ? _gold.withValues(alpha: 0.22) : const Color(0xFF352040),
          fg: _speakerOn ? _gold : Colors.white70,
          onPressed: () => setState(() => _speakerOn = !_speakerOn),
        ),
        circleBtn(
          tooltip: _micMuted ? 'Unmute mic' : 'Mute mic',
          icon: _micMuted ? Icons.mic_off : Icons.mic,
          bg: _micMuted ? Colors.white : const Color(0xFF352040),
          fg: _micMuted ? Colors.black : Colors.white,
          onPressed: () => setState(() => _micMuted = !_micMuted),
        ),
        circleBtn(
          tooltip: 'End call',
          icon: Icons.call_end,
          bg: Colors.redAccent,
          fg: Colors.white,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}