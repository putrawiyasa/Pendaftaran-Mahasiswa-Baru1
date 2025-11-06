import 'package:flutter/material.dart';
import 'pembayaran_awal.dart';

class PendaftaranAwalPage extends StatefulWidget {
  const PendaftaranAwalPage({super.key});

  @override
  State<PendaftaranAwalPage> createState() => _PendaftaranAwalPageState();
}

class _PendaftaranAwalPageState extends State<PendaftaranAwalPage> {
  final TextEditingController namaController = TextEditingController();
  final TextEditingController teleponController = TextEditingController();
  final TextEditingController sekolahController = TextEditingController();

  String? selectedFakultas;
  String? selectedProdi;

  final List<String> fakultasList = [
    'Fakultas FEB',
    'Fakultas FTID',
  ];

  final List<String> prodiList = [
    'Teknik Informatika',
    'Sistem Informasi',
    'Sistem Informasai Akuntansi',
    'Desain Komunikasi Visual',
    'Bisnis Digital',
    'Manajemen',
    'Akuntansi',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8F3),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B6623),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          'PENDAFTARAN AWAL',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildStepCircle('1', true),
                  _buildLine(),
                  _buildStepCircle('2', false),
                  _buildLine(),
                  _buildStepCircle('3', false),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Pendaftaran', style: TextStyle(fontSize: 12)),
                Text('Pembayaran', style: TextStyle(fontSize: 12)),
                Text('Selesai', style: TextStyle(fontSize: 12)),
              ],
            ),

            const SizedBox(height: 30),
            _buildTextField('Nama Lengkap', 'Isi Nama Lengkap Anda', namaController),
            const SizedBox(height: 16),
            _buildTextField('Nomor Telepon', 'Isi Nomor Telepon Anda', teleponController,
                keyboardType: TextInputType.phone),
            const SizedBox(height: 16),
            _buildTextField('Asal Sekolah', 'Isi Asal Sekolah Anda', sekolahController),
            const SizedBox(height: 16),

            _buildDropdown(
              label: 'Fakultas',
              hint: 'Pilih Fakultas',
              value: selectedFakultas,
              items: fakultasList,
              onChanged: (val) => setState(() => selectedFakultas = val),
            ),
            const SizedBox(height: 16),

            _buildDropdown(
              label: 'Program Studi',
              hint: 'Pilih Program Studi',
              value: selectedProdi,
              items: prodiList,
              onChanged: (val) => setState(() => selectedProdi = val),
            ),

            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0B6623),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: _lanjutkan,
                child: const Text(
                  'LANJUTKAN',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepCircle(String number, bool active) {
    return CircleAvatar(
      radius: 16,
      backgroundColor: active ? const Color(0xFF0B6623) : Colors.white,
      child: Text(
        number,
        style: TextStyle(
          color: active ? Colors.white : const Color(0xFF0B6623),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildLine() {
    return Container(
      width: 40,
      height: 2,
      color: const Color(0xFF0B6623).withOpacity(0.5),
    );
  }

  Widget _buildTextField(String label, String hint, TextEditingController controller,
      {TextInputType keyboardType = TextInputType.text}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF0B6623),
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: _inputDecoration(hint: hint),
        ),
      ],
    );
  }

  Widget _buildDropdown({
    required String label,
    required String hint,
    required List<String> items,
    required String? value,
    required Function(String?) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF0B6623),
          ),
        ),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          value: value,
          hint: Text(
            hint,
            style: const TextStyle(color: Colors.grey),
          ),
          decoration: _inputDecoration(),
          items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  InputDecoration _inputDecoration({String? hint}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.grey),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Color(0xFF0B6623)),
        borderRadius: BorderRadius.circular(8),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Color(0xFF0B6623), width: 2),
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }

  void _lanjutkan() {
    if (namaController.text.isEmpty ||
        teleponController.text.isEmpty ||
        sekolahController.text.isEmpty ||
        selectedFakultas == null ||
        selectedProdi == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Harap isi semua data sebelum melanjutkan!'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Data berhasil disimpan!'),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PembayaranPage()),
    );
  }

  @override
  void dispose() {
    namaController.dispose();
    teleponController.dispose();
    sekolahController.dispose();
    super.dispose();
  }
}
