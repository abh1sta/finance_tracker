import 'package:flutter/material.dart';

class SidebarMenu extends StatelessWidget {
  final String activeMenu; // yang aktif

  const SidebarMenu({
    super.key,
    required this.activeMenu,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: 260,
          height: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          decoration: const BoxDecoration(
            color: Colors.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ❌ Tombol close
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Padding(
                  padding: EdgeInsets.only(bottom: 20),
                  child: Icon(Icons.close, size: 24, color: Colors.black87),
                ),
              ),

              _buildMenuItem(context, "Dashboard", activeMenu == "Dashboard"),
              const SizedBox(height: 20),

              _buildMenuItem(context, "Total Saldo", activeMenu == "Total Saldo"),
              const SizedBox(height: 20),

              _buildMenuItem(context, "Pengeluaran", activeMenu == "Pengeluaran"),
              const SizedBox(height: 20),

              _buildMenuItem(context, "Pemasukan", activeMenu == "Pemasukan"),
              const SizedBox(height: 40),

              // 🔴 Menu Keluar
              GestureDetector(
                onTap: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                child: const Text(
                  "Keluar",
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, String title, bool isActive) {
    return GestureDetector(
      onTap: () {
        // Tutup sidebar dulu
        Navigator.pop(context);

        // Navigasi ke halaman sesuai nama menu
        switch (title) {
          case "Dashboard":
            Navigator.pushReplacementNamed(context, '/dashboard');
            break;
          case "Total Saldo":
            Navigator.pushReplacementNamed(context, '/saldo');
            break;
          case "Pengeluaran":
            Navigator.pushReplacementNamed(context, '/pengeluaran');
            break;
          case "Pemasukan":
            Navigator.pushReplacementNamed(context, '/pemasukan');
            break;
        }
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        decoration: BoxDecoration(
          color: isActive ? Colors.grey.shade300 : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      ),
    );
  }
}
