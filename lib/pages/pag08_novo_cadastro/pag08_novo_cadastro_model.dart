import '/components/cadastra_novo_endereco_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pag08_novo_cadastro_widget.dart' show Pag08NovoCadastroWidget;
import 'package:flutter/material.dart';

class Pag08NovoCadastroModel extends FlutterFlowModel<Pag08NovoCadastroWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for CadastraNovoEndereco component.
  late CadastraNovoEnderecoModel cadastraNovoEnderecoModel;

  @override
  void initState(BuildContext context) {
    cadastraNovoEnderecoModel =
        createModel(context, () => CadastraNovoEnderecoModel());
  }

  @override
  void dispose() {
    cadastraNovoEnderecoModel.dispose();
  }
}
