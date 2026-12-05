import 'package:flutter/material.dart';

class BmtController extends ChangeNotifier {
  static const String taglineBmt = "Menjaga Amanah Umat, Menguatkan Kemandirian Ekonomi.";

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
  int totalKontribusiZiswaf = 350000;

  final List<dynamic> filosofiLogoItems = [
    {
      'judul': 'Bintang Segi Delapan (Rub el Hizb) Berbingkai Ganda',
      'makna': 'Melambangkan identitas keislaman dan jangkauan manfaat ke delapan penjuru. Bingkai ganda hijau-emas mencerminkan dua pilar utama lembaga: Baitul Maal (sosial/ZISWAF) dan Baitut Tamwil (usaha produktif/simpan-pinjam syariah).',
    },
    {
      'judul': 'Lengkungan Mihrab / Kubah Masjid',
      'makna': 'Berada di jantung simbol sebagai pusat orientasi spiritual, menegaskan bahwa seluruh aktivitas keuangan dan pengelolaan dana berpijak pada prinsip syariah, kejujuran, serta amanah.',
    },
    {
      'judul': 'Garis Grafik & Panah Menanjak (Emas)',
      'makna': 'Menembus ke arah kanan atas sebagai representasi pertumbuhan ekonomi anggota yang sehat, peningkatan kesejahteraan umat, dan kemajuan usaha berkelanjutan tanpa riba.',
    },
    {
      'judul': 'Jalur Perspektif Lurus (Ash-Shiroth Al-Mustaqiem)',
      'makna': 'Bentuk jalan lurus yang mengarah ke dalam gerbang mihrab menggambarkan makna nama lembaga secara harfiah: meniti jalan yang lurus dalam bermuamalah secara halal dan transparan.',
    },
    {
      'judul': 'Perpaduan Warna Hijau Tua & Emas',
      'makna': 'Hijau tua melambangkan keteduhan, keberkahan, stabilitas, dan pertumbuhan; sedangkan emas melambangkan kemuliaan, kepercayaan (trust), kualitas layanan, dan kemakmuran bersama.',
    },
  ];

  final List<dynamic> riwayatZiswaf = [
    {'jenis': 'Infak & Sedekah', 'program': 'Jumat Berkah & Santunan Yatim', 'nominal': 150000, 'tanggal': '28 Nov 2026', 'metode': 'Potong Saldo Tabungan'},
    {'jenis': 'Zakat Penghasilan', 'program': 'Zakat Profesi Bulanan (2,5%)', 'nominal': 200000, 'tanggal': '01 Nov 2026', 'metode': 'Transfer Rekening Maal'},
  ];

  final List<dynamic> laporanPenyaluranMaal = [
    {
      'judul': 'Beasiswa Pendidikan Anak Yatim & Dhuafa',
      'tanggal': '01 Des 2026',
      'danaTersalur': 4500000,
      'penerima': '18 Santri / Pelajar Binaan Yayasan Ash-Shirot',
      'keterangan': 'Bantuan SPP dan perlengkapan sekolah semester ganjil.',
    },
    {
      'judul': 'Santunan Kesehatan & Sembako Dhuafa',
      'tanggal': '20 Nov 2026',
      'danaTersalur': 3200000,
      'penerima': '32 Kepala Keluarga Warga Sekitar',
      'keterangan': 'Paket sembako dan bantuan pengobatan warga kurang mampu.',
    },
    {
      'judul': 'Cadangan Dana Pinjaman Kebajikan (Qardhul Hasan)',
      'tanggal': '10 Nov 2026',
      'danaTersalur': 5000000,
      'penerima': '5 Anggota BMT Terdampak Musibah',
      'keterangan': 'Dana bergulir sosial 0% margin dari kas Infak/Sedekah.',
    },
  ];

  final List<dynamic> promoBanner = [
    {
      'judul': 'Deposito Syariah Bagi Hasil 70:30',
      'subjudul': 'Investasi aman & berkah sesuai prinsip Mudharabah Mutlaqah.',
      'kategori': 'BAITUT TAMWIL',
      'warna': 0xFF0F6B4E,
      'deskripsi': 'Tempatkan dana simpanan berjangka Anda di BMT Ash-Shirot Al Mustaqiem dengan pilihan tenor 3, 6, hingga 12 bulan. Bebas riba dan dikelola pada sektor usaha halal anggota.',
      'syarat': '1. Anggota aktif BMT terverifikasi KYC.\n2. Minimal penempatan Rp 500.000.\n3. Menyetujui akad Mudharabah Mutlaqah.',
      'aksiRoute': 'deposito',
    },
    {
      'judul': 'Tunaikan Zakat & Infak via Aplikasi',
      'subjudul': 'Pembukuan Baitul Maal terpisah 100% untuk mustahik & dakwah.',
      'kategori': 'BAITUL MAAL (ZISWAF)',
      'warna': 0xFF1B5E20,
      'deskripsi': 'Salurkan Zakat Penghasilan, Zakat Maal, Infak rutin, dan Wakaf Tunai dengan mudah. Dana Baitul Maal dikelola terpisah dari kas bisnis koperasi dan disalurkan langsung kepada yang berhak.',
      'syarat': '1. Dapat memotong langsung saldo tabungan atau transfer.\n2. Bukti setor & laporan penyaluran transparan di aplikasi.',
      'aksiRoute': 'zakat',
    },
    {
      'judul': 'Pembiayaan Qardhul Hasan 0% Margin',
      'subjudul': 'Pinjaman kebajikan/talangan darurat tanpa tambahan bunga.',
      'kategori': 'SOSIAL & TAMWIL',
      'warna': 0xFF004D40,
      'deskripsi': 'Fasilitas dana talangan khusus anggota BMT untuk kebutuhan mendesak dengan pengembalian murni sesuai pokok pinjaman.',
      'syarat': '1. Minimal keanggotaan aktif 3 bulan.\n2. Tenor pengembalian 3 s.d. 12 bulan.\n3. Tanpa biaya tambahan margin.',
      'aksiRoute': 'qardh',
    },
  ];

  final List<dynamic> katalogProduk = [
    {
      'nama': 'Simpanan Pokok & Wajib',
      'kategori': 'Tamwil (Simpanan)',
      'ringkasan': 'Simpanan dasar keanggotaan BMT sebagai bukti kepemilikan bersama.',
      'detail': 'Simpanan Pokok dibayarkan satu kali saat pendaftaran sebesar Rp 500.000, sedangkan Simpanan Wajib disetorkan rutin setiap bulan sebesar Rp 100.000.',
      'syarat': 'Otomatis aktif bagi seluruh anggota terdaftar BMT Ash-Shirot Al Mustaqiem.',
      'aksiRoute': 'simpanan',
    },
    {
      'nama': 'Deposito Syariah Mudharabah',
      'kategori': 'Tamwil (Simpanan)',
      'ringkasan': 'Simpanan berjangka 3, 6, 12 bulan dengan nisbah hingga 70:30.',
      'detail': 'Investasi syariah jangka menengah dengan nisbah kompetitif: 60:40 (3 bulan), 65:35 (6 bulan), dan 70:30 (12 bulan).',
      'syarat': 'Minimal penempatan Rp 500.000.',
      'aksiRoute': 'deposito',
    },
    {
      'nama': 'Pembiayaan Jual Beli (Murabahah)',
      'kategori': 'Tamwil (Pembiayaan)',
      'ringkasan': 'Pengadaan barang/kendaraan dengan margin tetap dan transparan.',
      'detail': 'BMT membelikan barang yang dibutuhkan anggota kemudian menjualnya sebesar harga perolehan ditambah margin keuntungan yang disepakati di awal.',
      'syarat': 'Tenor 3–24 bulan, angsuran tetap hingga lunas.',
      'aksiRoute': 'murabahah',
    },
    {
      'nama': 'Pembiayaan Modal Usaha (Mudharabah)',
      'kategori': 'Tamwil (Pembiayaan)',
      'ringkasan': 'Permodalan usaha produktif UMKM dengan sistem bagi hasil.',
      'detail': 'Kerja sama permodalan usaha di mana BMT menyediakan modal dan anggota bertindak sebagai pengelola usaha sesuai nisbah.',
      'syarat': 'Memiliki usaha produktif berjalan.',
      'aksiRoute': 'mudharabah',
    },
    {
      'nama': 'Zakat, Infak, Sedekah & Wakaf (ZISWAF)',
      'kategori': 'Baitul Maal (Sosial)',
      'ringkasan': 'Penghimpunan & penyaluran dana umat terpisah dari kas bisnis.',
      'detail': 'Melayani Zakat Maal/Profesi, Infak/Sedekah rutin, serta Wakaf Tunai produktif di bawah naungan Yayasan Ash-Shirot Al-Mustaqiem.',
      'syarat': 'Terbuka untuk seluruh anggota dan masyarakat umum.',
      'aksiRoute': 'zakat',
    },
  ];

  final List<dynamic> infoBeritaBmt = [
    {
      'judul': 'Sinergi Yayasan & BMT Ash-Shirot Al-Mustaqiem',
      'tanggal': '05 Des 2026',
      'isi': 'BMT Ash-Shirot Al Mustaqiem menjalankan fungsi ganda: Baitut Tamwil untuk kemandirian ekonomi anggota dan Baitul Maal untuk pengelolaan ZISWAF yang amanah.',
    },
    {
      'judul': 'Jadwal Rapat Anggota Tahunan (RAT) Buku 2026',
      'tanggal': '02 Des 2026',
      'isi': 'RAT BMT akan diselenggarakan pada pekan ketiga Januari 2027. Laporan keuangan Tamwil, laporan ZISWAF Maal, dan estimasi SHU dapat dipantau di aplikasi.',
    },
  ];

  final List<dynamic> notifikasi = [
    {'judul': 'Selamat Datang di BMT Mobile', 'pesan': 'Akun anggota BMT Ash-Shirot Al Mustaqiem Anda telah aktif.', 'waktu': 'Hari ini', 'dibaca': false},
    {'judul': 'Laporan Penyaluran Baitul Maal', 'pesan': 'Beasiswa santri & santunan dhuafa bulan ini telah tersalurkan.', 'waktu': 'Kemarin', 'dibaca': true},
  ];

  final List<dynamic> riwayatSimpanan = [
    {'jenis': 'Simpanan Pokok', 'tanggal': '01 Jan 2026', 'keterangan': 'Setoran Awal Keanggotaan', 'nominal': 500000, 'status': 'Lunas'},
    {'jenis': 'Simpanan Wajib', 'tanggal': '01 Nov 2026', 'keterangan': 'Iuran Wajib Bulan November', 'nominal': 100000, 'status': 'Lunas'},
    {'jenis': 'Simpanan Wajib', 'tanggal': '01 Des 2026', 'keterangan': 'Iuran Wajib Bulan Desember', 'nominal': 100000, 'status': 'Lunas'},
  ];

  final List<dynamic> daftarDeposito = [];
  final List<dynamic> riwayatPenarikan = [];
  final List<dynamic> riwayatPindahBuku = [];

  final List<dynamic> daftarPembiayaan = [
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
  ];

  void toggleSaldo() {
    sembunyikanSaldo = !sembunyikanSaldo;
    notifyListeners();
  }

  void updateNoHp(String hpBaru) {
    noHp = hpBaru;
    notifyListeners();
  }

  String formatRupiah(dynamic angka) {
    final int val = (angka is int) ? angka : int.tryParse(angka.toString()) ?? 0;
    final str = val.toString();
    final reg = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
    return 'Rp ${str.replaceAllMapped(reg, (m) => '${m[1]}.')}';
  }

  void tambahNotif(String judul, String pesan) {
    notifikasi.insert(0, {'judul': judul, 'pesan': pesan, 'waktu': 'Baru saja', 'dibaca': false});
  }

  String jawabAiBmt(String pertanyaan) {
    final q = pertanyaan.toLowerCase().trim();

    if (q.contains('saldo') || q.contains('tabungan') || q.contains('rekening') || q.contains('simpanan saya')) {
      final totalSimpanan = simpananPokok + simpananWajib;
      return 'Assalamu\'alaikum $namaAnggota ($noAnggota).\n\n'
          'Berikut ringkasan dana Anda saat ini:\n'
          '• Saldo Tabungan (Tamwil): ${formatRupiah(saldoTabungan)}\n'
          '• Simpanan Pokok & Wajib: ${formatRupiah(totalSimpanan)}\n'
          '• Deposito Syariah: ${formatRupiah(saldoDeposito)}\n'
          '• Kontribusi ZISWAF (Maal): ${formatRupiah(totalKontribusiZiswaf)}';
    }

    if (q.contains('deposito') || q.contains('nisbah') || q.contains('bagi hasil')) {
      return 'Deposito Syariah BMT Ash-Shirot menggunakan akad Mudharabah Mutlaqah (bebas riba):\n\n'
          '• Minimal penempatan: Rp 500.000\n'
          '• Tenor 3 Bulan: Nisbah 60% Anggota : 40% BMT\n'
          '• Tenor 6 Bulan: Nisbah 65% Anggota : 35% BMT\n'
          '• Tenor 12 Bulan: Nisbah 70% Anggota : 30% BMT\n\n'
          'Anda dapat membukanya langsung melalui menu "Deposito Syariah" di Beranda.';
    }

    if (q.contains('akad') || q.contains('pinjam') || q.contains('pembiayaan') || q.contains('murabahah') || q.contains('qardh') || q.contains('mudharabah') || q.contains('ijarah')) {
      return 'BMT Ash-Shirot Al Mustaqiem menyediakan 4 akad pembiayaan syariah:\n\n'
          '1. Qardhul Hasan (Hutang Kebajikan): Pinjaman talangan 0% margin/bunga, pengembalian murni sesuai pokok.\n'
          '2. Murabahah (Jual Beli): Pengadaan barang/kendaraan dengan harga pokok + margin tetap yang disepakati di awal.\n'
          '3. Mudharabah (Modal Usaha): Permodalan usaha UMKM dengan sistem bagi hasil sesuai keuntungan.\n'
          '4. Ijarah (Jasa/Sewa): Pembiayaan manfaat jasa pendidikan, kesehatan, atau sewa tempat dengan imbalan ujrah.\n\n'
          'Pilih salah satu ikon akad di Beranda untuk melihat simulasi angsuran otomatis.';
    }

    if (q.contains('angsuran') || q.contains('cicilan') || q.contains('lunas') || q.contains('tagihan')) {
      if (daftarPembiayaan.isEmpty) {
        return 'Saat ini Anda belum memiliki fasilitas pembiayaan aktif.';
      }
      final p = daftarPembiayaan.first;
      return 'Status pembiayaan terbaru Anda (${p['id']}):\n'
          '• Akad: ${p['akad']}\n'
          '• Keperluan: ${p['keperluan']}\n'
          '• Angsuran: ${formatRupiah(p['cicilanPerBulan'])} / bulan\n'
          '• Progres: ${p['terbayarBulan']} dari ${p['tenor']} bulan (${p['status']})\n\n'
          'Anda bisa membayar cicilan atau mengajukan pelunasan melalui tab "Transaksi".';
    }

    if (q.contains('zakat') || q.contains('infak') || q.contains('sedekah') || q.contains('wakaf') || q.contains('maal') || q.contains('nisab')) {
      return 'Dana Baitul Maal dikelola terpisah 100% dari kas bisnis koperasi dan disalurkan untuk beasiswa yatim, santunan dhuafa, serta dana kebajikan:\n\n'
          '• Zakat Penghasilan: 2,5% jika penghasilan mencapai nisab (setara Rp 7.140.000/bulan).\n'
          '• Infak, Sedekah & Wakaf Tunai: Bebas nominal, dapat memotong langsung saldo tabungan.\n\n'
          'Silakan gunakan menu "Kalkulator & Bayar Zakat" atau "Infak & Sedekah" di Beranda.';
    }

    if (q.contains('simpanan pokok') || q.contains('simpanan wajib') || q.contains('syarat anggota') || q.contains('daftar')) {
      return 'Ketentuan Simpanan Dasar Anggota BMT Ash-Shirot Al Mustaqiem:\n\n'
          '• Simpanan Pokok: Rp 500.000 (dibayarkan 1x saat pendaftaran anggota).\n'
          '• Simpanan Wajib: Rp 100.000 (disetorkan rutin setiap bulan).\n'
          '• Anggota aktif berhak mendapatkan Sisa Hasil Usaha (SHU) tahunan sesuai partisipasi transaksi.';
    }

    if (q.contains('filosofi') || q.contains('logo') || q.contains('tagline') || q.contains('arti')) {
      return 'Tagline BMT Ash-Shiroth Al-Mustaqiem:\n'
          '"$taglineBmt"\n\n'
          'Simbol logo memadukan Bintang Segi Delapan (pilar Maal & Tamwil), Mihrab (landasan syariah), Panah Emas (pertumbuhan ekonomi halal), dan Jalur Lurus menuju gerbang (Ash-Shiroth Al-Mustaqiem). Detail lengkapnya tersedia di menu Profil > Filosofi Logo.';
    }

    if (q.contains('rat') || q.contains('jadwal') || q.contains('kantor') || q.contains('admin') || q.contains('kontak')) {
      return 'Informasi Kelembagaan BMT Ash-Shirot Al Mustaqiem:\n\n'
          '• Rapat Anggota Tahunan (RAT) Buku 2026 dijadwalkan pada pekan ketiga Januari 2027.\n'
          '• BMT beroperasi di bawah naungan Yayasan Ash-Shirot Al-Mustaqiem.\n'
          '• Layanan pencairan tunai dan konsultasi akad dilayani setiap hari kerja pukul 08.00–16.00 WIB.';
    }

    return 'Terima kasih atas pertanyaan Anda. Saya adalah Asisten Virtual BMT Ash-Shirot Al Mustaqiem.\n\n'
        'Saya siap membantu menjelaskan:\n'
        '• Cek ringkasan saldo & simpanan Anda\n'
        '• Simulasi & syarat 4 akad pembiayaan (Qardh, Murabahah, Mudharabah, Ijarah)\n'
        '• Nisbah Deposito Syariah\n'
        '• Perhitungan Zakat, Infak & Wakaf (Baitul Maal)\n'
        '• Filosofi logo, tagline, dan jadwal RAT\n\n'
        'Silakan ketik topik yang ingin Anda tanyakan!';
  }

  bool salurkanZiswaf({
    required String jenis,
    required String program,
    required int nominal,
    required bool potongSaldoTabungan,
  }) {
    if (nominal <= 0) return false;
    if (potongSaldoTabungan) {
      if (saldoTabungan < nominal) return false;
      saldoTabungan -= nominal;
    }
    totalKontribusiZiswaf += nominal;
    riwayatZiswaf.insert(0, {
      'jenis': jenis,
      'program': program,
      'nominal': nominal,
      'tanggal': '05 Des 2026',
      'metode': potongSaldoTabungan ? 'Potong Saldo Tabungan' : 'Transfer Rekening Maal',
    });
    tambahNotif('Setoran $jenis Diterima', 'Jazakumullahu khairan. $jenis sebesar ${formatRupiah(nominal)} untuk $program tercatat di kas Baitul Maal.');
    notifyListeners();
    return true;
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
    final int cicilan = trx['cicilanPerBulan'] as int;
    final int terbayar = trx['terbayarBulan'] as int;
    final int tenor = trx['tenor'] as int;
    if (saldoTabungan < cicilan || terbayar >= tenor) return false;
    saldoTabungan -= cicilan;
    trx['terbayarBulan'] = terbayar + 1;
    if ((trx['terbayarBulan'] as int) >= tenor) {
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
