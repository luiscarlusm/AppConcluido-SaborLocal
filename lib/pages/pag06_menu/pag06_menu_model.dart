import '/backend/api_requests/api_calls.dart';
import '/components/contador_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'pag06_menu_widget.dart' show Pag06MenuWidget;
import 'package:flutter/material.dart';

class Pag06MenuModel extends FlutterFlowModel<Pag06MenuWidget> {
  ///  Local state fields for this page.

  String busca = '    ';

  dynamic perfil;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (perfil)] action in Pag06Menu widget.
  ApiCallResponse? apiResultfgz;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController;
  int carouselCurrentIndex = 1;

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Models for contador dynamic component.
  late FlutterFlowDynamicModels<ContadorModel> contadorModels1;
  // Models for contador dynamic component.
  late FlutterFlowDynamicModels<ContadorModel> contadorModels2;

  /// Query cache managers for this widget.

  final _produtosManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> produtos({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _produtosManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearProdutosCache() => _produtosManager.clear();
  void clearProdutosCacheKey(String? uniqueKey) =>
      _produtosManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    contadorModels1 = FlutterFlowDynamicModels(() => ContadorModel());
    contadorModels2 = FlutterFlowDynamicModels(() => ContadorModel());
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    tabBarController?.dispose();
    contadorModels1.dispose();
    contadorModels2.dispose();

    /// Dispose query cache managers for this widget.

    clearProdutosCache();
  }
}
