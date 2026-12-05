import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
  final _idController = TextEditingController(text: '190338');
  final _passController = TextEditingController(text: '123456');

  void _pilihDaftarPesertaTrial() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.65,
        maxChildSize: 0.9,
        builder: (_, scrollCtrl) => Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text('Pilih ID Peserta TAMROH (41 Peserta)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F6B4E))),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView.builder(
                controller: scrollCtrl,
                itemCount: globalBmt.databasePesertaTamroh.length,
                itemBuilder: (_, i) {
                  final p = globalBmt.databasePesertaTamroh[i];
                  return ListTile(
                    dense: true,
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFFE6F2EE),
                      child: Text('${i + 1}', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF0F6B4E))),
                    ),
                    title: Text('${p['nama']}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                    subtitle: Text('ID Peserta: ${p['id']}'),
                    trailing: const Icon(Icons.login, size: 18, color: Color(0xFF0F6B4E)),
                    onTap: () {
                      setState(() {
                        _idController.text = p['id'].toString();
                        _passController.text = '123456';
                      });
                      Navigator.pop(ctx);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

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
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: const Color(0xFFFFF8E6), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFD4AF37))),
                  child: const Text('EDISI TRIAL • PESERTA TABUNGAN UMROH (TAMROH)', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: Color(0xFF0F6B4E))),
                ),
                const SizedBox(height: 14),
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
                      Image.asset('assets/images/logo_yayasan.png', height: 66),
                      Container(width: 1.5, height: 48, margin: const EdgeInsets.symmetric(horizontal: 16), color: Colors.black12),
                      Image.asset('assets/images/logo_bmt.png', height: 66),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const Text('BMT Ash-Shirot Al Mustaqiem', textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF0F6B4E))),
                const SizedBox(height: 4),
                const Text(
                  '"${BmtController.taglineBmt}"',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic, fontWeight: FontWeight.w600, color: Colors.black87),
                ),
                const SizedBox(height: 22),
                TextField(
                  controller: _idController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'ID Peserta TAMROH (6 Digit)',
                    hintText: 'Contoh: 190338',
                    prefixIcon: const Icon(Icons.badge_outlined),
                    suffixIcon: IconButton(
                      tooltip: 'Cari ID Peserta',
                      icon: const Icon(Icons.list_alt, color: Color(0xFF0F6B4E)),
                      onPressed: _pilihDaftarPesertaTrial,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _passController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'PIN Trial (Default: 123456)',
                    prefixIcon: const Icon(Icons.lock_outline),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F6B4E), foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    onPressed: () {
                      final ok = globalBmt.loginPesertaTamroh(_idController.text, _passController.text);
                      if (!ok) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('ID Peserta TAMROH tidak ditemukan. Ketuk ikon daftar di kanan kolom ID.')));
                        return;
                      }
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainScreen()));
                    },
                    child: const Text('MASUK SEBAGAI PESERTA TAMROH', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(height: 10),
                TextButton.icon(
                  onPressed: _pilihDaftarPesertaTrial,
                  icon: const Icon(Icons.search, size: 17),
                  label: const Text('Cek Daftar 41 ID Peserta TAMROH', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600)),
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

  void _bukaDialogFeedbackTrial() {
    final saranCtrl = TextEditingController();
    String kategori = 'Kesesuaian Saldo TAMROH';
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlgState) => AlertDialog(
          title: const Text('Masukan Uji Coba (Trial)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F6B4E))),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                value: kategori,
                decoration: const InputDecoration(labelText: 'Kategori Masukan', border: OutlineInputBorder()),
                items: const [
                  DropdownMenuItem(value: 'Kesesuaian Saldo TAMROH', child: Text('Kesesuaian Saldo TAMROH')),
                  DropdownMenuItem(value: 'Usulan Fitur Baru', child: Text('Usulan Fitur Baru')),
                  DropdownMenuItem(value: 'Kendala / Bug Aplikasi', child: Text('Kendala / Bug Aplikasi')),
                ],
                onChanged: (v) => setDlgState(() => kategori = v!),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: saranCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Tulis catatan / saran Anda',
                  hintText: 'Contoh: Saldo sudah sesuai / Mohon tambah fitur...',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F6B4E), foregroundColor: Colors.white),
              icon: const Icon(Icons.copy, size: 16),
              label: const Text('Simpan & Salin ke WA'),
              onPressed: () {
                final teks = saranCtrl.text.trim().isEmpty ? 'Saldo TAMROH sesuai & aplikasi berjalan lancar.' : saranCtrl.text.trim();
                globalBmt.kirimMasukanTrial(kategori, teks);
                final formatWa = 'Assalamu\'alaikum Admin BMT Ash-Shirot.\n'
                    '*FEEDBACK TRIAL APLIKASI*\n'
                    '• Nama: ${globalBmt.namaAnggota}\n'
                    '• ID TAMROH: ${globalBmt.idPesertaTamroh}\n'
                    '• Kategori: $kategori\n'
                    '• Pesan: $teks';
                Clipboard.setData(ClipboardData(text: formatWa));
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Masukan tersimpan & teks laporan disalin! Silakan tempel (Paste) di grup WA TAMROH.')));
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: globalBmt,
      builder: (context, _) {
        final tamrohText = globalBmt.sembunyikanSaldo ? 'Rp •••••••' : globalBmt.formatRupiah(globalBmt.saldoTamroh);
        final double rasio = (globalBmt.saldoTamroh / globalBmt.targetPaketUmroh).clamp(0.0, 1.0);
        final String persenText = (rasio * 100).toStringAsFixed(1);

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 84),
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF8E6),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFD4AF37)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.science_outlined, size: 18, color: Color(0xFF0F6B4E)),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text('Mode Trial TAMROH: Silakan cek saldo & beri masukan sebelum rilis umum.', style: TextStyle(fontSize: 11.2, fontWeight: FontWeight.w600, color: Colors.black87)),
                  ),
                  TextButton(
                    style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 8), minimumSize: Size.zero, tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                    onPressed: _bukaDialogFeedbackTrial,
                    child: const Text('Feedback', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: Color(0xFF0F6B4E))),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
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
                      Expanded(
                        child: Text('Assalamu\'alaikum, ${globalBmt.namaAnggota}', style: const TextStyle(color: Colors.white70, fontSize: 12.5), overflow: TextOverflow.ellipsis),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: const Color(0xFFD4AF37), borderRadius: BorderRadius.circular(6)),
                        child: Text('ID ${globalBmt.idPesertaTamroh}', style: const TextStyle(color: Colors.black87, fontSize: 11, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text('Saldo Tabungan Umroh (TAMROH)', style: TextStyle(color: Colors.white, fontSize: 13)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(tamrohText, style: const TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold)),
                      IconButton(
                        icon: Icon(globalBmt.sembunyikanSaldo ? Icons.visibility_off : Icons.visibility, color: Colors.white70),
                        onPressed: globalBmt.toggleSaldo,
                      ),
                    ],
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: rasio,
                      minHeight: 6,
                      backgroundColor: Colors.white24,
                      valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFD4AF37)),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Progres Umroh: $persenText%', style: const TextStyle(color: Color(0xFFD4AF37), fontSize: 11, fontWeight: FontWeight.bold)),
                      const Text('Data per 10 Nov 2026', style: TextStyle(color: Colors.white70, fontSize: 11)),
                    ],
                  ),
                  const Divider(color: Colors.white24, height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Tabungan BMT: ${globalBmt.formatRupiah(globalBmt.saldoTabungan)}', style: const TextStyle(color: Colors.white, fontSize: 11.5)),
                      Text('ZISWAF: ${globalBmt.formatRupiah(globalBmt.totalKontribusiZiswaf)}', style: const TextStyle(color: Color(0xFFD4AF37), fontSize: 11.5, fontWeight: FontWeight.bold)),
                    ],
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
                _menuItem(context, Icons.flight_takeoff, 'TAMROH\n(Umroh)', () => Navigator.push(context, MaterialPageRoute(builder: (_) => TabunganUmrohScreen(controller: globalBmt))), isHighlight: true),
                _menuItem(context, Icons.savings, 'Simpanan\nPokok', () => Navigator.push(context, MaterialPageRoute(builder: (_) => SimpananPokokScreen(controller: globalBmt)))),
                _menuItem(context, Icons.account_balance_wallet, 'Deposito\nSyariah', () => Navigator.push(context, MaterialPageRoute(builder: (_) => DepositoScreen(controller: globalBmt)))),
                _menuItem(context, Icons.outbox, 'Penarikan\n& Transfer', () => Navigator.push(context, MaterialPageRoute(builder: (_) => PenarikanDanaScreen(controller: globalBmt)))),
              ],
            ),
            const SizedBox(height: 22),
            const Text('Simulasi Pembiayaan (4 Akad)', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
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
                _menuItem(context, Icons.calculate, 'Kalkulator &\nBayar Zakat', () => Navigator.push(context, MaterialPageRoute(builder: (_) => ZakatScreen(controller: globalBmt))), isHighlight: true),
                _menuItem(context, Icons.volunteer_activism, 'Infak &\nSedekah', () => Navigator.push(context, MaterialPageRoute(builder: (_) => InfakWakafScreen(controller: globalBmt, isWakaf: false))), isHighlight: true),
                _menuItem(context, Icons.mosque, 'Wakaf\nTunai', () => Navigator.push(context, MaterialPageRoute(builder: (_) => InfakWakafScreen(controller: globalBmt, isWakaf: true))), isHighlight: true),
                _menuItem(context, Icons.fact_check, 'Laporan\nPenyaluran', () => Navigator.push(context, MaterialPageRoute(builder: (_) => LaporanMaalScreen(controller: globalBmt))), isHighlight: true),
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
                _menuItem(context, Icons.rate_review, 'Masukan\nTrial', _bukaDialogFeedbackTrial),
                _menuItem(context, Icons.auto_awesome, 'Filosofi\nLogo BMT', () => Navigator.push(context, MaterialPageRoute(builder: (_) => FilosofiLogoScreen(controller: globalBmt)))),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _menuItem(BuildContext context, IconData icon, String label, VoidCallback onTap, {bool isHighlight = false}) {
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
                color: isHighlight ? const Color(0xFFFFF8E6) : const Color(0xFFE6F2EE),
                borderRadius: BorderRadius.circular(14),
                border: isHighlight ? Border.all(color: const Color(0xFFD4AF37)) : null,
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
