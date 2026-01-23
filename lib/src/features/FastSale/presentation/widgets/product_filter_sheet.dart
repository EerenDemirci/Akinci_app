import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:synclist/src/features/FastSale/data/models/list_products_model.dart';

class ProductFilterSheet extends StatefulWidget {
  final List<AvailableFilter>? availableFilters;
  final List<String>? currentFilters;
  final Function(List<String>)? onApplyFilters;

  const ProductFilterSheet({
    super.key,
    this.availableFilters,
    this.currentFilters,
    this.onApplyFilters,
  });

  @override
  State<ProductFilterSheet> createState() => _ProductFilterSheetState();
}

class _ProductFilterSheetState extends State<ProductFilterSheet> {
  final Map<String, dynamic> _selectedFilters = {};

  @override
  void initState() {
    super.initState();
    // Mevcut filtreleri yükle
    if (widget.currentFilters != null) {
      for (final filter in widget.currentFilters!) {
        final parts = filter.split(':');
        if (parts.length >= 2) {
          final column = parts[0];
          final value = parts.sublist(1).join(':');
          if (_selectedFilters.containsKey(column)) {
            final existing = _selectedFilters[column];
            if (existing is List) {
              existing.add(value);
            } else {
              _selectedFilters[column] = [existing, value];
            }
          } else {
            _selectedFilters[column] = value;
          }
        }
      }
    }
  }

  void _applyFilters() {
    // Seçili filtreleri string listesine çevir
    final filters = <String>[];
    _selectedFilters.forEach((column, value) {
      if (value is List) {
        for (final v in value) {
          filters.add('$column:$v');
        }
      } else {
        filters.add('$column:$value');
      }
    });
    
    if (widget.onApplyFilters != null) {
      widget.onApplyFilters!(filters);
    }
    Navigator.of(context).pop();
  }

  void _clearFilters() {
    setState(() {
      _selectedFilters.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final availableFilters = widget.availableFilters ?? [];
    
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
                  const SizedBox(width: 12),
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () => Navigator.of(context).pop(),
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

            // Filters
            Flexible(
              child: availableFilters.isEmpty
                  ? const Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(
                        child: Text(
                          'Filtre seçeneği bulunamadı',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    )
                  : SingleChildScrollView(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: availableFilters
                            .where((filter) => filter.options.isNotEmpty)
                            .map((filter) => Padding(
                                  padding: const EdgeInsets.only(bottom: 20),
                                  child: _buildFilterItem(filter),
                                ))
                            .toList(),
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
                    onPressed: _clearFilters,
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
                        onPressed: () => Navigator.of(context).pop(),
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
                        onPressed: _applyFilters,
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

  Widget _buildFilterItem(AvailableFilter filter) {
    if (filter.options.isEmpty) {
      return const SizedBox.shrink();
    }
    
    final currentValue = _selectedFilters[filter.column];
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          filter.label.isNotEmpty ? filter.label : 'Filtre',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Colors.grey[700],
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 10),
        if (filter.multiple)
          _buildMultiSelectFilter(filter, currentValue)
        else
          _buildSingleSelectFilter(filter, currentValue),
      ],
    );
  }

  Widget _buildSingleSelectFilter(AvailableFilter filter, dynamic currentValue) {
    final validOptions = filter.options.where((o) => o.value != null).toList();
    if (validOptions.isEmpty) {
      return const SizedBox.shrink();
    }
    
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: currentValue?.toString(),
          isExpanded: true,
          hint: Text(
            filter.placeholder.isNotEmpty ? filter.placeholder : 'Seçiniz',
            style: TextStyle(
              color: Colors.grey[500],
              fontSize: 15,
            ),
          ),
          items: validOptions.map((option) {
            final value = option.value?.toString() ?? '';
            final label = option.label ?? option.value?.toString() ?? 'Seçenek';
            return DropdownMenuItem<String>(
              value: value,
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.black87,
                ),
              ),
            );
          }).toList(),
          onChanged: (value) {
            setState(() {
              if (value != null) {
                _selectedFilters[filter.column] = value;
              } else {
                _selectedFilters.remove(filter.column);
              }
            });
          },
          icon: Icon(Icons.keyboard_arrow_down, color: Colors.grey[600]),
        ),
      ),
    );
  }

  Widget _buildMultiSelectFilter(AvailableFilter filter, dynamic currentValue) {
    final validOptions = filter.options.where((o) => o.value != null).toList();
    if (validOptions.isEmpty) {
      return const SizedBox.shrink();
    }
    
    final selectedValues = currentValue is List
        ? List<String>.from(currentValue.map((v) => v.toString()))
        : currentValue != null
            ? [currentValue.toString()]
            : <String>[];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: validOptions.map((option) {
        final optionValue = option.value?.toString() ?? '';
        final isSelected = selectedValues.contains(optionValue);
        final label = option.label ?? option.value?.toString() ?? 'Seçenek';
        
        return GestureDetector(
          onTap: () {
            setState(() {
              final newSelectedValues = List<String>.from(selectedValues);
              
              if (isSelected) {
                newSelectedValues.remove(optionValue);
                if (newSelectedValues.isEmpty) {
                  _selectedFilters.remove(filter.column);
                } else if (newSelectedValues.length == 1) {
                  _selectedFilters[filter.column] = newSelectedValues.first;
                } else {
                  _selectedFilters[filter.column] = List<String>.from(newSelectedValues);
                }
              } else {
                newSelectedValues.add(optionValue);
                _selectedFilters[filter.column] = newSelectedValues.length == 1
                    ? newSelectedValues.first
                    : List<String>.from(newSelectedValues);
              }
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFF2E7D32) : Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected ? const Color(0xFF2E7D32) : Colors.grey[300]!,
              ),
            ),
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
