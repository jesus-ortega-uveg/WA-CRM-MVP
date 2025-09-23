import '/components/layout/settings_side_menu/settings_side_menu_widget.dart';
import '/components/layout/side_bar/side_bar_widget.dart';
import '/components/settings/settings_preferences/settings_preferences_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'settings_preferences_page_widget.dart'
    show SettingsPreferencesPageWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SettingsPreferencesPageModel
    extends FlutterFlowModel<SettingsPreferencesPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for SideBar component.
  late SideBarModel sideBarModel1;
  // Model for SettingsSideMenu component.
  late SettingsSideMenuModel settingsSideMenuModel;
  // Model for SettingsPreferences component.
  late SettingsPreferencesModel settingsPreferencesModel;
  // Model for SideBar component.
  late SideBarModel sideBarModel2;

  @override
  void initState(BuildContext context) {
    sideBarModel1 = createModel(context, () => SideBarModel());
    settingsSideMenuModel = createModel(context, () => SettingsSideMenuModel());
    settingsPreferencesModel =
        createModel(context, () => SettingsPreferencesModel());
    sideBarModel2 = createModel(context, () => SideBarModel());
  }

  @override
  void dispose() {
    sideBarModel1.dispose();
    settingsSideMenuModel.dispose();
    settingsPreferencesModel.dispose();
    sideBarModel2.dispose();
  }
}
