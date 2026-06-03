import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class FormBookingScreen extends StatefulWidget {
  final Map<String, dynamic> mua;
  final Map<String, dynamic> layanan;

  const FormBookingScreen({
    super.key,
    required this.mua,
    required this.layanan,
  });

  @override
  State<FormBookingScreen> createState() => _FormBookingScreenState();
}

class _FormBookingScreenState extends State<FormBookingScreen> {
  final _namaController = TextEditingController();
  final _teleponController = TextEditingController();
  final _alamatController = TextEditingController();
  final _catatanController = TextEditingController();

  DateTime? _tanggalDipilih;
  TimeOfDay? _jamDipilih;
  String _metodeBayar = 'Transfer Bank';
  bool _isLoading = false;

  final List<String> _metodePembayaran = [
    'Transfer Bank',
    'QRIS',
    'GoPay',
    'OVO',
    'Dana',
    'Tunai (Cash)',
  ];

  String _formatHarga(int harga) {
    return 'Rp ${harga.toString().replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (m) => '${m[1]}.',
        )}';
  }

  String _formatTanggal(DateTime dt) {
    const bulan = [
      '', 'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
      'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
    ];
    return '${dt.day} ${bulan[dt.month]} ${dt.year}';
  }

  Future<void> _pilihTanggal() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              surface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) setState(() => _tanggalDipilih = picked);
  }

  Future<void> _pilihJam() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 8, minute: 0),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) setState(() => _jamDipilih = picked);
  }

  Future<void> _konfirmasiBooking() async {

  if (_namaController.text.trim().isEmpty) {
    _showError('Nama lengkap harus diisi!');
    return;
  }

  if (_teleponController.text.trim().isEmpty) {
    _showError('Nomor telepon harus diisi!');
    return;
  }

  if (_alamatController.text.trim().isEmpty) {
    _showError('Alamat acara harus diisi!');
    return;
  }

  if (_tanggalDipilih == null) {
    _showError('Tanggal acara harus dipilih!');
    return;
  }

  if (_jamDipilih == null) {
  _showError('Jam acara harus dipilih!');
  return;
}

  setState(() => _isLoading = true);

  try {

    final response = await http.post(

      Uri.parse(
        'http://192.168.50.20:8000/api/mobile/booking',
      ),

      headers: {
        'Content-Type': 'application/json',
      },

      body: jsonEncode({

  'mua_id': widget.mua['id'],

  'service_id': widget.layanan['id'],

  'booking_date':
      DateTime.now().toString().split(' ')[0],

  'event_date':
      _tanggalDipilih!.toString().split(' ')[0],

  'time_slot':
      '${_jamDipilih!.hour.toString().padLeft(2,'0')}:'
      '${_jamDipilih!.minute.toString().padLeft(2,'0')}',

  'location_address':
      _alamatController.text,

  'location_notes':
      '',

  'price':
      widget.layanan['harga'],

  'notes':
      _catatanController.text,
}),
    );

    if (response.statusCode == 200 ||
        response.statusCode == 201) {

      _showSukses();

    } else {

      _showError(
        'Booking gagal: ${response.body}',
      );
    }

  } catch (e) {

    _showError(
      'Tidak bisa terhubung ke server Laravel',
    );

  }

  setState(() => _isLoading = false);
}

  void _showError(String pesan) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(pesan, style: GoogleFonts.poppins()),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _showSukses() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80, height: 80,
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_circle,
                  color: Colors.green, size: 50),
            ),
            const SizedBox(height: 16),
            Text('Booking Berhasil!',
                style: GoogleFonts.poppins(
                    fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text(
              'Booking kamu dengan ${widget.mua['name']} telah berhasil dikirim!\n\nMUA akan menghubungi kamu dalam 1x24 jam untuk konfirmasi.',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                  fontSize: 12, color: AppColors.textSecondary,
                  height: 1.6),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _rowInfo('MUA', widget.mua['name'] as String),
                  _rowInfo('Layanan', widget.layanan['nama'] as String),
                  _rowInfo('Tanggal',
                      _formatTanggal(_tanggalDipilih!)),
                  _rowInfo('Jam',
                      '${_jamDipilih!.hour.toString().padLeft(2,'0')}.${_jamDipilih!.minute.toString().padLeft(2,'0')} WIB'),
                  _rowInfo('Total',
                      _formatHarga(widget.layanan['harga'] as int)),
                  _rowInfo('Pembayaran', _metodeBayar),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: AppColors.redGradient,
                borderRadius: BorderRadius.circular(30),
              ),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                ),
                child: Text('Kembali ke Home',
                    style: GoogleFonts.poppins(
                        fontSize: 14, color: Colors.white,
                        fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _rowInfo(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: GoogleFonts.poppins(
                  fontSize: 11, color: AppColors.textSecondary)),
          Text(value,
              style: GoogleFonts.poppins(
                  fontSize: 11, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _namaController.dispose();
    _teleponController.dispose();
    _alamatController.dispose();
    _catatanController.dispose();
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
                    Text('Form Booking',
                        style: GoogleFonts.poppins(
                            fontSize: 18, fontWeight: FontWeight.w700,
                            color: Colors.white)),
                  ],
                ),
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ── Info MUA & Layanan ──
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            widget.mua['image'] as String,
                            width: 60, height: 60, fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              width: 60, height: 60,
                              color: Colors.grey[200],
                              child: const Icon(Icons.person),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(widget.mua['name'] as String,
                                  style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700)),
                              Text(widget.layanan['nama'] as String,
                                  style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.w600)),
                              Text(
                                _formatHarga(
                                    widget.layanan['harga'] as int),
                                style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: AppColors.textSecondary),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            gradient: AppColors.redGradient,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            widget.layanan['kategori'] as String,
                            style: GoogleFonts.poppins(
                                fontSize: 10, color: Colors.white,
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ── Form Data Diri ──
                  _buildSectionHeader('📋 Data Diri'),
                  const SizedBox(height: 10),
                  _buildField(
                    label: 'Nama Lengkap',
                    hint: 'Masukkan nama lengkap kamu',
                    icon: Icons.person_outline,
                    controller: _namaController,
                  ),
                  const SizedBox(height: 12),
                  _buildField(
                    label: 'Nomor Telepon / WhatsApp',
                    hint: '08xx-xxxx-xxxx',
                    icon: Icons.phone_outlined,
                    controller: _teleponController,
                    type: TextInputType.phone,
                  ),
                  const SizedBox(height: 12),
                  _buildField(
                    label: 'Alamat Acara',
                    hint: 'Masukkan alamat lengkap acara',
                    icon: Icons.location_on_outlined,
                    controller: _alamatController,
                    maxLines: 2,
                  ),
                  const SizedBox(height: 16),

                  // ── Jadwal ──
                  _buildSectionHeader('📅 Jadwal Acara'),
                  const SizedBox(height: 10),

                  // Tanggal
                  GestureDetector(
                    onTap: _pilihTanggal,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.calendar_today,
                              color: AppColors.primary, size: 20),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              _tanggalDipilih != null
                                  ? _formatTanggal(_tanggalDipilih!)
                                  : 'Pilih tanggal acara',
                              style: GoogleFonts.poppins(
                                  fontSize: 13,
                                  color: _tanggalDipilih != null
                                      ? AppColors.textPrimary
                                      : AppColors.textHint),
                            ),
                          ),
                          const Icon(Icons.arrow_forward_ios,
                              size: 14, color: AppColors.textHint),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Jam
                  GestureDetector(
                    onTap: _pilihJam,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.access_time,
                              color: AppColors.primary, size: 20),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              _jamDipilih != null
                                  ? '${_jamDipilih!.hour.toString().padLeft(2, '0')}.${_jamDipilih!.minute.toString().padLeft(2, '0')} WIB'
                                  : 'Pilih jam mulai',
                              style: GoogleFonts.poppins(
                                  fontSize: 13,
                                  color: _jamDipilih != null
                                      ? AppColors.textPrimary
                                      : AppColors.textHint),
                            ),
                          ),
                          const Icon(Icons.arrow_forward_ios,
                              size: 14, color: AppColors.textHint),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ── Metode Pembayaran ──
                  _buildSectionHeader('💳 Metode Pembayaran'),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8, runSpacing: 8,
                    children: _metodePembayaran.map((metode) {
                      final isSelected = _metodeBayar == metode;
                      return GestureDetector(
                        onTap: () =>
                            setState(() => _metodeBayar = metode),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            gradient: isSelected
                                ? AppColors.redGradient
                                : null,
                            color: isSelected ? null : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isSelected
                                  ? Colors.transparent
                                  : AppColors.divider,
                            ),
                          ),
                          child: Text(metode,
                              style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: isSelected
                                      ? Colors.white
                                      : AppColors.textSecondary)),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),

                  // ── Catatan ──
                  _buildSectionHeader('📝 Catatan Tambahan'),
                  const SizedBox(height: 10),
                  _buildField(
                    label: '',
                    hint: 'Contoh: Tema pernikahan adat Jawa, kulit sensitif, dll.',
                    icon: Icons.note_outlined,
                    controller: _catatanController,
                    maxLines: 3,
                  ),
                  const SizedBox(height: 16),

                  // ── Ringkasan ──
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Ringkasan Pembayaran',
                            style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w700)),
                        const SizedBox(height: 10),
                        const Divider(),
                        _rowSummary('Layanan',
                            widget.layanan['nama'] as String),
                        _rowSummary('Harga Layanan',
                            _formatHarga(widget.layanan['harga'] as int)),
                        _rowSummary('DP (50%)',
                            _formatHarga(
                                (widget.layanan['harga'] as int) ~/ 2)),
                        const Divider(),
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Total',
                                style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700)),
                            ShaderMask(
                              shaderCallback: (bounds) =>
                                  AppColors.redGradient
                                      .createShader(bounds),
                              child: Text(
                                _formatHarga(
                                    widget.layanan['harga'] as int),
                                style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // ── Tombol Konfirmasi ──
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: AppColors.redGradient,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _konfirmasiBooking,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        padding:
                            const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                      ),
                      child: _isLoading
                          ? const CircularProgressIndicator(
                              color: Colors.white, strokeWidth: 2)
                          : Text('KONFIRMASI BOOKING',
                              style: GoogleFonts.poppins(
                                  fontSize: 15, color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1)),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: Text(
                      '* MUA akan menghubungi kamu untuk konfirmasi',
                      style: GoogleFonts.poppins(
                          fontSize: 11, color: AppColors.textHint),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(title,
        style: GoogleFonts.poppins(
            fontSize: 14, fontWeight: FontWeight.w700,
            color: AppColors.textPrimary));
  }

  Widget _buildField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    TextInputType type = TextInputType.text,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty) ...[
          Text(label,
              style: GoogleFonts.poppins(
                  fontSize: 12, fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary)),
          const SizedBox(height: 6),
        ],
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.divider),
          ),
          child: TextField(
            controller: controller,
            keyboardType: type,
            maxLines: maxLines,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: GoogleFonts.poppins(
                  fontSize: 13, color: AppColors.textHint),
              prefixIcon: Icon(icon,
                  color: AppColors.primary, size: 20),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 12),
            ),
            style: GoogleFonts.poppins(fontSize: 13),
          ),
        ),
      ],
    );
  }

  Widget _rowSummary(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: GoogleFonts.poppins(
                  fontSize: 12, color: AppColors.textSecondary)),
          Text(value,
              style: GoogleFonts.poppins(
                  fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}