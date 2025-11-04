import 'package:flutter/material.dart';
import '../../../FastSale/presentation/widgets/customer_selection_sheet.dart';
import '../widgets/product_selection_sheet.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NewInvoicePage extends StatefulWidget {
  const NewInvoicePage({super.key});

  @override
  State<NewInvoicePage> createState() => _NewInvoicePageState();
}

class _NewInvoicePageState extends State<NewInvoicePage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  // MOCK DATA - Müşteri/Tedarikçi
  String? _selectedCustomerName;
  
  // MOCK DATA - Fatura Bilgileri
  String _invoiceType = 'Satış Faturası';
  String _currency = '₺ Türk Lirası';
  
  // MOCK DATA - Ürün satırları
  final List<InvoiceItem> _invoiceItems = [
    InvoiceItem(
      productName: null,
      quantity: 1,
      unit: 'Adet',
      unitPrice: 0.0,
      vatRate: 20,
    ),
  ];
  
  final List<String> _invoiceTypes = ['Satış Faturası', 'Alış Faturası'];
  final List<String> _currencies = ['₺ Türk Lirası', 'USD', 'EUR'];
  final List<String> _units = ['Adet', 'Kg', 'Litre', 'M²', 'M³'];
  final List<int> _vatRates = [0, 1, 10, 20];
  
  // MOCK DATA - Fatura Detayları
  String _invoiceDate = '02 Ekim 2025';
  String _invoiceTime = '20:34';
  String _dueDate = '02 Ekim 2025';
  String _orderNumber = '';
  String _orderDate = '';
  final List<String> _waybillReferences = [];
  String? _description;
  String? _balanceInfo;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _showCustomerSelection() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      clipBehavior: Clip.antiAlias,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: CustomerSelectionSheet(
          onCustomerSelected: (customer) {
            if (customer != null) {
              setState(() {
                _selectedCustomerName = customer.name;
              });
            }
          },
        ),
      ),
    );
  }

  void _showProductSelection(int index) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      clipBehavior: Clip.antiAlias,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: ProductSelectionSheet(
          onProductSelected: (product) {
            if (product != null) {
              setState(() {
                final item = _invoiceItems[index];
                // Ürün bilgilerini doldur
                item.productName = product.name;
                item.productId = product.id;
                
                // Fiyat bilgisi varsa birim fiyatı ayarla
                if (product.retailSellingPrice != null) {
                  item.unitPrice = product.retailSellingPrice!.toDouble(); // Fiyat zaten TL cinsinde
                }
                
                // KDV oranı varsa ayarla
                if (product.retailTaxRate?.percentage != null) {
                  item.vatRate = product.retailTaxRate!.percentage!;
                }
                
                // Birim kodu varsa ayarla
                if (product.unitCode?.label != null) {
                  final unitLabel = product.unitCode!.label!;
                  // Birim listesinde varsa seç, yoksa default olarak bırak
                  if (_units.contains(unitLabel)) {
                    item.unit = unitLabel;
                  }
                }
              });
            }
          },
        ),
      ),
    );
  }

  void _addNewRow() {
    setState(() {
      _invoiceItems.add(InvoiceItem(
        productName: null,
        quantity: 1,
        unit: 'Adet',
        unitPrice: 0.0,
        vatRate: 20,
      ));
    });
  }

  void _removeRow(int index) {
    if (_invoiceItems.length > 1) {
      setState(() {
        _invoiceItems.removeAt(index);
      });
    }
  }

  double _calculateItemTotal(InvoiceItem item) {
    final subtotal = item.quantity * item.unitPrice;
    final vatAmount = subtotal * (item.vatRate / 100);
    return subtotal + vatAmount;
  }

  double _calculateSubtotal() {
    return _invoiceItems.fold(0.0, (sum, item) {
      return sum + (item.quantity * item.unitPrice);
    });
  }

  double _calculateVatTotal() {
    return _invoiceItems.fold(0.0, (sum, item) {
      final subtotal = item.quantity * item.unitPrice;
      return sum + (subtotal * (item.vatRate / 100));
    });
  }

  double _calculateTotal() {
    return _calculateSubtotal() + _calculateVatTotal();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children: [
            // Tab Navigation - Sabit üstte
            Padding(
              padding: const EdgeInsets.all(16),
              child: _buildSegmentedControl(),
            ),
            
            // Content
            Expanded(
              child: IndexedStack(
                index: _tabController.index,
                children: [
                  _buildMainInfoTab(),
                  _buildInvoiceDetailsTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSegmentedControl() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: [
          // Ana Bilgiler - Aktif segment
          Expanded(
            child: GestureDetector(
              onTap: () {
                _tabController.animateTo(0);
                setState(() {});
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: _tabController.index == 0 
                      ? const Color(0xFF2E7D32)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    'Ana Bilgiler',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: _tabController.index == 0
                          ? Colors.white
                          : Colors.grey[700],
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Fatura Detayları - Pasif segment
          Expanded(
            child: GestureDetector(
              onTap: () {
                _tabController.animateTo(1);
                setState(() {});
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: _tabController.index == 1
                      ? const Color(0xFF2E7D32)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
        child: Center(
                  child: Text(
                    'Fatura Detayları',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: _tabController.index == 1
                          ? Colors.white
                          : Colors.grey[700],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainInfoTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Müşteri/Tedarikçi seçimi
          GestureDetector(
            onTap: _showCustomerSelection,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
                  // SvgPicture is used to display SVG images.
                  // Make sure to import: import 'package:flutter_svg/flutter_svg.dart';
                  SvgPicture.asset(
                    'assets/icons/customer.svg',
                    width: 20,
                    height: 20,
                    colorFilter: const ColorFilter.mode(
                      Colors.black87,
                      BlendMode.srcIn,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    _selectedCustomerName ?? 'Müşteri Veya Tedarikçi Ekle',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: _selectedCustomerName != null ? Colors.black87 : Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Fatura Bilgileri
          Container(
            padding: const EdgeInsets.all(16),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Fatura Bilgileri',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 16),
                
                // Fatura Türü ve Para Birimi - Yan yana
                Row(
                  children: [
                    Expanded(
                      child: _buildDropdownField(
                        label: 'Fatura Türü',
                        value: _invoiceType,
                        items: _invoiceTypes,
                        onChanged: (value) {
                          setState(() {
                            _invoiceType = value!;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildDropdownField(
                        label: 'Para Birimi',
                        value: _currency,
                        items: _currencies,
                        onChanged: (value) {
                          setState(() {
                            _currency = value!;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
              const SizedBox(height: 16),
          
          // Ürün ve Hizmetler
          Container(
            padding: const EdgeInsets.all(16),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Ürün ve Hizmetler',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 16),
                
                // Ürün kutucukları
                ..._invoiceItems.asMap().entries.map((entry) {
                  final index = entry.key;
                  final item = entry.value;
                  return Padding(
                    padding: EdgeInsets.only(bottom: index < _invoiceItems.length - 1 ? 16 : 16),
                    child: _buildProductCard(index, item),
                  );
                }),
                
                const SizedBox(height: 16),
                
                // Yeni Satır Ekle butonu
                GestureDetector(
                  onTap: _addNewRow,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.grey[300]!),
            ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add, color: Colors.grey[600], size: 20),
                        const SizedBox(width: 8),
                        Text(
                          'Yeni Satır Ekle',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
                  // Fatura Toplamları
          Container(
            padding: const EdgeInsets.all(16),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Fatura Toplamları',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        // TODO: İndirim Vergi modalı
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.add, size: 18, color: const Color(0xFF2E7D32)),
                            const SizedBox(width: 6),
                            Text(
                              'İndirim Vergi',
                              style: TextStyle(
                                fontSize: 13,
                                color: const Color(0xFF2E7D32),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                _buildTotalRow('Ara Toplam', _calculateSubtotal()),
                const SizedBox(height: 8),
                _buildTotalRow('Net Toplam', _calculateSubtotal()),
                const SizedBox(height: 8),
                _buildTotalRow('%20 KDV', _calculateVatTotal()),
                const SizedBox(height: 12),
                
                // Toplam (yeşil kutu)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Toplam',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      Text(
                        '${_calculateTotal().toStringAsFixed(2)} ₺',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2E7D32),
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 12),
                
                // Kalem Sayısı
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Kalem Sayısı',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      Text(
                        '${_invoiceItems.length}',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[700],
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Özet ve Faturayı Kaydet - Yan yana
                Row(
                  children: [
                    // Özet
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.yellow[50],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Özet: ${_invoiceItems.length} farklı KDV oranı, indirimsiz fatura',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[700],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Faturayı Kaydet butonu
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          // TODO: Faturayı kaydet
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          decoration: BoxDecoration(
                            color: const Color(0xFF2E7D32),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.receipt,
                                color: Colors.white,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'Faturayı Kaydet',
                                style: TextStyle(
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
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInvoiceDetailsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Fatura Tarihleri
          Container(
            padding: const EdgeInsets.all(16),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Fatura Tarihleri',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 16),
                
                // Fatura Tarihi ve Fatura Saati - Yan yana
                Row(
                  children: [
                    // Fatura Tarihi
                    Expanded(
                      flex: 3,
                      child: _buildDateInputField(
                        label: 'Fatura Tarihi',
                        value: _invoiceDate,
                        icon: Icons.calendar_today,
                        onTap: () async {
                          final DateTime? picked = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2030),
                          );
                          if (picked != null) {
                            setState(() {
                              _invoiceDate = '${picked.day} ${_getMonthName(picked.month)} ${picked.year}';
                            });
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Fatura Saati
                    Expanded(
                      flex: 2,
                      child: _buildDateInputField(
                        label: 'Fatura Saati',
                        value: _invoiceTime,
                        icon: Icons.access_time,
                        onTap: () async {
                          final TimeOfDay? picked = await showTimePicker(
                            context: context,
                            initialTime: TimeOfDay.now(),
                          );
                          if (picked != null) {
                            setState(() {
                              _invoiceTime = '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
                            });
                          }
                        },
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                // Vade Tarihi
                _buildDateInputField(
                  label: 'Vade Tarihi',
                  value: _dueDate,
                  icon: Icons.calendar_today,
                  onTap: () async {
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2030),
                    );
                    if (picked != null) {
                      setState(() {
                        _dueDate = '${picked.day} ${_getMonthName(picked.month)} ${picked.year}';
                      });
                    }
                  },
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Sipariş Bilgileri
          Container(
            padding: const EdgeInsets.all(16),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Sipariş Bilgileri',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 16),
                
                // Sipariş Numarası
                _buildInputField(
                  label: 'Sipariş Numarası',
                  value: _orderNumber,
                  onChanged: (value) {
                    setState(() {
                      _orderNumber = value;
                    });
                  },
                ),
                
                const SizedBox(height: 16),
                
                // Sipariş Tarihi
                _buildDateInputField(
                  label: 'Sipariş Tarihi',
                  value: _orderDate.isEmpty ? 'Tarih Seçin' : _orderDate,
                  icon: Icons.calendar_today,
                  onTap: () async {
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2030),
                    );
                    if (picked != null) {
                      setState(() {
                        _orderDate = '${picked.day} ${_getMonthName(picked.month)} ${picked.year}';
                      });
                    }
                  },
                ),
                
                const SizedBox(height: 16),
                
                // Divider
                Divider(
                  color: Colors.grey[300],
                  thickness: 1,
                ),
                
                const SizedBox(height: 16),
                
                // İrsaliye Referansları
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'İrsaliye Referansları',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        // TODO: İrsaliye referansı ekle
                        setState(() {
                          _waybillReferences.add('Referans ${_waybillReferences.length + 1}');
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.grey[300]!),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04),
                              blurRadius: 4,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.add, size: 16, color: const Color(0xFF2E7D32)),
                            const SizedBox(width: 4),
                            Text(
                              'Ekle',
                              style: TextStyle(
                                fontSize: 12,
                                color: const Color(0xFF2E7D32),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                
                if (_waybillReferences.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  ..._waybillReferences.map((ref) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Container(
                      padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.grey[300]!),
            ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            ref,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[700],
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _waybillReferences.remove(ref);
                              });
                            },
                            child: Icon(Icons.close, size: 18, color: Colors.grey[600]),
                          ),
                        ],
                      ),
                    ),
                  )),
                ],
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Belge Açıklama
          Container(
            padding: const EdgeInsets.all(16),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Belge Açıklama',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 16),
                
                // İki buton yan yana
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          // TODO: Cari bakiye bilgisi ekle modalı
                          setState(() {
                            _balanceInfo = 'Bakiye bilgisi eklendi';
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.grey[300]!),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.04),
                                blurRadius: 4,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.add, size: 16, color: const Color(0xFF2E7D32)),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  'Cari Bakiye Bilgisi Ekle',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: const Color(0xFF2E7D32),
                                    fontWeight: FontWeight.w600,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          // TODO: Açıklama ekle modalı
                          setState(() {
                            _description = 'Açıklama eklendi';
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.grey[300]!),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.04),
                                blurRadius: 4,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.add, size: 16, color: const Color(0xFF2E7D32)),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  'Açıklama Ekle',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: const Color(0xFF2E7D32),
                                    fontWeight: FontWeight.w600,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                // Açıklama durumu
                if (_description == null && _balanceInfo == null)
                  Text(
                    'Henüz açıklama eklenmedi. Faturanıza özel notlar eklemek için "Açıklama Ekle" butonunu kullanın.',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                
                if (_description != null || _balanceInfo != null) ...[
                  if (_description != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                _description!,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[700],
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _description = null;
                                });
                              },
                              child: Icon(Icons.close, size: 18, color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      ),
                    ),
                  if (_balanceInfo != null)
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              _balanceInfo!,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[700],
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _balanceInfo = null;
                              });
                            },
                            child: Icon(Icons.close, size: 18, color: Colors.grey[600]),
                          ),
                        ],
                      ),
                    ),
                ],
                
                const SizedBox(height: 16),
                
                // Bilgi kutusu
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.yellow[50],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    'Bilgi: Buraya eklediğiniz açıklamalar fatura üzerinde görüntülenecek ve e-Fatura/e-Arşiv sistemine gönderilecektir. Her açıklama en fazla 255 karakter olabilir.',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[700],
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Fatura Toplamları (Ana bilgiler ile aynı)
          _buildInvoiceTotalsCard(),
        ],
      ),
    );
  }

  String _getMonthName(int month) {
    const months = [
      'Ocak', 'Şubat', 'Mart', 'Nisan', 'Mayıs', 'Haziran',
      'Temmuz', 'Ağustos', 'Eylül', 'Ekim', 'Kasım', 'Aralık'
    ];
    return months[month - 1];
  }

  Widget _buildDateInputField({
    required String label,
    required String value,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
            child: Row(
              children: [
                Icon(icon, size: 18, color: Colors.grey[600]),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    value,
                    style: TextStyle(
                      fontSize: 14,
                      color: value.contains('Seçin') ? Colors.grey[600] : Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInvoiceTotalsCard() {
    return Container(
      padding: const EdgeInsets.all(16),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Fatura Toplamları',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              GestureDetector(
                onTap: () {
                  // TODO: İndirim Vergi modalı
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.add, size: 18, color: const Color(0xFF2E7D32)),
                      const SizedBox(width: 6),
                      Text(
                        'İndirim Vergi',
                        style: TextStyle(
                          fontSize: 13,
                          color: const Color(0xFF2E7D32),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          _buildTotalRow('Ara Toplam', _calculateSubtotal()),
          const SizedBox(height: 8),
          _buildTotalRow('Net Toplam', _calculateSubtotal()),
          const SizedBox(height: 8),
          _buildTotalRow('%20 KDV', _calculateVatTotal()),
          const SizedBox(height: 12),
          
          // Toplam (yeşil kutu)
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.green[50],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Toplam',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  '${_calculateTotal().toStringAsFixed(2)} ₺',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2E7D32),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 12),
          
          // Kalem Sayısı
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Kalem Sayısı',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  '${_invoiceItems.length}',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[700],
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Özet ve Faturayı Kaydet - Yan yana
          Row(
            children: [
              // Özet
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.yellow[50],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Özet: ${_invoiceItems.length} farklı KDV oranı, indirimsiz fatura',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[700],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Faturayı Kaydet butonu
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    // TODO: Faturayı kaydet
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E7D32),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.receipt,
                          color: Colors.white,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Faturayı Kaydet',
                          style: TextStyle(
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
        ],
      ),
    );
  }

  Widget _buildDropdownField({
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
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
            icon: Icon(Icons.keyboard_arrow_down, color: Colors.grey[600]),
            items: items.map((item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: const TextStyle(fontSize: 14),
                ),
              );
            }).toList(),
            onChanged: onChanged,
            isDense: true,
          ),
        ),
      ],
    );
  }

  Widget _buildProductCard(int index, InvoiceItem item) {
    return Container(
      padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.grey[300]!),
            ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Ürün seçim alanı ve ikonlar
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    _showProductSelection(index);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.productName ?? 'Ürün Seç',
                            style: TextStyle(
                              fontSize: 14,
                              color: item.productName != null ? Colors.black87 : Colors.grey[600],
                            ),
                          ),
                        ),
                        Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey[400]),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Çöp ikonu
              GestureDetector(
                onTap: () => _removeRow(index),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  child: Icon(
                    Icons.delete_outline,
                    color: Colors.red[400],
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              // Artı ikonu
              GestureDetector(
                onTap: () {
                  // TODO: Artı ikonu işlevi
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  child: Icon(
                    Icons.add,
                    color: Colors.green[600],
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Input alanları
          Row(
            children: [
              // Miktar
              Expanded(
                child: _buildInputField(
                  label: 'Miktar',
                  value: item.quantity.toString(),
                  onChanged: (value) {
                    setState(() {
                      _invoiceItems[index].quantity = int.tryParse(value) ?? 1;
                    });
                  },
                ),
              ),
              const SizedBox(width: 12),
              // Birim
              Expanded(
                child: _buildDropdownField(
                  label: 'Birim',
                  value: item.unit,
                  items: _units,
                  onChanged: (value) {
                    setState(() {
                      _invoiceItems[index].unit = value!;
                    });
                  },
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 12),
          
          Row(
            children: [
              // Birim Fiyat
              Expanded(
                child: _buildInputField(
                  label: 'Birim Fiyat',
                  value: item.unitPrice.toStringAsFixed(0),
                  onChanged: (value) {
                    setState(() {
                      _invoiceItems[index].unitPrice = double.tryParse(value) ?? 0.0;
                    });
                  },
                ),
              ),
              const SizedBox(width: 12),
              // KDV
              Expanded(
                child: _buildDropdownField(
                  label: 'KDV (%)',
                  value: '%${item.vatRate}',
                  items: _vatRates.map((rate) => '%$rate').toList(),
                  onChanged: (value) {
                    setState(() {
                      _invoiceItems[index].vatRate = int.tryParse(value!.replaceAll('%', '')) ?? 20;
                    });
                  },
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 12),
          
          // Toplam
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const Text(
                'Toplam: ',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              Text(
                '${_calculateItemTotal(item).toStringAsFixed(2)} ₺',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E7D32),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInputField({
    required String label,
    required String value,
    required ValueChanged<String> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
          child: TextField(
            controller: TextEditingController(text: value)
              ..selection = TextSelection.collapsed(offset: value.length),
            keyboardType: TextInputType.number,
            onChanged: onChanged,
            decoration: const InputDecoration(
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              focusedErrorBorder: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.zero,
            ),
            style: const TextStyle(fontSize: 14),
          ),
        ),
      ],
    );
  }

  Widget _buildTotalRow(String label, double amount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[700],
          ),
        ),
        Text(
          '${amount.toStringAsFixed(2)} ₺',
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}

class InvoiceItem {
  String? productName;
  int quantity;
  String unit;
  double unitPrice;
  int vatRate;
  int? productId; // Seçilen ürünün ID'si

  InvoiceItem({
    this.productName,
    required this.quantity,
    required this.unit,
    required this.unitPrice,
    required this.vatRate,
    this.productId,
  });
}