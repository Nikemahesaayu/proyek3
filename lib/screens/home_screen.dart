import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import '../constants/app_colors.dart';
import 'all_mua_screen.dart';
import 'booking_screen.dart';
import 'promo_screen.dart';
import 'edukasi_screen.dart';
import 'all_makeup_screen.dart';
import 'register_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _carouselIndex = 0;
  final PageController _pageController = PageController();
  LatLng _currentLocation = const LatLng(-6.9175, 107.6191);
  final MapController _mapController = MapController();

  final List<Map<String, dynamic>> _quickAccess = [
    {'icon': 'assets/icons/booking.png',    'label': 'Booking\nMUA'},
    {'icon': 'assets/icons/promo.png',      'label': 'Promo\nMUA'},
    {'icon': 'assets/icons/edukasi.png',    'label': 'Edukasi'},
    {'icon': 'assets/icons/tanya_kami.png', 'label': 'Tanya Kami'},
  ];

  final List<Map<String, dynamic>> _muaList = [
    {'name': 'IAH SOPIYAH',  'location': 'Kota Indramayu', 'rating': 5, 'image': 'assets/images/MUA_1.jpg',  'lat': -6.3275, 'lng': 108.3242},
    {'name': 'SITI AMINAH',  'location': 'Kota Indramayu', 'rating': 5, 'image': 'assets/images/MUA_2.jpg',  'lat': -6.3300, 'lng': 108.3200},
    {'name': 'SITI SUSANTI', 'location': 'Kota Indramayu', 'rating': 5, 'image': 'assets/images/MUA_4.jpg',  'lat': -6.3250, 'lng': 108.3280},
    {'name': 'DEWI MUA',     'location': 'Kota Indramayu', 'rating': 4, 'image': 'assets/images/MUA_5.jpg',  'lat': -6.3310, 'lng': 108.3150},
    {'name': 'RINA BEAUTY',  'location': 'Kota Indramayu', 'rating': 4, 'image': 'assets/images/MUA_7.jpg',  'lat': -6.3260, 'lng': 108.3300},
  ];

  final List<Map<String, dynamic>> _makeupList = [
    {
      'title': 'Make Up Karakter',
      'image': 'assets/images/MAKEUP_KARAKTER.png',
      'desc': 'Ubah penampilanmu jadi karakter favorit dengan rias detail, kreatif, dan penuh totalitas yang bikin penampilan makin standout.',
    },
    {
      'title': 'Make Up Wedding',
      'image': 'assets/images/MAKEUP_RESEPSI.jpg',
      'desc': 'Rias pengantin dari akad hingga resepsi, tetap flawless sepanjang acara.',
    },
    {
      'title': 'Make Up Wisuda',
      'image': 'assets/images/MAKEUP_WISUDA.jpg',
      'desc': 'Tampil memukau di hari wisudamu dengan riasan elegan dan tahan lama.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
    Timer.periodic(const Duration(seconds: 4), (timer) {
      if (!mounted) { timer.cancel(); return; }
      int next = (_carouselIndex + 1) % 3;
      _pageController.animateToPage(next,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut);
    });
  }

  Future<void> _getCurrentLocation() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always) {
        Position position = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
        );
        setState(() {
          _currentLocation = LatLng(position.latitude, position.longitude);
        });
        _mapController.move(_currentLocation, 13.0);
      }
    } catch (e) {
      debugPrint('Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          _buildFixedHeader(),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Akses Cepat',
                            style: GoogleFonts.poppins(
                                fontSize: 15, fontWeight: FontWeight.w700,
                                color: const Color(0xFF1A1A1A))),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(20)),
                          child: Text('View All',
                              style: GoogleFonts.poppins(
                                  fontSize: 11, color: Colors.white,
                                  fontWeight: FontWeight.w500)),
                        ),
                      ],
                    ),
                  ),
                  _buildAksesCepat(),
                  const SizedBox(height: 16),
                  _buildCarousel(),
                  const SizedBox(height: 8),
                  _buildCarouselIndicator(),
                  const SizedBox(height: 8),
                  _buildSectionTitle('Layanan MUA'),
                  _buildMuaHorizontalList(),
                  const SizedBox(height: 8),
                  _buildSectionTitle('Make Up'),
                  _buildMakeupList(),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── FIXED HEADER ──
  Widget _buildFixedHeader() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF4D0012), Color(0xFFCF4C4C)],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Row(
                children: [
                  Container(
                    width: 44, height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: Colors.white.withValues(alpha: 0.5), width: 1.5),
                    ),
                    child: const Icon(Icons.person_outline,
                        color: Colors.white, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('si imut',
                            style: GoogleFonts.poppins(
                                fontSize: 15, fontWeight: FontWeight.w600,
                                color: Colors.white)),
                        Text('Selaamt datang si imut',
                            style: GoogleFonts.poppins(
                                fontSize: 11, color: Colors.white70)),
                      ],
                    ),
                  ),
                  // ── ICON GRID DENGAN DROPDOWN ──
                  Builder(
                    builder: (BuildContext btnContext) {
                      return GestureDetector(
                        onTap: () async {
                          final RenderBox button = btnContext.findRenderObject() as RenderBox;
                          final RenderBox overlay = Overlay.of(btnContext).context.findRenderObject() as RenderBox;
                          final RelativeRect position = RelativeRect.fromRect(
                            Rect.fromPoints(
                              button.localToGlobal(
                                  button.size.bottomRight(Offset.zero) - const Offset(180, 0),
                                  ancestor: overlay),
                              button.localToGlobal(
                                  button.size.bottomRight(Offset.zero),
                                  ancestor: overlay),
                            ),
                            Offset.zero & overlay.size,
                          );

                          final value = await showMenu<String>(
                            context: btnContext,
                            position: position,
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)),
                            items: [
                              PopupMenuItem(
                                value: 'profil',
                                child: Row(children: [
                                  Container(
                                    width: 36, height: 36,
                                    decoration: const BoxDecoration(
                                      gradient: AppColors.redGradient,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(Icons.person_outline,
                                        color: Colors.white, size: 18),
                                  ),
                                  const SizedBox(width: 12),
                                  Text('Profil Saya',
                                      style: GoogleFonts.poppins(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500)),
                                ]),
                              ),
                              const PopupMenuDivider(),
                              PopupMenuItem(
                                value: 'pengaturan',
                                child: Row(children: [
                                  Container(
                                    width: 36, height: 36,
                                    decoration: const BoxDecoration(
                                      gradient: AppColors.redGradient,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(Icons.settings_outlined,
                                        color: Colors.white, size: 18),
                                  ),
                                  const SizedBox(width: 12),
                                  Text('Pengaturan',
                                      style: GoogleFonts.poppins(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500)),
                                ]),
                              ),
                              const PopupMenuDivider(),
                              PopupMenuItem(
                                value: 'tentang',
                                child: Row(children: [
                                  Container(
                                    width: 36, height: 36,
                                    decoration: const BoxDecoration(
                                      gradient: AppColors.redGradient,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(Icons.info_outline,
                                        color: Colors.white, size: 18),
                                  ),
                                  const SizedBox(width: 12),
                                  Text('Tentang Aplikasi',
                                      style: GoogleFonts.poppins(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500)),
                                ]),
                              ),
                              const PopupMenuDivider(),
                              PopupMenuItem(
                                value: 'keluar',
                                child: Row(children: [
                                  Container(
                                    width: 36, height: 36,
                                    decoration: BoxDecoration(
                                      color: Colors.red.shade50,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(Icons.logout,
                                        color: Colors.red.shade400, size: 18),
                                  ),
                                  const SizedBox(width: 12),
                                  Text('Keluar',
                                      style: GoogleFonts.poppins(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.red)),
                                ]),
                              ),
                            ],
                          );

                          if (!btnContext.mounted) return;
                          if (value == 'keluar') {
                            Navigator.pushAndRemoveUntil(
                              btnContext,
                              MaterialPageRoute(
                                  builder: (_) => const RegisterScreen()),
                              (route) => false,
                            );
                          }
                        },
                        child: Container(
                          width: 40, height: 40,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.grid_view_rounded,
                              color: Colors.white, size: 22),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 30),
              child: Container(
                height: 46,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 8, offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 14),
                    const Icon(Icons.search, color: AppColors.textHint, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text('Cari impian make up mu disini..',
                          style: GoogleFonts.poppins(
                              color: AppColors.textHint, fontSize: 13)),
                    ),
                    Container(
                      margin: const EdgeInsets.all(4),
                      width: 38, height: 38,
                      decoration: BoxDecoration(
                          gradient: AppColors.redGradient,
                          borderRadius: BorderRadius.circular(30)),
                      child: const Icon(Icons.camera_alt_outlined,
                          color: Colors.white, size: 18),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── AKSES CEPAT ──
  Widget _buildAksesCepat() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 10, offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: _quickAccess.map((item) {
            return GestureDetector(
              onTap: () {
                if (item['label'] == 'Booking\nMUA') {
                  Navigator.push(context, MaterialPageRoute(
                    builder: (_) => const BookingScreen(),
                  ));
                } else if (item['label'] == 'Promo\nMUA') {
                  Navigator.push(context, MaterialPageRoute(
                    builder: (_) => const PromoScreen(),
                  ));
                } else if (item['label'] == 'Edukasi') {
                  Navigator.push(context, MaterialPageRoute(
                    builder: (_) => const EdukasiScreen(),
                  ));
                }
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 58, height: 58,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFF4D0012), Color(0xFFCF4C4C)],
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Image.asset(
                      item['icon'] as String,
                      color: Colors.white,
                      errorBuilder: (_, __, ___) => const Icon(
                          Icons.image, color: Colors.white, size: 26),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(item['label'] as String,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                          fontSize: 11, fontWeight: FontWeight.w500,
                          color: const Color(0xFF1A1A1A), height: 1.3)),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  // ── CAROUSEL ──
  Widget _buildCarousel() {
    return SizedBox(
      height: 190,
      child: PageView(
        controller: _pageController,
        physics: const BouncingScrollPhysics(),
        onPageChanged: (index) => setState(() => _carouselIndex = index),
        children: [
          _buildMapSlide(),
          _buildImageSlide(title: 'Sertifikat MUA BNSP', image: 'assets/images/sertif_bnsp.jpg'),
          _buildImageSlide(title: 'Promo MUA', image: 'assets/images/promo.jpg'),
        ],
      ),
    );
  }

  Widget _buildMapSlide() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 8, offset: const Offset(0, 2)),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              FlutterMap(
                mapController: _mapController,
                options: MapOptions(
                  initialCenter: _currentLocation,
                  initialZoom: 12,
                ),
                children: [
                  TileLayer(
                    urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.example.beauty_hub',
                  ),
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: _currentLocation,
                        width: 36, height: 36,
                        child: const Icon(Icons.my_location,
                            color: Colors.blue, size: 30),
                      ),
                      ..._muaList.map((mua) => Marker(
                        point: LatLng(mua['lat'] as double, mua['lng'] as double),
                        width: 36, height: 36,
                        child: GestureDetector(
                          onTap: () => showModalBottomSheet(
                            context: context,
                            shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(20))),
                            builder: (_) => _buildMuaBottomSheet(mua),
                          ),
                          child: Container(
                            decoration: const BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle),
                            child: ClipOval(
                              child: Image.asset(mua['image'] as String,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) =>
                                      const Icon(Icons.person, color: Colors.white)),
                            ),
                          ),
                        ),
                      )),
                    ],
                  ),
                ],
              ),
              Positioned(
                left: 16, bottom: 16, right: 80,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Cari MUA di Lokasi Saya',
                        style: GoogleFonts.poppins(
                            fontSize: 13, fontWeight: FontWeight.w700,
                            color: Colors.white)),
                    const SizedBox(height: 6),
                    GestureDetector(
                      onTap: _getCurrentLocation,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(20)),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('Pencarian Sekarang',
                                style: GoogleFonts.poppins(
                                    fontSize: 10, color: Colors.white,
                                    fontWeight: FontWeight.w500)),
                            const SizedBox(width: 4),
                            const Icon(Icons.arrow_forward,
                                color: Colors.white, size: 10),
                          ],
                        ),
                      ),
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

  Widget _buildImageSlide({required String title, required String image}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.grey[300],
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 8, offset: const Offset(0, 2)),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(image, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: Colors.grey[300],
                    child: const Icon(Icons.image, size: 60, color: Colors.grey),
                  )),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerRight,
                    end: Alignment.centerLeft,
                    colors: [Colors.transparent,
                      Colors.black.withValues(alpha: 0.55)],
                  ),
                ),
              ),
              Positioned(
                left: 16, bottom: 16, right: 80,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(title,
                        style: GoogleFonts.poppins(
                            fontSize: 13, fontWeight: FontWeight.w700,
                            color: Colors.white)),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(20)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Pencarian Sekarang',
                              style: GoogleFonts.poppins(
                                  fontSize: 10, color: Colors.white,
                                  fontWeight: FontWeight.w500)),
                          const SizedBox(width: 4),
                          const Icon(Icons.arrow_forward,
                              color: Colors.white, size: 10),
                        ],
                      ),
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

  // ── CAROUSEL INDICATOR ──
  Widget _buildCarouselIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: _carouselIndex == index ? 20 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: _carouselIndex == index
                ? AppColors.primary
                : AppColors.primary.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }

  // ── SECTION TITLE ──
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: GoogleFonts.poppins(
                  fontSize: 15, fontWeight: FontWeight.w700,
                  color: const Color(0xFF1A1A1A))),
          GestureDetector(
            onTap: () {
              if (title == 'Layanan MUA') {
                Navigator.push(context, MaterialPageRoute(
                  builder: (_) => AllMuaScreen(muaList: _muaList),
                ));
              } else if (title == 'Make Up') {
                Navigator.push(context, MaterialPageRoute(
                  builder: (_) => const AllMakeupScreen(),
                ));
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(20)),
              child: Text('View All',
                  style: GoogleFonts.poppins(
                      fontSize: 11, color: Colors.white,
                      fontWeight: FontWeight.w500)),
            ),
          ),
        ],
      ),
    );
  }

  // ── MUA HORIZONTAL LIST ──
  Widget _buildMuaHorizontalList() {
    return SizedBox(
      height: 200,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _muaList.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final mua = _muaList[index];
          return Container(
            width: 150,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 6, offset: const Offset(0, 2)),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(14)),
                  child: Image.asset(
                    mua['image'] as String,
                    width: 150, height: 110, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 150, height: 110, color: Colors.grey[200],
                      child: const Icon(Icons.person, size: 40),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(mua['name'] as String,
                          maxLines: 1, overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                              fontSize: 11, fontWeight: FontWeight.w700)),
                      Row(children: [
                        const Icon(Icons.location_on,
                            size: 11, color: AppColors.primary),
                        const SizedBox(width: 2),
                        Expanded(
                          child: Text(mua['location'] as String,
                              maxLines: 1, overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.poppins(
                                  fontSize: 10,
                                  color: AppColors.textSecondary)),
                        ),
                      ]),
                      Row(
                        children: List.generate(mua['rating'] as int,
                            (_) => const Icon(Icons.star,
                                size: 12, color: Colors.amber)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ── MAKE UP LIST ──
  Widget _buildMakeupList() {
    return SizedBox(
      height: 220,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _makeupList.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final item = _makeupList[index];
          return Container(
            width: 160,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 6, offset: const Offset(0, 2)),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(14)),
                  child: Image.asset(
                    item['image'] as String,
                    width: 160, height: 120, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 160, height: 120, color: Colors.grey[200],
                      child: const Icon(Icons.image, size: 40),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item['title'] as String,
                          style: GoogleFonts.poppins(
                              fontSize: 12, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text(item['desc'] as String,
                          maxLines: 3, overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: AppColors.textSecondary,
                              height: 1.4)),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ── MUA BOTTOM SHEET ──
  Widget _buildMuaBottomSheet(Map<String, dynamic> mua) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              mua['image'] as String,
              width: 70, height: 70, fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 70, height: 70, color: Colors.grey[200],
                child: const Icon(Icons.person, size: 40),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(mua['name'] as String,
                    style: GoogleFonts.poppins(
                        fontSize: 15, fontWeight: FontWeight.w700)),
                Row(children: [
                  const Icon(Icons.location_on,
                      size: 13, color: AppColors.primary),
                  const SizedBox(width: 2),
                  Text(mua['location'] as String,
                      style: GoogleFonts.poppins(
                          fontSize: 11, color: AppColors.textSecondary)),
                ]),
                Row(
                  children: List.generate(mua['rating'] as int,
                      (_) => const Icon(Icons.star,
                          size: 14, color: Colors.amber)),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            child: Text('Lihat',
                style: GoogleFonts.poppins(
                    fontSize: 12, color: Colors.white)),
          ),
        ],
      ),
    );
  }
}