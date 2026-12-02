import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:aligned_tooltip/aligned_tooltip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'contador_model.dart';
export 'contador_model.dart';

class ContadorWidget extends StatefulWidget {
  const ContadorWidget({
    super.key,
    required this.produtoId,
    required this.nome,
    required this.preco,
    required this.imagem,
    this.descricao,
  });

  final int? produtoId;
  final String? nome;
  final double? preco;
  final String? imagem;
  final String? descricao;

  @override
  State<ContadorWidget> createState() => _ContadorWidgetState();
}

class _ContadorWidgetState extends State<ContadorWidget>
    with TickerProviderStateMixin {
  late ContadorModel _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ContadorModel());

    animationsMap.addAll({
      'textOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        applyInitialState: true,
        effectsBuilder: () => [
          SaturateEffect(
            curve: Curves.easeOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'textOnActionTriggerAnimation': AnimationInfo(
        trigger: AnimationTrigger.onActionTrigger,
        applyInitialState: true,
        effectsBuilder: () => [
          ScaleEffect(
            curve: Curves.easeOut,
            delay: 0.0.ms,
            duration: 150.0.ms,
            begin: Offset(1.0, 1.0),
            end: Offset(3.0, 1.0),
          ),
        ],
      ),
    });
    setupAnimations(
      animationsMap.values.where((anim) =>
          anim.trigger == AnimationTrigger.onActionTrigger ||
          !anim.applyInitialState),
      this,
    );
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: (FFCrossAxisAlignment.end).flutterValue,
      textBaseline: TextBaseline.alphabetic,
      children: [
        if (functions
                .quantidadeDoProduto(
                    FFAppState().carrinho.toList(), widget.produtoId)
                .toString() !=
            '0')
          Container(
            height: 36.0,
            decoration: BoxDecoration(
              color: Color(0xFFB5562B),
              borderRadius: BorderRadius.circular(18.0),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
              crossAxisAlignment: (FFCrossAxisAlignment.center).flutterValue,
              textBaseline: TextBaseline.alphabetic,
              children: [
                AlignedTooltip(
                  content: Padding(
                    padding: EdgeInsets.all(4.0),
                    child: Text(
                      'Diminuir quantidade',
                      style: FlutterFlowTheme.of(context).bodyLarge.override(
                            font: GoogleFonts.outfit(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyLarge
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyLarge
                                  .fontStyle,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyLarge
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyLarge
                                .fontStyle,
                          ),
                    ),
                  ),
                  offset: 4.0,
                  preferredDirection: AxisDirection.down,
                  borderRadius: BorderRadius.circular(8.0),
                  backgroundColor:
                      FlutterFlowTheme.of(context).secondaryBackground,
                  elevation: 4.0,
                  tailBaseWidth: 24.0,
                  tailLength: 12.0,
                  waitDuration: Duration(milliseconds: 100),
                  showDuration: Duration(milliseconds: 1500),
                  triggerMode: TooltipTriggerMode.tap,
                  child: FlutterFlowIconButton(
                    borderRadius: 8.0,
                    buttonSize: 36.0,
                    fillColor: Color(0x004B39EF),
                    icon: Icon(
                      Icons.remove,
                      color: Color(0xFFFFFAF0),
                      size: 16.0,
                    ),
                    onPressed: () async {
                      FFAppState().carrinho = functions
                          .atualizarCarrinho(
                              FFAppState().carrinho.toList(),
                              widget.produtoId,
                              widget.nome,
                              widget.preco,
                              -1,
                              widget.imagem,
                              widget.descricao)!
                          .toList()
                          .cast<ItemCarrinhoStruct>();
                      _model.updatePage(() {});
                    },
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(8.0, 2.0, 8.0, 0.0),
                    child: Container(
                      width: 24.0,
                      decoration: BoxDecoration(),
                      child: Text(
                        functions
                            .quantidadeDoProduto(FFAppState().carrinho.toList(),
                                widget.produtoId)
                            .toString(),
                        textAlign: TextAlign.center,
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.outfit(
                                fontWeight: FontWeight.w600,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: Color(0xFFFFFAF0),
                              fontSize: 16.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      )
                          .animateOnPageLoad(
                              animationsMap['textOnPageLoadAnimation']!)
                          .animateOnActionTrigger(
                            animationsMap['textOnActionTriggerAnimation']!,
                          ),
                    ),
                  ),
                ),
                AlignedTooltip(
                  content: Padding(
                    padding: EdgeInsets.all(4.0),
                    child: Text(
                      'Aumentar quantidade',
                      style: FlutterFlowTheme.of(context).bodyLarge.override(
                            font: GoogleFonts.outfit(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyLarge
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyLarge
                                  .fontStyle,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyLarge
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyLarge
                                .fontStyle,
                          ),
                    ),
                  ),
                  offset: 4.0,
                  preferredDirection: AxisDirection.down,
                  borderRadius: BorderRadius.circular(8.0),
                  backgroundColor:
                      FlutterFlowTheme.of(context).secondaryBackground,
                  elevation: 4.0,
                  tailBaseWidth: 24.0,
                  tailLength: 12.0,
                  waitDuration: Duration(milliseconds: 100),
                  showDuration: Duration(milliseconds: 1500),
                  triggerMode: TooltipTriggerMode.tap,
                  child: FlutterFlowIconButton(
                    borderRadius: 8.0,
                    buttonSize: 36.0,
                    fillColor: Color(0x004B39EF),
                    icon: Icon(
                      Icons.add,
                      color: Color(0xFFFFFAF0),
                      size: 16.0,
                    ),
                    onPressed: () async {
                      FFAppState().carrinho = functions
                          .atualizarCarrinho(
                              FFAppState().carrinho.toList(),
                              widget.produtoId,
                              widget.nome,
                              widget.preco,
                              1,
                              widget.imagem,
                              widget.descricao)!
                          .toList()
                          .cast<ItemCarrinhoStruct>();
                      _model.updatePage(() {});
                    },
                  ),
                ),
              ],
            ),
          ),
        if (functions
                .quantidadeDoProduto(
                    FFAppState().carrinho.toList(), widget.produtoId)
                .toString() ==
            '0')
          FFButtonWidget(
            onPressed: () async {
              FFAppState().carrinho = functions
                  .atualizarCarrinho(
                      FFAppState().carrinho.toList(),
                      widget.produtoId,
                      widget.nome,
                      widget.preco,
                      1,
                      widget.imagem,
                      widget.descricao)!
                  .toList()
                  .cast<ItemCarrinhoStruct>();
              _model.updatePage(() {});
            },
            text: 'Adicionar',
            icon: Icon(
              Icons.add,
              size: 14.0,
            ),
            options: FFButtonOptions(
              height: 36.0,
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
              iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
              iconColor: Color(0xFFB5562B),
              color: Color(0x00B5562B),
              textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                    font: GoogleFonts.outfit(
                      fontWeight:
                          FlutterFlowTheme.of(context).titleSmall.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).titleSmall.fontStyle,
                    ),
                    color: Color(0xFFB5562B),
                    fontSize: 14.0,
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).titleSmall.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleSmall.fontStyle,
                  ),
              elevation: 0.0,
              borderSide: BorderSide(
                color: Color(0xFFB5562B),
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(18.0),
            ),
          ),
      ],
    );
  }
}
