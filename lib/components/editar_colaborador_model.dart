import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'editar_colaborador_widget.dart' show EditarColaboradorWidget;
import 'package:flutter/material.dart';

class EditarColaboradorModel extends FlutterFlowModel<EditarColaboradorWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for campoNome widget.
  FocusNode? campoNomeFocusNode;
  TextEditingController? campoNomeTextController;
  String? Function(BuildContext, String?)? campoNomeTextControllerValidator;
  // State field(s) for campoEmail widget.
  FocusNode? campoEmailFocusNode;
  TextEditingController? campoEmailTextController;
  String? Function(BuildContext, String?)? campoEmailTextControllerValidator;
  // State field(s) for campoPapel widget.
  int? campoPapelValue;
  FormFieldController<int>? campoPapelValueController;
  // Stores action output result for [Backend Call - API (editarColaborador)] action in Button widget.
  ApiCallResponse? apiResultw5s;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    campoNomeFocusNode?.dispose();
    campoNomeTextController?.dispose();

    campoEmailFocusNode?.dispose();
    campoEmailTextController?.dispose();
  }
}
