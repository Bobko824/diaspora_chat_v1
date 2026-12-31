import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'chat_screen.dart';
import 'settings_screen.dart';
import '../services/settings_store.dart';
import '../models/settings_state.dart';
import 'package:diaspora_chat_v1/copy/app_copy.dart';
enum _DiscoveryFilter { all, ethiopia, canada, usa, live }
class GoldTxn {
  final String label;
  final int delta;
  final DateTime at;
  const GoldTxn(this.label, this.delta, this.at);
}
class HabeshaHomeScreen extends StatefulWidget {
  const HabeshaHomeScreen({
    super.key,
    this.initialGoldBalance = 100,
    this.onOpenSettings,
  });

  final int initialGoldBalance;
  final VoidCallback? onOpenSettings;

  @override
  State<HabeshaHomeScreen> createState() => _HabeshaHomeScreenState();
}

class _HabeshaHomeScreenState extends State<HabeshaHomeScreen> {
  String _localizedFilterLabel(String filter) {
    final lang = SettingsStore.instance.state.value.appLanguage;
    switch (filter) {
      case 'All':
        return AppCopy.t(lang, 'filterAll', 'All');
      case 'Ethiopia':
        return AppCopy.t(lang, 'filterEthiopia', 'Ethiopia');
      case 'Canada':
        return AppCopy.t(lang, 'filterCanada', 'Canada');
      case 'USA':
        return AppCopy.t(lang, 'filterUSA', 'USA');
      case 'Live':
        return AppCopy.t(lang, 'filterLive', 'Live');
      default:
        return filter;
    }
  }
  static const Color _bgPlum = Color(0xFF1A0B1E);
  static const Color _surfacePlum = Color(0xFF28122E);
  static const Color _cardPlum = Color(0xFF34183C);
  static const Color _champagneGold = Color(0xFFE6C27A);
  static const Color _goldBright = Color(0xFFF3D999);
  static const Color _textMuted = Color(0xFFCBB8D2);

  static const List<HabeshaChatMember> _members = <HabeshaChatMember>[
    HabeshaChatMember(
      id: 'selam_26',
      name: 'Selam Tadessy',
      age: 26,
      city: 'Addis Ababa',
      country: 'Ethiopia',
      bio: 'Buna evenings, art galleries, and warm diaspora conversations.',
      interests: ['Buna', 'Art', 'Music', 'Travel'],
      isMale: false,
      isOnline: true,
      assetPath: 'assets/images/ethiopian_farm_couple_vertical.jpg',
    ),
    HabeshaChatMember(
      id: 'dawit_29',
      name: 'Dawit Bekele',
      age: 29,
      city: 'Toronto',
      country: 'Canada',
      bio: 'Architect and weekend runner sharing Ethiopian coffee spots.',
      interests: ['Design', 'Running', 'Podcasts'],
      isMale: true,
      isOnline: true,
      assetPath: 'assets/images/male_portrait_dawit.jpg',
    ),
    HabeshaChatMember(
      id: 'hana_24',
      name: 'Hana Girma',
      age: 24,
      city: 'Washington, DC',
      country: 'USA',
      bio: 'Film editor, Habesha cinema fan, and late-night call host.',
      interests: ['Cinema', 'Food', 'Photography'],
      isMale: false,
      isOnline: true,
      assetPath: 'assets/images/Gemini_Generated_Image_31bf7e1447abb683.jpeg',
    ),
    HabeshaChatMember(
      id: 'yonas_31',
      name: 'Yonas Haile',
      age: 31,
      city: 'Edmonton',
      country: 'Canada',
      bio: 'Software engineer & vinyl collector. Always down for a chat.',
      interests: ['Ethio-Jazz', 'Tech', 'Hiking'],
      isMale: true,
      isOnline: false,
      assetPath: 'assets/images/Gemini_Generated_Image_2c0f6fb65e59f15c.jpeg',
    ),
    HabeshaChatMember(
      id: 'meron_27',
      name: 'Meron Alemu',
      age: 27,
      city: 'Bahir Dar',
      country: 'Ethiopia',
      bio: 'Lake Tana sunsets, books, and cultural storytelling.',
      interests: ['Reading', 'Culture', 'Coffee'],
      isMale: false,
      isOnline: true,
      assetPath: 'assets/images/Gemini_Generated_Image_e3d862f7744c8369.jpeg',
    ),
    HabeshaChatMember(
      id: 'samrawit_25',
      name: 'Samrawit Kebede',
      age: 25,
      city: 'Seattle',
      country: 'USA',
      bio: 'Nurse and home baker looking for genuine friends.',
      interests: ['Baking', 'Fitness', 'Travel'],
      isMale: false,
      isOnline: false,
      assetPath: 'assets/images/Gemini_Generated_Image_e9f74d42dddbce39.jpeg',
    ),
    HabeshaChatMember(
      id: 'abel_28',
      name: 'Abel Tadesse',
      age: 28,
      city: 'Hawassa',
      country: 'Ethiopia',
      bio: 'Tour guide & photographer hosting live Q&A rooms.',
      interests: ['Photography', 'Live Rooms', 'Nature'],
      isMale: true,
      isOnline: true,
      assetPath: 'assets/images/male_portrait_abel.jpg',
    ),
    HabeshaChatMember(
      id: 'nahom_30',
      name: 'Nahom Tesfaye',
      age: 30,
      city: 'Minneapolis',
      country: 'USA',
      bio: 'Community organizer, soccer fan, and good listener.',
      interests: ['Football', 'Community', 'History'],
      isMale: true,
      isOnline: false,
      assetPath: 'assets/images/male_portrait_nahom.jpg',
    ),
  ];

  final TextEditingController _searchController = TextEditingController();
  final Set<String> _favoriteIds = <String>{'selam_26', 'dawit_29'};
   final Set<String> _savedIds = <String>{};
   final Set<String> _blockedIds = <String>{};
   final Set<String> _hiddenIds = <String>{};
  late int _goldBalance;
  final List<GoldTxn> _walletHistory = [];
   static const String _currentUserId = 'me_owner';
  final Set<String> _contactIds = <String>{};
  final Set<String> _followedIds = <String>{};
  final Set<String> _reportedIds = <String>{};
  final Set<String> _mutedIds = <String>{};
  final Map<String, String> _globalAvatars = <String, String>{};
  final Map<String, List<String>> _memberGalleries = <String, List<String>>{};
  final Map<String, String> _localContactPhotos = <String, String>{};
  final Map<String, String> _localContactNames = <String, String>{};
  int _navIndex = 0;
  _DiscoveryFilter _filter = _DiscoveryFilter.all;
  final HabeshaChatLanguage _language = HabeshaChatLanguage.english;
  String _query = '';
  String _myDisplayName = 'Biruk';
String _myBio = 'Diaspora host & community builder.';
  String _myPhone = '+1 (780) 555-0194';
  String _myEmail = 'biruk@habeshagold.app';
  final bool _myOnline = true;
  final List<String> _myPosts = [
    'Hosting tonight''s Addis & Edmonton Live room!',
    'Welcome to Habesha Gold — drop your city below.',
  ];
  final List<String> _myArchivedPosts = [
    'First community meetup recap (Archived)',
  ];
String? _myAvatarPath;
bool _floatingAvatarEnabled = false;
Offset _avatarOffset = const Offset(16, 84);
  @override
  void initState() {
    super.initState();
    _goldBalance = widget.initialGoldBalance;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<HabeshaChatMember> get _filteredMembers {
    final q = _query.trim().toLowerCase();
    return _members.where((m) {
      final matchesFilter = switch (_filter) {
        _DiscoveryFilter.all => true,
        _DiscoveryFilter.ethiopia => m.country == 'Ethiopia',
        _DiscoveryFilter.canada => m.country == 'Canada',
        _DiscoveryFilter.usa => m.country == 'USA',
        _DiscoveryFilter.live => m.isOnline,
      };
      if (!matchesFilter) return false;
     if (_hiddenIds.contains(m.id) || _blockedIds.contains(m.id)) return false;
      if (q.isEmpty) return true;
      return m.name.toLowerCase().contains(q) ||
          m.city.toLowerCase().contains(q) ||
          m.country.toLowerCase().contains(q) ||
          m.interests.any((tag) => tag.toLowerCase().contains(q));
    }).toList();
  }

  void _showToast(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _openChat(HabeshaChatMember member) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => HabeshaGoldChatScreen(
          member: member,
          language: _language,
          initialGoldBalance: _goldBalance,
          onGoldChanged: (nextGold) => setState(() => _goldBalance = nextGold),
          onVoiceCall: (m) => _showToast('Voice calling ${m.name}...'),
          onVideoCall: (m) => _showToast('Video calling ${m.name}...'),
        ),
      ),
    );
  }

 void _sendQuickGift(HabeshaChatMember member, {int cost = 15}) {
  final ok = _trySpendGold(cost, 'Jabana buna -> ${member.name}');
  if (!ok) {
    _openGoldWalletSheet();
  }
}

 Future<void> _openProfileSheet(HabeshaChatMember member) async {
  final isFav = _favoriteIds.contains(member.id);
  await showModalBottomSheet<void>(
    context: context,
    backgroundColor: _surfacePlum,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetContext) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
          child: SingleChildScrollView(child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    icon: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: _champagneGold,
                    ),
                    onPressed: () {
                      setState(() {
                        if (isFav) {
                          _favoriteIds.remove(member.id);
                        } else {
                          _favoriteIds.add(member.id);
                        }
                      });
                    },
                  ),
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.more_vert, color: _champagneGold),
                    color: _surfacePlum,
                    onSelected: (value) async {
                      if (value == 'save') {
                        setState(() {
                          if (_savedIds.contains(member.id)) {
                            _savedIds.remove(member.id);
                          } else {
                            _savedIds.add(member.id);
                          }
                        });
                      } else if (value == 'contact') {
                        setState(() {
                          if (_contactIds.contains(member.id)) {
                            _contactIds.remove(member.id);
                          } else {
                            _contactIds.add(member.id);
                          }
                        });
                      } else if (value == 'follow') {
                        setState(() {
                          if (_followedIds.contains(member.id)) {
                            _followedIds.remove(member.id);
                          } else {
                            _followedIds.add(member.id);
                          }
                        });
                        } else if (value == 'mute') {
          final isMuted = _mutedIds.contains(member.id);
          setState(() {
            if (isMuted) {
              _mutedIds.remove(member.id);
            } else {
              _mutedIds.add(member.id);
            }
          });
          _showToast(isMuted ? 'Unmuted ${member.name}' : 'Muted ${member.name}');
                      } else if (value == 'about') {
                        Navigator.of(sheetContext).pop();
                        await _openAboutSheet(member);
                      } else if (value == 'gallery') {
                        Navigator.of(sheetContext).pop();
                        await _openGallerySheet(member);
                      } else if (value == 'link') {
                        // Copy profile link handler
                      } else if (value == 'group') {
                        // Create group handler
                        } else if (value == 'search') {
  // Search city handler
} else if (value == 'report') {
  setState(() => _reportedIds.add(member.id));
  _showToast('Reported ${member.name}');
} else if (value == 'block') {
  setState(() {
    if (_blockedIds.contains(member.id)) {
      _blockedIds.remove(member.id);
    } else {
      _blockedIds.add(member.id);
    }
  });
} else if (value == 'delete') {
                        setState(() => _hiddenIds.add(member.id));
                        Navigator.of(sheetContext).pop();
                      }
                    },
                    itemBuilder: (_) => [
                      PopupMenuItem(
                        value: 'save',
                        child: Text(
                          AppCopy.t(SettingsStore.instance.state.value.appLanguage, _savedIds.contains(member.id) ? 'menu_unsave' : 'menu_save'),
                        ),
                      ),
                      PopupMenuItem(
                        value: 'contact',
                        child: Text(
                          _contactIds.contains(member.id)
                              ? AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'menu_in_contacts', 'In Contacts')
                              : AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'menu_add_contact', 'Add Contact'),
                        ),
                      ),
                      PopupMenuItem(
                        value: 'follow',
                        child: Text(
                          _followedIds.contains(member.id)
                              ? AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'menu_following', 'Following')
                              : AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'menu_follow', 'Follow'),
                        ),
                      ),
                      PopupMenuItem<String>(
              value: 'mute',
              child: Text(
                AppCopy.t(SettingsStore.instance.state.value.appLanguage, _mutedIds.contains(member.id) ? 'menu_unmute' : 'menu_mute'),
                style: const TextStyle(color: Colors.white),
              ),
            ),
                      const PopupMenuDivider(),
                      PopupMenuItem(value: 'about', child: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'menu_about', 'About'))),
                      PopupMenuItem(value: 'gallery', child: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'menu_gallery', 'Gallery'))),
                      PopupMenuItem(value: 'link', child: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'menu_copy_link', 'Copy Link'))),
                      PopupMenuItem(value: 'group', child: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'menu_create_group', 'Create Group'))),
                      PopupMenuItem(value: 'search', child: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'menu_search_city', 'Search City'))),
                      const PopupMenuDivider(),
                      PopupMenuItem(value: 'report', child: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'menu_report', 'Report'))),
                      PopupMenuItem(
                        value: 'block',
                        child: Text(
                          AppCopy.t(SettingsStore.instance.state.value.appLanguage, _blockedIds.contains(member.id) ? 'menu_unblock' : 'menu_block'),
                        ),
                      ),
                      PopupMenuItem(value: 'delete', child: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'menu_delete', 'Delete'))),
                    ],
                  ),
                ],
              ),
             GestureDetector(
  onTap: () => _openPhotoZoomDialog(sheetContext, member),
  child: Stack(
    alignment: Alignment.bottomRight,
    children: [
      Hero(
        tag: 'profile_portrait_${member.id}',
        child: _MemberPortrait(
          member: member,
          borderRadius: BorderRadius.circular(22),
          height: 132,
          width: 132,
        ),
      ),
      Container(
        margin: const EdgeInsets.all(6),
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.72),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(
          Icons.zoom_in,
          size: 16,
          color: _champagneGold,
        ),
      ),
    ],
  ),
),
              const SizedBox(height: 12),
              Text(
                '${member.name}, ${member.age}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                '${member.city}, ${member.country}',
                style: const TextStyle(color: _goldBright, fontSize: 13),
              ),
              const SizedBox(height: 8),
              Text(
                member.bio,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70, fontSize: 13),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                alignment: WrapAlignment.center,
                children: member.interests
                    .map(
                      (tag) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: _bgPlum,
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: _champagneGold.withValues(alpha: 0.4),
                          ),
                        ),
                        child: Text(
                          tag,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: _goldBright,
                        side: const BorderSide(color: _champagneGold),
                        shape: const StadiumBorder(),
                      ),
                      onPressed: () {
                        Navigator.of(sheetContext).pop();
                        _sendQuickGift(member);
                      },
                      icon: const Icon(Icons.card_giftcard, size: 17),
                      label: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'gift', 'Gift')),
                      ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: _champagneGold,
              foregroundColor: _bgPlum,
              shape: const StadiumBorder(),
            ),
            onPressed: () => _openConnectChooser(sheetContext, member),
            icon: const Icon(Icons.call, size: 17),
            label: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'call', 'Call')),
                    ),
                  ),
                ],
              ),
            ],
          )),
        ),
      );
    },
  );
}

Future<void> _openConnectChooser(
  BuildContext sheetContext,
  HabeshaChatMember member,
) async {
  Navigator.of(sheetContext).pop();

  await showModalBottomSheet<void>(
    context: context,
    backgroundColor: _surfacePlum,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (chooserContext) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Connect with ${member.name}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              ListTile(
                tileColor: _surfacePlum,
                splashColor: _champagneGold.withValues(alpha: 0.16),
                leading: const Icon(Icons.chat_bubble_outline, color: _champagneGold),
                title: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'action_message', 'Message'), style: const TextStyle(color: Colors.white)),
                onTap: () {
  Navigator.of(chooserContext).pop();
  if (!mounted) return;
  Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => HabeshaGoldChatScreen(member: member),
    ),
  );
},
              ),
              ListTile(
                tileColor: _surfacePlum,
                splashColor: _champagneGold.withValues(alpha: 0.16),
                leading: const Icon(Icons.call, color: _champagneGold),
                title: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'voice_call', 'Voice Call'), style: const TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.of(chooserContext).pop();
                  _showToast('Starting voice call with ${member.name}');
                },
              ),
              ListTile(
                tileColor: _surfacePlum,
                splashColor: _champagneGold.withValues(alpha: 0.16),
                leading: const Icon(Icons.videocam, color: _champagneGold),
                title: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'video_call', 'Video Call'), style: const TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.of(chooserContext).pop();
                  _showToast('Starting video call with ${member.name}');
                },
              ),
            ],
          ),
        ),
      );
    },
  );
}

Widget _buildMyAvatarWidget({double size = 34, bool showMoveHint = false}) {
  final photo = (_myAvatarPath != null && _myAvatarPath!.isNotEmpty) ? _myAvatarPath : 'assets/images/male_portrait_abel.jpg';
  final Widget content = (photo != null && photo.isNotEmpty)
      ? (photo.startsWith('assets/')
          ? Image.asset(
              photo,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => _buildMyInitials(),
            )
          : Image.file(
              File(photo),
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => _buildMyInitials(),
            ))
      : _buildMyInitials();

  return SizedBox(
    width: size,
    height: size,
    child: Stack(
      clipBehavior: Clip.none,
      children: [
        ClipOval(
          child: Container(
            width: size,
            height: size,
            color: _cardPlum,
            child: content,
          ),
        ),
        if (!showMoveHint)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              constraints: const BoxConstraints(minWidth: 15, minHeight: 15),
              padding: const EdgeInsets.symmetric(horizontal: 3),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: _champagneGold,
                shape: BoxShape.circle,
                border: Border.all(color: _bgPlum, width: 1.5),
              ),
              child: Text(
                _myDisplayName.trim().isEmpty
                    ? 'U'
                    : _myDisplayName
                        .trim()
                        .split(RegExp(r'\s+'))
                        .take(2)
                        .map((w) => w[0].toUpperCase())
                        .join(),
                style: const TextStyle(
                  color: _bgPlum,
                  fontSize: 8,
                  fontWeight: FontWeight.w900,
                  height: 1,
                ),
              ),
            ),
          ),
        if (showMoveHint)
          Positioned(
            right: -2,
            bottom: -2,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(
                color: _champagneGold,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.open_with, size: 11, color: _bgPlum),
            ),
          ),
      ],
    ),
  );
}
Widget _buildInteractiveMyAvatar({double size = 34, bool showMoveHint = false}) {
    return GestureDetector(
      onTap: _openEditMyProfileDialog,
      onLongPress: () {
        setState(() => _floatingAvatarEnabled = !_floatingAvatarEnabled);
        _showToast(
          _floatingAvatarEnabled
              ? 'Floating profile enabled — drag anywhere.'
              : 'Profile docked in header.',
        );
      },
      onPanUpdate: (details) {
        final screen = MediaQuery.of(context).size;
        setState(() {
          _floatingAvatarEnabled = true;
          final x = (_avatarOffset.dx + details.delta.dx)
              .clamp(8.0, screen.width - size - 8.0);
          final y = (_avatarOffset.dy + details.delta.dy)
              .clamp(8.0, screen.height - size - 8.0);
          _avatarOffset = Offset(x, y);
        });
      },
      child: _buildMyAvatarWidget(size: size, showMoveHint: showMoveHint),
    );
  }
Widget _buildMyInitials() {
  final initials = _myDisplayName
      .trim()
      .split(RegExp(r'\s+'))
      .where((part) => part.isNotEmpty)
      .take(2)
      .map((part) => part[0].toUpperCase())
      .join();
  return Center(
    child: Text(
      initials.isEmpty ? 'ME' : initials,
      style: const TextStyle(
        color: _champagneGold,
        fontWeight: FontWeight.w700,
        fontSize: 12,
      ),
    ),
  );
}

void _openMyProfileSheet() {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: _surfacePlum,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetContext) => Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 38,
            backgroundColor: _bgPlum,
            backgroundImage:
                _myAvatarPath != null ? AssetImage(_myAvatarPath!) : null,
            child: _myAvatarPath == null ? _buildMyInitials() : null,
          ),
          const SizedBox(height: 12),
          Text(
            _myDisplayName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            _myBio,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: _champagneGold,
                foregroundColor: _bgPlum,
              ),
              onPressed: () {
                Navigator.of(sheetContext).pop();
                _openEditMyProfileDialog();
              },
              icon: const Icon(Icons.edit, size: 18),
              label: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'edit_photos_bio', 'Edit Photos or Bio')),
            ),
          ),
        ],
      ),
    ),
  );
}

  Future<void> _openEditMyProfileDialog() async {
    final nameCtrl = TextEditingController(text: _myDisplayName);
    final bioCtrl = TextEditingController(text: _myBio);
    final phoneCtrl = TextEditingController(text: _myPhone);
    final emailCtrl = TextEditingController(text: _myEmail);
    final picker = ImagePicker();
    int selectedTab = 0; // 0 = Posts, 1 = Archived

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: _bgPlum,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            Future<void> pickPhoto(ImageSource source) async {
              try {
                final picked = await picker.pickImage(
                  source: source,
                  maxWidth: 1080,
                  imageQuality: 85,
                );
                if (picked == null) return;
                setState(() => _myAvatarPath = picked.path);
                setSheetState(() {});
                _showToast('Profile photo updated');
              } catch (_) {
                _showToast(
                  source == ImageSource.camera
                      ? 'Camera not available on this device'
                      : 'Could not open gallery',
                );
              }
            }

            void showPhotoOptions() {
              showModalBottomSheet<void>(
                context: ctx,
                backgroundColor: _surfacePlum,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (optCtx) => SafeArea(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ListTile(
                        leading: const Icon(Icons.photo_library_outlined, color: _champagneGold),
                        title: const Text('Choose from Gallery', style: TextStyle(color: Colors.white)),
                        onTap: () {
                          Navigator.pop(optCtx);
                          pickPhoto(ImageSource.gallery);
                        },
                      ),
                      ListTile(
                        leading: const Icon(Icons.camera_alt_outlined, color: _champagneGold),
                        title: const Text('Take Photo', style: TextStyle(color: Colors.white)),
                        onTap: () {
                          Navigator.pop(optCtx);
                          pickPhoto(ImageSource.camera);
                        },
                      ),
                    ],
                  ),
                ),
              );
            }

            final activePosts = selectedTab == 0 ? _myPosts : _myArchivedPosts;

            return DraggableScrollableSheet(
              expand: false,
              initialChildSize: 0.9,
              maxChildSize: 0.95,
              minChildSize: 0.6,
              builder: (_, scrollCtrl) => ListView(
                controller: scrollCtrl,
                padding: EdgeInsets.fromLTRB(
                  18,
                  14,
                  18,
                  MediaQuery.of(ctx).viewInsets.bottom + 24,
                ),
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white70),
                        onPressed: () => Navigator.pop(sheetContext),
                      ),
                      const Expanded(
                        child: Text(
                          'My Profile',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            if (nameCtrl.text.trim().isNotEmpty) {
                              _myDisplayName = nameCtrl.text.trim();
                            }
                            _myBio = bioCtrl.text.trim();
                            _myPhone = phoneCtrl.text.trim();
                            _myEmail = emailCtrl.text.trim();
                          });
                          Navigator.pop(sheetContext);
                          _showToast('Profile saved');
                        },
                        child: const Text(
                          'Save',
                          style: TextStyle(
                            color: _champagneGold,
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // Telegram-style Avatar + Camera button
                  Center(
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: _champagneGold, width: 2),
                          ),
                          child: _buildMyAvatarWidget(size: 92),
                        ),
                        Positioned(
                          right: -2,
                          bottom: -2,
                          child: InkWell(
                            onTap: showPhotoOptions,
                            borderRadius: BorderRadius.circular(999),
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: _champagneGold,
                                shape: BoxShape.circle,
                                border: Border.all(color: _bgPlum, width: 2),
                              ),
                              child: const Icon(Icons.camera_alt, size: 18, color: _bgPlum),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    nameCtrl.text.trim().isEmpty ? _myDisplayName : nameCtrl.text.trim(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _myOnline ? 'online' : 'last seen recently',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _myOnline ? const Color(0xFF4ADE80) : Colors.white54,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: TextButton.icon(
                      onPressed: showPhotoOptions,
                      icon: const Icon(Icons.add_a_photo_outlined, size: 16, color: _champagneGold),
                      label: const Text(
                        'Set Profile Photo',
                        style: TextStyle(color: _champagneGold, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Account Info Card (Phone, Email, Name, Bio)
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: _surfacePlum,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: _champagneGold.withValues(alpha: 0.2)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Account Info',
                          style: TextStyle(
                            color: _champagneGold,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: nameCtrl,
                          onChanged: (_) => setSheetState(() {}),
                          style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(
                            labelText: 'Name',
                            labelStyle: TextStyle(color: Colors.white60),
                            prefixIcon: Icon(Icons.person_outline, color: _champagneGold, size: 20),
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: phoneCtrl,
                          style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(
                            labelText: 'Phone Number',
                            labelStyle: TextStyle(color: Colors.white60),
                            prefixIcon: Icon(Icons.phone_outlined, color: _champagneGold, size: 20),
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: emailCtrl,
                          style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(
                            labelText: 'Email',
                            labelStyle: TextStyle(color: Colors.white60),
                            prefixIcon: Icon(Icons.email_outlined, color: _champagneGold, size: 20),
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: bioCtrl,
                          maxLines: 2,
                          style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(
                            labelText: 'Bio',
                            labelStyle: TextStyle(color: Colors.white60),
                            prefixIcon: Icon(Icons.info_outline, color: _champagneGold, size: 20),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Posts / Archived Posts Tabs
                  Row(
                    children: [
                      Expanded(
                        child: ChoiceChip(
                          label: Text('Posts (${_myPosts.length})'),
                          selected: selectedTab == 0,
                          selectedColor: _champagneGold,
                          backgroundColor: _surfacePlum,
                          labelStyle: TextStyle(
                            color: selectedTab == 0 ? _bgPlum : Colors.white70,
                            fontWeight: FontWeight.w700,
                          ),
                          onSelected: (_) => setSheetState(() => selectedTab = 0),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ChoiceChip(
                          label: Text('Archived (${_myArchivedPosts.length})'),
                          selected: selectedTab == 1,
                          selectedColor: _champagneGold,
                          backgroundColor: _surfacePlum,
                          labelStyle: TextStyle(
                            color: selectedTab == 1 ? _bgPlum : Colors.white70,
                            fontWeight: FontWeight.w700,
                          ),
                          onSelected: (_) => setSheetState(() => selectedTab = 1),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  if (activePosts.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Text(
                        'No posts yet',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white54),
                      ),
                    )
                  else
                    ...activePosts.map(
                      (post) => Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        decoration: BoxDecoration(
                          color: _surfacePlum,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(post, style: const TextStyle(color: Colors.white)),
                            ),
                            IconButton(
                              tooltip: selectedTab == 0 ? 'Archive post' : 'Restore post',
                              icon: Icon(
                                selectedTab == 0 ? Icons.archive_outlined : Icons.unarchive_outlined,
                                color: _champagneGold,
                                size: 20,
                              ),
                              onPressed: () {
                                setState(() {
                                  if (selectedTab == 0) {
                                    _myPosts.remove(post);
                                    _myArchivedPosts.insert(0, post);
                                  } else {
                                    _myArchivedPosts.remove(post);
                                    _myPosts.insert(0, post);
                                  }
                                });
                                setSheetState(() {});
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }
void _topUpGold(int amount) {
  setState(() {
    _goldBalance += amount;
    _walletHistory.insert(
      0,
      GoldTxn('Test Top-Up (+$amount)', amount, DateTime.now()),
    );
  });
  _showToast('Added +$amount Gold. Balance: $_goldBalance Gold');
}
bool _trySpendGold(int cost, String label) {
  if (_goldBalance < cost) {
    _showToast(
      'Need $cost Gold for $label (balance: $_goldBalance). Tap Gold Wallet to top up.',
    );
    return false;
  }
  setState(() {
    _goldBalance -= cost;
    _walletHistory.insert(0, GoldTxn(label, -cost, DateTime.now()));
  });
  _showToast('Sent $label (-$cost Gold) • Balance: $_goldBalance Gold');
  return true;
}
void _openGoldWalletSheet() {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: _surfacePlum,
    builder: (sheetContext) => StatefulBuilder(
      builder: (context, setSheetState) {
        Widget topUpBtn(int amount) => FilledButton(
              onPressed: () {
                _topUpGold(amount);
                setSheetState(() {});
              },
              child: Text('+$amount Gold'),
            );

        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Gold Wallet — $_goldBalance Gold',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  topUpBtn(50),
                  const SizedBox(width: 10),
                  topUpBtn(100),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'Recent Activity',
                style: TextStyle(color: _champagneGold, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              if (_walletHistory.isEmpty)
                const Text(
                  'No transactions yet.',
                  style: TextStyle(color: Colors.white70),
                )
              else
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 180),
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: _walletHistory.length,
                    itemBuilder: (_, i) {
                      final tx = _walletHistory[i];
                      final sign = tx.delta >= 0 ? '+' : '';
                      return ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text(tx.label, style: const TextStyle(color: Colors.white)),
                        trailing: Text(
                          '$sign${tx.delta} Gold',
                          style: TextStyle(
                            color: tx.delta >= 0 ? _champagneGold : Colors.amber,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        );
      },
    ),
  );
}
Future<void> _openPhotoZoomDialog(
    BuildContext context,
    HabeshaChatMember member,
  ) async {
    final controller = TransformationController();
    await showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.94),
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final isZoomed = controller.value.getMaxScaleOnAxis() > 1.01;

            void toggleZoom() {
              controller.value = isZoomed
                  ? Matrix4.identity()
                  : (Matrix4.identity()..scaled(2.4));
              setDialogState(() {});
            }

            return Scaffold(
              backgroundColor: Colors.transparent,
              appBar: AppBar(
                backgroundColor: Colors.transparent,
                foregroundColor: Colors.white,
                title: Text('${member.name}, ${member.age}'),
                actions: [
                  IconButton(
                    tooltip: isZoomed ? 'Reset zoom' : 'Zoom in',
                    icon: Icon(isZoomed ? Icons.zoom_out : Icons.zoom_in),
                    onPressed: toggleZoom,
                  ),
                  IconButton(
                    tooltip: 'Close',
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(dialogContext).pop(),
                  ),
                ],
              ),
              body: Center(
                child: GestureDetector(
                  onDoubleTap: toggleZoom,
                  child: InteractiveViewer(
                    transformationController: controller,
                    minScale: 1.0,
                    maxScale: 5.0,
                    child: Hero(
                      tag: 'profile_portrait_${member.id}',
                      child: _MemberPortrait(
                        member: member,
                        borderRadius: BorderRadius.circular(16),
                        width: 420,
                        height: 420,
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
    controller.dispose();
  }
Future<void> _openConnectChooserFromTab(HabeshaChatMember member) async {
  await showModalBottomSheet<void>(
    context: context,
    backgroundColor: _surfacePlum,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (chooserContext) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Connect with ${member.name}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              ListTile(
                tileColor: _surfacePlum,
                splashColor: _champagneGold.withValues(alpha: 0.16),
                leading: const Icon(Icons.chat_bubble_outline, color: _champagneGold),
                title: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'action_message', 'Message'), style: const TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.of(chooserContext).pop();
                  _showToast('Opening chat with ${member.name}');
                },
              ),
              ListTile(
                tileColor: _surfacePlum,
                splashColor: _champagneGold.withValues(alpha: 0.16),
                leading: const Icon(Icons.call, color: _champagneGold),
                title: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'voice_call', 'Voice Call'), style: const TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.of(chooserContext).pop();
                  _showToast('Starting voice call with ${member.name}');
                },
              ),
              ListTile(
                tileColor: _surfacePlum,
                splashColor: _champagneGold.withValues(alpha: 0.16),
                leading: const Icon(Icons.videocam, color: _champagneGold),
                title: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'video_call', 'Video Call'), style: const TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.of(chooserContext).pop();
                  _showToast('Starting video call with ${member.name}');
                },
              ),
            ],
          ),
        ),
      );
    },
  );
}
Future<void> _openAboutSheet(HabeshaChatMember member) async {
  final isOwner = member.id == _currentUserId;
  final isContact = _contactIds.contains(member.id);
  final isFollowing = _followedIds.contains(member.id);
  final displayName =
      isContact ? (_localContactNames[member.id] ?? member.name) : member.name;

  final likes = member.interests;
  const dislikes = <String>['Spam / unsolicited links'];
  const favoriteFoods = <String>['Doro Wat', 'Kitfo', 'Injera'];

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: _surfacePlum,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetContext) {
      return SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'About $displayName',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Chip(
                    label: Text('${likes.length} shared likes'),
                    backgroundColor: _bgPlum,
                    labelStyle: TextStyle(color: _goldBright, fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                '${member.age} · ${member.city}, ${member.country}',
                style: TextStyle(color: _goldBright, fontSize: 13),
              ),
              const SizedBox(height: 8),
              Text(member.bio, style: TextStyle(color: _textMuted, fontSize: 13)),
              const SizedBox(height: 14),
              Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'likes', 'Likes'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              Wrap(spacing: 6, runSpacing: 6, children: likes.map((t) => Chip(label: Text(t))).toList()),
              const SizedBox(height: 12),
              const Text('Favorite Foods', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              Wrap(spacing: 6, runSpacing: 6, children: favoriteFoods.map((t) => Chip(label: Text(t))).toList()),
              const SizedBox(height: 12),
              Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'dislikes', 'Dislikes'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              Wrap(spacing: 6, runSpacing: 6, children: dislikes.map((t) => Chip(label: Text(t))).toList()),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: () {
                      setState(() {
                        isFollowing
                            ? _followedIds.remove(member.id)
                            : _followedIds.add(member.id);
                      });
                      Navigator.of(sheetContext).pop();
                    },
                    icon: const Icon(Icons.person_add_alt_1, size: 18),
                    label: Text(isFollowing ? 'Following' : 'Follow'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () {
                      setState(() => _contactIds.add(member.id));
                      _showToast('Saved $displayName to your device contacts');
                    },
                    icon: const Icon(Icons.contacts, size: 18),
                    label: Text(isContact ? 'In Contacts' : 'Save Contact'),
                  ),
                  FilledButton.icon(
                    onPressed: () {
                      Navigator.of(sheetContext).pop();
                      _openGallerySheet(member);
                    },
                    icon: const Icon(Icons.photo_library, size: 18),
                    label: Text(isOwner ? 'Manage Gallery' : 'View Gallery'),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}

Future<void> _openGallerySheet(HabeshaChatMember member) async {
  final isOwner = member.id == _currentUserId;
  final isContact = _contactIds.contains(member.id);
  final photos = _memberGalleries[member.id] ?? const <String>[];

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: _surfacePlum,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetContext) {
      return StatefulBuilder(
        builder: (context, setSheetState) {
          final currentPhotos = _memberGalleries[member.id] ?? photos;
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isOwner ? 'My Gallery (Owner)' : '${member.name}\'s Gallery',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (currentPhotos.isEmpty)
                    Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'no_gallery_photos', 'No gallery photos posted yet.'), style: TextStyle(color: _textMuted))
                  else
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: currentPhotos.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                      ),
                      itemBuilder: (_, i) {
                        final path = currentPhotos[i];
                        return Stack(
                          fit: StackFit.expand,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.asset(path, fit: BoxFit.cover),
                            ),
                            if (isOwner)
                              Positioned(
                                top: 4,
                                right: 4,
                                child: IconButton.filled(
                                  visualDensity: VisualDensity.compact,
                                  icon: const Icon(Icons.delete, size: 16),
                                  onPressed: () {
                                    setState(() {
                                      _memberGalleries[member.id]?.removeAt(i);
                                    });
                                    setSheetState(() {});
                                  },
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      if (isOwner) ...[
                        FilledButton.icon(
                          onPressed: () {
                            setState(() {
                              _memberGalleries
                                  .putIfAbsent(member.id, () => <String>[])
                                  .add('assets/sample_gallery.jpg');
                            });
                            setSheetState(() {});
                          },
                          icon: const Icon(Icons.add_photo_alternate),
                          label: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'add_photo', 'Add Photo')),
                        ),
                        OutlinedButton.icon(
                          onPressed: () {
                            if (currentPhotos.isNotEmpty) {
                              setState(() {
                                _globalAvatars[member.id] = currentPhotos.first;
                              });
                              _showToast('Updated your global profile photo');
                            }
                          },
                          icon: const Icon(Icons.account_circle),
                          label: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'set_profile_photo', 'Set Profile Photo')),
                        ),
                      ] else if (isContact) ...[
                        OutlinedButton.icon(
                          onPressed: () {
                            setState(() {
                              _localContactPhotos[member.id] = 'assets/local_contact.jpg';
                            });
                            _showToast(
                              'Set local contact photo for ${member.name} (this device only)',
                            );
                          },
                          icon: const Icon(Icons.perm_contact_cal),
                          label: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'local_contact_photo', 'Local Contact Photo')),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
  Widget _buildTopHeader() {
  final lang = SettingsStore.instance.state.value.appLanguage;
  return Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
      child: Column(
        children: [
          Row(
            children: [
            Expanded(
  child: Text(
    AppCopy.of(lang, 'appTitle'),
    maxLines: 1,
    overflow: TextOverflow.ellipsis,
    style: TextStyle(
      color: _goldBright,
      fontSize: 22,
      fontWeight: FontWeight.w800,
      letterSpacing: 0.3,
    ),
  ),
),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: _champagneGold,
                  foregroundColor: _bgPlum,
                  visualDensity: VisualDensity.compact,
                  shape: const StadiumBorder(),
                ),
                onPressed: () => _showToast('Starting live room...'),
                icon: const Icon(Icons.sensors, size: 16),
               label: Text(
        AppCopy.of(lang, 'goLive'),
        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
      ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: _surfacePlum,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: _champagneGold.withValues(alpha: 0.6),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.stars, size: 15, color: _champagneGold),
                    const SizedBox(width: 4),
                    Text(
          '$_goldBalance ${AppCopy.of(lang, 'goldLabel')}',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              PopupMenuButton<_DiscoveryFilter>(
                tooltip: 'Filter',
                color: _surfacePlum,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: BorderSide(color: _champagneGold.withValues(alpha: 0.35)),
                ),
                onSelected: (item) => setState(() => _filter = item),
                itemBuilder: (_) => _DiscoveryFilter.values.map((item) {
                  final raw = switch (item) {
                    _DiscoveryFilter.all => 'All',
                    _DiscoveryFilter.ethiopia => 'Ethiopia',
                    _DiscoveryFilter.canada => 'Canada',
                    _DiscoveryFilter.usa => 'USA',
                    _DiscoveryFilter.live => 'Live',
                  };
                  final selected = _filter == item;
                  return PopupMenuItem<_DiscoveryFilter>(
                    value: item,
                    child: Text(
                      _localizedFilterLabel(raw),
                      style: TextStyle(
                        color: selected ? _champagneGold : Colors.white,
                        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  );
                }).toList(),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: _surfacePlum,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: _champagneGold.withValues(alpha: 0.6)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.public, size: 15, color: _champagneGold),
                      const SizedBox(width: 4),
                      Text(
                        _localizedFilterLabel(switch (_filter) {
                          _DiscoveryFilter.all => 'All',
                          _DiscoveryFilter.ethiopia => 'Ethiopia',
                          _DiscoveryFilter.canada => 'Canada',
                          _DiscoveryFilter.usa => 'USA',
                          _DiscoveryFilter.live => 'Live',
                        }),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(width: 2),
                      const Icon(Icons.arrow_drop_down, size: 16, color: _champagneGold),
                    ],
                  ),
                ),
              ),
              const Spacer(),
      if (!_floatingAvatarEnabled)
Align(
  alignment: Alignment.centerRight,
  child: PopupMenuButton<String>(
    tooltip: 'My Profile',
    position: PopupMenuPosition.under,
    offset: const Offset(0, 6),
    color: _surfacePlum,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
      side: BorderSide(color: _champagneGold.withValues(alpha: 0.35)),
    ),
    onSelected: (value) {
      switch (value) {
        case 'view':
          _openMyProfileSheet();
        case 'edit':
          _openEditMyProfileDialog();
        case 'wallet':
          _openGoldWalletSheet();
        case 'logout':
          _showToast('Signed out of $_myDisplayName');
      }
    },
    itemBuilder: (_) => [
      PopupMenuItem<String>(
        enabled: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _myDisplayName,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
            ),
            Text(
              '$_goldBalance Gold',
              style: const TextStyle(color: _champagneGold, fontSize: 12),
            ),
          ],
        ),
      ),
      const PopupMenuDivider(),
      const PopupMenuItem<String>(value: 'view', child: Text('View My Profile')),
      const PopupMenuItem<String>(value: 'edit', child: Text('Edit Photos or Bio')),
      const PopupMenuItem<String>(value: 'wallet', child: Text('Gold Wallet')),
      const PopupMenuDivider(),
      const PopupMenuItem<String>(
        value: 'logout',
        child: Text('Logout', style: TextStyle(color: Colors.amber)),
      ),
    ],
    child: Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: _champagneGold, width: 1.5),
        color: _surfacePlum,
      ),
      clipBehavior: Clip.antiAlias,
      child: _buildMyAvatarWidget(),
    ),
  ),
),
            ],
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value),
            style: const TextStyle(color: Colors.white, fontSize: 14),
            decoration: InputDecoration(
              isDense: true,
              hintText: 'Search name, city, or vibe',
              hintStyle: const TextStyle(color: _textMuted, fontSize: 13),
              prefixIcon: const Icon(Icons.search, color: _champagneGold),
              suffixIcon: _query.isEmpty
                      ? null
                       : IconButton(
                    tooltip: 'Clear search',
                      icon: const Icon(Icons.close, size: 18, color: _textMuted),
                    onPressed: () {
                       _searchController.clear();
                      setState(() => _query = '');
                            },
                             ),
              filled: true,
              fillColor: _surfacePlum,
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(999),
                borderSide: BorderSide(
                  color: _champagneGold.withValues(alpha: 0.35),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(999),
                borderSide: const BorderSide(color: _champagneGold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMemberCard(HabeshaChatMember member) {
    return Container(
      decoration: BoxDecoration(
        color: _cardPlum,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _champagneGold.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => _openProfileSheet(member),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _MemberPortrait(
                    member: member,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(15),
                    ),
                  ),
                  if (member.isOnline)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: _bgPlum.withValues(alpha: 0.85),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: const Color(0xFF34D399)),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircleAvatar(
                              radius: 3.5,
                              backgroundColor: Color(0xFF34D399),
                            ),
                            SizedBox(width: 4),
                            Text(
                              'LIVE',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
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
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 7, 8, 4),
            child: GestureDetector(
              onTap: () => _openProfileSheet(member),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${member.name}, ${member.age}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    member.city,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: _goldBright, fontSize: 11),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 1),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _MiniActionButton(
                  tooltip: 'Chat',
                  icon: Icons.chat_bubble_outline,
                  onTap: () => _openChat(member),
                ),
                _MiniActionButton(
                  tooltip: 'Gift',
                  icon: Icons.card_giftcard,
                  onTap: () => _sendQuickGift(member),
                ),
                _MiniActionButton(
                  tooltip: 'Watch',
                  icon: Icons.play_circle_outline,
                  onTap: () => _showToast('Watching ${member.name}'),
                ),
                _MiniActionButton(
                  tooltip: 'Voice Call',
                  icon: Icons.call_outlined,
                  onTap: () => _showToast('Voice call with ${member.name}'),
                ),
                _MiniActionButton(
                  tooltip: 'Video Call',
                  icon: Icons.videocam_outlined,
                  onTap: () => _showToast('Video call with ${member.name}'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiscoveryTab({required bool favoritesOnly}) {
    final items = favoritesOnly
        ? _filteredMembers
              .where((m) => _favoriteIds.contains(m.id))
              .toList()
        : _filteredMembers;

    return Column(
      children: [
        if (!favoritesOnly) _buildTopHeader(),
        if (favoritesOnly)
          const Padding(
            padding: EdgeInsets.fromLTRB(14, 14, 14, 6),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Favorites',
                style: TextStyle(
                  color: _goldBright,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        Expanded(
          child: items.isEmpty
              ? const Center(
                  child: Text(
                    'No members match your filter.',
                    style: TextStyle(color: _textMuted),
                  ),
                )
              : LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth;
                    final crossAxisCount = width >= 1024
                        ? 4
                        : width >= 680
                            ? 3
                            : 2;
  
                    final bottomPad =
            kBottomNavigationBarHeight + MediaQuery.paddingOf(context).bottom + 24;
        return GridView.builder(
          padding: EdgeInsets.fromLTRB(12, 10, 12, bottomPad),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.72,
          ),
          itemCount: items.length,
          itemBuilder: (_, index) => _buildMemberCard(items[index]),
        );
                  },
                ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final body = switch (_navIndex) {
      0 => _buildDiscoveryTab(favoritesOnly: false),
      1 => _buildCallsPlaceholder(),
      2 => HabeshaGoldChatScreen(
  member: _members.first,
  language: _language,
  initialGoldBalance: _goldBalance,
  onGoldChanged: (nextGold) => setState(() => _goldBalance = nextGold),
  onBack: () {
    if (!mounted) return;
    setState(() => _navIndex = 0);
  },
),
      3 => _buildDiscoveryTab(favoritesOnly: true),
      _ => _buildSettingsPlaceholder(),
    };

           return ValueListenableBuilder<SettingsState>(
      valueListenable: SettingsStore.instance.state,
      builder: (context, settings, _) {
        final isRtl = settings.appLanguage.isRtl;
        return Stack(
          children: [
            Directionality(
              textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
              child: Scaffold(
            backgroundColor: _bgPlum,
            body: SafeArea(bottom: false, child: body),
            bottomNavigationBar: NavigationBar(
              backgroundColor: _surfacePlum,
              indicatorColor: _champagneGold.withValues(alpha: 0.22),
              selectedIndex: _navIndex,
              onDestinationSelected: (index) {
                if (index == 4 && widget.onOpenSettings != null) {
                  widget.onOpenSettings!();
                  return;
                }
                setState(() => _navIndex = index);
              },
             destinations: [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined, color: _textMuted),
            selectedIcon: Icon(Icons.explore, color: _champagneGold),
            label: AppCopy.of(settings.appLanguage, 'navHome'),
          ),
          NavigationDestination(
            icon: Icon(Icons.call_outlined, color: _textMuted),
            selectedIcon: Icon(Icons.call, color: _champagneGold),
            label: AppCopy.of(settings.appLanguage, 'navCalls'),
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline, color: _textMuted),
            selectedIcon: Icon(Icons.chat_bubble, color: _champagneGold),
            label: AppCopy.of(settings.appLanguage, 'navChat'),
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border, color: _textMuted),
            selectedIcon: Icon(Icons.favorite, color: _champagneGold),
            label: AppCopy.of(settings.appLanguage, 'navFavorites'),
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined, color: _textMuted),
            selectedIcon: Icon(Icons.settings, color: _champagneGold),
            label: AppCopy.of(settings.appLanguage, 'navSettings'),
          ),
        ],
            ),
              ),
        ),
      
       if (_floatingAvatarEnabled)
  Positioned(
    left: _avatarOffset.dx,
    top: _avatarOffset.dy,
    child: GestureDetector(
      onPanUpdate: (details) {
        final size = MediaQuery.of(context).size;
        const avatarSize = 46.0;
        const navBarHeight = 80.0;
        setState(() {
          final next = _avatarOffset + details.delta;
          _avatarOffset = Offset(
            next.dx.clamp(8.0, (size.width - avatarSize - 8.0).clamp(8.0, double.infinity)),
            next.dy.clamp(8.0, (size.height - avatarSize - navBarHeight).clamp(8.0, double.infinity)),
          );
        });
      },
      child: Material(
        color: Colors.transparent,
        elevation: 6,
        shape: const CircleBorder(),
        child: _buildInteractiveMyAvatar(size: 46, showMoveHint: true),
      ),
    ),
  ),
      ],
    );
  }
           );
  }
  Widget _buildCallsPlaceholder() {
    return ListView.separated(
      padding: const EdgeInsets.all(14),
      itemCount: _members.length,
      separatorBuilder: (_, _) => const Divider(color: Colors.white12),
      itemBuilder: (_, index) {
        final m = _members[index];
       return ListTile(
          tileColor: _surfacePlum,
          splashColor: _champagneGold.withValues(alpha: 0.16),
          onTap: () => _openProfileSheet(m),
          leading: _MemberPortrait(
            member: m,
            width: 44,
            height: 44,
            borderRadius: BorderRadius.circular(22),
          ),
          title: Text(
            m.name,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
            '${m.city}, ${m.country}',
            style: const TextStyle(color: _textMuted, fontSize: 12),
          ),
          trailing: IconButton(
            icon: const Icon(Icons.call, color: _champagneGold),
            tooltip: 'Connect with ${m.name}',
            onPressed: () => _openConnectChooserFromTab(m),
          ),
        );
      },
    );
  }

Widget _buildSettingsPlaceholder() {
  return const SettingsScreen();
}
}

class _MiniActionButton extends StatelessWidget {
  const _MiniActionButton({
    required this.tooltip,
    required this.icon,
    required this.onTap,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(5),
         child: Icon(icon, size: 16, color: Color(0xFFE6C27A)),
        ),
      ),
    );
  }
}

class _MemberPortrait extends StatelessWidget {
  const _MemberPortrait({
    required this.member,
    required this.borderRadius,
    this.width,
    this.height,
  });

  final HabeshaChatMember member;
  final BorderRadius borderRadius;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final initials = member.name
        .split(' ')
        .where((p) => p.isNotEmpty)
        .take(2)
        .map((p) => p[0].toUpperCase())
        .join();

    final accent = member.isMale
        ? const Color(0xFF4C2854)
        : const Color(0xFF5A2548);

    return ClipRRect(
      borderRadius: borderRadius,
      child: SizedBox(
        width: width,
        height: height,
        child: Image.asset(
          member.assetPath,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => Container(
            color: accent,
            alignment: Alignment.center,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  initials,
                  style: const TextStyle(
                    color: Color(0xFFF3D999),
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  member.isMale ? 'EH' : 'HG',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 10,
                    letterSpacing: 1.1,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
