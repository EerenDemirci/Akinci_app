import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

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

  // MOCK DATA - Ay verileri
  final Map<String, dynamic> _monthlyData = {
    'total_amount': 153264.56,
    'growth_percentage': 11.23,
    'currency': 'TRY',
  };

  // MOCK DATA - Satış listesi (görseldeki tasarıma göre)
  final List<Map<String, dynamic>> _mockSalesList = [
    {
      'id': 'EAS-2025-00018',
      'customer': 'Perakende Müşteri (Merkez Şube)',
      'date': '19/10/2025 06:59',
      'amount': 45025.0,
      'status': 'Tamamlandı',
    },
    {
      'id': 'EAS-2025-00017',
      'customer': 'Mehmet Avcı',
      'date': '14/10/2025 19:21',
      'amount': 180000.0,
      'status': 'Tamamlandı',
    },
    {
      'id': 'EAS-2025-00016',
      'customer': 'Kemal Kuru',
      'date': '14/10/2025 09:04',
      'amount': 135000.0,
      'status': 'Tamamlandı',
    },
  ];

  // MOCK DATA - Pie chart verileri (Performans)
  final List<PieChartSectionData> _pieChartData = [
    PieChartSectionData(
      color: const Color(0xFFFFC107), // Sarı - Toplam Gelir
      value: 25,
      title: '25%',
      radius: 60,
      titleStyle: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
    PieChartSectionData(
      color: const Color(0xFFE91E63), // Pembe - Ürün Maliyeti
      value: 15,
      title: '15%',
      radius: 60,
      titleStyle: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
    PieChartSectionData(
      color: const Color(0xFF03A9F4), // Mavi - İşletme Giderleri
      value: 15,
      title: '15%',
      radius: 60,
      titleStyle: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
    PieChartSectionData(
      color: const Color(0xFF4CAF50), // Yeşil - Net Kar
      value: 45,
      title: '45%',
      radius: 60,
      titleStyle: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
  ];

  // MOCK DATA - Pie chart legend verileri
  final List<Map<String, dynamic>> _pieChartLegend = [
    {'color': Color(0xFFFFC107), 'label': 'Toplam Gelir', 'amount': 63399.0},
    {'color': Color(0xFFE91E63), 'label': 'Ürün Maliyeti', 'amount': 31789.0},
    {'color': Color(0xFF03A9F4), 'label': 'İşletme Giderleri', 'amount': 2956.0},
    {'color': Color(0xFF4CAF50), 'label': 'Net Kar', 'amount': 44564.0},
  ];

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
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16.0, 24.0, 16.0, 100.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Ay Verileri bölümü
              _buildMonthlyDataSection(),
              const SizedBox(height: 24),
              // Mağaza Sıralaması/Yıllık Özetler bölümü
              _buildStoreRankingSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMonthlyDataSection() {
    // MOCK DATA - Mevcut ay adını al
    final now = DateTime.now();
    final monthNames = [
      'Ocak', 'Şubat', 'Mart', 'Nisan', 'Mayıs', 'Haziran',
      'Temmuz', 'Ağustos', 'Eylül', 'Ekim', 'Kasım', 'Aralık'
    ];
    final currentMonth = monthNames[now.month - 1];

    return Column(
      children: [
        // Ay Verileri başlığı - ortalanmış
        Text(
          '$currentMonth Verileri',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey[600],
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        // Toplam tutar - ortalanmış
        Text(
          '₺ ${_monthlyData['total_amount'].toStringAsFixed(2)}',
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2E7D32),
          ),
        ),
        const SizedBox(height: 8),
        // Yüzde artış - ortalanmış
        Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF2E7D32).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.trending_up,
                  size: 16,
                  color: Color(0xFF2E7D32),
                ),
                const SizedBox(width: 4),
                Text(
                  '${_monthlyData['growth_percentage'].toStringAsFixed(2)}%',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2E7D32),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Grafik
        _buildAreaChart(),
      ],
    );
  }

  Widget _buildAreaChart() {
    // MOCK DATA - Dinamik ay isimleri (son 4 ay)
    final now = DateTime.now();
    final monthNames = ['Jun', 'Jul', 'Aug', 'Sep'];
    final List<String> lastFourMonths = [];
    for (int i = 3; i >= 0; i--) {
      final monthIndex = (now.month - 1 - i) % 12;
      final adjustedIndex = monthIndex < 0 ? monthIndex + 12 : monthIndex;
      lastFourMonths.add(monthNames[adjustedIndex % 4]);
    }

    return Container(
      height: 200,
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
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
          gridData: FlGridData(show: false),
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
                reservedSize: 25,
                interval: 1,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index >= 0 && index < lastFourMonths.length) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: index == 2
                            ? const Color(0xFF2E7D32)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        lastFourMonths[index],
                        style: TextStyle(
                          color: index == 2 ? Colors.white : Colors.grey[600],
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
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
                interval: 50000,
                reservedSize: 70,
                getTitlesWidget: (value, meta) {
                  final amount = value.toInt();
                  return Text(
                    '₺${amount.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                  );
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          minX: 0,
          maxX: 3,
          minY: 0,
          maxY: 150000,
          lineBarsData: [
            LineChartBarData(
              spots: const [
                FlSpot(0, 50000),
                FlSpot(1, 80000),
                FlSpot(2, 130000),
                FlSpot(3, 150000),
              ],
              isCurved: true,
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF2E7D32).withOpacity(0.3),
                  const Color(0xFF2E7D32).withOpacity(0.1),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              barWidth: 3,
              isStrokeCapRound: true,
              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, percent, barData, index) {
                  if (index == 2) {
                    // Aug noktası (mevcut ay)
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

  Widget _buildStoreRankingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Başlık
        const Text(
          'Son Satışlar',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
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
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.grey[600],
                                  fontWeight: FontWeight.w600,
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
              ? _buildSalesList()
              : _buildPieChart(),
        ),
      ],
    );
  }

  // MOCK DATA - Satış listesi widget'ı (görseldeki tasarıma göre)
  Widget _buildSalesList() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: _mockSalesList.map((sale) {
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
                      sale['id'] as String,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    // Müşteri adı
                    Text(
                      sale['customer'] as String,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 2),
                    // Tarih
                    Text(
                      sale['date'] as String,
                      style: TextStyle(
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
                    '₺${(sale['amount'] as double).toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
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
                      sale['status'] as String,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2E7D32),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  // MOCK DATA - Pie chart widget'ı
  Widget _buildPieChart() {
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
                  sections: _pieChartData,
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
              children: _pieChartLegend.map((item) {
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
                          '₺ ${(item['amount'] as double).toStringAsFixed(2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                          style: TextStyle(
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
