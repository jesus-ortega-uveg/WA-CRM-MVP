import '/components/activity_item_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'recent_activity_card_model.dart';
export 'recent_activity_card_model.dart';

/// Create a reusable component named `RecentActivityCard`.
///
/// Layout:
/// - A white card with rounded corners, padding, and subtle shadow.
/// - At the top, a Row with:
///   - Left-aligned bold title: “Actividad Reciente”
///   - Right-aligned link-style text: “Ver Todo” (color: green, small text)
/// - Below the title, a vertical Column that will receive children
/// (ActivityItem components) dynamically.
/// - Each child should be spaced with 16px separation.
/// - At the bottom of the card, optionally include a divider or spacing for
/// visual balance.
///
/// The card should be responsive for web and mobile, visually clean, with
/// spacing and alignment matching a CRM dashboard layout.
///
/// Do not include the ActivityItem structure itself, only allow space to
/// inject it later as children.
class RecentActivityCardWidget extends StatefulWidget {
  const RecentActivityCardWidget({super.key});

  @override
  State<RecentActivityCardWidget> createState() =>
      _RecentActivityCardWidgetState();
}

class _RecentActivityCardWidgetState extends State<RecentActivityCardWidget> {
  late RecentActivityCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RecentActivityCardModel());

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
                  crossAxisAlignment: WrapCrossAlignment.center,
                  direction: Axis.horizontal,
                  runAlignment: WrapAlignment.start,
                  verticalDirection: VerticalDirection.down,
                  clipBehavior: Clip.none,
                  children: [
                    Text(
                      FFLocalizations.of(context).getText(
                        'oeji0fuv' /* Actividad Reciente */,
                      ),
                      style: FlutterFlowTheme.of(context).titleMedium.override(
                            font: GoogleFonts.outfit(
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .fontStyle,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleMedium
                                .fontStyle,
                          ),
                    ),
                    Text(
                      FFLocalizations.of(context).getText(
                        'bktp87pu' /* Ver Todo */,
                      ),
                      style: FlutterFlowTheme.of(context).bodySmall.override(
                            font: GoogleFonts.outfit(
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodySmall
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).success,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodySmall
                                .fontStyle,
                          ),
                    ),
                  ],
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  wrapWithModel(
                    model: _model.activityItemModel1,
                    updateCallback: () => safeSetState(() {}),
                    child: ActivityItemWidget(
                      icon: Icon(
                        FFIcons.kpersonAddOutline,
                        color: Color(0xFF2563EB),
                      ),
                      iconColor: Color(0x592563EB),
                      title: 'Nuevo lead registrado',
                      description:
                          'María González - Interesada en servicio premium',
                      user: 'Sistema',
                      timestamp: getCurrentTimestamp,
                      onTapAction: () async {},
                    ),
                  ),
                  wrapWithModel(
                    model: _model.activityItemModel2,
                    updateCallback: () => safeSetState(() {}),
                    child: ActivityItemWidget(
                      icon: Icon(
                        FFIcons.kchatCircleDots,
                        color: FlutterFlowTheme.of(context).secondary,
                      ),
                      iconColor: Color(0x5823C55E),
                      title: 'Mensaje recibido',
                      description: 'Carlos Ruíz pregunta sobre precios',
                      user: 'WhatsApp Bot',
                      timestamp: getCurrentTimestamp,
                      onTapAction: () async {},
                    ),
                  ),
                  wrapWithModel(
                    model: _model.activityItemModel3,
                    updateCallback: () => safeSetState(() {}),
                    child: ActivityItemWidget(
                      icon: Icon(
                        FFIcons.kcheckCircle,
                        color: Color(0xFF9332EA),
                      ),
                      iconColor: Color(0x4C9332EA),
                      title: 'Tarea completada',
                      description: 'Demo programada con Ana López',
                      user: 'Juan Pérez',
                      timestamp: getCurrentTimestamp,
                      onTapAction: () async {},
                    ),
                  ),
                ].divide(SizedBox(height: 16.0)),
              ),
              Container(
                width: double.infinity,
                height: 1.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).alternate,
                ),
              ),
            ].divide(SizedBox(height: 16.0)),
          ),
        ),
      ),
    );
  }
}
