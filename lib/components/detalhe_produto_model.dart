import '/components/contador_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'detalhe_produto_widget.dart' show DetalheProdutoWidget;
import 'package:flutter/material.dart';

class DetalheProdutoModel extends FlutterFlowModel<DetalheProdutoWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for contador component.
  late ContadorModel contadorModel;

  @override
  void initState(BuildContext context) {
    contadorModel = createModel(context, () => ContadorModel());
  }

  @override
  void dispose() {
    contadorModel.dispose();
  }
}
