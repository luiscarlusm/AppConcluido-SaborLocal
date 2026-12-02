import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pag19_esqueci_senha_widget.dart' show Pag19EsqueciSenhaWidget;
import 'package:flutter/material.dart';

class Pag19EsqueciSenhaModel extends FlutterFlowModel<Pag19EsqueciSenhaWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (EnviarCodigoReset)] action in Button widget.
  ApiCallResponse? apiResultanf;
  // State field(s) for emailReset widget.
  FocusNode? emailResetFocusNode;
  TextEditingController? emailResetTextController;
  String? Function(BuildContext, String?)? emailResetTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    emailResetFocusNode?.dispose();
    emailResetTextController?.dispose();
  }
}
