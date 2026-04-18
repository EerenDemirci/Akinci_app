import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:synclist/src/features/Reports/data/models/customer_report_data_model.dart';
import 'package:synclist/src/features/Reports/presentation/blocs/customer_report_bloc.dart';
import 'package:synclist/src/features/FastSale/data/repositories/fast_sale_repository.dart';
import 'package:synclist/src/config/theme/colors.dart';

class CustomerReportsPage extends StatefulWidget {
  const CustomerReportsPage({super.key});

  @override
  State<CustomerReportsPage> createState() => _CustomerReportsPageState();
}

class _CustomerReportsPageState extends State<CustomerReportsPage> {
  CustomerReportFilter _selectedFilter = CustomerReportFilter.all;
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CustomerReportsBloc(
        fastSaleRepository: context.read<IFastSaleRepository>(),
      )..add(const LoadCustomerReportsEvent()),
      child: Scaffold(
        backgroundColor: const Color(0xFFF9FAFB),
        body: BlocBuilder<CustomerReportsBloc, CustomerReportsState>(
          builder: (context, state) {
            return RefreshIndicator(
              onRefresh: () async {
                context.read<CustomerReportsBloc>().add(LoadCustomerReportsEvent(
                  searchQuery: _searchController.text,
                  filter: _selectedFilter,
                ));
              },
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  // Üst Bilgi Alanı (Kartsız doğrudan içerik)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 60, 20, 10),
                      child: _buildHeaderView(state),
                    ),
                  ),

                  // Filtreler ve Arama
                  SliverPersistentHeader(
                    pinned: true,
                    delegate: _SliverFilterDelegate(
                      child: Container(
                        color: const Color(0xFFF9FAFB),
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        child: Column(
                          children: [
                            _buildSearchBar(context),
                            const SizedBox(height: 12),
                            _buildFilterChips(context),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Liste Alanı
                  if (state is CustomerReportsLoading)
                    SliverFillRemaining(
                      child: Center(child: CircularProgressIndicator(color: Color(0xFF10B981))),
                    )
                  else if (state is CustomerReportsError)
                    SliverFillRemaining(
                      child: Center(child: Text(state.message)),
                    )
                  else if (state is CustomerReportsLoaded)
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) => _buildCustomerCard(state.reportData.customers[index]),
                          childCount: state.reportData.customers.length,
                        ),
                      ),
                    ),
                    
                  const SliverToBoxAdapter(child: SizedBox(height: 100)),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeaderView(CustomerReportsState state) {
    double payables = 0;
    double receivables = 0;

    if (state is CustomerReportsLoaded) {
      payables = state.reportData.totalPayables;
      receivables = state.reportData.totalReceivables;
    }

    return SizedBox(
      height: 180,
      child: PageView(
        controller: PageController(viewportFraction: 0.92),
        padEnds: false,
        children: [
          _buildTotalCard(
            'Toplam Alacak',
            -receivables,
            const Color(0xFFEF4444),
            'Müşteri Alacağı',
            Icons.arrow_downward,
          ),
          _buildTotalCard(
            'Toplam Borç',
            payables,
            const Color(0xFF10B981),
            'Müşteri Borcu',
            Icons.add_circle_outline,
          ),
        ],
      ),
    );
  }

  Widget _buildTotalCard(String title, double amount, Color color, String subtitle, IconData icon) {
    final formatter = NumberFormat.currency(locale: 'tr_TR', symbol: '₺');
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: Colors.white, size: 16),
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500),
              ),
            ],
          ),
          const Spacer(),
          Text(
            formatter.format(amount),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              subtitle,
              style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          context.read<CustomerReportsBloc>().add(LoadCustomerReportsEvent(
            searchQuery: value,
            filter: _selectedFilter,
          ));
        },
        decoration: InputDecoration(
          hintText: 'Müşteri Ara',
          hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 15),
          prefixIcon: Icon(Icons.search, color: Colors.grey.shade400, size: 20),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }

  Widget _buildFilterChips(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          _filterChip(context, 'Tümü', CustomerReportFilter.all),
          const SizedBox(width: 8),
          _filterChip(context, 'Alacaklılar', CustomerReportFilter.receivables),
          const SizedBox(width: 8),
          _filterChip(context, 'Borçlular', CustomerReportFilter.payables),
        ],
      ),
    );
  }

  Widget _filterChip(BuildContext context, String label, CustomerReportFilter filter) {
    final isSelected = _selectedFilter == filter;
    return GestureDetector(
      onTap: () {
        setState(() => _selectedFilter = filter);
        context.read<CustomerReportsBloc>().add(LoadCustomerReportsEvent(
          searchQuery: _searchController.text,
          filter: filter,
        ));
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF991B1B) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? Colors.transparent : Colors.grey.shade200,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey.shade600,
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildCustomerCard(CustomerReportItem customer) {
    final formatter = NumberFormat.currency(locale: 'tr_TR', symbol: '₺');
    final color = customer.isDebt ? const Color(0xFF10B981) : const Color(0xFFEF4444);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFFEF2F2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person, color: Color(0xFFFCA5A5), size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  customer.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  'Son işlem: -',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade400),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                formatter.format(customer.balance),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  customer.isDebt ? 'Borç' : 'Alacak',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SliverFilterDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;
  _SliverFilterDelegate({required this.child});

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) => child;

  @override
  double get maxExtent => 130;
  @override
  double get minExtent => 130;
  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) => true;
}
