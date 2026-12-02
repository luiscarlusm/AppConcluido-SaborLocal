import '/components/contador_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'resumo_valores_widget.dart' show ResumoValoresWidget;
import 'package:flutter/material.dart';

class ResumoValoresModel extends FlutterFlowModel<ResumoValoresWidget> {
  ///  State fields for stateful widgets in this component.

  // Models for contador dynamic component.
  late FlutterFlowDynamicModels<ContadorModel> contadorModels;

  @override
  void initState(BuildContext context) {
    contadorModels = FlutterFlowDynamicModels(() => ContadorModel());
  }

  @override
  void dispose() {
    contadorModels.dispose();
  }
}
