import 'package:flutter/material.dart';
import 'transaksi.dart';
import 'sidebar.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  void _openSidebar(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: "Sidebar",
      barrierColor: Colors.black.withOpacity(0.3),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (_, __, ___) {
        return Align(
          alignment: Alignment.centerLeft,
          child: SidebarMenu(activeMenu: "Dashboard"),
        );
      },
      transitionBuilder: (_, anim, __, child) {
        return SlideTransition(
          position: Tween(
            begin: const Offset(-1, 0),
            end: Offset.zero,
          ).animate(CurvedAnimation(
            parent: anim,
            curve: Curves.easeOutCubic,
          )),
          child: child,
        );
      },
    );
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
                    children: [
                      const Icon(
                        Icons.dark_mode_outlined,
                        color: Colors.black87,
                        size: 24,
                      ),
                      const SizedBox(width: 16),
                      GestureDetector(
                        onTap: () => _openSidebar(context),
                        child: const Icon(
                          Icons.menu_rounded,
                          color: Colors.black87,
                          size: 24,
                        ),
                      ),
                    ],
                  )
                ],
              ),

              const SizedBox(height: 32),

              // 🔹 Header judul
              const Text(
                "Dashboard",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "Ringkasan Keuangan Anda",
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 20),

              // 🔹 CARD — Total Saldo
              _buildCardWrapper(
                child: _buildSummaryCard(
                  title: "Total Saldo",
                  amount: "Rp 15.750.000",
                  subtitle: "Saldo saat ini",
                  icon: Icons.account_balance_wallet_outlined,
                  iconColor: const Color(0xFF2D3B8F),
                ),
              ),
              const SizedBox(height: 20),

              // 🔹 CARD — Pemasukan
              _buildCardWrapper(
                child: _buildSummaryCard(
                  title: "Pemasukan",
                  amount: "Rp 25.000.000",
                  subtitle: "Total pemasukan bulan ini",
                  amountColor: Colors.green,
                  icon: Icons.north_east,
                  iconBgColor: Colors.green.shade50,
                  iconColor: Colors.green,
                ),
              ),
              const SizedBox(height: 20),

              // 🔹 CARD — Pengeluaran
              _buildCardWrapper(
                child: _buildSummaryCard(
                  title: "Pengeluaran",
                  amount: "Rp 9.250.000",
                  subtitle: "Total pengeluaran bulan ini",
                  amountColor: Colors.red,
                  icon: Icons.south,
                  iconBgColor: Colors.red.shade50,
                  iconColor: Colors.red,
                ),
              ),
              const SizedBox(height: 20),

              // 🔹 CARD — Transaksi Terbaru
              _buildCardWrapper(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(14)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header transaksi
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Transaksi Terbaru",
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                              color: Colors.black87,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const TransaksiTerbaruPage(),
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: const Color(0xFF2D3B8F),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Row(
                                children: [
                                  Text(
                                    "Lihat Semua",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(width: 4),
                                  Icon(
                                    Icons.arrow_forward,
                                    color: Colors.white,
                                    size: 14,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),

                      _buildTransactionItem(
                        title: "Gaji Bulanan",
                        date: "2025-01-05",
                        amount: "+Rp 5.000.000",
                        amountColor: Colors.green,
                      ),
                      _buildDivider(),
                      _buildTransactionItem(
                        title: "Belanja Bulanan",
                        date: "2025-01-05",
                        amount: "-Rp 150.000",
                        amountColor: Colors.red,
                      ),
                      _buildDivider(),
                      _buildTransactionItem(
                        title: "Tagihan Internet",
                        date: "2025-01-05",
                        amount: "-Rp 350.000",
                        amountColor: Colors.red,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 Wrapper untuk semua card (biar border & shadow seragam)
  Widget _buildCardWrapper({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black.withOpacity(0.1), width: 1),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }

  // 🔹 Divider lembut antar transaksi
  Widget _buildDivider() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      height: 1,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
    );
  }

  // 🔹 Reusable Widget — Card Ringkasan
  Widget _buildSummaryCard({
    required String title,
    required String amount,
    required String subtitle,
    IconData? icon,
    Color iconColor = const Color(0xFF2D3B8F),
    Color? iconBgColor,
    Color amountColor = Colors.black87,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(14)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                amount,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: amountColor,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconBgColor ?? const Color(0xFFF1F2F6),
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Item Transaksi
  Widget _buildTransactionItem({
    required String title,
    required String date,
    required String amount,
    required Color amountColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                date,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
          Text(
            amount,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: amountColor,
            ),
          ),
        ],
      ),
    );
  }
}
