import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class SpendingBarChartCard extends StatefulWidget {
  const SpendingBarChartCard({super.key});

  @override
  State<SpendingBarChartCard> createState() => _SpendingBarChartCardState();
}

class _SpendingBarChartCardState extends State<SpendingBarChartCard> {
  bool _isDataLoaded = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        setState(() {
          _isDataLoaded = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Total Spending',
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              '\$440.00',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 150,
              child: BarChart(
                swapAnimationDuration: const Duration(milliseconds: 800),
                swapAnimationCurve: Curves.easeOutCubic,
                mainBarData(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  BarChartData mainBarData() {
    return BarChartData(
      alignment: BarChartAlignment.spaceAround,
      maxY: 800,
      barTouchData: BarTouchData(enabled: false),
      titlesData: FlTitlesData(
        show: true,
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: getBottomTitles,
            reservedSize: 38,
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 40,
            getTitlesWidget: getLeftTitles,
          ),
        ),
      ),
      borderData: FlBorderData(show: false),
      gridData: const FlGridData(show: false),
      barGroups: _isDataLoaded ? showingGroups() : initialGroups(),
      extraLinesData: ExtraLinesData(
        horizontalLines: [
          HorizontalLine(
            y: 550,
            color: Colors.orange,
            strokeWidth: 2,
            dashArray: [10, 4],
            label: HorizontalLineLabel(
              show: true,
              labelResolver: (line) => 'Avg 6 month',
              alignment: Alignment.topLeft,
              style: const TextStyle(
                color: Colors.black,
                backgroundColor: Colors.orange,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<BarChartGroupData> showingGroups() => List.generate(6, (i) {
    switch (i) {
      case 0:
        return makeGroupData(0, 480, barColor: const Color(0xFF5DB075));
      case 1:
        return makeGroupData(1, 700, barColor: const Color(0xFF5DB075));
      case 2:
        return makeGroupData(2, 620, barColor: const Color(0xFF5DB075));
      case 3:
        return makeGroupData(3, 810, barColor: const Color(0xFF5DB075));
      case 4:
        return makeGroupData(4, 680, barColor: const Color(0xFF5DB075));
      case 5:
        return makeGroupData(5, 490, barColor: const Color(0xFF208B83));
      default:
        return throw Error();
    }
  });

  List<BarChartGroupData> initialGroups() => List.generate(6, (i) {
    return makeGroupData(i, 0); // Nilai y = 0
  });

  BarChartGroupData makeGroupData(
    int x,
    double y, {
    Color barColor = Colors.transparent,
  }) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: barColor,
          width: 22,
          borderRadius: BorderRadius.circular(6),
        ),
      ],
    );
  }

  Widget getLeftTitles(double value, TitleMeta meta) {
    const style = TextStyle(color: Colors.grey, fontSize: 14);
    String text;
    if (value == 200 || value == 400 || value == 600 || value == 800) {
      text = '\$${value.toInt()}';
    } else {
      return Container();
    }
    return Text(text, style: style, textAlign: TextAlign.left);
  }

  Widget getBottomTitles(double value, TitleMeta meta) {
    const style = TextStyle(
      color: Colors.grey,
      fontWeight: FontWeight.bold,
      fontSize: 14,
    );
    Widget text;
    switch (value.toInt()) {
      case 0:
        text = const Text("Apr'25", style: style);
        break;
      case 1:
        text = const Text("May'25", style: style);
        break;
      case 2:
        text = const Text("Jun'25", style: style);
        break;
      case 3:
        text = const Text("Jul'25", style: style);
        break;
      case 4:
        text = const Text("Aug'25", style: style);
        break;
      case 5:
        text = const Text("Sep'25", style: style);
        break;
      default:
        text = const Text('', style: style);
        break;
    }
    return SideTitleWidget(axisSide: meta.axisSide, child: text);
  }
}
