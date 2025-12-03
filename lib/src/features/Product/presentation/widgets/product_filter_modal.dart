import 'dart:ui';
import 'package:flutter/material.dart';

class ProductFilterModal extends StatefulWidget {
  final Map<String, dynamic>? initialFilters;
  final Map<String, dynamic>? availableFilters; // API'den gelen filtre seçenekleri

  const ProductFilterModal({
    super.key,
    this.initialFilters,
    this.availableFilters,
  });

  @override
  State<ProductFilterModal> createState() => _ProductFilterModalState();
}

class _ProductFilterModalState extends State<ProductFilterModal> {
  // Filtre değerleri
  String? _selectedStatus;
  String? _selectedTrackingType;
  String? _selectedIsWeighted;
  int? _selectedUnit;
  int? _selectedCategory;
  DateTime? _startDate;
  DateTime? _endDate;

  // API'den gelen seçenekler
  List<Map<String, dynamic>> _statusOptions = [];
  List<Map<String, dynamic>> _trackingTypeOptions = [];
  List<Map<String, dynamic>> _isWeightedOptions = [];
  List<Map<String, dynamic>> _unitOptions = [];
  List<Map<String, dynamic>> _categoryOptions = [];

  @override
  void initState() {
    super.initState();
    print('🔍 [ProductFilterModal] initState çağrıldı');
    print('   Initial Filters: ${widget.initialFilters}');
    print('   Available Filters: ${widget.availableFilters}');
    _initializeFilters();
    _loadAvailableFilters();
    print('   Status Options: ${_statusOptions.length}');
    print('   Tracking Type Options: ${_trackingTypeOptions.length}');
    print('   Is Weighted Options: ${_isWeightedOptions.length}');
    print('   Unit Options: ${_unitOptions.length}');
    print('   Category Options: ${_categoryOptions.length}');
  }

  void _initializeFilters() {
    if (widget.initialFilters != null) {
      _selectedStatus = widget.initialFilters!['is_active'] as String?;
      _selectedTrackingType = widget.initialFilters!['tracking_type'] as String?;
      _selectedIsWeighted = widget.initialFilters!['is_weighted'] as String?;
      _selectedUnit = widget.initialFilters!['unit_id'] as int?;
      _selectedCategory = widget.initialFilters!['category_id'] as int?;
      
      // Tarih aralığı
      if (widget.initialFilters!['created_at_from'] != null) {
        _startDate = DateTime.tryParse(widget.initialFilters!['created_at_from'].toString());
      }
      if (widget.initialFilters!['created_at_to'] != null) {
        _endDate = DateTime.tryParse(widget.initialFilters!['created_at_to'].toString());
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
        print('⚠️ [ProductFilterModal] $column için seçenek yok veya boş');
        continue;
      }

      if (column == 'is_active') {
        _statusOptions = _parseOptions(options);
        print('✅ [ProductFilterModal] Durum seçenekleri yüklendi: ${_statusOptions.length}');
      } else if (column == 'tracking_type') {
        _trackingTypeOptions = _parseOptions(options);
        print('✅ [ProductFilterModal] Takip Türü seçenekleri yüklendi: ${_trackingTypeOptions.length}');
      } else if (column == 'is_weighted') {
        _isWeightedOptions = _parseOptions(options);
        print('✅ [ProductFilterModal] Tartılı Ürün seçenekleri yüklendi: ${_isWeightedOptions.length}');
      } else if (column == 'unit_id' || column == 'unit') {
        _unitOptions = _parseGroupOptions(options);
        print('✅ [ProductFilterModal] Birim seçenekleri yüklendi: ${_unitOptions.length}');
      } else if (column == 'category_id' || column == 'category') {
        _categoryOptions = _parseGroupOptions(options);
        print('✅ [ProductFilterModal] Kategori seçenekleri yüklendi: ${_categoryOptions.length}');
      } else {
        print('⚠️ [ProductFilterModal] Bilinmeyen column: $column');
      }
    }

    _setDefaultOptions();
  }

  List<Map<String, dynamic>> _parseOptions(List options) {
    return options
        .map((opt) {
          if (opt is Map<String, dynamic>) {
            return {
              'value': opt['value']?.toString(),
              'label': opt['label']?.toString() ?? opt['value']?.toString() ?? '',
            };
          }
          return {'value': opt.toString(), 'label': opt.toString()};
        })
        .where((opt) => opt['value'] != null && opt['value'] != '')
        .toList()
        .cast<Map<String, dynamic>>();
  }

  List<Map<String, dynamic>> _parseGroupOptions(List options) {
    return options
        .map((opt) {
          if (opt is Map<String, dynamic>) {
            final value = opt['value'];
            final intValue = value is int 
                ? value 
                : (value is String 
                    ? int.tryParse(value) 
                    : int.tryParse(value?.toString() ?? ''));
            return {
              'value': intValue,
              'label': opt['label']?.toString() ?? value?.toString() ?? '',
            };
          }
          try {
            final value = opt.toString();
            final intValue = int.tryParse(value);
            return {
              'value': intValue,
              'label': value,
            };
          } catch (e) {
            return {'value': null, 'label': opt.toString()};
          }
        })
        .where((opt) => opt['value'] != null)
        .toList()
        .cast<Map<String, dynamic>>();
  }

  void _setDefaultOptions() {
    // Eğer API'den gelmediyse varsayılan değerleri kullan
    if (_statusOptions.isEmpty) {
      _statusOptions = [
        {'value': '1', 'label': 'Aktif'},
        {'value': '0', 'label': 'Pasif'},
      ];
      print('⚠️ [ProductFilterModal] Durum için varsayılan değerler kullanıldı');
    }

    if (_isWeightedOptions.isEmpty) {
      _isWeightedOptions = [
        {'value': '1', 'label': 'Evet'},
        {'value': '0', 'label': 'Hayır'},
      ];
      print('⚠️ [ProductFilterModal] Tartılı Ürün için varsayılan değerler kullanıldı');
    }

    // Bilgilendirme mesajları
    if (_trackingTypeOptions.isEmpty) {
      print('ℹ️ [ProductFilterModal] Takip Türü seçenekleri boş');
    }
    if (_unitOptions.isEmpty) {
      print('ℹ️ [ProductFilterModal] Birim seçenekleri boş');
    }
    if (_categoryOptions.isEmpty) {
      print('ℹ️ [ProductFilterModal] Kategori seçenekleri boş');
    }
  }

  Future<void> _selectDateRange(BuildContext context) async {
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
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
    print('🔍 [ProductFilterModal] build çağrıldı');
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
                          'Ürünleri filtrelemek için seçenekleri kullanın',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context, null),
                    icon: Icon(Icons.close, color: Colors.grey[600]),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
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

                    // Takip Türü (Sadece seçenek varsa göster)
                    if (_trackingTypeOptions.isNotEmpty) ...[
                      _buildDropdownField(
                        label: 'Takip Türü',
                        hint: 'Takip türüne göre filtrele',
                        value: _selectedTrackingType,
                        options: _trackingTypeOptions,
                        onChanged: (value) {
                          setState(() {
                            _selectedTrackingType = value;
                          });
                        },
                      ),
                      const SizedBox(height: 20),
                    ],

                    // Tartılı Ürün
                    _buildDropdownField(
                      label: 'Tartılı Ürün',
                      hint: 'Tartılı ürün durumuna göre filtrele',
                      value: _selectedIsWeighted,
                      options: _isWeightedOptions,
                      onChanged: (value) {
                        setState(() {
                          _selectedIsWeighted = value;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    // Birim (Sadece seçenek varsa göster)
                    if (_unitOptions.isNotEmpty) ...[
                      _buildDropdownField(
                        label: 'Birim',
                        hint: 'Birime göre filtrele',
                        value: _selectedUnit?.toString(),
                        options: _unitOptions.map((opt) => {
                          'value': opt['value']?.toString(),
                          'label': opt['label']?.toString() ?? opt['value']?.toString() ?? '',
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedUnit = value != null ? int.tryParse(value) : null;
                          });
                        },
                      ),
                      const SizedBox(height: 20),
                    ],

                    // Kategori (Sadece seçenek varsa göster)
                    if (_categoryOptions.isNotEmpty) ...[
                      _buildDropdownField(
                        label: 'Kategori',
                        hint: 'Kategoriye göre filtrele',
                        value: _selectedCategory?.toString(),
                        options: _categoryOptions.map((opt) => {
                          'value': opt['value']?.toString(),
                          'label': opt['label']?.toString() ?? opt['value']?.toString() ?? '',
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedCategory = value != null ? int.tryParse(value) : null;
                          });
                        },
                      ),
                      const SizedBox(height: 20),
                    ],

                    // Oluşturulma Tarihi Aralığı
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
                        _selectedTrackingType = null;
                        _selectedIsWeighted = null;
                        _selectedUnit = null;
                        _selectedCategory = null;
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
                            filters['is_active'] = _selectedStatus;
                          }
                          if (_selectedTrackingType != null) {
                            filters['tracking_type'] = _selectedTrackingType;
                          }
                          if (_selectedIsWeighted != null) {
                            filters['is_weighted'] = _selectedIsWeighted;
                          }
                          if (_selectedUnit != null) {
                            filters['unit_id'] = _selectedUnit;
                          }
                          if (_selectedCategory != null) {
                            filters['category_id'] = _selectedCategory;
                          }
                          if (_startDate != null) {
                            filters['created_at_from'] = _startDate!.toIso8601String().split('T')[0];
                          }
                          if (_endDate != null) {
                            filters['created_at_to'] = _endDate!.toIso8601String().split('T')[0];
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
                              'Filtrele',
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
              style: const TextStyle(
                fontSize: 15,
                color: Colors.black87,
              ),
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
          'Oluşturulma Tarihi Aralığı',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Colors.grey[700],
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: () => _selectDateRange(context),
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
                        ? '${_formatDate(_startDate!)} - ${_formatDate(_endDate!)}'
                        : 'Tarih aralığı seçin',
                    style: TextStyle(
                      fontSize: 15,
                      color: _startDate != null && _endDate != null
                          ? Colors.black87
                          : Colors.grey[500],
                    ),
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
                    child: Icon(Icons.clear, size: 18, color: Colors.grey[600]),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}';
  }
}

