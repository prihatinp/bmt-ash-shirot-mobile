import 'package:flutter/material.dart';
import '../../providers/bmt_controller.dart';

class BmtChatbotScreen extends StatefulWidget {
  final BmtController controller;
  const BmtChatbotScreen({super.key, required this.controller});

  @override
  State<BmtChatbotScreen> createState() => _BmtChatbotScreenState();
}

class _BmtChatbotScreenState extends State<BmtChatbotScreen> {
  final _msgCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();

  final List _messages = List.empty(growable: true);

  @override
  void initState() {
    super.initState();
    _messages.add({
      'sender': 'bot',
      'text': 'Assalamu\'alaikum ${widget.controller.namaAnggota} (ID ${widget.controller.idPesertaTamroh}).\n\nSaya Asisten AI BMT Ash-Shirot Al Mustaqiem ("${BmtController.taglineBmt}"). Silakan tanyakan saldo TAMROH, panduan uji coba (Trial), 4 akad pembiayaan, atau ZISWAF.',
      'time': 'Sekarang',
    });
  }

  final List _pertanyaanCepat = [
    'Cek saldo TAMROH saya',
    'Panduan uji coba (Trial)',
    'Apa saja 4 akad pembiayaan?',
    'Nisbah Deposito Syariah',
    'Cara hitung & bayar Zakat',
    'Filosofi logo BMT',
  ];

  void _kirimPesan(String teks) {
    final bersih = teks.trim();
    if (bersih.isEmpty) return;

    final jawaban = widget.controller.jawabAiBmt(bersih);
    setState(() {
      _messages.add({'sender': 'user', 'text': bersih, 'time': 'Baru saja'});
      _messages.add({'sender': 'bot', 'text': jawaban, 'time': 'Baru saja'});
    });
    _msgCtrl.clear();

    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _scrollCtrl.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F5),
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Image.asset('assets/images/logo_bmt.png', height: 26),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Asisten AI BMT Ash-Shirot', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  Text('Online • Layanan Informasi Syariah', style: TextStyle(fontSize: 11, color: Color(0xFFD4AF37))),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollCtrl,
              padding: const EdgeInsets.all(14),
              itemCount: _messages.length,
              itemBuilder: (context, idx) {
                final msg = _messages[idx];
                final isUser = msg['sender'] == 'user';
                return Align(
                  alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                    constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.82),
                    decoration: BoxDecoration(
                      color: isUser ? const Color(0xFF0F6B4E) : Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(16),
                        topRight: const Radius.circular(16),
                        bottomLeft: Radius.circular(isUser ? 16 : 4),
                        bottomRight: Radius.circular(isUser ? 4 : 16),
                      ),
                      border: isUser ? null : Border.all(color: Colors.black12),
                      boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 3, offset: Offset(0, 1))],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!isUser)
                          const Padding(
                            padding: EdgeInsets.only(bottom: 4),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.auto_awesome, size: 13, color: Color(0xFF0F6B4E)),
                                SizedBox(width: 4),
                                Text('AI BMT Ash-Shirot', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF0F6B4E))),
                              ],
                            ),
                          ),
                        Text(
                          '${msg['text']}',
                          style: TextStyle(
                            color: isUser ? Colors.white : Colors.black87,
                            fontSize: 13.2,
                            height: 1.42,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            height: 42,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _pertanyaanCepat.length,
              separatorBuilder: (_, __) => const SizedBox(width: 6),
              itemBuilder: (context, idx) {
                final q = '${_pertanyaanCepat[idx]}';
                return ActionChip(
                  backgroundColor: const Color(0xFFE6F2EE),
                  side: const BorderSide(color: Color(0xFF0F6B4E), width: 0.7),
                  label: Text(q, style: const TextStyle(fontSize: 11.5, color: Color(0xFF0F6B4E), fontWeight: FontWeight.w600)),
                  onPressed: () => _kirimPesan(q),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
            decoration: const BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, -1))],
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _msgCtrl,
                      textInputAction: TextInputAction.send,
                      onSubmitted: _kirimPesan,
                      decoration: InputDecoration(
                        hintText: 'Tulis pertanyaan seputar TAMROH / BMT...',
                        hintStyle: const TextStyle(fontSize: 13),
                        filled: true,
                        fillColor: const Color(0xFFF4F7F5),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    backgroundColor: const Color(0xFF0F6B4E),
                    radius: 22,
                    child: IconButton(
                      icon: const Icon(Icons.send, color: Colors.white, size: 20),
                      onPressed: () => _kirimPesan(_msgCtrl.text),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
