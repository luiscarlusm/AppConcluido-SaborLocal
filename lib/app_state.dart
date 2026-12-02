import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;
import '/backend/schema/structs/index.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _authToken = prefs.getString('ff_authToken') ?? _authToken;
    });
    _safeInit(() {
      _UserId = prefs.getInt('ff_UserId') ?? _UserId;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  String _authToken = '';
  String get authToken => _authToken;
  set authToken(String value) {
    _authToken = value;
    prefs.setString('ff_authToken', value);
  }

  int _UserId = 0;
  int get UserId => _UserId;
  set UserId(int value) {
    _UserId = value;
    prefs.setInt('ff_UserId', value);
  }

  List<ItemCarrinhoStruct> _carrinho = [];
  List<ItemCarrinhoStruct> get carrinho => _carrinho;
  set carrinho(List<ItemCarrinhoStruct> value) {
    _carrinho = value;
  }

  void addToCarrinho(ItemCarrinhoStruct value) {
    carrinho.add(value);
  }

  void removeFromCarrinho(ItemCarrinhoStruct value) {
    carrinho.remove(value);
  }

  void removeAtIndexFromCarrinho(int index) {
    carrinho.removeAt(index);
  }

  void updateCarrinhoAtIndex(
    int index,
    ItemCarrinhoStruct Function(ItemCarrinhoStruct) updateFn,
  ) {
    carrinho[index] = updateFn(_carrinho[index]);
  }

  void insertAtIndexInCarrinho(int index, ItemCarrinhoStruct value) {
    carrinho.insert(index, value);
  }

  String _cardJson = '';
  String get cardJson => _cardJson;
  set cardJson(String value) {
    _cardJson = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
