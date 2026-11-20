import 'package:flutter/material.dart';

import 'tracking_screen.dart';

class PaymentScreen extends StatefulWidget {
  final String namaProduk;
  final int harga;
  final String gambar;
  final int ukuran;
  final int qty;
  final int ongkir;

  const PaymentScreen({
    super.key,
    required this.namaProduk,
    required this.harga,
    required this.gambar,
    required this.ukuran,
    required this.qty,
    required this.ongkir,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _dipilih = 'COD';

  final List<Map<String, dynamic>> _metode = const [
    {'nama': 'COD', 'warna': Color(0xFFE57373)},
    {'nama': 'DANA', 'warna': Color(0xFF118EEA)},
    {'nama': 'SHOPEE PAY', 'warna': Color(0xFFEE4D2D)},
    {'nama': 'gopay', 'warna': Color(0xFF00AA13)},
    {'nama': 'ovo', 'warna': Color(0xFF4C3494)},
  ];

  void _konfirmasi() {
    // Pindah ke halaman "Pesanan di proses".
    // Halaman sebelumnya dihapus kecuali Home, jadi tombol back tidak
    // kembali ke checkout.
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => TrackingScreen(
          namaProduk: widget.namaProduk,
          harga: widget.harga,
          gambar: widget.gambar,
          ukuran: widget.ukuran,
          qty: widget.qty,
          ongkir: widget.ongkir,
          metode: _dipilih,
        ),
      ),
      (route) => route.isFirst,
    );
  }

  Widget _logo(String nama, Color warna) {
    return Container(
      width: 90,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.orange.shade300),
      ),
      child: Text(
        nama,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: warna,
          fontWeight: FontWeight.w800,
          fontSize: 13,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF37C7C),
      appBar: AppBar(
        backgroundColor: const Color(0xFFE57373),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              color: const Color(0xFFF4B6B6),
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              child: const Text(
                'METODE PAYMENT',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: _metode.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (_, i) {
                  final m = _metode[i];
                  final nama = m['nama'] as String;
                  return InkWell(
                    onTap: () => setState(() => _dipilih = nama),
                    child: Row(
                      children: [
                        _logo(nama, m['warna'] as Color),
                        const Spacer(),
                        Radio<String>(
                          value: nama,
                          groupValue: _dipilih,
                          activeColor: const Color(0xFFD94F4F),
                          onChanged: (v) => setState(() => _dipilih = v!),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        color: const Color(0xFFF37C7C),
        padding: const EdgeInsets.all(16),
        child: SafeArea(
          child: SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: _konfirmasi,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Konfirmasi',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
