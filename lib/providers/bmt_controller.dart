import 'package:flutter/material.dart';

class BmtController extends ChangeNotifier {
  String namaAnggota = "Prihatin Purwadi";
  String noAnggota = "BMT-2026-0084";
  String jabatanUnit = "Section Head - PSP Engineering";
  String statusKyc = "Terverifikasi";
  String noHp = "0812-8899-4455";
  bool sembunyikanSaldo = false;

  int saldoTabungan = 4750000;
  int simpananPokok = 500000;
  int simpananWajib = 1200000;
  int saldoDeposito = 0;

  final List notifikasi = List.of({
    {'judul': 'Selamat Datang di BMT Mobile', 'pesan': 'Akun anggota BMT Ash-Shirot Al Mustaqiem Anda telah aktif.', 'waktu': 'Hari ini', 'dibaca': false},
    {'judul': 'Nisbah Deposito Syariah', 'pesan': 'Nikmati bagi hasil hingga 70:30 untuk penempatan 12 bulan.', 'waktu': 'Kemarin', 'dibaca': true},
  });

  final List riwayatSimpanan = List.of({
    {'jenis': 'Simpanan Pokok', 'tanggal': '01 Jan 2026', 'keterangan': 'Setoran Awal Keanggotaan', 'nominal': 500000, 'status': 'Lunas'},
    {'jenis': 'Simpanan Wajib', 'tanggal': '01 Nov 2026', 'keterangan': 'Iuran Wajib Bulan November', 'nominal': 100000, 'status': 'Lunas'},
    {'jenis': 'Simpanan Wajib', 'tanggal': '01 Des 2026', 'keterangan': 'Iuran Wajib Bulan Desember', 'nominal': 100000, 'status': 'Lunas'},
  });

  final List daftarDeposito = List.empty(growable: true);
  final List riwayatPenarikan = List.empty(growable: true);
  final List riwayatPindahBuku = List.empty(growable: true);

  final List daftarPembiayaan = List.of({
    {
      'id': 'PBY-2026-001',
      'akad': 'Jual Beli (Murabahah)',
      'keperluan': 'Pengadaan Kendaraan Operasional',
      'pokok': 12000000,
      'margin': 1440000,
      'total': 13440000,
      'tenor': 12,
      'cicilanPerBulan': 1120000,
      'terbayarBulan': 3,
      'status': 'Aktif Berjalan',
      'tanggal': '10 Sep 2026',
    }
  });

  void toggleSaldo() {
    sembunyikanSaldo = !sembunyikanSaldo;
    notifyListeners();
  }

  void updateNoHp(String hpBaru) {
    noHp = hpBaru;
    notifyListeners();
  }

  String formatRupiah(int angka) {
    final str = angka.toString();
    final reg = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
    return 'Rp ${str.replaceAllMapped(reg, (m) => '${m[1]}.')}';
  }

  void tambahNotif(String judul, String pesan) {
    notifikasi.insert(0, {'judul': judul, 'pesan': pesan, 'waktu': 'Baru saja', 'dibaca': false});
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
    tambahNotif('Deposito Syariah Aktif', 'Penempatan ${formatRupiah(nominal)} tenor $tenorBulan bulan berhasil.');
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
    tambahNotif('Pengajuan Penarikan Dana', 'Penarikan ${formatRupiah(nominal)} via $metode sedang diproses.');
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
    tambahNotif('Pindah Buku Berhasil', 'Transfer ${formatRupiah(nominal)} ke $namaPenerima berhasil.');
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
      'status': 'Menunggu Approval',
      'tanggal': '05 Des 2026',
    });
    tambahNotif('Pengajuan Pembiayaan Terkirim', 'Nomor $nomor ($akad) menunggu persetujuan pengurus.');
    notifyListeners();
  }

  bool bayarSatuCicilan(String idPembiayaan) {
    final idx = daftarPembiayaan.indexWhere((e) => e['id'] == idPembiayaan);
    if (idx == -1) return false;
    final trx = daftarPembiayaan[idx];
    final int cicilan = trx['cicilanPerBulan'];
    if (saldoTabungan < cicilan || trx['terbayarBulan'] >= trx['tenor']) return false;
    saldoTabungan -= cicilan;
    trx['terbayarBulan'] = (trx['terbayarBulan'] as int) + 1;
    if (trx['terbayarBulan'] >= trx['tenor']) {
      trx['status'] = 'Lunas';
    }
    tambahNotif('Pembayaran Angsuran Berhasil', 'Angsuran ${trx['id']} sebesar ${formatRupiah(cicilan)} terbayar.');
    notifyListeners();
    return true;
  }

  void ajukanPelunasan(String idPembiayaan) {
    final idx = daftarPembiayaan.indexWhere((e) => e['id'] == idPembiayaan);
    if (idx != -1) {
      daftarPembiayaan[idx]['status'] = 'Pengajuan Pelunasan';
      tambahNotif('Permohonan Pelunasan', 'Pengajuan pelunasan dipercepat untuk $idPembiayaan diterima.');
      notifyListeners();
    }
  }
}
