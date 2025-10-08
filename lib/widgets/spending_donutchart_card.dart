import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class SpendingDonutChartCard extends StatefulWidget {
  const SpendingDonutChartCard({super.key});

  @override
  State<SpendingDonutChartCard> createState() => _SpendingDonutChartCardState();
}

class _SpendingDonutChartCardState extends State<SpendingDonutChartCard>
    with TickerProviderStateMixin {
  late TabController _tabController;

  bool _isChartDataLoaded = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);

    Future.delayed(const Duration(milliseconds: 500), () {
      // Delay lebih lama
      if (mounted) {
        setState(() {
          _isChartDataLoaded = true;
        });
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TabBar(
              controller: _tabController,
              indicatorColor: Colors.teal,
              labelColor: Colors.teal,
              unselectedLabelColor: Colors.grey,
              tabs: const [
                Tab(text: 'Category'),
                Tab(text: 'Account'),
                Tab(text: 'Merchant'),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 350,
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildCategoryView(),
                  const Center(child: Text('Account View')),
                  const Center(child: Text('Merchant View')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryView() {
    return Column(
      children: [
        SizedBox(
          height: 250,
          child: Stack(
            alignment: Alignment.center,
            children: [
              PieChart(
                swapAnimationDuration: const Duration(milliseconds: 750),
                swapAnimationCurve: Curves.ease,
                PieChartData(
                  sectionsSpace: 3,
                  centerSpaceRadius: 70,
                  startDegreeOffset: -90,
                  sections: _isChartDataLoaded
                      ? showingSections()
                      : initialSections(),
                ),
              ),
              const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Total Spending', style: TextStyle(color: Colors.grey)),
                  Text(
                    '\$440.00',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 20,
          runSpacing: 10,
          alignment: WrapAlignment.center,
          children: const [
            LegendItem(color: Color(0xFF00A389), text: 'Food & Groceries'),
            LegendItem(color: Color(0xFF0077B6), text: 'Transportation'),
            LegendItem(color: Color(0xFF6A057F), text: 'Subscriptions'),
          ],
        ),
      ],
    );
  }

  List<PieChartSectionData> showingSections() {
    return List.generate(5, (i) {
      const double radius = 50.0;
      switch (i) {
        case 0:
          return PieChartSectionData(
            color: const Color(0xFF00A389),
            value: 40,
            title: '40%',
            radius: radius,
            titleStyle: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          );
        case 1:
          return PieChartSectionData(
            color: const Color(0xFF0077B6),
            value: 42,
            title: '42%',
            radius: radius,
            titleStyle: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          );
        case 2:
          return PieChartSectionData(
            color: const Color(0xFF6A057F),
            value: 18,
            title: '',
            radius: radius,
          );
        case 3:
          return PieChartSectionData(
            color: const Color(0xFFE56B6F),
            value: 8,
            title: '',
            radius: radius,
          );
        case 4:
          return PieChartSectionData(
            color: const Color(0xFFF7B801),
            value: 2,
            title: '',
            radius: radius,
          );
        default:
          throw Error();
      }
    });
  }

  List<PieChartSectionData> initialSections() {
    return List.generate(5, (i) {
      final color = showingSections()[i].color;
      return PieChartSectionData(
        color: color,
        value: 0,
        title: '',
        radius: 50.0,
      );
    });
  }
}

class LegendItem extends StatelessWidget {
  final Color color;
  final String text;

  const LegendItem({super.key, required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 12, height: 12, color: color),
        const SizedBox(width: 8),
        Text(text),
      ],
    );
  }
}
