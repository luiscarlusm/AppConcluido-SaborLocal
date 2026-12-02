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

String? nomeStatus(int? statusId) {
  switch (statusId) {
    case 4:
    case 8:
      return 'Novo';
    case 9:
      return 'Em preparo';
    case 12:
      return 'Em entrega';
    case 14:
    case 15:
      return 'Entregue';
    default:
      return 'Outro';
  }
}
