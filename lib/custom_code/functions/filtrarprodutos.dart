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

List<dynamic>? filtrarprodutos(
  List<dynamic>? lista,
  String? busca,
  String? categoria,
) {
  if (lista == null) return [];

  final termo = (busca ?? '').trim().toLowerCase();

  if (termo.isEmpty) {
    final cat = (categoria ?? '').trim().toLowerCase();
    return lista
        .where((item) =>
            (item['categoria'] ?? '').toString().trim().toLowerCase() == cat)
        .toList();
  }

  return lista.where((item) {
    final nome = (item['nome'] ?? '').toString().toLowerCase();
    final desc = (item['descricao'] ?? '').toString().toLowerCase();
    return nome.contains(termo) || desc.contains(termo);
  }).toList();
}
