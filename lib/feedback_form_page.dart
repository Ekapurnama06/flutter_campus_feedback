import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'model/feedback_item.dart';

// Halaman 2 - Form Feedback Mahasiswa
// Form dengan berbagai widget interaktif dan validasi

class FeedbackFormPage extends StatefulWidget {
  const FeedbackFormPage({super.key});

  @override
  State<FeedbackFormPage> createState() => _FeedbackFormPageState();
}

class _FeedbackFormPageState extends State<FeedbackFormPage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers untuk TextField
  final _namaController = TextEditingController();
  final _nimController = TextEditingController();
  final _pesanController = TextEditingController();

  // State variables
  String? _selectedFakultas;
  final Map<String, bool> _selectedFasilitas = {
    'Perpustakaan': false,
    'Laboratorium Komputer': false,
    'Ruang Kelas': false,
    'Kantin': false,
    'Masjid/Musholla': false,
    'Area Parkir': false,
  };
  double _nilaiKepuasan = 3.0;
  String _jenisFeedback = 'Saran';
  bool _setujuSyarat = false;

  // Daftar fakultas
  final List<String> _fakultasList = [
    'Fakultas Sains dan Teknologi',
    'Fakultas Syariah',
    'Fakultas Ushuluddin',
    'Fakultas Dakwah',
    'Fakultas Tarbiyah',
    'Fakultas Ekonomi dan Bisnis Islam',
    'Fakultas Adab dan Humaniora',
  ];

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    _pesanController.dispose();
    super.dispose();
  }

  // Fungsi untuk menyimpan feedback
  void _simpanFeedback() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Cek apakah minimal satu fasilitas dipilih
    bool adaFasilitasDipilih = _selectedFasilitas.values.any((v) => v);
    if (!adaFasilitasDipilih) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pilih minimal satu fasilitas yang dinilai!'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // Cek switch syarat & ketentuan
    if (!_setujuSyarat) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Perhatian'),
          content: const Text(
            'Anda harus menyetujui syarat dan ketentuan sebelum menyimpan feedback.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

    // Buat objek FeedbackItem
    final fasilitasTerpilih = _selectedFasilitas.entries
        .where((e) => e.value)
        .map((e) => e.key)
        .toList();

    final feedback = FeedbackItem(
      nama: _namaController.text,
      nim: _nimController.text,
      fakultas: _selectedFakultas!,
      fasilitasYangDinilai: fasilitasTerpilih,
      nilaiKepuasan: _nilaiKepuasan,
      jenisFeedback: _jenisFeedback,
      pesanTambahan: _pesanController.text,
      setujuSyarat: _setujuSyarat,
    );

    // Kembali ke halaman sebelumnya dengan membawa data feedback
    Navigator.pop(context, feedback);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Feedback Mahasiswa'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Info Card
            Card(
              color: Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Icon(Icons.info_outline, color: Colors.blue.shade700),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Isi semua field dengan lengkap dan benar',
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Nama Mahasiswa
            TextFormField(
              controller: _namaController,
              decoration: const InputDecoration(
                labelText: 'Nama Mahasiswa',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Nama wajib diisi';
                }
                return null;
              },
            ),

            const SizedBox(height: 16),

            // NIM
            TextFormField(
              controller: _nimController,
              decoration: const InputDecoration(
                labelText: 'NIM',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.badge),
                hintText: 'Contoh: 123456789',
              ),
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'NIM wajib diisi';
                }
                if (value.length < 6) {
                  return 'NIM minimal 6 digit';
                }
                return null;
              },
            ),

            const SizedBox(height: 16),

            // Fakultas Dropdown
            DropdownButtonFormField<String>(
              value: _selectedFakultas,
              decoration: const InputDecoration(
                labelText: 'Fakultas',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.school),
              ),
              items: _fakultasList.map((String fakultas) {
                return DropdownMenuItem<String>(
                  value: fakultas,
                  child: Text(fakultas),
                );
              }).toList(),
              onChanged: (String? value) {
                setState(() {
                  _selectedFakultas = value;
                });
              },
              validator: (value) {
                if (value == null) {
                  return 'Pilih fakultas Anda';
                }
                return null;
              },
            ),

            const SizedBox(height: 24),

            // Fasilitas yang Dinilai
            const Text(
              'Fasilitas yang Dinilai',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: Column(
                children: _selectedFasilitas.keys.map((String key) {
                  return CheckboxListTile(
                    title: Text(key),
                    value: _selectedFasilitas[key],
                    onChanged: (bool? value) {
                      setState(() {
                        _selectedFasilitas[key] = value ?? false;
                      });
                    },
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 24),

            // Nilai Kepuasan dengan Slider
            const Text(
              'Nilai Kepuasan',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Tidak Puas'),
                        Text(
                          _nilaiKepuasan.toStringAsFixed(1),
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: _getNilaiColor(),
                          ),
                        ),
                        const Text('Sangat Puas'),
                      ],
                    ),
                    Slider(
                      value: _nilaiKepuasan,
                      min: 1.0,
                      max: 5.0,
                      divisions: 8,
                      label: _nilaiKepuasan.toStringAsFixed(1),
                      onChanged: (value) {
                        setState(() {
                          _nilaiKepuasan = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Jenis Feedback dengan Radio
            const Text(
              'Jenis Feedback',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Card(
              child: Column(
                children: [
                  RadioListTile<String>(
                    title: const Text('Saran'),
                    subtitle: const Text('Memberikan masukan konstruktif'),
                    value: 'Saran',
                    groupValue: _jenisFeedback,
                    onChanged: (value) {
                      setState(() {
                        _jenisFeedback = value!;
                      });
                    },
                  ),
                  RadioListTile<String>(
                    title: const Text('Keluhan'),
                    subtitle: const Text('Menyampaikan ketidakpuasan'),
                    value: 'Keluhan',
                    groupValue: _jenisFeedback,
                    onChanged: (value) {
                      setState(() {
                        _jenisFeedback = value!;
                      });
                    },
                  ),
                  RadioListTile<String>(
                    title: const Text('Apresiasi'),
                    subtitle: const Text('Memberikan apresiasi positif'),
                    value: 'Apresiasi',
                    groupValue: _jenisFeedback,
                    onChanged: (value) {
                      setState(() {
                        _jenisFeedback = value!;
                      });
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Pesan Tambahan (Opsional)
            TextFormField(
              controller: _pesanController,
              decoration: const InputDecoration(
                labelText: 'Pesan Tambahan (Opsional)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.message),
                hintText: 'Tulis pesan tambahan Anda...',
              ),
              maxLines: 3,
            ),

            const SizedBox(height: 24),

            // Switch Syarat & Ketentuan
            Card(
              color: _setujuSyarat ? Colors.green.shade50 : Colors.grey.shade100,
              child: SwitchListTile(
                title: const Text(
                  'Setuju dengan Syarat & Ketentuan',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                  'Data yang Anda berikan akan digunakan untuk evaluasi kampus',
                  style: TextStyle(fontSize: 12),
                ),
                value: _setujuSyarat,
                onChanged: (value) {
                  setState(() {
                    _setujuSyarat = value;
                  });
                },
              ),
            ),

            const SizedBox(height: 24),

            // Tombol Simpan
            SizedBox(
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _simpanFeedback,
                icon: const Icon(Icons.save),
                label: const Text(
                  'Simpan Feedback',
                  style: TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  // Fungsi helper untuk mendapatkan warna berdasarkan nilai kepuasan
  Color _getNilaiColor() {
    if (_nilaiKepuasan >= 4.0) {
      return Colors.green;
    } else if (_nilaiKepuasan >= 3.0) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }
}