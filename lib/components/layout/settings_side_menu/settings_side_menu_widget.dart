import '/backend/schema/enums/enums.dart';
import '/components/menu_option/menu_option_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'settings_side_menu_model.dart';
export 'settings_side_menu_model.dart';

class SettingsSideMenuWidget extends StatefulWidget {
  const SettingsSideMenuWidget({
    super.key,
    required this.onSelectSection,
  });

  final Future Function()? onSelectSection;

  @override
  State<SettingsSideMenuWidget> createState() => _SettingsSideMenuWidgetState();
}

class _SettingsSideMenuWidgetState extends State<SettingsSideMenuWidget> {
  late SettingsSideMenuModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SettingsSideMenuModel());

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
      width: 280.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).primaryBackground,
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          wrapWithModel(
            model: _model.profileOptionModel,
            updateCallback: () => safeSetState(() {}),
            updateOnChange: true,
            child: MenuOptionWidget(
              compactView: false,
              menuName: 'Perfil',
              iconActive: Icon(
                Icons.person_outlined,
                color: FlutterFlowTheme.of(context).primary,
                size: 18.0,
              ),
              iconInactive: Icon(
                FFIcons.ksquares2x2,
                color: FlutterFlowTheme.of(context).secondaryText,
                size: 18.0,
              ),
              navigateAction: (pageName) async {
                FFAppState().settingsSection = SettingsSection.perfil;
                safeSetState(() {});
                await widget.onSelectSection?.call();
              },
            ),
          ),
          wrapWithModel(
            model: _model.leadsOptionModel,
            updateCallback: () => safeSetState(() {}),
            updateOnChange: true,
            child: MenuOptionWidget(
              compactView: false,
              menuName: 'Notificaciones',
              iconActive: Icon(
                FFIcons.kshoppingCart,
                color: FlutterFlowTheme.of(context).primary,
                size: 18.0,
              ),
              iconInactive: Icon(
                Icons.notifications_none_rounded,
                color: FlutterFlowTheme.of(context).secondaryText,
                size: 18.0,
              ),
              badgeValue: 12,
              navigateAction: (pageName) async {
                FFAppState().settingsSection = SettingsSection.notificaciones;
                safeSetState(() {});
              },
            ),
          ),
          wrapWithModel(
            model: _model.chatsOptionModel,
            updateCallback: () => safeSetState(() {}),
            updateOnChange: true,
            child: MenuOptionWidget(
              compactView: false,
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
              badgeValue: 3,
              isCloseSessionButton: false,
              navigateAction: (pageName) async {
                FFAppState().settingsSection = SettingsSection.preferencias;
                safeSetState(() {});
                await widget.onSelectSection?.call();
              },
            ),
          ),
          wrapWithModel(
            model: _model.settingsOptionModel1,
            updateCallback: () => safeSetState(() {}),
            updateOnChange: true,
            child: MenuOptionWidget(
              compactView: false,
              menuName: 'Base de Datos',
              iconActive: Icon(
                FFIcons.kdatabase,
                color: FlutterFlowTheme.of(context).primary,
                size: 18.0,
              ),
              iconInactive: Icon(
                FFIcons.kdocumentText,
                color: FlutterFlowTheme.of(context).secondaryText,
                size: 18.0,
              ),
              navigateAction: (pageName) async {
                FFAppState().settingsSection = SettingsSection.base_de_datos;
                safeSetState(() {});
              },
            ),
          ),
          if (false)
            wrapWithModel(
              model: _model.settingsOptionModel2,
              updateCallback: () => safeSetState(() {}),
              updateOnChange: true,
              child: MenuOptionWidget(
                compactView: false,
                menuName: 'Automatización',
                iconActive: FaIcon(
                  FontAwesomeIcons.robot,
                  color: FlutterFlowTheme.of(context).primary,
                  size: 18.0,
                ),
                iconInactive: Icon(
                  FFIcons.kdocumentText,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 18.0,
                ),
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
          if (false)
            wrapWithModel(
              model: _model.settingsOptionModel3,
              updateCallback: () => safeSetState(() {}),
              updateOnChange: true,
              child: MenuOptionWidget(
                menuName: 'Analíticas',
                iconActive: Icon(
                  FFIcons.ktable,
                  color: FlutterFlowTheme.of(context).primary,
                  size: 18.0,
                ),
                iconInactive: Icon(
                  FFIcons.kdocumentText,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 18.0,
                ),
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
          if (false)
            wrapWithModel(
              model: _model.settingsOptionModel4,
              updateCallback: () => safeSetState(() {}),
              updateOnChange: true,
              child: MenuOptionWidget(
                compactView: false,
                menuName: 'Seguridad',
                iconActive: Icon(
                  Icons.security,
                  color: FlutterFlowTheme.of(context).primary,
                  size: 18.0,
                ),
                iconInactive: Icon(
                  FFIcons.kdocumentText,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 18.0,
                ),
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
        ],
      ),
    );
  }
}
