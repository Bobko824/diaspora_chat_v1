class DemoGroupMember {
  final String name;
  final String originLabel; // e.g., 'Addis Ababa - Bole' or 'Gurage Village'
  final String backgroundType; // 'City' or 'Village'
  final String roleOrNote;
  final String avatarAsset;
  final bool isDemoSlot; // true until replaced by real user data

  const DemoGroupMember({
    required this.name,
    required this.originLabel,
    required this.backgroundType,
    required this.roleOrNote,
    required this.avatarAsset,
    this.isDemoSlot = true,
  });
}

class DemoSubGroup {
  final String id;
  final String country; // 'Ethiopia' or 'Canada'
  final String name; // 'Addis Ababa' under 'Ethiopia'
  final String iconAsset;
  final List<DemoGroupMember> members;
  final List<String> starterMessages;

  const DemoSubGroup({
    required this.id,
    required this.country,
    required this.name,
    required this.iconAsset,
    required this.members,
    required this.starterMessages,
  });
}

final List<DemoSubGroup> kDemoSubGroups = [
  DemoSubGroup(
    id: 'addis_ababa',
    country: 'Ethiopia',
    name: 'Addis Ababa',
    iconAsset: 'https://images.unsplash.com/photo-1531123897727-8f129e1688ce?w=400',
    members: [
      DemoGroupMember(
        name: 'Selamawit Bekele',
        originLabel: 'Addis Ababa - Bole',
        backgroundType: 'City',
        roleOrNote: 'Community host',
        avatarAsset: 'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=400',
      ),
      DemoGroupMember(
        name: 'Hana Demissie',
        originLabel: 'Addis Ababa - Piazza',
        backgroundType: 'City',
        roleOrNote: 'University student',
        avatarAsset: 'https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?w=400',
      ),
      DemoGroupMember(
        name: 'Marta Tadesse',
        originLabel: 'Addis Ababa - Kazanchis',
        backgroundType: 'City',
        roleOrNote: 'Designer',
        avatarAsset: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400',
      ),
      DemoGroupMember(
        name: 'Tigist Alemu',
        originLabel: 'Gurage Village',
        backgroundType: 'Village',
        roleOrNote: 'Local grower',
        avatarAsset: 'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=400',
      ),
      DemoGroupMember(
        name: 'Zenebech Kebede',
        originLabel: 'Debre Zeit Village',
        backgroundType: 'Village',
        roleOrNote: 'Craft & coffee host',
        avatarAsset: 'https://images.unsplash.com/photo-1487412720507-e7ab37603c6f?w=400',
      ),
      DemoGroupMember(
        name: 'Aster Mengistu',
        originLabel: 'Debre Berhan Village',
        backgroundType: 'Village',
        roleOrNote: 'Rural community member',
        avatarAsset: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=400',
      ),
      DemoGroupMember(
        name: 'Genet Worku',
        originLabel: 'Addis Ababa - Megenagna',
        backgroundType: 'City',
        roleOrNote: 'Organizer',
        avatarAsset: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=400',
      ),
    ],
    starterMessages: [
      'Welcome to Addis Ababa & village circle! Tap a member to message directly.',
    ],
  ),
  DemoSubGroup(
    id: 'ethiopia_all',
    country: 'Ethiopia',
    name: 'Ethiopia',
    iconAsset: 'https://images.unsplash.com/photo-1531123897727-8f129e1688ce?w=400',
    members: [
      DemoGroupMember(
        name: 'Hana Demissie',
        originLabel: 'Addis Ababa',
        backgroundType: 'City',
        roleOrNote: 'Youth & student connect',
        avatarAsset: 'https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?w=400',
      ),
      DemoGroupMember(
        name: 'Tigist Alemu',
        originLabel: 'Gurage Village',
        backgroundType: 'Village',
        roleOrNote: 'Local harvest host',
        avatarAsset: 'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=400',
      ),
    ],
    starterMessages: [
      'Ethiopia group active — city and village members ready.',
    ],
  ),
  DemoSubGroup(
    id: 'habesha_women',
    country: 'Ethiopia',
    name: 'Habesha Women',
    iconAsset: 'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=400',
    members: [
      DemoGroupMember(
        name: 'Selamawit Bekele',
        originLabel: 'Addis Ababa - Bole',
        backgroundType: 'City',
        roleOrNote: 'Community host',
        avatarAsset: 'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=400',
      ),
      DemoGroupMember(
        name: 'Zenebech Kebede',
        originLabel: 'Debre Zeit Village',
        backgroundType: 'Village',
        roleOrNote: 'Craft & coffee host',
        avatarAsset: 'https://images.unsplash.com/photo-1487412720507-e7ab37603c6f?w=400',
      ),
    ],
    starterMessages: [
      'Habesha Women group open for conversation.',
    ],
  ),
  DemoSubGroup(
    id: 'canada_group',
    country: 'Canada',
    name: 'Canadian Group',
    iconAsset: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400',
    members: [
      DemoGroupMember(
        name: 'Binyam Tesfaye',
        originLabel: 'Edmonton, AB',
        backgroundType: 'City',
        roleOrNote: 'Ethiopian-Canadian (90% Habesha)',
        avatarAsset: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400',
      ),
      DemoGroupMember(
        name: 'Yared Mekonnen',
        originLabel: 'Vancouver, BC',
        backgroundType: 'City',
        roleOrNote: 'Ethiopian-Canadian (90% Habesha)',
        avatarAsset: 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=400',
      ),
      DemoGroupMember(
        name: 'Elias Haile',
        originLabel: 'Toronto, ON',
        backgroundType: 'City',
        roleOrNote: 'Ethiopian-Canadian (90% Habesha)',
        avatarAsset: 'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?w=400',
      ),
      DemoGroupMember(
        name: 'Samuel Kebede',
        originLabel: 'Winnipeg, MB',
        backgroundType: 'City',
        roleOrNote: 'Ethiopian-Canadian (90% Habesha)',
        avatarAsset: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400',
      ),
      DemoGroupMember(
        name: 'Kenji Takahashi',
        originLabel: 'Vancouver, BC',
        backgroundType: 'City',
        roleOrNote: 'Asian-Canadian (10% diverse mix)',
        avatarAsset: 'https://images.unsplash.com/photo-1504257432389-52343af06ae3?w=400',
      ),
    ],
    starterMessages: [
      'Canadian Group active — 90% Habesha / Ethiopian-Canadian and 10% diverse mix.',
    ],
  ),
  DemoSubGroup(
    id: 'alberta',
    country: 'Canada',
    name: 'Alberta',
    iconAsset: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400',
    members: [
      DemoGroupMember(
        name: 'Binyam Tesfaye',
        originLabel: 'Edmonton, AB',
        backgroundType: 'City',
        roleOrNote: 'Ethiopian-Canadian',
        avatarAsset: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400',
      ),
      DemoGroupMember(
        name: 'Robel Assefa',
        originLabel: 'Calgary, AB',
        backgroundType: 'City',
        roleOrNote: 'Ethiopian-Canadian',
        avatarAsset: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400',
      ),
    ],
    starterMessages: [
      'Alberta group open — Edmonton & Calgary.',
    ],
  ),
  DemoSubGroup(
    id: 'british_columbia',
    country: 'Canada',
    name: 'British Columbia',
    iconAsset: 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=400',
    members: [
      DemoGroupMember(
        name: 'Yared Mekonnen',
        originLabel: 'Vancouver, BC',
        backgroundType: 'City',
        roleOrNote: 'Ethiopian-Canadian',
        avatarAsset: 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=400',
      ),
      DemoGroupMember(
        name: 'Carlos Mendoza',
        originLabel: 'Surrey, BC',
        backgroundType: 'City',
        roleOrNote: 'Mexican-Canadian (10% mix)',
        avatarAsset: 'https://images.unsplash.com/photo-1492562080023-ab3db95bfbce?w=400',
      ),
    ],
    starterMessages: [
      'British Columbia group open — Vancouver & BC.',
    ],
  ),
  DemoSubGroup(
    id: 'ontario',
    country: 'Canada',
    name: 'Ontario',
    iconAsset: 'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?w=400',
    members: [
      DemoGroupMember(
        name: 'Elias Haile',
        originLabel: 'Toronto, ON',
        backgroundType: 'City',
        roleOrNote: 'Ethiopian-Canadian',
        avatarAsset: 'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?w=400',
      ),
      DemoGroupMember(
        name: 'Nahom Gebre',
        originLabel: 'Ottawa, ON',
        backgroundType: 'City',
        roleOrNote: 'Ethiopian-Canadian',
        avatarAsset: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400',
      ),
    ],
    starterMessages: [
      'Ontario group open — Toronto & Ottawa.',
    ],
  ),
  DemoSubGroup(
    id: 'manitoba',
    country: 'Canada',
    name: 'Manitoba',
    iconAsset: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400',
    members: [
      DemoGroupMember(
        name: 'Samuel Kebede',
        originLabel: 'Winnipeg, MB',
        backgroundType: 'City',
        roleOrNote: 'Ethiopian-Canadian',
        avatarAsset: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400',
      ),
      DemoGroupMember(
        name: 'Liam Runningdeer',
        originLabel: 'Winnipeg, MB',
        backgroundType: 'City',
        roleOrNote: 'Indigenous Canadian (10% mix)',
        avatarAsset: 'https://images.unsplash.com/photo-1504257432389-52343af06ae3?w=400',
      ),
    ],
    starterMessages: [
      'Manitoba group open — Winnipeg.',
    ],
  ),
];