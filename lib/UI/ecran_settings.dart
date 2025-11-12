
import 'package:flutter/material.dart';
import 'package:settings_ui/settings_ui.dart';
import 'package:provider/provider.dart';
import '../ViewModel/settings_viewmodel.dart';
import '../UI/my_theme.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

import 'detail.dart';

class EcranSettings extends StatefulWidget {
  const EcranSettings({super.key});

  @override
  State<EcranSettings> createState() => _EcranSettingsState();
}

class _EcranSettingsState extends State<EcranSettings> {
  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<SettingViewModel>(context);

    return Center(
      child: SettingsList(
        darkTheme: SettingsThemeData(
          settingsListBackground: MyTheme.dark().scaffoldBackgroundColor,
          settingsSectionBackground: MyTheme.dark().scaffoldBackgroundColor,
        ),
        lightTheme: SettingsThemeData(
          settingsListBackground: MyTheme.light().scaffoldBackgroundColor,
          settingsSectionBackground: MyTheme.light().scaffoldBackgroundColor,
        ),
        sections: [
          SettingsSection(
            title: const Text('Thème'),
            tiles: [
              SettingsTile.switchTile(
                initialValue: viewModel.isDark,
                onToggle: (value) {
                  viewModel.isDark = value;
                },
                leading: const Icon(Icons.invert_colors),
                title: const Text('Mode sombre'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
