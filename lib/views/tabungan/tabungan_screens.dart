import 'package:flutter/material.dart';
import '../../providers/bmt_controller.dart';

class SimpananPokokScreen extends StatelessWidget {
  final BmtController controller;
  const SimpananPokokScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simpanan Pokok & Wajib')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: const Color(0xFF0F6B4E), borderRadius: BorderRadius.circular(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Akumulasi Simpanan Pokok & Wajib', style: TextStyle(color: Colors.white70, fontSize: 13)),
                const SizedBox(height: 6),
                Text(
                  controller.formatRupiah(controller.simpananPokok + controller.simpananWajib),
                  style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
                ),
                const Divider(color: Colors.white24, height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Pokok: ${controller.formatRupiah(controller.simpananPokok)}', style: const TextStyle(color: Colors.white, fontSize: 12.5)),
                    Text('Wajib: ${controller.formatRupiah(controller.simpananWajib)}', style: const TextStyle(color: Color(0xFFD4AF37), fontSize: 12.5, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text('Mutasi Simpanan Anggota', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...controller.riwayatSimpanan.map((item) => Card(
                child: ListTile(
                  leading: const CircleAvatar(backgroundColor: Color(0xFFE6F2EE), child: Icon(Icons.check_circle, color: Color(0xFF0F6B4E))),
                  title: Text('${item['jenis']} - ${item['keterangan']}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5)),
                  subtitle: Text('${item['tanggal']} • ${item['status']}'),
                  trailing: Text(controller.formatRupiah(item['nominal']), style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F6B4E))),
                ),
              )),
        ],
      ),
    );
  }
}

class DepositoScreen extends StatefulWidget {
  final BmtController controller;
  const DepositoScreen({super.key, required this.controller});

  @override
  State<DepositoScreen> createState() => _DepositoScreenState();
}

class _DepositoScreenState extends State<DepositoScreen> {
  final _nominalCtrl = TextEditingController(text: '1000000');
  int _tenor = 3;

  String get _nisbah {
    if (_tenor == 3) return '60% Anggota : 40% BMT';
    if (_tenor == 6) return '65% Anggota : 35% BMT';
    return '70% Anggota : 30% BMT';
  }

  void _bukaAkadDialog() {
    final nominal = int.tryParse(_nominalCtrl.text.replaceAll('.', '')) ?? 0;
    if (nominal < 500000) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Minimal penempatan Deposito Rp 500.000')));
      return;
    }
    bool setujuAkad = false;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Akad Mudharabah Mutlaqah', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF0F6B4E))),
              const Divider(),
              Text('Nominal Penempatan: ${widget.controller.formatRupiah(nominal)}', style: const TextStyle(fontWeight: FontWeight.bold)),
              Text('Jangka Waktu: $_tenor Bulan'),
              Text('Nisbah Bagi Hasil: $_nisbah'),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: const Color(0xFFF4F7F5), borderRadius: BorderRadius.circular(10)),
                child: const Text(
                  'Bismillahirrahmanirrahim. Saya selaku Shahibul Maal menyerahkan dana tersebut kepada BMT Ash-Shirot Al Mustaqiem selaku Mudharib untuk dikelola sesuai prinsip Syariah dengan nisbah bagi hasil yang disepakati.',
                  style: TextStyle(fontSize: 12.5, height: 1.4),
                ),
              ),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: setujuAkad,
                onChanged: (val) => setModalState(() => setujuAkad = val ?? false),
                title: const Text('Saya menyetujui Akad Deposito Syariah ini', style: TextStyle(fontSize: 13)),
              ),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F6B4E), foregroundColor: Colors.white),
                  onPressed: setujuAkad
                      ? () {
                          widget.controller.ajukanDeposito(nominal: nominal, tenorBulan: _tenor, nisbah: _nisbah);
                          Navigator.pop(ctx);
                          setState(() {});
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Akad disetujui & Deposito Syariah aktif!')));
                        }
                      : null,
                  child: const Text('SETUJUI AKAD & BUKA DEPOSITO'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Deposito Syariah')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Buka Simpanan Berjangka Baru', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  TextField(controller: _nominalCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Nominal Penempatan (Rp)', border: OutlineInputBorder())),
                  const SizedBox(height: 12),
                  DropdownButtonFormField(
                    value: _tenor,
                    decoration: const InputDecoration(labelText: 'Jangka Waktu / Tenor', border: OutlineInputBorder()),
                    items: List.of({
                      const DropdownMenuItem(value: 3, child: Text('3 Bulan (Nisbah 60:40)')),
                      const DropdownMenuItem(value: 6, child: Text('6 Bulan (Nisbah 65:35)')),
                      const DropdownMenuItem(value: 12, child: Text('12 Bulan (Nisbah 70:30)')),
                    }),
                    onChanged: (v) => setState(() => _tenor = (v as int?) ?? 3),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F6B4E), foregroundColor: Colors.white),
                      onPressed: _bukaAkadDialog,
                      icon: const Icon(Icons.description_outlined),
                      label: const Text('LANJUT KE AKAD SYARIAH'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text('Daftar Deposito Aktif', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          if (widget.controller.daftarDeposito.isEmpty)
            const Padding(padding: EdgeInsets.symmetric(vertical: 20), child: Center(child: Text('Belum ada Deposito Syariah', style: TextStyle(color: Colors.black54))))
          else
            ...widget.controller.daftarDeposito.map((d) => Card(
                  child: ListTile(
                    leading: const Icon(Icons.account_balance_wallet, color: Color(0xFF0F6B4E)),
                    title: Text('${d['nominal']} (${d['tenor']})', style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('Nisbah: ${d['nisbah']}\n${d['tanggal']} • ${d['status']}'),
                    isThreeLine: true,
                  ),
                )),
        ],
      ),
    );
  }
}

class PenarikanDanaScreen extends StatefulWidget {
  final BmtController controller;
  const PenarikanDanaScreen({super.key, required this.controller});

  @override
  State<PenarikanDanaScreen> createState() => _PenarikanDanaScreenState();
}

class _PenarikanDanaScreenState extends State<PenarikanDanaScreen> {
  final _nominalCtrl = TextEditingController();
  final _tujuanCtrl = TextEditingController();
  String _metode = 'Ambil Tunai di Kantor BMT';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Penarikan Dana')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: const Color(0xFFE6F2EE), borderRadius: BorderRadius.circular(12)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Saldo Tersedia:', style: TextStyle(fontWeight: FontWeight.w600)),
                Text(widget.controller.formatRupiah(widget.controller.saldoTabungan), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF0F6B4E))),
              ],
            ),
          ),
          const SizedBox(height: 16),
          TextField(controller: _nominalCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Nominal Penarikan (Rp)', border: OutlineInputBorder())),
          const SizedBox(height: 12),
          DropdownButtonFormField(
            value: _metode,
            decoration: const InputDecoration(labelText: 'Metode Pencairan', border: OutlineInputBorder()),
            items: List.of({
              const DropdownMenuItem(value: 'Ambil Tunai di Kantor BMT', child: Text('Ambil Tunai di Kantor BMT')),
              const DropdownMenuItem(value: 'Transfer Rekening Bank', child: Text('Transfer Rekening Bank')),
            }),
            onChanged: (v) => setState(() => _metode = v.toString()),
          ),
          const SizedBox(height: 12),
          TextField(controller: _tujuanCtrl, decoration: const InputDecoration(labelText: 'No. Rekening Bank / Keterangan', border: OutlineInputBorder())),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F6B4E), foregroundColor: Colors.white),
              onPressed: () {
                final nominal = int.tryParse(_nominalCtrl.text) ?? 0;
                if (!widget.controller.ajukanPenarikan(nominal: nominal, metode: _metode, tujuan: _tujuanCtrl.text.isEmpty ? 'Kantor BMT' : _tujuanCtrl.text)) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Saldo tidak mencukupi / nominal salah')));
                  return;
                }
                _nominalCtrl.clear();
                _tujuanCtrl.clear();
                setState(() {});
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Pengajuan penarikan berhasil!')));
              },
              child: const Text('AJUKAN PENARIKAN DANA'),
            ),
          ),
          const SizedBox(height: 20),
          ...widget.controller.riwayatPenarikan.map((r) => Card(
                child: ListTile(
                  leading: const Icon(Icons.outbox, color: Color(0xFF0F6B4E)),
                  title: Text('${r['nominal']}', style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${r['metode']} (${r['tujuan']})\n${r['tanggal']} • ${r['status']}'),
                  isThreeLine: true,
                ),
              )),
        ],
      ),
    );
  }
}

class PindahBukuScreen extends StatefulWidget {
  final BmtController controller;
  const PindahBukuScreen({super.key, required this.controller});

  @override
  State<PindahBukuScreen> createState() => _PindahBukuScreenState();
}

class _PindahBukuScreenState extends State<PindahBukuScreen> {
  final _rekCtrl = TextEditingController();
  final _namaCtrl = TextEditingController();
  final _nominalCtrl = TextEditingController();
  final _catatanCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pindah Buku Anggota')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: const Color(0xFFE6F2EE), borderRadius: BorderRadius.circular(12)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Saldo Sumber:', style: TextStyle(fontWeight: FontWeight.w600)),
                Text(widget.controller.formatRupiah(widget.controller.saldoTabungan), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF0F6B4E))),
              ],
            ),
          ),
          const SizedBox(height: 16),
          TextField(controller: _rekCtrl, decoration: const InputDecoration(labelText: 'No. Rekening / ID Anggota Tujuan', border: OutlineInputBorder())),
          const SizedBox(height: 12),
          TextField(controller: _namaCtrl, decoration: const InputDecoration(labelText: 'Nama Anggota Penerima', border: OutlineInputBorder())),
          const SizedBox(height: 12),
          TextField(controller: _nominalCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Nominal Transfer (Rp)', border: OutlineInputBorder())),
          const SizedBox(height: 12),
          TextField(controller: _catatanCtrl, decoration: const InputDecoration(labelText: 'Catatan (Opsional)', border: OutlineInputBorder())),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F6B4E), foregroundColor: Colors.white),
              onPressed: () {
                final nominal = int.tryParse(_nominalCtrl.text) ?? 0;
                if (_rekCtrl.text.isEmpty || _namaCtrl.text.isEmpty || !widget.controller.ajukanPindahBuku(nominal: nominal, noRekTujuan: _rekCtrl.text, namaPenerima: _namaCtrl.text, catatan: _catatanCtrl.text)) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Periksa data penerima dan kecukupan saldo')));
                  return;
                }
                _rekCtrl.clear();
                _namaCtrl.clear();
                _nominalCtrl.clear();
                _catatanCtrl.clear();
                setState(() {});
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Pindah buku berhasil!')));
              },
              child: const Text('KIRIM PINDAH BUKU'),
            ),
          ),
          const SizedBox(height: 20),
          ...widget.controller.riwayatPindahBuku.map((p) => Card(
                child: ListTile(
                  leading: const Icon(Icons.swap_horiz, color: Color(0xFF0F6B4E)),
                  title: Text('${p['nominal']} -> ${p['penerima']}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5)),
                  subtitle: Text('Catatan: ${p['catatan']}\n${p['tanggal']} • ${p['status']}'),
                  isThreeLine: true,
                ),
              )),
        ],
      ),
    );
  }
}
