import 'package:flutter/material.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/api_requests/api_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  String _selectedDate = ' ';
  String get selectedDate => _selectedDate;
  set selectedDate(String value) {
    _selectedDate = value;
  }

  String _prenomValue = '';
  String get prenomValue => _prenomValue;
  set prenomValue(String value) {
    _prenomValue = value;
  }

  String _nomValue = '';
  String get nomValue => _nomValue;
  set nomValue(String value) {
    _nomValue = value;
  }

  String _emailValue = '';
  String get emailValue => _emailValue;
  set emailValue(String value) {
    _emailValue = value;
  }

  String _telephoneValue = '';
  String get telephoneValue => _telephoneValue;
  set telephoneValue(String value) {
    _telephoneValue = value;
  }

  String _interetValue = '';
  String get interetValue => _interetValue;
  set interetValue(String value) {
    _interetValue = value;
  }

  String _messageValue = '';
  String get messageValue => _messageValue;
  set messageValue(String value) {
    _messageValue = value;
  }

  bool _consentValue = false;
  bool get consentValue => _consentValue;
  set consentValue(bool value) {
    _consentValue = value;
  }
}
