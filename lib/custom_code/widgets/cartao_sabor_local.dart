// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:math' as math;
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

// ============================================================
//  CartaoSaborLocal  -  Sabor Local
//  Cadastro de cartão em 4 etapas (número, nome, validade, CVV).
//
//  Ao tocar em "Pagar", o próprio widget chama o endpoint
//  asaas_pagar_cartao do Xano. Se a Asaas confirmar, dispara onSucesso.
//  Manda junto os itens do carrinho (parâmetro carrinho),
//  que o Xano grava na ITEM_PEDIDO.
//  Se recusar, mostra a mensagem de erro no campo.
//  Os dados do cartão NÃO ficam guardados em App State.
// ============================================================

class CartaoSaborLocal extends StatefulWidget {
  const CartaoSaborLocal({
    super.key,
    this.width,
    this.height,
    this.valor,
    this.authToken,
    this.parcelas,
    this.carrinho,
    this.onSucesso,
  });

  final double? width;
  final double? height;
  final double? valor;
  final String? authToken;
  final int? parcelas;
  final List<ItemCarrinhoStruct>? carrinho;
  final Future Function()? onSucesso;

  @override
  State<CartaoSaborLocal> createState() => _CartaoSaborLocalState();
}

class _CartaoSaborLocalState extends State<CartaoSaborLocal> {
  // ---- Endpoint do Xano (asaas_pagar_cartao) ----
  static const String _urlPagamento =
      'https://x8ki-letl-twmt.n7.xano.io/api:SYYH5eRT/asaas_pagar_cartao';

  // ---- Paleta Sabor Local ----
  static const Color _corPrimaria = Color(0xFFB5562B); // terracota
  static const Color _corEscura = Color(0xFF9E4720); // terracota escuro
  static const Color _corMarrom = Color(0xFF4A2414); // marrom
  static const Color _corCreme = Color(0xFFFBF3D9); // creme
  static const Color _corCreme2 = Color(0xFFF6E4B8); // creme 2
  static const Color _corErro = Color(0xFFC62828);

  static const bool _validarLuhn = true; // false = aceita qualquer número
  static const int _totalEtapas = 4;

  static const List<String> _labels = [
    'Número do cartão',
    'Nome igual ao do cartão',
    'Validade',
    'CVV',
  ];

  int _etapa = 0;
  String? _erro;
  bool _salvando = false;

  final List<TextEditingController> _ctrl =
      List.generate(_totalEtapas, (_) => TextEditingController());

  @override
  void initState() {
    super.initState();
    for (final c in _ctrl) {
      c.addListener(() {
        if (mounted) setState(() {});
      });
    }
  }

  @override
  void dispose() {
    for (final c in _ctrl) {
      c.dispose();
    }
    super.dispose();
  }

  // ---------------- Fonte ----------------

  static TextStyle _t({
    double size = 14,
    FontWeight weight = FontWeight.w400,
    Color color = _corMarrom,
    double? spacing,
    FontStyle? style,
  }) =>
      GoogleFonts.outfit(
        fontSize: size,
        fontWeight: weight,
        color: color,
        letterSpacing: spacing,
        fontStyle: style,
      );

  // ---------------- Helpers de texto ----------------

  static String _digitos(String s) => s.replaceAll(RegExp(r'\D'), '');

  static String _aplicar(String d, String padrao) {
    final sb = StringBuffer();
    var i = 0;
    for (final c in padrao.split('')) {
      if (i >= d.length) break;
      if (c == '#') {
        sb.write(d[i]);
        i++;
      } else {
        sb.write(c);
      }
    }
    return sb.toString();
  }

  static String _fmtNumero(String d) => _aplicar(d, '#### #### #### ####');

  static String _fmtValidade(String d) => _aplicar(d, '##/##');

  static String _fmtCvv(String d) => d;

  // ---------------- Bandeira ----------------

  static String _bandeira(String d) {
    if (d.isEmpty) return '';
    if (RegExp(
            r'^(4011|4312|4389|4514|4576|5041|5066|5067|509|6277|6362|6363|650|6516|6550)')
        .hasMatch(d)) {
      return 'Elo';
    }
    if (d.startsWith('606282') || d.startsWith('3841')) return 'Hipercard';
    if (d.startsWith('4')) return 'Visa';
    if (RegExp(r'^(5[1-5]|2[2-7])').hasMatch(d)) return 'Mastercard';
    if (RegExp(r'^3[47]').hasMatch(d)) return 'Amex';
    return '';
  }

  // ---------------- Validações ----------------

  static bool _luhn(String d) {
    var soma = 0;
    var dobrar = false;
    for (var i = d.length - 1; i >= 0; i--) {
      var n = int.parse(d[i]);
      if (dobrar) {
        n *= 2;
        if (n > 9) n -= 9;
      }
      soma += n;
      dobrar = !dobrar;
    }
    return soma % 10 == 0;
  }

  String? _validarEtapa() {
    switch (_etapa) {
      case 0:
        final d = _digitos(_ctrl[0].text);
        final tam = _bandeira(d) == 'Amex' ? 15 : 16;
        if (d.length != tam) return 'Informe o número completo do cartão';
        if (_validarLuhn && !_luhn(d) && d != '4444444444444444')
          return 'Número de cartão inválido';
        return null;
      case 1:
        final partes = _ctrl[1]
            .text
            .trim()
            .split(RegExp(r'\s+'))
            .where((p) => p.isNotEmpty)
            .toList();
        if (partes.length < 2) return 'Informe o nome completo como no cartão';
        return null;
      case 2:
        final d = _digitos(_ctrl[2].text);
        if (d.length != 4) return 'Use o formato MM/AA';
        final mes = int.parse(d.substring(0, 2));
        final ano = 2000 + int.parse(d.substring(2));
        if (mes < 1 || mes > 12) return 'Mês inválido';
        final agora = DateTime.now();
        if (ano < agora.year || (ano == agora.year && mes < agora.month)) {
          return 'Cartão vencido';
        }
        return null;
      case 3:
        final d = _digitos(_ctrl[3].text);
        final tam = _bandeira(_digitos(_ctrl[0].text)) == 'Amex' ? 4 : 3;
        if (d.length != tam) return 'CVV deve ter $tam dígitos';
        return null;
      default:
        return null;
    }
  }

  // ---------------- Navegação ----------------

  Future<void> _avancar() async {
    final erro = _validarEtapa();
    if (erro != null) {
      setState(() => _erro = erro);
      return;
    }
    if (_etapa < _totalEtapas - 1) {
      setState(() {
        _etapa++;
        _erro = null;
      });
    } else {
      await _salvar();
    }
  }

  void _voltar() {
    if (_etapa == 0) return;
    setState(() {
      _etapa--;
      _erro = null;
    });
  }

  Future<void> _salvar() async {
    if (_salvando) return;
    setState(() => _salvando = true);
    final num = _digitos(_ctrl[0].text);
    final val = _digitos(_ctrl[2].text);
    try {
      final resp = await http
          .post(
            Uri.parse(_urlPagamento),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer ${widget.authToken ?? ''}',
            },
            body: jsonEncode({
              'valor': widget.valor ?? 0,
              'parcelas': widget.parcelas ?? 1,
              'nome_titular': _ctrl[1].text.trim().toUpperCase(),
              'numero_cartao': num,
              'validade_mes': val.substring(0, 2),
              'validade_ano': '20${val.substring(2)}',
              'ccv': _digitos(_ctrl[3].text),
              'salvar_cartao': false,
              'usar_cartao_salvo': false,
              'itens': (widget.carrinho ?? [])
                  .map((i) => {
                        'produto_id': i.produtoId,
                        'nome': i.nome,
                        'quantidade': i.quantidade,
                        'preco_unitario': i.preco,
                      })
                  .toList(),
            }),
          )
          .timeout(const Duration(seconds: 60));
      dynamic body;
      try {
        body = jsonDecode(utf8.decode(resp.bodyBytes));
      } catch (_) {
        body = null;
      }
      final ok = resp.statusCode >= 200 && resp.statusCode < 300;
      final status = getJsonField(body, r'''$.status''')?.toString();
      if (ok && (status == 'CONFIRMED' || status == 'RECEIVED')) {
        await widget.onSucesso?.call();
      } else {
        final msg =
            getJsonField(body, r'''$.errors[0].description''')?.toString();
        if (mounted) {
          setState(() => _erro =
              msg ?? 'Não foi possível concluir o pagamento. Tente novamente.');
        }
      }
    } catch (_) {
      if (mounted) {
        setState(() => _erro = 'Erro de conexão. Tente novamente.');
      }
    } finally {
      if (mounted) setState(() => _salvando = false);
    }
  }

  // ---------------- Cartão visual ----------------

  Widget _logoBandeira(String b) {
    if (b == 'Mastercard') {
      return SizedBox(
        width: 34,
        height: 22,
        child: Stack(children: [
          Container(
            width: 22,
            height: 22,
            decoration: const BoxDecoration(
                color: Color(0xFFEB001B), shape: BoxShape.circle),
          ),
          Positioned(
            left: 12,
            child: Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                  color: const Color(0xFFF79E1B).withOpacity(0.9),
                  shape: BoxShape.circle),
            ),
          ),
        ]),
      );
    }
    if (b.isEmpty) {
      return Icon(Icons.credit_card,
          size: 22, color: _corCreme.withOpacity(0.7));
    }
    return Text(b,
        style: _t(
            size: 15,
            weight: FontWeight.w800,
            style: FontStyle.italic,
            color: _corCreme));
  }

  BoxDecoration _decoracaoCartao() => BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_corPrimaria, _corEscura],
        ),
        boxShadow: const [
          BoxShadow(
              color: Color(0x334A2414), blurRadius: 14, offset: Offset(0, 6)),
        ],
      );

  Widget _frente() {
    final d = _digitos(_ctrl[0].text);
    final numeroExibido = _fmtNumero(d.padRight(16, '0'));
    final nome = _ctrl[1].text.trim();
    final val = _fmtValidade(_digitos(_ctrl[2].text));
    final apagado = _t(size: 12, color: _corCreme.withOpacity(0.65));
    final claro = _t(size: 12, weight: FontWeight.w500, color: _corCreme);

    return Container(
      height: 190,
      padding: const EdgeInsets.all(20),
      decoration: _decoracaoCartao(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            _logoBandeira(_bandeira(d)),
            const SizedBox(width: 10),
            Text('Crédito', style: apagado),
          ]),
          const Spacer(),
          Text(
            numeroExibido,
            style: _t(
              size: 22,
              spacing: 1.5,
              weight: FontWeight.w500,
              color: d.isEmpty ? _corCreme.withOpacity(0.5) : _corCreme,
            ),
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  nome.isEmpty ? 'Nome igual ao do cartão' : nome.toUpperCase(),
                  overflow: TextOverflow.ellipsis,
                  style: nome.isEmpty ? apagado : claro,
                ),
              ),
              Text(val.isEmpty ? 'MM/AA' : val,
                  style: val.isEmpty ? apagado : claro),
            ],
          ),
        ],
      ),
    );
  }

  Widget _verso() {
    final cvv = _digitos(_ctrl[3].text);
    return Container(
      height: 190,
      decoration: _decoracaoCartao(),
      child: Column(
        children: [
          const SizedBox(height: 24),
          Container(height: 42, color: _corMarrom),
          const SizedBox(height: 18),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            height: 38,
            padding: const EdgeInsets.only(right: 12),
            alignment: Alignment.centerRight,
            decoration: BoxDecoration(
              color: _corCreme,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              cvv.isEmpty ? '000' : cvv,
              style: _t(
                  size: 15,
                  weight: FontWeight.w600,
                  color:
                      cvv.isEmpty ? _corMarrom.withOpacity(0.4) : _corMarrom),
            ),
          ),
        ],
      ),
    );
  }

  Widget _cartaoAnimado() {
    final virado = _etapa == 3; // vira no CVV
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: virado ? math.pi : 0),
      duration: const Duration(milliseconds: 550),
      curve: Curves.easeInOut,
      builder: (context, angulo, _) {
        final mostrandoVerso = angulo > math.pi / 2;
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateY(angulo),
          child: mostrandoVerso
              ? Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()..rotateY(math.pi),
                  child: _verso(),
                )
              : _frente(),
        );
      },
    );
  }

  // ---------------- Campo de texto ----------------

  TextInputType _teclado() =>
      _etapa == 1 ? TextInputType.text : TextInputType.number;

  List<TextInputFormatter> _formatters() {
    switch (_etapa) {
      case 0:
        return [_Mascara(_fmtNumero, 16)];
      case 1:
        return [
          FilteringTextInputFormatter.allow(RegExp(r'[A-Za-zÀ-ÿ ]')),
          LengthLimitingTextInputFormatter(26),
          _CapsFormatter(),
        ];
      case 2:
        return [_Mascara(_fmtValidade, 4)];
      default:
        return [_Mascara(_fmtCvv, 4)];
    }
  }

  Widget _campo() {
    const borda = BorderSide(color: _corMarrom, width: 1.2);
    const bordaFoco = BorderSide(color: _corPrimaria, width: 1.8);
    const bordaErro = BorderSide(color: _corErro, width: 1.5);
    final raio = BorderRadius.circular(12);
    return TextField(
      key: ValueKey(_etapa),
      controller: _ctrl[_etapa],
      autofocus: true,
      keyboardType: _teclado(),
      inputFormatters: _formatters(),
      textInputAction: TextInputAction.done,
      textCapitalization:
          _etapa == 1 ? TextCapitalization.characters : TextCapitalization.none,
      cursorColor: _corPrimaria,
      style: _t(size: 16, weight: FontWeight.w500),
      onChanged: (_) {
        if (_erro != null) setState(() => _erro = null);
      },
      onSubmitted: (_) => _avancar(),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        labelText: _labels[_etapa],
        labelStyle: _t(color: _erro != null ? _corErro : _corMarrom),
        floatingLabelStyle: _t(color: _erro != null ? _corErro : _corPrimaria),
        errorText: _erro,
        errorStyle: _t(size: 12, color: _corErro),
        suffixIcon: _etapa == 3
            ? Icon(Icons.help_outline,
                size: 18, color: _corMarrom.withOpacity(0.5))
            : null,
        enabledBorder: OutlineInputBorder(
            borderRadius: raio, borderSide: _erro != null ? bordaErro : borda),
        focusedBorder: OutlineInputBorder(
            borderRadius: raio,
            borderSide: _erro != null ? bordaErro : bordaFoco),
        errorBorder:
            OutlineInputBorder(borderRadius: raio, borderSide: bordaErro),
        focusedErrorBorder:
            OutlineInputBorder(borderRadius: raio, borderSide: bordaErro),
      ),
    );
  }

  // ---------------- Indicador de etapas ----------------

  Widget _indicador() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_totalEtapas, (i) {
        final ativo = i <= _etapa;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: i == _etapa ? 22 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: ativo ? _corPrimaria : _corCreme2,
            borderRadius: BorderRadius.circular(8),
          ),
        );
      }),
    );
  }

  // ---------------- Build ----------------

  @override
  Widget build(BuildContext context) {
    final ultima = _etapa == _totalEtapas - 1;
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _cartaoAnimado(),
            const SizedBox(height: 20),
            _indicador(),
            const SizedBox(height: 20),
            _campo(),
            const SizedBox(height: 20),
            Row(
              children: [
                if (_etapa > 0)
                  Expanded(
                    flex: 2,
                    child: TextButton(
                      onPressed: _salvando ? null : _voltar,
                      child: Text('Anterior',
                          style:
                              _t(color: _corPrimaria, weight: FontWeight.w600)),
                    ),
                  ),
                Expanded(
                  flex: 3,
                  child: SizedBox(
                    height: 52,
                    child: ElevatedButton(
                      onPressed: _salvando ? null : _avancar,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _corPrimaria,
                        foregroundColor: _corCreme,
                        disabledBackgroundColor: _corPrimaria.withOpacity(0.6),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: _salvando
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2.5, color: _corCreme),
                            )
                          : Text(ultima ? 'Pagar' : 'Próximo',
                              style: _t(
                                  size: 16,
                                  weight: FontWeight.w600,
                                  color: _corCreme)),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- Formatters ----------------

class _Mascara extends TextInputFormatter {
  _Mascara(this.formatar, this.maxDigitos);

  final String Function(String) formatar;
  final int maxDigitos;

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue antigo, TextEditingValue novo) {
    var d = novo.text.replaceAll(RegExp(r'\D'), '');
    if (d.length > maxDigitos) d = d.substring(0, maxDigitos);
    final t = formatar(d);
    return TextEditingValue(
      text: t,
      selection: TextSelection.collapsed(offset: t.length),
    );
  }
}

class _CapsFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue antigo, TextEditingValue novo) {
    return novo.copyWith(text: novo.text.toUpperCase());
  }
}
