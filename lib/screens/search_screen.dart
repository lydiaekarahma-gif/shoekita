import 'package:flutter/material.dart';

void main() => runApp(const ShoeKitaApp());

const kPink = Color(0xFFEA7B7B);
const kPinkLight = Color(0xFFF7E6E6);
const kRed = Color(0xFFD9534F);

class Shoe {
  final String name;
  final String image; // path asset
  final String price;
  final String rating;
  final String sold;
  const Shoe(
    this.name,
    this.image, {
    this.price = '',
    this.rating = '',
    this.sold = '',
  });
}

const shoes = [
  Shoe(
    'NIKE Pegasus 42',
    'assets/nike_pegasus.jpeg',
    price: 'Rp1.759.200',
    rating: '4.3',
    sold: 'Terjual 1,2 rb',
  ),
  Shoe('Puma Shuffle', 'assets/puma_shuffle.jpeg'),
  Shoe('PUMA Rebound V6 Low', 'assets/puma_rebound.jpeg'),
  Shoe('Sepatu Kain Bordir Tradisional', 'assets/sepatu_bordir.jpeg'),
  Shoe('Adidas Samba', 'assets/adidas_samba.jpeg'),
  Shoe('Shoekita Chunky', 'assets/shoekita_chunky.jpeg'),
  Shoe('Sepatu Batik', 'assets/z_batik.jpeg'),
];

/// Gambar dengan fallback ikon bila asset belum ditambahkan.
Widget shoeImage(String path, {double? height, BoxFit fit = BoxFit.contain}) {
  return Image.asset(
    path,
    height: height,
    fit: fit,
    errorBuilder: (_, __, ___) => SizedBox(
      height: height,
      child: const Center(
        child: Icon(
          Icons.image_not_supported_outlined,
          size: 40,
          color: Colors.grey,
        ),
      ),
    ),
  );
}

class ShoeKitaApp extends StatelessWidget {
  const ShoeKitaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shoe Kita',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: kPink),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

// ======================= HALAMAN 1: HOME =======================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFFF7B6B6), Colors.white],
                ),
              ),
              padding: const EdgeInsets.all(16),
              child: Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: kPinkLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.search, color: Colors.black54),
                    SizedBox(width: 16),
                    Text('Search', style: TextStyle(color: Colors.black45)),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 8,
                children: const [
                  _MenuChip(Icons.favorite_border, 'Favorites'),
                  _MenuChip(Icons.history, 'History'),
                  _MenuChip(Icons.person_add_alt, 'Following'),
                  _MenuChip(Icons.receipt_long_outlined, 'Orders'),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.teal.shade200),
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/logo_shoekita.jpeg',
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            const Icon(Icons.directions_run, size: 40),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('SHOEKITA'),
                      Text('Gaya Dan Kemudahan'),
                      Text('Di Setiap Langkah'),
                    ],
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Text(
                'Halo, Nailaa! 👋',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: Text(
                'produk sepatu yang kami rekomendasikan untuk anda :',
                style: TextStyle(fontSize: 13),
              ),
            ),
            // Daftar produk
            for (int i = 0; i < shoes.length; i++)
              InkWell(
                // Hanya Nike Pegasus 42 (index 0) yang membuka detail
                onTap: i == 0
                    ? () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProductDetailPage(shoe: shoes[i]),
                        ),
                      )
                    : null,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 90,
                        height: 60,
                        child: Hero(
                          tag: 'shoe-${shoes[i].name}',
                          child: shoeImage(shoes[i].image),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          shoes[i].name,
                          style: const TextStyle(fontSize: 15),
                        ),
                      ),
                      const Icon(Icons.chevron_right, color: Colors.black54),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 16),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 60,
        color: kPink,
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Icon(Icons.home, color: Colors.black),
            Icon(Icons.search, color: Color(0xFF8B3A3A)),
            Icon(Icons.swap_horiz, color: Color(0xFF8B3A3A)),
            Icon(
              Icons.account_balance_wallet_outlined,
              color: Color(0xFF8B3A3A),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _MenuChip(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: () {},
      icon: Icon(icon, size: 16, color: Colors.black87),
      label: Text(
        label,
        style: const TextStyle(fontSize: 12, color: Colors.black87),
      ),
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: Colors.black45),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}

// ============ HALAMAN 2: DETAIL (bisa di-scroll: bagian atas -> bawah) ============
class ProductDetailPage extends StatefulWidget {
  final Shoe shoe;
  const ProductDetailPage({super.key, required this.shoe});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  final sizes = const [
    '31',
    '32',
    '33',
    '34',
    '35',
    '36',
    '37',
    '38',
    '39',
    '40',
    '41',
    '42',
    '43',
  ];
  String? selectedSize;

  void _needSize() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Pilih ukuran terlebih dahulu')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final shoe = widget.shoe;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // ---------- Konten yang bisa di-scroll ----------
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header gradient + search
                  Container(
                    padding: EdgeInsets.fromLTRB(
                      16,
                      MediaQuery.of(context).padding.top + 8,
                      16,
                      16,
                    ),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFFEA7B7B), Colors.white],
                      ),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            _circleBtn(
                              Icons.arrow_back,
                              () => Navigator.pop(context),
                            ),
                            const Expanded(
                              child: Center(
                                child: Text(
                                  'shoekita.',
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            _circleBtn(Icons.shopping_bag_outlined, () {}),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          height: 44,
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.black12),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.search, color: Colors.black45),
                              SizedBox(width: 10),
                              Text(
                                'Cari di Shoekita',
                                style: TextStyle(color: Colors.black45),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Gambar produk
                  Center(
                    child: Hero(
                      tag: 'shoe-${shoe.name}',
                      child: shoeImage(shoe.image, height: 200),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 16),
                        const Text(
                          'SHOEKITA',
                          style: TextStyle(
                            color: kRed,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          shoe.name,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          shoe.price,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              size: 16,
                              color: Colors.amber,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              shoe.rating,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              shoe.sold,
                              style: const TextStyle(color: Colors.black54),
                            ),
                          ],
                        ),
                        const Divider(height: 32),

                        // Pilih ukuran
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text(
                              'Pilih ukuran',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              'EUR',
                              style: TextStyle(color: Colors.black54),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: sizes.map((s) {
                            final active = s == selectedSize;
                            return GestureDetector(
                              onTap: () => setState(() => selectedSize = s),
                              child: Container(
                                width: 52,
                                height: 40,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: active ? kPinkLight : Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: active ? kRed : Colors.black26,
                                  ),
                                ),
                                child: Text(
                                  s,
                                  style: TextStyle(
                                    color: active ? kRed : Colors.black87,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Pilih ukuran sebelum menambahkan ke keranjang.',
                          style: TextStyle(fontSize: 12, color: Colors.black54),
                        ),
                        const Divider(height: 32),

                        // Pengiriman
                        Row(
                          children: const [
                            Icon(Icons.local_shipping_outlined, color: kRed),
                            SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Reguler (3–5 Hari)',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    'JNE / J&T / SiCepat',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              'Rp15.000',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Jaminan
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFDECEC),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xFFF3C4C4)),
                          ),
                          child: const Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.shield_outlined, color: kRed),
                              SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Jaminan paket aman',
                                      style: TextStyle(
                                        color: kRed,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      'Paket dijamin aman sampai tujuan. Jika pesanan rusak atau hilang di perjalanan, uang Anda kembali 100%.',
                                      style: TextStyle(fontSize: 12.5),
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
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Nike Pegasus 42 menghadirkan kenyamanan responsif untuk menemani setiap langkah lari harian Anda. Dilengkapi dengan bantalan yang empuk serta upper berbahan mesh yang ringan dan sirkulasi udara maksimal, sepatu ini siap mendukung performa terbaik Anda baik di jalan maupun treadmill.',
                          style: TextStyle(height: 1.5, fontSize: 14),
                        ),
                        const SizedBox(height: 16),

                        // Fitur utama
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF6F6F6),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black12),
                          ),
                          child: const Column(
                            children: [
                              _SpecRow(
                                'Fitur utama',
                                'Road Running',
                                bold: true,
                              ),
                              Divider(),
                              _SpecRow('Berat', 'Sekitar 280 gram'),
                              Divider(),
                              _SpecRow('Heel-to-Drop', '10 mm'),
                              Divider(),
                              _SpecRow('Bahan upper', 'Engineered Mesh'),
                              Divider(),
                              _SpecRow('Midsole', 'Responsif & empuk'),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ---------- Tombol bawah (tetap) ----------
          Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
            decoration: const BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: selectedSize == null
                        ? _needSize
                        : () => ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Ditambahkan ke keranjang (ukuran $selectedSize)',
                              ),
                            ),
                          ),
                    icon: const Icon(Icons.add_shopping_cart, color: kRed),
                    label: const Text(
                      '+ Keranjang',
                      style: TextStyle(color: kRed),
                    ),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                      backgroundColor: const Color(0xFFFDECEC),
                      side: const BorderSide(color: kRed),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: selectedSize == null ? _needSize : () {},
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                      backgroundColor: kRed,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text('Beli sekarang'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _circleBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 20, color: kRed),
      ),
    );
  }
}

class _SpecRow extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;
  const _SpecRow(this.label, this.value, {this.bold = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
