import '/backend/schema/enums/enums.dart';
import '/components/menu_option/menu_option_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'settings_side_menu_widget.dart' show SettingsSideMenuWidget;
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SettingsSideMenuModel extends FlutterFlowModel<SettingsSideMenuWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for ProfileOption.
  late MenuOptionModel profileOptionModel;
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

  @override
  void initState(BuildContext context) {
    profileOptionModel = createModel(context, () => MenuOptionModel());
    leadsOptionModel = createModel(context, () => MenuOptionModel());
    chatsOptionModel = createModel(context, () => MenuOptionModel());
    settingsOptionModel1 = createModel(context, () => MenuOptionModel());
    settingsOptionModel2 = createModel(context, () => MenuOptionModel());
    settingsOptionModel3 = createModel(context, () => MenuOptionModel());
    settingsOptionModel4 = createModel(context, () => MenuOptionModel());
  }

  @override
  void dispose() {
    profileOptionModel.dispose();
    leadsOptionModel.dispose();
    chatsOptionModel.dispose();
    settingsOptionModel1.dispose();
    settingsOptionModel2.dispose();
    settingsOptionModel3.dispose();
    settingsOptionModel4.dispose();
  }
}
