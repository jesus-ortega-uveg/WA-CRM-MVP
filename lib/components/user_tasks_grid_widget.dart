import '/components/task_card_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'user_tasks_grid_model.dart';
export 'user_tasks_grid_model.dart';

/// Create a component called `UserTasksGrid`.
///
/// Layout:
/// - A white container with padding and subtle shadow.
/// - Title at the top: “Tareas Pendientes”.
/// - In the top-right corner, a circular button with a plus icon "+" and
/// green background. When clicked, it opens the modal `<CreateTaskModal>`.
/// - Below, a responsive grid that shows a list of `TaskCard` components,
/// based on the authenticated user's pending tasks.
/// - Each `TaskCard` is clickable and opens `<EditTaskModal>` with the task’s
/// details.
/// - Use spacing of 16px between grid items, with a clean and minimal layout.
/// - The component should refresh dynamically after task creation or update.
///
/// Do not define the TaskCard itself here, only reference it.
class UserTasksGridWidget extends StatefulWidget {
  const UserTasksGridWidget({super.key});

  @override
  State<UserTasksGridWidget> createState() => _UserTasksGridWidgetState();
}

class _UserTasksGridWidgetState extends State<UserTasksGridWidget> {
  late UserTasksGridModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => UserTasksGridModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.transparent,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          boxShadow: [
            BoxShadow(
              blurRadius: 8.0,
              color: Color(0x33000000),
              offset: Offset(
                0.0,
                2.0,
              ),
              spreadRadius: 0.0,
            )
          ],
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(),
                child: Wrap(
                  spacing: 0.0,
                  runSpacing: 0.0,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.start,
                  direction: Axis.horizontal,
                  runAlignment: WrapAlignment.start,
                  verticalDirection: VerticalDirection.down,
                  clipBehavior: Clip.none,
                  children: [
                    Text(
                      FFLocalizations.of(context).getText(
                        's70nblgs' /* Tareas Rápidas */,
                      ),
                      style:
                          FlutterFlowTheme.of(context).headlineMedium.override(
                                font: GoogleFonts.outfit(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .headlineMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineMedium
                                      .fontStyle,
                                ),
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .headlineMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .headlineMedium
                                    .fontStyle,
                              ),
                    ),
                    Container(
                      width: 40.0,
                      height: 40.0,
                      decoration: BoxDecoration(
                        color: Color(0xFFDCFCE7),
                        borderRadius: BorderRadius.circular(8.0),
                        shape: BoxShape.rectangle,
                      ),
                      child: FlutterFlowIconButton(
                        borderColor: Colors.transparent,
                        borderRadius: 20.0,
                        buttonSize: 28.0,
                        icon: Icon(
                          Icons.add,
                          color: FlutterFlowTheme.of(context).secondary,
                          size: 20.0,
                        ),
                        onPressed: () {
                          print('IconButton pressed ...');
                        },
                      ),
                    ),
                  ],
                ),
              ),
              SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    wrapWithModel(
                      model: _model.taskCardModel1,
                      updateCallback: () => safeSetState(() {}),
                      child: TaskCardWidget(
                        title: 'Seguimiento María González',
                        description: 'Llamar para confirmar demo programada',
                        priority: 'HIGH',
                      ),
                    ),
                    wrapWithModel(
                      model: _model.taskCardModel2,
                      updateCallback: () => safeSetState(() {}),
                      child: TaskCardWidget(
                        title: 'Enviar propuesta Carlos Ruiz',
                        description: 'Preparar cotización personalizada',
                        priority: 'MEDIUM',
                      ),
                    ),
                    wrapWithModel(
                      model: _model.taskCardModel3,
                      updateCallback: () => safeSetState(() {}),
                      child: TaskCardWidget(
                        title: 'Demo Ana López',
                        description: 'Presentación del sistema de inventarios',
                        priority: 'LOW',
                      ),
                    ),
                  ],
                ),
              ),
            ].divide(SizedBox(height: 16.0)),
          ),
        ),
      ),
    );
  }
}
