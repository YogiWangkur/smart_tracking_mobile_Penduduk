import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'data_screen.dart';

class ScanOcrScreen extends StatefulWidget {
  const ScanOcrScreen({super.key});

  @override
  State<ScanOcrScreen> createState() => _ScanOcrScreenState();
}

class _ScanOcrScreenState extends State<ScanOcrScreen> {
  int _currentNavIndex = 2; // Indeks menu Scan OCR

  static const Color primaryTeal = Color(0xFF006853);
  static const Color textDark = Color(0xFF1E293B);
  static const Color textMuted = Color(0xFF64748B);
  static const Color bgLight = Color(0xFFF8FAFC);

  CameraController? _cameraController;
  bool _isCameraInitialized = false;
  bool _isFlashOn = false;
  bool _isScanned = false;

  // Controller Data e-KTP
  final TextEditingController _nikController = TextEditingController();
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _ttlController = TextEditingController();
  final TextEditingController _alamatKtpController = TextEditingController();
  final TextEditingController _rtRwController = TextEditingController();
  final TextEditingController _kelDesaController = TextEditingController();
  final TextEditingController _kecamatanController = TextEditingController();
  final TextEditingController _pekerjaanController = TextEditingController();
  final TextEditingController _kewarganegaraanController = TextEditingController(text: 'WNI');

  // Controller Tambahan Pendataan Pendatang
  final TextEditingController _noHpController = TextEditingController();
  final TextEditingController _domisiliController = TextEditingController();

  // Dropdown Values sesuai standar KTP & Domisili
  String _selectedGender = 'LAKI-LAKI';
  String _selectedGolDarah = '-';
  String _selectedAgama = 'HINDU';
  String _selectedStatusKawin = 'BELUM KAWIN';
  String _selectedTujuan = 'Bekerja / Proyek';

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isNotEmpty) {
        _cameraController = CameraController(
          cameras.first,
          ResolutionPreset.medium,
          enableAudio: false,
        );
        await _cameraController!.initialize();
        if (mounted) {
          setState(() => _isCameraInitialized = true);
        }
      }
    } catch (e) {
      debugPrint('Error kamera: $e');
    }
  }

  void _toggleFlash() async {
    if (_cameraController == null || !_cameraController!.value.isInitialized) return;
    setState(() => _isFlashOn = !_isFlashOn);
    await _cameraController!.setFlashMode(_isFlashOn ? FlashMode.torch : FlashMode.off);
  }

  // Simulasi hasil ekstraksi OCR sesuai format e-KTP
  void _extractOcrData() {
    setState(() {
      _isScanned = true;
      _nikController.text = '5104051204010002';
      _namaController.text = 'I WAYAN SUARDANA';
      _ttlController.text = 'GIANYAR, 12-04-2001';
      _selectedGender = 'LAKI-LAKI';
      _selectedGolDarah = 'O';
      _alamatKtpController.text = 'BR. DINAS SAYAN';
      _rtRwController.text = '001/002';
      _kelDesaController.text = 'SAYAN';
      _kecamatanController.text = 'UBUD';
      _selectedAgama = 'HINDU';
      _selectedStatusKawin = 'BELUM KAWIN';
      _pekerjaanController.text = 'KARYAWAN SWASTA';
      _kewarganegaraanController.text = 'WNI';
      _noHpController.text = '081234567890';
      _selectedTujuan = 'Bekerja / Proyek';
      _domisiliController.text = 'Banjar Petang Kelod, Kec. Petang';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Data e-KTP berhasil diekstrak! Silakan periksa kembali.'),
        backgroundColor: primaryTeal,
      ),
    );
  }

  void _saveToDatabase() {
    if (_nikController.text.isEmpty || _namaController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('NIK dan Nama Lengkap wajib diisi!'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    // Simpan ke globalResidents
    globalResidents.insert(
      0,
      ResidentModel(
        name: _namaController.text,
        nik: _nikController.text,
        location: _domisiliController.text.isNotEmpty
            ? _domisiliController.text
            : 'Desa Petang, Kec. Petang',
        date: 'Hari ini',
        statusText: 'Verified',
        statusType: 'Verified',
        pekerjaan: _pekerjaanController.text.isNotEmpty
            ? _pekerjaanController.text
            : 'Belum diisi',
        telepon: _noHpController.text.isNotEmpty
            ? _noHpController.text
            : '-',
        penanggungJawab: '-',
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Data penduduk berhasil disimpan ke database!'),
        backgroundColor: primaryTeal,
      ),
    );

    Navigator.pushReplacementNamed(context, '/data');
  }

  void _onNavItemTapped(int index) {
    setState(() => _currentNavIndex = index);
    if (index == 0) {
      Navigator.pushReplacementNamed(context, '/dashboard');
    } else if (index == 1) {
      Navigator.pushReplacementNamed(context, '/data');
    } else if (index == 3) {
      Navigator.pushReplacementNamed(context, '/profil');
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    _nikController.dispose();
    _namaController.dispose();
    _ttlController.dispose();
    _alamatKtpController.dispose();
    _rtRwController.dispose();
    _kelDesaController.dispose();
    _kecamatanController.dispose();
    _pekerjaanController.dispose();
    _kewarganegaraanController.dispose();
    _noHpController.dispose();
    _domisiliController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Arahkan e-KTP ke dalam frame untuk mengekstrak data',
                style: TextStyle(fontSize: 12, color: textMuted, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 12),

              // 1. Frame Kamera Live
              Container(
                height: 220,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: primaryTeal, width: 2),
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  children: [
                    if (_isCameraInitialized && _cameraController != null)
                      Positioned.fill(child: CameraPreview(_cameraController!))
                    else
                      const Center(
                        child: Text(
                          'Memuat Kamera...',
                          style: TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                      ),

                    // Badge Camera Live
                    Positioned(
                      top: 12,
                      left: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: Color(0xFF10B981),
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Text(
                              'Camera Live',
                              style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Tombol Flash
                    Positioned(
                      top: 8,
                      right: 8,
                      child: IconButton(
                        onPressed: _toggleFlash,
                        icon: Icon(
                          _isFlashOn ? Icons.flash_on_rounded : Icons.flash_off_rounded,
                          color: Colors.amber,
                        ),
                      ),
                    ),

                    // Tombol Jepret & Extract OCR
                    Positioned(
                      bottom: 14,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: ElevatedButton.icon(
                          onPressed: _extractOcrData,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryTeal,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 11),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                            elevation: 4,
                          ),
                          icon: const Icon(Icons.camera_alt_outlined, size: 18),
                          label: const Text(
                            'Jepret & Extract OCR',
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // 2. Card Data Hasil Ekstraksi AI (Format Lengkap e-KTP + No HP)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: const Color(0xFFF1F5F9)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header Card Ekstraksi
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: const [
                            Icon(Icons.auto_awesome, color: Colors.amber, size: 18),
                            SizedBox(width: 8),
                            Text(
                              'Data Hasil Ekstraksi AI',
                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: textDark),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: _isScanned ? const Color(0xFFD1FAE5) : const Color(0xFFF1F5F9),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            _isScanned ? 'Berhasil Scan' : 'Menunggu Scan',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: _isScanned ? const Color(0xFF059669) : textMuted,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // NIK (16 Digit)
                    _buildTextField(
                      label: 'NIK (16 Digit)',
                      controller: _nikController,
                      hint: 'Contoh: 5104051204010002',
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 12),

                    // Nama Lengkap
                    _buildTextField(
                      label: 'Nama Lengkap (Sesuai KTP)',
                      controller: _namaController,
                      hint: 'Masukkan nama lengkap',
                    ),
                    const SizedBox(height: 12),

                    // Tempat / Tanggal Lahir
                    _buildTextField(
                      label: 'Tempat / Tanggal Lahir',
                      controller: _ttlController,
                      hint: 'Contoh: GIANYAR, 12-04-2001',
                    ),
                    const SizedBox(height: 12),

                    // Jenis Kelamin & Golongan Darah
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: _buildDropdownField(
                            label: 'Jenis Kelamin',
                            value: _selectedGender,
                            items: ['LAKI-LAKI', 'PEREMPUAN'],
                            onChanged: (val) => setState(() => _selectedGender = val!),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          flex: 1,
                          child: _buildDropdownField(
                            label: 'Gol. Darah',
                            value: _selectedGolDarah,
                            items: ['-', 'A', 'B', 'AB', 'O'],
                            onChanged: (val) => setState(() => _selectedGolDarah = val!),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Alamat Asal KTP
                    _buildTextField(
                      label: 'Alamat Asal KTP',
                      controller: _alamatKtpController,
                      hint: 'Jalan / Banjar / Dusun',
                    ),
                    const SizedBox(height: 12),

                    // RT/RW & Kel/Desa
                    Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: _buildTextField(
                            label: 'RT / RW',
                            controller: _rtRwController,
                            hint: '001/002',
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          flex: 2,
                          child: _buildTextField(
                            label: 'Kel / Desa',
                            controller: _kelDesaController,
                            hint: 'Nama Desa/Kelurahan',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Kecamatan Asal
                    _buildTextField(
                      label: 'Kecamatan (KTP)',
                      controller: _kecamatanController,
                      hint: 'Nama Kecamatan Asal',
                    ),
                    const SizedBox(height: 12),

                    // Agama & Status Perkawinan
                    Row(
                      children: [
                        Expanded(
                          child: _buildDropdownField(
                            label: 'Agama',
                            value: _selectedAgama,
                            items: ['HINDU', 'ISLAM', 'KRISTEN', 'KATOLIK', 'BUDDHA', 'KONGHUCU'],
                            onChanged: (val) => setState(() => _selectedAgama = val!),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildDropdownField(
                            label: 'Status Perkawinan',
                            value: _selectedStatusKawin,
                            items: ['BELUM KAWIN', 'KAWIN', 'CERAI HIDUP', 'CERAI MATI'],
                            onChanged: (val) => setState(() => _selectedStatusKawin = val!),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Pekerjaan & Kewarganegaraan
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: _buildTextField(
                            label: 'Pekerjaan',
                            controller: _pekerjaanController,
                            hint: 'Pekerjaan di KTP',
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          flex: 1,
                          child: _buildTextField(
                            label: 'Kewarganegaraan',
                            controller: _kewarganegaraanController,
                            hint: 'WNI / WNA',
                          ),
                        ),
                      ],
                    ),

                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 14),
                      child: Divider(color: Color(0xFFE2E8F0)),
                    ),

                    // Bagian Tambahan Khusus Pendatang
                    const Text(
                      'Informasi Kontak & Domisili (Petang)',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: primaryTeal),
                    ),
                    const SizedBox(height: 10),

                    // No. HP Pendatang (Kolom Baru)
                    _buildTextField(
                      label: 'No. HP / WhatsApp Pendatang',
                      controller: _noHpController,
                      hint: 'Contoh: 081234567890',
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 12),

                    // Tujuan Menetap
                    _buildDropdownField(
                      label: 'Tujuan Menetap',
                      value: _selectedTujuan,
                      items: ['Bekerja / Proyek', 'Kontrak / Kost', 'Keluarga / Kerabat', 'Studi / Pendidikan', 'Lainnya'],
                      onChanged: (val) => setState(() => _selectedTujuan = val!),
                    ),
                    const SizedBox(height: 12),

                    // Alamat Domisili di Kec. Petang
                    _buildTextField(
                      label: 'Alamat Domisili (Kec. Petang)',
                      controller: _domisiliController,
                      hint: 'Contoh: Banjar Petang Kelod, Kec. Petang',
                    ),
                    const SizedBox(height: 20),

                    // Tombol Simpan ke Database
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _saveToDatabase,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryTeal,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          elevation: 2,
                        ),
                        child: const Text(
                          'Simpan ke Database Penduduk',
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    String? hint,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: textMuted),
        ),
        const SizedBox(height: 5),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: textDark),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Color(0xFF94A3B8), fontSize: 12, fontWeight: FontWeight.normal),
            filled: true,
            fillColor: const Color(0xFFF8FAFC),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: primaryTeal, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: textMuted),
        ),
        const SizedBox(height: 5),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              icon: const Icon(Icons.keyboard_arrow_down_rounded, color: textMuted, size: 20),
              style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: textDark),
              items: items.map((item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(item, overflow: TextOverflow.ellipsis),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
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