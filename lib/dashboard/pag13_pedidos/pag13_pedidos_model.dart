import '/backend/api_requests/api_calls.dart';
import '/components/menu_painel_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dart:async';
import 'pag13_pedidos_widget.dart' show Pag13PedidosWidget;
import 'package:flutter/material.dart';

class Pag13PedidosModel extends FlutterFlowModel<Pag13PedidosWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (eu)] action in Pag13Pedidos widget.
  ApiCallResponse? apiResult301;
  // Model for MenuPainel component.
  late MenuPainelModel menuPainelModel;
  // Stores action output result for [Backend Call - API (mudarStatus)] action in Button widget.
  ApiCallResponse? apiResultz0d;
  Completer<ApiCallResponse>? apiRequestCompleter;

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
