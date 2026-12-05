import 'package:flutter/material.dart';
import '../../providers/bmt_controller.dart';

class ProfileScreen extends StatelessWidget {
  final BmtController controller;
  final VoidCallback onLogout;
  const ProfileScreen({super.key, required this.controller, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Kartu Anggota Digital BMT
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF0B4F39), Color(0xFF147A59)]),
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('KARTU ANGGOTA DIGITAL', style: TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1)),
                  const Icon(Icons.qr_code_2, color: Colors.white, size: 36),
                ],
              ),
              const SizedBox(height: 16),
              Text(controller.namaAnggota, style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('ID Anggota: ${controller.noAnggota}', style: const TextStyle(color: Colors.white70, fontSize: 13)),
              const SizedBox(height: 12),
              const Text('BMT Ash-Shirot Al Mustaqiem', style: TextStyle(color: Colors.white, fontSize: 12)),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.verified_user, color: Color(0xFF0F6B4E)),
                title: const Text('Status Verifikasi (KYC)'),
                trailing: Text(controller.statusKyc, style: const TextStyle(color: Color(0xFF0F6B4E), fontWeight: FontWeight.bold)),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.badge_outlined, color: Color(0xFF0F6B4E)),
                title: const Text('Kategori Keanggotaan'),
                subtitle: Text(controller.unitKerja),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.phone_android, color: Color(0xFF0F6B4E)),
                title: const Text('Nomor HP Terdaftar'),
                subtitle: Text(controller.noHp),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: 48,
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(foregroundColor: Colors.red, side: const BorderSide(color: Colors.red)),
            onPressed: onLogout,
            icon: const Icon(Icons.logout),
            label: const Text('KELUAR AKUN'),
          ),
        ),
      ],
    );
  }
}
