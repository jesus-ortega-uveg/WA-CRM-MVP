import '/auth/supabase_auth/auth_util.dart';
import '/components/logo_widget.dart';
import '/components/menu_option/menu_option_widget.dart';
import '/components/profile_card/profile_card_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'side_bar_model.dart';
export 'side_bar_model.dart';

class SideBarWidget extends StatefulWidget {
  const SideBarWidget({super.key});

  @override
  State<SideBarWidget> createState() => _SideBarWidgetState();
}

class _SideBarWidgetState extends State<SideBarWidget> {
  late SideBarModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SideBarModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      elevation: 1.0,
      child: Container(
        width: _model.compactView! ? 120.0 : 300.0,
        height: MediaQuery.sizeOf(context).height * 1.0,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: wrapWithModel(
                  model: _model.logoModel,
                  updateCallback: () => safeSetState(() {}),
                  child: LogoWidget(),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(24.0, 24.0, 24.0, 0.0),
                child: InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    setDarkModeSetting(context, ThemeMode.light);
                  },
                  child: wrapWithModel(
                    model: _model.profileCardModel,
                    updateCallback: () => safeSetState(() {}),
                    child: ProfileCardWidget(
                      parameter1: _model.compactView,
                    ),
                  ),
                ),
              ),
              Divider(
                height: 48.0,
                thickness: 1.0,
                indent: 0.0,
                endIndent: 24.0,
                color: Color(0xFFF2F2F2),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    wrapWithModel(
                      model: _model.dashboardOptionModel,
                      updateCallback: () => safeSetState(() {}),
                      updateOnChange: true,
                      child: MenuOptionWidget(
                        compactView: _model.compactView,
                        menuName: 'Dashboard',
                        iconActive: Icon(
                          FFIcons.kbarChart2,
                          color: FlutterFlowTheme.of(context).primary,
                          size: 18.0,
                        ),
                        iconInactive: Icon(
                          FFIcons.kbarChart2,
                          color: FlutterFlowTheme.of(context).secondaryText,
                          size: 18.0,
                        ),
                        itemColors: FlutterFlowTheme.of(context).primary,
                        navigateAction: (pageName) async {
                          FFAppState().selectedPage = pageName!;
                          safeSetState(() {});

                          context.goNamed(
                            DashboardHomeWidget.routeName,
                            extra: <String, dynamic>{
                              kTransitionInfoKey: TransitionInfo(
                                hasTransition: true,
                                transitionType: PageTransitionType.fade,
                                duration: Duration(milliseconds: 0),
                              ),
                            },
                          );
                        },
                      ),
                    ),
                    wrapWithModel(
                      model: _model.leadsOptionModel,
                      updateCallback: () => safeSetState(() {}),
                      updateOnChange: true,
                      child: MenuOptionWidget(
                        compactView: _model.compactView,
                        menuName: 'Leads',
                        iconActive: Icon(
                          FFIcons.kuserGroup,
                          color: FlutterFlowTheme.of(context).primary,
                          size: 18.0,
                        ),
                        iconInactive: Icon(
                          FFIcons.kusersGroup,
                          color: FlutterFlowTheme.of(context).secondaryText,
                          size: 18.0,
                        ),
                        badgeValue: 12,
                        itemColors: FlutterFlowTheme.of(context).primary,
                        navigateAction: (pageName) async {
                          FFAppState().selectedPage = pageName!;
                          safeSetState(() {});

                          context.goNamed(
                            LeadsWidget.routeName,
                            extra: <String, dynamic>{
                              kTransitionInfoKey: TransitionInfo(
                                hasTransition: true,
                                transitionType: PageTransitionType.fade,
                                duration: Duration(milliseconds: 0),
                              ),
                            },
                          );
                        },
                      ),
                    ),
                    wrapWithModel(
                      model: _model.chatsOptionModel,
                      updateCallback: () => safeSetState(() {}),
                      updateOnChange: true,
                      child: MenuOptionWidget(
                        compactView: _model.compactView,
                        menuName: 'Chats',
                        iconActive: Icon(
                          FFIcons.kchatCircleDots,
                          color: FlutterFlowTheme.of(context).primary,
                          size: 18.0,
                        ),
                        iconInactive: Icon(
                          FFIcons.kchatCircleDots,
                          color: FlutterFlowTheme.of(context).secondaryText,
                          size: 18.0,
                        ),
                        badgeValue: 3,
                        itemColors: FlutterFlowTheme.of(context).primary,
                        navigateAction: (pageName) async {
                          FFAppState().selectedPage = pageName!;
                          safeSetState(() {});

                          context.goNamed(
                            ChatsWidget.routeName,
                            extra: <String, dynamic>{
                              kTransitionInfoKey: TransitionInfo(
                                hasTransition: true,
                                transitionType: PageTransitionType.fade,
                                duration: Duration(milliseconds: 0),
                              ),
                            },
                          );
                        },
                      ),
                    ),
                    wrapWithModel(
                      model: _model.settingsOptionModel1,
                      updateCallback: () => safeSetState(() {}),
                      updateOnChange: true,
                      child: MenuOptionWidget(
                        compactView: _model.compactView,
                        menuName: 'Configuración',
                        iconActive: Icon(
                          FFIcons.ksettings,
                          color: FlutterFlowTheme.of(context).primary,
                          size: 18.0,
                        ),
                        iconInactive: Icon(
                          FFIcons.ksettingsOutline,
                          color: FlutterFlowTheme.of(context).secondaryText,
                          size: 18.0,
                        ),
                        itemColors: FlutterFlowTheme.of(context).primary,
                        navigateAction: (pageName) async {
                          if (() {
                            if (MediaQuery.sizeOf(context).width <
                                kBreakpointSmall) {
                              return true;
                            } else if (MediaQuery.sizeOf(context).width <
                                kBreakpointMedium) {
                              return true;
                            } else if (MediaQuery.sizeOf(context).width <
                                kBreakpointLarge) {
                              return false;
                            } else {
                              return false;
                            }
                          }()) {
                            _model.settingsSubMenuActive = true;
                            safeSetState(() {});
                          } else {
                            FFAppState().selectedPage = pageName!;
                            safeSetState(() {});

                            context.goNamed(
                              SettingsPreferencesPageWidget.routeName,
                              extra: <String, dynamic>{
                                kTransitionInfoKey: TransitionInfo(
                                  hasTransition: true,
                                  transitionType: PageTransitionType.fade,
                                  duration: Duration(milliseconds: 0),
                                ),
                              },
                            );
                          }
                        },
                      ),
                    ),
                    if ((_model.settingsSubMenuActive == true) &&
                        responsiveVisibility(
                          context: context,
                          desktop: false,
                        ))
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(22.0, 0.0, 0.0, 0.0),
                        child: wrapWithModel(
                          model: _model.settingsOptionModel2,
                          updateCallback: () => safeSetState(() {}),
                          updateOnChange: true,
                          child: MenuOptionWidget(
                            compactView: _model.compactView,
                            menuName: 'Perfil',
                            iconActive: Icon(
                              Icons.person_outline,
                              color: FlutterFlowTheme.of(context).primary,
                              size: 18.0,
                            ),
                            iconInactive: Icon(
                              Icons.person_outline,
                              color: FlutterFlowTheme.of(context).secondaryText,
                              size: 18.0,
                            ),
                            itemColors: FlutterFlowTheme.of(context).primary,
                            isCloseSessionButton: false,
                            navigateAction: (pageName) async {
                              FFAppState().selectedPage = pageName!;
                              safeSetState(() {});

                              context.goNamed(
                                SettingsProfilePageWidget.routeName,
                                extra: <String, dynamic>{
                                  kTransitionInfoKey: TransitionInfo(
                                    hasTransition: true,
                                    transitionType: PageTransitionType.fade,
                                    duration: Duration(milliseconds: 0),
                                  ),
                                },
                              );
                            },
                          ),
                        ),
                      ),
                    if ((_model.settingsSubMenuActive == true) &&
                        responsiveVisibility(
                          context: context,
                          desktop: false,
                        ))
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(22.0, 0.0, 0.0, 0.0),
                        child: wrapWithModel(
                          model: _model.settingsOptionModel3,
                          updateCallback: () => safeSetState(() {}),
                          updateOnChange: true,
                          child: MenuOptionWidget(
                            compactView: _model.compactView,
                            menuName: 'Notificationes',
                            iconActive: Icon(
                              Icons.notifications_none,
                              color: FlutterFlowTheme.of(context).primary,
                              size: 18.0,
                            ),
                            iconInactive: Icon(
                              Icons.notifications_none,
                              color: FlutterFlowTheme.of(context).secondaryText,
                              size: 18.0,
                            ),
                            itemColors: FlutterFlowTheme.of(context).primary,
                            isCloseSessionButton: false,
                            navigateAction: (pageName) async {
                              FFAppState().selectedPage = pageName!;
                              safeSetState(() {});

                              context.goNamed(
                                SettingsNotificationPageWidget.routeName,
                                extra: <String, dynamic>{
                                  kTransitionInfoKey: TransitionInfo(
                                    hasTransition: true,
                                    transitionType: PageTransitionType.fade,
                                    duration: Duration(milliseconds: 0),
                                  ),
                                },
                              );
                            },
                          ),
                        ),
                      ),
                    if ((_model.settingsSubMenuActive == true) &&
                        responsiveVisibility(
                          context: context,
                          desktop: false,
                        ))
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(22.0, 0.0, 0.0, 0.0),
                        child: wrapWithModel(
                          model: _model.settingsOptionModel4,
                          updateCallback: () => safeSetState(() {}),
                          updateOnChange: true,
                          child: MenuOptionWidget(
                            compactView: _model.compactView,
                            menuName: 'Preferencias',
                            iconActive: Icon(
                              Icons.color_lens_outlined,
                              color: FlutterFlowTheme.of(context).primary,
                              size: 18.0,
                            ),
                            iconInactive: Icon(
                              Icons.color_lens_outlined,
                              color: FlutterFlowTheme.of(context).secondaryText,
                              size: 18.0,
                            ),
                            itemColors: FlutterFlowTheme.of(context).primary,
                            isCloseSessionButton: false,
                            navigateAction: (pageName) async {
                              FFAppState().selectedPage = pageName!;
                              safeSetState(() {});

                              context.goNamed(
                                SettingsPreferencesPageWidget.routeName,
                                extra: <String, dynamic>{
                                  kTransitionInfoKey: TransitionInfo(
                                    hasTransition: true,
                                    transitionType: PageTransitionType.fade,
                                    duration: Duration(milliseconds: 0),
                                  ),
                                },
                              );
                            },
                          ),
                        ),
                      ),
                    if ((_model.settingsSubMenuActive == true) &&
                        responsiveVisibility(
                          context: context,
                          desktop: false,
                        ))
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(22.0, 0.0, 0.0, 0.0),
                        child: wrapWithModel(
                          model: _model.settingsOptionModel5,
                          updateCallback: () => safeSetState(() {}),
                          updateOnChange: true,
                          child: MenuOptionWidget(
                            compactView: _model.compactView,
                            menuName: 'Base de Datos',
                            iconActive: Icon(
                              FFIcons.kdatabase,
                              color: FlutterFlowTheme.of(context).primary,
                              size: 18.0,
                            ),
                            iconInactive: Icon(
                              FFIcons.kdatabase,
                              color: FlutterFlowTheme.of(context).secondaryText,
                              size: 18.0,
                            ),
                            itemColors: FlutterFlowTheme.of(context).primary,
                            isCloseSessionButton: false,
                            navigateAction: (pageName) async {
                              FFAppState().selectedPage = pageName!;
                              safeSetState(() {});

                              context.goNamed(
                                SettingsDatabasePageWidget.routeName,
                                extra: <String, dynamic>{
                                  kTransitionInfoKey: TransitionInfo(
                                    hasTransition: true,
                                    transitionType: PageTransitionType.fade,
                                    duration: Duration(milliseconds: 0),
                                  ),
                                },
                              );
                            },
                          ),
                        ),
                      ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Divider(
                          height: 1.0,
                          thickness: 1.0,
                          color: Color(0xFFF2F2F2),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 8.0, 0.0, 0.0),
                          child: wrapWithModel(
                            model: _model.menuOptionModel,
                            updateCallback: () => safeSetState(() {}),
                            updateOnChange: true,
                            child: MenuOptionWidget(
                              compactView: _model.compactView,
                              menuName: 'Cerrar sesión',
                              iconActive: Icon(
                                FFIcons.klogOut,
                                color: FlutterFlowTheme.of(context).error,
                                size: 18.0,
                              ),
                              iconInactive: Icon(
                                FFIcons.klogOut,
                                color: FlutterFlowTheme.of(context).error,
                                size: 18.0,
                              ),
                              itemColors: FlutterFlowTheme.of(context).error,
                              isCloseSessionButton: true,
                              navigateAction: (pageName) async {
                                FFAppState().selectedPage = pageName!;
                                safeSetState(() {});
                                GoRouter.of(context).prepareAuthEvent();
                                await authManager.signOut();
                                GoRouter.of(context).clearRedirectLocation();

                                context.goNamedAuth(
                                    AuthenticationWidget.routeName,
                                    context.mounted);
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
