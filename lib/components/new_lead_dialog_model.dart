import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'new_lead_dialog_widget.dart' show NewLeadDialogWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class NewLeadDialogModel extends FlutterFlowModel<NewLeadDialogWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for NameTextField widget.
  FocusNode? nameTextFieldFocusNode;
  TextEditingController? nameTextFieldTextController;
  String? Function(BuildContext, String?)? nameTextFieldTextControllerValidator;
  String? _nameTextFieldTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '325idzu7' /* Nombre completo es requerido */,
      );
    }

    if (!RegExp('^[A-Za-zÁÉÍÓÚÜáéíóúüÑñ]+(?:\\s+[A-Za-zÁÉÍÓÚÜáéíóúüÑñ]+)+\$')
        .hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'k9y8hr5s' /* Nombre completo inválido */,
      );
    }
    return null;
  }

  // State field(s) for EmailTextField widget.
  FocusNode? emailTextFieldFocusNode;
  TextEditingController? emailTextFieldTextController;
  String? Function(BuildContext, String?)?
      emailTextFieldTextControllerValidator;
  String? _emailTextFieldTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'em7e30rw' /* Ingrese un email válido */,
      );
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'gq82yvip' /* Ingrese un email válido */,
      );
    }
    return null;
  }

  // State field(s) for PhoneTextField widget.
  FocusNode? phoneTextFieldFocusNode;
  TextEditingController? phoneTextFieldTextController;
  String? Function(BuildContext, String?)?
      phoneTextFieldTextControllerValidator;
  String? _phoneTextFieldTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'rsct1jie' /* Field is required */,
      );
    }

    return null;
  }

  // State field(s) for EnterpriseTextField widget.
  FocusNode? enterpriseTextFieldFocusNode;
  TextEditingController? enterpriseTextFieldTextController;
  String? Function(BuildContext, String?)?
      enterpriseTextFieldTextControllerValidator;
  // State field(s) for ChargeTextField widget.
  FocusNode? chargeTextFieldFocusNode;
  TextEditingController? chargeTextFieldTextController;
  String? Function(BuildContext, String?)?
      chargeTextFieldTextControllerValidator;
  // State field(s) for ValueTextField widget.
  FocusNode? valueTextFieldFocusNode;
  TextEditingController? valueTextFieldTextController;
  String? Function(BuildContext, String?)?
      valueTextFieldTextControllerValidator;
  // State field(s) for PriorityDropDown widget.
  String? priorityDropDownValue;
  FormFieldController<String>? priorityDropDownValueController;
  // State field(s) for AssignationDropDown widget.
  String? assignationDropDownValue;
  FormFieldController<String>? assignationDropDownValueController;
  // State field(s) for PhaseDropDown widget.
  String? phaseDropDownValue;
  FormFieldController<String>? phaseDropDownValueController;
  // State field(s) for OrigenDropDown widget.
  String? origenDropDownValue;
  FormFieldController<String>? origenDropDownValueController;
  // State field(s) for LabelTextField widget.
  FocusNode? labelTextFieldFocusNode;
  TextEditingController? labelTextFieldTextController;
  String? Function(BuildContext, String?)?
      labelTextFieldTextControllerValidator;
  // State field(s) for NoteTextField widget.
  FocusNode? noteTextFieldFocusNode;
  TextEditingController? noteTextFieldTextController;
  String? Function(BuildContext, String?)? noteTextFieldTextControllerValidator;

  @override
  void initState(BuildContext context) {
    nameTextFieldTextControllerValidator =
        _nameTextFieldTextControllerValidator;
    emailTextFieldTextControllerValidator =
        _emailTextFieldTextControllerValidator;
    phoneTextFieldTextControllerValidator =
        _phoneTextFieldTextControllerValidator;
  }

  @override
  void dispose() {
    nameTextFieldFocusNode?.dispose();
    nameTextFieldTextController?.dispose();

    emailTextFieldFocusNode?.dispose();
    emailTextFieldTextController?.dispose();

    phoneTextFieldFocusNode?.dispose();
    phoneTextFieldTextController?.dispose();

    enterpriseTextFieldFocusNode?.dispose();
    enterpriseTextFieldTextController?.dispose();

    chargeTextFieldFocusNode?.dispose();
    chargeTextFieldTextController?.dispose();

    valueTextFieldFocusNode?.dispose();
    valueTextFieldTextController?.dispose();

    labelTextFieldFocusNode?.dispose();
    labelTextFieldTextController?.dispose();

    noteTextFieldFocusNode?.dispose();
    noteTextFieldTextController?.dispose();
  }
}
