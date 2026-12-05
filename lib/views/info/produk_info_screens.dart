import 'package:flutter/material.dart';
import '../../providers/bmt_controller.dart';
import '../tabungan/tabungan_screens.dart';
import '../transaksi/pembiayaan_screens.dart';

void navigasiDariPromo(BuildContext context, BmtController controller, String routeKey) {
  if (routeKey == 'deposito') {
    Navigator.push(context, MaterialPageRoute(builder: (_) => DepositoScreen(controller: controller)));
  } else if (routeKey == 'simpanan') {
    Navigator.push(context, MaterialPageRoute(builder: (_) => SimpananPokokScreen(controller: controller)));
  } else if (routeKey == 'qardh') {
    Navigator.push(context, MaterialPageRoute(builder: (_) => FormAkadScreen(controller: controller, jenisAkad: 'Hutang (Qardh)')));
  } else if (routeKey == 'murabahah') {
    Navigator.push(context, MaterialPageRoute(builder: (_) => FormAkadScreen(controller: controller, jenisAkad: 'Jual Beli (Murabahah)')));
  } else if (routeKey == 'mudharabah') {
    Navigator.push(context, MaterialPageRoute(builder: (_) => FormAkadScreen(controller: controller, jenisAkad: 'Investasi (Mudharabah)')));
  } else if (routeKey == 'ijarah') {
    Navigator.push(context, MaterialPageRoute(builder: (_) => FormAkadScreen(controller: controller, jenisAkad: 'Jasa (Ijarah)')));
  }
}

class DetailPromoScreen extends StatelessWidget {
  final BmtController controller;
  final Map promo;
  const DetailPromoScreen({super.key, required this.controller, required this.promo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Program & Promo BMT')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Color(promo['warna'] as int),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: const Color(0xFFD4AF37), borderRadius: BorderRadius.circular(6)),
                  child: Text('${promo['kategori']}', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.black87)),
                ),
                const SizedBox(height: 12),
                Text('${promo['judul']}', style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text('${promo['subjudul']}', style: const TextStyle(color: Colors.white70, fontSize: 13)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text('Deskripsi Program', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text('${promo['deskripsi']}', style: const TextStyle(fontSize: 13.5, height: 1.5)),
          const SizedBox(height: 18),
          const Text('Syarat & Ketentuan Anggota', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: const Color(0xFFF4F7F5), borderRadius: BorderRadius.circular(12)),
            child: Text('${promo['syarat']}', style: const TextStyle(fontSize: 13, height: 1.5)),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F6B4E), foregroundColor: Colors.white),
              onPressed: () => navigasiDariPromo(context, controller, promo['aksiRoute']),
              icon: const Icon(Icons.arrow_forward),
              label: const Text('AJUKAN PRODUK INI SEKARANG', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}

class KatalogProdukInfoScreen extends StatefulWidget {
  final BmtController controller;
  final int initialTab;
  const KatalogProdukInfoScreen({super.key, required this.controller, this.initialTab = 0});

  @override
  State<KatalogProdukInfoScreen> createState() => _KatalogProdukInfoScreenState();
}

class _KatalogProdukInfoScreenState extends State<KatalogProdukInfoScreen> {
  late int _tabIndex;

  @override
  void initState() {
    super.initState();
    _tabIndex = widget.initialTab;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produk & Informasi BMT')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: ChoiceChip(
                    label: const Center(child: Text('Katalog Produk Syariah')),
                    selected: _tabIndex == 0,
                    selectedColor: const Color(0xFF0F6B4E),
                    labelStyle: TextStyle(color: _tabIndex == 0 ? Colors.white : Colors.black87, fontWeight: FontWeight.w600),
                    onSelected: (_) => setState(() => _tabIndex = 0),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ChoiceChip(
                    label: const Center(child: Text('Info & Berita BMT')),
                    selected: _tabIndex == 1,
                    selectedColor: const Color(0xFF0F6B4E),
                    labelStyle: TextStyle(color: _tabIndex == 1 ? Colors.white : Colors.black87, fontWeight: FontWeight.w600),
                    onSelected: (_) => setState(() => _tabIndex = 1),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _tabIndex == 0 ? _buildProdukList() : _buildInfoList(),
          ),
        ],
      ),
    );
  }

  Widget _buildProdukList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      itemCount: widget.controller.katalogProduk.length,
      itemBuilder: (context, idx) {
        final item = widget.controller.katalogProduk[idx];
        final isSimpanan = item['kategori'] == 'Simpanan';
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: isSimpanan ? const Color(0xFFE6F2EE) : const Color(0xFFFFF8E6),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'Produk ${item['kategori']}',
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: isSimpanan ? const Color(0xFF0F6B4E) : Colors.brown),
                      ),
                    ),
                    const Icon(Icons.verified, color: Color(0xFF0F6B4E), size: 18),
                  ],
                ),
                const SizedBox(height: 8),
                Text('${item['nama']}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text('${item['detail']}', style: const TextStyle(fontSize: 12.5, color: Colors.black87, height: 1.4)),
                const SizedBox(height: 8),
                Text('Ketentuan: ${item['syarat']}', style: const TextStyle(fontSize: 11.5, color: Colors.black54)),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F6B4E), foregroundColor: Colors.white),
                    onPressed: () => navigasiDariPromo(context, widget.controller, item['aksiRoute']),
                    child: const Text('Ajukan / Buka Layanan', style: TextStyle(fontSize: 12)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoList() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: const Color(0xFF0F6B4E), borderRadius: BorderRadius.circular(14)),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Tentang BMT Ash-Shirot Al Mustaqiem', style: TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.bold, fontSize: 14)),
              SizedBox(height: 6),
              Text(
                'Baitul Maal wat Tamwil (BMT) berbasis syariah untuk mewujudkan kemandirian ekonomi umat melalui penghimpunan simpanan dan pembiayaan produktif bebas riba.',
                style: TextStyle(color: Colors.white, fontSize: 12.5, height: 1.4),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        ...widget.controller.infoBeritaBmt.map((info) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const CircleAvatar(backgroundColor: Color(0xFFE6F2EE), child: Icon(Icons.article, color: Color(0xFF0F6B4E))),
                title: Text('${info['judul']}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5)),
                subtitle: Text('${info['tanggal']}\n${info['isi']}', style: const TextStyle(fontSize: 12, height: 1.35)),
                isThreeLine: true,
              ),
            )),
      ],
    );
  }
}
