import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:synclist/src/features/Accounting/data/models/accounting_data_model.dart';
import 'package:synclist/src/features/Accounting/data/repositories/accounting_repository.dart';
import 'package:synclist/src/features/Accounting/presentation/bloc/accounting_bloc.dart';

enum FilterPeriod { today, week, month, year }

class AccountingReportPage extends StatefulWidget {
  const AccountingReportPage({super.key});

  @override
  State<AccountingReportPage> createState() => _AccountingReportPageState();
}

class AccountingReportPageWrapper extends StatelessWidget {
  const AccountingReportPageWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AccountingBloc(
        accountingRepository: AccountingRepository(),
      )..add(_getInitialEvent()),
      child: const AccountingReportPage(),
    );
  }

  LoadAccountingDataEvent _getInitialEvent() {
    final now = DateTime.now();
    // Bu yıl için başlangıç ve bitiş tarihleri
    final startDate = DateTime(now.year, 1, 1);
    final endDate = DateTime(now.year, 12, 31, 23, 59, 59);
    return LoadAccountingDataEvent(startDate: startDate, endDate: endDate);
  }
}

class _AccountingReportPageState extends State<AccountingReportPage> {
  FilterPeriod _selectedPeriod = FilterPeriod.year;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false, // Navbar arkasından içerik aksın
        child: BlocBuilder<AccountingBloc, AccountingState>(
          builder: (context, state) {
            if (state is AccountingLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (state is AccountingError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      state.message,
                      style: TextStyle(
                        color: Colors.red[600],
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        // Yeniden dene butonuna basıldığında cache'i temizle
                        AccountingBloc.clearCache();
                        _loadData();
                      },
                      child: const Text(
                        'Yeniden Dene',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          letterSpacing: -0.2,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }

            AccountingData? currentData;
            if (state is AccountingLoaded) {
              currentData = state.accountingData;
            }

            return RefreshIndicator(
              onRefresh: () async {
                // Seçili filtreye göre verileri yenile
                final now = DateTime.now();
                DateTime startDate;
                DateTime endDate;

                switch (_selectedPeriod) {
                  case FilterPeriod.today:
                    startDate = DateTime(now.year, now.month, now.day);
                    endDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
                    break;
                  case FilterPeriod.week:
                    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
                    startDate = DateTime(startOfWeek.year, startOfWeek.month, startOfWeek.day);
                    endDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
                    break;
                  case FilterPeriod.month:
                    startDate = DateTime(now.year, now.month, 1);
                    endDate = DateTime(now.year, now.month + 1, 0, 23, 59, 59);
                    break;
                  case FilterPeriod.year:
                    startDate = DateTime(now.year, 1, 1);
                    endDate = DateTime(now.year, 12, 31, 23, 59, 59);
                    break;
                }

                // Refresh event gönder (cache'i temizleyip yeni veri çekecek)
                context.read<AccountingBloc>().add(
                      RefreshAccountingDataEvent(
                        startDate: startDate,
                        endDate: endDate,
                      ),
                    );

                // Refresh işleminin tamamlanması için kısa bir bekleme
                await Future.delayed(const Duration(milliseconds: 500));
              },
              color: const Color(0xFF2E7D32),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(), // Pull-to-refresh için gerekli
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Filtreleme Butonları
                    _buildFilterButtons(),

                    const SizedBox(height: 24),

                    // Toplam Satış
                    _buildTotalSales(currentData),

                    const SizedBox(height: 24),

                    // Satış Detayları
                    _buildSalesDetails(currentData),

                    const SizedBox(height: 24),

                    // Günlük Satış Trendi
                    if (currentData != null) _buildDailyTrendChart(currentData),
                    
                    // NavBar için alt boşluk
                    const SizedBox(height: 80),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _loadData() {
    final now = DateTime.now();
    DateTime startDate;
    DateTime endDate;

    switch (_selectedPeriod) {
      case FilterPeriod.today:
        startDate = DateTime(now.year, now.month, now.day);
        endDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
        break;
      case FilterPeriod.week:
        final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
        startDate = DateTime(startOfWeek.year, startOfWeek.month, startOfWeek.day);
        endDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
        break;
      case FilterPeriod.month:
        startDate = DateTime(now.year, now.month, 1);
        endDate = DateTime(now.year, now.month + 1, 0, 23, 59, 59);
        break;
      case FilterPeriod.year:
        startDate = DateTime(now.year, 1, 1);
        endDate = DateTime(now.year, 12, 31, 23, 59, 59);
        break;
    }

    context.read<AccountingBloc>().add(
          LoadAccountingDataEvent(startDate: startDate, endDate: endDate),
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
        // Filtreleme yapıldığında cache kontrolü yapılacak (bloc içinde)
        // Eğer bu filtreleme için cache varsa cache'den yüklenecek, yoksa API'den çekilecek
        _loadData();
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
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTotalSales(AccountingData? data) {
    if (data == null) {
      return const SizedBox.shrink();
    }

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
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '₺${data.totalSales.toStringAsFixed(0)}',
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E7D32),
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${data.transactionCount} İşlem',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSalesDetails(AccountingData? data) {
    if (data == null) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Satış Detayları',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildDetailCard(
                title: 'Ortalama Satış',
                value: data.averageSale,
                color: const Color(0xFF7B2CBF), // Mor
                iconPath: 'assets/icons/chart-simple.svg',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildDetailCard(
                title: 'Gelen Faturalar',
                value: data.incomingInvoices,
                color: const Color(0xFF2196F3), // Mavi
                iconPath: 'assets/icons/receipt.svg',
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
                value: data.customerBalance,
                color: const Color(0xFF2E7D32), // Yeşil
                iconPath: 'assets/icons/wallet.svg',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildDetailCard(
                title: 'Toplam Gider',
                value: data.totalExpense,
                color: const Color(0xFFE53935), // Kırmızı
                iconPath: 'assets/icons/arrow-trend-down.svg',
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
    required String iconPath,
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
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
              SvgPicture.asset(
                iconPath,
                width: 20,
                height: 20,
                colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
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
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDailyTrendChart(AccountingData data) {
    final trendData = data.dailyTrend;
    if (trendData.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Günlük Satış Trendi',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(40),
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
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.show_chart,
                    size: 48,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Bu dönem için veri bulunamadı',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }

    // maxValue hesaplamasını güvenli hale getir
    int maxValue = 0;
    try {
      final values = trendData.map((e) => (e['value'] as int?) ?? 0).toList();
      if (values.isNotEmpty) {
        maxValue = values.reduce((a, b) => a > b ? a : b);
      }
    } catch (e) {
      // Hata durumunda maxValue 0 kalır
      maxValue = 0;
    }

    // maxValue 0 ise veya çok küçükse minimum değer ayarla
    if (maxValue <= 0) {
      maxValue = 100; // Minimum grafik yüksekliği için
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Günlük Satış Trendi',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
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
                              fontFamily: 'Inter',
                              letterSpacing: -0.2,
                            ),
                          ),
                          Text(
                            '₺${(maxValue * 0.75).toStringAsFixed(0)}',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[600],
                              fontFamily: 'Inter',
                              letterSpacing: -0.2,
                            ),
                          ),
                          Text(
                            '₺${(maxValue * 0.5).toStringAsFixed(0)}',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[600],
                              fontFamily: 'Inter',
                              letterSpacing: -0.2,
                            ),
                          ),
                          Text(
                            '₺${(maxValue * 0.25).toStringAsFixed(0)}',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[600],
                              fontFamily: 'Inter',
                              letterSpacing: -0.2,
                            ),
                          ),
                          Text(
                            '₺0',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[600],
                              fontFamily: 'Inter',
                              letterSpacing: -0.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          return SizedBox(
                            height: 200,
                            width: constraints.maxWidth,
                            child: CustomPaint(
                              size: Size(constraints.maxWidth, 200),
                              painter: TrendChartPainter(
                                data: trendData,
                                maxValue: maxValue.toDouble(),
                                color: const Color(0xFF2E7D32),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // X ekseni etiketleri
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: trendData.map((item) {
                    return SizedBox(
                      width: 40,
                      child: Text(
                        (item['day'] as String?) ?? '',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey[600],
                          fontFamily: 'Inter',
                          letterSpacing: -0.2,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  }).toList(),
                ),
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

    // Tek nokta durumu - düz çizgi çiz
    if (data.length == 1) {
      final value = (data[0]['value'] as int?)?.toDouble() ?? 0.0;
      final normalizedValue = maxValue > 0 ? (value / maxValue).clamp(0.0, 1.0) : 0.0;
      final y = size.height - (normalizedValue * size.height);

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

      // Dikey çizgi çiz
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        paint,
      );

      // Nokta çiz
      canvas.drawCircle(Offset(size.width / 2, y), 4, pointPaint);

      // Fill area
      final fillPath = Path()
        ..moveTo(0, size.height)
        ..lineTo(0, y)
        ..lineTo(size.width, y)
        ..lineTo(size.width, size.height)
        ..close();
      canvas.drawPath(fillPath, fillPaint);

      return;
    }

    // maxValue 0 ise veya çok küçükse minimum değer ayarla
    final safeMaxValue = maxValue > 0 ? maxValue : 100.0;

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

    // Spacing hesaplamasını güvenli hale getir
    final spacing = data.length > 1 ? (size.width / (data.length - 1)) : size.width;
    if (spacing.isNaN || spacing.isInfinite || spacing <= 0) return;

    final points = <Offset>[];

    for (int i = 0; i < data.length; i++) {
      final value = (data[i]['value'] as int?)?.toDouble() ?? 0.0;
      final normalizedValue = (value / safeMaxValue).clamp(0.0, 1.0);
      final x = i * spacing;
      final y = size.height - (normalizedValue * size.height);

      // NaN ve Infinite kontrolü
      if (x.isNaN || x.isInfinite || y.isNaN || y.isInfinite) {
        continue;
      }

      // Y değerini size.height içinde tut
      final safeY = y.clamp(0.0, size.height);

      points.add(Offset(x, safeY));
    }

    // En az 2 nokta olmalı
    if (points.length < 2) return;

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

