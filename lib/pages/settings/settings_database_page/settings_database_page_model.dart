import '/components/chatbot_database_manager_widget.dart';
import '/components/layout/settings_side_menu/settings_side_menu_widget.dart';
import '/components/layout/side_bar/side_bar_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'settings_database_page_widget.dart' show SettingsDatabasePageWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SettingsDatabasePageModel
    extends FlutterFlowModel<SettingsDatabasePageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for SideBar component.
  late SideBarModel sideBarModel1;
  // Model for SettingsSideMenu component.
  late SettingsSideMenuModel settingsSideMenuModel;
  // Model for ChatbotDatabaseManager component.
  late ChatbotDatabaseManagerModel chatbotDatabaseManagerModel;
  // Model for SideBar component.
  late SideBarModel sideBarModel2;

  @override
  void initState(BuildContext context) {
    sideBarModel1 = createModel(context, () => SideBarModel());
    settingsSideMenuModel = createModel(context, () => SettingsSideMenuModel());
    chatbotDatabaseManagerModel =
        createModel(context, () => ChatbotDatabaseManagerModel());
    sideBarModel2 = createModel(context, () => SideBarModel());
  }

  @override
  void dispose() {
    sideBarModel1.dispose();
    settingsSideMenuModel.dispose();
    chatbotDatabaseManagerModel.dispose();
    sideBarModel2.dispose();
  }
}
