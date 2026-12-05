import 'package:flutter/material.dart';
import '../../providers/bmt_controller.dart';

class FormAkadScreen extends StatefulWidget {
  final BmtController controller;
  final String jenisAkad;
  const FormAkadScreen({super.key, required this.controller, required this.jenisAkad});

  @override
  State<FormAkadScreen> createState() => _FormAkadScreenState();
}

class _FormAkadScreenState extends State<FormAkadScreen> {
  final _keperluanCtrl = TextEditingController();
  final _pokokCtrl = TextEditingController(text: '5000000');
  int _tenor = 6;

  int get _pokok => int.tryParse(_pokokCtrl.text.replaceAll('.', '')) ?? 0;

  int get _estimasiMargin {
    if (widget.jenisAkad.contains('Qardh')) return 0;
    if (widget.jenisAkad.contains('Murabahah')) return (_pokok * 0.01 * _tenor).round();
    if (widget.jenisAkad.contains('Mudharabah')) return (_pokok * 0.012 * _tenor).round();
    return (_pokok * 0.008 * _tenor).round();
  }

  int get _totalKewajiban => _pokok + _estimasiMargin;
  int get _angsuranBulanan => _tenor > 0 ? (_totalKewajiban / _tenor).round() : 0;

  String get _penjelasanAkad {
    if (widget.jenisAkad.contains('Qardh')) {
      return 'Akad Qardhul Hasan: Pinjaman kebajikan/talangan dana murni tanpa tambahan margin/bunga (pengembalian sesuai pokok).';
    } else if (widget.jenisAkad.contains('Murabahah')) {
      return 'Akad Murabahah: Pembiayaan jual beli barang dengan harga perolehan ditambah margin keuntungan yang disepakati di awal.';
    } else if (widget.jenisAkad.contains('Mudharabah')) {
      return 'Akad Mudharabah: Pembiayaan modal usaha produktif dengan sistem pembagian keuntungan (nisbah) sesuai hasil usaha.';
    }
    return 'Akad Ijarah: Pembiayaan manfaat jasa/sewa (pendidikan, kesehatan, sewa tempat) dengan imbalan ujrah yang jelas.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Pengajuan ${widget.jenisAkad}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: const Color(0xFFE6F2EE), borderRadius: BorderRadius.circular(12)),
            child: Text(_penjelasanAkad, style: const TextStyle(fontSize: 12.5, color: Color(0xFF0F6B4E), height: 1.4)),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _keperluanCtrl,
            decoration: const InputDecoration(
              labelText: 'Objek Barang / Keperluan Pembiayaan',
              hintText: 'Contoh: Modal warung sembako / Biaya sekolah',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _pokokCtrl,
            keyboardType: TextInputType.number,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(labelText: 'Nominal Pokok Pengajuan (Rp)', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<int>(
            value: _tenor,
            decoration: const InputDecoration(labelText: 'Jangka Waktu Angsuran (Tenor)', border: OutlineInputBorder()),
            items: const [
              DropdownMenuItem(value: 3, child: Text('3 Bulan')),
              DropdownMenuItem(value: 6, child: Text('6 Bulan')),
              DropdownMenuItem(value: 12, child: Text('12 Bulan')),
              DropdownMenuItem(value: 24, child: Text('24 Bulan')),
            ],
            onChanged: (v) => setState(() => _tenor = v ?? 6),
          ),
          const SizedBox(height: 20),
          Card(
            color: const Color(0xFFF9FBF9),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14), side: const BorderSide(color: Color(0xFF0F6B4E))),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Simulasi Rincian Akad', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF0F6B4E))),
                  const Divider(),
                  _rowSimulasi('Pokok Pembiayaan', widget.controller.formatRupiah(_pokok)),
                  _rowSimulasi('Margin / Ujrah / Proyeksi', widget.controller.formatRupiah(_estimasiMargin)),
                  _rowSimulasi('Total Kewajiban', widget.controller.formatRupiah(_totalKewajiban)),
                  const Divider(),
                  _rowSimulasi('Estimasi Angsuran / Bulan', widget.controller.formatRupiah(_angsuranBulanan), isBold: true),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F6B4E), foregroundColor: Colors.white),
              onPressed: () {
                if (_keperluanCtrl.text.isEmpty || _pokok < 500000) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Isi keperluan dan nominal minimal Rp 500.000')));
                  return;
                }
                widget.controller.ajukanPembiayaan(
                  akad: widget.jenisAkad,
                  keperluan: _keperluanCtrl.text,
                  pokok: _pokok,
                  margin: _estimasiMargin,
                  tenor: _tenor,
                );
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Pengajuan akad terkirim! Cek tab Transaksi.')));
              },
              child: const Text('KIRIM PENGAJUAN AKAD'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _rowSimulasi(String label, String nilai, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 13, fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
          Text(nilai, style: TextStyle(fontSize: isBold ? 15 : 13, fontWeight: FontWeight.bold, color: isBold ? const Color(0xFF0F6B4E) : Colors.black87)),
        ],
      ),
    );
  }
}

class TransaksiListScreen extends StatefulWidget {
  final BmtController controller;
  const TransaksiListScreen({super.key, required this.controller});

  @override
  State<TransaksiListScreen> createState() => _TransaksiListScreenState();
}

class _TransaksiListScreenState extends State<TransaksiListScreen> {
  String _filterStatus = 'Semua';

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final listFiltered = widget.controller.daftarPembiayaan.where((trx) {
          if (_filterStatus == 'Semua') return true;
          return trx['status'].toString().contains(_filterStatus);
        }).toList();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text('Daftar Pembiayaan & Angsuran', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ['Semua', 'Aktif', 'Menunggu', 'Lunas'].map((st) {
                  final aktif = _filterStatus == st;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(st),
                      selected: aktif,
                      selectedColor: const Color(0xFF0F6B4E),
                      labelStyle: TextStyle(color: aktif ? Colors.white : Colors.black87, fontSize: 12),
                      onSelected: (_) => setState(() => _filterStatus = st),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 12),
            ...listFiltered.map((trx) => Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('${trx['id']}', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F6B4E))),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(color: const Color(0xFFE6F2EE), borderRadius: BorderRadius.circular(8)),
                              child: Text('${trx['status']}', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF0F6B4E))),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text('${trx['akad']} • ${trx['keperluan']}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                        const SizedBox(height: 4),
                        Text('Total: ${widget.controller.formatRupiah(trx['total'])} (${trx['tenor']} Bulan)'),
                        Text('Angsuran: ${widget.controller.formatRupiah(trx['cicilanPerBulan'])}/bln • Terbayar: ${trx['terbayarBulan']}/${trx['tenor']} bln', style: const TextStyle(fontSize: 12.5, color: Colors.black54)),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            OutlinedButton(
                              onPressed: () {
                                Navigator.push(context, MaterialPageRoute(builder: (_) => DetailCicilanScreen(controller: widget.controller, trx: trx)));
                              },
                              child: const Text('Jadwal Cicilan & Pelunasan', style: TextStyle(fontSize: 12)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                )),
          ],
        );
      },
    );
  }
}

class DetailCicilanScreen extends StatefulWidget {
  final BmtController controller;
  final dynamic trx;
  const DetailCicilanScreen({super.key, required this.controller, required this.trx});

  @override
  State<DetailCicilanScreen> createState() => _DetailCicilanScreenState();
}

class _DetailCicilanScreenState extends State<DetailCicilanScreen> {
  @override
  Widget build(BuildContext context) {
    final int tenor = widget.trx['tenor'] as int;
    final int terbayar = widget.trx['terbayarBulan'] as int;
    final int cicilan = widget.trx['cicilanPerBulan'] as int;

    return Scaffold(
      appBar: AppBar(title: Text('Rincian ${widget.trx['id']}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              title: Text('${widget.trx['akad']}', style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${widget.trx['keperluan']}\nStatus: ${widget.trx['status']}'),
              isThreeLine: true,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F6B4E), foregroundColor: Colors.white),
                  onPressed: terbayar < tenor
                      ? () {
                          if (widget.controller.bayarSatuCicilan(widget.trx['id'].toString())) {
                            setState(() {});
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('1 Angsuran berhasil dibayar dari saldo tabungan!')));
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Saldo tabungan tidak mencukupi!')));
                          }
                        }
                      : null,
                  icon: const Icon(Icons.payment, size: 18),
                  label: const Text('BAYAR 1 CICILAN', style: TextStyle(fontSize: 12)),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD4AF37), foregroundColor: Colors.black87),
                  onPressed: () {
                    widget.controller.ajukanPelunasan(widget.trx['id'].toString());
                    setState(() {});
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Permohonan pelunasan dipercepat dikirim!')));
                  },
                  icon: const Icon(Icons.verified, size: 18),
                  label: const Text('LUNASI SEMUA', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text('Jadwal Angsuran Bulanan', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...List.generate(tenor, (i) {
            final bulanKe = i + 1;
            final lunas = bulanKe <= terbayar;
            return Card(
              child: ListTile(
                leading: Icon(lunas ? Icons.check_circle : Icons.schedule, color: lunas ? const Color(0xFF0F6B4E) : Colors.orange),
                title: Text('Angsuran Bulan ke-$bulanKe'),
                subtitle: Text(lunas ? 'Status: Lunas Terbayar' : 'Status: Belum Jatuh Tempo'),
                trailing: Text(widget.controller.formatRupiah(cicilan), style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            );
          }),
        ],
      ),
    );
  }
}
