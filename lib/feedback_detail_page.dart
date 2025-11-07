import 'package:flutter/material.dart';
import 'model/feedback_item.dart';

// Halaman 4 - Detail Feedback
// Menampilkan detail lengkap dari feedback yang dipilih

class FeedbackDetailPage extends StatelessWidget {
  final FeedbackItem feedback;
  final int index;

  const FeedbackDetailPage({
    super.key,
    required this.feedback,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Feedback'),
        backgroundColor: feedback.color,
        foregroundColor: Colors.white,
        actions: [
          // Tombol hapus di AppBar
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => _showDeleteDialog(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header dengan icon besar
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: feedback.color,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      feedback.icon,
                      color: feedback.color,
                      size: 60,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    feedback.jenisFeedback,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // Content detail
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Card Data Mahasiswa
                  _buildSectionCard(
                    title: 'Data Mahasiswa',
                    icon: Icons.person,
                    children: [
                      _buildDetailRow('Nama', feedback.nama),
                      const Divider(),
                      _buildDetailRow('NIM', feedback.nim),
                      const Divider(),
                      _buildDetailRow('Fakultas', feedback.fakultas),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Card Penilaian
                  _buildSectionCard(
                    title: 'Penilaian',
                    icon: Icons.star,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Nilai Kepuasan',
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                          Row(
                            children: [
                              ...List.generate(5, (index) {
                                return Icon(
                                  index < feedback.nilaiKepuasan.round()
                                      ? Icons.star
                                      : Icons.star_border,
                                  color: Colors.amber,
                                  size: 24,
                                );
                              }),
                              const SizedBox(width: 8),
                              Text(
                                feedback.nilaiKepuasan.toStringAsFixed(1),
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Card Fasilitas
                  _buildSectionCard(
                    title: 'Fasilitas yang Dinilai',
                    icon: Icons.business,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: feedback.fasilitasYangDinilai.map((fasilitas) {
                          return Chip(
                            label: Text(fasilitas),
                            backgroundColor: feedback.color.withOpacity(0.1),
                            side: BorderSide(color: feedback.color),
                          );
                        }).toList(),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Card Pesan Tambahan (jika ada)
                  if (feedback.pesanTambahan.isNotEmpty)
                    _buildSectionCard(
                      title: 'Pesan Tambahan',
                      icon: Icons.message,
                      children: [
                        Text(
                          feedback.pesanTambahan,
                          style: const TextStyle(fontSize: 15),
                        ),
                      ],
                    ),

                  if (feedback.pesanTambahan.isNotEmpty)
                    const SizedBox(height: 16),

                  // Card Status
                  _buildSectionCard(
                    title: 'Status',
                    icon: Icons.check_circle,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Syarat & Ketentuan',
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                          Row(
                            children: [
                              Icon(
                                feedback.setujuSyarat
                                    ? Icons.check_circle
                                    : Icons.cancel,
                                color: feedback.setujuSyarat
                                    ? Colors.green
                                    : Colors.red,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                feedback.setujuSyarat ? 'Disetujui' : 'Tidak Disetujui',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: feedback.setujuSyarat
                                      ? Colors.green
                                      : Colors.red,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Tombol Aksi
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.arrow_back),
                          label: const Text('Kembali'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _showDeleteDialog(context),
                          icon: const Icon(Icons.delete),
                          label: const Text('Hapus'),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget untuk membuat section card
  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: feedback.color),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  // Widget untuk row detail
  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const Text(': '),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  // Fungsi untuk menampilkan dialog konfirmasi hapus
  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: Text(
          'Apakah Anda yakin ingin menghapus feedback dari ${feedback.nama}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // Tutup dialog
              Navigator.pop(context); // Kembali ke list
              Navigator.pop(context, index); // Kembali ke home dengan index
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }
}