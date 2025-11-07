// Model untuk menyimpan data feedback mahasiswa
// Dibuat oleh: [Nama Anda]
// NIM: [NIM Anda]

import 'package:flutter/material.dart';

class FeedbackItem {
  final String nama;
  final String nim;
  final String fakultas;
  final List<String> fasilitasYangDinilai;
  final double nilaiKepuasan;
  final String jenisFeedback; // Saran, Keluhan, Apresiasi
  final String pesanTambahan;
  final bool setujuSyarat;

  FeedbackItem({
    required this.nama,
    required this.nim,
    required this.fakultas,
    required this.fasilitasYangDinilai,
    required this.nilaiKepuasan,
    required this.jenisFeedback,
    this.pesanTambahan = '',
    required this.setujuSyarat,
  });

  // Getter untuk mendapatkan ikon berdasarkan jenis feedback
  IconData get icon {
    switch (jenisFeedback) {
      case 'Apresiasi':
        return Icons.favorite;
      case 'Saran':
        return Icons.lightbulb;
      case 'Keluhan':
        return Icons.report_problem;
      default:
        return Icons.feedback;
    }
  }

  // Getter untuk mendapatkan warna berdasarkan jenis feedback
  Color get color {
    switch (jenisFeedback) {
      case 'Apresiasi':
        return Colors.green;
      case 'Saran':
        return Colors.orange;
      case 'Keluhan':
        return Colors.red;
      default:
        return Colors.blue;
    }
  }
}