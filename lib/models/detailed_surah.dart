// Model untuk DetailedSurah (surah dengan ayat-ayatnya)
// Akan diimplementasi di tutorial berikutnya

import 'package:equran_uas/models/surah.dart';
import 'package:equran_uas/models/ayah.dart';

class DetailedSurah extends Surah {
  final List<Ayah> ayat;

  DetailedSurah({
    required super.nomor,
    required super.nama,
    required super.namaLatin,
    required super.jumlahAyat,
    required super.tempatTurun,
    required super.arti,
    required super.deskripsi,
    required super.audioFull,
    required this.ayat,
  });

  factory DetailedSurah.fromJson(Map<String, dynamic> json) {
    return DetailedSurah(
      nomor: json['nomor'] as int? ?? 0,
      nama: json['nama'] as String? ?? '',
      namaLatin: json['namaLatin'] as String? ?? '',
      jumlahAyat: json['jumlahAyat'] as int? ?? 0,
      tempatTurun: json['tempatTurun'] as String? ?? '',
      arti: json['arti'] as String? ?? '',
      deskripsi: json['deskripsi'] as String? ?? '',
      audioFull: (json['audioFull'] as Map<String, dynamic>?)?.map(
        (key, value) => MapEntry(key, value.toString()),
      )?.cast<String, String>() ?? {},
      ayat: (json['ayat'] as List<dynamic>?)
          ?.map((ayah) => Ayah.fromJson(ayah as Map<String, dynamic>))
          .toList() ?? [],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'nomor': nomor,
      'nama': nama,
      'namaLatin': namaLatin,
      'jumlahAyat': jumlahAyat,
      'tempatTurun': tempatTurun,
      'arti': arti,
      'deskripsi': deskripsi,
      'audioFull': audioFull,
      'ayat': ayat.map((ayah) => ayah.toJson()).toList(),
    };
  }
}