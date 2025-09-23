import '/components/layout/settings_side_menu/settings_side_menu_widget.dart';
import '/components/layout/side_bar/side_bar_widget.dart';
import '/components/settings/settings_profile_form/settings_profile_form_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'settings_profile_page_widget.dart' show SettingsProfilePageWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SettingsProfilePageModel
    extends FlutterFlowModel<SettingsProfilePageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for SideBar component.
  late SideBarModel sideBarModel1;
  // Model for SettingsSideMenu component.
  late SettingsSideMenuModel settingsSideMenuModel;
  // Model for SettingsProfileForm component.
  late SettingsProfileFormModel settingsProfileFormModel;
  // Model for SideBar component.
  late SideBarModel sideBarModel2;

  @override
  void initState(BuildContext context) {
    sideBarModel1 = createModel(context, () => SideBarModel());
    settingsSideMenuModel = createModel(context, () => SettingsSideMenuModel());
    settingsProfileFormModel =
        createModel(context, () => SettingsProfileFormModel());
    sideBarModel2 = createModel(context, () => SideBarModel());
  }

  @override
  void dispose() {
    sideBarModel1.dispose();
    settingsSideMenuModel.dispose();
    settingsProfileFormModel.dispose();
    sideBarModel2.dispose();
  }
}
