import 'package:flutter/foundation.dart';
import 'package:equran_uas/services/api_service.dart';
import 'package:equran_uas/models/surah.dart';
import 'package:equran_uas/models/detailed_surah.dart';

class SurahProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Surah> _surahList = [];
  List<Surah> get surahList => _surahList;

  DetailedSurah? _selectedSurah;
  DetailedSurah? get selectedSurah => _selectedSurah;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  /// Ambil daftar surah
  Future<void> fetchSurahList() async {
    _isLoading = true;
    notifyListeners();

    try {
      _surahList = await _apiService.getSurahList();
      _errorMessage = '';
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Ambil detail surah
  Future<void> fetchSurahDetail(int nomor) async {
    _isLoading = true;
    notifyListeners();

    try {
      _selectedSurah = await _apiService.getSurahDetail(nomor);
      _errorMessage = '';
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  void clearSelectedSurah() {
    _selectedSurah = null;
    notifyListeners();
  }
}
