import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pag20_redefinir_senha_widget.dart' show Pag20RedefinirSenhaWidget;
import 'package:flutter/material.dart';

class Pag20RedefinirSenhaModel
    extends FlutterFlowModel<Pag20RedefinirSenhaWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for PinCode widget.
  TextEditingController? pinCodeController;
  FocusNode? pinCodeFocusNode;
  String? Function(BuildContext, String?)? pinCodeControllerValidator;
  // Stores action output result for [Backend Call - API (RedefinirSenha)] action in Button widget.
  ApiCallResponse? apiResultanf;
  // State field(s) for novaSenha widget.
  late FocusNode novaSenhaPasswordVisibilityFocusNode;
  FocusNode? novaSenhaFocusNode;
  TextEditingController? novaSenhaTextController;
  late bool novaSenhaVisibility;
  String? Function(BuildContext, String?)? novaSenhaTextControllerValidator;
  // State field(s) for confirmarSenha widget.
  late FocusNode confirmarSenhaPasswordVisibilityFocusNode;
  FocusNode? confirmarSenhaFocusNode;
  TextEditingController? confirmarSenhaTextController;
  late bool confirmarSenhaVisibility;
  String? Function(BuildContext, String?)?
      confirmarSenhaTextControllerValidator;

  @override
  void initState(BuildContext context) {
    pinCodeController = TextEditingController();
    novaSenhaPasswordVisibilityFocusNode = FocusNode();
    novaSenhaVisibility = false;
    confirmarSenhaPasswordVisibilityFocusNode = FocusNode();
    confirmarSenhaVisibility = false;
  }

  @override
  void dispose() {
    pinCodeFocusNode?.dispose();
    pinCodeController?.dispose();

    novaSenhaFocusNode?.dispose();
    novaSenhaTextController?.dispose();
    novaSenhaPasswordVisibilityFocusNode.dispose();
    confirmarSenhaFocusNode?.dispose();
    confirmarSenhaTextController?.dispose();
    confirmarSenhaPasswordVisibilityFocusNode.dispose();
  }
}
