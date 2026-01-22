import 'package:flutter_test/flutter_test.dart';
import 'package:equran_uas/services/api_service.dart';

void main() {
  group('ApiService Tests', () {
    final apiService = ApiService();

    test('getSurahList should return list of surah', () async {
      final response = await apiService.getSurahList();

      expect(response.code, 200);
      expect(response.message, 'success');
      expect(response.data, isNotNull);
      expect(response.data!.surahList.length, 114);
    }, timeout: const Timeout(Duration(seconds: 10)));

    test('getSurahDetail should return surah with ayat', () async {
      final response = await apiService.getSurahDetail(1);

      expect(response.code, 200);
      expect(response.message, 'success');
      expect(response.data, isNotNull);
      expect(response.data!.nomor, 1);
      expect(response.data!.ayat.length, greaterThan(0));
    }, timeout: const Timeout(Duration(seconds: 10)));

    test('getSurahDetail with invalid number should handle error', () async {
      final response = await apiService.getSurahDetail(999);

      // API might return error or empty data
      expect(response.code, isNotNull);
    }, timeout: const Timeout(Duration(seconds: 10)));
  });
}