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
import 'dashboard_home_widget.dart' show DashboardHomeWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class DashboardHomeModel extends FlutterFlowModel<DashboardHomeWidget> {
  ///  Local state fields for this page.

  bool showFilters = false;

  ///  State fields for stateful widgets in this page.

  // Model for SideBar component.
  late SideBarModel sideBarModel1;
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // Model for FiltersPanel component.
  late FiltersPanelModel filtersPanelModel;
  // Model for KdiCard component.
  late KdiCardModel kdiCardModel1;
  // Model for KdiCard component.
  late KdiCardModel kdiCardModel2;
  // Model for KdiCard component.
  late KdiCardModel kdiCardModel3;
  // Model for KdiCard component.
  late KdiCardModel kdiCardModel4;
  // Model for KdiCard component.
  late KdiCardModel kdiCardModel5;
  // Model for KdiCard component.
  late KdiCardModel kdiCardModel6;
  // Model for KdiCard component.
  late KdiCardModel kdiCardModel7;
  // Model for KdiCard component.
  late KdiCardModel kdiCardModel8;
  // Model for SalesFunnelChart component.
  late SalesFunnelChartModel salesFunnelChartModel;
  // Model for RecentActivityCard component.
  late RecentActivityCardModel recentActivityCardModel;
  // Model for UserTasksGrid component.
  late UserTasksGridModel userTasksGridModel;
  // Model for SideBar component.
  late SideBarModel sideBarModel2;

  @override
  void initState(BuildContext context) {
    sideBarModel1 = createModel(context, () => SideBarModel());
    filtersPanelModel = createModel(context, () => FiltersPanelModel());
    kdiCardModel1 = createModel(context, () => KdiCardModel());
    kdiCardModel2 = createModel(context, () => KdiCardModel());
    kdiCardModel3 = createModel(context, () => KdiCardModel());
    kdiCardModel4 = createModel(context, () => KdiCardModel());
    kdiCardModel5 = createModel(context, () => KdiCardModel());
    kdiCardModel6 = createModel(context, () => KdiCardModel());
    kdiCardModel7 = createModel(context, () => KdiCardModel());
    kdiCardModel8 = createModel(context, () => KdiCardModel());
    salesFunnelChartModel = createModel(context, () => SalesFunnelChartModel());
    recentActivityCardModel =
        createModel(context, () => RecentActivityCardModel());
    userTasksGridModel = createModel(context, () => UserTasksGridModel());
    sideBarModel2 = createModel(context, () => SideBarModel());
  }

  @override
  void dispose() {
    sideBarModel1.dispose();
    filtersPanelModel.dispose();
    kdiCardModel1.dispose();
    kdiCardModel2.dispose();
    kdiCardModel3.dispose();
    kdiCardModel4.dispose();
    kdiCardModel5.dispose();
    kdiCardModel6.dispose();
    kdiCardModel7.dispose();
    kdiCardModel8.dispose();
    salesFunnelChartModel.dispose();
    recentActivityCardModel.dispose();
    userTasksGridModel.dispose();
    sideBarModel2.dispose();
  }
}
