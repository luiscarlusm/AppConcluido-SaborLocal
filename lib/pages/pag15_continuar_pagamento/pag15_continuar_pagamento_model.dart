import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pag15_continuar_pagamento_widget.dart'
    show Pag15ContinuarPagamentoWidget;
import 'package:flutter/material.dart';

class Pag15ContinuarPagamentoModel
    extends FlutterFlowModel<Pag15ContinuarPagamentoWidget> {
  ///  Local state fields for this page.

  String metodoPagamento = 'credito';

  bool mostrarLista = false;

  String? enderecoSelecionado;

  int? enderecoIdSelecionado;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
