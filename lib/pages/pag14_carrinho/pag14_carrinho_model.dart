import '/components/contador_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pag14_carrinho_widget.dart' show Pag14CarrinhoWidget;
import 'package:flutter/material.dart';

class Pag14CarrinhoModel extends FlutterFlowModel<Pag14CarrinhoWidget> {
  ///  State fields for stateful widgets in this page.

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
