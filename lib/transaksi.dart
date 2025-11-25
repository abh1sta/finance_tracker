import 'package:flutter/material.dart';
import 'dashboard_page.dart'; // path 

class TransaksiTerbaruPage extends StatefulWidget {
  const TransaksiTerbaruPage({super.key});

  @override
  State<TransaksiTerbaruPage> createState() => _TransaksiTerbaruPageState();
}

class _TransaksiTerbaruPageState extends State<TransaksiTerbaruPage> {
  String? selectedKategori; // 🔹 menyimpan kategori terpilih

  // 🔹 daftar kategori
  final List<String> kategoriList = [
    "Gaji Bulanan",
    "Belanja Bulanan",
    "Transportasi",
  ];

  // 🔹 fungsi untuk munculin bottom sheet kategori
  void _showKategoriSheet() async {
    final result = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 50,
                height: 5,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              const Text(
                "Pilih Kategori",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              ...kategoriList.map((kategori) {
                return ListTile(
                  title: Text(
                    kategori,
                    style: const TextStyle(fontSize: 16),
                  ),
                  onTap: () {
                    Navigator.pop(context, kategori); // kirim balik kategori
                  },
                );
              }),
            ],
          ),
        );
      },
    );

    // 🔹 kalau user memilih salah satu kategori
    if (result != null) {
      setState(() {
        selectedKategori = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Navbar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFF2FB),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.account_balance_wallet_outlined,
                      color: Color(0xFF2D3B8F),
                      size: 26,
                    ),
                  ),
                  Row(
                    children: const [
                      Icon(
                        Icons.dark_mode_outlined,
                        color: Colors.black87,
                        size: 24,
                      ),
                      SizedBox(width: 16),
                      Icon(
                        Icons.menu_rounded,
                        color: Colors.black87,
                        size: 24,
                      ),
                    ],
                  )
                ],
              ),

              const SizedBox(height: 32),

              // 🔹 Judul halaman dengan tombol back
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, size: 22),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DashboardPage(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Transaksi Terbaru",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        "Ringkasan Keuangan Anda",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // 🔹 Dropdown Kategori (klik munculin sheet)
              GestureDetector(
                onTap: _showKategoriSheet,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black26),
                    borderRadius: BorderRadius.circular(6),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                    color: Colors.white,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        selectedKategori ?? "Pilih Kategori",
                        style: TextStyle(
                          fontSize: 14,
                          color: selectedKategori == null
                              ? Colors.grey
                              : Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Icon(Icons.keyboard_arrow_down_rounded, size: 20),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 28),

              // 🔹 Hari 1
              const Text(
                "Jumat, 31 Okt 2025",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 12),

              _buildTransactionCard([
                _TransactionItem("Gaji Bulanan", "2025-01-05", "+Rp 5.000.000",
                    const Color(0xFF00B14F)),
                _TransactionItem("Belanja Bulanan", "2025-01-05", "-Rp 150.000",
                    Colors.redAccent),
                _TransactionItem(
                    "Gaji Bulanan", "2025-01-05", "-Rp 5.000.000", Colors.red),
              ]),

              const SizedBox(height: 28),

              // 🔹 Hari 2
              const Text(
                "Kamis, 30 Okt 2025",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 12),

              _buildTransactionCard([
                _TransactionItem("Gaji Bulanan", "2025-01-05", "+Rp 5.000.000",
                    const Color(0xFF00B14F)),
              ]),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 Widget Card Transaksi
  Widget _buildTransactionCard(List<_TransactionItem> items) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black26),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          for (int i = 0; i < items.length; i++) ...[
            _buildTransactionRow(items[i]),
            if (i != items.length - 1)
              Divider(color: Colors.grey.shade300, height: 16),
          ],
        ],
      ),
    );
  }

  // 🔹 Widget isi transaksi (per baris)
  Widget _buildTransactionRow(_TransactionItem item) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              item.date,
              style: const TextStyle(fontSize: 13, color: Colors.grey),
            ),
          ],
        ),
        Text(
          item.amount,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: item.color,
          ),
        ),
      ],
    );
  }
}

// 🔹 Model data transaksi
class _TransactionItem {
  final String title;
  final String date;
  final String amount;
  final Color color;

  _TransactionItem(this.title, this.date, this.amount, this.color);
}
