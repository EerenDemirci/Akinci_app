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
  Map<String, dynamic> _selectedFilters = {};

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
    
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.8,
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Ürün Filtrele',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                Row(
                  children: [
                    if (_selectedFilters.isNotEmpty)
                      TextButton(
                        onPressed: _clearFilters,
                        child: const Text(
                          'Temizle',
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Filters
          if (availableFilters.isEmpty)
            const Padding(
              padding: EdgeInsets.all(20),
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
          else
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                itemCount: availableFilters.length,
                itemBuilder: (context, index) {
                  final filter = availableFilters[index];
                  if (filter.options.isEmpty) {
                    return const SizedBox.shrink();
                  }
                  return _buildFilterItem(filter);
                },
              ),
            ),
          
          // Apply Button
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _applyFilters,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D32),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  'Filtreleri Uygula',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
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
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            filter.label.isNotEmpty ? filter.label : 'Filtre',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          if (filter.multiple)
            _buildMultiSelectFilter(filter, currentValue)
          else
            _buildSingleSelectFilter(filter, currentValue),
        ],
      ),
    );
  }

  Widget _buildSingleSelectFilter(AvailableFilter filter, dynamic currentValue) {
    final validOptions = filter.options.where((o) => o.value != null).toList();
    if (validOptions.isEmpty) {
      return const SizedBox.shrink();
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: DropdownButton<String>(
        value: currentValue?.toString(),
        isExpanded: true,
        underline: const SizedBox(),
        hint: Text(
          filter.placeholder.isNotEmpty ? filter.placeholder : 'Seçiniz',
          style: TextStyle(color: Colors.grey[600]),
        ),
        items: validOptions.map((option) {
          final value = option.value?.toString() ?? '';
          final label = option.label ?? option.value?.toString() ?? 'Seçenek';
          return DropdownMenuItem<String>(
            value: value,
            child: Text(label),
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

