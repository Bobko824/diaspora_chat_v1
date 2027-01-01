import 'call_camera_screen.dart';
import 'dart:io';
import '../services/settings_store.dart';
import '../copy/app_copy.dart';
import 'package:flutter/material.dart';

class MyProfileScreen extends StatefulWidget {
  const MyProfileScreen({
    super.key,
    required this.displayName,
    required this.bio,
    required this.username,
    required this.phone,
    this.avatarAsset,
    required this.onSaveProfile,
  });

  final String displayName;
  final String bio;
  final String username;
  final String phone;
  final String? avatarAsset;
  final void Function({
    required String name,
    required String bio,
    required String username,
    required String phone,
  }) onSaveProfile;

  @override
  State<MyProfileScreen> createState() => _MyProfileScreenState();
}

class _MyProfileScreenState extends State<MyProfileScreen> {
  Color _accent = const Color(0xFFE5C158);
  String? _capturedPhotoPath;
  bool _sendHdMedia = true;
  bool _autoChat = true;
  bool _showAccountPrompt = true;
  String _selectedLanguage = 'English';

  late String _name = widget.displayName;
  late String _bio = widget.bio;
  late String _username = widget.username;
  late String _phone = widget.phone;

  void _openQrSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF1B1024),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.qr_code_2, size: 140, color: Color(0xFFF3D999)),
            const SizedBox(height: 12),
            const Text(
              'Link Desktop / Share QR',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            Text(
              'Scan from Habesha Gold Web/Desktop after connecting backend session auth.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white.withValues(alpha: 0.7)),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'qr_copied', 'QR share payload copied.'))),
                );
              },
              icon: const Icon(Icons.share),
              label: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'share_qr', 'Share QR')),
            ),
          ],
        ),
      ),
    );
  }

  void _openPhotoPickerSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF1B1024),
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo_camera),
                title: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'take_photo', 'Take photo')),
                onTap: () async {
                  Navigator.pop(context);
                  final res = await CallAndCameraScreen.open(
                    context,
                    contactName: _name,
                    contactHandle: 'My Profile',
                    mode: ActiveCallMode.cameraOnly,
                    returnCaptureToCaller: true,
                  );
                  if (res != null && mounted) {
                    setState(() => _capturedPhotoPath = res.file.path);
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'choose_from_gallery', 'Choose from gallery')),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Wire image_picker gallery here.')),
                  );
                },
              ),
              SwitchListTile(
                title: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'upload_hd', 'Upload in High Quality (HD)')),
                value: _sendHdMedia,
                onChanged: (v) {
                  setSheetState(() => _sendHdMedia = v);
                  setState(() => _sendHdMedia = v);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openEditSheet() {
    final nameCtrl = TextEditingController(text: _name);
    final bioCtrl = TextEditingController(text: _bio);
    final userCtrl = TextEditingController(text: _username);
    final phoneCtrl = TextEditingController(text: _phone);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1B1024),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 20,
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'edit_profile', 'Edit Profile'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Name')),
              TextField(controller: userCtrl, decoration: const InputDecoration(labelText: 'Username')),
              TextField(controller: phoneCtrl, decoration: const InputDecoration(labelText: 'Phone number')),
              TextField(controller: bioCtrl, decoration: const InputDecoration(labelText: 'Bio'), maxLines: 2),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'auto_chat_suggestions', 'Auto-chat suggestions')),
                value: _autoChat,
                onChanged: (v) => setState(() => _autoChat = v),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () {
                  setState(() {
                    _name = nameCtrl.text.trim();
                    _username = userCtrl.text.trim();
                    _phone = phoneCtrl.text.trim();
                    _bio = bioCtrl.text.trim();
                  });
                  widget.onSaveProfile(
                    name: _name,
                    bio: _bio,
                    username: _username,
                    phone: _phone,
                  );
                  Navigator.pop(context);
                },
                child: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'menu_save', 'Save')),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openLanguagePicker() {
    const langs = ['English', 'Amharic (አማርኛ)', 'Tigrinya (ትግርኛ)', 'Afaan Oromoo', 'French', 'Arabic'];
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF1B1024),
      builder: (context) => ListView(
        shrinkWrap: true,
        children: langs
            .map(
              (lang) => ListTile(
                title: Text(lang),
                trailing: _selectedLanguage == lang ? Icon(Icons.check, color: _accent) : null,
                onTap: () {
                  setState(() => _selectedLanguage = lang);
                  Navigator.pop(context);
                },
              ),
            )
            .toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.qr_code_2),
          tooltip: 'QR / Desktop Link',
          onPressed: _openQrSheet,
        ),
        title: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'my_profile', 'My Profile')),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'color') {
                setState(() {
                  _accent = _accent == Color(0xFFE5C158)
                      ? Color(0xFF7DD3FC)
                      : Color(0xFFE5C158);
                });
              } else if (value == 'username') {
                _openEditSheet();
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(value: 'color', child: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'change_profile_color', 'Change profile color'))),
              PopupMenuItem(value: 'username', child: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'edit_username', 'Edit username'))),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (_showAccountPrompt)
            Card(
              color: Colors.white.withValues(alpha: 0.06),
              child: ListTile(
                title: Text("${AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'confirm_account_prefix', 'Confirm account')}: $_phone"),
                subtitle: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'is_active_account', 'Is this your active account?')),
                trailing: Wrap(
                  spacing: 8,
                  children: [
                    TextButton(
                      onPressed: () => setState(() => _showAccountPrompt = false),
                      child: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'yes', 'Yes')),
                    ),
                    TextButton(
                      onPressed: () => setState(() => _showAccountPrompt = false),
                      child: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'no', 'No')),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 12),
          Center(
            child: Stack(
              children: [
                CircleAvatar(
                  radius: 52,
                  backgroundColor: _accent,
                  backgroundImage: _capturedPhotoPath != null ? FileImage(File(_capturedPhotoPath!)) as ImageProvider : (widget.avatarAsset != null ? AssetImage(widget.avatarAsset!) : null),
                  child: (_capturedPhotoPath == null && widget.avatarAsset == null)
                      ? Text(_name.isNotEmpty ? _name[0] : 'B', style: const TextStyle(fontSize: 32))
                      : null,
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: CircleAvatar(
                    radius: 18,
                    backgroundColor: const Color(0xFF2A1838),
                    child: IconButton(
                      iconSize: 18,
                      icon: const Icon(Icons.camera_alt, color: Colors.white),
                      onPressed: _openPhotoPickerSheet,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Center(child: Text(_name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
          Center(child: Text('$_username • $_phone', style: const TextStyle(color: Colors.white70))),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _openEditSheet,
            icon: const Icon(Icons.edit),
            label: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'edit_profile', 'Edit Profile')),
          ),
          const Divider(height: 28),
          ...[
            ('Account', Icons.person_outline),
            (AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'chat_settings_short', 'Chat Settings'), Icons.chat_bubble_outline),
            ('Privacy', Icons.lock_outline),
            ('Security', Icons.verified_user_outlined),
            ('Notifications', Icons.notifications_none),
            ('Data and Storage', Icons.storage),
            ('Chat Folders', Icons.folder_outlined),
            ('Devices', Icons.devices),
            ('Power Saving', Icons.battery_saver),
          ].map((item) => ListTile(leading: Icon(item.$2), title: Text(item.$1), onTap: () {})),
          ListTile(
            leading: const Icon(Icons.language),
            title: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'language', 'Language')),
            subtitle: Text(_selectedLanguage),
            onTap: _openLanguagePicker,
          ),
          const Divider(height: 28),
          ...[
            ('Habesha Gold Premium', Icons.workspace_premium),
            ('Habesha Gold Stars', Icons.auto_awesome),
            ('Habesha Gold Business', Icons.storefront_outlined),
            ('Send a Gift', Icons.card_giftcard),
            ('Ask a Question', Icons.help_outline),
            ('Habesha Gold FAQ', Icons.menu_book_outlined),
            ('Habesha Gold Future', Icons.rocket_launch_outlined),
            ('Privacy Policy', Icons.privacy_tip_outlined),
          ].map((item) => ListTile(leading: Icon(item.$2), title: Text(item.$1), onTap: () {})),
        ],
      ),
    );
  }
}