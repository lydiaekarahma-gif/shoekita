import 'package:flutter/material.dart';

import 'payment_screen.dart';

class OrderScreen extends StatelessWidget {
  final String namaProduk;
  final int harga;
  final String gambar;
  final int ukuran;
  final int qty;
  final int ongkir;

  const OrderScreen({
    super.key,
    required this.namaProduk,
    required this.harga,
    required this.gambar,
    required this.ukuran,
    this.qty = 1,
    this.ongkir = 15000,
  });

  String _rp(int angka) {
    final s = angka.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+$)'),
      (m) => '${m[1]}.',
    );
    return 'Rp$s';
  }

  // Place order -> halaman Metode Payment
  void _placeOrder(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaymentScreen(
          namaProduk: namaProduk,
          harga: harga,
          gambar: gambar,
          ukuran: ukuran,
          qty: qty,
          ongkir: ongkir,
        ),
      ),
    );
  }

  Widget _baris(String label, String isi, {bool panah = true}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE0E0E0))),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90,
            child: Text(
              label,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(child: Text(isi, style: const TextStyle(fontSize: 12))),
          if (panah) const Icon(Icons.chevron_right, size: 18),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final subtotal = harga * qty;
    final total = subtotal + ongkir;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFE57373),
        centerTitle: true,
        title: const Text(
          'Pesanan Saya',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _baris('SHIPPING', '📍 Alamat Pengiriman\nKOTA SALATIGA'),
            _baris('DELIVERY', '🚚 Reguler\n${_rp(ongkir)} • 2–4 hari'),
            _baris('METODE\nPAYMENT', 'COD'),
            _baris('PROMOS', 'Apply promo code'),

            // Items
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                children: [
                  SizedBox(
                    width: 90,
                    child: Text(
                      'ITEMS',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      'DESCRIPTION',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    'PRICE',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    gambar,
                    width: 80,
                    height: 60,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.image_not_supported, size: 40),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(namaProduk, style: const TextStyle(fontSize: 12)),
                        Text(
                          'Size: $ukuran | Qty: $qty',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  Text(_rp(harga), style: const TextStyle(fontSize: 12)),
                ],
              ),
            ),

            // Ringkasan
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '💰 RINGKASAN PEMBAYARAN',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Subtotal Pesanan ($qty): ${_rp(subtotal)}',
                    style: const TextStyle(fontSize: 12),
                  ),
                  Text(
                    'Ongkos Kirim: ${_rp(ongkir)}',
                    style: const TextStyle(fontSize: 12),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Total Pembayaran: ${_rp(total)}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        color: const Color(0xFFE57373),
        padding: const EdgeInsets.all(16),
        child: SafeArea(
          child: SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: () => _placeOrder(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Place order',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
