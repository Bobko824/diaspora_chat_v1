import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class VoiceNoteResult {
  const VoiceNoteResult({required this.durationSec, this.filePath});
  final int durationSec;
  final String? filePath;
}

class HabeshaVoiceRecorderSheet extends StatefulWidget {
  const HabeshaVoiceRecorderSheet({super.key});

  @override
  State<HabeshaVoiceRecorderSheet> createState() =>
      _HabeshaVoiceRecorderSheetState();
}

class _HabeshaVoiceRecorderSheetState extends State<HabeshaVoiceRecorderSheet> {
  static const Color _bgPlum = Color(0xFF1A0B1E);
  static const Color _surfacePlum = Color(0xFF28122E);
  static const Color _champagneGold = Color(0xFFE6C27A);
  static const int _barCount = 28;

  final AudioRecorder _recorder = AudioRecorder();
  final AudioPlayer _player = AudioPlayer();

  StreamSubscription<Amplitude>? _ampSub;
  StreamSubscription<PlayerState>? _playerStateSub;
  StreamSubscription<Duration>? _positionSub;
  StreamSubscription<Duration>? _durationSub;
  Timer? _clockTimer;

  final List<double> _bars = List<double>.filled(_barCount, 0.0, growable: true);
  bool _isRecording = false;
  bool _isReviewing = false;
  bool _isPlaying = false;
  int _elapsedSec = 0;
  Duration _playPosition = Duration.zero;
  Duration _playDuration = Duration.zero;
  String? _filePath;
  String? _statusNote;

  @override
  void initState() {
    super.initState();
    _playerStateSub = _player.onPlayerStateChanged.listen((state) {
      if (!mounted) return;
      setState(() {
        _isPlaying = state == PlayerState.playing;
        if (state == PlayerState.completed) {
          _playPosition = Duration.zero;
        }
      });
    });
    _positionSub = _player.onPositionChanged.listen((pos) {
      if (mounted) setState(() => _playPosition = pos);
    });
    _durationSub = _player.onDurationChanged.listen((dur) {
      if (mounted) setState(() => _playDuration = dur);
    });
    _startRecording();
  }

  Future<void> _startRecording() async {
    try {
      await _player.stop();
      final allowed = await _recorder.hasPermission();
      if (!allowed) {
        if (!mounted) return;
        setState(() => _statusNote = 'Microphone permission denied');
        return;
      }

      final dir = await getTemporaryDirectory();
      final path =
          '${dir.path}${Platform.pathSeparator}voice_${DateTime.now().millisecondsSinceEpoch}.wav';
      _filePath = path;

      await _recorder.start(
        const RecordConfig(encoder: AudioEncoder.wav),
        path: path,
      );

      if (!mounted) return;
      setState(() {
        _isRecording = true;
        _isReviewing = false;
        _isPlaying = false;
        _elapsedSec = 0;
        _playPosition = Duration.zero;
        _playDuration = Duration.zero;
        _statusNote = null;
        for (var i = 0; i < _bars.length; i++) {
          _bars[i] = 0.0;
        }
      });

      _clockTimer?.cancel();
      _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (mounted && _isRecording) {
          setState(() => _elapsedSec += 1);
        }
      });

      await _ampSub?.cancel();
      _ampSub = _recorder
          .onAmplitudeChanged(const Duration(milliseconds: 65))
          .listen((amp) {
        if (!mounted || !_isRecording) return;
        final db = amp.current;
        double level = 0.0;
        if (db.isFinite && db > -38.0) {
          level = ((db + 38.0) / 30.0).clamp(0.0, 1.0);
          level = math.pow(level, 0.85).toDouble();
        }
        setState(() {
          _bars.removeAt(0);
          _bars.add(level);
        });
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _statusNote = 'Could not access microphone');
    }
  }

  Future<void> _stopToReview() async {
    if (!_isRecording) return;
    _clockTimer?.cancel();
    await _ampSub?.cancel();
    try {
      final saved = await _recorder.stop();
      if (saved != null && saved.isNotEmpty) {
        _filePath = saved;
      }
    } catch (_) {}
    if (!mounted) return;
    setState(() {
      _isRecording = false;
      _isReviewing = true;
      _playDuration = Duration(seconds: _elapsedSec < 1 ? 1 : _elapsedSec);
    });
  }

  Future<void> _togglePlayback() async {
    if (_filePath == null) return;
    try {
      if (_isPlaying) {
        await _player.pause();
      } else {
        await _player.play(DeviceFileSource(_filePath!));
      }
    } catch (_) {
      if (!mounted) return;
      setState(() => _statusNote = 'Could not play recording');
    }
  }

  Future<void> _deleteAndClose() async {
    _clockTimer?.cancel();
    await _ampSub?.cancel();
    await _player.stop();
    try {
      if (_isRecording) {
        await _recorder.cancel();
      } else if (_filePath != null) {
        final f = File(_filePath!);
        if (f.existsSync()) f.deleteSync();
      }
    } catch (_) {}
    if (mounted) Navigator.of(context).pop(null);
  }

  Future<void> _sendAndClose() async {
    _clockTimer?.cancel();
    await _ampSub?.cancel();
    await _player.stop();
    String? savedPath = _filePath;
    if (_isRecording) {
      try {
        savedPath = await _recorder.stop() ?? _filePath;
      } catch (_) {}
    }
    final secs = _elapsedSec < 1 ? 1 : _elapsedSec;
    if (mounted) {
      Navigator.of(context).pop(
        VoiceNoteResult(durationSec: secs, filePath: savedPath),
      );
    }
  }

  @override
  void dispose() {
    _clockTimer?.cancel();
    _ampSub?.cancel();
    _playerStateSub?.cancel();
    _positionSub?.cancel();
    _durationSub?.cancel();
    _player.dispose();
    _recorder.dispose();
    super.dispose();
  }

  String _formatTime(int totalSec) {
    final m = totalSec ~/ 60;
    final s = (totalSec % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final totalMs = _playDuration.inMilliseconds > 0
        ? _playDuration.inMilliseconds
        : (_elapsedSec * 1000).clamp(1000, 3600000);
    final progress = (_playPosition.inMilliseconds / totalMs).clamp(0.0, 1.0);

    return SafeArea(
      child: Container(
        margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
        decoration: BoxDecoration(
          color: _surfacePlum,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: _champagneGold.withValues(alpha: 0.3),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Timer & status row
            Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _isRecording ? Colors.redAccent : _champagneGold,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  _isReviewing && _isPlaying
                      ? _formatTime(_playPosition.inSeconds)
                      : _formatTime(_elapsedSec),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Text(
                  _statusNote ??
                      (_isRecording
                          ? 'Listening... speak now'
                          : (_isPlaying ? 'Playing preview...' : 'Tap play to listen')),
                  style: TextStyle(
                    color: _statusNote != null
                        ? Colors.redAccent
                        : Colors.white60,
                    fontSize: 12.5,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Live waveform while recording OR playback bar while reviewing
            if (_isReviewing)
              Container(
                height: 54,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: _bgPlum,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: _togglePlayback,
                      icon: Icon(
                        _isPlaying
                            ? Icons.pause_circle_filled
                            : Icons.play_circle_fill,
                        color: _champagneGold,
                        size: 34,
                      ),
                    ),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 6,
                          backgroundColor: Colors.white12,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            _champagneGold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      _formatTime(_elapsedSec),
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              )
            else
              Container(
                height: 54,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: _bgPlum,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: _bars.map((level) {
                    final barHeight = 3.0 + (level * 38.0);
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 65),
                      curve: Curves.easeOut,
                      width: 4,
                      height: barHeight,
                      decoration: BoxDecoration(
                        color: level > 0.05
                            ? _champagneGold
                            : _champagneGold.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    );
                  }).toList(),
                ),
              ),
            const SizedBox(height: 18),

            // WhatsApp-style controls: Delete | Stop/Listen or Re-record | Send
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  tooltip: 'Delete',
                  onPressed: _deleteAndClose,
                  icon: const Icon(
                    Icons.delete_outline,
                    color: Colors.redAccent,
                    size: 28,
                  ),
                ),
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: _champagneGold,
                    side: BorderSide(
                      color: _champagneGold.withValues(alpha: 0.55),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                  ),
                  onPressed: _isRecording ? _stopToReview : _startRecording,
                  icon: Icon(
                    _isRecording ? Icons.stop_rounded : Icons.mic,
                    size: 20,
                  ),
                  label: Text(
                    _isRecording ? 'Stop & Listen' : 'Re-record',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _champagneGold,
                    foregroundColor: _bgPlum,
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(14),
                  ),
                  onPressed: _sendAndClose,
                  child: const Icon(Icons.send, size: 22),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class HabeshaVoiceNoteBubble extends StatefulWidget {
  const HabeshaVoiceNoteBubble({
    super.key,
    required this.durationSec,
    required this.textColor,
    this.filePath,
  });

  final int durationSec;
  final Color textColor;
  final String? filePath;

  @override
  State<HabeshaVoiceNoteBubble> createState() => _HabeshaVoiceNoteBubbleState();
}

class _HabeshaVoiceNoteBubbleState extends State<HabeshaVoiceNoteBubble> {
  final AudioPlayer _player = AudioPlayer();
  StreamSubscription<PlayerState>? _stateSub;
  StreamSubscription<Duration>? _posSub;
  StreamSubscription<Duration>? _durSub;

  bool _isPlaying = false;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;

  @override
  void initState() {
    super.initState();
    _duration = Duration(seconds: widget.durationSec < 1 ? 1 : widget.durationSec);
    _stateSub = _player.onPlayerStateChanged.listen((state) {
      if (!mounted) return;
      setState(() {
        _isPlaying = state == PlayerState.playing;
        if (state == PlayerState.completed) {
          _position = Duration.zero;
        }
      });
    });
    _posSub = _player.onPositionChanged.listen((pos) {
      if (mounted) setState(() => _position = pos);
    });
    _durSub = _player.onDurationChanged.listen((dur) {
      if (mounted && dur.inMilliseconds > 0) {
        setState(() => _duration = dur);
      }
    });
  }

  Future<void> _togglePlay() async {
    final path = widget.filePath;
    if (path == null || path.isEmpty || !File(path).existsSync()) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Audio file not available for this voice note')),
      );
      return;
    }
    try {
      if (_isPlaying) {
        await _player.pause();
      } else {
        await _player.play(DeviceFileSource(path));
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not play voice note')),
      );
    }
  }

  @override
  void dispose() {
    _stateSub?.cancel();
    _posSub?.cancel();
    _durSub?.cancel();
    _player.dispose();
    super.dispose();
  }

  String _fmt(int sec) {
    final m = sec ~/ 60;
    final s = (sec % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final totalMs = _duration.inMilliseconds > 0 ? _duration.inMilliseconds : 1000;
    final progress = (_position.inMilliseconds / totalMs).clamp(0.0, 1.0);
    final label = _isPlaying
        ? _fmt(_position.inSeconds)
        : _fmt(widget.durationSec < 1 ? 1 : widget.durationSec);

    return SizedBox(
      width: 210,
      child: Row(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: _togglePlay,
            child: Padding(
              padding: const EdgeInsets.all(2),
              child: Icon(
                _isPlaying ? Icons.pause_circle_filled : Icons.play_circle_fill,
                color: widget.textColor,
                size: 32,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 4,
                    backgroundColor: widget.textColor.withValues(alpha: 0.25),
                    valueColor: AlwaysStoppedAnimation<Color>(widget.textColor),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: TextStyle(
                    color: widget.textColor.withValues(alpha: 0.85),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
