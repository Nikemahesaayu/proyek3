import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import '../constants/app_colors.dart';
import 'ekspor_screen.dart';
import 'register_screen.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const EksporScreen();
  }
}

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cari MUA',
            style: GoogleFonts.poppins(
                fontWeight: FontWeight.w700, color: Colors.white)),
        flexibleSpace: Container(
            decoration: const BoxDecoration(gradient: AppColors.redGradientLR)),
        backgroundColor: Colors.transparent,
      ),
      body: const Center(child: Text('Halaman Pencarian')),
    );
  }
}

class NotifikasiScreen extends StatelessWidget {
  const NotifikasiScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notifikasi',
            style: GoogleFonts.poppins(
                fontWeight: FontWeight.w700, color: Colors.white)),
        flexibleSpace: Container(
            decoration: const BoxDecoration(gradient: AppColors.redGradientLR)),
        backgroundColor: Colors.transparent,
      ),
      body: const Center(child: Text('Belum ada notifikasi')),
    );
  }
}

class ProfilScreen extends StatefulWidget {
  const ProfilScreen({super.key});

  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  String _nama = 'si imut';
  String _email = 'beautyhub@email.com';
  String _noHp = '+62 812-3456-7890';
  String? _fotoPath;

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (image != null) {
      setState(() {
        _fotoPath = image.path;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ── Header Profil ──
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: AppColors.redGradientLR,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 30),
                  child: Column(
                    children: [
                      // Foto profil
                      GestureDetector(
                        onTap: _pickImage,
                        child: Stack(
                          children: [
                            Container(
                              width: 100, height: 100,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withValues(alpha: 0.3),
                                border: Border.all(color: Colors.white, width: 3),
                              ),
                              child: _fotoPath != null
                                  ? ClipOval(
                                      child: Image.network(
                                        _fotoPath!,
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) =>
                                            const Icon(Icons.person,
                                                size: 56, color: Colors.white),
                                      ),
                                    )
                                  : const Icon(Icons.person,
                                      size: 56, color: Colors.white),
                            ),
                            Positioned(
                              bottom: 2, right: 2,
                              child: Container(
                                width: 30, height: 30,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.camera_alt,
                                    size: 16, color: AppColors.primary),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(_nama,
                          style: GoogleFonts.poppins(
                              color: Colors.white, fontSize: 20,
                              fontWeight: FontWeight.w700)),
                      Text(_email,
                          style: GoogleFonts.poppins(
                              color: Colors.white70, fontSize: 13)),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: Colors.white.withValues(alpha: 0.5)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.verified_user,
                                color: Colors.white, size: 14),
                            const SizedBox(width: 6),
                            Text('Pengguna',
                                style: GoogleFonts.poppins(
                                    color: Colors.white, fontSize: 12,
                                    fontWeight: FontWeight.w500)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildStat('3', 'Booking'),
                          Container(
                            height: 30, width: 1,
                            color: Colors.white.withValues(alpha: 0.4),
                            margin: const EdgeInsets.symmetric(horizontal: 24),
                          ),
                          _buildStat('5', 'Favorit'),
                          Container(
                            height: 30, width: 1,
                            color: Colors.white.withValues(alpha: 0.4),
                            margin: const EdgeInsets.symmetric(horizontal: 24),
                          ),
                          _buildStat('2', 'Ulasan'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            _buildSection(
              title: 'Informasi Akun',
              children: [
                _buildInfoItem(Icons.person_outline, 'Nama', _nama),
                _buildDivider(),
                _buildInfoItem(Icons.email_outlined, 'Email', _email),
                _buildDivider(),
                _buildInfoItem(Icons.phone_outlined, 'No. Telepon', _noHp),
              ],
            ),

            const SizedBox(height: 12),

            _buildSection(
              title: 'Akun',
              children: [
                _buildMenuItem(
                  icon: Icons.person_outline,
                  title: 'Edit Profil',
                  subtitle: 'Ubah nama, foto, dan info pribadi',
                  onTap: () => _showEditProfil(context),
                ),
                _buildDivider(),
                _buildMenuItem(
                  icon: Icons.bookmark_outline,
                  title: 'MUA Favorit',
                  subtitle: 'MUA yang kamu simpan',
                  onTap: () => _showFavorit(context),
                ),
                _buildDivider(),
                _buildMenuItem(
                  icon: Icons.history,
                  title: 'Riwayat Booking',
                  subtitle: 'Lihat semua riwayat pemesanan',
                  onTap: () => _showRiwayat(context),
                ),
                _buildDivider(),
                _buildMenuItem(
                  icon: Icons.star_outline,
                  title: 'Ulasan Saya',
                  subtitle: 'Ulasan yang pernah kamu tulis',
                  onTap: () {},
                ),
              ],
            ),

            const SizedBox(height: 12),

            _buildSection(
              title: 'Pengaturan',
              children: [
                _buildMenuItem(
                  icon: Icons.notifications_outlined,
                  title: 'Notifikasi',
                  subtitle: 'Atur notifikasi booking dan promo',
                  onTap: () => _showPengaturan(context),
                ),
                _buildDivider(),
                _buildMenuItem(
                  icon: Icons.lock_outline,
                  title: 'Ubah Password',
                  subtitle: 'Perbarui kata sandi akun',
                  onTap: () {},
                ),
                _buildDivider(),
                _buildMenuItem(
                  icon: Icons.help_outline,
                  title: 'Bantuan',
                  subtitle: 'FAQ dan hubungi kami',
                  onTap: () {},
                ),
                _buildDivider(),
                _buildMenuItem(
                  icon: Icons.info_outline,
                  title: 'Tentang Aplikasi',
                  subtitle: 'Versi 1.0.0',
                  onTap: () {},
                ),
              ],
            ),

            const SizedBox(height: 12),

            _buildSection(
              children: [
                _buildMenuItem(
                  icon: Icons.logout,
                  title: 'Keluar',
                  subtitle: 'Keluar dari akun Beauty Hub',
                  iconColor: Colors.red,
                  titleColor: Colors.red,
                  onTap: () => _showDialogKeluar(context),
                ),
              ],
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String value, String label) {
    return Column(
      children: [
        Text(value,
            style: GoogleFonts.poppins(
                fontSize: 20, fontWeight: FontWeight.w700,
                color: Colors.white)),
        Text(label,
            style: GoogleFonts.poppins(fontSize: 11, color: Colors.white70)),
      ],
    );
  }

  Widget _buildSection({String? title, required List<Widget> children}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Padding(
              padding: const EdgeInsets.only(left: 4, bottom: 8),
              child: Text(title,
                  style: GoogleFonts.poppins(
                      fontSize: 13, fontWeight: FontWeight.w700,
                      color: AppColors.textSecondary)),
            ),
          ],
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8, offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 38, height: 38,
            decoration: const BoxDecoration(
              gradient: AppColors.redGradient,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: GoogleFonts.poppins(
                      fontSize: 11, color: AppColors.textSecondary)),
              Text(value,
                  style: GoogleFonts.poppins(
                      fontSize: 13, fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(height: 1, indent: 68, endIndent: 16);
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Color? iconColor,
    Color? titleColor,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 42, height: 42,
        decoration: BoxDecoration(
          gradient: iconColor == null ? AppColors.redGradient : null,
          color: iconColor != null ? Colors.red.shade50 : null,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: iconColor ?? Colors.white, size: 22),
      ),
      title: Text(title,
          style: GoogleFonts.poppins(
              fontSize: 14, fontWeight: FontWeight.w600,
              color: titleColor ?? AppColors.textPrimary)),
      subtitle: Text(subtitle,
          style: GoogleFonts.poppins(
              fontSize: 11, color: AppColors.textSecondary)),
      trailing: Icon(Icons.arrow_forward_ios,
          size: 14, color: titleColor ?? AppColors.textHint),
    );
  }

  void _showEditProfil(BuildContext context) {
    final namaController = TextEditingController(text: _nama);
    final emailController = TextEditingController(text: _email);
    final hpController = TextEditingController(text: _noHp);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Edit Profil',
                      style: GoogleFonts.poppins(
                          fontSize: 18, fontWeight: FontWeight.w700)),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      _pickImage();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        gradient: AppColors.redGradient,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.camera_alt,
                              color: Colors.white, size: 14),
                          const SizedBox(width: 4),
                          Text('Ganti Foto',
                              style: GoogleFonts.poppins(
                                  fontSize: 11, color: Colors.white,
                                  fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _buildInput('Nama Lengkap', namaController, Icons.person_outline),
              const SizedBox(height: 12),
              _buildInput('Email', emailController, Icons.email_outlined),
              const SizedBox(height: 12),
              _buildInput('No. Telepon', hpController, Icons.phone_outlined),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: AppColors.redGradient,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _nama = namaController.text;
                      _email = emailController.text;
                      _noHp = hpController.text;
                    });
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                  ),
                  child: Text('Simpan Perubahan',
                      style: GoogleFonts.poppins(
                          fontSize: 14, color: Colors.white,
                          fontWeight: FontWeight.w700)),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInput(String label, TextEditingController controller, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: GoogleFonts.poppins(
                fontSize: 12, fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFEEEEEE)),
          ),
          child: TextField(
            controller: controller,
            decoration: InputDecoration(
              prefixIcon: Icon(icon, color: AppColors.primary, size: 20),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 12),
            ),
            style: GoogleFonts.poppins(fontSize: 13),
          ),
        ),
      ],
    );
  }

  void _showFavorit(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('MUA Favorit',
                style: GoogleFonts.poppins(
                    fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 30),
            const Icon(Icons.bookmark_outline, size: 60, color: Colors.grey),
            const SizedBox(height: 12),
            Text('Belum ada MUA favorit',
                style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey)),
            const SizedBox(height: 8),
            Text('Tambahkan MUA favoritmu dari halaman Booking',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _showRiwayat(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Riwayat Booking',
                style: GoogleFonts.poppins(
                    fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 30),
            const Icon(Icons.history, size: 60, color: Colors.grey),
            const SizedBox(height: 12),
            Text('Belum ada riwayat booking',
                style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey)),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _showPengaturan(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setStateModal) => Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Notifikasi',
                  style: GoogleFonts.poppins(
                      fontSize: 18, fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              SwitchListTile(
                title: Text('Notifikasi Booking',
                    style: GoogleFonts.poppins(fontSize: 14)),
                subtitle: Text('Info status booking kamu',
                    style: GoogleFonts.poppins(fontSize: 11)),
                value: true,
                activeTrackColor: AppColors.primary,
                onChanged: (val) => setStateModal(() {}),
              ),
              SwitchListTile(
                title: Text('Notifikasi Promo',
                    style: GoogleFonts.poppins(fontSize: 14)),
                subtitle: Text('Info promo dan diskon terbaru',
                    style: GoogleFonts.poppins(fontSize: 11)),
                value: true,
                activeTrackColor: AppColors.primary,
                onChanged: (val) => setStateModal(() {}),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  void _showDialogKeluar(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16)),
        title: Text('Keluar',
            style: GoogleFonts.poppins(fontWeight: FontWeight.w700)),
        content: Text(
            'Apakah kamu yakin ingin keluar dari akun Beauty Hub?',
            style: GoogleFonts.poppins(fontSize: 13)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Batal',
                style: GoogleFonts.poppins(
                    color: AppColors.textSecondary)),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: AppColors.redGradient,
              borderRadius: BorderRadius.circular(8),
            ),
            child: TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const RegisterScreen()),
                  (route) => false,
                );
              },
              child: Text('Keluar',
                  style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    );
  }
}