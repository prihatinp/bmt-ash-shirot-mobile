import 'package:flutter/material.dart';
import '../../providers/bmt_controller.dart';
import '../info/produk_info_screens.dart';

class ProfileScreen extends StatefulWidget {
  final BmtController controller;
  final VoidCallback onLogout;
  const ProfileScreen({super.key, required this.controller, required this.onLogout});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  void _dialogUbahHp() {
    final ctrl = TextEditingController(text: widget.controller.noHp);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Ubah Nomor HP'),
        content: TextField(controller: ctrl, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'Nomor HP Baru')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              if (ctrl.text.isNotEmpty) {
                widget.controller.updateNoHp(ctrl.text);
                setState(() {});
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Nomor HP berhasil diperbarui')));
              }
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  void _dialogUbahSandi() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Ubah Kata Sandi / PIN'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(obscureText: true, decoration: InputDecoration(labelText: 'Kata Sandi Lama')),
            SizedBox(height: 8),
            TextField(obscureText: true, decoration: InputDecoration(labelText: 'Kata Sandi Baru')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Kata sandi akun berhasil diubah')));
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: Color(0xFF0F6B4E),
            borderRadius: BorderRadius.all(Radius.circular(18)),
            boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('KARTU ANGGOTA DIGITAL', style: TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1)),
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                    child: Row(
                      children: [
                        Image.asset('assets/images/logo_yayasan.png', height: 28),
                        const SizedBox(width: 6),
                        Image.asset('assets/images/logo_bmt.png', height: 28),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(widget.controller.namaAnggota, style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('ID Anggota: ${widget.controller.noAnggota}', style: const TextStyle(color: Colors.white70, fontSize: 13)),
              const SizedBox(height: 12),
              const Text('BMT Ash-Shirot Al Mustaqiem', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
              const Text(BmtController.taglineBmt, style: TextStyle(color: Color(0xFFD4AF37), fontSize: 11, fontStyle: FontStyle.italic)),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.verified_user, color: Color(0xFF0F6B4E)),
                title: const Text('Status Verifikasi (KYC)'),
                trailing: Text(widget.controller.statusKyc, style: const TextStyle(color: Color(0xFF0F6B4E), fontWeight: FontWeight.bold)),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.badge_outlined, color: Color(0xFF0F6B4E)),
                title: const Text('Unit / Bagian'),
                subtitle: Text(widget.controller.jabatanUnit),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.phone_android, color: Color(0xFF0F6B4E)),
                title: const Text('Nomor HP Terdaftar'),
                subtitle: Text(widget.controller.noHp),
                trailing: TextButton(onPressed: _dialogUbahHp, child: const Text('Ubah')),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.lock_reset, color: Color(0xFF0F6B4E)),
                title: const Text('Keamanan Akun'),
                subtitle: const Text('Ubah Kata Sandi / PIN Transaksi'),
                trailing: const Icon(Icons.chevron_right),
                onTap: _dialogUbahSandi,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14), side: const BorderSide(color: Color(0xFFD4AF37))),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Image.asset('assets/images/logo_bmt.png', height: 42),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Filosofi Logo BMT Ash-Shirot', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF0F6B4E))),
                          Text('"${BmtController.taglineBmt}"', style: TextStyle(fontSize: 11.5, fontStyle: FontStyle.italic, color: Colors.black87)),
                        ],
                      ),
                    ),
                  ],
                ),
                const Divider(height: 18),
                const Text(
                  'Memadukan Bintang Segi Delapan (pilar Maal & Tamwil), Mihrab (landasan syariah), Panah Emas (pertumbuhan ekonomi halal), dan Jalur Lurus menuju gerbang (Ash-Shiroth Al-Mustaqiem).',
                  style: TextStyle(fontSize: 12.2, color: Colors.black87, height: 1.4),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FilosofiLogoScreen(controller: widget.controller))),
                    icon: const Icon(Icons.menu_book, size: 16),
                    label: const Text('Selengkapnya >', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        SizedBox(
          height: 48,
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(foregroundColor: Colors.red, side: const BorderSide(color: Colors.red)),
            onPressed: widget.onLogout,
            icon: const Icon(Icons.logout),
            label: const Text('KELUAR AKUN'),
          ),
        ),
      ],
    );
  }
}

class NotifikasiScreen extends StatelessWidget {
  final BmtController controller;
  const NotifikasiScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifikasi BMT')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: controller.notifikasi.length,
        itemBuilder: (context, idx) {
          final n = controller.notifikasi[idx];
          return Card(
            child: ListTile(
              leading: const CircleAvatar(backgroundColor: Color(0xFFE6F2EE), child: Icon(Icons.notifications_active, color: Color(0xFF0F6B4E))),
              title: Text('${n['judul']}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              subtitle: Text('${n['pesan']}\n${n['waktu']}'),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}
