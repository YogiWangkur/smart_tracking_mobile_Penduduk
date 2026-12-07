import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import 'data_screen.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailResidentScreen extends StatelessWidget {
  final ResidentModel resident;

  const DetailResidentScreen({super.key, required this.resident});

  static const Color primaryTeal = Color(0xFF006853);
  static const Color textDark = Color(0xFF1E293B);
  static const Color textMuted = Color(0xFF64748B);
  static const Color bgLight = Color(0xFFF8FAFC);

  String _safeText(String? value, {String fallback = '-'}) {
    if (value == null || value.trim().isEmpty) return fallback;
    return value;
  }

  @override
  Widget build(BuildContext context) {
    final name = _safeText(resident.name, fallback: 'Penduduk');
    final nik = _safeText(resident.nik);
    final date = _safeText(resident.date);
    final location = _safeText(
      resident.location,
      fallback: 'Kecamatan Petang, Badung',
    );
    final pekerjaan = _safeText(resident.pekerjaan);
    final telepon = _safeText(resident.telepon);
    final penanggungJawab = _safeText(resident.penanggungJawab);
    final origin = _safeText(resident.origin, fallback: 'Banyuwangi, Jawa Timur');

    final initials = name.length >= 2
        ? name.substring(0, 2).toUpperCase()
        : name.toUpperCase();

    return Scaffold(
      backgroundColor: bgLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Back & Badge Status
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: textDark),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Detail Penduduk',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: textDark,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD1FAE5),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: const [
                        Icon(
                          Icons.check_circle,
                          color: Color(0xFF059669),
                          size: 14,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Verified',
                          style: TextStyle(
                            color: Color(0xFF059669),
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Card Utama Penduduk
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFF1F5F9)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.02),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: const Color(0xFFDDF3EE),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        initials,
                        style: const TextStyle(
                          color: primaryTeal,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: textDark,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'NIK $nik',
                            style: const TextStyle(
                              fontSize: 12,
                              color: textMuted,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(
                                Icons.calendar_today_rounded,
                                size: 12,
                                color: textMuted,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Tanggal registrasi  $date',
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: textMuted,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              const Text(
                'INFORMASI LENGKAP PENDATANG',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: primaryTeal,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 10),

              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFF1F5F9)),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _buildInfoItem(
                            Icons.location_on_outlined,
                            'Alamat Asal KTP',
                            origin,
                          ),
                        ),
                        Expanded(
                          child: _buildInfoItem(
                            Icons.home_outlined,
                            'Alamat Domisili Bali',
                            location,
                          ),
                        ),
                      ],
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 14),
                      child: Divider(color: Color(0xFFF1F5F9)),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: _buildInfoItem(
                            Icons.work_outline_rounded,
                            'Pekerjaan / Keperluan',
                            pekerjaan,
                          ),
                        ),
                        Expanded(
                          child: _buildInfoItem(
                            Icons.phone_outlined,
                            'Nomor Telepon / WA',
                            telepon,
                          ),
                        ),
                      ],
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 14),
                      child: Divider(color: Color(0xFFF1F5F9)),
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: _buildInfoItem(
                        Icons.person_outline_rounded,
                        'Penanggung Jawab',
                        penanggungJawab,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Status Check-Out Card
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFFEE2E2)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(
                          Icons.logout_rounded,
                          color: Color(0xFFDC2626),
                          size: 18,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Status Kepindahan / Check-Out',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: textDark,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Tandai penduduk ini jika sudah selesai masa tinggal atau pindah dari wilayah ini.',
                      style: TextStyle(fontSize: 11, color: textMuted),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          globalResidents.removeWhere(
                            (item) => item.nik == resident.nik,
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Penduduk berhasil di Check-Out.'),
                              backgroundColor: Colors.redAccent,
                            ),
                          );
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            '/data',
                            (route) => false,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFDC2626),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        icon: const Icon(Icons.exit_to_app_rounded, size: 16),
                        label: const Text(
                          'Proses Check-Out Penduduk',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // PRATINJAU PETA SATELIT INTERAKTIF
              _ResidentMapPreview(address: location),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildInfoItem(IconData icon, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 14, color: primaryTeal),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                color: textMuted,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Padding(
          padding: const EdgeInsets.only(left: 20.0),
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: textDark,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      height: 68,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFF1F5F9))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(context, 0, Icons.home_rounded, 'Beranda'),
          _navItem(context, 1, Icons.groups_outlined, 'Data'),
          _navItem(context, 2, Icons.camera_alt_outlined, 'Scan OCR'),
          _navItem(context, 3, Icons.person_outline_rounded, 'Profil'),
        ],
      ),
    );
  }

  Widget _navItem(
    BuildContext context,
    int index,
    IconData icon,
    String label,
  ) {
    final isSelected = index == 1;
    return GestureDetector(
      onTap: () {
        if (index == 0) Navigator.pushReplacementNamed(context, '/dashboard');
        if (index == 1) Navigator.pushReplacementNamed(context, '/data');
        if (index == 2) Navigator.pushReplacementNamed(context, '/scan_ocr');
        if (index == 3) Navigator.pushReplacementNamed(context, '/profil');
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFFDDF3EE) : Colors.transparent,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              icon,
              color: isSelected ? primaryTeal : textMuted,
              size: 20,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? primaryTeal : textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _ResidentMapPreview extends StatefulWidget {
  final String address;

  const _ResidentMapPreview({required this.address});

  @override
  State<_ResidentMapPreview> createState() => _ResidentMapPreviewState();
}

class _ResidentMapPreviewState extends State<_ResidentMapPreview> {
  static const _petangCenter = LatLng(-8.30, 115.21);
  static const double _west = 115.10;
  static const double _north = -8.17;
  static const double _east = 115.32;
  static const double _south = -8.43;

  late Future<LatLng?> _locationFuture;

  @override
  void initState() {
    super.initState();
    _locationFuture = _findLocation(widget.address);
  }

  @override
  void didUpdateWidget(covariant _ResidentMapPreview oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.address != widget.address) {
      _locationFuture = _findLocation(widget.address);
    }
  }

  LatLng? _knownLocation(String address) {
    final normalizedAddress = address.toLowerCase();
    if (normalizedAddress.contains('puskesmas') &&
        normalizedAddress.contains('petang')) {
      return const LatLng(-8.4005315, 115.217555);
    }

    final coordinates = RegExp(
      r'(-?\d{1,2}\.\d+)\s*[,;]\s*(-?\d{1,3}\.\d+)',
    ).firstMatch(address);
    if (coordinates == null) return null;

    final latitude = double.tryParse(coordinates.group(1) ?? '');
    final longitude = double.tryParse(coordinates.group(2) ?? '');
    if (latitude == null ||
        longitude == null ||
        latitude < -90 ||
        latitude > 90 ||
        longitude < -180 ||
        longitude > 180) {
      return null;
    }
    return LatLng(latitude, longitude);
  }

  Future<LatLng?> _findLocation(String address) async {
    if (address.trim().isEmpty) return null;

    final knownPoint = _knownLocation(address);
    if (knownPoint != null) return knownPoint;

    final normalized = address
        .replaceAll(
          RegExp(r'\b(?:jl\.?|jln\.?)\s*', caseSensitive: false),
          'Jalan ',
        )
        .replaceAll(
          RegExp(r'\b(?:kec\.?)\s*', caseSensitive: false),
          'Kecamatan ',
        )
        .replaceAll(
          RegExp(r'\b(?:kab\.?)\s*', caseSensitive: false),
          'Kabupaten ',
        );
    final withoutHouseNumber = normalized
        .replaceAll(
          RegExp(r'\b(?:no\.?|nomor)\s*[\w/-]+', caseSensitive: false),
          '',
        )
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    final queries = <String>{
      '$address, Kecamatan Petang, Kabupaten Badung, Bali, Indonesia',
      '$normalized, Kecamatan Petang, Kabupaten Badung, Bali, Indonesia',
      '$withoutHouseNumber, Kecamatan Petang, Kabupaten Badung, Bali, Indonesia',
    };

    for (final query in queries) {
      final uri = Uri.https('nominatim.openstreetmap.org', '/search', {
        'format': 'jsonv2',
        'q': query,
        'countrycodes': 'id',
        'viewbox': '$_west,$_north,$_east,$_south',
        'bounded': '1',
        'limit': '5',
      });
      final response = await http
          .get(
            uri,
            headers: const {
              'User-Agent': 'smart_tracking_mobile/1.0',
              'Accept-Language': 'id,en',
            },
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw StateError(
          'Pencarian lokasi gagal (HTTP ${response.statusCode}).',
        );
      }

      final decoded = jsonDecode(response.body);
      if (decoded is! List) {
        throw const FormatException('Respons pencarian lokasi tidak valid.');
      }
      for (final result in decoded) {
        if (result is! Map<String, dynamic>) continue;
        final latitude = double.tryParse(result['lat']?.toString() ?? '');
        final longitude = double.tryParse(result['lon']?.toString() ?? '');
        if (latitude == null || longitude == null) continue;
        if (latitude < _south ||
            latitude > _north ||
            longitude < _west ||
            longitude > _east) {
          continue;
        }
        return LatLng(latitude, longitude);
      }

      if (query != queries.last) {
        await Future<void>.delayed(const Duration(seconds: 1));
      }
    }

    return null;
  }

  Future<void> _openGoogleMaps(LatLng? point) async {
    final query = point == null
        ? Uri.encodeComponent(
            '${widget.address}, Kecamatan Petang, Kabupaten Badung, Bali',
          )
        : '${point.latitude},${point.longitude}';
    final url = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$query',
    );
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 190,
      width: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: FutureBuilder<LatLng?>(
          future: _locationFuture,
          builder: (context, snapshot) {
            final point = snapshot.data;
            final center = point ?? _petangCenter;
            final message = snapshot.hasError
                ? 'Lokasi gagal dicari: ${snapshot.error}'
                : snapshot.connectionState != ConnectionState.done
                ? 'Mencari lokasi...'
                : point == null
                ? 'Alamat tidak ditemukan di Kecamatan Petang'
                : null;
            final mapKey = point == null
                ? 'petang-center'
                : '${point.latitude.toStringAsFixed(6)},${point.longitude.toStringAsFixed(6)}';

            return Stack(
              fit: StackFit.expand,
              children: [
                FlutterMap(
                  key: ValueKey<String>(mapKey),
                  options: MapOptions(
                    initialCenter: center,
                    initialZoom: point == null ? 13 : 17,
                    minZoom: 5,
                    maxZoom: 19,
                    interactionOptions: const InteractionOptions(
                      flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
                    ),
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}',
                      userAgentPackageName: 'id.ac.pnb.smart_tracking_mobile',
                    ),
                    if (point != null)
                      MarkerLayer(
                        markers: [
                          Marker(
                            point: point,
                            width: 46,
                            height: 46,
                            child: const Icon(
                              Icons.location_pin,
                              color: Color(0xFFEF4444),
                              size: 46,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
                IgnorePointer(
                  child: Container(
                    color: Colors.black.withValues(alpha: 0.12),
                  ),
                ),
                if (message != null)
                  Center(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.9),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        message,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 11, color: Colors.red),
                      ),
                    ),
                  ),
                Positioned(
                  bottom: 4,
                  left: 6,
                  child: IgnorePointer(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 2,
                      ),
                      color: Colors.white.withValues(alpha: 0.8),
                      child: const Text(
                        'Imagery © Esri · Search © OpenStreetMap contributors',
                        style: TextStyle(
                          fontSize: 9,
                          color: DetailResidentScreen.textDark,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  left: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.95),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.place,
                          color: DetailResidentScreen.primaryTeal,
                          size: 14,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            widget.address,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: DetailResidentScreen.textDark,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 12,
                  right: 12,
                  child: ElevatedButton.icon(
                    onPressed: () => _openGoogleMaps(point),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: DetailResidentScreen.primaryTeal,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 3,
                    ),
                    icon: const Icon(Icons.map_rounded, size: 14),
                    label: const Text(
                      'View in Gmaps',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}