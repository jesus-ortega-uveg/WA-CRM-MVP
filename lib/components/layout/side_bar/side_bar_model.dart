import '/auth/supabase_auth/auth_util.dart';
import '/components/logo_widget.dart';
import '/components/menu_option/menu_option_widget.dart';
import '/components/profile_card/profile_card_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'side_bar_widget.dart' show SideBarWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SideBarModel extends FlutterFlowModel<SideBarWidget> {
  ///  Local state fields for this component.

  bool? compactView = false;

  bool settingsSubMenuActive = false;

  ///  State fields for stateful widgets in this component.

  // Model for Logo component.
  late LogoModel logoModel;
  // Model for ProfileCard component.
  late ProfileCardModel profileCardModel;
  // Model for DashboardOption.
  late MenuOptionModel dashboardOptionModel;
  // Model for LeadsOption.
  late MenuOptionModel leadsOptionModel;
  // Model for ChatsOption.
  late MenuOptionModel chatsOptionModel;
  // Model for SettingsOption.
  late MenuOptionModel settingsOptionModel1;
  // Model for SettingsOption.
  late MenuOptionModel settingsOptionModel2;
  // Model for SettingsOption.
  late MenuOptionModel settingsOptionModel3;
  // Model for SettingsOption.
  late MenuOptionModel settingsOptionModel4;
  // Model for SettingsOption.
  late MenuOptionModel settingsOptionModel5;
  // Model for MenuOption component.
  late MenuOptionModel menuOptionModel;

  @override
  void initState(BuildContext context) {
    logoModel = createModel(context, () => LogoModel());
    profileCardModel = createModel(context, () => ProfileCardModel());
    dashboardOptionModel = createModel(context, () => MenuOptionModel());
    leadsOptionModel = createModel(context, () => MenuOptionModel());
    chatsOptionModel = createModel(context, () => MenuOptionModel());
    settingsOptionModel1 = createModel(context, () => MenuOptionModel());
    settingsOptionModel2 = createModel(context, () => MenuOptionModel());
    settingsOptionModel3 = createModel(context, () => MenuOptionModel());
    settingsOptionModel4 = createModel(context, () => MenuOptionModel());
    settingsOptionModel5 = createModel(context, () => MenuOptionModel());
    menuOptionModel = createModel(context, () => MenuOptionModel());
  }

  @override
  void dispose() {
    logoModel.dispose();
    profileCardModel.dispose();
    dashboardOptionModel.dispose();
    leadsOptionModel.dispose();
    chatsOptionModel.dispose();
    settingsOptionModel1.dispose();
    settingsOptionModel2.dispose();
    settingsOptionModel3.dispose();
    settingsOptionModel4.dispose();
    settingsOptionModel5.dispose();
    menuOptionModel.dispose();
  }
}
