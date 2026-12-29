import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'game_model.dart';

class GameDetailPage extends StatefulWidget {
  final int gameId;
  final String gameTitle;

  const GameDetailPage({
    super.key,
    required this.gameId,
    required this.gameTitle,
  });

  @override
  State<GameDetailPage> createState() => _GameDetailPageState();
}

class _GameDetailPageState extends State<GameDetailPage> {
  late Future<GameDetail> futureGameDetail;

  @override
  void initState() {
    super.initState();
    futureGameDetail = fetchGameDetail();
  }

  Future<GameDetail> fetchGameDetail() async {
    final response = await http.get(
      Uri.parse('https://www.freetogame.com/api/game?id=${widget.gameId}'),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> body = jsonDecode(response.body);
      return GameDetail.fromJson(body);
    } else {
      throw Exception('Gagal memuat detail game (Status: ${response.statusCode})');
    }
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
          const Text(': '),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.gameTitle),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<GameDetail>(
        future: futureGameDetail,
        builder: (context, snapshot) {
          // Kondisi 1: Loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          // Kondisi 2: Error
          else if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, color: Colors.red, size: 48),
                    const SizedBox(height: 12),
                    Text(
                      'Terjadi Kesalahan:\n${snapshot.error}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.red, fontSize: 15),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          futureGameDetail = fetchGameDetail();
                        });
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              ),
            );
          }
          // Kondisi 3: Success
          else if (!snapshot.hasData) {
            return const Center(child: Text('Data detail game tidak tersedia.'));
          }

          final detail = snapshot.data!;
          final req = detail.minimumSystemRequirements;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Thumbnail utama
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    detail.thumbnail,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const SizedBox(
                      height: 180,
                      child: Center(child: Icon(Icons.broken_image, size: 60)),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Judul & Status
                Text(
                  detail.title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children: [
                    Chip(label: Text(detail.genre)),
                    Chip(label: Text(detail.platform)),
                    Chip(
                      label: Text(detail.status),
                      backgroundColor: Colors.green.shade100,
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Deskripsi
                const Text(
                  'Deskripsi',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Text(
                  detail.description,
                  style: const TextStyle(fontSize: 14, height: 1.5),
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 16),

                // Informasi Game
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Informasi Game',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Divider(),
                        _buildInfoRow('Developer', detail.developer),
                        _buildInfoRow('Publisher', detail.publisher),
                        _buildInfoRow('Tanggal Rilis', detail.releaseDate),
                        _buildInfoRow('Platform', detail.platform),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Spesifikasi Sistem Minimum
                if (req != null) ...[
                  Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Spesifikasi Sistem Minimum',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Divider(),
                          _buildInfoRow('OS', req.os),
                          _buildInfoRow('Processor', req.processor),
                          _buildInfoRow('Memory', req.memory),
                          _buildInfoRow('Graphics', req.graphics),
                          _buildInfoRow('Storage', req.storage),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],

                // Screenshot Galeri
                if (detail.screenshots.isNotEmpty) ...[
                  const Text(
                    'Screenshots',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 160,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: detail.screenshots.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 10),
                      itemBuilder: (context, index) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            detail.screenshots[index].image,
                            width: 260,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                const SizedBox(
                              width: 260,
                              child: Center(child: Icon(Icons.broken_image)),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}