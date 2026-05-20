import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class PromoScreen extends StatefulWidget {
  const PromoScreen({super.key});

  @override
  State<PromoScreen> createState() => _PromoScreenState();
}

class _PromoScreenState extends State<PromoScreen> {
  String _selectedFilter = 'Semua';

  final List<String> _filters = ['Semua', 'Wedding', 'Wisuda', 'Karakter', 'Photoshoot'];

  final List<Map<String, dynamic>> _promoList = [
    {
      'mua': 'IAH SOPIYAH',
      'location': 'Kota Indramayu',
      'image': 'assets/images/MUA_1.jpg',
      'promoImage': 'assets/images/MAKEUP_RESEPSI.jpg',
      'judul': 'Promo Wedding Package',
      'desc': 'Dapatkan diskon 30% untuk paket rias pengantin lengkap termasuk akad dan resepsi.',
      'hargaAsli': 'Rp 2.500.000',
      'hargaPromo': 'Rp 1.750.000',
      'diskon': '30%',
      'validHingga': '31 Mei 2025',
      'kategori': 'Wedding',
      'rating': 5.0,
    },
    {
      'mua': 'SITI AMINAH',
      'location': 'Kota Indramayu',
      'image': 'assets/images/MUA_2.jpg',
      'promoImage': 'assets/images/MAKEUP_WISUDA.jpg',
      'judul': 'Promo Wisuda Spesial',
      'desc': 'Tampil memukau di hari wisuda dengan diskon 25% untuk paket rias wisuda.',
      'hargaAsli': 'Rp 800.000',
      'hargaPromo': 'Rp 600.000',
      'diskon': '25%',
      'validHingga': '30 Juni 2025',
      'kategori': 'Wisuda',
      'rating': 5.0,
    },
    {
      'mua': 'MIFTA HANI',
      'location': 'Kota Indramayu',
      'image': 'assets/images/MUA_3.jpg',
      'promoImage': 'assets/images/MAKEUP_KARAKTER.png',
      'judul': 'Promo Make Up Karakter',
      'desc': 'Spesial diskon 20% untuk make up karakter dan cosplay.',
      'hargaAsli': 'Rp 500.000',
      'hargaPromo': 'Rp 400.000',
      'diskon': '20%',
      'validHingga': '15 Juni 2025',
      'kategori': 'Karakter',
      'rating': 4.0,
    },
    {
      'mua': 'DEWI MUA',
      'location': 'Kota Indramayu',
      'image': 'assets/images/MUA_5.jpg',
      'promoImage': 'assets/images/MAKEUP_RESEPSI.jpg',
      'judul': 'Promo Photoshoot Package',
      'desc': 'Paket rias photoshoot profesional dengan diskon 15%.',
      'hargaAsli': 'Rp 600.000',
      'hargaPromo': 'Rp 510.000',
      'diskon': '15%',
      'validHingga': '20 Juni 2025',
      'kategori': 'Photoshoot',
      'rating': 4.0,
    },
  ];

  List<Map<String, dynamic>> get _filteredPromo {
    if (_selectedFilter == 'Semua') return _promoList;
    return _promoList
        .where((p) => p['kategori'] == _selectedFilter)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          // ── Header ──
          _buildHeader(context),
          // ── Filter ──
          _buildFilter(),
          // ── List Promo ──
          Expanded(
            child: _filteredPromo.isEmpty
                ? Center(
                    child: Text('Tidak ada promo untuk kategori ini',
                        style: GoogleFonts.poppins(
                            color: AppColors.textSecondary)))
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filteredPromo.length,
                    itemBuilder: (context, index) =>
                        _buildPromoCard(_filteredPromo[index]),
                  ),
          ),
        ],
      ),
    );
  }

  // ── HEADER ──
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
                  Text('Promo MUA',
                      style: GoogleFonts.poppins(
                          fontSize: 18, fontWeight: FontWeight.w700,
                          color: Colors.white)),
                ],
              ),
              const SizedBox(height: 16),
              // Search bar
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
                      child: Text('Cari promo make up..',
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

  // ── FILTER ──
  Widget _buildFilter() {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: _filters.length,
        itemBuilder: (context, index) {
          final filter = _filters[index];
          final isSelected = _selectedFilter == filter;
          return GestureDetector(
            onTap: () => setState(() => _selectedFilter = filter),
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                gradient: isSelected ? AppColors.redGradient : null,
                color: isSelected ? null : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected
                      ? Colors.transparent
                      : AppColors.divider,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 4,
                  ),
                ],
              ),
              child: Text(filter,
                  style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isSelected
                          ? Colors.white
                          : AppColors.textSecondary)),
            ),
          );
        },
      ),
    );
  }

  // ── PROMO CARD ──
  Widget _buildPromoCard(Map<String, dynamic> promo) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8, offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Foto Promo ──
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16)),
                child: Image.asset(
                  promo['promoImage'] as String,
                  width: double.infinity,
                  height: 160, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 160, color: Colors.grey[200],
                    child: const Icon(Icons.image, size: 60),
                  ),
                ),
              ),
              // Badge diskon
              Positioned(
                top: 12, right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    gradient: AppColors.redGradient,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text('DISKON ${promo['diskon']}',
                      style: GoogleFonts.poppins(
                          fontSize: 12, color: Colors.white,
                          fontWeight: FontWeight.w700)),
                ),
              ),
              // Valid hingga
              Positioned(
                bottom: 12, left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.access_time,
                          color: Colors.white, size: 12),
                      const SizedBox(width: 4),
                      Text('Valid hingga ${promo['validHingga']}',
                          style: GoogleFonts.poppins(
                              fontSize: 10, color: Colors.white)),
                    ],
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Info MUA ──
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        promo['image'] as String,
                        width: 36, height: 36, fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          width: 36, height: 36,
                          color: Colors.grey[200],
                          child: const Icon(Icons.person, size: 20),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(promo['mua'] as String,
                            style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w700)),
                        Row(children: [
                          const Icon(Icons.location_on,
                              size: 11, color: AppColors.primary),
                          Text(promo['location'] as String,
                              style: GoogleFonts.poppins(
                                  fontSize: 10,
                                  color: AppColors.textSecondary)),
                        ]),
                      ],
                    ),
                    const Spacer(),
                    Row(
                      children: List.generate(
                        (promo['rating'] as double).toInt(),
                        (_) => const Icon(Icons.star,
                            size: 13, color: Colors.amber),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // ── Judul Promo ──
                Text(promo['judul'] as String,
                    style: GoogleFonts.poppins(
                        fontSize: 14, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(promo['desc'] as String,
                    style: GoogleFonts.poppins(
                        fontSize: 12, color: AppColors.textSecondary,
                        height: 1.4)),
                const SizedBox(height: 12),

                // ── Harga ──
                Row(
                  children: [
                    Text(promo['hargaAsli'] as String,
                        style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: AppColors.textHint,
                            decoration: TextDecoration.lineThrough)),
                    const SizedBox(width: 8),
                    ShaderMask(
                      shaderCallback: (bounds) =>
                          AppColors.redGradient.createShader(bounds),
                      child: Text(promo['hargaPromo'] as String,
                          style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.white)),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // ── Tombol ──
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(
                              color: AppColors.primary),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                        ),
                        child: Text('Lihat Detail',
                            style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600)),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: AppColors.redGradient,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30)),
                          ),
                          child: Text('Booking',
                              style: GoogleFonts.poppins(
                                  fontSize: 12, color: Colors.white,
                                  fontWeight: FontWeight.w600)),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}