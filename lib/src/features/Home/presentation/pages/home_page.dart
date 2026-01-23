import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../bloc/home_bloc.dart';
import '../../../Retail/data/models/list_retail_sales_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  String _selectedTab = 'Satışlar';
  final List<String> _tabOptions = ['Satışlar', 'Performans'];
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  bool _hasLoadedData = false; // Veri yükleme flag'i

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );
    _fadeController.forward();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Verileri sadece bir kez yükle
    if (!_hasLoadedData) {
      _hasLoadedData = true;
    context.read<HomeBloc>().add(const LoadHomeDataEvent());
    }
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false, // Navbar arkasından içerik aksın
        child: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (state is HomeError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      state.message,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        color: Colors.red[600],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<HomeBloc>().add(const RefreshHomeDataEvent());
                      },
                      child: const Text('Yeniden Dene'),
                    ),
                  ],
                ),
              );
            }

            if (state is HomeLoaded) {
              return RefreshIndicator(
                onRefresh: () async {
                  context.read<HomeBloc>().add(const RefreshHomeDataEvent());
                  await Future.delayed(const Duration(seconds: 1));
                },
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16.0, 24.0, 16.0, 100.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Ay Verileri bölümü
                      _buildMonthlyDataSection(state),
                      const SizedBox(height: 24),
                      // Son Satışlar bölümü
                      _buildStoreRankingSection(state),
                    ],
                  ),
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildMonthlyDataSection(HomeLoaded state) {
    final now = DateTime.now();
    final monthNames = [
      'Ocak', 'Şubat', 'Mart', 'Nisan', 'Mayıs', 'Haziran',
      'Temmuz', 'Ağustos', 'Eylül', 'Ekim', 'Kasım', 'Aralık'
    ];
    final currentMonth = monthNames[now.month - 1];

    // Para birimi sembolü
    final currencySymbol = state.currency == 'TRY' ? '₺' : state.currency == 'USD' ? '\$' : state.currency == 'EUR' ? '€' : '₺';

    return Column(
      children: [
        // Ay Verileri başlığı - ortalanmış
        Text(
          '$currentMonth Verileri', 
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Inter',
            height: 1.2,
            letterSpacing: -0.5,
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 8),
        // Toplam tutar - ortalanmış
        Text(
          '$currencySymbol ${state.monthlyTotalAmount.toStringAsFixed(2)}',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Inter',
            height: 1.2,
            letterSpacing: -0.5,
            fontSize: 32,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2E7D32),
          ),
        ),
        const SizedBox(height: 8),
        // Yüzde artış - ortalanmış (varsa)
        if (state.growthPercentage != null)
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: state.growthPercentage! >= 0
                    ? const Color(0xFF2E7D32).withOpacity(0.1)
                    : Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    state.growthPercentage! >= 0 ? Icons.trending_up : Icons.trending_down,
                    size: 16,
                    color: state.growthPercentage! >= 0 ? const Color(0xFF2E7D32) : Colors.red,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${state.growthPercentage!.toStringAsFixed(2)}%',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      height: 1.2,
                      letterSpacing: 0.3,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: state.growthPercentage! >= 0 ? const Color(0xFF2E7D32) : Colors.red,
                    ),
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 16),
        // Grafik (gerçek veriler)
        _buildAreaChart(state),
      ],
    );
  }

  Widget _buildAreaChart(HomeLoaded state) {
    // Gerçek verilerden son 3 ayı al
    final List<String> lastThreeMonths = [];
    final List<double> amounts = [];
    
    for (var data in state.monthlyChartData) {
      lastThreeMonths.add(data['month'] as String);
      amounts.add((data['amount'] as num).toDouble());
    }
    
    // Max değeri hesapla (grafik için) - 0 veri geldiğinde grafiğin kaybolmaması için taban değer ver
    double baseMax = amounts.isNotEmpty
        ? amounts.reduce((a, b) => a > b ? a : b)
        : 0.0;
    if (baseMax <= 0) {
      baseMax = 1000; // boş/0 veri durumunda minimum yükseklik
    }
    final maxAmount = baseMax * 1.3; // %30 padding üstte

    // Interval değerini hesapla
    double interval = maxAmount / 4;
    if (interval < 100) interval = 100.0; // En az 100 birimlik adımlar

    // Para birimi sembolü
    final currencySymbol = state.currency == 'TRY' ? '₺' : state.currency == 'USD' ? '\$' : state.currency == 'EUR' ? '€' : '₺';

    return Container(
      height: 220,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: interval,
            getDrawingHorizontalLine: (value) {
              return FlLine(
                color: Colors.grey.withOpacity(0.15),
                strokeWidth: 1,
              );
            },
          ),
          titlesData: FlTitlesData(
            show: true,
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 32,
                interval: 1,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index >= 0 && index < lastThreeMonths.length) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: index == 2 // Son ay (şu anki ay)
                              ? const Color(0xFF2E7D32)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          lastThreeMonths[index],
                          style: TextStyle(
                            fontFamily: 'Inter',
                            letterSpacing: 0.2,
                            color: index == 2 ? Colors.white : Colors.grey[600],
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: interval,
                reservedSize: 50,
                getTitlesWidget: (value, meta) {
                  if (value == 0) return const SizedBox.shrink();
                  final amount = value.toInt();
                  String formattedAmount;
                  if (amount >= 1000000) {
                    formattedAmount = '${(amount / 1000000).toStringAsFixed(1)}M';
                  } else if (amount >= 1000) {
                    formattedAmount = '${(amount / 1000).toStringAsFixed(0)}K';
                  } else {
                    formattedAmount = amount.toString();
                  }
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Text(
                      '$currencySymbol$formattedAmount',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        color: Colors.grey[600],
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.right,
                    ),
                  );
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          minX: 0,
          maxX: 2, // Son 3 ay için 0, 1, 2
          minY: 0,
          maxY: maxAmount,
          lineBarsData: [
            LineChartBarData(
              spots: [
                FlSpot(0, amounts.isNotEmpty ? amounts[0] : 0),  // 2 ay önce
                FlSpot(1, amounts.length > 1 ? amounts[1] : 0),  // 1 ay önce
                FlSpot(2, amounts.length > 2 ? amounts[2] : 0), // Şu anki ay
              ],
              isCurved: true,
              color: const Color(0xFF2E7D32),
              barWidth: 3,
              isStrokeCapRound: true,
              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, percent, barData, index) {
                  if (index == 2) { // Son ay (şu anki ay) - vurgulu göster
                    return FlDotCirclePainter(
                      radius: 6,
                      color: Colors.white,
                      strokeWidth: 3,
                      strokeColor: const Color(0xFF2E7D32),
                    );
                  }
                  return FlDotCirclePainter(
                    radius: 4,
                    color: const Color(0xFF2E7D32),
                    strokeWidth: 2,
                    strokeColor: Colors.white,
                  );
                },
              ),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF2E7D32).withOpacity(0.3),
                    const Color(0xFF2E7D32).withOpacity(0.05),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStoreRankingSection(HomeLoaded state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Başlık
        Text(
          'Son Satışlar',
          style: TextStyle(
            fontFamily: 'Inter',
            height: 1.2,
            letterSpacing: -0.5,
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 16),
        // Tab seçimi
        Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey[300]!, width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final double availableWidth = constraints.maxWidth;
              final double pillWidth = availableWidth / 2 - 4;
              final double containerHeight = 40;
              final double pillHeight = 30;
              final double verticalOffset = (containerHeight - pillHeight) / 2;
              return Stack(
                children: [
                  // Animated pill
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    left: _selectedTab == 'Satışlar' ? 8 : availableWidth / 2 + 8,
                    top: verticalOffset,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 0),
                      child: Container(
                        width: pillWidth - 10,
                        height: pillHeight,
                        decoration: BoxDecoration(
                          color: const Color(0xFF2E7D32),
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF2E7D32).withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // Tab seçenekleri
                  Row(
                    children: _tabOptions.map((tab) {
                      final isSelected = _selectedTab == tab;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedTab = tab;
                              _fadeController.reset();
                              _fadeController.forward();
                            });
                          },
                          child: SizedBox(
                            height: 40,
                            child: Center(
                              child: Text(
                                tab,
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  height: 1.5,
                                  letterSpacing: -0.2,
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.grey[600],
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        // İçerik - tab'a göre değişir (fade animasyonu ile)
        FadeTransition(
          opacity: _fadeAnimation,
          child: _selectedTab == 'Satışlar'
              ? _buildSalesList(state.recentSales)
              : _buildPieChart(state),
        ),
      ],
    );
  }

  // Gerçek veri ile satış listesi widget'ı
  Widget _buildSalesList(List<ListRetailSalesModel> sales) {
    if (sales.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(32),
        child: Center(
          child: Text(
            'Henüz satış bulunmuyor',
            style: TextStyle(
              fontFamily: 'Inter',
              height: 1.5,
              letterSpacing: -0.2,
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
        ),
      );
    }

    // Sadece ilk 5 satışı göster
    final displaySales = sales.take(5).toList();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...displaySales.map((sale) {
        // Tarih formatla
        final dateFormat = DateFormat('dd/MM/yyyy HH:mm');
        final formattedDate = dateFormat.format(sale.saleDate.toLocal());

        // Tutar parse et
        final amount = double.tryParse(sale.totalAmount) ?? 0.0;

        // Status label
        String statusLabel = 'Tamamlandı';
        if (sale.status == 'draft') {
          statusLabel = 'Taslak';
        } else if (sale.status == 'completed') {
          statusLabel = 'Tamamlandı';
        } else if (sale.status == 'voided') {
          statusLabel = 'İptal Edildi';
        } else if (sale.status == 'returned') {
          statusLabel = 'İade Edildi';
        }

        // Para birimi sembolü
        final currencySymbol = sale.currency == 'TRY' ? '₺' : sale.currency == 'USD' ? '\$' : sale.currency == 'EUR' ? '€' : '₺';

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Sol: Yeşil arka planlı ikon
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D32),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.receipt_long,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              // Orta: Satış bilgileri
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Satış ID (bold)
                    Text(
                      sale.saleNumber,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    // Müşteri adı
                    Text(
                      sale.customer.fullName,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        letterSpacing: 0.2,
                        fontSize: 14,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 2),
                    // Tarih
                    Text(
                      formattedDate,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        letterSpacing: 0.2,
                        fontSize: 13,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ),
              // Sağ: Tutar ve durum
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Tutar
                  Text(
                    '$currencySymbol${amount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      height: 1.5,
                      letterSpacing: -0.2,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF2E7D32),
                    ),
                  ),
                  const SizedBox(height: 6),
                  // Durum badge'i
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E7D32).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      statusLabel,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        height: 1.5,
                        letterSpacing: -0.2,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF2E7D32),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
        }),
        // "Daha Fazla" butonu (5'ten fazla satış varsa)
        if (sales.length > 5)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  context.push('/retail-sales-list');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D32),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  'Daha Fazla',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  // Pie chart widget'ı (gerçek veriler)
  Widget _buildPieChart(HomeLoaded state) {
    // Toplam gelir ve işletme giderlerini hesapla
    final totalRevenue = state.totalRevenue;
    final totalExpenses = state.totalExpenses;
    final total = totalRevenue + totalExpenses;
    
    // Yüzde hesapla
    final revenuePercent = total > 0 ? (totalRevenue / total * 100) : 0.0;
    final expensesPercent = total > 0 ? (totalExpenses / total * 100) : 0.0;
    
    // Para birimi sembolü
    final currencySymbol = state.currency == 'TRY' ? '₺' : state.currency == 'USD' ? '\$' : state.currency == 'EUR' ? '€' : '₺';
    
    // Pie chart verileri
    final pieChartData = [
      PieChartSectionData(
        color: const Color(0xFFFFC107), // Sarı - Toplam Gelir
        value: revenuePercent,
        title: total > 0 ? '${revenuePercent.toStringAsFixed(0)}%' : '0%',
        radius: 60,
        titleStyle: TextStyle(
          fontFamily: 'Inter',
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      PieChartSectionData(
        color: const Color(0xFF03A9F4), // Mavi - İşletme Giderleri
        value: expensesPercent,
        title: total > 0 ? '${expensesPercent.toStringAsFixed(0)}%' : '0%',
        radius: 60,
        titleStyle: TextStyle(
          fontFamily: 'Inter',
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    ];
    
    // Legend verileri
    final legendData = [
      {'color': const Color(0xFFFFC107), 'label': 'Toplam Gelir', 'amount': totalRevenue},
      {'color': const Color(0xFF03A9F4), 'label': 'İşletme Giderleri', 'amount': totalExpenses},
    ];
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Pie Chart
          Expanded(
            flex: 2,
            child: SizedBox(
              height: 200,
              child: PieChart(
                PieChartData(
                  sections: pieChartData,
                  centerSpaceRadius: 40, // Donut chart için
                  sectionsSpace: 2,
                  startDegreeOffset: -90,
                ),
              ),
            ),
          ),
          const SizedBox(width: 20),
          // Legend
          Expanded(
            flex: 1,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: legendData.map((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: item['color'] as Color,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              item['label'] as String,
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey[700],
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 20, top: 2),
                        child: Text(
                          '$currencySymbol ${(item['amount'] as double).toStringAsFixed(2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[600],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
