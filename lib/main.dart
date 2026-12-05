import 'package:flutter/material.dart';
import 'providers/bmt_controller.dart';
import 'views/tabungan/tabungan_screens.dart';
import 'views/transaksi/pembiayaan_screens.dart';
import 'views/profile/profile_screen.dart';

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
  final _idController = TextEditingController();
  final _passController = TextEditingController();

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
                const CircleAvatar(
                  radius: 42,
                  backgroundColor: Color(0xFF0F6B4E),
                  child: Icon(Icons.account_balance, size: 44, color: Color(0xFFD4AF37)),
                ),
                const SizedBox(height: 16),
                const Text('BMT Ash-Shirot Al Mustaqiem', textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF0F6B4E))),
                const SizedBox(height: 4),
                const Text('Layanan Keuangan & Pembiayaan Syariah', style: TextStyle(fontSize: 13, color: Colors.black54)),
                const SizedBox(height: 32),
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
      TransaksiListScreen(controller: globalBmt),
      ProfileScreen(
        controller: globalBmt,
        onLogout: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen())),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('BMT Ash-Shirot Al Mustaqiem', style: TextStyle(fontSize: 17)),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Tidak ada notifikasi baru saat ini')));
            },
          ),
        ],
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Beranda'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), selectedIcon: Icon(Icons.receipt_long), label: 'Transaksi'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: globalBmt,
      builder: (context, _) {
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Kartu Ringkasan Saldo
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF0F6B4E), Color(0xFF178F68)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Assalamu\'alaikum, ${globalBmt.namaAnggota}', style: const TextStyle(color: Colors.white70, fontSize: 13)),
                  const SizedBox(height: 8),
                  const Text('Total Saldo Tabungan', style: TextStyle(color: Colors.white, fontSize: 14)),
                  const SizedBox(height: 4),
                  Text(globalBmt.formatRupiah(globalBmt.saldoTabungan), style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
                  const Divider(color: Colors.white24, height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Simpanan Pokok: ${globalBmt.formatRupiah(globalBmt.simpananPokok)}', style: const TextStyle(color: Colors.white, fontSize: 12)),
                      Text('Deposito: ${globalBmt.formatRupiah(globalBmt.saldoDeposito)}', style: const TextStyle(color: Colors.white, fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Banner Informasi BMT
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: const Color(0xFFFFF8E6), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFD4AF37))),
              child: const Row(
                children: [
                  Icon(Icons.campaign, color: Color(0xFF0F6B4E)),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Info BMT: Pembukaan Deposito Syariah kini tersedia dengan nisbah bagi hasil hingga 70:30.',
                      style: TextStyle(fontSize: 12, color: Colors.black87),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text('Layanan Simpanan & Tabungan', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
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
            const SizedBox(height: 24),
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
          ],
        );
      },
    );
  }

  Widget _menuItem(BuildContext context, IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 76,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: const Color(0xFFE6F2EE), borderRadius: BorderRadius.circular(14)),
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
