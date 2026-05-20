import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class AllMakeupScreen extends StatelessWidget {
  const AllMakeupScreen({super.key});

  final List<Map<String, dynamic>> _makeupList = const [
    {
      'judul': 'Make Up Karakter',
      'kategori': 'Karakter',
      'image': 'assets/images/MAKEUP_KARAKTER.png',
      'desc': 'Ubah penampilanmu jadi karakter favorit dengan rias detail, kreatif, dan penuh totalitas.',
    },
    {
      'judul': 'Make Up Wedding',
      'kategori': 'Wedding',
      'image': 'assets/images/MAKEUP_RESEPSI.jpg',
      'desc': 'Rias pengantin dari akad hingga resepsi, tetap flawless sepanjang acara.',
    },
    {
      'judul': 'Make Up Wisuda',
      'kategori': 'Wisuda',
      'image': 'assets/images/MAKEUP_WISUDA.jpg',
      'desc': 'Tampil memukau di hari wisudamu dengan riasan elegan dan tahan lama.',
    },
    {
      'judul': 'Make Up Natural',
      'kategori': 'Natural',
      'image': 'assets/images/MUA_4.jpg',
      'desc': 'Tampil cantik natural setiap hari dengan riasan minimalis.',
    },
    {
      'judul': 'Korean Glass Skin',
      'kategori': 'Korean Look',
      'image': 'assets/images/MUA_8.jpg',
      'desc': 'Tampilan glowing ala Korea dengan teknik glass skin yang memukau.',
    },
    {
      'judul': 'Make Up Resepsi',
      'kategori': 'Wedding',
      'image': 'assets/images/MUA_9.jpg',
      'desc': 'Rias pengantin resepsi yang elegan dan tahan lama.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.85,
              ),
              itemCount: _makeupList.length,
              itemBuilder: (context, index) =>
                  _buildMakeupCard(_makeupList[index]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.redGradientLR,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 36, height: 36,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.arrow_back,
                          color: Colors.white, size: 20),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text('Semua Make Up',
                      style: GoogleFonts.poppins(
                          fontSize: 18, fontWeight: FontWeight.w700,
                          color: Colors.white)),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 14),
                    const Icon(Icons.search,
                        color: AppColors.textHint, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text('Cari make up..',
                          style: GoogleFonts.poppins(
                              color: AppColors.textHint, fontSize: 13)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMakeupCard(Map<String, dynamic> item) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 6, offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(14)),
                child: Image.asset(
                  item['image'] as String,
                  width: double.infinity,
                  height: 130, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 130, color: Colors.grey[200],
                    child: const Icon(Icons.image, size: 40),
                  ),
                ),
              ),
              Positioned(
                top: 8, left: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    gradient: AppColors.redGradient,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(item['kategori'] as String,
                      style: GoogleFonts.poppins(
                          fontSize: 9, color: Colors.white,
                          fontWeight: FontWeight.w600)),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item['judul'] as String,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                        fontSize: 12, fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(item['desc'] as String,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                        fontSize: 10,
                        color: AppColors.textSecondary,
                        height: 1.3)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}