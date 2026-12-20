import 'dart:convert';
enum DiasporaRegion {
  all('All Communities'),
  canada('Canada'),
  europe('Europe'),
  us('United States'),
  ethiopia('Ethiopia');

  const DiasporaRegion(this.label);
  final String label;
}

class GabataSettings {
  const GabataSettings({
    this.regionFocus = DiasporaRegion.all,
    this.womenCircleOnly = false,
    this.showReadReceipts = true,
    this.showTypingIndicator = true,
    this.compactBubbles = false,
    this.hideOnlineStatus = false,
    this.strictInAppChatOnly = true,
    this.linkedDeviceCount = 0,
    this.pendingPairingCode,
    this.futureFeaturesEnabled = const <String, bool>{
      'voice_notes': false,
      'circles_channels': false,
      'cloud_backup_sync': false,
      'community_moderation': true,
    },
  });

  final DiasporaRegion regionFocus;
  final bool womenCircleOnly;
  final bool showReadReceipts;
  final bool showTypingIndicator;
  final bool compactBubbles;
  final bool hideOnlineStatus;
  final bool strictInAppChatOnly;
  final int linkedDeviceCount;
  final String? pendingPairingCode;
  final Map<String, bool> futureFeaturesEnabled;

  GabataSettings copyWith({
    DiasporaRegion? regionFocus,
    bool? womenCircleOnly,
    bool? showReadReceipts,
    bool? showTypingIndicator,
    bool? compactBubbles,
    bool? hideOnlineStatus,
    bool? strictInAppChatOnly,
    int? linkedDeviceCount,
    String? pendingPairingCode,
    bool clearPendingPairingCode = false,
    Map<String, bool>? futureFeaturesEnabled,
  }) {
    return GabataSettings(
      regionFocus: regionFocus ?? this.regionFocus,
      womenCircleOnly: womenCircleOnly ?? this.womenCircleOnly,
      showReadReceipts: showReadReceipts ?? this.showReadReceipts,
      showTypingIndicator: showTypingIndicator ?? this.showTypingIndicator,
      compactBubbles: compactBubbles ?? this.compactBubbles,
      hideOnlineStatus: hideOnlineStatus ?? this.hideOnlineStatus,
      strictInAppChatOnly: strictInAppChatOnly ?? this.strictInAppChatOnly,
      linkedDeviceCount: linkedDeviceCount ?? this.linkedDeviceCount,
      pendingPairingCode: clearPendingPairingCode
          ? null
          : (pendingPairingCode ?? this.pendingPairingCode),
      futureFeaturesEnabled: futureFeaturesEnabled ??
          Map<String, bool>.from(this.futureFeaturesEnabled),
    );
  }
  Map<String, dynamic> toMap() {
  return {
    'regionFocus': regionFocus.name,
    'womenCircleOnly': womenCircleOnly,
    'showReadReceipts': showReadReceipts,
    'showTypingIndicator': showTypingIndicator,
    'compactBubbles': compactBubbles,
    'hideOnlineStatus': hideOnlineStatus,
    'strictInAppChatOnly': strictInAppChatOnly,
    'linkedDeviceCount': linkedDeviceCount,
    'pendingPairingCode': pendingPairingCode,
    'futureFeaturesEnabled': Map<String, bool>.from(futureFeaturesEnabled),
  };
}

factory GabataSettings.fromMap(Map<String, dynamic> map) {
  const defaults = GabataSettings();
  final rawRegion = map['regionFocus'];
  final resolvedRegion = rawRegion is String
      ? DiasporaRegion.values.firstWhere(
          (value) => value.name == rawRegion,
          orElse: () => defaults.regionFocus,
        )
      : defaults.regionFocus;

  final rawFeatures = map['futureFeaturesEnabled'];
  final parsedFeatures = rawFeatures is Map
      ? Map<String, bool>.fromEntries(
          rawFeatures.entries.map(
            (entry) => MapEntry(entry.key.toString(), entry.value == true),
          ),
        )
      : Map<String, bool>.from(defaults.futureFeaturesEnabled);

  return GabataSettings(
    regionFocus: resolvedRegion,
    womenCircleOnly:
        (map['womenCircleOnly'] as bool?) ?? defaults.womenCircleOnly,
    showReadReceipts:
        (map['showReadReceipts'] as bool?) ?? defaults.showReadReceipts,
    showTypingIndicator:
        (map['showTypingIndicator'] as bool?) ?? defaults.showTypingIndicator,
    compactBubbles:
        (map['compactBubbles'] as bool?) ?? defaults.compactBubbles,
    hideOnlineStatus:
        (map['hideOnlineStatus'] as bool?) ?? defaults.hideOnlineStatus,
    strictInAppChatOnly:
        (map['strictInAppChatOnly'] as bool?) ?? defaults.strictInAppChatOnly,
    linkedDeviceCount:
        (map['linkedDeviceCount'] as int?) ?? defaults.linkedDeviceCount,
    pendingPairingCode: map['pendingPairingCode'] as String?,
    futureFeaturesEnabled: parsedFeatures,
  );
}

String toJsonString() => jsonEncode(toMap());

static GabataSettings fromJsonString(String? source) {
  if (source == null || source.trim().isEmpty) {
    return const GabataSettings();
  }
  try {
    final decoded = jsonDecode(source);
    if (decoded is Map<String, dynamic>) {
      return GabataSettings.fromMap(decoded);
    }
    if (decoded is Map) {
      return GabataSettings.fromMap(Map<String, dynamic>.from(decoded));
    }
  } catch (_) {
    // Fall back safely to defaults if stored data is malformed.
  }
  return const GabataSettings();
}
}