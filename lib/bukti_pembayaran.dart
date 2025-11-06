import 'package:flutter/material.dart';
import 'home.dart';

class BuktiPembayaranPage extends StatelessWidget {
  const BuktiPembayaranPage({super.key});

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
          'BUKTI PEMBAYARAN',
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
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildStepCircle('1', true),
                  _buildLine(),
                  _buildStepCircle('2', true),
                  _buildLine(),
                  _buildStepCircle('3', true),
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
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: const Color(0xFF0B6623), width: 1.5),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset('assets/kilemb.png', width: 40),
                      const Text(
                        'RINCIAN TRANSAKSI',
                        style: TextStyle(
                          color: Color(0xFF0B6623),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Image.asset('assets/kilemb.png', width: 40),
                    ],
                  ),
                  const Divider(height: 24, thickness: 1),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Informasi Transaksi',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildInfoRow('Nomor Transaksi', 'PAY/230101001910'),
                  _buildInfoRow('Waktu Pembayaran', '31 - 10 - 2025'),
                  _buildInfoRow('Metode Pembayaran', 'QRIS'),
                  _buildInfoRow(
                    'Status Pembayaran',
                    'Pembayaran Berhasil',
                    valueColor: Colors.green,
                  ),
                  const SizedBox(height: 16),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Pemilik Tagihan',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildInfoRow('Nama', 'Putu Gede Cenik'),
                  const SizedBox(height: 16),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Detail Pembayaran',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildInfoRow(
                    'Pembayaran Pendaftaran Awal Mahasiswa Baru',
                    'Rp 250,000',
                  ),
                  const Divider(height: 20, thickness: 1),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        'Total Pembayaran',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Rp 250,000',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: 220,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0B6623),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                icon: const Icon(Icons.download, color: Colors.white),
                label: const Text(
                  'Simpan Bukti Pembayaran',
                  style: TextStyle(color: Colors.white),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content:
                          Text('Bukti pembayaran telah disimpan ke perangkat.'),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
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
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const HomePage()),
                    (route) => false,
                  );
                },
                child: const Text(
                  'KEMBALI',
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
      color: const Color(0xFF0B6623).withOpacity(0.6),
    );
  }
  static Widget _buildInfoRow(String title, String value,
      {Color valueColor = Colors.black87}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(title,
                style:
                    const TextStyle(fontSize: 13, color: Colors.black54)),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
}
