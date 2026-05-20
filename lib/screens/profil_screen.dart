import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_colors.dart';
import 'login_screen.dart';
import 'edit_profil_screen.dart';
import 'riwayat_booking_screen.dart';

class ProfilScreen extends StatefulWidget {
  const ProfilScreen({super.key});

  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  String _nama = 'si imut';
  String _email = 'beautyhub@email.com';
  String? _fotoPath;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final user = FirebaseAuth.instance.currentUser;
    setState(() {
      _nama = prefs.getString('nama') ??
          user?.displayName ?? 'si imut';
      _email = user?.email ?? prefs.getString('email') ?? 'beautyhub@email.com';
      _fotoPath = prefs.getString('foto_path');
    });
  }

  Future<void> _pilihFoto(ImageSource source) async {
    final XFile? image = await _picker.pickImage(
      source: source,
      maxWidth: 512,
      maxHeight: 512,
      imageQuality: 80,
    );
    if (image != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('foto_path', image.path);
      setState(() => _fotoPath = image.path);
    }
  }

  void _showPilihFotoDialog() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Ganti Foto Profil',
                  style: GoogleFonts.poppins(
                      fontSize: 16, fontWeight: FontWeight.w700)),
              const SizedBox(height: 16),
              ListTile(
                leading: Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(
                    gradient: AppColors.redGradient,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.camera_alt,
                      color: Colors.white, size: 22),
                ),
                title: Text('Ambil dari Kamera',
                    style: GoogleFonts.poppins(
                        fontSize: 14, fontWeight: FontWeight.w600)),
                subtitle: Text('Foto langsung pakai kamera',
                    style: GoogleFonts.poppins(
                        fontSize: 11, color: AppColors.textSecondary)),
                onTap: () {
                  Navigator.pop(context);
                  _pilihFoto(ImageSource.camera);
                },
              ),
              ListTile(
                leading: Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(
                    gradient: AppColors.redGradient,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.photo_library,
                      color: Colors.white, size: 22),
                ),
                title: Text('Pilih dari Galeri',
                    style: GoogleFonts.poppins(
                        fontSize: 14, fontWeight: FontWeight.w600)),
                subtitle: Text('Pilih foto dari galeri HP',
                    style: GoogleFonts.poppins(
                        fontSize: 11, color: AppColors.textSecondary)),
                onTap: () {
                  Navigator.pop(context);
                  _pilihFoto(ImageSource.gallery);
                },
              ),
              if (_fotoPath != null) ...[
                ListTile(
                  leading: Container(
                    width: 44, height: 44,
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.delete_outline,
                        color: Colors.red.shade400, size: 22),
                  ),
                  title: Text('Hapus Foto',
                      style: GoogleFonts.poppins(
                          fontSize: 14, fontWeight: FontWeight.w600,
                          color: Colors.red)),
                  onTap: () async {
                    final prefs = await SharedPreferences.getInstance();
                    await prefs.remove('foto_path');
                    setState(() => _fotoPath = null);
                    if (!mounted) return;
                    Navigator.pop(context);
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _logout() async {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16)),
        title: Text('Keluar',
            style: GoogleFonts.poppins(fontWeight: FontWeight.w700)),
        content: Text('Apakah kamu yakin ingin keluar?',
            style: GoogleFonts.poppins(fontSize: 13)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Batal',
                style: GoogleFonts.poppins(color: AppColors.textSecondary)),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: AppColors.redGradient,
              borderRadius: BorderRadius.circular(8),
            ),
            child: TextButton(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                if (!mounted) return;
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              },
              child: Text('Keluar',
                  style: GoogleFonts.poppins(
                      color: Colors.white, fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          // ── Header Profil ──
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: AppColors.redGradientLR,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 32),
                child: Column(
                  children: [
                    // Foto Profil
                    GestureDetector(
                      onTap: _showPilihFotoDialog,
                      child: Stack(
                        children: [
                          Container(
                            width: 90, height: 90,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.5),
                                  width: 3),
                              color: Colors.white.withValues(alpha: 0.2),
                            ),
                            child: ClipOval(
                              child: _fotoPath != null
                                  ? Image.file(
                                      File(_fotoPath!),
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) =>
                                          const Icon(Icons.person,
                                              size: 50, color: Colors.white),
                                    )
                                  : FirebaseAuth.instance.currentUser?.photoURL != null
                                      ? Image.network(
                                          FirebaseAuth.instance.currentUser!.photoURL!,
                                          fit: BoxFit.cover,
                                        )
                                      : const Icon(Icons.person,
                                          size: 50, color: Colors.white),
                            ),
                          ),
                          // Icon kamera di pojok
                          Positioned(
                            bottom: 0, right: 0,
                            child: Container(
                              width: 28, height: 28,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.5),
                                    width: 2),
                              ),
                              child: const Icon(Icons.camera_alt,
                                  size: 14, color: AppColors.primary),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(_nama,
                        style: GoogleFonts.poppins(
                            fontSize: 18, fontWeight: FontWeight.w700,
                            color: Colors.white)),
                    const SizedBox(height: 4),
                    Text(_email,
                        style: GoogleFonts.poppins(
                            fontSize: 13, color: Colors.white70)),
                    const SizedBox(height: 12),
                    // Tombol Edit Profil kecil
                    GestureDetector(
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => EditProfilScreen(
                                    namaSaat: _nama,
                                    emailSaat: _email,
                                  )),
                        );
                        _loadUserData();
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: Colors.white.withValues(alpha: 0.4)),
                        ),
                        child: Text('Edit Profil',
                            style: GoogleFonts.poppins(
                                fontSize: 12, color: Colors.white,
                                fontWeight: FontWeight.w600)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // ── Menu List ──
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildMenuCard([
                  _buildMenuItem(
                    icon: Icons.person_outline,
                    label: 'Edit Profil',
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => EditProfilScreen(
                                  namaSaat: _nama,
                                  emailSaat: _email,
                                )),
                      );
                      _loadUserData();
                    },
                  ),
                  _buildDivider(),
                  _buildMenuItem(
                    icon: Icons.bookmark_outline,
                    label: 'Favorit',
                    onTap: () {},
                  ),
                  _buildDivider(),
                  _buildMenuItem(
                    icon: Icons.history,
                    label: 'Riwayat Booking',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const RiwayatBookingScreen()),
                      );
                    },
                  ),
                  _buildDivider(),
                  _buildMenuItem(
                    icon: Icons.settings_outlined,
                    label: 'Pengaturan',
                    onTap: () {},
                  ),
                ]),
                const SizedBox(height: 12),
                _buildMenuCard([
                  _buildMenuItem(
                    icon: Icons.logout,
                    label: 'Keluar',
                    isRed: true,
                    onTap: _logout,
                  ),
                ]),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(List<Widget> children) {
    return Container(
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
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isRed = false,
  }) {
    return ListTile(
      leading: Container(
        width: 38, height: 38,
        decoration: BoxDecoration(
          gradient: isRed
              ? const LinearGradient(
                  colors: [Colors.red, Color(0xFFCF4C4C)])
              : AppColors.redGradient,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
      title: Text(label,
          style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: isRed ? Colors.red : AppColors.textPrimary)),
      trailing: Icon(Icons.arrow_forward_ios,
          size: 14,
          color: isRed ? Colors.red.shade200 : AppColors.textHint),
      onTap: onTap,
    );
  }

  Widget _buildDivider() {
    return const Divider(height: 1, indent: 66, endIndent: 16);
  }
}