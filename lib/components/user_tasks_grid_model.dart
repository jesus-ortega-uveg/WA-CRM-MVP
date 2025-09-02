import '/components/task_card_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'user_tasks_grid_widget.dart' show UserTasksGridWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class UserTasksGridModel extends FlutterFlowModel<UserTasksGridWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for TaskCard component.
  late TaskCardModel taskCardModel1;
  // Model for TaskCard component.
  late TaskCardModel taskCardModel2;
  // Model for TaskCard component.
  late TaskCardModel taskCardModel3;

  @override
  void initState(BuildContext context) {
    taskCardModel1 = createModel(context, () => TaskCardModel());
    taskCardModel2 = createModel(context, () => TaskCardModel());
    taskCardModel3 = createModel(context, () => TaskCardModel());
  }

  @override
  void dispose() {
    taskCardModel1.dispose();
    taskCardModel2.dispose();
    taskCardModel3.dispose();
  }
}
