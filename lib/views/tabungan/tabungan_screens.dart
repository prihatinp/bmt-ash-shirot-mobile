import 'package:flutter/material.dart';
import '../../providers/bmt_controller.dart';

class TabunganUmrohScreen extends StatefulWidget {
  final BmtController controller;
  const TabunganUmrohScreen({super.key, required this.controller});

  @override
  State<TabunganUmrohScreen> createState() => _TabunganUmrohScreenState();
}

class _TabunganUmrohScreenState extends State<TabunganUmrohScreen> {
  final _nominalCtrl = TextEditingController(text: '500000');
  bool _potongSaldoTabungan = false;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final saldo = widget.controller.saldoTamroh;
        final target = widget.controller.targetPaketUmroh;
        final double rasio = (saldo / target).clamp(0.0, 1.0);
        final String persenText = (rasio * 100).toStringAsFixed(1);

        return Scaffold(
          appBar: AppBar(title: const Text('TAMROH (Tabungan Umroh)')),
          body: ListView(
            padding: const EdgeInsets.all(16),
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
                        const Text('TABUNGAN UMROH YAYASAN', style: TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.bold, fontSize: 12)),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(6)),
                          child: Text('ID Peserta: ${widget.controller.idPesertaTamroh}', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(widget.controller.formatRupiah(saldo), style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text('Peserta: ${widget.controller.namaAnggota}', style: const TextStyle(color: Colors.white70, fontSize: 12.5, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 14),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: rasio,
                        minHeight: 9,
                        backgroundColor: Colors.white24,
                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFD4AF37)),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Progres: $persenText%', style: const TextStyle(color: Color(0xFFD4AF37), fontSize: 11.5, fontWeight: FontWeight.bold)),
                        Text('Estimasi Paket: ${widget.controller.formatRupiah(target)}', style: const TextStyle(color: Colors.white70, fontSize: 11.5)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Simulasi Tambah Setoran TAMROH', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      const Text('Gunakan form ini untuk menguji pencatatan setoran umroh.', style: TextStyle(fontSize: 12, color: Colors.black54)),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _nominalCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Nominal Setoran Umroh (Rp)', border: OutlineInputBorder()),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        children: [250000, 500000, 1000000, 2500000].map((nom) {
                          return ActionChip(
                            label: Text(widget.controller.formatRupiah(nom), style: const TextStyle(fontSize: 11.5)),
                            onPressed: () => setState(() => _nominalCtrl.text = nom.toString()),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 8),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Potong dari Saldo Tabungan BMT', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                        subtitle: const Text('Jika OFF: Setor Tunai / Transfer Admin Umroh'),
                        value: _potongSaldoTabungan,
                        onChanged: (v) => setState(() => _potongSaldoTabungan = v),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F6B4E), foregroundColor: Colors.white),
                          onPressed: () {
                            final nom = int.tryParse(_nominalCtrl.text.replaceAll('.', '')) ?? 0;
                            final ok = widget.controller.setorTamroh(
                              nominal: nom,
                              metode: _potongSaldoTabungan ? 'Potong Tabungan BMT' : 'Transfer / Setor Admin Umroh',
                              potongSaldoTabungan: _potongSaldoTabungan,
                            );
                            if (!ok) {
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Nominal tidak valid atau saldo tabungan BMT kurang')));
                              return;
                            }
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Simulasi setoran TAMROH berhasil ditambahkan!')));
                          },
                          icon: const Icon(Icons.mosque),
                          label: const Text('SIMULASI SETOR TAMROH', style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Text('Mutasi Rekening TAMROH', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              ...widget.controller.riwayatTamroh.map((item) => Card(
                    child: ListTile(
                      leading: const CircleAvatar(backgroundColor: Color(0xFFE6F2EE), child: Icon(Icons.flight_takeoff, color: Color(0xFF0F6B4E))),
                      title: Text('${item['keterangan']}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                      subtitle: Text('${item['tanggal']} • ${item['status']}'),
                      trailing: Text('+${widget.controller.formatRupiah(item['masuk'])}', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F6B4E))),
                    ),
                  )),
            ],
          ),
        );
      },
    );
  }
}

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
                const Text('Simulasi Simpanan Pokok & Wajib BMT', style: TextStyle(color: Colors.white70, fontSize: 13)),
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
          const Text('Ketentuan Simpanan Anggota BMT', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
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
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Simulasi Deposito Syariah berhasil dibuat!')));
                        }
                      : null,
                  child: const Text('SETUJUI AKAD & SIMULASI DEPOSITO'),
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
                  const Text('Simulasi Simpanan Berjangka Baru', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  TextField(controller: _nominalCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Nominal Penempatan (Rp)', border: OutlineInputBorder())),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<int>(
                    value: _tenor,
                    decoration: const InputDecoration(labelText: 'Jangka Waktu / Tenor', border: OutlineInputBorder()),
                    items: const [
                      DropdownMenuItem(value: 3, child: Text('3 Bulan (Nisbah 60:40)')),
                      DropdownMenuItem(value: 6, child: Text('6 Bulan (Nisbah 65:35)')),
                      DropdownMenuItem(value: 12, child: Text('12 Bulan (Nisbah 70:30)')),
                    ],
                    onChanged: (v) => setState(() => _tenor = v ?? 3),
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
            const Padding(padding: EdgeInsets.symmetric(vertical: 20), child: Center(child: Text('Belum ada simulasi Deposito Syariah', style: TextStyle(color: Colors.black54))))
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
      appBar: AppBar(title: const Text('Penarikan & Transfer Dana')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: const Color(0xFFE6F2EE), borderRadius: BorderRadius.circular(12)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Saldo Tabungan BMT:', style: TextStyle(fontWeight: FontWeight.w600)),
                Text(widget.controller.formatRupiah(widget.controller.saldoTabungan), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF0F6B4E))),
              ],
            ),
          ),
          const SizedBox(height: 16),
          TextField(controller: _nominalCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Nominal Penarikan (Rp)', border: OutlineInputBorder())),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _metode,
            decoration: const InputDecoration(labelText: 'Metode Pencairan', border: OutlineInputBorder()),
            items: const [
              DropdownMenuItem(value: 'Ambil Tunai di Kantor BMT', child: Text('Ambil Tunai di Kantor BMT')),
              DropdownMenuItem(value: 'Transfer Rekening Bank', child: Text('Transfer Rekening Bank')),
            ],
            onChanged: (v) => setState(() => _metode = v!),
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
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Saldo tabungan BMT tidak mencukupi / nominal salah')));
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
        ],
      ),
    );
  }
}
