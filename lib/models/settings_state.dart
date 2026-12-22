import 'package:flutter/foundation.dart';
import 'app_language.dart';

export 'app_language.dart';

enum ServerRegion {
  auto('Auto'),
  euCentral('EU Central'),
  usEast('US East'),
  meSouth('ME South');

  final String label;
  const ServerRegion(this.label);
}

@immutable
class SettingsState {
  final AppLanguage appLanguage;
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
  final int pingMs;
  final ServerRegion serverRegion;
  final bool autoTranslateChats;
  final bool highContrast;
  final int recentReceiptsCount;

  const SettingsState({
    this.appLanguage = AppLanguage.english,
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
    this.pingMs = 45,
    this.serverRegion = ServerRegion.auto,
    this.autoTranslateChats = false,
    this.highContrast = false,
    this.recentReceiptsCount = 0,
  });

  SettingsState copyWith({
    AppLanguage? appLanguage,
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
    int? pingMs,
    ServerRegion? serverRegion,
    bool? autoTranslateChats,
    bool? highContrast,
    int? recentReceiptsCount,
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
      pingMs: pingMs ?? this.pingMs,
      serverRegion: serverRegion ?? this.serverRegion,
      autoTranslateChats: autoTranslateChats ?? this.autoTranslateChats,
      highContrast: highContrast ?? this.highContrast,
      recentReceiptsCount: recentReceiptsCount ?? this.recentReceiptsCount,
    );
  }
}
