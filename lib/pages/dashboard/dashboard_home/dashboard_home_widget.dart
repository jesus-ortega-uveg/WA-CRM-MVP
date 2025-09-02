import '/components/cards/kdi_card/kdi_card_widget.dart';
import '/components/filters_panel_widget.dart';
import '/components/layout/side_bar/side_bar_widget.dart';
import '/components/recent_activity_card_widget.dart';
import '/components/sales_funnel_chart_widget.dart';
import '/components/user_tasks_grid_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'dashboard_home_model.dart';
export 'dashboard_home_model.dart';

class DashboardHomeWidget extends StatefulWidget {
  const DashboardHomeWidget({super.key});

  static String routeName = 'DashboardHome';
  static String routePath = 'dashboard';

  @override
  State<DashboardHomeWidget> createState() => _DashboardHomeWidgetState();
}

class _DashboardHomeWidgetState extends State<DashboardHomeWidget> {
  late DashboardHomeModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DashboardHomeModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        drawer: Drawer(
          elevation: 16.0,
          child: wrapWithModel(
            model: _model.sideBarModel2,
            updateCallback: () => safeSetState(() {}),
            child: SideBarWidget(),
          ),
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).primaryBackground,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (responsiveVisibility(
                context: context,
                phone: false,
                tablet: false,
              ))
                wrapWithModel(
                  model: _model.sideBarModel1,
                  updateCallback: () => safeSetState(() {}),
                  child: SideBarWidget(),
                ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Material(
                        color: Colors.transparent,
                        elevation: 1.0,
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 14.0),
                                  child: Wrap(
                                    spacing: 0.0,
                                    runSpacing: 12.0,
                                    alignment: WrapAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    direction: Axis.horizontal,
                                    runAlignment: WrapAlignment.start,
                                    verticalDirection: VerticalDirection.down,
                                    clipBehavior: Clip.none,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          if (responsiveVisibility(
                                            context: context,
                                            desktop: false,
                                          ))
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      24.0, 12.0, 0.0, 0.0),
                                              child: InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {
                                                  scaffoldKey.currentState!
                                                      .openDrawer();
                                                },
                                                child: Icon(
                                                  Icons.menu,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                  size: 26.0,
                                                ),
                                              ),
                                            ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    24.0, 24.0, 0.0, 0.0),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                    'lec2nfx8' /* Dashboard */,
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font:
                                                            GoogleFonts.outfit(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        fontSize: 24.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 8.0, 0.0, 0.0),
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      'bsve9tzs' /* Resumen de tu actividad y del ... */,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font: GoogleFonts
                                                              .outfit(
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryText,
                                                          fontSize: 16.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            24.0, 0.0, 0.0, 0.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 0.0, 12.0, 0.0),
                                              child:
                                                  FlutterFlowDropDown<String>(
                                                controller: _model
                                                        .dropDownValueController ??=
                                                    FormFieldController<String>(
                                                  _model.dropDownValue ??=
                                                      FFAppState()
                                                          .selectedLanguage,
                                                ),
                                                options: List<String>.from(
                                                    ['es', 'en']),
                                                optionLabels: [
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                    'u5rrhvjy' /* 🇪🇸 Español */,
                                                  ),
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                    'zuesmriz' /* 🇬🇧 Inglés */,
                                                  )
                                                ],
                                                onChanged: (val) async {
                                                  safeSetState(() => _model
                                                      .dropDownValue = val);
                                                  FFAppState()
                                                          .selectedLanguage =
                                                      _model.dropDownValue!;
                                                  safeSetState(() {});
                                                  setAppLanguage(
                                                      context,
                                                      FFAppState()
                                                          .selectedLanguage);
                                                },
                                                width: 200.0,
                                                height: 40.0,
                                                textStyle: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.outfit(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                                hintText:
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                  'yodmkh8q' /* 🌐 Seleccionar idioma */,
                                                ),
                                                icon: Icon(
                                                  Icons
                                                      .keyboard_arrow_down_rounded,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryText,
                                                  size: 24.0,
                                                ),
                                                fillColor:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                elevation: 2.0,
                                                borderColor:
                                                    FlutterFlowTheme.of(context)
                                                        .accent3,
                                                borderWidth: 0.0,
                                                borderRadius: 8.0,
                                                margin: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 0.0, 12.0, 0.0),
                                                hidesUnderline: true,
                                                isOverButton: false,
                                                isSearchable: false,
                                                isMultiSelect: false,
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 0.0, 24.0, 0.0),
                                              child: FFButtonWidget(
                                                onPressed: () async {
                                                  _model.showFilters =
                                                      !_model.showFilters;
                                                  safeSetState(() {});
                                                },
                                                text:
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                  'i92o0581' /* Filtros */,
                                                ),
                                                icon: Icon(
                                                  Icons.filter_list_alt,
                                                  size: 15.0,
                                                ),
                                                options: FFButtonOptions(
                                                  height: 40.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  iconColor: _model.showFilters
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .secondaryText,
                                                  color: valueOrDefault<Color>(
                                                    _model.showFilters
                                                        ? Color(0xFFDCFCE7)
                                                        : Color(0xFFF3F4F6),
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                  ),
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        font:
                                                            GoogleFonts.outfit(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .fontStyle,
                                                        ),
                                                        color: _model
                                                                .showFilters
                                                            ? FlutterFlowTheme
                                                                    .of(context)
                                                                .secondary
                                                            : FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryText,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .fontStyle,
                                                      ),
                                                  elevation: 0.0,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              if (_model.showFilters)
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      12.0, 0.0, 12.0, 0.0),
                                  child: wrapWithModel(
                                    model: _model.filtersPanelModel,
                                    updateCallback: () => safeSetState(() {}),
                                    child: FiltersPanelWidget(),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                      GridView(
                        padding: EdgeInsets.zero,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: () {
                            if (MediaQuery.sizeOf(context).width <
                                kBreakpointSmall) {
                              return 2;
                            } else if (MediaQuery.sizeOf(context).width <
                                kBreakpointMedium) {
                              return 3;
                            } else if (MediaQuery.sizeOf(context).width <
                                kBreakpointLarge) {
                              return 4;
                            } else {
                              return 4;
                            }
                          }(),
                          crossAxisSpacing: 0.0,
                          mainAxisSpacing: 0.0,
                          childAspectRatio: 1.0,
                        ),
                        primary: false,
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        children: [
                          wrapWithModel(
                            model: _model.kdiCardModel1,
                            updateCallback: () => safeSetState(() {}),
                            child: KdiCardWidget(
                              icon: Icon(
                                FFIcons.kpeopleOutline,
                                color: FlutterFlowTheme.of(context).info,
                              ),
                              value: '247',
                              title: 'Leads Activos',
                              trendValue: '+12%',
                              trendDirection: 'positive',
                              boxIconColor: Color(0x4D1C4494),
                            ),
                          ),
                          wrapWithModel(
                            model: _model.kdiCardModel2,
                            updateCallback: () => safeSetState(() {}),
                            child: KdiCardWidget(
                              icon: Icon(
                                FFIcons.kaward,
                                color: FlutterFlowTheme.of(context).secondary,
                              ),
                              value: '89',
                              title: 'Leads Ganados',
                              trendValue: '+23%',
                              trendDirection: 'positive',
                              boxIconColor: Color(0x4C23C55E),
                            ),
                          ),
                          wrapWithModel(
                            model: _model.kdiCardModel3,
                            updateCallback: () => safeSetState(() {}),
                            child: KdiCardWidget(
                              icon: Icon(
                                Icons.trending_down,
                                color: FlutterFlowTheme.of(context).error,
                              ),
                              value: '34',
                              title: 'Leads Perdidos',
                              trendValue: '+-8%',
                              trendDirection: 'positive',
                              boxIconColor: Color(0x4CE21C3D),
                            ),
                          ),
                          wrapWithModel(
                            model: _model.kdiCardModel4,
                            updateCallback: () => safeSetState(() {}),
                            child: KdiCardWidget(
                              icon: Icon(
                                FFIcons.ktimer,
                                color: FlutterFlowTheme.of(context).tertiary,
                              ),
                              value: '4.2 min',
                              title: 'Tiempo de respuesta',
                              trendValue: '+-0.8 min%',
                              trendDirection: 'positive',
                              boxIconColor: Color(0x65EEBC80),
                            ),
                          ),
                          wrapWithModel(
                            model: _model.kdiCardModel5,
                            updateCallback: () => safeSetState(() {}),
                            child: KdiCardWidget(
                              icon: Icon(
                                FFIcons.ktarget,
                                color: Color(0xFF9332EA),
                              ),
                              value: '23.4 %',
                              title: 'Tasa de Conversión',
                              trendValue: '+2.1%',
                              trendDirection: 'positive',
                              boxIconColor: Color(0x4D9332EA),
                            ),
                          ),
                          wrapWithModel(
                            model: _model.kdiCardModel6,
                            updateCallback: () => safeSetState(() {}),
                            child: KdiCardWidget(
                              icon: Icon(
                                FFIcons.kcheckSquare,
                                color: Color(0xFFCA8A05),
                              ),
                              value: '12',
                              title: 'Tareas Pendientes',
                              trendValue: '+3',
                              trendDirection: 'negative',
                              boxIconColor: Color(0x51DBC53A),
                            ),
                          ),
                          wrapWithModel(
                            model: _model.kdiCardModel7,
                            updateCallback: () => safeSetState(() {}),
                            child: KdiCardWidget(
                              icon: Icon(
                                FFIcons.kchatCircleDots,
                                color: Color(0xFF4F46E5),
                              ),
                              value: '5',
                              title: 'Chats Sin Responder',
                              trendValue: '-2',
                              trendDirection: 'positive',
                              boxIconColor: Color(0x2D4F46E5),
                            ),
                          ),
                          wrapWithModel(
                            model: _model.kdiCardModel8,
                            updateCallback: () => safeSetState(() {}),
                            child: KdiCardWidget(
                              icon: Icon(
                                Icons.attach_money,
                                color: FlutterFlowTheme.of(context).secondary,
                              ),
                              value: '€45,230',
                              title: 'Ingresos del Mes',
                              trendValue: '+18%',
                              trendDirection: 'positive',
                              boxIconColor: Color(0x4C23C55E),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            24.0, 0.0, 24.0, 40.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Expanded(
                              flex: 2,
                              child: Container(
                                height: 350.0,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  borderRadius: BorderRadius.circular(20.0),
                                ),
                                child: wrapWithModel(
                                  model: _model.salesFunnelChartModel,
                                  updateCallback: () => safeSetState(() {}),
                                  child: SalesFunnelChartWidget(),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (responsiveVisibility(
                        context: context,
                        phone: false,
                        tablet: false,
                        tabletLandscape: false,
                      ))
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              24.0, 0.0, 24.0, 40.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Expanded(
                                flex: 2,
                                child: Container(
                                  width: 100.0,
                                  height: 600.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                  ),
                                  child: wrapWithModel(
                                    model: _model.recentActivityCardModel,
                                    updateCallback: () => safeSetState(() {}),
                                    child: RecentActivityCardWidget(),
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      24.0, 0.0, 0.0, 0.0),
                                  child: Container(
                                    width: 100.0,
                                    height: 600.0,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                    ),
                                    child: wrapWithModel(
                                      model: _model.userTasksGridModel,
                                      updateCallback: () => safeSetState(() {}),
                                      child: UserTasksGridWidget(),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
