import 'package:flutter/material.dart';
import 'package:artaku/core/constants/app_text_styles.dart';
import 'package:artaku/core/constants/app_spacing.dart';
import 'package:artaku/core/extensions/theme_extension.dart';

/// Terms and Conditions Screen
class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Syarat & Ketentuan')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text(
              'Syarat & Ketentuan Penggunaan Artaku',
              style: AppTextStyles.headlineMedium.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Terakhir diperbarui: 24 Desember 2024',
              style: AppTextStyles.bodySmall.copyWith(
                color: context.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            // Introduction
            _buildSection(
              title: '1. Penerimaan Syarat',
              content:
                  'Dengan mengunduh, menginstal, atau menggunakan aplikasi Artaku ("Aplikasi"), '
                  'Anda setuju untuk terikat oleh syarat dan ketentuan ini. Jika Anda tidak setuju '
                  'dengan syarat ini, harap jangan gunakan Aplikasi.',
            ),

            _buildSection(
              title: '2. Deskripsi Layanan',
              content:
                  'Artaku adalah aplikasi manajemen keuangan pribadi yang membantu Anda melacak '
                  'pemasukan dan pengeluaran, membuat ringkasan bulanan, dan mengelola transaksi '
                  'keuangan Anda. Aplikasi ini menyimpan data secara lokal di perangkat Anda.',
            ),

            _buildSection(
              title: '3. Akun Pengguna',
              content:
                  'Anda bertanggung jawab untuk:\n'
                  '• Menjaga kerahasiaan informasi akun Anda\n'
                  '• Semua aktivitas yang terjadi di bawah akun Anda\n'
                  '• Memberikan informasi yang akurat dan terkini\n'
                  '• Memperbarui informasi akun Anda jika ada perubahan',
            ),

            _buildSection(
              title: '4. Penggunaan Aplikasi',
              content:
                  'Anda setuju untuk:\n'
                  '• Menggunakan Aplikasi hanya untuk tujuan yang sah\n'
                  '• Tidak menyalahgunakan atau mengganggu fungsi Aplikasi\n'
                  '• Tidak mencoba mengakses sistem atau data yang tidak diizinkan\n'
                  '• Mematuhi semua hukum dan peraturan yang berlaku',
            ),

            _buildSection(
              title: '5. Data dan Privasi',
              content:
                  'Semua data keuangan Anda disimpan secara lokal di perangkat Anda. '
                  'Kami tidak mengumpulkan, menyimpan, atau membagikan data pribadi Anda '
                  'ke server eksternal. Anda bertanggung jawab penuh atas keamanan data '
                  'di perangkat Anda.',
            ),

            _buildSection(
              title: '6. Keamanan Data',
              content:
                  'Meskipun kami menggunakan enkripsi dan praktik keamanan terbaik, '
                  'kami tidak dapat menjamin keamanan absolut. Anda disarankan untuk:\n'
                  '• Menggunakan kata sandi yang kuat\n'
                  '• Tidak membagikan informasi login Anda\n'
                  '• Melakukan backup data secara berkala\n'
                  '• Melindungi perangkat Anda dari akses tidak sah',
            ),

            _buildSection(
              title: '7. Batasan Tanggung Jawab',
              content:
                  'Aplikasi ini disediakan "sebagaimana adanya" tanpa jaminan apapun. '
                  'Kami tidak bertanggung jawab atas:\n'
                  '• Kehilangan data atau kerusakan yang terjadi\n'
                  '• Kesalahan dalam perhitungan atau laporan\n'
                  '• Gangguan layanan atau ketersediaan Aplikasi\n'
                  '• Keputusan keuangan yang dibuat berdasarkan data Aplikasi',
            ),

            _buildSection(
              title: '8. Hak Kekayaan Intelektual',
              content:
                  'Semua konten, fitur, dan fungsi Aplikasi (termasuk namun tidak terbatas pada '
                  'desain, teks, grafik, logo, dan kode) adalah milik kami dan dilindungi oleh '
                  'hukum hak cipta dan kekayaan intelektual.',
            ),

            _buildSection(
              title: '9. Perubahan Syarat',
              content:
                  'Kami berhak untuk mengubah syarat dan ketentuan ini kapan saja. '
                  'Perubahan akan berlaku segera setelah diposting di Aplikasi. '
                  'Penggunaan Aplikasi yang berkelanjutan setelah perubahan berarti '
                  'Anda menerima syarat yang diperbarui.',
            ),

            _buildSection(
              title: '10. Penghentian',
              content:
                  'Kami berhak untuk menangguhkan atau menghentikan akses Anda ke Aplikasi '
                  'kapan saja, dengan atau tanpa pemberitahuan, jika Anda melanggar syarat ini '
                  'atau untuk alasan lain yang kami anggap perlu.',
            ),

            _buildSection(
              title: '11. Hukum yang Berlaku',
              content:
                  'Syarat dan ketentuan ini diatur oleh dan ditafsirkan sesuai dengan '
                  'hukum Republik Indonesia. Setiap perselisihan akan diselesaikan di '
                  'pengadilan yang berwenang di Indonesia.',
            ),

            _buildSection(
              title: '12. Kontak',
              content:
                  'Jika Anda memiliki pertanyaan tentang Syarat & Ketentuan ini, '
                  'silakan hubungi kami melalui:\n\n'
                  'Email: support@artaku.app\n'
                  'Website: www.artaku.app',
            ),

            const SizedBox(height: AppSpacing.xl),

            // Footer
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: context.primaryColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: context.primaryColor, size: 20),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      'Dengan menggunakan Artaku, Anda menyetujui syarat dan ketentuan di atas.',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: context.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required String content}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.titleMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            content,
            style: AppTextStyles.bodyMedium.copyWith(height: 1.6),
            textAlign: TextAlign.justify,
          ),
        ],
      ),
    );
  }
}
