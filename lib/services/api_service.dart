// Service untuk komunikasi dengan equran.id API
// Akan diimplementasi di tutorial berikutnya

import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:equran_uas/models/surah.dart';
import 'package:equran_uas/models/detailed_surah.dart';

import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/models.dart';
import 'api_exception.dart';

class ApiService {
  static const String baseUrl = 'https://equran.id/api/v2';

  /// Ambil daftar surah
  Future<List<Surah>> getSurahList() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/surat'))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List list = data['data'];

        return list.map((e) => Surah.fromJson(e)).toList();
      } else {
        throw Exception('Gagal mengambil daftar surah');
      }
    } on TimeoutException {
      throw Exception('Koneksi timeout');
    }
  }

  /// Ambil detail surah (INI YANG ERROR TADI)
  Future<DetailedSurah> getSurahDetail(int nomor) async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/surat/$nomor'))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return DetailedSurah.fromJson(data['data']);
      } else {
        throw Exception('Gagal mengambil detail surah');
      }
    } on TimeoutException {
      throw Exception('Koneksi timeout');
    }
  }
}
