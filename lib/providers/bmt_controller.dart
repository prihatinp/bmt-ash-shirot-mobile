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

  final List promoBanner = List.of({
    {
      'judul': 'Deposito Syariah Bagi Hasil 70:30',
      'subjudul': 'Investasi aman & berkah sesuai prinsip Mudharabah Mutlaqah.',
      'kategori': 'PROMO SIMPANAN',
      'warna': 0xFF0F6B4E,
      'deskripsi': 'Tempatkan dana simpanan berjangka Anda di BMT Ash-Shirot Al Mustaqiem dengan pilihan tenor 3, 6, hingga 12 bulan. Bebas riba, transparan, dan dikelola pada sektor usaha halal anggota.',
      'syarat': '1. Anggota aktif BMT terverifikasi KYC.\n2. Minimal penempatan Rp 500.000.\n3. Menyetujui akad Mudharabah Mutlaqah.',
      'aksiRoute': 'deposito',
    },
    {
      'judul': 'Pembiayaan Qardh 0% Margin',
      'subjudul': 'Pinjaman kebajikan/talangan darurat tanpa tambahan bunga.',
      'kategori': 'PROGRAM SOSIAL BMT',
      'warna': 0xFF1B5E20,
      'deskripsi': 'Fasilitas dana talangan khusus anggota BMT untuk kebutuhan mendesak (kesehatan, pendidikan, atau musibah) dengan pengembalian murni sesuai pokok pinjaman.',
      'syarat': '1. Minimal keanggotaan aktif 3 bulan.\n2. Tenor pengembalian 3 s.d. 12 bulan.\n3. Tanpa biaya tambahan margin.',
      'aksiRoute': 'qardh',
    },
    {
      'judul': 'Kredit Kendaraan & Barang (Murabahah)',
      'subjudul': 'Margin tetap & transparan sampai lunas tanpa denda berbunga.',
      'kategori': 'PEMBIAYAAN UNGGULAN',
      'warna': 0xFF004D40,
      'deskripsi': 'Wujudkan kebutuhan motor, elektronik, atau peralatan kerja dengan akad jual beli Murabahah. Harga pokok dan margin disepakati di awal sehingga cicilan tetap.',
      'syarat': '1. Melampirkan rincian objek barang.\n2. Margin ringan 1% flat per bulan.\n3. Bisa pelunasan dipercepat kapan saja.',
      'aksiRoute': 'murabahah',
    },
  });

  final List katalogProduk = List.of({
    {
      'nama': 'Simpanan Pokok & Wajib',
      'kategori': 'Simpanan',
      'ringkasan': 'Simpanan dasar keanggotaan BMT sebagai bukti kepemilikan bersama.',
      'detail': 'Simpanan Pokok dibayarkan satu kali saat pendaftaran sebesar Rp 500.000, sedangkan Simpanan Wajib disetorkan rutin setiap bulan sebesar Rp 100.000 dan diperhitungkan dalam pembagian SHU tahunan.',
      'syarat': 'Otomatis aktif bagi seluruh anggota terdaftar BMT Ash-Shirot Al Mustaqiem.',
      'aksiRoute': 'simpanan',
    },
    {
      'nama': 'Deposito Syariah Mudharabah',
      'kategori': 'Simpanan',
      'ringkasan': 'Simpanan berjangka 3, 6, 12 bulan dengan nisbah hingga 70:30.',
      'detail': 'Investasi syariah jangka menengah dengan pembagian keuntungan (nisbah) kompetitif: 60:40 (3 bulan), 65:35 (6 bulan), dan 70:30 (12 bulan).',
      'syarat': 'Minimal penempatan Rp 500.000 melalui aplikasi atau kantor layanan.',
      'aksiRoute': 'deposito',
    },
    {
      'nama': 'Pembiayaan Jual Beli (Murabahah)',
      'kategori': 'Pembiayaan',
      'ringkasan': 'Pengadaan barang/kendaraan dengan margin tetap dan transparan.',
      'detail': 'BMT membelikan barang yang dibutuhkan anggota kemudian menjualnya kepada anggota sebesar harga perolehan ditambah margin keuntungan yang disepakati bersama.',
      'syarat': 'Tenor 3–24 bulan, angsuran tetap hingga lunas.',
      'aksiRoute': 'murabahah',
    },
    {
      'nama': 'Pembiayaan Modal Usaha (Mudharabah)',
      'kategori': 'Pembiayaan',
      'ringkasan': 'Permodalan usaha produktif UMKM dengan sistem bagi hasil.',
      'detail': 'Kerja sama permodalan usaha di mana BMT menyediakan modal dan anggota bertindak sebagai pengelola usaha dengan pembagian keuntungan sesuai nisbah.',
      'syarat': 'Memiliki usaha produktif berjalan dan rencana penggunaan dana.',
      'aksiRoute': 'mudharabah',
    },
    {
      'nama': 'Pinjaman Kebajikan (Qardh)',
      'kategori': 'Pembiayaan',
      'ringkasan': 'Dana talangan sosial tanpa tambahan margin (0%).',
      'detail': 'Pinjaman lunak untuk kebutuhan darurat anggota di mana peminjam hanya wajib mengembalikan pokok pinjaman sesuai jangka waktu yang disepakati.',
      'syarat': 'Anggota aktif dengan simpanan pokok & wajib lancar.',
      'aksiRoute': 'qardh',
    },
    {
      'nama': 'Pembiayaan Jasa & Sewa (Ijarah)',
      'kategori': 'Pembiayaan',
      'ringkasan': 'Pembiayaan biaya pendidikan, kesehatan, dan sewa tempat.',
      'detail': 'Pembiayaan pemanfaatan jasa atau sewa dengan imbalan (ujrah) yang jelas dan disepakati di muka.',
      'syarat': 'Melampirkan bukti tagihan jasa/pendidikan/sewa.',
      'aksiRoute': 'ijarah',
    },
  });

  final List infoBeritaBmt = List.of({
    {
      'judul': 'Jadwal Rapat Anggota Tahunan (RAT) Buku 2026',
      'tanggal': '02 Des 2026',
      'isi': 'RAT BMT Ash-Shirot Al Mustaqiem akan diselenggarakan pada pekan ketiga Januari 2027. Laporan keuangan dan estimasi pembagian SHU dapat diakses melalui aplikasi.',
    },
    {
      'judul': 'Jam Operasional Kantor Layanan BMT',
      'tanggal': '28 Nov 2026',
      'isi': 'Kantor Pusat BMT melayani transaksi tunai setiap Senin–Jumat pukul 08.00–16.00 WIB. Transaksi Pindah Buku & Pengajuan Online aktif 24 jam.',
    },
    {
      'judul': 'Transparansi Pengelolaan Dana ZISWAF Anggota',
      'tanggal': '15 Nov 2026',
      'isi': 'Penyaluran infak dan dana sosial anggota telah disalurkan untuk beasiswa pendidikan anak anggota dan santunan kesehatan.',
    },
  });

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
