import 'package:flutter_test/flutter_test.dart';
import 'package:equran_uas/models/models.dart';

void main() {
  group('Surah Model Tests', () {
    test('Surah.fromJson should parse JSON correctly', () {
      final json = {
        'nomor': 1,
        'nama': 'Al-Fatihah',
        'namaLatin': 'Al-Fatihah',
        'jumlahAyat': 7,
        'tempatTurun': 'Mekah',
        'arti': 'Pembukaan',
        'deskripsi': 'Surat pembukaan',
        'audioFull': {
          '01': 'https://example.com/audio.mp3',
        },
      };

      final surah = Surah.fromJson(json);

      expect(surah.nomor, 1);
      expect(surah.nama, 'Al-Fatihah');
      expect(surah.namaLatin, 'Al-Fatihah');
      expect(surah.jumlahAyat, 7);
      expect(surah.tempatTurun, 'Mekah');
      expect(surah.arti, 'Pembukaan');
      expect(surah.audioFull['01'], 'https://example.com/audio.mp3');
    });

    test('Surah.toJson should serialize correctly', () {
      final surah = Surah(
        nomor: 1,
        nama: 'Al-Fatihah',
        namaLatin: 'Al-Fatihah',
        jumlahAyat: 7,
        tempatTurun: 'Mekah',
        arti: 'Pembukaan',
        deskripsi: 'Surat pembukaan',
        audioFull: {'01': 'https://example.com/audio.mp3'},
      );

      final json = surah.toJson();

      expect(json['nomor'], 1);
      expect(json['nama'], 'Al-Fatihah');
      expect(json['audioFull']['01'], 'https://example.com/audio.mp3');
    });
  });

  group('Ayah Model Tests', () {
    test('Ayah.fromJson should parse JSON correctly', () {
      final json = {
        'nomorAyat': 1,
        'teksArab': 'بِسْمِ اللَّهِ',
        'teksLatin': 'bismillah',
        'teksIndonesia': 'Dengan nama Allah',
        'audio': {
          '01': 'https://example.com/ayah.mp3',
        },
      };

      final ayah = Ayah.fromJson(json);

      expect(ayah.nomorAyat, 1);
      expect(ayah.teksArab, 'بِسْمِ اللَّهِ');
      expect(ayah.teksLatin, 'bismillah');
      expect(ayah.teksIndonesia, 'Dengan nama Allah');
    });
  });
}