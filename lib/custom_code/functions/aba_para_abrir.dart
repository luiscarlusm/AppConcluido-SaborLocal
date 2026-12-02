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

int abaParaAbrir(
  List<dynamic>? lista,
  String? busca,
  int? indiceAtual,
) {
  final atual = indiceAtual ?? 0;
  final termo = (busca ?? '').trim().toLowerCase();
  if (lista == null || termo.isEmpty) return atual;

  bool temNaAba(String cat) => lista.any((item) {
        if ((item['categoria'] ?? '').toString().trim().toLowerCase() != cat) {
          return false;
        }
        final nome = (item['nome'] ?? '').toString().toLowerCase();
        final desc = (item['descricao'] ?? '').toString().toLowerCase();
        return nome.contains(termo) || desc.contains(termo);
      });

  final catAtual = atual == 0 ? 'comida' : 'bebida';
  if (temNaAba(catAtual)) return atual;
  if (temNaAba('comida')) return 0;
  if (temNaAba('bebida')) return 1;
  return atual;
}
