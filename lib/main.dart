import 'package:flutter/material.dart';
import 'providers/bmt_controller.dart';
import 'views/tabungan/tabungan_screens.dart';
import 'views/transaksi/pembiayaan_screens.dart';
import 'views/profile/profile_screen.dart';
import 'views/info/produk_info_screens.dart';
import 'views/maal/baitul_maal_screens.dart';
import 'views/chat/bmt_chatbot_screen.dart';

final BmtController globalBmt = BmtController();

void main() {
  runApp(const BmtAshShirotApp());
}

class BmtAshShirotApp extends StatelessWidget {
  const BmtAshShirotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMT Ash-Shirot Al Mustaqiem',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F6B4E),
          primary: const Color(0xFF0F6B4E),
          secondary: const Color(0xFFD4AF37),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0F6B4E),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _idController = TextEditingController(text: 'BMT-2026-0084');
  final _passController = TextEditingController(text: '123456');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F5),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 3))],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset('assets/images/logo_yayasan.png', height: 68),
                      Container(width: 1.5, height: 50, margin: const EdgeInsets.symmetric(horizontal: 16), color: Colors.black12),
                      Image.asset('assets/images/logo_bmt.png', height: 68),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const Text('BMT Ash-Shirot Al Mustaqiem', textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF0F6B4E))),
                const SizedBox(height: 4),
                const Text(
                  '"${BmtController.taglineBmt}"',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12.2, fontStyle: FontStyle.italic, fontWeight: FontWeight.w600, color: Colors.black87),
                ),
                const SizedBox(height: 26),
                TextField(
                  controller: _idController,
                  decoration: InputDecoration(labelText: 'Nomor Anggota / No. HP', prefixIcon: const Icon(Icons.person_outline), filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _passController,
                  obscureText: true,
                  decoration: InputDecoration(labelText: 'Kata Sandi / PIN', prefixIcon: const Icon(Icons.lock_outline), filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F6B4E), foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainScreen())),
                    child: const Text('MASUK', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomeScreen(),
      KatalogProdukInfoScreen(controller: globalBmt),
      TransaksiListScreen(controller: globalBmt),
      ProfileScreen(
        controller: globalBmt,
        onLogout: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen())),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(6)),
              child: Image.asset('assets/images/logo_bmt.png', height: 26),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Text('BMT Ash-Shirot Al Mustaqiem', style: TextStyle(fontSize: 16), overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => NotifikasiScreen(controller: globalBmt)));
            },
          ),
        ],
      ),
      body: pages[_selectedIndex],
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF0F6B4E),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.smart_toy_outlined, color: Color(0xFFD4AF37)),
        label: const Text('Tanya AI BMT', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12.5)),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => BmtChatbotScreen(controller: globalBmt)));
        },
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Beranda'),
          NavigationDestination(icon: Icon(Icons.storefront_outlined), selectedIcon: Icon(Icons.storefront), label: 'Produk & Info'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), selectedIcon: Icon(Icons.receipt_long), label: 'Transaksi'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _promoIndex = 0;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: globalBmt,
      builder: (context, _) {
        final saldoText = globalBmt.sembunyikanSaldo ? 'Rp •••••••' : globalBmt.formatRupiah(globalBmt.saldoTabungan);
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 84),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF0F6B4E),
                borderRadius: BorderRadius.circular(18),
                boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Assalamu\'alaikum, ${globalBmt.namaAnggota}', style: const TextStyle(color: Colors.white70, fontSize: 13)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: const Color(0xFFD4AF37), borderRadius: BorderRadius.circular(6)),
                        child: Text(globalBmt.noAnggota, style: const TextStyle(color: Colors.black87, fontSize: 11, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text('Saldo Tabungan (Baitut Tamwil)', style: TextStyle(color: Colors.white, fontSize: 13)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(saldoText, style: const TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold)),
                      IconButton(
                        icon: Icon(globalBmt.sembunyikanSaldo ? Icons.visibility_off : Icons.visibility, color: Colors.white70),
                        onPressed: globalBmt.toggleSaldo,
                      ),
                    ],
                  ),
                  const Divider(color: Colors.white24, height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Pokok & Wajib: ${globalBmt.formatRupiah(globalBmt.simpananPokok + globalBmt.simpananWajib)}', style: const TextStyle(color: Colors.white, fontSize: 11.5)),
                      Text('Deposito: ${globalBmt.formatRupiah(globalBmt.saldoDeposito)}', style: const TextStyle(color: Color(0xFFD4AF37), fontSize: 11.5, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  InkWell(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => LaporanMaalScreen(controller: globalBmt))),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(10)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Row(
                            children: [
                              Icon(Icons.volunteer_activism, color: Color(0xFFD4AF37), size: 16),
                              SizedBox(width: 6),
                              Text('Kontribusi Baitul Maal (ZISWAF):', style: TextStyle(color: Colors.white, fontSize: 11.5)),
                            ],
                          ),
                          Text('${globalBmt.formatRupiah(globalBmt.totalKontribusiZiswaf)} >', style: const TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.bold, fontSize: 12)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Promo & Program Unggulan', style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold)),
                GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => KatalogProdukInfoScreen(controller: globalBmt))),
                  child: const Text('Lihat Semua', style: TextStyle(fontSize: 12, color: Color(0xFF0F6B4E), fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 112,
              child: PageView.builder(
                itemCount: globalBmt.promoBanner.length,
                onPageChanged: (idx) => setState(() => _promoIndex = idx),
                itemBuilder: (context, idx) {
                  final promo = globalBmt.promoBanner[idx];
                  return GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPromoScreen(controller: globalBmt, promo: promo))),
                    child: Container(
                      margin: const EdgeInsets.only(right: 6),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Color(promo['warna'] as int),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: const Color(0xFFD4AF37), width: 1.2),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(color: const Color(0xFFD4AF37), borderRadius: BorderRadius.circular(4)),
                                child: Text('${promo['kategori']}', style: const TextStyle(fontSize: 9.5, fontWeight: FontWeight.bold, color: Colors.black87)),
                              ),
                              const Text('Ketuk Detail >', style: TextStyle(color: Colors.white70, fontSize: 10.5)),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text('${promo['judul']}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                          const SizedBox(height: 2),
                          Text('${promo['subjudul']}', maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white70, fontSize: 11.5)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(globalBmt.promoBanner.length, (i) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: _promoIndex == i ? 16 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: _promoIndex == i ? const Color(0xFF0F6B4E) : Colors.black26,
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            ),
            const SizedBox(height: 16),
            const Text('Simpanan & Tabungan (Baitut Tamwil)', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _menuItem(context, Icons.savings, 'Simpanan\nPokok', () => Navigator.push(context, MaterialPageRoute(builder: (_) => SimpananPokokScreen(controller: globalBmt)))),
                _menuItem(context, Icons.account_balance_wallet, 'Deposito\nSyariah', () => Navigator.push(context, MaterialPageRoute(builder: (_) => DepositoScreen(controller: globalBmt)))),
                _menuItem(context, Icons.outbox, 'Penarikan\nDana', () => Navigator.push(context, MaterialPageRoute(builder: (_) => PenarikanDanaScreen(controller: globalBmt)))),
                _menuItem(context, Icons.swap_horiz, 'Pindah\nBuku', () => Navigator.push(context, MaterialPageRoute(builder: (_) => PindahBukuScreen(controller: globalBmt)))),
              ],
            ),
            const SizedBox(height: 22),
            const Text('Pengajuan Pembiayaan (4 Akad)', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _menuItem(context, Icons.handshake, 'Hutang\n(Qardh)', () => Navigator.push(context, MaterialPageRoute(builder: (_) => FormAkadScreen(controller: globalBmt, jenisAkad: 'Hutang (Qardh)')))),
                _menuItem(context, Icons.shopping_bag, 'Jual Beli\n(Murabahah)', () => Navigator.push(context, MaterialPageRoute(builder: (_) => FormAkadScreen(controller: globalBmt, jenisAkad: 'Jual Beli (Murabahah)')))),
                _menuItem(context, Icons.trending_up, 'Investasi\n(Mudharabah)', () => Navigator.push(context, MaterialPageRoute(builder: (_) => FormAkadScreen(controller: globalBmt, jenisAkad: 'Investasi (Mudharabah)')))),
                _menuItem(context, Icons.miscellaneous_services, 'Jasa\n(Ijarah)', () => Navigator.push(context, MaterialPageRoute(builder: (_) => FormAkadScreen(controller: globalBmt, jenisAkad: 'Jasa (Ijarah)')))),
              ],
            ),
            const SizedBox(height: 22),
            const Text('Layanan Baitul Maal (ZISWAF & Sosial)', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF0F6B4E))),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _menuItem(context, Icons.calculate, 'Kalkulator &\nBayar Zakat', () => Navigator.push(context, MaterialPageRoute(builder: (_) => ZakatScreen(controller: globalBmt))), isMaal: true),
                _menuItem(context, Icons.volunteer_activism, 'Infak &\nSedekah', () => Navigator.push(context, MaterialPageRoute(builder: (_) => InfakWakafScreen(controller: globalBmt, isWakaf: false))), isMaal: true),
                _menuItem(context, Icons.mosque, 'Wakaf\nTunai', () => Navigator.push(context, MaterialPageRoute(builder: (_) => InfakWakafScreen(controller: globalBmt, isWakaf: true))), isMaal: true),
                _menuItem(context, Icons.fact_check, 'Laporan\nPenyaluran', () => Navigator.push(context, MaterialPageRoute(builder: (_) => LaporanMaalScreen(controller: globalBmt))), isMaal: true),
              ],
            ),
            const SizedBox(height: 22),
            const Text('Informasi & Layanan BMT', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _menuItem(context, Icons.storefront, 'Katalog\nProduk', () => Navigator.push(context, MaterialPageRoute(builder: (_) => KatalogProdukInfoScreen(controller: globalBmt, initialTab: 0)))),
                _menuItem(context, Icons.smart_toy, 'Asisten\nAI BMT', () => Navigator.push(context, MaterialPageRoute(builder: (_) => BmtChatbotScreen(controller: globalBmt)))),
                _menuItem(context, Icons.article, 'Berita &\nInfo RAT', () => Navigator.push(context, MaterialPageRoute(builder: (_) => KatalogProdukInfoScreen(controller: globalBmt, initialTab: 1)))),
                _menuItem(context, Icons.auto_awesome, 'Filosofi\nLogo BMT', () => Navigator.push(context, MaterialPageRoute(builder: (_) => FilosofiLogoScreen(controller: globalBmt)))),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _menuItem(BuildContext context, IconData icon, String label, VoidCallback onTap, {bool isMaal = false}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 76,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isMaal ? const Color(0xFFFFF8E6) : const Color(0xFFE6F2EE),
                borderRadius: BorderRadius.circular(14),
                border: isMaal ? Border.all(color: const Color(0xFFD4AF37)) : null,
              ),
              child: Icon(icon, color: const Color(0xFF0F6B4E), size: 28),
            ),
            const SizedBox(height: 6),
            Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11.5, height: 1.2)),
          ],
        ),
      ),
    );
  }
}
