import 'package:flutter/material.dart';

// MOCK DATA CLASS - Filtreleme verileri için
class DailyReportData {
  final double totalSales;
  final int transactionCount;
  final double netSales;
  final String netSalesDescription;
  final double cashPayment;
  final String cashPaymentDescription;
  final double cardPayment;
  final String cardPaymentDescription;
  final List<Map<String, dynamic>> salesTrend;
  final List<Map<String, dynamic>> returnsTrend;
  final List<Map<String, dynamic>> netTrend;

  DailyReportData({
    required this.totalSales,
    required this.transactionCount,
    required this.netSales,
    required this.netSalesDescription,
    required this.cashPayment,
    required this.cashPaymentDescription,
    required this.cardPayment,
    required this.cardPaymentDescription,
    required this.salesTrend,
    required this.returnsTrend,
    required this.netTrend,
  });
}

class DailyReportPage extends StatefulWidget {
  const DailyReportPage({super.key});

  @override
  State<DailyReportPage> createState() => _DailyReportPageState();
}

class _DailyReportPageState extends State<DailyReportPage> {
  // MOCK DATA - Dropdown seçenekleri
  String _selectedBranch = 'Depo';
  String _selectedTimeRange = 'Bu hafta';
  String _selectedCashRegister = 'R • 2. Kasa';

  final List<String> _branches = ['Depo', 'Şube 1', 'Şube 2', 'Şube 3'];
  final List<String> _timeRanges = ['Bugün', 'Bu hafta', 'Bu ay', 'Bu yıl'];
  final List<String> _cashRegisters = ['R • 2. Kasa', 'R • 1. Kasa', 'R • 3. Kasa'];

  // MOCK DATA - Gün sonu raporu verileri
  DailyReportData get _reportData {
    // Filtreleme değiştiğinde farklı veri döndürülebilir
    // Şimdilik tek bir mock veri seti
    return DailyReportData(
      totalSales: 1913,
      transactionCount: 20,
      netSales: 1913,
      netSalesDescription: 'İade yok',
      cashPayment: 765,
      cashPaymentDescription: 'Toplam Satışın %40',
      cardPayment: 1148,
      cardPaymentDescription: 'Toplam Satışın %60',
      salesTrend: [
        {'day': 'Aug 1', 'value': 2500},
        {'day': 'Aug 2', 'value': 2800},
        {'day': 'Aug 3', 'value': 3200},
        {'day': 'Aug 4', 'value': 2900},
        {'day': 'Aug 5', 'value': 4100},
        {'day': 'Aug 6', 'value': 3800},
        {'day': 'Aug 7', 'value': 3500},
      ],
      returnsTrend: [
        {'day': 'Aug 1', 'value': 200},
        {'day': 'Aug 2', 'value': 150},
        {'day': 'Aug 3', 'value': 300},
        {'day': 'Aug 4', 'value': 250},
        {'day': 'Aug 5', 'value': 100},
        {'day': 'Aug 6', 'value': 400},
        {'day': 'Aug 7', 'value': 350},
      ],
      netTrend: [
        {'day': 'Aug 1', 'value': 2300},
        {'day': 'Aug 2', 'value': 2650},
        {'day': 'Aug 3', 'value': 2900},
        {'day': 'Aug 4', 'value': 2650},
        {'day': 'Aug 5', 'value': 4000},
        {'day': 'Aug 6', 'value': 3400},
        {'day': 'Aug 7', 'value': 3150},
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Filtreleme Dropdown'ları
              _buildFilterSection(),
              
              const SizedBox(height: 24),
              
              // Genel Raporlandırma
              _buildGeneralReporting(),
              
              const SizedBox(height: 24),
              
              // Satışlar Grafiği
              _buildSalesChart(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterSection() {
    return Row(
      children: [
        Expanded(
          child: _buildDropdown(
            label: 'Şubeler',
            value: _selectedBranch,
            items: _branches,
            onChanged: (value) {
              setState(() {
                _selectedBranch = value!;
                // MOCK DATA - Filtreleme değiştiğinde veri güncellenebilir
              });
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildDropdown(
            label: 'Zaman Aralığı',
            value: _selectedTimeRange,
            items: _timeRanges,
            onChanged: (value) {
              setState(() {
                _selectedTimeRange = value!;
                // MOCK DATA - Filtreleme değiştiğinde veri güncellenebilir
              });
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildDropdown(
            label: 'Kasalar',
            value: _selectedCashRegister,
            items: _cashRegisters,
            onChanged: (value) {
              setState(() {
                _selectedCashRegister = value!;
                // MOCK DATA - Filtreleme değiştiğinde veri güncellenebilir
              });
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 4,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            underline: const SizedBox(),
            icon: Icon(Icons.keyboard_arrow_down, size: 18, color: Colors.grey[600]),
            items: items.map((item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: const TextStyle(fontSize: 13),
                ),
              );
            }).toList(),
            onChanged: onChanged,
            isDense: true,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGeneralReporting() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Genel Raporlandırma',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildReportCard(
                title: 'Toplam Satış',
                value: _reportData.totalSales,
                description: '${_reportData.transactionCount} işlem',
                color: const Color(0xFF7B2CBF), // Mor
                icon: Icons.bar_chart,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildReportCard(
                title: 'Net Satış',
                value: _reportData.netSales,
                description: _reportData.netSalesDescription,
                color: const Color(0xFF2196F3), // Mavi
                icon: Icons.show_chart,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildReportCard(
                title: 'Nakit Ödeme',
                value: _reportData.cashPayment,
                description: _reportData.cashPaymentDescription,
                color: const Color(0xFF2E7D32), // Yeşil
                icon: Icons.account_balance_wallet,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildReportCard(
                title: 'Kart Ödeme',
                value: _reportData.cardPayment,
                description: _reportData.cardPaymentDescription,
                color: const Color(0xFFF59E0B), // Sarı
                icon: Icons.credit_card,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildReportCard({
    required String title,
    required double value,
    required String description,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              Icon(
                icon,
                color: color,
                size: 20,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '₺${value.toStringAsFixed(0)}',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSalesChart() {
    final salesData = _reportData.salesTrend;
    final returnsData = _reportData.returnsTrend;
    final netData = _reportData.netTrend;
    
    final maxValue = [
      ...salesData.map((e) => e['value'] as int),
      ...returnsData.map((e) => e['value'] as int),
      ...netData.map((e) => e['value'] as int),
    ].reduce((a, b) => a > b ? a : b);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Satışlar',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              // Legend
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildLegendItem('Satış', const Color(0xFF2E7D32)), // Yeşil
                  const SizedBox(width: 16),
                  _buildLegendItem('İade', const Color(0xFFF59E0B)), // Sarı
                  const SizedBox(width: 16),
                  _buildLegendItem('Net', const Color(0xFF2196F3)), // Mavi
                ],
              ),
              const SizedBox(height: 20),
              // Y ekseni etiketleri
              SizedBox(
                height: 200,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 40,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '₺${maxValue.toStringAsFixed(0)}',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            '₺${(maxValue * 0.75).toStringAsFixed(0)}',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            '₺${(maxValue * 0.5).toStringAsFixed(0)}',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            '₺${(maxValue * 0.25).toStringAsFixed(0)}',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            '₺0',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: CustomPaint(
                        size: Size.infinite,
                        painter: MultiLineChartPainter(
                          salesData: salesData,
                          returnsData: returnsData,
                          netData: netData,
                          maxValue: maxValue.toDouble(),
                          salesColor: const Color(0xFF2E7D32), // Yeşil
                          returnsColor: const Color(0xFFF59E0B), // Sarı
                          netColor: const Color(0xFF2196F3), // Mavi
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // X ekseni etiketleri
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: salesData.map((item) {
                  return SizedBox(
                    width: 30,
                    child: Text(
                      item['day'] as String,
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey[600],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[700],
          ),
        ),
      ],
    );
  }
}

class MultiLineChartPainter extends CustomPainter {
  final List<Map<String, dynamic>> salesData;
  final List<Map<String, dynamic>> returnsData;
  final List<Map<String, dynamic>> netData;
  final double maxValue;
  final Color salesColor;
  final Color returnsColor;
  final Color netColor;

  MultiLineChartPainter({
    required this.salesData,
    required this.returnsData,
    required this.netData,
    required this.maxValue,
    required this.salesColor,
    required this.returnsColor,
    required this.netColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (salesData.isEmpty || returnsData.isEmpty || netData.isEmpty) return;

    final spacing = size.width / (salesData.length - 1);

    // Draw Sales line (Yeşil)
    _drawLine(canvas, size, salesData, spacing, salesColor, salesColor.withOpacity(0.15));
    
    // Draw Returns line (Sarı)
    _drawLine(canvas, size, returnsData, spacing, returnsColor, returnsColor.withOpacity(0.15));
    
    // Draw Net line (Mavi)
    _drawLine(canvas, size, netData, spacing, netColor, netColor.withOpacity(0.15));
  }

  void _drawLine(
    Canvas canvas,
    Size size,
    List<Map<String, dynamic>> data,
    double spacing,
    Color lineColor,
    Color fillColor,
  ) {
    final paint = Paint()
      ..color = lineColor
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..color = fillColor
      ..style = PaintingStyle.fill;

    final pointPaint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.fill;

    final points = <Offset>[];

    for (int i = 0; i < data.length; i++) {
      final value = (data[i]['value'] as int).toDouble();
      final normalizedValue = value / maxValue;
      final x = i * spacing;
      final y = size.height - (normalizedValue * size.height);
      points.add(Offset(x, y));
    }

    // Fill area under line
    final fillPath = Path();
    fillPath.moveTo(points[0].dx, size.height);
    fillPath.lineTo(points[0].dx, points[0].dy);
    for (int i = 1; i < points.length; i++) {
      final previous = points[i - 1];
      final current = points[i];
      final controlPoint1 = Offset(
        previous.dx + (current.dx - previous.dx) / 2,
        previous.dy,
      );
      final controlPoint2 = Offset(
        previous.dx + (current.dx - previous.dx) / 2,
        current.dy,
      );
      fillPath.cubicTo(
        controlPoint1.dx,
        controlPoint1.dy,
        controlPoint2.dx,
        controlPoint2.dy,
        current.dx,
        current.dy,
      );
    }
    fillPath.lineTo(points.last.dx, size.height);
    fillPath.close();
    canvas.drawPath(fillPath, fillPaint);

    // Draw line
    final linePath = Path();
    linePath.moveTo(points[0].dx, points[0].dy);
    for (int i = 1; i < points.length; i++) {
      final previous = points[i - 1];
      final current = points[i];
      final controlPoint1 = Offset(
        previous.dx + (current.dx - previous.dx) / 2,
        previous.dy,
      );
      final controlPoint2 = Offset(
        previous.dx + (current.dx - previous.dx) / 2,
        current.dy,
      );
      linePath.cubicTo(
        controlPoint1.dx,
        controlPoint1.dy,
        controlPoint2.dx,
        controlPoint2.dy,
        current.dx,
        current.dy,
      );
    }
    canvas.drawPath(linePath, paint);

    // Draw points
    for (final point in points) {
      canvas.drawCircle(point, 4, pointPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
