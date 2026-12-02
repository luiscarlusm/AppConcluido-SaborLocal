import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pag13_login_dashboard_widget.dart' show Pag13LoginDashboardWidget;
import 'package:flutter/material.dart';

class Pag13LoginDashboardModel
    extends FlutterFlowModel<Pag13LoginDashboardWidget> {
  ///  Local state fields for this page.

  String? erroLogin = '';

  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for TextField widget.
  late FocusNode textFieldPasswordVisibilityFocusNode2;
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  late bool passwordVisibility;
  String? Function(BuildContext, String?)? textController2Validator;
  // Stores action output result for [Backend Call - API (Login)] action in Button widget.
  ApiCallResponse? apiResultgu0;
  // Stores action output result for [Backend Call - API (eu)] action in Button widget.
  ApiCallResponse? apiResult6nc;

  @override
  void initState(BuildContext context) {
    textFieldPasswordVisibilityFocusNode2 = FocusNode();
    passwordVisibility = false;
  }

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();
    textFieldPasswordVisibilityFocusNode2.dispose();
  }
}
