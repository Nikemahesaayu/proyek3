import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

// ── Simulasi Database MUA ──
class MuaDatabase {
  static List<Map<String, dynamic>> muaList = [
    {
      'name': 'IAH SOPIYAH',
      'location': 'KOTA INDRAMAYU',
      'image': 'assets/images/MUA_1.jpg',
      'bio': 'Iah Sopiah adalah seorang Makeup Artist (MUA) yang memiliki passion besar di dunia kecantikan dan tata rias.',
      'rating': 5.0,
      'ulasan': 10,
      'bnsp': true,
      'portfolio': [
        {'image': 'assets/images/MUA_4.jpg',           'kategori': 'MAKEUP', 'judul': 'WEDDING',     'desc': 'Rias pengantin Adat Sunda Siger'},
        {'image': 'assets/images/MUA_5.jpg',           'kategori': 'MAKEUP', 'judul': 'KOREAN LOOK', 'desc': 'Rias pengantin'},
        {'image': 'assets/images/MUA_7.jpg',           'kategori': 'MAKEUP', 'judul': 'BARBIE LOCK', 'desc': 'Rias pengantin'},
      ],
    },
    {
      'name': 'SITI AMINAH',
      'location': 'KOTA INDRAMAYU',
      'image': 'assets/images/MUA_2.jpg',
      'bio': 'Siti Aminah adalah Makeup Artist (MUA) dari Kota Indramayu yang memiliki passion besar di dunia kecantikan dan tata rias.',
      'rating': 5.0,
      'ulasan': 10,
      'bnsp': true,
      'portfolio': [
        {'image': 'assets/images/MUA_8.jpg',           'kategori': 'MAKEUP', 'judul': 'BASIC',    'desc': 'Rias pengantin Adat Sunda Siger'},
        {'image': 'assets/images/MUA_9.jpg',           'kategori': 'MAKEUP', 'judul': 'ARABIAN',  'desc': 'Rias pengantin'},
        {'image': 'assets/images/MUA_10.jpg',          'kategori': 'MAKEUP', 'judul': 'LATINA',   'desc': 'Rias pengantin'},
      ],
    },
    {
      'name': 'MIFTA HANI',
      'location': 'KOTA INDRAMAYU',
      'image': 'assets/images/MUA_3.jpg',
      'bio': 'Mifta Hani adalah Makeup Artist (MUA) dari Kota Indramayu yang memiliki passion besar di dunia kecantikan dan tata rias.',
      'rating': 5.0,
      'ulasan': 10,
      'bnsp': false,
      'portfolio': [
        {'image': 'assets/images/MAKEUP_KARAKTER.png', 'kategori': 'MAKEUP', 'judul': 'ACARA FORMAL', 'desc': 'Rias pengantin Adat Sunda Siger'},
        {'image': 'assets/images/MAKEUP_RESEPSI.jpg',  'kategori': 'MAKEUP', 'judul': 'PHOTOSHOOT',   'desc': 'Rias pengantin'},
        {'image': 'assets/images/MAKEUP_WISUDA.jpg',   'kategori': 'MAKEUP', 'judul': 'NATURAL',      'desc': 'Rias pengantin'},
      ],
    },
  ];
}

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Expanded(
              child: Container(
                height: 38,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.divider),
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 10),
                    const Icon(Icons.search, size: 16, color: AppColors.textHint),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text('Cari impian make up mu disini..',
                          style: GoogleFonts.poppins(
                              fontSize: 11, color: AppColors.textHint)),
                    ),
                    Container(
                      margin: const EdgeInsets.all(4),
                      width: 28, height: 28,
                      decoration: BoxDecoration(
                          gradient: AppColors.redGradient,
                          borderRadius: BorderRadius.circular(20)),
                      child: const Icon(Icons.camera_alt_outlined,
                          color: Colors.white, size: 14),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text('Cari',
                style: GoogleFonts.poppins(
                    fontSize: 13, color: AppColors.primary,
                    fontWeight: FontWeight.w600)),
          ],
        ),
        backgroundColor: Colors.white,
        elevation: 0.5,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Booking MUA',
              style: GoogleFonts.poppins(
                  fontSize: 18, fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary)),
          const SizedBox(height: 16),
          // Tampilkan semua MUA dari database
          ...MuaDatabase.muaList.map((mua) => _buildMuaCard(context, mua)),
        ],
      ),
    );
  }

  Widget _buildMuaCard(BuildContext context, Map<String, dynamic> mua) {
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
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header MUA ──
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.asset(
                    mua['image'] as String,
                    width: 56, height: 56, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 56, height: 56, color: Colors.grey[200],
                      child: const Icon(Icons.person, size: 32),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(mua['name'] as String,
                          style: GoogleFonts.poppins(
                              fontSize: 14, fontWeight: FontWeight.w700)),
                      Row(children: [
                        const Icon(Icons.location_on,
                            size: 12, color: AppColors.primary),
                        const SizedBox(width: 2),
                        Text(mua['location'] as String,
                            style: GoogleFonts.poppins(
                                fontSize: 11,
                                color: AppColors.textSecondary)),
                      ]),
                    ],
                  ),
                ),
                // Badge BNSP
                if (mua['bnsp'] == true)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFD700),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('Sertifikat BNSP',
                        style: GoogleFonts.poppins(
                            fontSize: 10, fontWeight: FontWeight.w600,
                            color: Colors.black87)),
                  ),
              ],
            ),
            const SizedBox(height: 12),

            // ── Bio ──
            RichText(
              text: TextSpan(
                style: GoogleFonts.poppins(
                    fontSize: 12, color: AppColors.textSecondary,
                    height: 1.5),
                children: [
                  TextSpan(text: mua['bio'] as String),
                  TextSpan(
                    text: ' Bio Selengkapnya',
                    style: GoogleFonts.poppins(
                        fontSize: 12, color: AppColors.primary,
                        fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // ── Portfolio Header ──
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Portofolio',
                    style: GoogleFonts.poppins(
                        fontSize: 14, fontWeight: FontWeight.w700)),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    gradient: AppColors.redGradient,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text('Kunjungi',
                      style: GoogleFonts.poppins(
                          fontSize: 11, color: Colors.white,
                          fontWeight: FontWeight.w500)),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // ── Portfolio Grid ──
            Row(
              children: (mua['portfolio'] as List).map<Widget>((p) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            p['image'] as String,
                            height: 85, width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              height: 85, color: Colors.grey[200],
                              child: const Icon(Icons.image, size: 30),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(p['kategori'] as String,
                            style: GoogleFonts.poppins(
                                fontSize: 8, color: AppColors.textHint,
                                fontWeight: FontWeight.w500)),
                        Text(p['judul'] as String,
                            style: GoogleFonts.poppins(
                                fontSize: 10,
                                fontWeight: FontWeight.w700)),
                        Text(p['desc'] as String,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.poppins(
                                fontSize: 8,
                                color: AppColors.textSecondary)),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),

            // ── Ulasan ──
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${mua['ulasan']} Ulasan',
                    style: GoogleFonts.poppins(
                        fontSize: 13, fontWeight: FontWeight.w700)),
                Row(children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.divider),
                    ),
                    child: Text('Semua Ulasan',
                        style: GoogleFonts.poppins(
                            fontSize: 10,
                            color: AppColors.textSecondary)),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    width: 32, height: 32,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F5F5),
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.divider),
                    ),
                    child: const Icon(Icons.favorite_border,
                        size: 16, color: AppColors.primary),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    width: 32, height: 32,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F5F5),
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.divider),
                    ),
                    child: const Icon(Icons.share,
                        size: 16, color: AppColors.primary),
                  ),
                ]),
              ],
            ),
            const SizedBox(height: 8),

            // ── Rating ──
            Row(children: [
              Text('Rating : ',
                  style: GoogleFonts.poppins(
                      fontSize: 12, fontWeight: FontWeight.w600)),
              ...List.generate(5, (_) =>
                  const Icon(Icons.star, size: 14, color: Colors.amber)),
              const SizedBox(width: 4),
              Text('${mua['rating']}',
                  style: GoogleFonts.poppins(
                      fontSize: 12, fontWeight: FontWeight.w700)),
            ]),
            const SizedBox(height: 16),

            // ── Tombol Booking ──
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: AppColors.redGradient,
                borderRadius: BorderRadius.circular(30),
              ),
              child: ElevatedButton(
                onPressed: () {
                  // Nanti disambung ke form booking
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                ),
                child: Text('BOOKING SEKARANG',
                    style: GoogleFonts.poppins(
                        fontSize: 14, color: Colors.white,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}