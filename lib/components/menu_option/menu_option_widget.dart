import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'menu_option_model.dart';
export 'menu_option_model.dart';

class MenuOptionWidget extends StatefulWidget {
  const MenuOptionWidget({
    super.key,
    bool? compactView,
    String? menuName,
    required this.iconActive,
    required this.iconInactive,
    required this.navigateAction,
    this.badgeValue,
    Color? itemColors,
    bool? isCloseSessionButton,
  })  : this.compactView = compactView ?? false,
        this.menuName = menuName ?? 'Dashboard',
        this.itemColors = itemColors ?? const Color(0xFF2F80ED),
        this.isCloseSessionButton = isCloseSessionButton ?? false;

  final bool compactView;
  final String menuName;
  final Widget? iconActive;
  final Widget? iconInactive;
  final Future Function(String? pageName)? navigateAction;
  final int? badgeValue;
  final Color itemColors;
  final bool isCloseSessionButton;

  @override
  State<MenuOptionWidget> createState() => _MenuOptionWidgetState();
}

class _MenuOptionWidgetState extends State<MenuOptionWidget> {
  late MenuOptionModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MenuOptionModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        await widget.navigateAction?.call(
          widget!.menuName,
        );
      },
      child: Container(
        height: 48.0,
        decoration: BoxDecoration(
          color: valueOrDefault<Color>(
            FFAppState().selectedPage == widget!.menuName
                ? Color(0xFFF0FDF4)
                : Colors.transparent,
            Color(0x1A2F80ED),
          ),
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
              child: Builder(
                builder: (context) {
                  if (widget!.compactView) {
                    return Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Builder(
                          builder: (context) {
                            if (FFAppState().selectedPage == widget!.menuName) {
                              return widget!.iconActive!;
                            } else {
                              return widget!.iconInactive!;
                            }
                          },
                        ),
                      ],
                    );
                  } else {
                    return Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Builder(
                          builder: (context) {
                            if (FFAppState().selectedPage == widget!.menuName) {
                              return widget!.iconActive!;
                            } else {
                              return widget!.iconInactive!;
                            }
                          },
                        ),
                        Text(
                          valueOrDefault<String>(
                            widget!.menuName,
                            'NA',
                          ),
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                font: GoogleFonts.notoSansYi(
                                  fontWeight: FontWeight.w500,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                                color: valueOrDefault<Color>(
                                  FFAppState().selectedPage == widget!.menuName
                                      ? valueOrDefault<Color>(
                                          widget!.itemColors,
                                          FlutterFlowTheme.of(context).primary,
                                        )
                                      : (widget!.isCloseSessionButton
                                          ? FlutterFlowTheme.of(context).error
                                          : FlutterFlowTheme.of(context)
                                              .secondaryText),
                                  FlutterFlowTheme.of(context).primary,
                                ),
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w500,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                        ),
                      ].divide(SizedBox(width: 12.0)),
                    );
                  }
                },
              ),
            ),
            if (!widget!.compactView && (widget!.badgeValue != null))
              Container(
                width: 28.0,
                height: 24.0,
                decoration: BoxDecoration(
                  color: Color(0xFFFEE2E2),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Text(
                    valueOrDefault<String>(
                      widget!.badgeValue?.toString(),
                      '0',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.outfit(
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).primaryText,
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                  ),
                ),
              ),
          ].addToStart(SizedBox(width: 16.0)).addToEnd(SizedBox(width: 16.0)),
        ),
      ),
    );
  }
}
