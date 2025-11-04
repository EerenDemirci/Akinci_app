import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:synclist/src/features/DailyReport/presentation/blocs/daily_report_bloc.dart';
import 'package:synclist/src/features/DailyReport/data/repositories/daily_report_repository.dart';

class DailyReportPage extends StatefulWidget {
  const DailyReportPage({super.key});

  @override
  State<DailyReportPage> createState() => _DailyReportPageState();
}

class _DailyReportPageState extends State<DailyReportPage> {
  late final DailyReportBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = DailyReportBloc(
      repository: DailyReportRepository(),
    );
    _bloc.add(const DailyReportEvent.loadData());
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocProvider.value(
        value: _bloc,
        child: BlocBuilder<DailyReportBloc, DailyReportState>(
          builder: (context, state) {
            return state.when(
              loading: () => const Center(
                child: CircularProgressIndicator(),
              ),
              loaded: (branches, cashBoxes, eodSessions, reportData, selectedBranchId, selectedCashBoxId, selectedTimeRange) {
                return SafeArea(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Filtreleme Dropdown'ları
                        _buildFilterSection(
                          context,
                          branches,
                          cashBoxes,
                          selectedBranchId,
                          selectedCashBoxId,
                          selectedTimeRange,
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Genel Raporlandırma
                        _buildGeneralReporting(reportData),
                        
                        const SizedBox(height: 24),
                        
                        // Satışlar Grafiği
                        _buildSalesChart(reportData),
                      ],
                    ),
                  ),
                );
              },
              error: (message) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, size: 64, color: Colors.red),
                    const SizedBox(height: 16),
                    Text(
                      message,
                      style: const TextStyle(fontSize: 16, color: Colors.red),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        _bloc.add(const DailyReportEvent.loadData());
                      },
                      child: const Text('Yeniden Dene'),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildFilterSection(
    BuildContext context,
    List branches,
    List cashBoxes,
    int? selectedBranchId,
    int? selectedCashBoxId,
    TimeRange selectedTimeRange,
  ) {
    return Row(
      children: [
        Expanded(
          child: _buildDropdown(
            label: 'Şubeler',
            value: selectedBranchId == null
                ? 'Tümü'
                : branches.cast<dynamic>().firstWhere(
                    (b) => b.id == selectedBranchId,
                    orElse: () => null,
                  )?.name ?? 'Tümü',
            items: ['Tümü', ...branches.map((b) => b.name).toList()],
            onChanged: (value) {
              if (value == null || value == 'Tümü') {
                context.read<DailyReportBloc>().add(DailyReportEvent.filterByBranch(null));
              } else {
                final branch = branches.cast<dynamic>().firstWhere(
                  (b) => b.name == value,
                  orElse: () => null,
                );
                final branchId = branch?.id;
                context.read<DailyReportBloc>().add(DailyReportEvent.filterByBranch(branchId));
              }
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildDropdown(
            label: 'Zaman Aralığı',
            value: _getTimeRangeLabel(selectedTimeRange),
            items: const ['Bugün', 'Bu hafta', 'Bu ay', 'Bu yıl'],
            onChanged: (value) {
              TimeRange timeRange;
              switch (value) {
                case 'Bugün':
                  timeRange = TimeRange.today;
                  break;
                case 'Bu hafta':
                  timeRange = TimeRange.week;
                  break;
                case 'Bu ay':
                  timeRange = TimeRange.month;
                  break;
                case 'Bu yıl':
                  timeRange = TimeRange.year;
                  break;
                default:
                  timeRange = TimeRange.week;
              }
              context.read<DailyReportBloc>().add(DailyReportEvent.filterByTimeRange(timeRange));
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildDropdown(
            label: 'Kasalar',
            value: selectedCashBoxId == null
                ? 'Tümü'
                : cashBoxes.cast<dynamic>().firstWhere(
                    (c) => c.id == selectedCashBoxId,
                    orElse: () => null,
                  )?.name ?? 'Tümü',
            items: ['Tümü', ...cashBoxes.map((c) => c.name).toList()],
            onChanged: (value) {
              if (value == null || value == 'Tümü') {
                context.read<DailyReportBloc>().add(DailyReportEvent.filterByCashBox(null));
              } else {
                final cashBox = cashBoxes.cast<dynamic>().firstWhere(
                  (c) => c.name == value,
                  orElse: () => null,
                );
                final cashBoxId = cashBox?.id;
                context.read<DailyReportBloc>().add(DailyReportEvent.filterByCashBox(cashBoxId));
              }
            },
          ),
        ),
      ],
    );
  }

  String _getTimeRangeLabel(TimeRange timeRange) {
    switch (timeRange) {
      case TimeRange.today:
        return 'Bugün';
      case TimeRange.week:
        return 'Bu hafta';
      case TimeRange.month:
        return 'Bu ay';
      case TimeRange.year:
        return 'Bu yıl';
    }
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

  Widget _buildGeneralReporting(DailyReportData reportData) {
    print('🎨 UI: Genel raporlandırma gösteriliyor');
    print('   Total Sales: ${reportData.totalSales}');
    print('   Net Sales: ${reportData.netSales}');
    print('   Cash Payment: ${reportData.cashPayment}');
    print('   Card Payment: ${reportData.cardPayment}');
    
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
                value: reportData.totalSales,
                description: '${reportData.transactionCount} işlem',
                color: const Color(0xFF7B2CBF), // Mor
                icon: Icons.bar_chart,
                currencySymbol: reportData.currencySymbol,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildReportCard(
                title: 'Net Satış',
                value: reportData.netSales,
                description: reportData.netSalesDescription,
                color: const Color(0xFF2196F3), // Mavi
                icon: Icons.show_chart,
                currencySymbol: reportData.currencySymbol,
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
                value: reportData.cashPayment,
                description: reportData.cashPaymentDescription,
                color: const Color(0xFF2E7D32), // Yeşil
                icon: Icons.account_balance_wallet,
                currencySymbol: reportData.currencySymbol,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildReportCard(
                title: 'Kart Ödeme',
                value: reportData.cardPayment,
                description: reportData.cardPaymentDescription,
                color: const Color(0xFFF59E0B), // Sarı
                icon: Icons.credit_card,
                currencySymbol: reportData.currencySymbol,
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
    required String currencySymbol,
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
            '$currencySymbol${value.toStringAsFixed(0)}',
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

  Widget _buildSalesChart(DailyReportData reportData) {
    final salesData = reportData.salesTrend.isEmpty 
        ? [{'day': 'Veri Yok', 'value': 0.0}]
        : reportData.salesTrend;
    final returnsData = reportData.returnsTrend.isEmpty 
        ? [{'day': 'Veri Yok', 'value': 0.0}]
        : reportData.returnsTrend;
    final netData = reportData.netTrend.isEmpty 
        ? [{'day': 'Veri Yok', 'value': 0.0}]
        : reportData.netTrend;
    
    final allValues = [
      ...salesData.map((e) => (e['value'] as num).toDouble()),
      ...returnsData.map((e) => (e['value'] as num).toDouble()),
      ...netData.map((e) => (e['value'] as num).toDouble()),
    ];
    
    if (allValues.isEmpty) {
      return const SizedBox.shrink();
    }
    
    final maxValue = allValues.reduce((a, b) => a > b ? a : b);
    
    // maxValue 0 ise veya NaN ise, minimum 1 yap (grafik çizimi için)
    final safeMaxValue = maxValue > 0 && maxValue.isFinite ? maxValue : 1.0;
    
    // Grafik widget'ına key ekle ki filtreleme yapıldığında yeniden render edilsin
    // Her filtreleme için benzersiz bir key oluştur
    final chartKey = ValueKey('sales_chart_${reportData.totalSales}_${reportData.netSales}_${salesData.length}_${returnsData.length}_${netData.length}_$safeMaxValue');
    
    return Column(
      key: chartKey,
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
                            safeMaxValue > 0 ? '${reportData.currencySymbol}${safeMaxValue.toStringAsFixed(0)}' : '${reportData.currencySymbol}0',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            safeMaxValue > 0 ? '${reportData.currencySymbol}${(safeMaxValue * 0.75).toStringAsFixed(0)}' : '${reportData.currencySymbol}0',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            safeMaxValue > 0 ? '${reportData.currencySymbol}${(safeMaxValue * 0.5).toStringAsFixed(0)}' : '${reportData.currencySymbol}0',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            safeMaxValue > 0 ? '${reportData.currencySymbol}${(safeMaxValue * 0.25).toStringAsFixed(0)}' : '${reportData.currencySymbol}0',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            '${reportData.currencySymbol}0',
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
                      child: RepaintBoundary(
                        key: ValueKey('chart_${reportData.totalSales}_${reportData.netSales}_${salesData.length}_${returnsData.length}_${netData.length}_$safeMaxValue'),
                        child: CustomPaint(
                          size: Size.infinite,
                          painter: MultiLineChartPainter(
                            salesData: salesData,
                            returnsData: returnsData,
                            netData: netData,
                            maxValue: safeMaxValue,
                            salesColor: const Color(0xFF2E7D32), // Yeşil
                            returnsColor: const Color(0xFFF59E0B), // Sarı
                            netColor: const Color(0xFF2196F3), // Mavi
                          ),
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
    
    // maxValue 0 veya NaN ise, minimum 1 yap (grafik çizimi için)
    final safeMaxValue = (maxValue > 0 && maxValue.isFinite) ? maxValue : 1.0;
    
    // Tek nokta varsa bile çizim yap (boş grafik için)
    // Eğer tek nokta varsa, spacing 0 olur, bu durumda noktayı ekranın ortasına çiz
    final spacing = salesData.length > 1 
        ? size.width / (salesData.length - 1) 
        : 0.0;

    // Draw Sales line (Yeşil)
    _drawLine(canvas, size, salesData, spacing, safeMaxValue, salesColor, salesColor.withOpacity(0.15));
    
    // Draw Returns line (Sarı)
    _drawLine(canvas, size, returnsData, spacing, safeMaxValue, returnsColor, returnsColor.withOpacity(0.15));
    
    // Draw Net line (Mavi)
    _drawLine(canvas, size, netData, spacing, safeMaxValue, netColor, netColor.withOpacity(0.15));
  }

  void _drawLine(
    Canvas canvas,
    Size size,
    List<Map<String, dynamic>> data,
    double spacing,
    double maxValue,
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
      final value = (data[i]['value'] as num).toDouble();
      
      // Tek nokta varsa, ekranın ortasına çiz
      final x = data.length == 1 
          ? size.width / 2 
          : i * spacing;
      
      // NaN ve 0 kontrolü
      if (!value.isFinite || maxValue <= 0) {
        final y = size.height; // Alt çizgiye yerleştir
        points.add(Offset(x, y));
        continue;
      }
      
      final normalizedValue = value / maxValue;
      final y = size.height - (normalizedValue * size.height);
      
      // NaN kontrolü
      if (x.isFinite && y.isFinite) {
        points.add(Offset(x, y));
      } else {
        points.add(Offset(x, size.height)); // Geçersiz değerler için alt çizgiye yerleştir
      }
    }
    
    if (points.isEmpty) return; // Hiç geçerli nokta yoksa çizim yapma

    // Fill area under line
    final fillPath = Path();
    fillPath.moveTo(points[0].dx, size.height);
    fillPath.lineTo(points[0].dx, points[0].dy);
    
    // Tek nokta varsa, sadece bir nokta çiz (düz çizgi yerine)
    if (points.length == 1) {
      fillPath.lineTo(points[0].dx, size.height);
      fillPath.close();
      canvas.drawPath(fillPath, fillPaint);
      
      // Nokta çiz
      canvas.drawCircle(points[0], 4, pointPaint);
      return;
    }
    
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
  bool shouldRepaint(covariant MultiLineChartPainter oldDelegate) {
    // Her zaman yeniden çiz - filtreleme yapıldığında grafik düzgün güncellensin
    // Veri değişikliklerini kontrol et
    if (salesData.length != oldDelegate.salesData.length ||
        returnsData.length != oldDelegate.returnsData.length ||
        netData.length != oldDelegate.netData.length ||
        maxValue != oldDelegate.maxValue) {
      return true;
    }
    
    // Veri içeriği değiştiğinde yeniden çiz - daha hızlı karşılaştırma
    if (salesData.length > 0 && oldDelegate.salesData.length > 0) {
      final salesChanged = salesData.any((e) => 
        !oldDelegate.salesData.any((old) => 
          old['value'] == e['value'] && old['day'] == e['day']
        )
      );
      if (salesChanged) return true;
    }
    
    if (returnsData.length > 0 && oldDelegate.returnsData.length > 0) {
      final returnsChanged = returnsData.any((e) => 
        !oldDelegate.returnsData.any((old) => 
          old['value'] == e['value'] && old['day'] == e['day']
        )
      );
      if (returnsChanged) return true;
    }
    
    if (netData.length > 0 && oldDelegate.netData.length > 0) {
      final netChanged = netData.any((e) => 
        !oldDelegate.netData.any((old) => 
          old['value'] == e['value'] && old['day'] == e['day']
        )
      );
      if (netChanged) return true;
    }
    
    // Güvenli taraf için her zaman true döndür
    return true;
  }
}

