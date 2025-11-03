import 'package:flutter/material.dart';

enum FilterPeriod { today, week, month, year }

class AccountingReportPage extends StatefulWidget {
  const AccountingReportPage({super.key});

  @override
  State<AccountingReportPage> createState() => _AccountingReportPageState();
}

class _AccountingReportPageState extends State<AccountingReportPage> {
  FilterPeriod _selectedPeriod = FilterPeriod.today;

  // MOCK DATA - Bugün için veriler
  final Map<FilterPeriod, AccountingData> _mockData = {
    FilterPeriod.today: AccountingData(
      totalSales: 0,
      transactionCount: 0,
      averageSale: 0,
      incomingInvoices: 0,
      customerBalance: 140,
      totalExpense: 5000,
      dailyTrend: [
        {'day': 'Pzt', 'value': 800},
        {'day': 'Sal', 'value': 1200},
        {'day': 'Çar', 'value': 1500},
        {'day': 'Per', 'value': 1000},
        {'day': 'Cum', 'value': 1800},
        {'day': 'Cmt', 'value': 2200},
        {'day': 'Paz', 'value': 1900},
      ],
    ),
    // MOCK DATA - Bu Hafta için veriler
    FilterPeriod.week: AccountingData(
      totalSales: 12500,
      transactionCount: 48,
      averageSale: 260,
      incomingInvoices: 8500,
      customerBalance: 240,
      totalExpense: 15000,
      dailyTrend: [
        {'day': 'Pzt', 'value': 1800},
        {'day': 'Sal', 'value': 2200},
        {'day': 'Çar', 'value': 2500},
        {'day': 'Per', 'value': 2000},
        {'day': 'Cum', 'value': 2800},
        {'day': 'Cmt', 'value': 3200},
        {'day': 'Paz', 'value': 2900},
      ],
    ),
    // MOCK DATA - Bu Ay için veriler
    FilterPeriod.month: AccountingData(
      totalSales: 87500,
      transactionCount: 325,
      averageSale: 269,
      incomingInvoices: 62500,
      customerBalance: 1250,
      totalExpense: 95000,
      dailyTrend: [
        {'day': 'Hf 1', 'value': 18000},
        {'day': 'Hf 2', 'value': 22000},
        {'day': 'Hf 3', 'value': 25000},
        {'day': 'Hf 4', 'value': 22500},
      ],
    ),
    // MOCK DATA - Bu Yıl için veriler
    FilterPeriod.year: AccountingData(
      totalSales: 985000,
      transactionCount: 3850,
      averageSale: 256,
      incomingInvoices: 725000,
      customerBalance: 15400,
      totalExpense: 1150000,
      dailyTrend: [
        {'day': 'Oca', 'value': 75000},
        {'day': 'Şub', 'value': 82000},
        {'day': 'Mar', 'value': 88000},
        {'day': 'Nis', 'value': 95000},
        {'day': 'May', 'value': 102000},
        {'day': 'Haz', 'value': 98000},
        {'day': 'Tem', 'value': 105000},
        {'day': 'Ağu', 'value': 112000},
        {'day': 'Eyl', 'value': 108000},
        {'day': 'Eki', 'value': 115000},
        {'day': 'Kas', 'value': 110000},
        {'day': 'Ara', 'value': 116000},
      ],
    ),
  };

  AccountingData get _currentData => _mockData[_selectedPeriod]!;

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
              // Filtreleme Butonları
              _buildFilterButtons(),
              
              const SizedBox(height: 24),
              
              // Toplam Satış
              _buildTotalSales(),
              
              const SizedBox(height: 24),
              
              // Satış Detayları
              _buildSalesDetails(),
              
              const SizedBox(height: 24),
              
              // Günlük Satış Trendi
              _buildDailyTrendChart(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterButtons() {
    return Row(
      children: [
        Expanded(
          child: _buildFilterButton(
            label: 'Bugün',
            period: FilterPeriod.today,
            isSelected: _selectedPeriod == FilterPeriod.today,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildFilterButton(
            label: 'Bu Hafta',
            period: FilterPeriod.week,
            isSelected: _selectedPeriod == FilterPeriod.week,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildFilterButton(
            label: 'Bu Ay',
            period: FilterPeriod.month,
            isSelected: _selectedPeriod == FilterPeriod.month,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildFilterButton(
            label: 'Bu Yıl',
            period: FilterPeriod.year,
            isSelected: _selectedPeriod == FilterPeriod.year,
          ),
        ),
      ],
    );
  }

  Widget _buildFilterButton({
    required String label,
    required FilterPeriod period,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPeriod = period;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2E7D32) : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isSelected ? const Color(0xFF2E7D32) : Colors.grey[300]!,
            width: 1,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : Colors.grey[700],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTotalSales() {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Toplam Satış',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '₺${_currentData.totalSales.toStringAsFixed(0)}',
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E7D32),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${_currentData.transactionCount} İşlem',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSalesDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Satış Detayları',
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
              child: _buildDetailCard(
                title: 'Ortalama Satış',
                value: _currentData.averageSale,
                color: const Color(0xFF7B2CBF), // Mor
                icon: Icons.bar_chart,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildDetailCard(
                title: 'Gelen Faturalar',
                value: _currentData.incomingInvoices,
                color: const Color(0xFF2196F3), // Mavi
                icon: Icons.receipt,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildDetailCard(
                title: 'Müşteri Bakiyesi',
                value: _currentData.customerBalance,
                color: const Color(0xFF2E7D32), // Yeşil
                icon: Icons.account_balance_wallet,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildDetailCard(
                title: 'Toplam Gider',
                value: _currentData.totalExpense,
                color: const Color(0xFFE53935), // Kırmızı
                icon: Icons.trending_down,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDetailCard({
    required String title,
    required double value,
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
        ],
      ),
    );
  }

  Widget _buildDailyTrendChart() {
    final trendData = _currentData.dailyTrend;
    final maxValue = trendData.map((e) => e['value'] as int).reduce((a, b) => a > b ? a : b);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Günlük Satış Trendi',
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
                        painter: TrendChartPainter(
                          data: trendData,
                          maxValue: maxValue.toDouble(),
                          color: const Color(0xFF2E7D32),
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
                children: trendData.map((item) {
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
}

class TrendChartPainter extends CustomPainter {
  final List<Map<String, dynamic>> data;
  final double maxValue;
  final Color color;

  TrendChartPainter({
    required this.data,
    required this.maxValue,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..color = color.withOpacity(0.15)
      ..style = PaintingStyle.fill;

    final pointPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final spacing = size.width / (data.length - 1);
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

// MOCK DATA CLASS - Filtreleme periyoduna göre veri tutmak için
class AccountingData {
  final double totalSales;
  final int transactionCount;
  final double averageSale;
  final double incomingInvoices;
  final double customerBalance;
  final double totalExpense;
  final List<Map<String, dynamic>> dailyTrend;

  AccountingData({
    required this.totalSales,
    required this.transactionCount,
    required this.averageSale,
    required this.incomingInvoices,
    required this.customerBalance,
    required this.totalExpense,
    required this.dailyTrend,
  });
}
