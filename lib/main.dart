import 'package:flutter/material.dart';

void main() {
  runApp(const AbonMuApp());
}

class AbonMuApp extends StatelessWidget {
  const AbonMuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AbonMu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE65100),
          primary: const Color(0xFFE65100),
        ),
        useMaterial3: true,
        fontFamily: 'Poppins',
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const DashboardPage(),
    const ProduksiPage(),
    const ProdukStokPage(),
    const PenjualanPage(),
    const LaporanPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(0, Icons.dashboard_rounded, 'Dashboard'),
                _buildNavItem(1, Icons.factory_rounded, 'Produksi'),
                _buildNavItem(2, Icons.inventory_2_rounded, 'Produk & Stok'),
                _buildNavItem(3, Icons.shopping_cart_rounded, 'Penjualan'),
                _buildNavItem(4, Icons.bar_chart_rounded, 'Laporan'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFFE65100).withOpacity(0.12)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? const Color(0xFFE65100) : Colors.grey[400],
              size: 24,
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight:
                    isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected ? const Color(0xFFE65100) : Colors.grey[400],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  DASHBOARD PAGE
// ─────────────────────────────────────────────
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 120,
            pinned: true,
            backgroundColor: const Color(0xFFE65100),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFE65100), Color(0xFFBF360C)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                padding: const EdgeInsets.fromLTRB(20, 60, 20, 16),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Center(
                        child: Text(
                          'A',
                          style: TextStyle(
                            color: Color(0xFFE65100),
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Rumah Produksi Abon',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          'Sistem Administrasi',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Kamis, 26 Feb 2026',
                          style: TextStyle(color: Colors.white70, fontSize: 11),
                        ),
                        Text(
                          '23:07 WIB',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Dashboard',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A1A2E),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Summary Cards Grid
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.4,
                    children: const [
                      _SummaryCard(
                        label: 'Produksi Bulan Ini',
                        value: '3.900',
                        unit: 'bungkus',
                        icon: Icons.factory_rounded,
                        iconColor: Color(0xFF1565C0),
                        iconBg: Color(0xFFE3F2FD),
                      ),
                      _SummaryCard(
                        label: 'Penjualan Bulan Ini',
                        value: 'Rp 14.430.000',
                        unit: '3 transaksi',
                        icon: Icons.shopping_cart_rounded,
                        iconColor: Color(0xFF2E7D32),
                        iconBg: Color(0xFFE8F5E9),
                      ),
                      _SummaryCard(
                        label: 'Pengeluaran Bulan Ini',
                        value: 'Rp 200.000',
                        unit: 'total biaya',
                        icon: Icons.receipt_long_rounded,
                        iconColor: Color(0xFFC62828),
                        iconBg: Color(0xFFFFEBEE),
                      ),
                      _SummaryCard(
                        label: 'Laba Bersih',
                        value: 'Rp 14.230.000',
                        unit: 'bulan ini',
                        icon: Icons.trending_up_rounded,
                        iconColor: Color(0xFF6A1B9A),
                        iconBg: Color(0xFFF3E5F5),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Statistik Penjualan
                  _SectionCard(
                    title: 'Statistik Penjualan',
                    icon: Icons.pie_chart_rounded,
                    iconColor: const Color(0xFF1565C0),
                    child: Column(
                      children: [
                        _StatRow('Total Transaksi', '3', isHighlight: false),
                        const Divider(height: 16),
                        _StatRow('Rata-rata per Transaksi', 'Rp 4.810.000',
                            isHighlight: true),
                        const Divider(height: 16),
                        _StatRow('Total Pendapatan', 'Rp 14.430.000',
                            isHighlight: true, isGreen: true),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Produk Terlaris
                  _SectionCard(
                    title: 'Produk Terlaris',
                    icon: Icons.local_fire_department_rounded,
                    iconColor: const Color(0xFFE65100),
                    child: Column(
                      children: [
                        _ProductRankRow(
                            rank: 1,
                            name: 'Abon ayam 15gram',
                            value: '2.400'),
                        const SizedBox(height: 8),
                        _ProductRankRow(
                            rank: 2,
                            name: 'Abon ayam 15gram MBG',
                            value: '10'),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Two columns: Produksi & Penjualan Terbaru
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _SectionCard(
                          title: 'Produksi Terbaru',
                          icon: Icons.access_time_rounded,
                          iconColor: const Color(0xFF1565C0),
                          child: Column(
                            children: [
                              _ProduksiItem(
                                name: 'Abon ayam 15gram MBG',
                                date: '12 Feb 2026',
                                qty: '1.500 bungkus',
                              ),
                              const SizedBox(height: 10),
                              _ProduksiItem(
                                name: 'Abon ayam 15gram',
                                date: '10 Feb 2026',
                                qty: '2.400 bungkus',
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _SectionCard(
                          title: 'Penjualan Terbaru',
                          icon: Icons.receipt_rounded,
                          iconColor: const Color(0xFF2E7D32),
                          child: Column(
                            children: [
                              _PenjualanItem(
                                  inv: 'INV-20260212-0001',
                                  type: 'Umum',
                                  amount: 'Rp 30.000',
                                  date: '12 Feb'),
                              const SizedBox(height: 8),
                              _PenjualanItem(
                                  inv: 'INV-20260211-0001',
                                  type: 'Umum',
                                  amount: 'Rp 7.200.000',
                                  date: '11 Feb'),
                              const SizedBox(height: 8),
                              _PenjualanItem(
                                  inv: 'INV-20260210-0001',
                                  type: 'Umum',
                                  amount: 'Rp 7.200.000',
                                  date: '10 Feb'),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ── Stok Menipis ──
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFF8E1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Icons.warning_amber_rounded,
                                color: Color(0xFFF9A825),
                                size: 18,
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              'Stok Menipis',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: Color(0xFF1A1A2E),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: _StokCard(
                                nama: 'Abon ayam 15gram',
                                stok: '0 bungkus',
                                label: 'Stok tersisa',
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _StokCard(
                                nama: 'Abon ayam 40gram',
                                stok: '0 bungkus',
                                label: 'Stok tersisa',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ── Info Login ──
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A1A2E),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE65100),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.person_rounded,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Login sebagai:',
                              style: TextStyle(
                                  color: Colors.white54, fontSize: 11),
                            ),
                            Text(
                              'Administrator',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            Text(
                              'Admin',
                              style: TextStyle(
                                  color: Colors.white54, fontSize: 11),
                            ),
                          ],
                        ),
                        const Spacer(),
                        TextButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.logout_rounded,
                              color: Color(0xFFE65100), size: 18),
                          label: const Text(
                            'Logout',
                            style: TextStyle(
                                color: Color(0xFFE65100),
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Widget Helpers ──

class _SummaryCard extends StatelessWidget {
  final String label, value, unit;
  final IconData icon;
  final Color iconColor, iconBg;

  const _SummaryCard({
    required this.label,
    required this.value,
    required this.unit,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor, size: 18),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A2E),
                ),
              ),
              Text(
                unit,
                style: TextStyle(fontSize: 10, color: Colors.grey[500]),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color iconColor;
  final Widget child;

  const _SectionCard({
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor, size: 18),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Color(0xFF1A1A2E),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  final String label, value;
  final bool isHighlight, isGreen;

  const _StatRow(this.label, this.value,
      {this.isHighlight = false, this.isGreen = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(fontSize: 13, color: Colors.grey[600])),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight:
                isHighlight ? FontWeight.bold : FontWeight.normal,
            color: isGreen
                ? const Color(0xFF2E7D32)
                : const Color(0xFF1A1A2E),
          ),
        ),
      ],
    );
  }
}

class _ProductRankRow extends StatelessWidget {
  final int rank;
  final String name, value;

  const _ProductRankRow(
      {required this.rank, required this.name, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: rank == 1
                ? const Color(0xFFE65100)
                : Colors.grey[300],
            borderRadius: BorderRadius.circular(6),
          ),
          child: Center(
            child: Text(
              '$rank',
              style: TextStyle(
                color: rank == 1 ? Colors.white : Colors.grey[700],
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(name,
              style: const TextStyle(fontSize: 13),
              overflow: TextOverflow.ellipsis),
        ),
        Text(
          value,
          style: const TextStyle(
              fontWeight: FontWeight.bold, fontSize: 13),
        ),
      ],
    );
  }
}

class _ProduksiItem extends StatelessWidget {
  final String name, date, qty;

  const _ProduksiItem(
      {required this.name, required this.date, required this.qty});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(name,
            style: const TextStyle(
                fontSize: 12, fontWeight: FontWeight.w600),
            maxLines: 2,
            overflow: TextOverflow.ellipsis),
        Text(date,
            style: TextStyle(fontSize: 11, color: Colors.grey[500])),
        const SizedBox(height: 4),
        Container(
          padding:
              const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: const Color(0xFFFFEBEE),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            qty,
            style: const TextStyle(
                fontSize: 11,
                color: Color(0xFFE65100),
                fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}

class _PenjualanItem extends StatelessWidget {
  final String inv, type, amount, date;

  const _PenjualanItem(
      {required this.inv,
      required this.type,
      required this.amount,
      required this.date});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(inv,
            style: const TextStyle(
                fontSize: 11, fontWeight: FontWeight.w600),
            overflow: TextOverflow.ellipsis),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(type,
                style:
                    TextStyle(fontSize: 10, color: Colors.grey[500])),
            Text(date,
                style:
                    TextStyle(fontSize: 10, color: Colors.grey[500])),
          ],
        ),
        Text(
          amount,
          style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A2E)),
        ),
      ],
    );
  }
}

class _StokCard extends StatelessWidget {
  final String nama, stok, label;

  const _StokCard(
      {required this.nama, required this.stok, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFDE7),
        border: Border.all(color: const Color(0xFFFFF176), width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            nama,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[700],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            stok,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFFE65100),
            ),
          ),
          Text(
            label,
            style: TextStyle(fontSize: 11, color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  PLACEHOLDER PAGES
// ─────────────────────────────────────────────
class ProduksiPage extends StatelessWidget {
  const ProduksiPage({super.key});
  @override
  Widget build(BuildContext context) => _PlaceholderPage(
      title: 'Produksi', icon: Icons.factory_rounded);
}

class ProdukStokPage extends StatelessWidget {
  const ProdukStokPage({super.key});
  @override
  Widget build(BuildContext context) => _PlaceholderPage(
      title: 'Produk & Stok', icon: Icons.inventory_2_rounded);
}

class PenjualanPage extends StatelessWidget {
  const PenjualanPage({super.key});
  @override
  Widget build(BuildContext context) => _PlaceholderPage(
      title: 'Penjualan', icon: Icons.shopping_cart_rounded);
}

class LaporanPage extends StatelessWidget {
  const LaporanPage({super.key});
  @override
  Widget build(BuildContext context) =>
      _PlaceholderPage(title: 'Laporan', icon: Icons.bar_chart_rounded);
}

class _PlaceholderPage extends StatelessWidget {
  final String title;
  final IconData icon;

  const _PlaceholderPage({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        title: Text(title,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFE65100),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 72, color: const Color(0xFFE65100).withOpacity(0.3)),
            const SizedBox(height: 16),
            Text(
              'Halaman $title',
              style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A2E)),
            ),
            const SizedBox(height: 8),
            Text(
              'Konten akan ditampilkan di sini',
              style: TextStyle(color: Colors.grey[500]),
            ),
          ],
        ),
      ),
    );
  }
}