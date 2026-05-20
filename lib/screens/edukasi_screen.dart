import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class EdukasiScreen extends StatefulWidget {
  const EdukasiScreen({super.key});

  @override
  State<EdukasiScreen> createState() => _EdukasiScreenState();
}

class _EdukasiScreenState extends State<EdukasiScreen> {
  String _selectedKategori = 'Semua';

  final List<String> _kategoriList = [
    'Semua', 'Pemula', 'Wedding', 'Karakter', 'Korean Look', 'Natural'
  ];

  final List<Map<String, dynamic>> _edukasiList = [
    {
      'judul': 'Teknik Dasar Make Up untuk Pemula',
      'instruktur': 'IAH SOPIYAH',
      'image': 'assets/images/MUA_1.jpg',
      'thumbnail': 'assets/images/MAKEUP_RESEPSI.jpg',
      'kategori': 'Pemula',
      'durasi': '2 Jam 30 Menit',
      'level': 'Pemula',
      'rating': 4.9,
      'siswa': 1200,
      'harga': 'Gratis',
      'desc': 'Pelajari teknik dasar make up dari nol. Cocok untuk kamu yang baru memulai dunia kecantikan.',
      'materi': ['Persiapan Kulit', 'Teknik Foundation', 'Eye Make Up', 'Lip Color', 'Setting Make Up'],
    },
    {
      'judul': 'Make Up Pengantin Adat Sunda',
      'instruktur': 'SITI AMINAH',
      'image': 'assets/images/MUA_2.jpg',
      'thumbnail': 'assets/images/MAKEUP_WISUDA.jpg',
      'kategori': 'Wedding',
      'durasi': '4 Jam',
      'level': 'Menengah',
      'rating': 5.0,
      'siswa': 850,
      'harga': 'Rp 150.000',
      'desc': 'Kuasai teknik rias pengantin adat Sunda yang elegan dan memukau untuk hari istimewa.',
      'materi': ['Sejarah Rias Sunda', 'Teknik Paes', 'Rias Mata Tradisional', 'Sanggul Sunda', 'Finishing'],
    },
    {
      'judul': 'Teknik Make Up Karakter & Cosplay',
      'instruktur': 'MIFTA HANI',
      'image': 'assets/images/MUA_3.jpg',
      'thumbnail': 'assets/images/MAKEUP_KARAKTER.png',
      'kategori': 'Karakter',
      'durasi': '3 Jam',
      'level': 'Lanjutan',
      'rating': 4.8,
      'siswa': 620,
      'harga': 'Rp 200.000',
      'desc': 'Pelajari teknik make up karakter untuk cosplay, film, dan pertunjukan.',
      'materi': ['Body Painting', 'SFX Make Up', 'Prostetik Dasar', 'Karakter Fantasi', 'Finishing Karakter'],
    },
    {
      'judul': 'Korean Glass Skin Make Up',
      'instruktur': 'DEWI MUA',
      'image': 'assets/images/MUA_5.jpg',
      'thumbnail': 'assets/images/MAKEUP_RESEPSI.jpg',
      'kategori': 'Korean Look',
      'durasi': '1 Jam 30 Menit',
      'level': 'Pemula',
      'rating': 4.7,
      'siswa': 2100,
      'harga': 'Gratis',
      'desc': 'Pelajari teknik make up ala Korea yang sedang viral dengan tampilan glowing natural.',
      'materi': ['Skincare Base', 'Glass Skin Foundation', 'Gradient Lip', 'Puppy Eyes', 'Dewy Finish'],
    },
    {
      'judul': 'Natural Make Up untuk Sehari-hari',
      'instruktur': 'RINA BEAUTY',
      'image': 'assets/images/MUA_7.jpg',
      'thumbnail': 'assets/images/MAKEUP_WISUDA.jpg',
      'kategori': 'Natural',
      'durasi': '1 Jam',
      'level': 'Pemula',
      'rating': 4.9,
      'siswa': 3200,
      'harga': 'Gratis',
      'desc': 'Tampil cantik natural setiap hari dengan teknik make up minimalis yang mudah dipelajari.',
      'materi': ['BB Cream', 'Natural Brows', 'Simple Eye Look', 'Nude Lip', 'Setting Spray'],
    },
  ];

  List<Map<String, dynamic>> get _filtered {
    if (_selectedKategori == 'Semua') return _edukasiList;
    return _edukasiList
        .where((e) => e['kategori'] == _selectedKategori)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          _buildHeader(context),
          _buildFilter(),
          Expanded(
            child: _filtered.isEmpty
                ? Center(
                    child: Text('Tidak ada konten untuk kategori ini',
                        style: GoogleFonts.poppins(
                            color: AppColors.textSecondary)))
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filtered.length,
                    itemBuilder: (context, index) =>
                        _buildEdukasiCard(_filtered[index]),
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
                  Text('Edukasi Make Up',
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
                      child: Text('Cari materi edukasi..',
                          style: GoogleFonts.poppins(
                              color: AppColors.textHint, fontSize: 13)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              // Stats
              Row(
                children: [
                  _buildStat('5+', 'Kelas'),
                  const SizedBox(width: 24),
                  _buildStat('10+', 'Instruktur'),
                  const SizedBox(width: 24),
                  _buildStat('7K+', 'Pelajar'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStat(String value, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value,
            style: GoogleFonts.poppins(
                fontSize: 18, fontWeight: FontWeight.w700,
                color: Colors.white)),
        Text(label,
            style: GoogleFonts.poppins(
                fontSize: 11, color: Colors.white70)),
      ],
    );
  }

  // ── FILTER ──
  Widget _buildFilter() {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: _kategoriList.length,
        itemBuilder: (context, index) {
          final k = _kategoriList[index];
          final isSelected = _selectedKategori == k;
          return GestureDetector(
            onTap: () => setState(() => _selectedKategori = k),
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                gradient: isSelected ? AppColors.redGradient : null,
                color: isSelected ? null : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected
                      ? Colors.transparent
                      : AppColors.divider,
                ),
              ),
              child: Text(k,
                  style: GoogleFonts.poppins(
                      fontSize: 12, fontWeight: FontWeight.w600,
                      color: isSelected
                          ? Colors.white
                          : AppColors.textSecondary)),
            ),
          );
        },
      ),
    );
  }

  // ── EDUKASI CARD ──
  Widget _buildEdukasiCard(Map<String, dynamic> edukasi) {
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
          // ── Thumbnail ──
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16)),
                child: Image.asset(
                  edukasi['thumbnail'] as String,
                  width: double.infinity,
                  height: 150, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 150, color: Colors.grey[200],
                    child: const Icon(Icons.play_circle,
                        size: 60, color: Colors.grey),
                  ),
                ),
              ),
              // Play button
              Positioned.fill(
                child: Center(
                  child: Container(
                    width: 48, height: 48,
                    decoration: BoxDecoration(
                      gradient: AppColors.redGradient,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.3),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: const Icon(Icons.play_arrow,
                        color: Colors.white, size: 28),
                  ),
                ),
              ),
              // Badge level
              Positioned(
                top: 12, left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    gradient: AppColors.redGradient,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(edukasi['level'] as String,
                      style: GoogleFonts.poppins(
                          fontSize: 10, color: Colors.white,
                          fontWeight: FontWeight.w600)),
                ),
              ),
              // Badge harga
              Positioned(
                top: 12, right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: edukasi['harga'] == 'Gratis'
                        ? Colors.green
                        : const Color(0xFFFFD700),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(edukasi['harga'] as String,
                      style: GoogleFonts.poppins(
                          fontSize: 10, fontWeight: FontWeight.w700,
                          color: edukasi['harga'] == 'Gratis'
                              ? Colors.white
                              : Colors.black87)),
                ),
              ),
              // Durasi
              Positioned(
                bottom: 12, right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(children: [
                    const Icon(Icons.access_time,
                        color: Colors.white, size: 11),
                    const SizedBox(width: 4),
                    Text(edukasi['durasi'] as String,
                        style: GoogleFonts.poppins(
                            fontSize: 10, color: Colors.white)),
                  ]),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Judul ──
                Text(edukasi['judul'] as String,
                    style: GoogleFonts.poppins(
                        fontSize: 14, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),

                // ── Instruktur ──
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        edukasi['image'] as String,
                        width: 32, height: 32, fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          width: 32, height: 32,
                          color: Colors.grey[200],
                          child: const Icon(Icons.person, size: 18),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(edukasi['instruktur'] as String,
                        style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600)),
                  ],
                ),
                const SizedBox(height: 8),

                // ── Deskripsi ──
                Text(edukasi['desc'] as String,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                        height: 1.4)),
                const SizedBox(height: 10),

                // ── Materi ──
                Text('Yang akan dipelajari:',
                    style: GoogleFonts.poppins(
                        fontSize: 12, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6, runSpacing: 6,
                  children: (edukasi['materi'] as List).map((m) =>
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: AppColors.primary.withValues(alpha: 0.3)),
                      ),
                      child: Text(m as String,
                          style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: AppColors.primary,
                              fontWeight: FontWeight.w500)),
                    ),
                  ).toList(),
                ),
                const SizedBox(height: 12),

                // ── Rating & Siswa ──
                Row(
                  children: [
                    const Icon(Icons.star, size: 14, color: Colors.amber),
                    const SizedBox(width: 4),
                    Text('${edukasi['rating']}',
                        style: GoogleFonts.poppins(
                            fontSize: 12, fontWeight: FontWeight.w700)),
                    const SizedBox(width: 8),
                    Text('• ${edukasi['siswa']} pelajar',
                        style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: AppColors.textSecondary)),
                  ],
                ),
                const SizedBox(height: 12),

                // ── Tombol ──
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: AppColors.redGradient,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                    ),
                    child: Text(
                      edukasi['harga'] == 'Gratis'
                          ? 'Mulai Belajar Gratis'
                          : 'Daftar Sekarang',
                      style: GoogleFonts.poppins(
                          fontSize: 13, color: Colors.white,
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}