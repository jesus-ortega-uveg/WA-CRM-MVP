import '/components/activity_item_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'recent_activity_card_widget.dart' show RecentActivityCardWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class RecentActivityCardModel
    extends FlutterFlowModel<RecentActivityCardWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for ActivityItem component.
  late ActivityItemModel activityItemModel1;
  // Model for ActivityItem component.
  late ActivityItemModel activityItemModel2;
  // Model for ActivityItem component.
  late ActivityItemModel activityItemModel3;

  @override
  void initState(BuildContext context) {
    activityItemModel1 = createModel(context, () => ActivityItemModel());
    activityItemModel2 = createModel(context, () => ActivityItemModel());
    activityItemModel3 = createModel(context, () => ActivityItemModel());
  }

  @override
  void dispose() {
    activityItemModel1.dispose();
    activityItemModel2.dispose();
    activityItemModel3.dispose();
  }
}
