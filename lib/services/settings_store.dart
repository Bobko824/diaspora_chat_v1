import 'package:flutter/foundation.dart';
import '../models/settings_state.dart';

class SettingsStore {
  SettingsStore._();
  static final SettingsStore instance = SettingsStore._();

  final ValueNotifier<SettingsState> state =
      ValueNotifier<SettingsState>(const SettingsState());

  void update(SettingsState Function(SettingsState current)transform) {
    state.value = transform(state.value);
  }
  void topUpGold(int amount) {
    update(
      (current) => current.copyWith(goldBalance: current.goldBalance + amount),
    );
  }
  void clearMediaCache() {
  update((current) => current.copyWith(localCacheMb: 0));
}

void setLightMode2G(bool enabled) {
  update((current) => current.copyWith(lightMode2G: enabled));
}
}
