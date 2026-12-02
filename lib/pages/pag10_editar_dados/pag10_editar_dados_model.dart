import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pag10_editar_dados_widget.dart' show Pag10EditarDadosWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class Pag10EditarDadosModel extends FlutterFlowModel<Pag10EditarDadosWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextFieldname widget.
  FocusNode? textFieldnameFocusNode;
  TextEditingController? textFieldnameTextController;
  String? Function(BuildContext, String?)? textFieldnameTextControllerValidator;
  // State field(s) for TextFieldemail widget.
  FocusNode? textFieldemailFocusNode;
  TextEditingController? textFieldemailTextController;
  String? Function(BuildContext, String?)?
      textFieldemailTextControllerValidator;
  // State field(s) for TextFieldcpf widget.
  FocusNode? textFieldcpfFocusNode;
  TextEditingController? textFieldcpfTextController;
  late MaskTextInputFormatter textFieldcpfMask;
  String? Function(BuildContext, String?)? textFieldcpfTextControllerValidator;
  // State field(s) for TextFieldcelular widget.
  FocusNode? textFieldcelularFocusNode;
  TextEditingController? textFieldcelularTextController;
  late MaskTextInputFormatter textFieldcelularMask;
  String? Function(BuildContext, String?)?
      textFieldcelularTextControllerValidator;
  // Stores action output result for [Backend Call - API (atualizarPerfil)] action in Container widget.
  ApiCallResponse? editOut;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldnameFocusNode?.dispose();
    textFieldnameTextController?.dispose();

    textFieldemailFocusNode?.dispose();
    textFieldemailTextController?.dispose();

    textFieldcpfFocusNode?.dispose();
    textFieldcpfTextController?.dispose();

    textFieldcelularFocusNode?.dispose();
    textFieldcelularTextController?.dispose();
  }
}
