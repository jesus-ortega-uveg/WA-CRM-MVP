import '/components/sales_funnel_item_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'sales_funnel_chart_model.dart';
export 'sales_funnel_chart_model.dart';

/// Create a component called SalesFunnelChart.
///
/// The component displays a vertical list of stages in a sales funnel. Each
/// stage shows:
///
/// - The stage name on the left.
/// - A colored horizontal bar proportional to the percentage of the first
/// stage.
/// - The absolute value on the right, followed by the percentage in
/// parentheses.
///
/// The bar should be inside a light gray background container, with a colored
/// progress bar on top. The color of each bar should be passed as a
/// parameter.
///
/// At the top of the card, show the title “Embudo de Ventas”, a download icon
/// button to export the chart as PNG, and a 3-dot icon for a contextual menu
/// with options like Export to CSV and Refresh.
///
/// Use white background, rounded corners, subtle shadow, and good spacing.
/// The chart must be responsive and reusable. The height of each bar should
/// be fixed, and the width must be calculated based on its percentage
/// compared to the first stage.
class SalesFunnelChartWidget extends StatefulWidget {
  const SalesFunnelChartWidget({super.key});

  @override
  State<SalesFunnelChartWidget> createState() => _SalesFunnelChartWidgetState();
}

class _SalesFunnelChartWidgetState extends State<SalesFunnelChartWidget> {
  late SalesFunnelChartModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SalesFunnelChartModel());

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
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    FFLocalizations.of(context).getText(
                      'pptkqcj0' /* Embudo de Ventas */,
                    ),
                    style: FlutterFlowTheme.of(context).headlineSmall.override(
                          font: GoogleFonts.outfit(
                            fontWeight: FlutterFlowTheme.of(context)
                                .headlineSmall
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .headlineSmall
                                .fontStyle,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .headlineSmall
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .headlineSmall
                              .fontStyle,
                        ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      FlutterFlowIconButton(
                        borderColor: Colors.transparent,
                        borderRadius: 8.0,
                        borderWidth: 1.0,
                        buttonSize: 40.0,
                        fillColor: Color(0x00FFFFFF),
                        icon: Icon(
                          FFIcons.kdownload,
                          color: FlutterFlowTheme.of(context).accent2,
                          size: 20.0,
                        ),
                        onPressed: () {
                          print('IconButton pressed ...');
                        },
                      ),
                      FlutterFlowIconButton(
                        borderColor: Colors.transparent,
                        borderRadius: 8.0,
                        borderWidth: 1.0,
                        buttonSize: 40.0,
                        fillColor: Color(0x00FFFFFF),
                        icon: Icon(
                          Icons.more_vert,
                          color: FlutterFlowTheme.of(context).accent2,
                          size: 20.0,
                        ),
                        onPressed: () {
                          print('IconButton pressed ...');
                        },
                      ),
                    ].divide(SizedBox(width: 8.0)),
                  ),
                ],
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  wrapWithModel(
                    model: _model.salesFunnelItemModel,
                    updateCallback: () => safeSetState(() {}),
                    child: SalesFunnelItemWidget(
                      stageName: 'Nuevo',
                      absoluteValue: 247,
                      percentage: 100,
                      barColor: Color(0xFF3C82F6),
                      progress: 1.0,
                    ),
                  ),
                ].divide(SizedBox(height: 12.0)),
              ),
            ].divide(SizedBox(height: 16.0)),
          ),
        ),
      ),
    );
  }
}
