import '/backend/api_requests/api_calls.dart';
import '/components/menu_painel_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dart:async';
import 'pag13_colaboradores_widget.dart' show Pag13ColaboradoresWidget;
import 'package:flutter/material.dart';

class Pag13ColaboradoresModel
    extends FlutterFlowModel<Pag13ColaboradoresWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (eu)] action in Pag13Colaboradores widget.
  ApiCallResponse? apiResult301;
  Completer<ApiCallResponse>? apiRequestCompleter;
  // Model for MenuPainel component.
  late MenuPainelModel menuPainelModel;

  @override
  void initState(BuildContext context) {
    menuPainelModel = createModel(context, () => MenuPainelModel());
  }

  @override
  void dispose() {
    menuPainelModel.dispose();
  }

  /// Additional helper methods.
  Future waitForApiRequestCompleted({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = apiRequestCompleter?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
