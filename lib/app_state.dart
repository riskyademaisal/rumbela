import 'package:flutter/material.dart';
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
      _progress = prefs.getString('ff_progress') ?? _progress;
    });
    _safeInit(() {
      _userName = prefs.getString('ff_userName') ?? _userName;
    });
    _safeInit(() {
      _userAgeGroup = prefs.getString('ff_userAgeGroup') ?? _userAgeGroup;
    });
    _safeInit(() {
      _userScore = prefs.getInt('ff_userScore') ?? _userScore;
    });
    _safeInit(() {
      _userStreak = prefs.getInt('ff_userStreak') ?? _userStreak;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  String _progress = '0%';
  String get progress => _progress;
  set progress(String value) {
    _progress = value;
    prefs.setString('ff_progress', value);
  }

  /// Nama pengguna
  String _userName = '';
  String get userName => _userName;
  set userName(String value) {
    _userName = value;
    prefs.setString('ff_userName', value);
  }

  /// Kelompok umur pengguna
  String _userAgeGroup = '';
  String get userAgeGroup => _userAgeGroup;
  set userAgeGroup(String value) {
    _userAgeGroup = value;
    prefs.setString('ff_userAgeGroup', value);
  }

  /// Skor pengguna
  int _userScore = 0;
  int get userScore => _userScore;
  set userScore(int value) {
    _userScore = value;
    prefs.setInt('ff_userScore', value);
  }

  /// Hari beruntun pengguna
  int _userStreak = 0;
  int get userStreak => _userStreak;
  set userStreak(int value) {
    _userStreak = value;
    prefs.setInt('ff_userStreak', value);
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
