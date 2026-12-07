import 'package:flutter/material.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  int _currentNavIndex = 3; // Indeks menu Profil

  static const Color primaryTeal = Color(0xFF006853);
  static const Color textDark = Color(0xFF1E293B);
  static const Color textMuted = Color(0xFF64748B);
  static const Color bgLight = Color(0xFFF8FAFC);

  // Controller untuk form input
  final TextEditingController _namaController = TextEditingController(text: 'Petugas Kelihan');
  final TextEditingController _nikController = TextEditingController(text: '5101021208950001');
  final TextEditingController _wilayahController = TextEditingController(text: 'Kecamatan Petang, Badung');
  final TextEditingController _whatsappController = TextEditingController(text: '+62 812-3456-7890');
  final TextEditingController _emailController = TextEditingController(text: 'petugas.kelihan@gmail.com');

  String _selectedJabatan = 'Petugas Kelurahan';
  final List<String> _daftarJabatan = ['Petugas Kelurahan', 'Kelihan Adat', 'Admin Kecamatan'];

  void _onNavItemTapped(int index) {
    setState(() => _currentNavIndex = index);
    if (index == 0) {
      Navigator.pushReplacementNamed(context, '/dashboard');
    } else if (index == 1) {
      Navigator.pushReplacementNamed(context, '/data');
    } else if (index == 2) {
      Navigator.pushReplacementNamed(context, '/scan_ocr');
    } else if (index == 3) {
      Navigator.pushReplacementNamed(context, '/profil');
    }
  }

  @override
  void dispose() {
    _namaController.dispose();
    _nikController.dispose();
    _wilayahController.dispose();
    _whatsappController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header Back & Judul
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: textDark),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Edit Informasi Akun',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // 2. Avatar & Tombol Ubah Foto Profil
              Center(
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: 84,
                          height: 84,
                          decoration: BoxDecoration(
                            color: const Color(0xFFDDF3EE),
                            shape: BoxShape.circle,
                            border: Border.all(color: primaryTeal, width: 2),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'AD',
                            style: TextStyle(
                              color: primaryTeal,
                              fontWeight: FontWeight.bold,
                              fontSize: 26,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              color: primaryTeal,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: const Icon(
                              Icons.camera_alt_rounded,
                              color: Colors.white,
                              size: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Ubah Foto Profil',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: primaryTeal,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // 3. Card Form Identitas Utama
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFF1F5F9)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTextField('Nama Lengkap', _namaController, false),
                    const SizedBox(height: 16),
                    _buildTextField('NIK / ID Petugas', _nikController, true), // Terkunci (Read-only)
                    const SizedBox(height: 16),
                    
                    // Dropdown Jabatan / Peran
                    const Text(
                      'Jabatan / Peran',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: textMuted),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _selectedJabatan,
                          isExpanded: true,
                          style: const TextStyle(fontSize: 13, color: textDark),
                          items: _daftarJabatan
                              .map((jabatan) => DropdownMenuItem(value: jabatan, child: Text(jabatan)))
                              .toList(),
                          onChanged: (val) => setState(() => _selectedJabatan = val!),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildTextField('Wilayah Tugas', _wilayahController, false),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 4. Card Form Kontak
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFF1F5F9)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTextField('Nomor WhatsApp / HP', _whatsappController, false),
                    const SizedBox(height: 16),
                    _buildTextField('Email', _emailController, false),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // 5. Tombol Simpan Perubahan
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Informasi akun berhasil diperbarui!'),
                        backgroundColor: primaryTeal,
                      ),
                    );
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryTeal,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 2,
                  ),
                  child: const Text(
                    'Simpan Perubahan',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                  ),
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

  // Helper Widget untuk Text Field
  Widget _buildTextField(String label, TextEditingController controller, bool isLocked) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: textMuted),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          readOnly: isLocked,
          style: TextStyle(fontSize: 13, color: isLocked ? textMuted : textDark),
          decoration: InputDecoration(
            filled: true,
            fillColor: isLocked ? const Color(0xFFF1F5F9) : const Color(0xFFF8FAFC),
            suffixIcon: isLocked ? const Icon(Icons.lock_outline_rounded, size: 18, color: textMuted) : null,
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
          ),
        ),
      ],
    );
  }

  // Widget Navigasi Bawah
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