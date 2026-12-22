import 'package:flutter/material.dart';
import '../widgets/app_end_footer.dart';
import 'chat_screen.dart';

enum _DiscoveryFilter { all, ethiopia, canada, usa, live }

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
    ),
  ];

  final TextEditingController _searchController = TextEditingController();
  final Set<String> _favoriteIds = <String>{'selam_26', 'dawit_29'};

  late int _goldBalance;
  int _navIndex = 0;
  _DiscoveryFilter _filter = _DiscoveryFilter.all;
  HabeshaChatLanguage _language = HabeshaChatLanguage.english;
  String _query = '';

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
    if (_goldBalance < cost) {
      _showToast('Not enough Gold to send a gift.');
      return;
    }
    setState(() => _goldBalance -= cost);
    _showToast('Sent Jebena Buna ($cost Gold) to ${member.name}');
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
            padding: const EdgeInsets.all(20),
            child: Column(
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
                        Navigator.of(sheetContext).pop();
                      },
                    ),
                  ],
                ),
                _MemberPortrait(
                  member: member,
                  height: 132,
                  width: 132,
                  borderRadius: BorderRadius.circular(22),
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
                  style: const TextStyle(color: _textMuted, fontSize: 13),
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
                          _showToast('Calling ${member.name}...');
                        },
                        icon: const Icon(Icons.call, size: 17),
                        label: const Text('Call'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: _champagneGold,
                          foregroundColor: _bgPlum,
                          shape: const StadiumBorder(),
                        ),
                        onPressed: () {
                          Navigator.of(sheetContext).pop();
                          _openChat(member);
                        },
                        icon: const Icon(Icons.chat_bubble, size: 17),
                        label: const Text('Chat'),
                      ),
                    ),
                    const SizedBox(width: 8),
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
                        label: const Text('Gift'),
                      ),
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

  Widget _buildTopHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
      child: Column(
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Habesha Gold',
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
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: _champagneGold,
                  foregroundColor: _bgPlum,
                  visualDensity: VisualDensity.compact,
                  shape: const StadiumBorder(),
                ),
                onPressed: () => _showToast('Starting live room...'),
                icon: const Icon(Icons.sensors, size: 16),
                label: const Text(
                  'Go Live',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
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
                      '$_goldBalance Gold',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              PopupMenuButton<HabeshaChatLanguage>(
                tooltip: 'Language',
                color: _surfacePlum,
                initialValue: _language,
                onSelected: (lang) => setState(() => _language = lang),
                itemBuilder: (_) => HabeshaChatLanguage.values
                    .map(
                      (lang) => PopupMenuItem<HabeshaChatLanguage>(
                        value: lang,
                        child: Text(
                          lang.label,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    )
                    .toList(),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: _surfacePlum,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                      color: _champagneGold.withValues(alpha: 0.4),
                    ),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.language, size: 15, color: _champagneGold),
                      Icon(
                        Icons.arrow_drop_down,
                        size: 16,
                        color: _goldBright,
                      ),
                    ],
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
          const SizedBox(height: 10),
          SizedBox(
            height: 36,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: _DiscoveryFilter.values.map((item) {
                final selected = _filter == item;
                final label = switch (item) {
                  _DiscoveryFilter.all => 'All',
                  _DiscoveryFilter.ethiopia => 'Ethiopia',
                  _DiscoveryFilter.canada => 'Canada',
                  _DiscoveryFilter.usa => 'USA',
                  _DiscoveryFilter.live => 'Live',
                };
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(label),
                    selected: selected,
                    showCheckmark: false,
                    selectedColor: _champagneGold,
                    backgroundColor: _surfacePlum,
                    side: BorderSide(
                      color: selected
                          ? _champagneGold
                          : _champagneGold.withValues(alpha: 0.35),
                    ),
                    labelStyle: TextStyle(
                      color: selected ? _bgPlum : Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                    shape: const StadiumBorder(),
                    onSelected: (_) => setState(() => _filter = item),
                  ),
                );
              }).toList(),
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
                    return GridView.builder(
                      padding: const EdgeInsets.fromLTRB(12, 4, 12, 16),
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
        ),
      3 => _buildDiscoveryTab(favoritesOnly: true),
      _ => _buildSettingsPlaceholder(),
    };

    return Directionality(
      textDirection: _language.isRtl ? TextDirection.rtl : TextDirection.ltr,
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
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.explore_outlined, color: _textMuted),
              selectedIcon: Icon(Icons.explore, color: _champagneGold),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.call_outlined, color: _textMuted),
              selectedIcon: Icon(Icons.call, color: _champagneGold),
              label: 'Calls',
            ),
            NavigationDestination(
              icon: Icon(Icons.chat_bubble_outline, color: _textMuted),
              selectedIcon: Icon(Icons.chat_bubble, color: _champagneGold),
              label: 'Chat',
            ),
            NavigationDestination(
              icon: Icon(Icons.favorite_border, color: _textMuted),
              selectedIcon: Icon(Icons.favorite, color: _champagneGold),
              label: 'Favorites',
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined, color: _textMuted),
              selectedIcon: Icon(Icons.settings, color: _champagneGold),
              label: 'Settings',
            ),
          ],
        ),
      ),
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
            onPressed: () => _showToast('Calling ${m.name}...'),
          ),
        );
      },
    );
  }

 Widget _buildSettingsPlaceholder() {
  return ListView(
    padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
    children: [
      const SizedBox(height: 24),
      Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.settings, color: _champagneGold, size: 42),
            const SizedBox(height: 12),
            const Text(
             'Habesha Gold Settings',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Language: ${_language.label} • Balance: $_goldBalance Gold',
            style: TextStyle(color: _textMuted),
          ),
        ],
      ),
    ),
    const SizedBox(height: 32),
   AppEndFooter(
  onHelp: () {},
  onPrivacy: () {},
  onSignOut: () {},
),
  ],
);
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