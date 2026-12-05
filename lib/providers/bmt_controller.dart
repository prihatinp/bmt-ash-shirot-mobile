import 'package:flutter/material.dart';

class BmtController extends ChangeNotifier {
  // Data Anggota
  String namaAnggota = "H. Ahmad Fauzi";
  String noAnggota = "BMT-2026-0084";
  String unitKerja = "Anggota Umum / Karyawan";
  String statusKyc = "Terverifikasi";
  String noHp = "0812-8899-4455";

  // Saldo Keuangan
  int saldoTabungan = 4750000;
  int simpananPokok = 500000;
  int saldoDeposito = 0;

  final List> riwayatSimpananPokok = [
    {'tanggal': '01 Jan 2026', 'keterangan': 'Setoran Awal Simpanan Pokok', 'nominal': 'Rp 500.000', 'status': 'Lunas'},
  ];

  final List> daftarDeposito = [];
  final List> riwayatPenarikan = [];
  final List> riwayatPindahBuku = [];

  // Daftar Pembiayaan Aktif (4 Akad)
  final List> daftarPembiayaan = [
    {
      'id': 'PBY-2026-001',
      'akad': 'Jual Beli (Murabahah)',
      'keperluan': 'Pengadaan Motor Operasional',
      'pokok': 12000000,
      'margin': 1440000,
      'total': 13440000,
      'tenor': 12,
      'cicilanPerBulan': 1120000,
      'terbayarBulan': 3,
      'status': 'Aktif Berjalan',
      'tanggal': '10 Sep 2026',
    }
  ];

  String formatRupiah(int angka) {
    final str = angka.toString();
    final reg = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
    return 'Rp ${str.replaceAllMapped(reg, (m) => '${m[1]}.')}';
  }

  void ajukanDeposito({required int nominal, required int tenorBulan, required String nisbah}) {
    saldoDeposito += nominal;
    daftarDeposito.insert(0, {
      'tanggal': '05 Des 2026',
      'nominal': formatRupiah(nominal),
      'tenor': '$tenorBulan Bulan',
      'nisbah': nisbah,
      'status': 'Aktif (Akad Disetujui)',
    });
    notifyListeners();
  }

  bool ajukanPenarikan({required int nominal, required String metode, required String tujuan}) {
    if (nominal > saldoTabungan || nominal <= 0) return false;
    saldoTabungan -= nominal;
    riwayatPenarikan.insert(0, {
      'tanggal': '05 Des 2026',
      'nominal': formatRupiah(nominal),
      'metode': metode,
      'tujuan': tujuan,
      'status': 'Diproses Admin',
    });
    notifyListeners();
    return true;
  }

  bool ajukanPindahBuku({required int nominal, required String noRekTujuan, required String namaPenerima, required String catatan}) {
    if (nominal > saldoTabungan || nominal <= 0) return false;
    saldoTabungan -= nominal;
    riwayatPindahBuku.insert(0, {
      'tanggal': '05 Des 2026',
      'nominal': formatRupiah(nominal),
      'penerima': '$namaPenerima ($noRekTujuan)',
      'catatan': catatan.isEmpty ? '-' : catatan,
      'status': 'Berhasil',
    });
    notifyListeners();
    return true;
  }

  void ajukanPembiayaan({
    required String akad,
    required String keperluan,
    required int pokok,
    required int margin,
    required int tenor,
  }) {
    final total = pokok + margin;
    final cicilan = (total / tenor).round();
    final nomor = 'PBY-2026-00${daftarPembiayaan.length + 1}';
    daftarPembiayaan.insert(0, {
      'id': nomor,
      'akad': akad,
      'keperluan': keperluan,
      'pokok': pokok,
      'margin': margin,
      'total': total,
      'tenor': tenor,
      'cicilanPerBulan': cicilan,
      'terbayarBulan': 0,
      'status': 'Menunggu Approval Pengurus',
      'tanggal': '05 Des 2026',
    });
    notifyListeners();
  }

  void ajukanPelunasan(String idPembiayaan) {
    final idx = daftarPembiayaan.indexWhere((e) => e['id'] == idPembiayaan);
    if (idx != -1) {
      daftarPembiayaan[idx]['status'] = 'Pengajuan Pelunasan Dipercepat';
      notifyListeners();
    }
  }
}
