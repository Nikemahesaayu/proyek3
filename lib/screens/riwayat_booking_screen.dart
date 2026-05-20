import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class RiwayatBookingScreen extends StatelessWidget {
  const RiwayatBookingScreen({super.key});

  final List<Map<String, dynamic>> _riwayat = const [
    {
      'mua': 'IAH SOPIYAH',
      'muaImage': 'assets/images/MUA_1.jpg',
      'layanan': 'Wedding Makeup',
      'tanggal': '20 Februari 2026',
      'jam': '08.00 WIB',
      'status': 'Selesai',
      'harga': 'Rp 2.500.000',
    },
    {
      'mua': 'SITI AMINAH',
      'muaImage': 'assets/images/MUA_2.jpg',
      'layanan': 'Wisuda Makeup',
      'tanggal': '15 Maret 2026',
      'jam': '07.00 WIB',
      'status': 'Menunggu',
      'harga': 'Rp 800.000',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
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
                    Text('Riwayat Booking',
                        style: GoogleFonts.poppins(
                            fontSize: 18, fontWeight: FontWeight.w700,
                            color: Colors.white)),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: _riwayat.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.history,
                            size: 60, color: Colors.grey),
                        const SizedBox(height: 12),
                        Text('Belum ada riwayat booking',
                            style: GoogleFonts.poppins(
                                color: AppColors.textSecondary)),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _riwayat.length,
                    itemBuilder: (context, index) {
                      final item = _riwayat[index];
                      final isSelesai = item['status'] == 'Selesai';
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(30),
                                  child: Image.asset(
                                    item['muaImage'],
                                    width: 46, height: 46,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => Container(
                                      width: 46, height: 46,
                                      color: Colors.grey[200],
                                      child: const Icon(Icons.person),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(item['mua'],
                                          style: GoogleFonts.poppins(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w700)),
                                      Text(item['layanan'],
                                          style: GoogleFonts.poppins(
                                              fontSize: 11,
                                              color: AppColors.textSecondary)),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: isSelesai
                                        ? Colors.green.shade50
                                        : Colors.orange.shade50,
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: isSelesai
                                          ? Colors.green
                                          : Colors.orange,
                                    ),
                                  ),
                                  child: Text(item['status'],
                                      style: GoogleFonts.poppins(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          color: isSelesai
                                              ? Colors.green
                                              : Colors.orange)),
                                ),
                              ],
                            ),
                            const Divider(height: 20),
                            Row(
                              children: [
                                const Icon(Icons.calendar_today,
                                    size: 13, color: AppColors.primary),
                                const SizedBox(width: 6),
                                Text(
                                    '${item['tanggal']} • ${item['jam']}',
                                    style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        color: AppColors.textSecondary)),
                                const Spacer(),
                                Text(item['harga'],
                                    style: GoogleFonts.poppins(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.primary)),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}