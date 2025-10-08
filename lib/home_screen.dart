import 'package:flutter/material.dart';
// Impor widget kustom baru
import 'widgets/custom_bottom_nav_bar.dart';
import 'widgets/spending_barchart_card.dart';
import 'widgets/spending_donutchart_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 1;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(), // AppBar tetap sama
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: const [
            SpendingBarChartCard(),
            SizedBox(height: 20),
            SpendingDonutChartCard(),
          ],
        ),
      ),

      // GANTI BAGIAN INI
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF208B83),
        elevation: 4.0,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  // Method _buildAppBar() tidak perlu diubah
  AppBar _buildAppBar() {
    // ... (kode dari jawaban sebelumnya)
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.menu, color: Colors.black87),
        onPressed: () {},
      ),
      title: SegmentedButton<int>(
        segments: const <ButtonSegment<int>>[
          ButtonSegment<int>(value: 0, label: Text('Overview')),
          ButtonSegment<int>(value: 1, label: Text('This Month')),
        ],
        selected: const <int>{1},
        onSelectionChanged: (Set<int> newSelection) {},
        style: SegmentedButton.styleFrom(
          backgroundColor: Colors.grey[200],
          foregroundColor: Colors.black54,
          selectedForegroundColor: Colors.white,
          selectedBackgroundColor: const Color(0xFF208B83),
        ),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          icon: const Icon(Icons.more_horiz, color: Colors.black87),
          onPressed: () {},
        ),
      ],
    );
  }
}
