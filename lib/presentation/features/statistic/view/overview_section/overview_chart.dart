import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class OverviewChart extends StatefulWidget {
  const OverviewChart({super.key});

  @override
  State<OverviewChart> createState() => _OverviewChartState();
}

class _OverviewChartState extends State<OverviewChart> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}


class DonutChartExample extends StatefulWidget {
  const DonutChartExample({super.key});

  @override
  State<DonutChartExample> createState() => _DonutChartExampleState();
}

class _DonutChartExampleState extends State<DonutChartExample> {
  // Ẩn/hiện phần chạm (touch)
  int touchedIndex = -1; 
  
  // Dữ liệu mẫu
  final List<Map<String, dynamic>> chartData = [
    {'name': 'Food', 'percent': 28.0, 'color': Colors.orange},
    {'name': 'Investment', 'percent': 22.0, 'color': Colors.teal},
    {'name': 'Others', 'percent': 45.0, 'color': Colors.grey.shade300},
    {'name': 'Groceries', 'percent': 2.0, 'color': Colors.orange.shade200},
    {'name': 'Bills', 'percent': 3.0, 'color': Colors.green.shade700},
  ];

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.3,
      child: PieChart(
        PieChartData(
          // 1. Tạo hình bánh vòng (Donut)
          sectionsSpace: 4, // Khoảng cách giữa các phần
          centerSpaceRadius: 60, // 👈 Độ lớn của lỗ tròn ở giữa (tạo hình Donut)
          
          // 2. Thiết lập thuộc tính khi người dùng chạm vào (tùy chọn)
          pieTouchData: PieTouchData(
            touchCallback: (FlTouchEvent event, pieTouchResponse) {
              setState(() {
                if (!event.isInterestedForInteractions ||
                    pieTouchResponse == null ||
                    pieTouchResponse.touchedSection == null) {
                  touchedIndex = -1;
                  return;
                }
                touchedIndex = pieTouchResponse.touchedSection!.touchedSectionIndex;
              });
            },
          ),
          
          // 3. Tạo các phần của biểu đồ (Sections)
          sections: getSections(touchedIndex),
        ),
      ),
    );
  }

  // Hàm tạo danh sách các PieChartSectionData
  List<PieChartSectionData> getSections(int touchedIndex) {
    return List.generate(chartData.length, (i) {
      final isTouched = i == touchedIndex;
      final double fontSize = isTouched ? 20 : 16;
      final double radius = isTouched ? 80 : 70; // Tăng bán kính khi chạm

      final data = chartData[i];
      final color = data['color'] as Color;
      final percent = data['percent'] as double;

      // Kích thước của slice nhỏ hơn 5% thường không hiển thị label
      final showTitle = percent > 5; 

      return PieChartSectionData(
        color: color,
        value: percent,
        radius: radius,
        
        // Label (Tiêu đề)
        title: showTitle ? '${percent.toStringAsFixed(0)}%' : '',
        titleStyle: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.bold,
          color: color.computeLuminance() > 0.5 ? Colors.black : Colors.white,
        ),
      );
    });
  }
}