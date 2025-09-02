import '/components/layout/settings_side_menu/settings_side_menu_widget.dart';
import '/components/layout/side_bar/side_bar_widget.dart';
import '/components/notifications_settings_card_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'settings_notification_page_widget.dart'
    show SettingsNotificationPageWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SettingsNotificationPageModel
    extends FlutterFlowModel<SettingsNotificationPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for SideBar component.
  late SideBarModel sideBarModel1;
  // Model for SettingsSideMenu component.
  late SettingsSideMenuModel settingsSideMenuModel;
  // Model for NotificationsSettingsCard component.
  late NotificationsSettingsCardModel notificationsSettingsCardModel;
  // Model for SideBar component.
  late SideBarModel sideBarModel2;

  @override
  void initState(BuildContext context) {
    sideBarModel1 = createModel(context, () => SideBarModel());
    settingsSideMenuModel = createModel(context, () => SettingsSideMenuModel());
    notificationsSettingsCardModel =
        createModel(context, () => NotificationsSettingsCardModel());
    sideBarModel2 = createModel(context, () => SideBarModel());
  }

  @override
  void dispose() {
    sideBarModel1.dispose();
    settingsSideMenuModel.dispose();
    notificationsSettingsCardModel.dispose();
    sideBarModel2.dispose();
  }
}
