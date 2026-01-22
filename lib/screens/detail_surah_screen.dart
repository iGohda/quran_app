import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:audioplayers/audioplayers.dart';

import '../providers/providers.dart';

class DetailSurahScreen extends StatefulWidget {
  final int surahNumber;

  const DetailSurahScreen({super.key, required this.surahNumber});

  @override
  State<DetailSurahScreen> createState() => _DetailSurahScreenState();
}

class _DetailSurahScreenState extends State<DetailSurahScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<SurahProvider>(context, listen: false)
          .fetchSurahDetail(widget.surahNumber);
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> playAudio(String url) async {
    if (_isPlaying) {
      await _audioPlayer.stop();
      setState(() => _isPlaying = false);
    } else {
      await _audioPlayer.play(UrlSource(url));
      setState(() => _isPlaying = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green[800],
        foregroundColor: Colors.white,
        title: Consumer<SurahProvider>(
          builder: (context, provider, _) {
            if (provider.selectedSurah != null) {
              return Text(
                '${provider.selectedSurah!.nomor}. ${provider.selectedSurah!.nama ?? ''}',
              );
            }
            return const Text('Detail Surah');
          },
        ),
      ),
      body: Consumer<SurahProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading && provider.selectedSurah == null) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.errorMessage.isNotEmpty) {
            return Center(child: Text(provider.errorMessage));
          }

          if (provider.selectedSurah == null) {
            return const Center(child: Text('Data tidak tersedia'));
          }

          final surah = provider.selectedSurah!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// INFO SURAH
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          surah.nama ?? '',
                          style: const TextStyle(
                              fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          surah.namaLatin ?? '',
                          style:
                              const TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            _infoChip('${surah.jumlahAyat}', 'Ayat'),
                            const SizedBox(width: 8),
                            _infoChip(
                                surah.tempatTurun ?? '-', 'Turun'),
                          ],
                        ),
                        const SizedBox(height: 16),

                        /// AUDIO SURAH
                        if (surah.audioFull.isNotEmpty)
                          Row(
                            children: [
                              IconButton(
                                icon: Icon(
                                  _isPlaying
                                      ? Icons.stop_circle
                                      : Icons.play_circle,
                                  color: Colors.green,
                                  size: 32,
                                ),
                                onPressed: () {
                                  final url = surah.audioFull['01'];
                                  if (url != null && url.isNotEmpty) {
                                    playAudio(url);
                                  }
                                },
                              ),
                              const Text(
                                'Putar Audio Surat',
                                style: TextStyle(
                                    color: Colors.green,
                                    fontWeight: FontWeight.w600),
                              )
                            ],
                          ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                /// DESKRIPSI
                ExpansionTile(
                  title: const Text(
                    'Deskripsi Surat',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Html(data: surah.deskripsi ?? ''),
                    )
                  ],
                ),

                const SizedBox(height: 16),

                /// AYAT
                const Text(
                  'Daftar Ayat',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),

                ...surah.ayat.map((ayah) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            ayah.teksArab ?? '',
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                                fontSize: 24, height: 2),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            ayah.teksIndonesia ?? '',
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(height: 8),

                          /// AUDIO AYAT
                          if (ayah.audio.isNotEmpty)
                            Align(
                              alignment: Alignment.centerRight,
                              child: IconButton(
                                icon: const Icon(Icons.play_arrow),
                                onPressed: () {
                                  final url = ayah.audio['01'];
                                  if (url != null && url.isNotEmpty) {
                                    playAudio(url);
                                  }
                                },
                              ),
                            )
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _infoChip(String value, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.green[50],
        border: Border.all(color: Colors.green),
      ),
      child: Column(
        children: [
          Text(value,
              style: const TextStyle(
                  fontWeight: FontWeight.bold, color: Colors.green)),
          Text(label, style: const TextStyle(fontSize: 10)),
        ],
      ),
    );
  }
}
