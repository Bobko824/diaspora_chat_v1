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
enum VoiceNoteCodec {
  opus('Opus'),
  aac('AAC'),
  amr('AMR');

  final String label;
  const VoiceNoteCodec(this.label);
}
enum MessagePermission {
  everyone('Everyone'),
  matchesOnly('Matches only'),
  nobody('Nobody');

  final String label;
  const MessagePermission(this.label);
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
 final VoiceNoteCodec voiceNoteCodec;
  final double localCacheMb;
  final bool lightMode2G;
  final int dataSaverCap;
  final String connectionStatus;
  final MessagePermission whoCanMessage;
  final bool readReceipts;
  final bool typingIndicators;
  final bool audioOnlyCallsFirst;
  final String linkedPhone;
  final String linkedEmail;
  final bool smsOtpFallbackEnabled;
  final bool snoozedDiscovery;
  final bool discoveryEnabled;
  final String regionFilter;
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
      this.voiceNoteCodec = VoiceNoteCodec.opus,
      this.localCacheMb = 0.0,
      this.lightMode2G = false,
      this.dataSaverCap = 0,
      this.connectionStatus = 'Online',
    this.whoCanMessage = MessagePermission.everyone,
    this.readReceipts = true,
    this.typingIndicators = true,
    this.audioOnlyCallsFirst = false,
    this.linkedPhone = '',
    this.linkedEmail = '',
    this.smsOtpFallbackEnabled = false,
    this.snoozedDiscovery = false,
    this.discoveryEnabled = true,
    this.regionFilter = 'All',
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
    VoiceNoteCodec? voiceNoteCodec,
    double? localCacheMb,
    bool? lightMode2G,
    int? dataSaverCap,
    String? connectionStatus,
    MessagePermission? whoCanMessage,
    bool? readReceipts,
    bool? typingIndicators,
    bool? audioOnlyCallsFirst,
    String? linkedPhone,
    String? linkedEmail,
    bool? smsOtpFallbackEnabled,
    bool? snoozedDiscovery,
    bool? discoveryEnabled,
    String? regionFilter,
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
      voiceNoteCodec: voiceNoteCodec ?? this.voiceNoteCodec,
      localCacheMb: localCacheMb ?? this.localCacheMb,
      lightMode2G: lightMode2G ?? this.lightMode2G,
      dataSaverCap: dataSaverCap ?? this.dataSaverCap,
      connectionStatus: connectionStatus ?? this.connectionStatus,
      whoCanMessage: whoCanMessage ?? this.whoCanMessage,
      readReceipts: readReceipts ?? this.readReceipts,
      typingIndicators: typingIndicators ?? this.typingIndicators,
      audioOnlyCallsFirst: audioOnlyCallsFirst ?? this.audioOnlyCallsFirst,
      linkedPhone: linkedPhone ?? this.linkedPhone,
      linkedEmail: linkedEmail ?? this.linkedEmail,
      smsOtpFallbackEnabled: smsOtpFallbackEnabled ?? this.smsOtpFallbackEnabled,
      snoozedDiscovery: snoozedDiscovery ?? this.snoozedDiscovery,
      discoveryEnabled: discoveryEnabled ?? this.discoveryEnabled,
      regionFilter: regionFilter ?? this.regionFilter,
    );
  }
}
