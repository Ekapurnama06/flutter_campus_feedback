import 'package:flutter/material.dart';

// Halaman 5 - Profil Aplikasi / Tentang
// Menampilkan informasi tentang aplikasi dan pengembang

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tentang Aplikasi'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header dengan gradient
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.purple,
                    Colors.purple.shade300,
                  ],
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  // Logo UIN (menggunakan Container sebagai placeholder)
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Icon(
                        Icons.school,
                        size: 60,
                        color: Colors.purple.shade700,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'UIN Sulthan Thaha Saifuddin',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Jambi',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),

            // Content
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Card Informasi Mata Kuliah
                  _buildInfoCard(
                    title: 'Mata Kuliah',
                    icon: Icons.book,
                    color: Colors.blue,
                    children: [
                      _buildInfoRow('Nama', 'Pemrograman Perangkat Bergerak'),
                      const Divider(),
                      _buildInfoRow('Kode', 'Mobile Programming'),
                      const Divider(),
                      _buildInfoRow('Dosen', 'Ahmad Nasukha, S.Hum., M.S.I'),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Card Informasi Aplikasi
                  _buildInfoCard(
                    title: 'Informasi Aplikasi',
                    icon: Icons.info,
                    color: Colors.green,
                    children: [
                      _buildInfoRow('Nama', 'Flutter Campus Feedback'),
                      const Divider(),
                      _buildInfoRow('Versi', '1.0.0'),
                      const Divider(),
                      _buildInfoRow('Platform', 'Flutter'),
                      const Divider(),
                      _buildInfoRow('Deskripsi',
                          'Aplikasi kuesioner kepuasan mahasiswa terhadap fasilitas dan layanan kampus'),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Card Pengembang
                  _buildInfoCard(
                    title: 'Pengembang',
                    icon: Icons.person,
                    color: Colors.orange,
                    children: [
                      _buildInfoRow('Nama', '[Nama Mahasiswa]'),
                      const Divider(),
                      _buildInfoRow('NIM', '[NIM Mahasiswa]'),
                      const Divider(),
                      _buildInfoRow('Program Studi', 'Sistem Informasi'),
                      const Divider(),
                      _buildInfoRow('Fakultas', 'Fakultas Sains dan Teknologi'),
                      const Divider(),
                      _buildInfoRow('Tahun Akademik', '2024/2025'),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Card Fitur Aplikasi
                  _buildInfoCard(
                    title: 'Fitur Aplikasi',
                    icon: Icons.featured_play_list,
                    color: Colors.purple,
                    children: [
                      _buildFeatureItem('Form feedback interaktif'),
                      _buildFeatureItem('Validasi input data'),
                      _buildFeatureItem('Daftar feedback mahasiswa'),
                      _buildFeatureItem('Detail feedback lengkap'),
                      _buildFeatureItem('Hapus feedback'),
                      _buildFeatureItem('Navigasi antar halaman'),
                      _buildFeatureItem('State management dengan StatefulWidget'),
                      _buildFeatureItem('Material 3 Design'),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Tombol Kembali
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.home),
                      label: const Text('Kembali ke Beranda'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: Colors.purple,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Footer
                  Text(
                    '© 2024 UIN Sulthan Thaha Saifuddin Jambi',
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 8),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Made with ',
                        style: TextStyle(fontSize: 12),
                      ),
                      Icon(
                        Icons.favorite,
                        color: Colors.red,
                        size: 14,
                      ),
                      const Text(
                        ' using Flutter',
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget untuk membuat info card
  Widget _buildInfoCard({
    required String title,
    required IconData icon,
    required Color color,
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
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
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

  // Widget untuk row informasi
  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                color: Colors.grey.shade700,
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

  // Widget untuk item fitur
  Widget _buildFeatureItem(String feature) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(
            Icons.check_circle,
            color: Colors.green,
            size: 20,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(feature),
          ),
        ],
      ),
    );
  }
}