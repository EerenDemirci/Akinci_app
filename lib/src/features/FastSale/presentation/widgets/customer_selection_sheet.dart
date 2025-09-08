import 'package:flutter/material.dart';
import 'package:synclist/src/config/theme/colors.dart';
import 'edit_customer_sheet.dart';
import 'customer_details_sheet.dart';

class Customer {
  final String id;
  final String name;
  final String? code;
  final double balance;

  const Customer({
    required this.id,
    required this.name,
    this.code,
    required this.balance,
  });
}

class CustomerSelectionSheet extends StatefulWidget {
  final void Function(Customer? customer)? onCustomerSelected;

  const CustomerSelectionSheet({
    super.key,
    this.onCustomerSelected,
  });

  @override
  State<CustomerSelectionSheet> createState() => _CustomerSelectionSheetState();
}

class _CustomerSelectionSheetState extends State<CustomerSelectionSheet> {
  final TextEditingController _searchController = TextEditingController();
  List<Customer> _customers = [];
  List<Customer> _filteredCustomers = [];

  @override
  void initState() {
    super.initState();
    _loadDummyCustomers();
    _filteredCustomers = _customers;
    _searchController.addListener(_filterCustomers);
  }

  void _loadDummyCustomers() {
    // Dummy data - gerçek projede API'den gelecek
    _customers = [
      const Customer(
        id: '55752',
        name: 'Perakende Müşteri (Merkez Şube)',
        code: '#55752',
        balance: 0.000,
      ),
      const Customer(
        id: '55753',
        name: 'Ahmet Yılmaz',
        code: '#55753',
        balance: 150.50,
      ),
      const Customer(
        id: '55754',
        name: 'Ayşe Demir',
        code: '#55754',
        balance: -75.25,
      ),
    ];
  }

  void _filterCustomers() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredCustomers = _customers.where((customer) {
        return customer.name.toLowerCase().contains(query) || (customer.code?.toLowerCase().contains(query) ?? false);
      }).toList();
    });
  }

  void _showNewCustomerDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _NewCustomerSheet(
        onCustomerAdded: (customer) {
          setState(() {
            _customers.insert(0, customer);
            _filterCustomers();
          });
          // Bildirim göster
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('${customer.name} müşterisi eklendi')),
          );
        },
      ),
    );
  }

  void _showEditCustomerDialog(Customer customer) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (context) => EditCustomerSheet(
        customer: customer,
        onCustomerUpdated: (updatedCustomer) {
          setState(() {
            final index = _customers.indexWhere((c) => c.id == customer.id);
            if (index != -1) {
              _customers[index] = updatedCustomer;
              _filterCustomers();
            }
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('${updatedCustomer.name} güncellendi')),
          );
        },
      ),
    );
  }

  void _showCustomerDetailsDialog(Customer customer) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (context) => CustomerDetailsSheet(customer: customer),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // Üst handle
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 48,
            height: 5,
            decoration: BoxDecoration(
              color: theme.dividerColor,
              borderRadius: BorderRadius.circular(40),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 20, 0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Müşteri Seçimi',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Müşteri arayın veya yeni müşteri ekleyin.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close_rounded, color: AppColors.primary),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Arama kutusu
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: TextField(
              controller: _searchController,
              style: const TextStyle(color: AppColors.primary),
              decoration: InputDecoration(
                hintText: 'Müşteri ara...',
                hintStyle: TextStyle(color: AppColors.textSecondary),
                prefixIcon: Padding(
                  padding: const EdgeInsets.only(left: 0, right: 0, top: 0, bottom: 0),
                  child: Icon(Icons.search, color: AppColors.textSecondary),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.primary),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.primary),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.primary),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.primary),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Yeni müşteri butonu
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _showNewCustomerDialog,
                icon: const Icon(Icons.person_add_rounded),
                label: const Text('Yeni Müşteri'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: BorderSide(color: AppColors.textSecondary),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Müşteri listesi
          Expanded(
            child: _filteredCustomers.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.person_search_rounded,
                          size: 64,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Müşteri bulunamadı',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Arama kriterlerinizi değiştirin veya yeni müşteri ekleyin',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    itemCount: _filteredCustomers.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final customer = _filteredCustomers[index];
                      return _CustomerTile(
                        customer: customer,
                        onTap: () {
                          widget.onCustomerSelected?.call(customer);
                          Navigator.of(context).pop();
                        },
                        onEditCustomer: _showEditCustomerDialog,
                        onShowDetails: _showCustomerDetailsDialog,
                      );
                    },
                  ),
          ),

          // Alt kısım
          Container(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: theme.dividerColor)),
            ),
            child: Row(
              children: [
                Text(
                  '${_filteredCustomers.length} müşteri',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('İptal'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CustomerTile extends StatelessWidget {
  final Customer customer;
  final VoidCallback onTap;
  final Function(Customer) onEditCustomer;
  final Function(Customer) onShowDetails;

  const _CustomerTile({
    required this.customer,
    required this.onTap,
    required this.onEditCustomer,
    required this.onShowDetails,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isNegativeBalance = customer.balance < 0;
    final balanceColor = isNegativeBalance ? Colors.red : Colors.green;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primary,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: Row(
          children: [
            // Müşteri bilgilerini içeren tıklanabilir alan
            Expanded(
              child: InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              customer.name,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            if (customer.code != null) ...[
                              const SizedBox(height: 4),
                              Text(
                                customer.code!,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: AppColors.textSecondary,
                              ),
                            ),
                            child: Text(
                              '${customer.balance.toStringAsFixed(3)} ₺',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: balanceColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Üç nokta menu butonu (ayrı tıklanabilir alan)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: PopupMenuButton<String>(
                icon: Icon(
                  Icons.more_horiz_rounded,
                  color: AppColors.textSecondary,
                  size: 20,
                ),
                color: theme.cardColor,
                offset: const Offset(-10, 40),
                onSelected: (value) {
                  switch (value) {
                    case 'edit':
                      onEditCustomer(customer);
                      break;
                    case 'details':
                      onShowDetails(customer);
                      break;
                  }
                },
                itemBuilder: (BuildContext context) => [
                  PopupMenuItem<String>(
                    value: 'edit',
                    child: Row(
                      children: [
                        Icon(
                          Icons.edit_rounded,
                          color: AppColors.textSecondary,
                          size: 18,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Düzenle',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                  PopupMenuItem<String>(
                    value: 'details',
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          color: AppColors.textSecondary,
                          size: 18,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Detaylar',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NewCustomerSheet extends StatefulWidget {
  final Function(Customer) onCustomerAdded;

  const _NewCustomerSheet({
    required this.onCustomerAdded,
  });

  @override
  State<_NewCustomerSheet> createState() => _NewCustomerSheetState();
}

class _NewCustomerSheetState extends State<_NewCustomerSheet> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  String _customerType = 'Müşteri';
  String _customerCategory = 'Bireysel';
  String _branch = 'Merkez Şube';
  bool _isActive = true;
  bool _isLoading = false;

  final List<String> _customerTypes = ['Müşteri', 'Tedarikçi', 'Bayi'];
  final List<String> _customerCategories = ['Bireysel', 'Kurumsal', 'E-ticaret'];
  final List<String> _branches = ['Merkez Şube', 'Şube 1', 'Şube 2', 'Online'];

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _saveCustomer() async {
    if (_firstNameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ad alanı zorunludur')),
      );
      return;
    }

    setState(() => _isLoading = true);

    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 500));

    final newCustomer = Customer(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: '${_firstNameController.text.trim()} ${_lastNameController.text.trim()}'.trim(),
      code: '#${DateTime.now().millisecondsSinceEpoch}',
      balance: 0.0,
    );

    setState(() => _isLoading = false);

    widget.onCustomerAdded(newCustomer);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // Üst handle
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 48,
            height: 5,
            decoration: BoxDecoration(
              color: theme.dividerColor,
              borderRadius: BorderRadius.circular(40),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 20, 0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Hızlı Müşteri Ekle',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close_rounded, color: AppColors.primary),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Form content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  // Müşteri dropdown
                  _buildDropdownField(
                    label: 'Müşteri Tipi',
                    value: _customerType,
                    items: _customerTypes,
                    onChanged: (value) => setState(() => _customerType = value!),
                  ),

                  const SizedBox(height: 16),

                  // Bireysel dropdown
                  _buildDropdownField(
                    label: 'Kategori',
                    value: _customerCategory,
                    items: _customerCategories,
                    onChanged: (value) => setState(() => _customerCategory = value!),
                  ),

                  const SizedBox(height: 16),

                  // Merkez Şube dropdown
                  _buildDropdownField(
                    label: 'Şube',
                    value: _branch,
                    items: _branches,
                    onChanged: (value) => setState(() => _branch = value!),
                  ),

                  const SizedBox(height: 24),

                  // Ad input
                  _buildTextField(
                    controller: _firstNameController,
                    hintText: 'Ad',
                  ),

                  const SizedBox(height: 16),

                  // Soyad input
                  _buildTextField(
                    controller: _lastNameController,
                    hintText: 'Soyad',
                  ),

                  const SizedBox(height: 16),

                  // Telefon input
                  _buildTextField(
                    controller: _phoneController,
                    hintText: 'Telefon',
                    keyboardType: TextInputType.phone,
                  ),

                  const SizedBox(height: 16),

                  // E-posta input
                  _buildTextField(
                    controller: _emailController,
                    hintText: 'E-posta',
                    keyboardType: TextInputType.emailAddress,
                  ),

                  const SizedBox(height: 24),

                  // Aktif toggle
                  Row(
                    children: [
                      Switch(
                        value: _isActive,
                        onChanged: (value) => setState(() => _isActive = value),
                        activeColor: AppColors.primary,
                      ),
                      const SizedBox(width: 12),
                      _isActive
                          ? Text(
                              'Aktif',
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w500,
                              ),
                            )
                          : Text(
                              'Pasif',
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: AppColors.textSecondary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                    ],
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),

          // Kaydet butonu
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _saveCustomer,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.primary,
                        ),
                      )
                    : Text(
                        'Kaydet',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.textSecondary,
                        ),
                      ),
              ),
            ),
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
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.dividerColor),
      ),
      child: DropdownButtonFormField<String>(
        value: value,
        items: items
            .map((item) => DropdownMenuItem(
                  value: item,
                  child: Text(
                    item,
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ))
            .toList(),
        onChanged: onChanged,
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          border: InputBorder.none,
          suffixIcon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColors.textSecondary,
          ),
        ),
        dropdownColor: theme.cardColor,
        style: TextStyle(color: AppColors.textSecondary),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    TextInputType? keyboardType,
  }) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.dividerColor),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: TextStyle(color: AppColors.textSecondary),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: AppColors.textSecondary),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
