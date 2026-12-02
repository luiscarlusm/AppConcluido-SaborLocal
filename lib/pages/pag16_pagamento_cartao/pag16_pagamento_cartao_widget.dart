import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'pag16_pagamento_cartao_model.dart';
export 'pag16_pagamento_cartao_model.dart';

/// Tela de cadastrar pagamento com cartão de crédito
class Pag16PagamentoCartaoWidget extends StatefulWidget {
  const Pag16PagamentoCartaoWidget({
    super.key,
    double? valor,
  }) : this.valor = valor ?? 0.0;

  final double valor;

  static String routeName = 'Pag16PagamentoCartao';
  static String routePath = '/pag16PagamentoCartao';

  @override
  State<Pag16PagamentoCartaoWidget> createState() =>
      _Pag16PagamentoCartaoWidgetState();
}

class _Pag16PagamentoCartaoWidgetState
    extends State<Pag16PagamentoCartaoWidget> {
  late Pag16PagamentoCartaoModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Pag16PagamentoCartaoModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFFFBF3D9),
        body: SafeArea(
          top: true,
          child: SingleChildScrollView(
            primary: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  width: double.infinity,
                  height: 520.0,
                  child: custom_widgets.CartaoSaborLocal(
                    width: double.infinity,
                    height: 520.0,
                    valor: widget.valor,
                    authToken: FFAppState().authToken,
                    parcelas: 1,
                    carrinho: FFAppState().carrinho,
                    onSucesso: () async {
                      context.goNamed(
                        Pag17PedidoConfirmadoWidget.routeName,
                        queryParameters: {
                          'valor': serializeParam(
                            widget.valor,
                            ParamType.double,
                          ),
                          'formaPagamento': serializeParam(
                            'Cartão de crédito',
                            ParamType.String,
                          ),
                        }.withoutNulls,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
