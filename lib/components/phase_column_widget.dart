import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'phase_column_model.dart';
export 'phase_column_model.dart';

/// Create a reusable Web component named "PhaseColumn".
///
/// Purpose: Kanban column shell with header and an inner list area to place
/// LeadCard items. Spanish texts.
///
/// Layout:
/// - Container width 320–360, white background, light border, radius 14.
/// - Header (padding 12): Row with left colored dot + phaseName, right small
/// count badge.
/// - Below header: a vertical Column named "contentArea" (empty) where
/// LeadCard items will be placed by the parent.
///
/// Props:
/// - phaseId: String
/// - phaseName: String (Spanish)
/// - phaseColor: String  //
/// "blue","yellow","purple","orange","green","red","gray"
/// - count: int
///
/// Style by phaseColor (header background/text/border):
/// - blue: #EFF6FF / #1D4ED8 / #BFDBFE
/// - yellow: #FFFBEB / #B45309 / #FDE68A
/// - purple: #F5F3FF / #6D28D9 / #DDD6FE
/// - orange: #FFF7ED / #C2410C / #FED7AA
/// - green: #ECFDF5 / #047857 / #A7F3D0
/// - red: #FEF2F2 / #B91C1C / #FECACA
/// - gray: #F9FAFB / #374151 / #E5E7EB
///
/// No backend. The parent page will generate LeadCard children dynamically
/// inside "contentArea".
class PhaseColumnWidget extends StatefulWidget {
  const PhaseColumnWidget({super.key});

  @override
  State<PhaseColumnWidget> createState() => _PhaseColumnWidgetState();
}

class _PhaseColumnWidgetState extends State<PhaseColumnWidget> {
  late PhaseColumnModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PhaseColumnModel());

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
      width: 340.0,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14.0),
        border: Border.all(
          color: Color(0xFFE5E7EB),
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 12.0, 16.0, 12.0),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(0.0),
                    bottomRight: Radius.circular(0.0),
                    topLeft: Radius.circular(14.0),
                    topRight: Radius.circular(14.0),
                  ),
                  border: Border.all(
                    color: Color(0xFFBFDBFE),
                    width: 1.0,
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.all(12.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            width: 12.0,
                            height: 12.0,
                            decoration: BoxDecoration(
                              color: Color(0xFF1D4ED8),
                              shape: BoxShape.circle,
                            ),
                          ),
                          Text(
                            FFLocalizations.of(context).getText(
                              'ielwhwjj' /* Prospecto Inicial */,
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.outfit(
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: Color(0xFF1D4ED8),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                        ].divide(SizedBox(width: 8.0)),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(4.0, 8.0, 4.0, 8.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Color(0xFF1D4ED8),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              FFLocalizations.of(context).getText(
                                'mg46fmrf' /* 5 */,
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .override(
                                    font: GoogleFonts.notoSansYi(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelSmall
                                          .fontStyle,
                                    ),
                                    color: Colors.white,
                                    fontSize: 11.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .fontStyle,
                                  ),
                            ),
                          ),
                        ),
                      ),
                    ].divide(SizedBox(width: 8.0)),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 12.0, 16.0, 12.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[].divide(SizedBox(height: 8.0)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
