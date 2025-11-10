import 'package:flutter/material.dart';
import '../repository/settings_repository.dart';

class SettingViewModel extends ChangeNotifier {
  late bool _isDark;
  late SettingRepository _settingRepository;

  bool get isDark => _isDark;

  SettingViewModel() {
    _isDark = false;
    _settingRepository = SettingRepository();
    getSettings();
  }

  // Modifier le thème et sauvegarder la préférence
  set isDark(bool value) {
    _isDark = value;
    _settingRepository.saveSettings(value);
    notifyListeners();
  }

  // Charger la préférence sauvegardée
  getSettings() async {
    _isDark = await _settingRepository.getSettings();
    notifyListeners();
  }
}
