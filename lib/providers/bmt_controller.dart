import 'package:flutter/material.dart';

class BmtController extends ChangeNotifier {
  static const String taglineBmt = "Menjaga Amanah Umat, Menguatkan Kemandirian Ekonomi.";
  static const String versiTrial = "v1.0.0-Trial (41 Peserta TAMROH)";

  // Daftar 41 Peserta Riil sesuai Laporan Transaksi Tabungan Umroh Yayasan (per 10 Nov 2026)
  final List> databasePesertaTamroh = [
    {'id': '190301', 'nama': 'ABDILAH ADI MARDANI', 'saldo': 8500000, 'masuk': 0},
    {'id': '190304', 'nama': 'AJAT SUDRAJAT', 'saldo': 800000, 'masuk': 0},
    {'id': '190305', 'nama': 'ALI TIYONO', 'saldo': 3500000, 'masuk': 0},
    {'id': '190306', 'nama': 'ANANG PRASETYO', 'saldo': 1000000, 'masuk': 0},
    {'id': '190308', 'nama': 'ARIK JUMIYANTO', 'saldo': 2040000, 'masuk': 0},
    {'id': '190309', 'nama': 'BAHRUDIN', 'saldo': 400000, 'masuk': 0},
    {'id': '190310', 'nama': 'BIBIT WIDODO', 'saldo': 47500000, 'masuk': 1500000},
    {'id': '210298', 'nama': 'CARINI', 'saldo': 2500000, 'masuk': 0},
    {'id': '190314', 'nama': 'DANANG WAHYUDI', 'saldo': 1800000, 'masuk': 0},
    {'id': '190315', 'nama': 'DANI RUSDIANA', 'saldo': 1000000, 'masuk': 0},
    {'id': '190316', 'nama': 'DANU KURNIAWAN', 'saldo': 500000, 'masuk': 0},
    {'id': '190319', 'nama': 'DIDIT KURNIAWAN', 'saldo': 1000000, 'masuk': 0},
    {'id': '190474', 'nama': 'DWI SETYONUGROHO', 'saldo': 7000000, 'masuk': 0},
    {'id': '190322', 'nama': 'GUNTUR NUGROHO', 'saldo': 150000, 'masuk': 0},
    {'id': '190323', 'nama': 'HASYIM MUBAROK', 'saldo': 10000000, 'masuk': 0},
    {'id': '201297', 'nama': 'HERI PURWANTO', 'saldo': 1000000, 'masuk': 0},
    {'id': '190326', 'nama': 'IYUS CAHYA SUMIRAT', 'saldo': 500000, 'masuk': 0},
    {'id': '190332', 'nama': 'MUHAMMAD NOVAL', 'saldo': 25000000, 'masuk': 0},
    {'id': '190478', 'nama': 'MARSINI', 'saldo': 18000000, 'masuk': 1000000},
    {'id': '190333', 'nama': 'NUR ASYIK BUDIYANA', 'saldo': 3000000, 'masuk': 0},
    {'id': '190336', 'nama': 'PONIJO', 'saldo': 3700000, 'masuk': 0},
    {'id': '190338', 'nama': 'PRIHATIN PURWADI', 'saldo': 1500000, 'masuk': 0},
    {'id': '190339', 'nama': 'RAHMAT AZIZ TAFTAZANI', 'saldo': 5000000, 'masuk': 0},
    {'id': '190342', 'nama': 'RUBINGAN', 'saldo': 1000000, 'masuk': 0},
    {'id': '190476', 'nama': 'RUDIYANTO', 'saldo': 400000, 'masuk': 0},
    {'id': '200893', 'nama': 'SIGIT PURNOMO', 'saldo': 400000, 'masuk': 0},
    {'id': '190346', 'nama': 'SITI NURJANAH', 'saldo': 1500000, 'masuk': 0},
    {'id': '190350', 'nama': 'SUDARMAJI', 'saldo': 7600000, 'masuk': 0},
    {'id': '190355', 'nama': 'SUHEDIANSAH', 'saldo': 0, 'masuk': 0},
    {'id': '190354', 'nama': 'SUHARYANTO', 'saldo': 500000, 'masuk': 0},
    {'id': '190356', 'nama': 'SUKAMTO', 'saldo': 2000000, 'masuk': 0},
    {'id': '190360', 'nama': 'SURADIYANTO', 'saldo': 4900000, 'masuk': 0},
    {'id': '190361', 'nama': 'SUTARTO', 'saldo': 5000000, 'masuk': 0},
    {'id': '190362', 'nama': 'SUYONO (BCM)', 'saldo': 500000, 'masuk': 0},
    {'id': '190363', 'nama': 'SUYONO (VILA MUTIARA)', 'saldo': 600000, 'masuk': 0},
    {'id': '190365', 'nama': 'TONO BUDI HARTONO', 'saldo': 1500000, 'masuk': 0},
    {'id': '200894', 'nama': 'TUTI ALAWIYAH', 'saldo': 100000, 'masuk': 0},
    {'id': '190367', 'nama': 'WAHYU', 'saldo': 9000000, 'masuk': 0},
    {'id': '190581', 'nama': 'UMAR SAID', 'saldo': 250000, 'masuk': 0},
    {'id': '190477', 'nama': 'WASIKUN', 'saldo': 800000, 'masuk': 0},
    {'id': '190783', 'nama': 'YUDI SUSANTO', 'saldo': 49800000, 'masuk': 0},
  ];

  String namaAnggota = "PRIHATIN PURWADI";
  String noAnggota = "BMT-190338";
  String idPesertaTamroh = "190338";
  String jabatanUnit = "Peserta Trial TAMROH - Yayasan Ash-Shiroth";
  String statusKyc = "Terverifikasi (Trial)";
  String noHp = "0856-9217-4201";
  String pinAktif = "123456";
  bool sembunyikanSaldo = false;

  int saldoTabungan = 0;
  int simpananPokok = 500000;
  int simpananWajib = 100000;
  int saldoDeposito = 0;

  int saldoTamroh = 1500000;
  int targetPaketUmroh = 28500000;
  int totalPesertaTamrohYayasan = 41;
  int totalKontribusiZiswaf = 0;

  final List<dynamic> riwayatTamroh = [];
  final List<dynamic> masukanTrial = [];

  BmtController() {
    _muatDataPeserta(databasePesertaTamroh.firstWhere((e) => e['id'] == '190338'));
  }

  void _muatDataPeserta(Map<String, dynamic> p) {
    idPesertaTamroh = p['id'].toString();
    namaAnggota = p['nama'].toString();
    noAnggota = "BMT-$idPesertaTamroh";
    saldoTamroh = p['saldo'] as int;
    final int masukTerakhir = p['masuk'] as int;

    saldoTabungan = 0;
    saldoDeposito = 0;
    totalKontribusiZiswaf = 0;
    pinAktif = "123456";

    riwayatTamroh.clear();
    riwayatTamroh.add({
      'tanggal': '10 Nov 2026',
      'keterangan': 'Saldo Akhir Laporan Yayasan (ID $idPesertaTamroh)',
      'masuk': saldoTamroh,
      'keluar': 0,
      'saldo': saldoTamroh,
      'status': 'Terverifikasi Admin (Wakhit Syaifudin)',
    });
    if (masukTerakhir > 0) {
      riwayatTamroh.add({
        'tanggal': 'Periode Okt–Nov 2026',
        'keterangan': 'Setoran Masuk Periode Laporan',
        'masuk': masukTerakhir,
        'keluar': 0,
        'saldo': saldoTamroh,
        'status': 'Tercatat di Buku Kas Umroh',
      });
    }

    notifikasi.clear();
    notifikasi.addAll([
      {
        'judul': 'Selamat Datang Peserta Trial TAMROH',
        'pesan': 'Assalamu\'alaikum $namaAnggota (ID $idPesertaTamroh). Saldo TAMROH Anda per 10 Nov 2026 sebesar ${formatRupiah(saldoTamroh)} telah termuat.',
        'waktu': 'Hari ini',
        'dibaca': false,
      },
      {
        'judul': 'Panduan Uji Coba (Trial)',
        'pesan': 'Silakan cek kesesuaian saldo TAMROH Anda, coba simulasi pembiayaan/ZISWAF, dan kirim masukan melalui tombol Feedback Trial.',
        'waktu': 'Info Trial',
        'dibaca': true,
      },
    ]);
  }

  bool loginPesertaTamroh(String inputId, String inputPin) {
    final bersihId = inputId.trim().toUpperCase().replaceAll('BMT-', '');
    final idx = databasePesertaTamroh.indexWhere((e) => e['id'] == bersihId);
    if (idx == -1) return false;
    if (inputPin.trim().isEmpty) return false;
    _muatDataPeserta(databasePesertaTamroh[idx]);
    pinAktif = inputPin.trim();
    notifyListeners();
    return true;
  }

  void kirimMasukanTrial(String kategori, String isiMasukan) {
    masukanTrial.insert(0, {
      'peserta': '$namaAnggota ($idPesertaTamroh)',
      'kategori': kategori,
      'pesan': isiMasukan,
      'waktu': 'Baru saja',
    });
    tambahNotif('Masukan Trial Tersimpan', 'Terima kasih $namaAnggota, masukan ($kategori) telah dicatat untuk evaluasi pengurus.');
    notifyListeners();
  }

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

  final List<dynamic> riwayatZiswaf = [];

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
      'judul': 'TAMROH - Tabungan Umroh Berencana',
      'subjudul': '41 Peserta Aktif Yayasan Ash-Shiroth. Cek saldo & progres umroh Anda!',
      'kategori': 'PROGRAM BERJALAN',
      'warna': 0xFF0F6B4E,
      'deskripsi': 'Tabungan Umroh (TAMROH) membantu jamaah merencanakan biaya ibadah umroh secara bertahap dengan akad Wadiah Yad Dhamanah / Mudharabah yang aman dan terpantau transparan.',
      'syarat': '1. Terdaftar sebagai peserta TAMROH (ID Peserta Yayasan/BMT).\n2. Setoran fleksibel mulai Rp 100.000.\n3. Saldo & mutasi terverifikasi Admin Tabungan Umroh.',
      'aksiRoute': 'tamroh',
    },
    {
      'judul': 'Deposito Syariah Bagi Hasil 70:30',
      'subjudul': 'Investasi aman & berkah sesuai prinsip Mudharabah Mutlaqah.',
      'kategori': 'BAITUT TAMWIL',
      'warna': 0xFF1B5E20,
      'deskripsi': 'Tempatkan dana simpanan berjangka Anda di BMT Ash-Shirot Al Mustaqiem dengan pilihan tenor 3, 6, hingga 12 bulan. Bebas riba dan dikelola pada sektor usaha halal anggota.',
      'syarat': '1. Anggota aktif BMT.\n2. Minimal penempatan Rp 500.000.\n3. Menyetujui akad Mudharabah Mutlaqah.',
      'aksiRoute': 'deposito',
    },
    {
      'judul': 'Tunaikan Zakat & Infak via Aplikasi',
      'subjudul': 'Pembukuan Baitul Maal terpisah 100% untuk mustahik & dakwah.',
      'kategori': 'BAITUL MAAL (ZISWAF)',
      'warna': 0xFF004D40,
      'deskripsi': 'Salurkan Zakat Penghasilan, Zakat Maal, Infak rutin, dan Wakaf Tunai dengan mudah. Dana Baitul Maal dikelola terpisah dari kas bisnis koperasi.',
      'syarat': '1. Dapat memotong saldo tabungan atau transfer rekening Maal.\n2. Bukti setor & laporan penyaluran transparan di aplikasi.',
      'aksiRoute': 'zakat',
    },
  ];

  final List<dynamic> katalogProduk = [
    {
      'nama': 'TAMROH (Tabungan Umroh Yayasan & BMT)',
      'kategori': 'Tamwil (Simpanan Berencana)',
      'ringkasan': 'Program tabungan ibadah umroh yang telah berjalan bersama Yayasan Ash-Shiroth Al-Mustaqiem.',
      'detail': 'Memudahkan jamaah mengumpulkan biaya perjalanan ibadah umroh secara terencana, tercatat dengan nomor ID Peserta resmi, dan bebas riba.',
      'syarat': 'Setoran awal ringan, setoran lanjutan bebas waktu dan nominal.',
      'aksiRoute': 'tamroh',
    },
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
      'judul': 'Uji Coba (Trial) Aplikasi BMT untuk 41 Peserta TAMROH',
      'tanggal': '06 Des 2026',
      'isi': 'Seluruh 41 peserta aktif Tabungan Umroh Yayasan Ash-Shiroth Al-Mustaqiem dapat masuk menggunakan ID Peserta masing-masing untuk memverifikasi saldo dan menguji fitur aplikasi sebelum rilis umum.',
    },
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

  final List<dynamic> notifikasi = [];

  final List<dynamic> riwayatSimpanan = [
    {'jenis': 'Simpanan Pokok', 'tanggal': '01 Jan 2026', 'keterangan': 'Setoran Awal Keanggotaan', 'nominal': 500000, 'status': 'Simulasi Trial'},
    {'jenis': 'Simpanan Wajib', 'tanggal': '01 Des 2026', 'keterangan': 'Iuran Wajib Bulanan', 'nominal': 100000, 'status': 'Simulasi Trial'},
  ];

  final List<dynamic> daftarDeposito = [];
  final List<dynamic> riwayatPenarikan = [];
  final List<dynamic> riwayatPindahBuku = [];
  final List<dynamic> daftarPembiayaan = [];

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

  bool setorTamroh({
    required int nominal,
    required String metode,
    required bool potongSaldoTabungan,
  }) {
    if (nominal <= 0) return false;
    if (potongSaldoTabungan) {
      if (saldoTabungan < nominal) return false;
      saldoTabungan -= nominal;
    }
    saldoTamroh += nominal;
    riwayatTamroh.insert(0, {
      'tanggal': '06 Des 2026',
      'keterangan': 'Simulasi Setoran TAMROH ($metode)',
      'masuk': nominal,
      'keluar': 0,
      'saldo': saldoTamroh,
      'status': potongSaldoTabungan ? 'Berhasil (Potong Tabungan)' : 'Menunggu Konfirmasi Transfer Admin',
    });
    tambahNotif('Setoran TAMROH Dicatat', 'Simulasi setoran Tabungan Umroh sebesar ${formatRupiah(nominal)} dicatat. Saldo TAMROH kini ${formatRupiah(saldoTamroh)}.');
    notifyListeners();
    return true;
  }

  String jawabAiBmt(String pertanyaan) {
    final q = pertanyaan.toLowerCase().trim();

    if (q.contains('umroh') || q.contains('tamroh') || q.contains('saldo')) {
      final persen = ((saldoTamroh / targetPaketUmroh) * 100).toStringAsFixed(1);
      return 'Informasi TAMROH (Tabungan Umroh) Anda:\n\n'
          '• Nama Peserta: $namaAnggota\n'
          '• ID Peserta Yayasan: $idPesertaTamroh\n'
          '• Saldo TAMROH Tercatat: ${formatRupiah(saldoTamroh)} ($persen% dari estimasi paket ${formatRupiah(targetPaketUmroh)})\n'
          '• Total Peserta Aktif Yayasan: $totalPesertaTamrohYayasan jamaah\n\n'
          'Jika ada selisih pencatatan pada mode Trial ini, silakan laporkan melalui tombol "Kirim Masukan Trial" di Beranda.';
    }

    if (q.contains('trial') || q.contains('uji coba') || q.contains('cara') || q.contains('panduan')) {
      return 'Panduan Uji Coba (Trial) Peserta TAMROH:\n\n'
          '1. Pastikan Nama & Saldo TAMROH Anda sesuai laporan 10 Nov 2026.\n'
          '2. Coba fitur simulasi setoran TAMROH, simulasi 4 akad pembiayaan, dan kalkulator Zakat.\n'
          '3. Transaksi pada versi Trial ini bersifat simulasi dan tidak mengubah kas riil.\n'
          '4. Ketuk "Kirim Masukan Trial" di Beranda jika menemukan kendala atau usulan fitur.';
    }

    if (q.contains('deposito') || q.contains('nisbah') || q.contains('bagi hasil')) {
      return 'Deposito Syariah BMT Ash-Shirot menggunakan akad Mudharabah Mutlaqah (bebas riba):\n\n'
          '• Minimal penempatan: Rp 500.000\n'
          '• Tenor 3 Bulan: Nisbah 60% Anggota : 40% BMT\n'
          '• Tenor 6 Bulan: Nisbah 65% Anggota : 35% BMT\n'
          '• Tenor 12 Bulan: Nisbah 70% Anggota : 30% BMT';
    }

    if (q.contains('akad') || q.contains('pinjam') || q.contains('pembiayaan') || q.contains('murabahah') || q.contains('qardh') || q.contains('mudharabah') || q.contains('ijarah')) {
      return 'BMT Ash-Shirot Al Mustaqiem menyediakan 4 akad pembiayaan syariah:\n\n'
          '1. Qardhul Hasan (Hutang Kebajikan): Pinjaman talangan 0% margin/bunga.\n'
          '2. Murabahah (Jual Beli): Pengadaan barang dengan harga pokok + margin tetap di awal.\n'
          '3. Mudharabah (Modal Usaha): Permodalan usaha UMKM dengan sistem bagi hasil.\n'
          '4. Ijarah (Jasa/Sewa): Pembiayaan manfaat jasa pendidikan, kesehatan, atau sewa.';
    }

    if (q.contains('zakat') || q.contains('infak') || q.contains('sedekah') || q.contains('wakaf') || q.contains('maal')) {
      return 'Dana Baitul Maal dikelola terpisah 100% dari kas bisnis koperasi untuk beasiswa yatim, santunan dhuafa, dan dana kebajikan:\n\n'
          '• Zakat Penghasilan: 2,5% jika mencapai nisab (setara Rp 7.140.000/bulan).\n'
          '• Infak, Sedekah & Wakaf Tunai: Bebas nominal.';
    }

    if (q.contains('filosofi') || q.contains('logo') || q.contains('tagline')) {
      return 'Tagline BMT Ash-Shiroth Al-Mustaqiem:\n'
          '"$taglineBmt"\n\n'
          'Simbol logo memadukan Bintang Segi Delapan (pilar Maal & Tamwil), Mihrab (landasan syariah), Panah Emas (pertumbuhan ekonomi halal), dan Jalur Lurus menuju gerbang (Ash-Shiroth Al-Mustaqiem).';
    }

    return 'Assalamu\'alaikum $namaAnggota (ID $idPesertaTamroh). Saya Asisten AI BMT Ash-Shirot Al Mustaqiem.\n\n'
        'Silakan tanyakan seputar:\n'
        '• Saldo & rincian TAMROH (Tabungan Umroh)\n'
        '• Panduan uji coba (Trial) aplikasi\n'
        '• 4 akad pembiayaan & Deposito Syariah\n'
        '• Zakat, Infak & Wakaf (Baitul Maal)';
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
      'tanggal': '06 Des 2026',
      'metode': potongSaldoTabungan ? 'Potong Saldo Tabungan' : 'Transfer Rekening Maal',
    });
    tambahNotif('Simulasi $jenis Dicatat', '$jenis sebesar ${formatRupiah(nominal)} untuk $program tercatat di simulasi Baitul Maal.');
    notifyListeners();
    return true;
  }

  void ajukanDeposito({required int nominal, required int tenorBulan, required String nisbah}) {
    saldoDeposito += nominal;
    daftarDeposito.insert(0, {
      'tanggal': '06 Des 2026',
      'nominal': formatRupiah(nominal),
      'tenor': '$tenorBulan Bulan',
      'nisbah': nisbah,
      'status': 'Aktif (Simulasi Trial)',
    });
    tambahNotif('Simulasi Deposito Syariah', 'Penempatan ${formatRupiah(nominal)} tenor $tenorBulan bulan berhasil disimulasikan.');
    notifyListeners();
  }

  bool ajukanPenarikan({required int nominal, required String metode, required String tujuan}) {
    if (nominal > saldoTabungan || nominal <= 0) return false;
    saldoTabungan -= nominal;
    riwayatPenarikan.insert(0, {
      'tanggal': '06 Des 2026',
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
      'tanggal': '06 Des 2026',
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
    final nomor = 'PBY-TRIAL-00${daftarPembiayaan.length + 1}';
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
      'status': 'Simulasi Trial',
      'tanggal': '06 Des 2026',
    });
    tambahNotif('Simulasi Pembiayaan Terkirim', 'Nomor $nomor ($akad) masuk daftar simulasi Transaksi.');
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
