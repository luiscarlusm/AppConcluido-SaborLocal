import '/components/cartao_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pag11_pagamentos_widget.dart' show Pag11PagamentosWidget;
import 'package:flutter/material.dart';

class Pag11PagamentosModel extends FlutterFlowModel<Pag11PagamentosWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for cartao component.
  late CartaoModel cartaoModel1;
  // Model for cartao component.
  late CartaoModel cartaoModel2;
  // Model for cartao component.
  late CartaoModel cartaoModel3;

  @override
  void initState(BuildContext context) {
    cartaoModel1 = createModel(context, () => CartaoModel());
    cartaoModel2 = createModel(context, () => CartaoModel());
    cartaoModel3 = createModel(context, () => CartaoModel());
  }

  @override
  void dispose() {
    cartaoModel1.dispose();
    cartaoModel2.dispose();
    cartaoModel3.dispose();
  }
}
