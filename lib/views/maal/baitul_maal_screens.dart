import 'package:flutter/material.dart';
import '../../providers/bmt_controller.dart';

class ZakatScreen extends StatefulWidget {
  final BmtController controller;
  const ZakatScreen({super.key, required this.controller});

  @override
  State<ZakatScreen> createState() => _ZakatScreenState();
}

class _ZakatScreenState extends State<ZakatScreen> {
  final _penghasilanCtrl = TextEditingController(text: '10000000');
  String _jenisZakat = 'Zakat Penghasilan (Profesi)';
  bool _potongSaldo = false;

  int get _penghasilan => int.tryParse(_penghasilanCtrl.text.replaceAll('.', '')) ?? 0;
  bool get _wajibZakat => _penghasilan >= 7140000;
  int get _nominalZakat => (_penghasilan * 0.025).round();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kalkulator & Bayar Zakat')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: const Color(0xFF0F6B4E), borderRadius: BorderRadius.circular(14)),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Baitul Maal Ash-Shirot Al Mustaqiem', style: TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.bold, fontSize: 13)),
                SizedBox(height: 4),
                Text('Dana Zakat dikelola terpisah 100% dari kas bisnis koperasi dan disalurkan khusus kepada 8 golongan Asnaf (Mustahik).', style: TextStyle(color: Colors.white, fontSize: 12, height: 1.4)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            value: _jenisZakat,
            decoration: const InputDecoration(labelText: 'Jenis Zakat', border: OutlineInputBorder()),
            items: const [
              DropdownMenuItem(value: 'Zakat Penghasilan (Profesi)', child: Text('Zakat Penghasilan / Profesi (2,5%)')),
              DropdownMenuItem(value: 'Zakat Maal (Tabungan/Emas)', child: Text('Zakat Maal / Harta Simpanan (2,5%)')),
            ],
            onChanged: (v) => setState(() => _jenisZakat = v!),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _penghasilanCtrl,
            keyboardType: TextInputType.number,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(labelText: 'Total Penghasilan / Harta Bersih (Rp)', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 14),
          Card(
            color: const Color(0xFFF4F7F5),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Status Nisab (Rp 7.140.000/bln):', style: TextStyle(fontSize: 12.5)),
                      Text(_wajibZakat ? 'Mencapai Nisab' : 'Di Bawah Nisab', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12.5, color: _wajibZakat ? const Color(0xFF0F6B4E) : Colors.orange)),
                    ],
                  ),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Kewajiban Zakat (2,5%):', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(widget.controller.formatRupiah(_nominalZakat), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0F6B4E))),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Potong langsung dari Saldo Tabungan', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600)),
            subtitle: Text('Jika OFF: Transfer Rekening Baitul Maal (Saldo Tabungan: ${widget.controller.formatRupiah(widget.controller.saldoTabungan)})'),
            value: _potongSaldo,
            onChanged: (v) => setState(() => _potongSaldo = v),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F6B4E), foregroundColor: Colors.white),
              onPressed: () {
                final ok = widget.controller.salurkanZiswaf(
                  jenis: 'Zakat',
                  program: _jenisZakat,
                  nominal: _nominalZakat,
                  potongSaldoTabungan: _potongSaldo,
                );
                if (!ok) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Saldo tabungan tidak mencukupi (matikan potong saldo untuk simulasi transfer)')));
                  return;
                }
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Jazakumullahu khairan, simulasi Zakat Anda tercatat!')));
              },
              child: const Text('SIMULASI TUNAIKAN ZAKAT', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}

class InfakWakafScreen extends StatefulWidget {
  final BmtController controller;
  final bool isWakaf;
  const InfakWakafScreen({super.key, required this.controller, this.isWakaf = false});

  @override
  State<InfakWakafScreen> createState() => _InfakWakafScreenState();
}

class _InfakWakafScreenState extends State<InfakWakafScreen> {
  final _nominalCtrl = TextEditingController(text: '50000');
  late String _program;
  bool _potongSaldo = false;

  @override
  void initState() {
    super.initState();
    _program = widget.isWakaf
        ? 'Wakaf Tunai Pengembangan Aset Yayasan'
        : 'Infak Jumat Berkah & Santunan Yatim';
  }

  @override
  Widget build(BuildContext context) {
    final judul = widget.isWakaf ? 'Wakaf Tunai / Produktif' : 'Infak & Sedekah Sosial';
    final opsiProgram = widget.isWakaf
        ? [
            'Wakaf Tunai Pengembangan Aset Yayasan',
            'Wakaf Sarana Pendidikan & Dakwah',
            'Wakaf Modal Bergulir Usaha Dhuafa',
          ]
        : [
            'Infak Jumat Berkah & Santunan Yatim',
            'Beasiswa Pendidikan Santri Dhuafa',
            'Dana Sosial Kesehatan & Kebencanaan',
          ];

    return Scaffold(
      appBar: AppBar(title: Text(judul)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DropdownButtonFormField<String>(
            value: _program,
            decoration: const InputDecoration(labelText: 'Pilih Program Penyaluran', border: OutlineInputBorder()),
            items: opsiProgram.map((p) => DropdownMenuItem(value: p, child: Text(p, style: const TextStyle(fontSize: 13)))).toList(),
            onChanged: (v) => setState(() => _program = v!),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _nominalCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Nominal Setoran (Rp)', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: [25000, 50000, 100000, 250000].map((nom) {
              return ActionChip(
                label: Text(widget.controller.formatRupiah(nom), style: const TextStyle(fontSize: 12)),
                onPressed: () => setState(() => _nominalCtrl.text = nom.toString()),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Potong langsung dari Saldo Tabungan', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600)),
            subtitle: Text('Jika OFF: Transfer Rekening Baitul Maal (Saldo: ${widget.controller.formatRupiah(widget.controller.saldoTabungan)})'),
            value: _potongSaldo,
            onChanged: (v) => setState(() => _potongSaldo = v),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F6B4E), foregroundColor: Colors.white),
              onPressed: () {
                final nom = int.tryParse(_nominalCtrl.text) ?? 0;
                final ok = widget.controller.salurkanZiswaf(
                  jenis: widget.isWakaf ? 'Wakaf Tunai' : 'Infak & Sedekah',
                  program: _program,
                  nominal: nom,
                  potongSaldoTabungan: _potongSaldo,
                );
                if (!ok) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Periksa nominal atau matikan potong saldo tabungan')));
                  return;
                }
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Alhamdulillah, simulasi ${widget.isWakaf ? "Wakaf" : "Infak"} Anda dicatat!')));
              },
              child: Text(widget.isWakaf ? 'SIMULASI SETOR WAKAF TUNAI' : 'SIMULASI SALURKAN INFAK', style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 24),
          const Text('Riwayat Kontribusi ZISWAF Anda', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          if (widget.controller.riwayatZiswaf.isEmpty)
            const Text('Belum ada simulasi ZISWAF pada sesi ini.', style: TextStyle(color: Colors.black54, fontSize: 12.5))
          else
            ...widget.controller.riwayatZiswaf.map((z) => Card(
                  child: ListTile(
                    leading: const CircleAvatar(backgroundColor: Color(0xFFE6F2EE), child: Icon(Icons.volunteer_activism, color: Color(0xFF0F6B4E))),
                    title: Text('${z['jenis']} - ${z['program']}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                    subtitle: Text('${z['tanggal']} • ${z['metode']}'),
                    trailing: Text(widget.controller.formatRupiah(z['nominal']), style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F6B4E))),
                  ),
                )),
        ],
      ),
    );
  }
}

class LaporanMaalScreen extends StatelessWidget {
  final BmtController controller;
  const LaporanMaalScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Laporan Penyaluran Baitul Maal')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: const Color(0xFF0F6B4E), borderRadius: BorderRadius.circular(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Total Simulasi Kontribusi ZISWAF Anda', style: TextStyle(color: Colors.white70, fontSize: 12.5)),
                const SizedBox(height: 4),
                Text(controller.formatRupiah(controller.totalKontribusiZiswaf), style: const TextStyle(color: Color(0xFFD4AF37), fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                const Text('Terima kasih telah berpartisipasi dalam pemberdayaan umat bersama Yayasan & BMT Ash-Shirot Al-Mustaqiem.', style: TextStyle(color: Colors.white, fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text('Realisasi Penyaluran Dana Sosial (Mustahik)', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...controller.laporanPenyaluranMaal.map((lap) => Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('${lap['tanggal']}', style: const TextStyle(fontSize: 11.5, color: Colors.black54)),
                          Text(controller.formatRupiah(lap['danaTersalur']), style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F6B4E))),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text('${lap['judul']}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                      const SizedBox(height: 4),
                      Text('Penerima Manfaat: ${lap['penerima']}', style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: Colors.black87)),
                      const SizedBox(height: 2),
                      Text('${lap['keterangan']}', style: const TextStyle(fontSize: 12, color: Colors.black54)),
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }
}
