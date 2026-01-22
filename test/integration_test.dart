import 'package:flutter_test/flutter_test.dart';
import 'package:equran_uas/models/models.dart';
import 'package:equran_uas/services/api_service.dart';
import 'package:equran_uas/providers/surah_provider.dart';

void main() {
  group('Integration Tests', () {
    test('Complete flow: Fetch surah list and detail', () async {
      final apiService = ApiService();

      // Test fetch surah list
      final listResponse = await apiService.getSurahList();
      expect(listResponse.code, 200);
      expect(listResponse.data, isNotNull);
      expect(listResponse.data!.surahList.length, 114);

      // Test fetch first surah detail
      final detailResponse = await apiService.getSurahDetail(1);
      expect(detailResponse.code, 200);
      expect(detailResponse.data, isNotNull);
      expect(detailResponse.data!.nomor, 1);
      expect(detailResponse.data!.ayat.length, 7);
    }, timeout: const Timeout(Duration(seconds: 20)));

    test('Provider integration test', () async {
      final provider = SurahProvider();

      // Initial state
      expect(provider.surahList, isEmpty);
      expect(provider.selectedSurah, isNull);
      expect(provider.isLoading, false);

      // Fetch surah list
      await provider.fetchSurahList();
      expect(provider.surahList.length, 114);
      expect(provider.isLoading, false);
      expect(provider.errorMessage, isEmpty);

      // Fetch surah detail
      await provider.fetchSurahDetail(1);
      expect(provider.selectedSurah, isNotNull);
      expect(provider.selectedSurah!.nomor, 1);
      expect(provider.selectedSurah!.ayat.length, 7);
    }, timeout: const Timeout(Duration(seconds: 20)));
  });
}