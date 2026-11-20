import 'package:flutter/material.dart';

import 'order_screen.dart';

const _red = Color(0xFFD94F4F);
const _redSoft = Color(0xFFFDECEC);

class PegasusDetailPage extends StatefulWidget {
  const PegasusDetailPage({super.key});

  @override
  State<PegasusDetailPage> createState() => _PegasusDetailPageState();
}

class _PegasusDetailPageState extends State<PegasusDetailPage> {
  final sizes = const [31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43];
  int? selectedSize;

  void _needSize() {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Pilih ukuran dulu ya')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: _redSoft,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          'shoekita.',
          style: TextStyle(color: _red, fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_bag_outlined, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Cari di Shoekita',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey.shade100,
                contentPadding: EdgeInsets.zero,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Gambar sepatu
            Center(
              child: Image.asset(
                'assets/nike_pegasus.jpeg',
                height: 220,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const SizedBox(
                  height: 220,
                  child: Icon(Icons.image_not_supported, size: 64),
                ),
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              'SHOEKITA',
              style: TextStyle(
                color: _red,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'NIKE Pegasus 42',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            const Text(
              'Rp1.759.200',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            Row(
              children: const [
                Icon(Icons.star, color: Colors.amber, size: 18),
                SizedBox(width: 4),
                Text('4.3'),
                SizedBox(width: 8),
                Text('Terjual 1,2 rb', style: TextStyle(color: Colors.grey)),
              ],
            ),
            const Divider(height: 32),

            // Pilih ukuran
            const Text(
              'Pilih ukuran',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: sizes.map((s) {
                final selected = selectedSize == s;
                return GestureDetector(
                  onTap: () => setState(() => selectedSize = s),
                  child: Container(
                    width: 52,
                    height: 44,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: selected ? _redSoft : Colors.white,
                      border: Border.all(
                        color: selected ? _red : Colors.grey.shade300,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '$s',
                      style: TextStyle(
                        color: selected ? _red : Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 10),
            Text(
              'Pilih ukuran sebelum menambahkan ke keranjang.',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            ),
            const Divider(height: 32),

            // Pengiriman
            Row(
              children: const [
                Icon(Icons.local_shipping_outlined, color: _red),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Reguler (3–5 Hari)',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        'JNE / J&T / SiCepat',
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                Text('Rp15.000', style: TextStyle(fontWeight: FontWeight.w700)),
              ],
            ),
            const SizedBox(height: 14),

            // Jaminan
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: _redSoft,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _red.withOpacity(0.3)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Icon(Icons.verified_user_outlined, color: _red),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Jaminan paket aman',
                          style: TextStyle(
                            color: _red,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Paket dijamin aman sampai tujuan. Jika pesanan rusak atau hilang di perjalanan, uang Anda kembali 100%.',
                          style: TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 32),

            // Tentang produk
            const Text(
              'Tentang produk',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            const Text(
              'Nike Pegasus 42 menghadirkan kenyamanan responsif untuk menemani setiap langkah lari harian Anda. Dilengkapi dengan bantalan yang empuk serta upper berbahan mesh yang ringan dan sirkulasi udara maksimal, sepatu ini siap mendukung performa terbaik Anda baik di jalan maupun treadmill.',
              style: TextStyle(height: 1.5),
            ),
            const SizedBox(height: 16),

            // Fitur utama
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Fitur utama · Road Running',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 10),
                  _SpecRow('Berat', 'Sekitar 280 gram'),
                  _SpecRow('Heel-to-Drop', '10 mm'),
                  _SpecRow('Bahan upper', 'Engineered Mesh'),
                  _SpecRow('Midsole', 'Responsif & empuk'),
                ],
              ),
            ),
          ],
        ),
      ),

      // Tombol bawah
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: _red,
                    side: const BorderSide(color: _red),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  icon: const Icon(Icons.add_shopping_cart, size: 18),
                  label: const Text('Keranjang'),
                  onPressed: () {
                    if (selectedSize == null) return _needSize();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Pegasus 42 ukuran $selectedSize masuk keranjang',
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    if (selectedSize == null) return _needSize();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => OrderScreen(
                          namaProduk: 'Nike Pegasus 42',
                          harga: 1759200,
                          gambar: 'assets/nike_pegasus.jpeg',
                          ukuran: selectedSize!,
                        ),
                      ),
                    );
                  },
                  child: const Text('Beli sekarang'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SpecRow extends StatelessWidget {
  final String label;
  final String value;
  const _SpecRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.black54)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
