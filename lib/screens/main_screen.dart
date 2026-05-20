import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import 'home_screen.dart';
import 'explore_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const ExploreScreen(),
    const SearchScreen(),
    const NotifikasiScreen(),
    const ProfilScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      extendBody: true,
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(40),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            height: 70,
            decoration: BoxDecoration(
              // Background blur merah muda
              color: const Color(0xFFCF4C4C).withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(40),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.2),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(0, 'assets/icons/home.png', 'Home'),
                _buildNavItem(1, 'assets/icons/eksplore.png', 'Expor'),
                _buildNavSearchItem(),
                _buildNavItem(3, 'assets/icons/notifikasi.png', 'Notifikasi'),
                _buildNavItem(4, 'assets/icons/profil.png', 'Profil'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, String iconPath, String label) {
    final isActive = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 60,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon dengan gradient saat aktif
            ShaderMask(
              shaderCallback: (bounds) => AppColors.redGradient.createShader(bounds),
              blendMode: BlendMode.srcIn,
              child: Image.asset(
                iconPath,
                width: isActive ? 26 : 22,
                height: isActive ? 26 : 22,
                color: Colors.white,
                errorBuilder: (_, __, ___) => Icon(
                  Icons.home,
                  size: isActive ? 26 : 22,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 9,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
                foreground: Paint()
                  ..shader = AppColors.redGradient.createShader(
                    const Rect.fromLTWH(0, 0, 60, 12),
                  ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavSearchItem() {
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = 2),
      child: Container(
        width: 52, height: 52,
        decoration: const BoxDecoration(
          gradient: AppColors.redGradient,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Color(0x554D0012),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: const Icon(Icons.search, color: Colors.white, size: 26),
      ),
    );
  }
}