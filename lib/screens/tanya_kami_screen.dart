import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../constants/app_colors.dart';

class TanyaKamiScreen extends StatefulWidget {
  const TanyaKamiScreen({super.key});

  @override
  State<TanyaKamiScreen> createState() => _TanyaKamiScreenState();
}

class _TanyaKamiScreenState extends State<TanyaKamiScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<Map<String, dynamic>> _messages = [];
  bool _isTyping = false;

  // ── Database jawaban bot ──
  final List<Map<String, dynamic>> _faqList = [
    {
      'keywords': ['halo', 'hai', 'hello', 'hi', 'selamat'],
      'jawaban': '👋 Halo! Selamat datang di Beauty Hub! Saya asisten virtual yang siap membantu kamu. Ada yang bisa saya bantu?',
    },
    {
      'keywords': ['booking', 'pesan', 'book', 'reservasi'],
      'jawaban': '📅 Untuk melakukan booking MUA, kamu bisa:\n1. Klik menu **Booking MUA** di Akses Cepat\n2. Pilih MUA favorit kamu\n3. Klik **Lihat Price List**\n4. Pilih layanan yang diinginkan\n5. Lanjut cek ketersediaan waktu\n\nMudah banget kan? 😊',
    },
    {
      'keywords': ['harga', 'biaya', 'price', 'tarif', 'bayar', 'berapa'],
      'jawaban': '💰 Harga layanan MUA di Beauty Hub bervariasi:\n• Tamu Undangan: Rp 1.000.000\n• Wisuda: Rp 1.000.000\n• Siraman: Rp 1.500.000\n• Akad Nikah: Rp 2.000.000\n• Resepsi: Rp 2.500.000\n\nHarga bisa berbeda tiap MUA. Cek Price List untuk info lengkap! 💄',
    },
    {
      'keywords': ['mua', 'makeup artist', 'artist', 'seniman'],
      'jawaban': '💄 Beauty Hub memiliki MUA profesional bersertifikat BNSP yang siap melayani kamu! Kamu bisa:\n• Lihat profil & portofolio MUA\n• Cek ketersediaan jadwal\n• Booking langsung dari aplikasi\n\nKetik "booking" untuk info cara booking! 😊',
    },
    {
      'keywords': ['bnsp', 'sertifikat', 'sertifikasi', 'certified'],
      'jawaban': '🏆 Sertifikasi BNSP adalah bukti kompetensi resmi dari Badan Nasional Sertifikasi Profesi Indonesia.\n\nMUA bersertifikat BNSP di Beauty Hub:\n✅ IAH SOPIYAH\n✅ SITI AMINAH\n\nMereka sudah teruji dan terpercaya! 🌟',
    },
    {
      'keywords': ['lokasi', 'dimana', 'tempat', 'alamat', 'maps', 'peta'],
      'jawaban': '📍 Beauty Hub melayani area Kota Indramayu dan sekitarnya.\n\nKamu bisa gunakan fitur Maps di halaman Home untuk:\n• Lihat lokasi MUA terdekat\n• Temukan MUA di area kamu\n\nKlik slide Maps di carousel Home ya! 🗺️',
    },
    {
      'keywords': ['promo', 'diskon', 'murah', 'hemat', 'offer'],
      'jawaban': '🎉 Ada banyak promo menarik di Beauty Hub!\n\nCek menu **Promo MUA** di Akses Cepat untuk:\n• Diskon hingga 30% untuk wedding\n• Promo wisuda spesial 25% off\n• Promo makeup karakter 20% off\n\nJangan sampai ketinggalan ya! 💝',
    },
    {
      'keywords': ['edukasi', 'belajar', 'kursus', 'kelas', 'tutorial'],
      'jawaban': '📚 Mau belajar makeup? Beauty Hub punya fitur Edukasi!\n\nTersedia berbagai kelas:\n🎨 Teknik Dasar Makeup - GRATIS\n👰 Makeup Pengantin Adat Sunda\n🎭 Makeup Karakter & Cosplay\n💎 Korean Glass Skin - GRATIS\n🌿 Natural Makeup - GRATIS\n\nKlik menu **Edukasi** di Akses Cepat! 🎓',
    },
    {
      'keywords': ['wedding', 'nikah', 'pengantin', 'pernikahan', 'bride'],
      'jawaban': '👰 Layanan Wedding Makeup di Beauty Hub:\n\n• **Akad Nikah** - Tampil sakral dan bersinar\n• **Resepsi** - Riasan mewah dan tahan lama\n• **Siraman** - Nuansa tradisional yang elegan\n• **Pre Wedding** - Foto kenangan yang indah\n\nSemua MUA kami berpengalaman untuk hari spesialmu! 💍',
    },
    {
      'keywords': ['wisuda', 'graduation', 'lulus', 'toga'],
      'jawaban': '🎓 Selamat atas wisudanya ya!\n\nLayanan Wisuda Makeup kami:\n✨ Riasan natural dan elegan\n✨ Tahan lama sepanjang acara\n✨ Cocok untuk foto wisuda\n✨ Harga mulai Rp 1.000.000\n\nCek menu Booking MUA untuk pesan sekarang! 📸',
    },
    {
      'keywords': ['kontak', 'hubungi', 'contact', 'telepon', 'phone', 'wa', 'whatsapp'],
      'jawaban': '📞 Untuk menghubungi kami:\n\n📱 WhatsApp: 0812-3456-7890\n📧 Email: beautyhub@gmail.com\n📍 Alamat: Jl. MUA No.1, Kota Indramayu\n\nKami siap membantu kamu! 😊',
    },
    {
      'keywords': ['jam', 'waktu', 'operasional', 'buka', 'tutup'],
      'jawaban': '🕐 Jam Operasional Beauty Hub:\n\n📅 Senin - Jumat: 08.00 - 20.00 WIB\n📅 Sabtu: 08.00 - 22.00 WIB\n📅 Minggu: 09.00 - 18.00 WIB\n\nDi luar jam operasional, silakan tinggalkan pesan dan kami akan balas segera! 😊',
    },
    {
      'keywords': ['bayar', 'pembayaran', 'transfer', 'tunai', 'cash', 'dp'],
      'jawaban': '💳 Metode Pembayaran Beauty Hub:\n\n💵 Tunai (Cash)\n🏦 Transfer Bank (BCA, Mandiri, BNI, BRI)\n📱 QRIS / E-wallet (GoPay, OVO, Dana)\n\nDP minimal 50% untuk konfirmasi booking. Pelunasan di hari H. 😊',
    },
    {
      'keywords': ['cancel', 'batal', 'reschedule', 'ubah', 'jadwal'],
      'jawaban': '⚠️ Kebijakan Pembatalan Beauty Hub:\n\n• Pembatalan H-7: Refund 100%\n• Pembatalan H-3: Refund 50%\n• Pembatalan H-1: Tidak ada refund\n• Reschedule gratis jika H-7 sebelum acara\n\nHubungi kami segera jika ada perubahan jadwal! 📞',
    },
    {
      'keywords': ['terima kasih', 'makasih', 'thanks', 'thank you'],
      'jawaban': '😊 Sama-sama! Senang bisa membantu kamu.\n\nJika ada pertanyaan lain, jangan ragu untuk bertanya ya! Beauty Hub selalu siap membantu kamu tampil cantik di hari spesial! 💄✨',
    },
    {
      'keywords': ['bye', 'dadah', 'sampai jumpa', 'selamat tinggal'],
      'jawaban': '👋 Sampai jumpa! Terima kasih sudah menggunakan Beauty Hub.\n\nSemoga harimu menyenangkan dan selalu tampil cantik! 💄✨',
    },
  ];

  // ── Cari jawaban berdasarkan keyword ──
  String _cariJawaban(String pesan) {
    final pesanLower = pesan.toLowerCase();

    for (final faq in _faqList) {
      final keywords = faq['keywords'] as List;
      for (final keyword in keywords) {
        if (pesanLower.contains(keyword as String)) {
          return faq['jawaban'] as String;
        }
      }
    }

    return '🤔 Maaf, saya belum memahami pertanyaan kamu.\n\nCoba tanyakan tentang:\n• Cara booking MUA\n• Harga layanan\n• Promo yang tersedia\n• Lokasi MUA\n• Jadwal operasional\n\nAtau hubungi kami langsung di WhatsApp 0812-3456-7890! 😊';
  }

  Future<void> _kirimPesan(String teks) async {
    if (teks.trim().isEmpty) return;
    _controller.clear();

    // Tambah pesan user
    setState(() {
      _messages.add({
        'teks': teks,
        'isUser': true,
        'waktu': _formatWaktu(),
      });
      _isTyping = true;
    });
    _scrollKeBawah();

    // Simulasi bot mengetik
    await Future.delayed(const Duration(milliseconds: 1200));

    // Tambah pesan bot
    final jawaban = _cariJawaban(teks);
    setState(() {
      _isTyping = false;
      _messages.add({
        'teks': jawaban,
        'isUser': false,
        'waktu': _formatWaktu(),
      });
    });
    _scrollKeBawah();
  }

  String _formatWaktu() {
    final now = DateTime.now();
    return '${now.hour.toString().padLeft(2, '0')}.${now.minute.toString().padLeft(2, '0')}';
  }

  void _scrollKeBawah() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void initState() {
    super.initState();
    // Pesan selamat datang
    Future.delayed(const Duration(milliseconds: 500), () {
      final user = FirebaseAuth.instance.currentUser;
      final nama = user?.displayName ?? 'Kak';
      setState(() {
        _messages.add({
          'teks': '👋 Halo $nama! Selamat datang di Beauty Hub Assistant!\n\nSaya siap membantu kamu seputar:\n• 📅 Booking MUA\n• 💰 Info harga\n• 🎉 Promo terkini\n• 📍 Lokasi MUA\n• 📚 Edukasi makeup\n\nSilakan ketik pertanyaanmu! 😊',
          'isUser': false,
          'waktu': _formatWaktu(),
        });
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          // ── Header ──
          Container(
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
                child: Row(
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
                    Container(
                      width: 42, height: 42,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: Colors.white.withValues(alpha: 0.4)),
                      ),
                      child: const Icon(Icons.support_agent,
                          color: Colors.white, size: 24),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Beauty Hub Assistant',
                              style: GoogleFonts.poppins(
                                  fontSize: 15, fontWeight: FontWeight.w700,
                                  color: Colors.white)),
                          Row(
                            children: [
                              Container(
                                width: 8, height: 8,
                                decoration: const BoxDecoration(
                                  color: Colors.greenAccent,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Text('Online',
                                  style: GoogleFonts.poppins(
                                      fontSize: 11,
                                      color: Colors.white70)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Tombol FAQ Cepat ──
          Container(
            height: 44,
            color: Colors.white,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 8),
              children: [
                '📅 Booking',
                '💰 Harga',
                '🎉 Promo',
                '📍 Lokasi',
                '📞 Kontak',
                '⏰ Jam Buka',
              ].map((label) => GestureDetector(
                onTap: () => _kirimPesan(label),
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    gradient: AppColors.redGradient,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(label,
                      style: GoogleFonts.poppins(
                          fontSize: 11, color: Colors.white,
                          fontWeight: FontWeight.w500)),
                ),
              )).toList(),
            ),
          ),

          // ── Chat Area ──
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (_isTyping && index == _messages.length) {
                  return _buildTypingIndicator();
                }
                final msg = _messages[index];
                return _buildBubble(msg);
              },
            ),
          ),

          // ── Input ──
          Container(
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
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: AppColors.divider),
                    ),
                    child: TextField(
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: 'Ketik pertanyaanmu...',
                        hintStyle: GoogleFonts.poppins(
                            fontSize: 13, color: AppColors.textHint),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                      ),
                      style: GoogleFonts.poppins(fontSize: 13),
                      onSubmitted: _kirimPesan,
                      textInputAction: TextInputAction.send,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => _kirimPesan(_controller.text),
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
          ),
        ],
      ),
    );
  }

  Widget _buildBubble(Map<String, dynamic> msg) {
    final isUser = msg['isUser'] as bool;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment:
            isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isUser) ...[
            Container(
              width: 32, height: 32,
              decoration: const BoxDecoration(
                gradient: AppColors.redGradient,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.support_agent,
                  color: Colors.white, size: 18),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Column(
              crossAxisAlignment: isUser
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    gradient: isUser ? AppColors.redGradient : null,
                    color: isUser ? null : Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(16),
                      topRight: const Radius.circular(16),
                      bottomLeft: Radius.circular(isUser ? 16 : 4),
                      bottomRight: Radius.circular(isUser ? 4 : 16),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                  child: Text(
                    msg['teks'] as String,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: isUser ? Colors.white : AppColors.textPrimary,
                      height: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(msg['waktu'] as String,
                    style: GoogleFonts.poppins(
                        fontSize: 10, color: AppColors.textHint)),
              ],
            ),
          ),
          if (isUser) const SizedBox(width: 8),
        ],
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 32, height: 32,
            decoration: const BoxDecoration(
              gradient: AppColors.redGradient,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.support_agent,
                color: Colors.white, size: 18),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 4,
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(3, (i) => _buildDot(i)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDot(int index) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 400 + (index * 150)),
      builder: (context, value, child) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: 8, height: 8,
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.3 + (0.7 * value)),
            shape: BoxShape.circle,
          ),
        );
      },
    );
  }
}