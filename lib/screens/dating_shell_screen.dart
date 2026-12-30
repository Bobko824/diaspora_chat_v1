import 'package:flutter/material.dart';
import '../copy/app_copy.dart';
import '../models/dating_models.dart';
import '../theme/app_theme.dart';
import 'chat_thread_screen.dart';
import '../models/settings_state.dart';
import '../services/settings_store.dart';
class DatingShellScreen extends StatefulWidget {
  const DatingShellScreen({super.key});

  @override
  State<DatingShellScreen> createState() => _DatingShellScreenState();
}

class _DatingShellScreenState extends State<DatingShellScreen> {
  int _tabIndex = 0;
  int _discoverIndex = 0;
  final List<DatingProfile> _matches = [];
  final List<DatingProfile> _profiles = const [
    DatingProfile(
      id: 'p_selam',
      name: 'Selam',
      age: 26,
      city: 'Addis Ababa',
      country: 'Ethiopia',
      localTimeLabel: '09:50 AM EAT',
      languages: ['Amharic', 'English'],
      intention: 'Intentional relationship leading to marriage',
      lifestyle: 'Morning buna, weekend walks, close to family',
      promptQuestion: 'Sunday afternoon ideal',
      promptAnswer: 'Fresh coffee in Bole and an unhurried talk about life.',
      isDiaspora: false,
    ),
    DatingProfile(
      id: 'p_dawit',
      name: 'Dawit',
      age: 29,
      city: 'Edmonton',
      country: 'Canada',
      localTimeLabel: '12:50 AM MST',
      languages: ['Amharic', 'English'],
      intention: 'Long-term partnership rooted in shared values',
      lifestyle: 'Software engineer, gym mornings, weekend road trips',
      promptQuestion: 'What I value most',
      promptAnswer: 'Honesty, warmth, and building a calm home together.',
      isDiaspora: true,
    ),
    DatingProfile(
      id: 'p_nahom',
      name: 'Nahom',
      age: 31,
      city: 'Toronto',
      country: 'Canada',
      localTimeLabel: '02:50 AM EST',
      languages: ['Tigrinya', 'Amharic', 'English'],
      intention: 'Looking for a serious, respectful partner',
      lifestyle: 'Healthcare worker, Sunday church, loves cooking',
      promptQuestion: 'First conversation starter',
      promptAnswer: 'Which Ethiopian dish do you never get tired of?',
      isDiaspora: true,
    ),
  ];

  void _handleConnect(DatingProfile profile) {
    setState(() {
      if (!_matches.any((m) => m.id == profile.id)) {
        _matches.add(profile);
      }
      if (_discoverIndex < _profiles.length - 1) {
        _discoverIndex++;
      } else {
        _discoverIndex = 0;
      }
    });
  }

  void _handlePass() {
    setState(() {
      if (_discoverIndex < _profiles.length - 1) {
        _discoverIndex++;
      } else {
        _discoverIndex = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
  _buildDiscoverTab(),
  _buildMatchesTab(),
  _buildChatsTab(),

];

    return ValueListenableBuilder<SettingsState>(
      valueListenable: SettingsStore.instance.state,
      builder: (context, settings, _) {
        final lang = settings.appLanguage;
        return Scaffold(
          body: SafeArea(child: pages[_tabIndex]),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _tabIndex,
            onDestinationSelected: (idx) => setState(() => _tabIndex = idx),
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.explore_outlined),
                selectedIcon: const Icon(Icons.explore),
                label: AppCopy.of(lang, 'navDiscover'),
              ),
              NavigationDestination(
                icon: const Icon(Icons.favorite_border),
                selectedIcon: const Icon(Icons.favorite),
                label: AppCopy.of(lang, 'navMatches'),
              ),
              NavigationDestination(
                icon: const Icon(Icons.chat_bubble_outline),
                selectedIcon: const Icon(Icons.chat_bubble),
                label: AppCopy.of(lang, 'navChats'),
              ),
              NavigationDestination(
                icon: const Icon(Icons.person_outline),
                selectedIcon: const Icon(Icons.person),
                label: AppCopy.of(lang, 'navProfile'),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDiscoverTab() {
    final profile = _profiles[_discoverIndex];
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            AppCopy.discoverTitle,
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 2),
          const Text(
            AppCopy.discoverSubtitle,
            style: TextStyle(color: HabeshaConnectTheme.mutedInk, fontSize: 13),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${profile.name}, ${profile.age}',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: HabeshaConnectTheme.softSand,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${profile.city} · ${profile.country}',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: HabeshaConnectTheme.terracotta,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Local time: ${profile.localTimeLabel}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: HabeshaConnectTheme.mutedInk,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: profile.languages
                          .map(
                            (lang) => Chip(
                              label: Text(lang),
                              backgroundColor: HabeshaConnectTheme.warmIvory,
                              side: const BorderSide(
                                color: HabeshaConnectTheme.hairline,
                              ),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 16),
                    _InfoRow(label: 'Intention', value: profile.intention),
                    const SizedBox(height: 10),
                    _InfoRow(label: 'Lifestyle', value: profile.lifestyle),
                    const Spacer(),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: HabeshaConnectTheme.warmIvory,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: HabeshaConnectTheme.hairline),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            profile.promptQuestion,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: HabeshaConnectTheme.warmGold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            profile.promptAnswer,
                            style: const TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: _handlePass,
                            child:Text(AppCopy.passAction),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: HabeshaConnectTheme.terracotta,
                            ),
                            onPressed: () => _handleConnect(profile),
                            child:Text(AppCopy.connectAction),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMatchesTab() {
    final list = _matches.isEmpty ? _profiles.take(2).toList() : _matches;
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: list.length + 1,
     separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        if (index == 0) {
          return const Text(
            'Matches',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
          );
        }
        final p = list[index - 1];
        return Card(
          child: ListTile(
            title: Text('${p.name}, ${p.age}'),
            subtitle: Text('${p.city}, ${p.country} · ${p.localTimeLabel}'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChatThreadScreen(partner: p),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildChatsTab() {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _profiles.length + 1,
    separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        if (index == 0) {
          return const Text(
            'Conversations',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
          );
        }
        final p = _profiles[index - 1];
        return Card(
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: HabeshaConnectTheme.softSand,
              foregroundColor: HabeshaConnectTheme.terracotta,
              child: Text(p.name[0]),
            ),
            title: Text(p.name),
            subtitle: Text('${p.city} · ${p.promptAnswer}'),
            trailing: Text(
              p.localTimeLabel,
              style: const TextStyle(
                fontSize: 11,
                color: HabeshaConnectTheme.mutedInk,
              ),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChatThreadScreen(partner: p),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: HabeshaConnectTheme.mutedInk,
          ),
        ),
        const SizedBox(height: 2),
        Text(value, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}