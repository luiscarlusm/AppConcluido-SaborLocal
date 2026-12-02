import '/backend/api_requests/api_calls.dart';
import '/components/menu_painel_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pag13_dashboard_widget.dart' show Pag13DashboardWidget;
import 'package:flutter/material.dart';

class Pag13DashboardModel extends FlutterFlowModel<Pag13DashboardWidget> {
  ///  Local state fields for this page.

  String? nomeAdmin = '';

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (eu)] action in Pag13Dashboard widget.
  ApiCallResponse? apiResult301;
  // Model for MenuPainel component.
  late MenuPainelModel menuPainelModel;

  @override
  void initState(BuildContext context) {
    menuPainelModel = createModel(context, () => MenuPainelModel());
  }

  @override
  void dispose() {
    menuPainelModel.dispose();
  }
}
