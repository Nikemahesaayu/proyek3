import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

// ── DATA POSTINGAN ──
class PostDatabase {
  static List<Map<String, dynamic>> posts = [
    {
      'id': 1,
      'mua': 'ASEP WIJAYI',
      'muaImage': 'assets/images/MUA_3.jpg',
      'location': 'KOTA INDRAMAYU',
      'image': 'assets/images/MUA_8.jpg',
      'judul': 'Latina Makeup',
      'harga': 'RP. 1.000.000',
      'tanggal': '20/02/2026 21.00',
      'desc': 'Latina Makeup look dengan sentuhan glam yang bold dan elegan. Fokus pada mata yang tajam, bulu mata lentik, serta contour yang tegas membuat tampilan terlihat lebih fierce dan confident.',
      'likes': 100,
      'isLiked': false,
      'komentar': [
        {
          'nama': 'Puan Maharani',
          'waktu': '15 hari yang lalu',
          'rating': 5,
          'isi': 'Makeupnya benar-benar bagus dan tahan lama! waktu akad aku sempat menangis haru sampai bulu mata copot satu 😅 Tapi hasil makeupnya tetap flawless. Suami bahkan masih bilang aku tetap cantik.',
        },
        {
          'nama': 'Sari Dewi',
          'waktu': '10 hari yang lalu',
          'rating': 5,
          'isi': 'Hasilnya cantik banget! Sesuai ekspektasi.',
        },
      ],
    },
    {
      'id': 2,
      'mua': 'IAH SOPIYAH',
      'muaImage': 'assets/images/MUA_1.jpg',
      'location': 'KOTA INDRAMAYU',
      'image': 'assets/images/MUA_4.jpg',
      'judul': 'Wedding Makeup',
      'harga': 'RP. 2.500.000',
      'tanggal': '20/02/2026 21.00',
      'desc': 'Wedding Makeup dengan tampilan elegan dan tahan lama. Cocok untuk hari spesialmu.',
      'likes': 100,
      'isLiked': false,
      'komentar': [
        {
          'nama': 'Rina Kartika',
          'waktu': '5 hari yang lalu',
          'rating': 5,
          'isi': 'MUA terbaik! Sangat profesional dan hasilnya luar biasa.',
        },
      ],
    },
    {
      'id': 3,
      'mua': 'ASEP WIJAYI',
      'muaImage': 'assets/images/MUA_3.jpg',
      'location': 'KOTA INDRAMAYU',
      'image': 'assets/images/MAKEUP_WISUDA.jpg',
      'judul': 'Wisuda Makeup',
      'harga': 'RP. 800.000',
      'tanggal': '18/02/2026 10.00',
      'desc': 'Tampil memukau di hari wisuda dengan riasan elegan dan natural.',
      'likes': 85,
      'isLiked': false,
      'komentar': [],
    },
    {
      'id': 4,
      'mua': 'SITI AMINAH',
      'muaImage': 'assets/images/MUA_2.jpg',
      'location': 'KOTA INDRAMAYU',
      'image': 'assets/images/MAKEUP_KARAKTER.png',
      'judul': 'Karakter Makeup',
      'harga': 'RP. 500.000',
      'tanggal': '15/02/2026 14.00',
      'desc': 'Karakter makeup yang unik dan kreatif untuk berbagai acara.',
      'likes': 75,
      'isLiked': false,
      'komentar': [],
    },
  ];
}

// ══════════════════════════════════════════
// EKSPOR SCREEN (Feed)
// ══════════════════════════════════════════
class EksporScreen extends StatefulWidget {
  const EksporScreen({super.key});

  @override
  State<EksporScreen> createState() => _EksporScreenState();
}

class _EksporScreenState extends State<EksporScreen> {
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
                    const Icon(Icons.search,
                        size: 16, color: AppColors.textHint),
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
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: PostDatabase.posts.length,
        itemBuilder: (context, index) {
          final post = PostDatabase.posts[index];
          return _buildPostCard(post, index);
        },
      ),
    );
  }

  Widget _buildPostCard(Map<String, dynamic> post, int index) {
    return GestureDetector(
      onTap: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailPostScreen(post: post, postIndex: index),
          ),
        );
        setState(() {});
      },
      child: Container(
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
            // ── Header MUA ──
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      post['muaImage'] as String,
                      width: 42, height: 42, fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 42, height: 42, color: Colors.grey[200],
                        child: const Icon(Icons.person, size: 24),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(post['mua'] as String,
                            style: GoogleFonts.poppins(
                                fontSize: 13, fontWeight: FontWeight.w700)),
                        Row(children: [
                          const Icon(Icons.location_on,
                              size: 11, color: AppColors.primary),
                          Text(post['location'] as String,
                              style: GoogleFonts.poppins(
                                  fontSize: 10,
                                  color: AppColors.textSecondary)),
                        ]),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      gradient: AppColors.redGradient,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('Lihat Profil',
                        style: GoogleFonts.poppins(
                            fontSize: 11, color: Colors.white,
                            fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),

            // ── Foto ──
            ClipRRect(
              borderRadius: BorderRadius.zero,
              child: Image.asset(
                post['image'] as String,
                width: double.infinity,
                height: 250, fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 250, color: Colors.grey[200],
                  child: const Icon(Icons.image, size: 60),
                ),
              ),
            ),

            // ── Info ──
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(post['judul'] as String,
                          style: GoogleFonts.poppins(
                              fontSize: 14, fontWeight: FontWeight.w700,
                              color: AppColors.primary)),
                      Row(children: [
                        // Like
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              PostDatabase.posts[PostDatabase.posts.indexOf(post)]['isLiked'] =
                                  !post['isLiked'];
                              PostDatabase.posts[PostDatabase.posts.indexOf(post)]['likes'] +=
                                  post['isLiked'] ? 1 : -1;
                            });
                          },
                          child: Icon(
                            post['isLiked']
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: post['isLiked']
                                ? Colors.red
                                : AppColors.textSecondary,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text('${post['likes']}',
                            style: GoogleFonts.poppins(fontSize: 12)),
                        const SizedBox(width: 12),
                        const Icon(Icons.chat_bubble_outline,
                            size: 20, color: AppColors.textSecondary),
                        const SizedBox(width: 12),
                        const Icon(Icons.share,
                            size: 20, color: AppColors.textSecondary),
                      ]),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(post['tanggal'] as String,
                      style: GoogleFonts.poppins(
                          fontSize: 11, color: AppColors.textHint)),
                  const SizedBox(height: 4),
                  Text('Tampil percaya diri',
                      style: GoogleFonts.poppins(
                          fontSize: 12, color: AppColors.textSecondary)),
                  const SizedBox(height: 2),
                  Text('Selengpnya..',
                      style: GoogleFonts.poppins(
                          fontSize: 12, color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════
// DETAIL POST SCREEN
// ══════════════════════════════════════════
class DetailPostScreen extends StatefulWidget {
  final Map<String, dynamic> post;
  final int postIndex;

  const DetailPostScreen({
    super.key,
    required this.post,
    required this.postIndex,
  });

  @override
  State<DetailPostScreen> createState() => _DetailPostScreenState();
}

class _DetailPostScreenState extends State<DetailPostScreen> {
  final TextEditingController _komentarController = TextEditingController();
  int _userRating = 5;

  @override
  void dispose() {
    _komentarController.dispose();
    super.dispose();
  }

  void _kirimKomentar() {
    if (_komentarController.text.trim().isEmpty) return;
    setState(() {
      PostDatabase.posts[widget.postIndex]['komentar'].add({
        'nama': 'Anda',
        'waktu': 'Baru saja',
        'rating': _userRating,
        'isi': _komentarController.text.trim(),
      });
      _komentarController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final post = PostDatabase.posts[widget.postIndex];
    final komentar = post['komentar'] as List;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('DETAIL',
            style: GoogleFonts.poppins(
                fontSize: 16, fontWeight: FontWeight.w700,
                color: AppColors.primary)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0.5,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              gradient: AppColors.redGradient,
              borderRadius: BorderRadius.circular(20),
            ),
            child: IconButton(
              icon: const Icon(Icons.share, color: Colors.white, size: 18),
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Foto Besar ──
                  Image.asset(
                    post['image'] as String,
                    width: double.infinity,
                    height: 320, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 320, color: Colors.grey[200],
                      child: const Icon(Icons.image, size: 60),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ── Judul & Like ──
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(post['judul'] as String,
                                    style: GoogleFonts.poppins(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700)),
                                ShaderMask(
                                  shaderCallback: (bounds) =>
                                      AppColors.redGradient.createShader(bounds),
                                  child: Text(post['harga'] as String,
                                      style: GoogleFonts.poppins(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white)),
                                ),
                              ],
                            ),
                            Row(children: [
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    PostDatabase.posts[widget.postIndex]['isLiked'] =
                                        !post['isLiked'];
                                    PostDatabase.posts[widget.postIndex]['likes'] +=
                                        post['isLiked'] ? 1 : -1;
                                  });
                                },
                                child: Icon(
                                  post['isLiked']
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: post['isLiked']
                                      ? Colors.red
                                      : AppColors.textSecondary,
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text('${post['likes']}',
                                  style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600)),
                            ]),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // ── Deskripsi ──
                        Center(
                          child: Text(post['judul'] as String,
                              style: GoogleFonts.poppins(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700)),
                        ),
                        const SizedBox(height: 8),
                        Center(
                          child: Text(post['desc'] as String,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                  fontSize: 13,
                                  color: AppColors.textSecondary,
                                  height: 1.6)),
                        ),
                        const SizedBox(height: 20),

                        // ── Tombol Booking ──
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
                        const SizedBox(height: 20),

                        // ── Komentar Header ──
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Komentar',
                                style: GoogleFonts.poppins(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700)),
                            const Icon(Icons.arrow_forward_ios,
                                size: 14, color: AppColors.textHint),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // ── List Komentar ──
                        ...komentar.map((k) => _buildKomentarItem(k)),

                        if (komentar.isEmpty)
                          Center(
                            child: Text('Belum ada komentar. Jadilah yang pertama!',
                                style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: AppColors.textHint)),
                          ),

                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Input Komentar ──
          _buildInputKomentar(),
        ],
      ),
    );
  }

  Widget _buildKomentarItem(Map<dynamic, dynamic> k) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person,
                size: 24, color: Colors.grey),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(k['nama'] as String,
                        style: GoogleFonts.poppins(
                            fontSize: 13, fontWeight: FontWeight.w700)),
                    Text(k['waktu'] as String,
                        style: GoogleFonts.poppins(
                            fontSize: 10, color: AppColors.textHint)),
                  ],
                ),
                const SizedBox(height: 4),
                Row(children: [
                  ...List.generate(k['rating'] as int,
                      (_) => const Icon(Icons.star,
                          size: 13, color: Colors.amber)),
                  const SizedBox(width: 4),
                  Text('${k['rating']}',
                      style: GoogleFonts.poppins(
                          fontSize: 12, fontWeight: FontWeight.w700)),
                ]),
                const SizedBox(height: 4),
                Text(k['isi'] as String,
                    style: GoogleFonts.poppins(
                        fontSize: 12, color: AppColors.textSecondary,
                        height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputKomentar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8, offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Rating bintang
          Row(
            children: [
              Text('Rating: ',
                  style: GoogleFonts.poppins(
                      fontSize: 12, fontWeight: FontWeight.w600)),
              ...List.generate(5, (i) => GestureDetector(
                onTap: () => setState(() => _userRating = i + 1),
                child: Icon(
                  i < _userRating ? Icons.star : Icons.star_border,
                  size: 20,
                  color: Colors.amber,
                ),
              )),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: TextField(
                    controller: _komentarController,
                    decoration: InputDecoration(
                      hintText: 'Tulis komentar...',
                      hintStyle: GoogleFonts.poppins(
                          fontSize: 13, color: AppColors.textHint),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                    ),
                    style: GoogleFonts.poppins(fontSize: 13),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: _kirimKomentar,
                child: Container(
                  width: 44, height: 44,
                  decoration: const BoxDecoration(
                    gradient: AppColors.redGradient,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.send,
                      color: Colors.white, size: 20),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}