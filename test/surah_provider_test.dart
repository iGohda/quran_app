import 'package:flutter_test/flutter_test.dart';
import 'package:equran_uas/providers/surah_provider.dart';

void main() {
  group('SurahProvider Tests', () {
    late SurahProvider provider;

    setUp(() {
      provider = SurahProvider();
    });

    test('Initial state should be empty', () {
      expect(provider.surahList, isEmpty);
      expect(provider.selectedSurah, isNull);
      expect(provider.isLoading, false);
      expect(provider.errorMessage, isEmpty);
    });

    test('fetchSurahList should update surahList', () async {
      expect(provider.isLoading, false);

      final future = provider.fetchSurahList();
      expect(provider.isLoading, true);

      await future;
      expect(provider.isLoading, false);
      expect(provider.surahList.length, 114);
    }, timeout: const Timeout(Duration(seconds: 10)));

    test('fetchSurahDetail should update selectedSurah', () async {
      await provider.fetchSurahDetail(1);

      expect(provider.selectedSurah, isNotNull);
      expect(provider.selectedSurah!.nomor, 1);
      expect(provider.selectedSurah!.ayat.length, greaterThan(0));
    }, timeout: const Timeout(Duration(seconds: 10)));

    test('clearSelectedSurah should clear selectedSurah', () async {
      await provider.fetchSurahDetail(1);
      expect(provider.selectedSurah, isNotNull);

      provider.clearSelectedSurah();
      expect(provider.selectedSurah, isNull);
    });
  });
}