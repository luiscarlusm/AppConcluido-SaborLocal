import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/uploaded_file.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';

List<ItemCarrinhoStruct>? atualizarCarrinho(
  List<ItemCarrinhoStruct>? carrinho,
  int? produtoId,
  String? nome,
  double? preco,
  int delta,
  String? imagem,
  String? descricao,
) {
  final lista = List<ItemCarrinhoStruct>.from(carrinho ?? []);
  final i = lista.indexWhere((e) => e.produtoId == produtoId);
  if (i == -1) {
    if (delta > 0) {
      lista.add(ItemCarrinhoStruct(
          produtoId: produtoId,
          nome: nome,
          preco: preco,
          imagem: imagem,
          descricao: descricao,
          quantidade: delta));
    }
  } else {
    final q = lista[i].quantidade + delta;
    if (q <= 0) {
      lista.removeAt(i);
    } else {
      lista[i] = ItemCarrinhoStruct(
          produtoId: produtoId,
          nome: nome,
          preco: preco,
          imagem: imagem,
          descricao: descricao,
          quantidade: q);
    }
  }
  return lista;
}
