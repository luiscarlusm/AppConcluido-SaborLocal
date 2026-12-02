import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pag09_perfil_widget.dart' show Pag09PerfilWidget;
import 'package:flutter/material.dart';

class Pag09PerfilModel extends FlutterFlowModel<Pag09PerfilWidget> {
  ///  Local state fields for this page.

  dynamic perfil;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (perfil)] action in Pag09Perfil widget.
  ApiCallResponse? perfilOut;
  bool isDataUploading_fotoLocal = false;
  FFUploadedFile uploadedLocalFile_fotoLocal =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Backend Call - API (atualizarFoto)] action in IconButton widget.
  ApiCallResponse? apiResultqb8;
  // Stores action output result for [Backend Call - API (perfil)] action in IconButton widget.
  ApiCallResponse? perfilOut2;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
