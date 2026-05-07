import 'package:flutter/material.dart';
import 'package:artaku/core/constants/app_text_styles.dart';
import 'package:artaku/core/constants/app_spacing.dart';
import 'package:artaku/core/extensions/theme_extension.dart';

/// Privacy Policy Screen
class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kebijakan Privasi')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text(
              'Kebijakan Privasi Artaku',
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
              title: 'Pendahuluan',
              content:
                  'Artaku ("kami", "kita", atau "milik kami") berkomitmen untuk melindungi '
                  'privasi Anda. Kebijakan Privasi ini menjelaskan bagaimana kami menangani '
                  'informasi Anda saat Anda menggunakan aplikasi Artaku.',
            ),

            _buildSection(
              title: '1. Informasi yang Kami Kumpulkan',
              content:
                  'Artaku adalah aplikasi offline yang menyimpan semua data secara lokal '
                  'di perangkat Anda. Kami TIDAK mengumpulkan, mengirim, atau menyimpan '
                  'data pribadi Anda ke server eksternal.\n\n'
                  'Data yang disimpan secara lokal meliputi:\n'
                  '• Informasi akun (nama, email)\n'
                  '• Data transaksi keuangan\n'
                  '• Preferensi aplikasi (tema, dll)\n'
                  '• Foto profil (jika Anda upload)',
            ),

            _buildSection(
              title: '2. Penyimpanan Data Lokal',
              content:
                  'Semua data Anda disimpan secara lokal di perangkat Anda menggunakan:\n'
                  '• SQLite database untuk data transaksi\n'
                  '• Secure storage untuk informasi sensitif\n'
                  '• File system lokal untuk foto profil\n\n'
                  'Data ini TIDAK dikirim ke server manapun dan tetap berada di perangkat Anda.',
            ),

            _buildSection(
              title: '3. Keamanan Data',
              content:
                  'Kami menggunakan praktik keamanan terbaik untuk melindungi data Anda:\n'
                  '• Enkripsi untuk informasi sensitif\n'
                  '• Hashing untuk password\n'
                  '• Secure storage untuk kredensial\n'
                  '• Tidak ada transmisi data ke internet\n\n'
                  'Namun, karena data disimpan secara lokal, keamanan data juga bergantung '
                  'pada keamanan perangkat Anda.',
            ),

            _buildSection(
              title: '4. Akses Data',
              content:
                  'Hanya Anda yang memiliki akses ke data Anda. Kami tidak memiliki akses '
                  'ke data pribadi atau keuangan Anda karena semuanya disimpan secara lokal '
                  'di perangkat Anda.\n\n'
                  'Aplikasi memerlukan izin berikut:\n'
                  '• Penyimpanan: Untuk menyimpan database dan foto profil\n'
                  '• Kamera: Untuk mengambil foto profil (opsional)\n'
                  '• Galeri: Untuk memilih foto profil (opsional)',
            ),

            _buildSection(
              title: '5. Berbagi Data',
              content:
                  'Kami TIDAK membagikan, menjual, atau menyewakan data pribadi Anda kepada '
                  'pihak ketiga manapun. Karena semua data disimpan secara lokal, tidak ada '
                  'data yang ditransmisikan atau dibagikan.',
            ),

            _buildSection(
              title: '6. Data Analytics',
              content:
                  'Artaku TIDAK menggunakan layanan analytics atau tracking apapun. '
                  'Kami tidak mengumpulkan data penggunaan, tidak melacak aktivitas Anda, '
                  'dan tidak menggunakan cookies atau teknologi tracking lainnya.',
            ),

            _buildSection(
              title: '7. Hak Anda',
              content:
                  'Karena semua data disimpan secara lokal, Anda memiliki kontrol penuh:\n'
                  '• Akses: Anda dapat melihat semua data Anda kapan saja\n'
                  '• Edit: Anda dapat mengubah data Anda kapan saja\n'
                  '• Hapus: Anda dapat menghapus data Anda kapan saja\n'
                  '• Export: Anda dapat backup data Anda\n'
                  '• Portabilitas: Data Anda dapat dipindahkan ke perangkat lain',
            ),

            _buildSection(
              title: '8. Penghapusan Data',
              content:
                  'Anda dapat menghapus semua data Anda dengan:\n'
                  '• Menghapus akun dari dalam aplikasi\n'
                  '• Uninstall aplikasi dari perangkat Anda\n'
                  '• Reset database melalui menu pengembang\n\n'
                  'Setelah data dihapus, data tidak dapat dipulihkan kecuali Anda memiliki backup.',
            ),

            _buildSection(
              title: '9. Keamanan Perangkat',
              content:
                  'Untuk melindungi data Anda, kami menyarankan:\n'
                  '• Gunakan lock screen di perangkat Anda\n'
                  '• Jangan root/jailbreak perangkat Anda\n'
                  '• Update sistem operasi secara berkala\n'
                  '• Gunakan antivirus yang terpercaya\n'
                  '• Backup data Anda secara berkala',
            ),

            _buildSection(
              title: '10. Anak-anak',
              content:
                  'Aplikasi ini tidak ditujukan untuk anak-anak di bawah usia 13 tahun. '
                  'Kami tidak secara sengaja mengumpulkan informasi pribadi dari anak-anak. '
                  'Jika Anda adalah orang tua dan mengetahui bahwa anak Anda telah memberikan '
                  'informasi pribadi, silakan hubungi kami.',
            ),

            _buildSection(
              title: '11. Perubahan Kebijakan',
              content:
                  'Kami dapat memperbarui Kebijakan Privasi ini dari waktu ke waktu. '
                  'Kami akan memberitahu Anda tentang perubahan dengan memposting kebijakan '
                  'baru di aplikasi. Anda disarankan untuk meninjau Kebijakan Privasi ini '
                  'secara berkala.',
            ),

            _buildSection(
              title: '12. Kontak Kami',
              content:
                  'Jika Anda memiliki pertanyaan tentang Kebijakan Privasi ini, '
                  'silakan hubungi kami:\n\n'
                  'Email: privacy@artaku.app\n'
                  'Website: www.artaku.app\n'
                  'Alamat: Jakarta, Indonesia',
            ),

            const SizedBox(height: AppSpacing.xl),

            // Privacy Highlights
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: context.legacySuccess.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: context.legacySuccess.withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.verified_user,
                        color: context.legacySuccess,
                        size: 24,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        'Privasi Anda Terlindungi',
                        style: AppTextStyles.titleSmall.copyWith(
                          color: context.legacySuccess,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  _buildHighlight('✓ Data 100% disimpan secara lokal', context),
                  _buildHighlight(
                    '✓ Tidak ada pengiriman data ke server',
                    context,
                  ),
                  _buildHighlight(
                    '✓ Tidak ada tracking atau analytics',
                    context,
                  ),
                  _buildHighlight(
                    '✓ Anda memiliki kontrol penuh atas data',
                    context,
                  ),
                  _buildHighlight('✓ Enkripsi untuk data sensitif', context),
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

  Widget _buildHighlight(String text, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Text(
        text,
        style: AppTextStyles.bodyMedium.copyWith(color: context.legacySuccess),
      ),
    );
  }
}
