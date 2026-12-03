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
}