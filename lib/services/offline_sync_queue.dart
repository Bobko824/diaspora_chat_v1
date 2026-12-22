class OfflineSyncQueue {
  OfflineSyncQueue._();
  static final OfflineSyncQueue instance = OfflineSyncQueue._();

  int pendingCount = 0;

  Future<int> retrySyncNow() async {
    final flushed = pendingCount;
    pendingCount = 0;
    return flushed;
  }
}
