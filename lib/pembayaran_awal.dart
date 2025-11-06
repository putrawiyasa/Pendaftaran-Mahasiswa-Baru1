import 'package:flutter/material.dart';
import 'pembayaran_berhasil.dart';

class PembayaranPage extends StatefulWidget {
  const PembayaranPage({super.key});

  @override
  State<PembayaranPage> createState() => _PembayaranPageState();
}

class _PembayaranPageState extends State<PembayaranPage> {
  String? selectedPayment;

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
        title: const Text(
          'PEMBAYARAN',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 16,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Step progress
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildStepCircle('1', true),
                  _buildLine(),
                  _buildStepCircle('2', true),
                  _buildLine(),
                  _buildStepCircle('3', false),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Pendaftaran', style: TextStyle(fontSize: 12)),
                Text('Pembayaran', style: TextStyle(fontSize: 12)),
                Text('Selesai', style: TextStyle(fontSize: 12)),
              ],
            ),
            const SizedBox(height: 24),

            // Rincian Pembayaran
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE7F5EA),
                border: Border.all(color: const Color(0xFF0B6623), width: 1.5),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        'Rincian Pembayaran',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0B6623),
                        ),
                      ),
                      Text(
                        '31-10-2025',
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Pembayaran Pendaftaran Awal Mahasiswa Baru',
                    style: TextStyle(fontSize: 13.5),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Rp 250,000',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // === Rekomendasi Pembayaran ===
            _buildSectionHeader('Rekomendasi Pembayaran'),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: const Color(0xFF0B6623)),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(8),
                  bottomRight: Radius.circular(8),
                ),
              ),
              child: Row(
                children: [
                  Image.asset('assets/qris.png', width: 70, fit: BoxFit.contain),
                  const SizedBox(width: 16),
                  const Text('QRIS', style: TextStyle(fontSize: 14)),
                  const Spacer(),
                  Radio<String>(
                    value: 'QRIS',
                    groupValue: selectedPayment,
                    activeColor: const Color(0xFF0B6623),
                    onChanged: (value) {
                      setState(() => selectedPayment = value);
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // === E-Wallet ===
            _buildSectionHeader('E-wallet'),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: const Color(0xFF0B6623)),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(8),
                  bottomRight: Radius.circular(8),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Image.asset('assets/dana.png', width: 45),
                  Image.asset('assets/ovo.png', width: 45),
                  Image.asset('assets/gopay.png', width: 45),
                  Image.asset('assets/shoppe.png', width: 45),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // === Virtual Account ===
            _buildSectionHeader('Virtual Account (VA)'),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: const Color(0xFF0B6623)),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(8),
                  bottomRight: Radius.circular(8),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Image.asset('assets/mandiri.png', width: 45),
                  Image.asset('assets/bca.png', width: 45),
                  Image.asset('assets/bni.png', width: 45),
                  Image.asset('assets/bri.png', width: 45),
                  Image.asset('assets/bsi.png', width: 45),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // Tombol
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
                onPressed: () {
                  if (selectedPayment == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Pilih metode pembayaran terlebih dahulu!'),
                        backgroundColor: Colors.redAccent,
                      ),
                    );
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const PembayaranBerhasilPage(),
                      ),
                    );
                  }
                },
                child: const Text(
                  'DAFTAR SEKARANG',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== Widget Pendukung =====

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
      color: const Color(0xFF0B6623),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: const BoxDecoration(
        color: Color(0xFF0B6623),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(8),
          topRight: Radius.circular(8),
        ),
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
