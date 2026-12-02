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

List<dynamic>? maisVendidos(List<dynamic>? pedidos) {
  final Map<String, int> soma = {};
  for (final p in pedidos ?? []) {
    final itens = (p['itens'] as List?) ?? [];
    for (final i in itens) {
      final nome = (i['nome'] ?? '').toString();
      final q = i['quantidade'];
      if (nome.isEmpty || q is! num) continue;
      soma[nome] = (soma[nome] ?? 0) + q.toInt();
    }
  }
  final lista = soma.entries.toList()
    ..sort((a, b) => b.value.compareTo(a.value));
  return lista
      .take(4)
      .map((e) => {'nome': e.key, 'quantidade': e.value})
      .toList();
}
