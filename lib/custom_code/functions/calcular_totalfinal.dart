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

double? calcularTotalfinal(
  List<ItemCarrinhoStruct>? carrinho,
  double? entrega,
  double? taxas,
) {
  double t = 0;
  for (final e in carrinho ?? []) {
    t += e.preco * e.quantidade;
  }
  t += (entrega ?? 0) + (taxas ?? 0);
  return double.parse(t.toStringAsFixed(2));
}
