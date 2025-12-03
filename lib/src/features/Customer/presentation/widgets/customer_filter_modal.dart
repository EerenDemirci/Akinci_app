import 'dart:ui';
import 'package:flutter/material.dart';

class CustomerFilterModal extends StatefulWidget {
  final Map<String, dynamic>? initialFilters;
  final Map<String, dynamic>? availableFilters; // API'den gelen filtre seçenekleri

  const CustomerFilterModal({
    super.key,
    this.initialFilters,
    this.availableFilters,
  });

  @override
  State<CustomerFilterModal> createState() => _CustomerFilterModalState();
}

class _CustomerFilterModalState extends State<CustomerFilterModal> {
  // Filtre değerleri
  String? _selectedCustomerType;
  String? _selectedLegalType;
  int? _selectedGroup; // Çoklu seçim yerine tek seçim
  int? _selectedBranchId;
  String? _selectedStatus;

  // API'den gelen seçenekler
  List<Map<String, dynamic>> _customerTypeOptions = [];
  List<Map<String, dynamic>> _legalTypeOptions = [];
  List<Map<String, dynamic>> _groupOptions = [];
  List<Map<String, dynamic>> _branchOptions = [];
  List<Map<String, dynamic>> _statusOptions = [];

  @override
  void initState() {
    super.initState();
    print('🔍 [CustomerFilterModal] initState çağrıldı');
    print('   Initial Filters: ${widget.initialFilters}');
    print('   Available Filters: ${widget.availableFilters}');
    _initializeFilters();
    _loadAvailableFilters();
    print('   Customer Type Options: ${_customerTypeOptions.length}');
    print('   Legal Type Options: ${_legalTypeOptions.length}');
    print('   Group Options: ${_groupOptions.length}');
    print('   Branch Options: ${_branchOptions.length}');
    print('   Status Options: ${_statusOptions.length}');
  }

  void _initializeFilters() {
    if (widget.initialFilters != null) {
      _selectedCustomerType = widget.initialFilters!['type'] as String?;
      _selectedLegalType = widget.initialFilters!['customer_legal_type'] as String?;
      // Grup için: Eğer liste geliyorsa ilk elemanı al, yoksa direkt int olarak al
      final groupsValue = widget.initialFilters!['groups'];
      if (groupsValue is List && groupsValue.isNotEmpty) {
        _selectedGroup = groupsValue.first as int?;
      } else if (groupsValue is int) {
        _selectedGroup = groupsValue;
      }
      _selectedBranchId = widget.initialFilters!['branch_id'] as int?;
      _selectedStatus = widget.initialFilters!['is_active'] as String?;
    }
  }

  void _loadAvailableFilters() {
    if (widget.availableFilters == null) {
      // Varsayılan değerleri yükle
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
        print('⚠️ [CustomerFilterModal] $column için seçenek yok veya boş');
        continue;
      }

      if (column == 'type') {
        _customerTypeOptions = _parseOptions(options);
        print('✅ [CustomerFilterModal] Müşteri Tipi seçenekleri yüklendi: ${_customerTypeOptions.length}');
      } else if (column == 'customer_legal_type') {
        _legalTypeOptions = _parseOptions(options);
        print('✅ [CustomerFilterModal] Yasal Tür seçenekleri yüklendi: ${_legalTypeOptions.length}');
      } else if (column == 'groups') {
        _groupOptions = _parseGroupOptions(options);
        print('✅ [CustomerFilterModal] Grup seçenekleri yüklendi: ${_groupOptions.length}');
      } else if (column == 'branch_id' || column == 'branch') {
        _branchOptions = _parseGroupOptions(options); // branch_id de int olduğu için aynı parser kullanılıyor
        print('✅ [CustomerFilterModal] Şube seçenekleri yüklendi: ${_branchOptions.length}');
      } else if (column == 'is_active') {
        _statusOptions = _parseOptions(options);
        print('✅ [CustomerFilterModal] Durum seçenekleri yüklendi: ${_statusOptions.length}');
      } else {
        print('⚠️ [CustomerFilterModal] Bilinmeyen column: $column');
      }
    }

    // Eğer API'den gelmediyse varsayılan değerleri kullan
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
          // Type objesi gibi bir durum varsa
          try {
            if (opt.toString().contains('value') || opt.toString().contains('label')) {
              // Dynamic access denemesi
              return {
                'value': opt.toString(),
                'label': opt.toString(),
              };
            }
          } catch (e) {
            // Ignore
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
          // Type objesi gibi bir durum varsa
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
    // Not: Grup ve Şube için varsayılan değer eklenmiyor çünkü bunlar dinamik olmalı
    if (_customerTypeOptions.isEmpty) {
      _customerTypeOptions = [
        {'value': 'customer', 'label': 'Müşteri'},
        {'value': 'supplier', 'label': 'Tedarikçi'},
        {'value': 'both', 'label': 'Müşteri ve Tedarikçi'},
      ];
      print('⚠️ [CustomerFilterModal] Müşteri Tipi için varsayılan değerler kullanıldı');
    }

    if (_legalTypeOptions.isEmpty) {
      _legalTypeOptions = [
        {'value': 'individual', 'label': 'Bireysel'},
        {'value': 'corporate', 'label': 'Kurumsal'},
      ];
      print('⚠️ [CustomerFilterModal] Yasal Tür için varsayılan değerler kullanıldı');
    }

    if (_statusOptions.isEmpty) {
      _statusOptions = [
        {'value': '1', 'label': 'Aktif'},
        {'value': '0', 'label': 'Pasif'},
      ];
      print('⚠️ [CustomerFilterModal] Durum için varsayılan değerler kullanıldı');
    }

    // Grup ve Şube için bilgilendirme
    if (_groupOptions.isEmpty) {
      print('ℹ️ [CustomerFilterModal] Grup seçenekleri boş - Tüm müşteriler aynı grupta olabilir veya grup yok');
    }
    if (_branchOptions.isEmpty) {
      print('ℹ️ [CustomerFilterModal] Şube seçenekleri boş - Tüm müşteriler aynı şubede olabilir veya şube yok');
    }
  }

  @override
  Widget build(BuildContext context) {
    print('🔍 [CustomerFilterModal] build çağrıldı');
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
                          'Müşterileri filtrelemek için seçenekleri kullanın',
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
                    // Müşteri Tipi
                    _buildDropdownField(
                      label: 'Müşteri Tipi',
                      hint: 'Müşteri tipine göre filtrele',
                      value: _selectedCustomerType,
                      options: _customerTypeOptions,
                      onChanged: (value) {
                        setState(() {
                          _selectedCustomerType = value;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    // Yasal Tür
                    _buildDropdownField(
                      label: 'Yasal Tür',
                      hint: 'Yasal türe göre filtrele',
                      value: _selectedLegalType,
                      options: _legalTypeOptions,
                      onChanged: (value) {
                        setState(() {
                          _selectedLegalType = value;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    // Grup (Sadece seçenek varsa göster)
                    if (_groupOptions.isNotEmpty) ...[
                      _buildDropdownField(
                        label: 'Grup',
                        hint: 'Gruplara göre filtrele',
                        value: _selectedGroup?.toString(),
                        options: _groupOptions.map((opt) => {
                          'value': opt['value']?.toString(),
                          'label': opt['label']?.toString() ?? opt['value']?.toString() ?? '',
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedGroup = value != null ? int.tryParse(value) : null;
                          });
                        },
                      ),
                      const SizedBox(height: 20),
                    ],

                    // Şube (Sadece seçenek varsa göster)
                    if (_branchOptions.isNotEmpty) ...[
                      _buildDropdownField(
                        label: 'Şube',
                        hint: 'Şubeye göre filtrele',
                        value: _selectedBranchId?.toString(),
                        options: _branchOptions.map((opt) => {
                          'value': opt['value']?.toString(),
                          'label': opt['label']?.toString() ?? opt['value']?.toString() ?? '',
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedBranchId = value != null ? int.tryParse(value) : null;
                          });
                        },
                      ),
                      const SizedBox(height: 20),
                    ],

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
                        _selectedCustomerType = null;
                        _selectedLegalType = null;
                        _selectedGroup = null;
                        _selectedBranchId = null;
                        _selectedStatus = null;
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
                          if (_selectedCustomerType != null) {
                            filters['type'] = _selectedCustomerType;
                          }
                          if (_selectedLegalType != null) {
                            filters['customer_legal_type'] = _selectedLegalType;
                          }
                          if (_selectedGroup != null) {
                            filters['groups'] = [_selectedGroup]; // API çoklu seçim bekliyor olabilir, liste olarak gönder
                          }
                          if (_selectedBranchId != null) {
                            filters['branch_id'] = _selectedBranchId;
                          }
                          if (_selectedStatus != null) {
                            filters['is_active'] = _selectedStatus;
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

}

