import 'package:flutter/material.dart';
import '../constant/app_dimensions.dart';

enum AppTextFieldType { normal, password, search, dropdown }

class AppTextField extends StatefulWidget {
  final String? label;
  final String? hint;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final bool autofocus;
  final bool readOnly;
  final int? maxLines;
  final int? maxLength;
  final AppTextFieldType type;
  final String? Function(String?)? validator;
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;
  final Function()? onTap;
  final Widget? prefix;
  final Widget? suffix;
  final List<String>? dropdownItems;
  final EdgeInsets? contentPadding;
  final Color? fillColor;
  final Color? borderColor;
  final TextCapitalization textCapitalization;
  final AutovalidateMode autovalidateMode;
  final bool enabled;

  const AppTextField({
    Key? key,
    this.label,
    this.hint,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.autofocus = false,
    this.readOnly = false,
    this.maxLines = 1,
    this.maxLength,
    this.type = AppTextFieldType.normal,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.prefix,
    this.suffix,
    this.dropdownItems,
    this.contentPadding,
    this.fillColor,
    this.borderColor,
    this.textCapitalization = TextCapitalization.none,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    this.enabled = true,
  }) : super(key: key);

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late final TextEditingController _controller;
  bool _obscureText = true;
  String? _selectedDropdownValue;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();

    // Validate dropdown items
    if (widget.type == AppTextFieldType.dropdown) {
      assert(widget.dropdownItems != null && widget.dropdownItems!.isNotEmpty,
          'Dropdown items cannot be null or empty for dropdown type');

      if (widget.dropdownItems != null && widget.dropdownItems!.isNotEmpty) {
        _selectedDropdownValue = widget.dropdownItems!.first;
        _controller.text = _selectedDropdownValue!;
      }
    }
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Handle different input types
    return widget.type == AppTextFieldType.dropdown ? _buildDropdownField(theme) : _buildTextField(theme);
  }

  Widget _buildTextField(ThemeData theme) {
    final defaultContentPadding = EdgeInsets.symmetric(
      horizontal: AppDimensions.paddingL,
      vertical: AppDimensions.paddingM,
    );

    return TextFormField(
      controller: _controller,
      keyboardType: widget.keyboardType,
      obscureText: widget.type == AppTextFieldType.password ? _obscureText : false,
      autofocus: widget.autofocus,
      readOnly: widget.readOnly,
      maxLines: widget.type == AppTextFieldType.password ? 1 : widget.maxLines,
      maxLength: widget.maxLength,
      validator: widget.validator,
      onChanged: widget.onChanged,
      onFieldSubmitted: widget.onSubmitted,
      onTap: widget.onTap,
      textCapitalization: widget.textCapitalization,
      autovalidateMode: widget.autovalidateMode,
      enabled: widget.enabled,
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hint,
        filled: true,
        contentPadding: widget.contentPadding ?? defaultContentPadding,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          borderSide: BorderSide(
            color: widget.borderColor ?? theme.dividerColor,
          ),
        ),
        
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          borderSide: BorderSide(
            color: widget.borderColor ?? theme.primaryColor,
            width: 2.0,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          borderSide: BorderSide(
            color: theme.colorScheme.error,
          ),
        ),
        prefixIcon: widget.type == AppTextFieldType.search ? const Icon(Icons.search) : widget.prefix,
        suffixIcon: _buildSuffixIcon(),
      ),
    );
  }

  Widget _buildDropdownField(ThemeData theme) {
    return DropdownButtonFormField<String>(
      value: _selectedDropdownValue,
      items: widget.dropdownItems!.map((item) {
        return DropdownMenuItem(
          value: item,
          child: Text(item),
        );
      }).toList(),
      onChanged: widget.enabled
          ? (value) {
              setState(() {
                _selectedDropdownValue = value;
                _controller.text = value ?? '';
              });
              if (widget.onChanged != null && value != null) {
                widget.onChanged!(value);
              }
            }
          : null,
      validator: widget.validator,
      autovalidateMode: widget.autovalidateMode,
      decoration: InputDecoration(
        labelText: widget.label,
        filled: true,
        fillColor: widget.fillColor ?? theme.cardColor,
        contentPadding: widget.contentPadding ??
            EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingL,
              vertical: AppDimensions.paddingM,
            ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          borderSide: BorderSide(
            color: widget.borderColor ?? theme.dividerColor,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          borderSide: BorderSide(
            color: widget.borderColor ?? theme.dividerColor,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          borderSide: BorderSide(
            color: widget.borderColor ?? theme.primaryColor,
            width: 2.0,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          borderSide: BorderSide(
            color: theme.colorScheme.error,
          ),
        ),
        prefixIcon: widget.prefix,
      ),
      icon: widget.suffix ?? const Icon(Icons.arrow_drop_down),
      isExpanded: true,
    );
  }

  Widget? _buildSuffixIcon() {
    if (widget.type == AppTextFieldType.password) {
      return IconButton(
        icon: Icon(_obscureText ? Icons.visibility : Icons.visibility_off),
        onPressed: () {
          setState(() {
            _obscureText = !_obscureText;
          });
        },
      );
    } else {
      return widget.suffix;
    }
  }
}
