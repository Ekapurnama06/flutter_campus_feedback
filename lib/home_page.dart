import 'package:flutter/material.dart';
import 'feedback_form_page.dart';
import 'feedback_list_page.dart';
import 'about_page.dart';
import 'model/feedback_item.dart';

// Halaman 1 - Beranda (Home Page)
// Menampilkan menu utama aplikasi

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // List untuk menyimpan semua feedback yang sudah dibuat
  List<FeedbackItem> feedbackList = [];

  // Fungsi untuk menerima feedback baru dari form
  void _addFeedback(FeedbackItem feedback) {
    setState(() {
      feedbackList.add(feedback);
    });
  }

  // Fungsi untuk menghapus feedback
  void _removeFeedback(int index) {
    setState(() {
      feedbackList.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.blue.shade50,
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo Kampus
                  Container(
                    // Logo UIN STS Jambi
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue.withOpacity(0.2),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: Padding(
                        padding: const EdgeInsets.all(15),
                        // =======================================================
                        // PERUBAHAN UTAMA: Mengganti Image.network dengan Image.asset
                        // dan menggunakan path relatif 'assets/images/logo_kampus.png'
                        // Menghapus loadingBuilder yang tidak diperlukan untuk Image.asset
                        // =======================================================
                        child: Image.asset(
                          'assets/images/logo_kampus.png',
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            // Tampilkan ikon jika aset gambar tidak ditemukan
                            return const Icon(
                              Icons.school,
                              size: 60,
                              color: Colors.blue,
                            );
                          },
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Nama Aplikasi
                  const Text(
                    'Flutter Campus Feedback',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'Kuesioner Kepuasan Mahasiswa',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade600,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 40),

                  // Tombol menuju Form Feedback
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const FeedbackFormPage(),
                          ),
                        );

                        // Jika ada feedback baru, tambahkan ke list
                        if (result != null && result is FeedbackItem) {
                          _addFeedback(result);

                          // Tampilkan SnackBar
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Feedback berhasil disimpan!'),
                                backgroundColor: Colors.green,
                                duration: Duration(seconds: 2),
                              ),
                            );
                          }
                        }
                      },
                      icon: const Icon(Icons.edit_note),
                      label: const Text('Isi Formulir Feedback'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Tombol menuju Daftar Feedback
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: feedbackList.isEmpty
                          ? null
                          : () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => FeedbackListPage(
                              feedbackList: feedbackList,
                            ),
                          ),
                        );

                        // Jika ada feedback yang dihapus
                        if (result != null && result is int) {
                          _removeFeedback(result);

                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Feedback berhasil dihapus!'),
                                backgroundColor: Colors.orange,
                                duration: Duration(seconds: 2),
                              ),
                            );
                          }
                        }
                      },
                      icon: const Icon(Icons.list_alt),
                      label: Text(
                        feedbackList.isEmpty
                            ? 'Belum Ada Feedback'
                            : 'Lihat Daftar Feedback (${feedbackList.length})',
                      ),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: feedbackList.isEmpty
                            ? Colors.grey.shade300
                            : Colors.green,
                        foregroundColor: feedbackList.isEmpty
                            ? Colors.grey.shade600
                            : Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Tombol menuju Profil Aplikasi
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AboutPage(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.info_outline),
                      label: const Text('Tentang Aplikasi'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Teks Motivasi
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.blue.shade200,
                        width: 2,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.format_quote,
                          color: Colors.blue.shade400,
                          size: 24,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            '"Coding adalah seni memecahkan masalah dengan logika dan kreativitas."',
                            style: TextStyle(
                              fontSize: 14,
                              fontStyle: FontStyle.italic,
                              color: Colors.grey.shade700,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Icon(
                          Icons.format_quote,
                          color: Colors.blue.shade400,
                          size: 24,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}