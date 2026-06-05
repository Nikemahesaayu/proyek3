import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import 'login_screen.dart';
import 'main_screen.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/user_state.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _konfirmasiController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureKonfirmasi = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _konfirmasiController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    
  if (_namaController.text.trim().isEmpty ||
      _emailController.text.trim().isEmpty ||
      _passwordController.text.trim().isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Semua field harus diisi!',
            style: GoogleFonts.poppins()),
        backgroundColor: Colors.red,
      ),
    );
    return;
  }
  if (_passwordController.text != _konfirmasiController.text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Password tidak cocok!',
            style: GoogleFonts.poppins()),
        backgroundColor: Colors.red,
      ),
    );
    return;
  }
  setState(() => _isLoading = true);
  try {

  final response = await http.post(
    Uri.parse(
  'http://127.0.0.1:8000/api/register',
),
    headers: {
      'Content-Type': 'application/json',
    },
    body: jsonEncode({
      'name': _namaController.text.trim(),
      'email': _emailController.text.trim(),
      'password': _passwordController.text.trim(),
      'password_confirmation':
          _konfirmasiController.text.trim(),
    }),
  );

  print(response.statusCode);
  print(response.body);

  if (response.statusCode == 200 ||
      response.statusCode == 201) {

    final prefs =
        await SharedPreferences.getInstance();

    await prefs.setString(
      'nama',
      _namaController.text.trim(),
    );

    await prefs.setString(
      'email',
      _emailController.text.trim(),
    );

    await UserState().clearAll();
    await UserState().load();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Registrasi berhasil!',
          style: GoogleFonts.poppins(),
        ),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const MainScreen(),
      ),
    );

  } else {

    _showError(
      'Registrasi gagal',
      
    );

  }

} catch (e) {

  print(e);

  _showError(
    'Tidak bisa terhubung ke server\n$e',
  );

}
}

void _showError(String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        message,
        style: GoogleFonts.poppins(),
      ),
      backgroundColor: Colors.red,
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ── Header ──
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: AppColors.redGradientLR,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 40, 24, 50),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 56, height: 56,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(Icons.face_retouching_natural,
                            color: Colors.white, size: 32),
                      ),
                      const SizedBox(height: 20),
                      Text('Buat Akun\nBaru! ✨',
                          style: GoogleFonts.poppins(
                              fontSize: 28, fontWeight: FontWeight.w700,
                              color: Colors.white, height: 1.3)),
                      const SizedBox(height: 8),
                      Text('Daftar dan mulai perjalanan cantikmu',
                          style: GoogleFonts.poppins(
                              fontSize: 14, color: Colors.white70)),
                    ],
                  ),
                ),
              ),
            ),

            // ── Form ──
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Text('Daftar',
                      style: GoogleFonts.poppins(
                          fontSize: 22, fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary)),
                  const SizedBox(height: 16),

                  // Nama
                  _buildLabel('Nama Lengkap'),
                  _buildTextField(
                    controller: _namaController,
                    hint: 'Masukkan nama lengkap',
                    icon: Icons.person_outline,
                  ),
                  const SizedBox(height: 16),

                  // Email
                  _buildLabel('Email'),
                  _buildTextField(
                    controller: _emailController,
                    hint: 'Masukkan email kamu',
                    icon: Icons.email_outlined,
                    type: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),

                  // Password
                  _buildLabel('Password'),
                  _buildPasswordField(
                    controller: _passwordController,
                    hint: 'Buat password',
                    obscure: _obscurePassword,
                    onToggle: () => setState(
                        () => _obscurePassword = !_obscurePassword),
                  ),
                  const SizedBox(height: 16),

                  // Konfirmasi Password
                  _buildLabel('Konfirmasi Password'),
                  _buildPasswordField(
                    controller: _konfirmasiController,
                    hint: 'Ulangi password',
                    obscure: _obscureKonfirmasi,
                    onToggle: () => setState(
                        () => _obscureKonfirmasi = !_obscureKonfirmasi),
                  ),
                  const SizedBox(height: 28),

                  // Tombol Daftar
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: AppColors.redGradient,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _register,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                      ),
                      child: _isLoading
                          ? const CircularProgressIndicator(
                              color: Colors.white, strokeWidth: 2)
                          : Text('DAFTAR SEKARANG',
                              style: GoogleFonts.poppins(
                                  fontSize: 15, color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1)),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Sudah punya akun
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Sudah punya akun? ',
                          style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: AppColors.textSecondary)),
                      GestureDetector(
                        onTap: () => Navigator.pushReplacement(context,
                            MaterialPageRoute(
                                builder: (_) => const LoginScreen())),
                        child: Text('Masuk',
                            style: GoogleFonts.poppins(
                                fontSize: 13, color: AppColors.primary,
                                fontWeight: FontWeight.w700)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(label,
          style: GoogleFonts.poppins(
              fontSize: 13, fontWeight: FontWeight.w600,
              color: AppColors.textPrimary)),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType type = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.divider),
      ),
      child: TextField(
        controller: controller,
        keyboardType: type,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.poppins(
              fontSize: 13, color: AppColors.textHint),
          prefixIcon: Icon(icon, color: AppColors.primary, size: 20),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
              horizontal: 16, vertical: 14),
        ),
        style: GoogleFonts.poppins(fontSize: 13),
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String hint,
    required bool obscure,
    required VoidCallback onToggle,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.divider),
      ),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.poppins(
              fontSize: 13, color: AppColors.textHint),
          prefixIcon: const Icon(Icons.lock_outline,
              color: AppColors.primary, size: 20),
          suffixIcon: IconButton(
            icon: Icon(
              obscure
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              color: AppColors.textHint, size: 20,
            ),
            onPressed: onToggle,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
              horizontal: 16, vertical: 14),
        ),
        style: GoogleFonts.poppins(fontSize: 13),
      ),
    );
  }
}