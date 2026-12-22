import 'package:flutter/foundation.dart';

@immutable
class SettingsState {
  final String appLanguage;
  final int goldBalance;
  final String displayName;
  final String relationshipIntent;
  final String cityOrCountry;
  final bool isPhotoOrIdVerified;
  final bool confirmBeforeGoldGifts;
  final bool hideOnlineStatus;
  final bool hideLastSeen;
  final bool hideCityLocation;
  final int blockedUsersCount;
  final int mutedUsersCount;
  final bool lowBandwidthMode;

  const SettingsState({
    this.appLanguage = 'English',
    this.goldBalance = 0,
    this.displayName = 'Member',
    this.relationshipIntent = 'Dating',
    this.cityOrCountry = 'Addis Ababa, ET',
    this.isPhotoOrIdVerified = false,
    this.confirmBeforeGoldGifts = true,
    this.hideOnlineStatus = false,
    this.hideLastSeen = false,
    this.hideCityLocation = false,
    this.blockedUsersCount = 0,
    this.mutedUsersCount = 0,
    this.lowBandwidthMode = false,
  });

  SettingsState copyWith({
    String? appLanguage,
    int? goldBalance,
    String? displayName,
    String? relationshipIntent,
    String? cityOrCountry,
    bool? isPhotoOrIdVerified,
    bool? confirmBeforeGoldGifts,
    bool? hideOnlineStatus,
    bool? hideLastSeen,
    bool? hideCityLocation,
    int? blockedUsersCount,
    int? mutedUsersCount,
    bool? lowBandwidthMode,
  }) {
    return SettingsState(
      appLanguage: appLanguage ?? this.appLanguage,
      goldBalance: goldBalance ?? this.goldBalance,
      displayName: displayName ?? this.displayName,
      relationshipIntent: relationshipIntent ?? this.relationshipIntent,
      cityOrCountry: cityOrCountry ?? this.cityOrCountry,
      isPhotoOrIdVerified: isPhotoOrIdVerified ?? this.isPhotoOrIdVerified,
      confirmBeforeGoldGifts: confirmBeforeGoldGifts ?? this.confirmBeforeGoldGifts,
      hideOnlineStatus: hideOnlineStatus ?? this.hideOnlineStatus,
      hideLastSeen: hideLastSeen ?? this.hideLastSeen,
      hideCityLocation: hideCityLocation ?? this.hideCityLocation,
      blockedUsersCount: blockedUsersCount ?? this.blockedUsersCount,
      mutedUsersCount: mutedUsersCount ?? this.mutedUsersCount,
      lowBandwidthMode: lowBandwidthMode ?? this.lowBandwidthMode,
    );
  }
}
