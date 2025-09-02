import '/components/sales_funnel_item_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'sales_funnel_chart_widget.dart' show SalesFunnelChartWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SalesFunnelChartModel extends FlutterFlowModel<SalesFunnelChartWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for SalesFunnelItem component.
  late SalesFunnelItemModel salesFunnelItemModel;

  @override
  void initState(BuildContext context) {
    salesFunnelItemModel = createModel(context, () => SalesFunnelItemModel());
  }

  @override
  void dispose() {
    salesFunnelItemModel.dispose();
  }
}
