import 'package:flutter/material.dart';
import 'detail_resident_screen.dart';

class ResidentModel {
  final String name;
  final String nik;
  final String location;
  final String origin;
  final String job;
  final String pekerjaan;
  final String telepon;
  final String penanggungJawab;
  final String purpose;
  final String date;
  final String status;
  final String statusText;
  final String statusType;

  const ResidentModel({
    required this.name,
    required this.nik,
    required this.location,
    this.origin = '-',
    this.job = '-',
    String? pekerjaan,
    this.telepon = '-',
    this.penanggungJawab = '-',
    this.purpose = '-',
    required this.date,
    this.status = 'Verified',
    String? statusText,
    this.statusType = 'verified',
  })  : pekerjaan = pekerjaan ?? job,
        statusText = statusText ?? status;
}

final List<ResidentModel> globalResidents = [
  const ResidentModel(
    name: 'Budi Santoso',
    nik: '5101021208950001',
    location: 'Jl. Auman No. 12, Kec. Petang, Badung',
    origin: 'Banyuwangi, Jatim',
    job: 'Karyawan Swasta',
    pekerjaan: 'Karyawan Swasta',
    telepon: '081234567801',
    penanggungJawab: 'I Made Sudarma',
    purpose: 'Bekerja / Proyek',
    date: '22 Okt 2026',
    status: 'Verified',
    statusText: 'Verified',
    statusType: 'verified',
  ),
  const ResidentModel(
    name: 'Siti Rahmawati',
    nik: '3273012204930004',
    location: 'Jl. Raya Petang No. 45, Badung',
    origin: 'Bandung, Jabar',
    job: 'Wiraswasta',
    pekerjaan: 'Wiraswasta',
    telepon: '081234567802',
    penanggungJawab: 'Ni Luh Sari',
    purpose: 'Kontrak / Kost',
    date: '21 Okt 2026',
    status: 'Verified',
    statusText: 'Verified',
    statusType: 'verified',
  ),
  const ResidentModel(
    name: 'I Wayan Suardana',
    nik: '5104051204010002',
    location: 'Banjar Petang Kelod, Kec. Petang',
    origin: 'Gianyar, Bali',
    job: 'Karyawan Swasta',
    pekerjaan: 'Karyawan Swasta',
    telepon: '081234567803',
    penanggungJawab: 'I Ketut Astawa',
    purpose: 'Bekerja / Proyek',
    date: '20 Okt 2026',
    status: 'Verified',
    statusText: 'Verified',
    statusType: 'verified',
  ),
  const ResidentModel(
    name: 'Agus Wijaya',
    nik: '3515081109980002',
    location: 'Desa Carangsari, Kec. Petang, Badung',
    origin: 'Surabaya, Jatim',
    job: 'Karyawan Swasta',
    pekerjaan: 'Karyawan Swasta',
    telepon: '081234567804',
    penanggungJawab: 'I Gusti Agung',
    purpose: 'Bekerja / Proyek',
    date: '19 Okt 2026',
    status: 'Verified',
    statusText: 'Verified',
    statusType: 'verified',
  ),
];

class DataScreen extends StatefulWidget {
  const DataScreen({super.key});

  @override
  State<DataScreen> createState() => _DataScreenState();
}

class _DataScreenState extends State<DataScreen> {
  int _currentNavIndex = 1; // Indeks menu Data

  static const Color primaryTeal = Color(0xFF006853);
  static const Color textDark = Color(0xFF1E293B);
  static const Color textMuted = Color(0xFF64748B);
  static const Color bgLight = Color(0xFFF8FAFC);

  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  List<ResidentModel> get _filteredResidents {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return globalResidents;

    return globalResidents.where((resident) {
      return resident.name.toLowerCase().contains(query) ||
          resident.nik.toLowerCase().contains(query) ||
          resident.location.toLowerCase().contains(query);
    }).toList();
  }

  void _onNavItemTapped(int index) {
    setState(() => _currentNavIndex = index);
    if (index == 0) {
      Navigator.pushReplacementNamed(context, '/dashboard');
    } else if (index == 2) {
      Navigator.pushReplacementNamed(context, '/scan_ocr');
    } else if (index == 3) {
      Navigator.pushReplacementNamed(context, '/profil');
    }
  }

  void _openResidentDetail(ResidentModel resident) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailResidentScreen(resident: resident),
      ),
    );
  }

  Widget _buildVerifiedBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFD1FAE5),
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Text(
        'Verified',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: Color(0xFF059669),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final residents = _filteredResidents;

    return Scaffold(
      backgroundColor: bgLight,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Data Penduduk Pendatang',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: textDark,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Hasil Scan OCR & Form Registrasi Mandiri',
                        style: TextStyle(fontSize: 12, color: textMuted),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD1FAE5),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      '${residents.length} Terdata',
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF059669),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                height: 46,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) {
                    setState(() => _searchQuery = value);
                  },
                  style: const TextStyle(fontSize: 13, color: textDark),
                  decoration: InputDecoration(
                    hintText: 'Cari nama, NIK, atau lokasi...',
                    hintStyle: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF94A3B8),
                    ),
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: Color(0xFF94A3B8),
                      size: 20,
                    ),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(
                              Icons.close_rounded,
                              size: 18,
                              color: textMuted,
                            ),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _searchQuery = '');
                            },
                          )
                        : null,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: residents.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.search_off_rounded,
                              size: 38,
                              color: Color(0xFF94A3B8),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Data penduduk tidak ditemukan',
                              style: TextStyle(
                                fontSize: 13,
                                color: textMuted,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextButton(
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _searchQuery = '');
                              },
                              child: const Text(
                                'Reset Pencarian',
                                style: TextStyle(
                                  color: primaryTeal,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.separated(
                        itemCount: residents.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final item = residents[index];
                          return InkWell(
                            borderRadius: BorderRadius.circular(18),
                            onTap: () => _openResidentDetail(item),
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: const Color(0xFFF1F5F9),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.025),
                                    blurRadius: 8,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          item.name,
                                          style: const TextStyle(
                                            fontSize: 14.5,
                                            fontWeight: FontWeight.bold,
                                            color: textDark,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      _buildVerifiedBadge(),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    item.nik,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: textMuted,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Row(
                                          children: [
                                            const Icon(
                                              Icons.location_on_rounded,
                                              size: 15,
                                              color: primaryTeal,
                                            ),
                                            const SizedBox(width: 4),
                                            Expanded(
                                              child: Text(
                                                item.location,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  fontSize: 11.5,
                                                  color: textMuted,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        item.date,
                                        style: const TextStyle(
                                          fontSize: 11.5,
                                          color: textMuted,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      height: 68,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFF1F5F9))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(0, Icons.home_rounded, 'Beranda'),
          _navItem(1, Icons.groups_outlined, 'Data'),
          _navItem(2, Icons.camera_alt_outlined, 'Scan OCR'),
          _navItem(3, Icons.person_outline_rounded, 'Profil'),
        ],
      ),
    );
  }

  Widget _navItem(int index, IconData icon, String label) {
    final isSelected = _currentNavIndex == index;
    return GestureDetector(
      onTap: () => _onNavItemTapped(index),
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