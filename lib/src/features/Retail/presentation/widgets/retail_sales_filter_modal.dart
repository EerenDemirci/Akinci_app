import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class RetailSalesFilterModal extends StatefulWidget {
  final Map<String, dynamic>? initialFilters;
  final Map<String, dynamic>? availableFilters; // API'den gelen filtre seçenekleri

  const RetailSalesFilterModal({
    super.key,
    this.initialFilters,
    this.availableFilters,
  });

  @override
  State<RetailSalesFilterModal> createState() => _RetailSalesFilterModalState();
}

class _RetailSalesFilterModalState extends State<RetailSalesFilterModal> {
  // Filtre değerleri
  String? _selectedStatus;
  String? _selectedPaymentStatus;
  DateTime? _startDate;
  DateTime? _endDate;

  // API'den gelen seçenekler
  List<Map<String, dynamic>> _statusOptions = [];
  List<Map<String, dynamic>> _paymentStatusOptions = [];

  @override
  void initState() {
    super.initState();
    _initializeFilters();
    _loadAvailableFilters();
  }

  void _initializeFilters() {
    if (widget.initialFilters != null) {
      _selectedStatus = widget.initialFilters!['status'] as String?;
      _selectedPaymentStatus = widget.initialFilters!['payment_status'] as String?;
      
      // Tarih aralığı
      if (widget.initialFilters!['sale_date_from'] != null) {
        _startDate = DateTime.tryParse(widget.initialFilters!['sale_date_from'].toString());
      }
      if (widget.initialFilters!['sale_date_to'] != null) {
        _endDate = DateTime.tryParse(widget.initialFilters!['sale_date_to'].toString());
      }
    }
  }

  void _loadAvailableFilters() {
    if (widget.availableFilters == null) {
      _setDefaultOptions();
      return;
    }

    // API'den gelen availableFilters'ı parse et
    final availableFilters = widget.availableFilters!['availableFilters'] as List?;
    if (availableFilters == null) {
      _setDefaultOptions();
      return;
    }

    for (var filter in availableFilters) {
      if (filter is! Map<String, dynamic>) continue;

      final column = filter['column'] as String?;
      final options = filter['options'] as List?;

      if (options == null || options.isEmpty) {
        continue;
      }

      if (column == 'status') {
        _statusOptions = _parseOptions(options);
      } else if (column == 'payment_status') {
        _paymentStatusOptions = _parseOptions(options);
      }
    }

    // Eğer seçenek yoksa varsayılan değerleri kullan
    if (_statusOptions.isEmpty) {
      _setDefaultStatusOptions();
    }
    if (_paymentStatusOptions.isEmpty) {
      _setDefaultPaymentStatusOptions();
    }
  }

  void _setDefaultOptions() {
    _setDefaultStatusOptions();
    _setDefaultPaymentStatusOptions();
  }

  void _setDefaultStatusOptions() {
    _statusOptions = [
      {'value': 'completed', 'label': 'Tamamlandı'},
      {'value': 'draft', 'label': 'Taslak'},
      {'value': 'voided', 'label': 'İptal Edildi'},
      {'value': 'returned', 'label': 'İade Edildi'},
    ];
  }

  void _setDefaultPaymentStatusOptions() {
    _paymentStatusOptions = [
      {'value': 'paid', 'label': 'Ödendi'},
      {'value': 'unpaid', 'label': 'Ödenmedi'},
      {'value': 'partial', 'label': 'Kısmi Ödeme'},
    ];
  }

  List<Map<String, dynamic>> _parseOptions(List options) {
    return options.map((option) {
      if (option is Map) {
        return {
          'value': option['value']?.toString(),
          'label': option['label']?.toString() ?? option['value']?.toString() ?? '',
        };
      }
      return {'value': option.toString(), 'label': option.toString()};
    }).toList();
  }

  Future<void> _selectDateRange() async {
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      initialDateRange: _startDate != null && _endDate != null
          ? DateTimeRange(start: _startDate!, end: _endDate!)
          : null,
      locale: const Locale('tr', 'TR'),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF2E7D32),
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black87,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _startDate = picked.start;
        _endDate = picked.end;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      alignment: Alignment.center,
      child: Stack(
        children: [
          // Blur background
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
              child: Container(
                color: Colors.transparent,
              ),
            ),
          ),
          // Dialog content
          Container(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.9,
              maxWidth: 600,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.fromLTRB(24, 20, 16, 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                    border: Border(
                      bottom: BorderSide(color: Colors.grey[200]!, width: 1),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Filtrele',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                                letterSpacing: -0.5,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Satışları filtrelemek için seçenekleri kullanın',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey[600],
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () => Navigator.pop(context, null),
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: Colors.grey[100],
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.close,
                              size: 20,
                              color: Colors.grey[700],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Form Content
                Flexible(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Durum
                        if (_statusOptions.isNotEmpty) ...[
                          _buildDropdownField(
                            label: 'Durum',
                            hint: 'Duruma göre filtrele',
                            value: _selectedStatus,
                            options: _statusOptions,
                            onChanged: (value) {
                              setState(() {
                                _selectedStatus = value;
                              });
                            },
                          ),
                          const SizedBox(height: 20),
                        ],

                        // Ödeme Durumu
                        if (_paymentStatusOptions.isNotEmpty) ...[
                          _buildDropdownField(
                            label: 'Ödeme Durumu',
                            hint: 'Ödeme durumuna göre filtrele',
                            value: _selectedPaymentStatus,
                            options: _paymentStatusOptions,
                            onChanged: (value) {
                              setState(() {
                                _selectedPaymentStatus = value;
                              });
                            },
                          ),
                          const SizedBox(height: 20),
                        ],

                        // Satış Tarihi Aralığı
                        _buildDateRangeField(),
                      ],
                    ),
                  ),
                ),

                // Footer Buttons
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(24),
                      bottomRight: Radius.circular(24),
                    ),
                    border: Border(
                      top: BorderSide(color: Colors.grey[200]!, width: 1),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () {
                          setState(() {
                            _selectedStatus = null;
                            _selectedPaymentStatus = null;
                            _startDate = null;
                            _endDate = null;
                          });
                        },
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(color: Colors.grey[300]!),
                          ),
                        ),
                        child: Text(
                          'Temizle',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[700],
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          TextButton(
                            onPressed: () => Navigator.pop(context, null),
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                                side: BorderSide(color: Colors.grey[300]!),
                              ),
                            ),
                            child: Text(
                              'İptal',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey[700],
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          ElevatedButton(
                            onPressed: () {
                              final filters = <String, dynamic>{};
                              if (_selectedStatus != null) {
                                filters['status'] = _selectedStatus;
                              }
                              if (_selectedPaymentStatus != null) {
                                filters['payment_status'] = _selectedPaymentStatus;
                              }
                              if (_startDate != null) {
                                filters['sale_date_from'] = DateFormat('yyyy-MM-dd').format(_startDate!);
                              }
                              if (_endDate != null) {
                                filters['sale_date_to'] = DateFormat('yyyy-MM-dd').format(_endDate!);
                              }
                              Navigator.pop(context, filters);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF2E7D32),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 0,
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.filter_list, size: 18),
                                SizedBox(width: 8),
                                Text(
                                  'Uygula',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String hint,
    String? value,
    required List<Map<String, dynamic>> options,
    required Function(String?) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Colors.grey[700],
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              hint: Text(
                hint,
                style: TextStyle(
                  color: Colors.grey[500],
                  fontSize: 15,
                ),
              ),
              items: options.map((option) {
                final optionValue = option['value']?.toString();
                final optionLabel = option['label']?.toString() ?? optionValue;
                return DropdownMenuItem<String>(
                  value: optionValue,
                  child: Text(
                    optionLabel ?? '',
                    style: const TextStyle(
                      fontSize: 15,
                      color: Colors.black87,
                    ),
                  ),
                );
              }).toList(),
              onChanged: onChanged,
              icon: Icon(Icons.keyboard_arrow_down, color: Colors.grey[600]),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDateRangeField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Satış Tarihi Aralığı',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Colors.grey[700],
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: _selectDateRange,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Row(
              children: [
                Icon(Icons.calendar_today, size: 20, color: Colors.grey[600]),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _startDate != null && _endDate != null
                        ? '${DateFormat('dd.MM.yyyy').format(_startDate!)} - ${DateFormat('dd.MM.yyyy').format(_endDate!)}'
                        : 'Tarih aralığı seçin',
                    style: TextStyle(
                      fontSize: 15,
                      color: _startDate != null && _endDate != null ? Colors.black87 : Colors.grey[500],
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (_startDate != null && _endDate != null)
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _startDate = null;
                        _endDate = null;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: Icon(Icons.clear, size: 20, color: Colors.grey[600]),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
