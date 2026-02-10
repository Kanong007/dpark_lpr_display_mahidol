import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:math';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'mahidol_display_l_p_r_widget.dart' show MahidolDisplayLPRWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MahidolDisplayLPRModel extends FlutterFlowModel<MahidolDisplayLPRWidget> {
  ///  Local state fields for this page.

  String? _lpsImageUrl;
  set lpsImageUrl(String? value) {
    _lpsImageUrl = value;
    debugLogWidgetClass(this);
  }

  String? get lpsImageUrl => _lpsImageUrl;

  final Map<String, DebugDataField> debugGeneratorVariables = {};
  final Map<String, DebugDataField> debugBackendQueries = {};
  final Map<String, FlutterFlowModel> widgetBuilderComponents = {};
  @override
  void initState(BuildContext context) {
    debugLogWidgetClass(this);
  }

  @override
  void dispose() {}

  @override
  WidgetClassDebugData toWidgetClassDebugData() => WidgetClassDebugData(
        localStates: {
          'lpsImageUrl': debugSerializeParam(
            lpsImageUrl,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/mahidol-university-neuq51?tab=uiBuilder&page=Mahidol_DisplayLPR',
            searchReference:
                'reference=QhwKFAoLbHBzSW1hZ2VVcmwSBWhoYXBkcgQIBCAAUAFaC2xwc0ltYWdlVXJsYhJNYWhpZG9sX0Rpc3BsYXlMUFI=',
            name: 'String',
            nullable: true,
          )
        },
        generatorVariables: debugGeneratorVariables,
        backendQueries: debugBackendQueries,
        componentStates: {
          ...widgetBuilderComponents.map(
            (key, value) => MapEntry(
              key,
              value.toWidgetClassDebugData(),
            ),
          ),
        }.withoutNulls,
        link:
            'https://app.flutterflow.io/project/mahidol-university-neuq51/tab=uiBuilder&page=Mahidol_DisplayLPR',
        searchReference:
            'reference=OhJNYWhpZG9sX0Rpc3BsYXlMUFJQAVoSTWFoaWRvbF9EaXNwbGF5TFBS',
        widgetClassName: 'Mahidol_DisplayLPR',
      );
}
