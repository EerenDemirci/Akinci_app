import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Cashier {
  final String id;
  final String name;
  final String? code;

  const Cashier({
    required this.id,
    required this.name,
    this.code,
  });
}

class CashierSelectionSheet extends StatefulWidget {
  final bool isCashierOpen;
  final void Function(Cashier? cashier, double openingBalance)? onCashierSelected;
  final VoidCallback? onCloseDay;

  const CashierSelectionSheet({
    super.key,
    this.isCashierOpen = false,
    this.onCashierSelected,
    this.onCloseDay,
  });

  @override
  State<CashierSelectionSheet> createState() => _CashierSelectionSheetState();
}

class _CashierSelectionSheetState extends State<CashierSelectionSheet> {
  final TextEditingController _openingBalanceController = TextEditingController();
  final PageController _pageController = PageController();
  
  List<Cashier> _cashiers = [];
  int _currentIndex = 0;
  String _selectedCashierName = 'Varsayılan Kasa';

  @override
  void initState() {
    super.initState();
    _loadDummyCashiers();
    _openingBalanceController.text = '0.00';
  }

  void _loadDummyCashiers() {
    // Mock veriler - görseldeki gibi
    _cashiers = [
      const Cashier(
        id: '1',
        name: 'R • 2. Kasa',
        code: 'R',
      ),
      const Cashier(
        id: '2',
        name: 'R • 1. Kasa',
        code: 'R',
      ),
    ];
  }

  @override
  void dispose() {
    _openingBalanceController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _openDay() {
    final openingBalance = double.tryParse(_openingBalanceController.text.replaceAll(',', '.')) ?? 0.0;
    final selectedCashier = _cashiers[_currentIndex];
    
    widget.onCashierSelected?.call(selectedCashier, openingBalance);
    Navigator.of(context).pop();
  }

  void _closeDay() {
    widget.onCloseDay?.call();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
          // Drag handle
          Container(
            margin: const EdgeInsets.only(top: 12, bottom: 8),
            width: 48,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Kasa Seçimi',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2E7D32),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Satış yapmak için bir kasa seçin',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                // Kapatma butonu - yeşil X
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Color(0xFF2E7D32),
                      size: 24,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Kasa kartı (carousel)
          SizedBox(
            height: 200,
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentIndex = index;
                  _selectedCashierName = _cashiers[index].name;
                });
              },
              itemCount: _cashiers.length,
              itemBuilder: (context, index) {
                final cashier = _cashiers[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.grey[300]!,
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Safe icon
                        SvgPicture.asset(
                          'assets/icons/safe.svg',
                          width: 80,
                          height: 80,
                          colorFilter: ColorFilter.mode(
                            Colors.grey[400]!,
                            BlendMode.srcIn,
                          ),
                        ),
                        const SizedBox(height: 24),
                        // Kasa adı
                        Text(
                          cashier.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 16),

          // Pagination dots
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _cashiers.length,
              (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _currentIndex == index
                      ? Colors.black87
                      : Colors.grey[300],
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Seçili kasa göstergesi
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFF2E7D32),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.check_circle,
                    color: Colors.white,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Seçili Kasa: $_selectedCashierName',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Açılış bakiyesi (sadece kasa kapalıysa göster)
          if (!widget.isCashierOpen) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Açılış Bakiyesi',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.grey[300]!,
                        width: 1,
                      ),
                    ),
                    child: TextField(
                      controller: _openingBalanceController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        hintText: '0.00 ₺',
                        hintStyle: TextStyle(color: Colors.grey[400]),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],

          // Gün Aç / Gün Kapat butonu
          Padding(
            padding: EdgeInsets.fromLTRB(20, 0, 20, MediaQuery.of(context).viewInsets.bottom + 100),
            child: GestureDetector(
              onTap: widget.isCashierOpen ? _closeDay : _openDay,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: widget.isCashierOpen ? Colors.red[600] : const Color(0xFF2E7D32),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      widget.isCashierOpen ? Icons.lock : Icons.lock_open,
                      color: Colors.white,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      widget.isCashierOpen ? 'Gün Kapat' : 'Gün Aç',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          ],
        ),
      ),
    );
  }
}
