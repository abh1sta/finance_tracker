import 'package:flutter/material.dart';

class RiwayatPengeluaranPage extends StatelessWidget {
  const RiwayatPengeluaranPage({Key? key}) : super(key: key);

  // sample data grouped by date
  final Map<String, List<_Tx>> _groups = const {
    'Jumat, 31 Okt 2025': [
      _Tx(title: 'Gaji Bulanan', date: '2025-01-05', amount: '+Rp 5.000.000', positive: true),
      _Tx(title: 'Belanja Bulanan', date: '2025-01-05', amount: '-Rp 150.000', positive: false),
      _Tx(title: 'Gaji Bulanan', date: '2025-01-05', amount: '-Rp 5.000.000', positive: false),
    ],
    'Kamis, 30 Okt 2025': [
      _Tx(title: 'Gaji Bulanan', date: '2025-01-05', amount: '+Rp 5.000.000', positive: true),
    ],
  };

  @override
  Widget build(BuildContext context) {
    final groups = _groups;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // top icons row
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFF2FB),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.account_balance_wallet_outlined, color: Color(0xFF40507A)),
                  ),
                  const Spacer(),
                  IconButton(onPressed: () {}, icon: const Icon(Icons.dark_mode_outlined, color: Colors.black87)),
                  IconButton(onPressed: () {}, icon: const Icon(Icons.menu, color: Colors.black87)),
                ],
              ),
              const SizedBox(height: 18),

              // title + subtitle
              const Text(
                'Riwayat Pengeluaran',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: Color(0xFF2E3340)),
              ),
              const SizedBox(height: 6),
              const Text('Ringkasan Keuangan Anda', style: TextStyle(fontSize: 13.5, color: Color(0xFF9AA0A6))),
              const SizedBox(height: 18),

              // category selector (clickable)
              GestureDetector(
                onTap: () => _showKategoriSheet(context),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFFE6E6E8)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12.withOpacity(0.03),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        )
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Text('Pilih Kategori', style: TextStyle(color: Color(0xFF4B4B4B))),
                        SizedBox(width: 8),
                        Icon(Icons.keyboard_arrow_down, size: 18, color: Colors.black54),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // groups
              ...groups.entries.map((entry) {
                final dateLabel = entry.key;
                final items = entry.value;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(dateLabel, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                      const SizedBox(height: 10),

                      // card with list of transactions
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFE6E6E8)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12.withOpacity(0.05),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            )
                          ],
                        ),
                        child: Column(
                          children: [
                            for (var i = 0; i < items.length; i++) ...[
                              if (i > 0)
                                const Divider(height: 1, indent: 12, endIndent: 12, color: Color(0xFFF0F0F0)),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                child: _TransactionRow(tx: items[i]),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // ==========================
  // BOTTOM SHEET KATEGORI
  // ==========================
  void _showKategoriSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            top: 10,
            left: 20,
            right: 20,
          ),
          child: StatefulBuilder(
            builder: (context, setState) {
              bool gaji = false;
              bool belanja = false;
              bool lainnya = false;

              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: Colors.black26,
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Pilih Kategori Transaksi",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                      ),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            gaji = false;
                            belanja = false;
                            lainnya = false;
                          });
                        },
                        child: const Text("Hapus"),
                      )
                    ],
                  ),
                  const SizedBox(height: 14),

                  _kategoriTile("Gaji Bulanan", gaji, (val) {
                    setState(() => gaji = val!);
                  }),
                  _kategoriTile("Belanja Bulanan", belanja, (val) {
                    setState(() => belanja = val!);
                  }),
                  _kategoriTile("Lainnya", lainnya, (val) {
                    setState(() => lainnya = val!);
                  }),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2D3B8F),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text(
                        "Selesai",
                        style: TextStyle(fontSize: 15, color: Colors.white),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),
                ],
              );
            },
          ),
        );
      },
    );
  }
}

// ====================================
// Transaction Row
// ====================================
class _TransactionRow extends StatelessWidget {
  final _Tx tx;
  const _TransactionRow({Key? key, required this.tx}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final amountColor = tx.positive ? const Color(0xFF1EA656) : const Color(0xFFE02424);

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(tx.title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              Text(tx.date, style: const TextStyle(fontSize: 12, color: Color(0xFF9AA0A6))),
            ],
          ),
        ),
        Text(tx.amount, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: amountColor)),
      ],
    );
  }
}

// ====================================
// Model
// ====================================
class _Tx {
  final String title;
  final String date;
  final String amount;
  final bool positive;

  const _Tx({
    required this.title,
    required this.date,
    required this.amount,
    required this.positive,
  });
}

// ====================================
// Kategori List Tile
// ====================================
Widget _kategoriTile(String label, bool value, Function(bool?) onChanged) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 15)),
        Checkbox(
          value: value,
          onChanged: onChanged,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
      ],
    ),
  );
}
