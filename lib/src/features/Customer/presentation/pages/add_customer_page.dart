import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:synclist/src/core/network/base_response.dart';
import 'package:synclist/src/features/DailyReport/data/repositories/daily_report_repository.dart';
import 'package:synclist/src/features/DailyReport/data/models/branch_model.dart';
import 'package:synclist/src/features/FastSale/data/repositories/fast_sale_repository.dart';
import 'package:synclist/src/features/FastSale/presentation/widgets/customer_selection_sheet.dart';
import 'package:synclist/src/features/Customer/presentation/handlers/customer_list_handler.dart';


enum CustomerTabType {
  general, // Genel Bilgiler
  contact, // İletişim Bilgileri
  accounts, // Hesaplar ve Yetkiler
  invoiceSettings, // Fatura Ayarları
}

class AddCustomerPage extends StatefulWidget {
  final int? customerId; // Düzenleme modu için

  const AddCustomerPage({
    super.key,
    this.customerId,
  });

  @override
  State<AddCustomerPage> createState() => _AddCustomerPageState();
}

class _AddCustomerPageState extends State<AddCustomerPage> {
  CustomerTabType _selectedTab = CustomerTabType.general;

  // API Repository
  final DailyReportRepository _dailyReportRepository = DailyReportRepository();
  final FastSaleRepository _fastSaleRepository = FastSaleRepository();
  
  // API Data
  List<BranchModel> _branchesList = [];
  bool _isLoadingBranches = false;
  bool _isSaving = false;
  bool _isLoadingCustomer = false;
  Map<String, dynamic>? _customerData;
  
  // Genel Bilgiler form verileri
  int? _selectedBranch;
  String? _selectedCustomerType;
  String? _selectedLegalType;
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _tradeNameController = TextEditingController(); // Kurumsal için
  final TextEditingController _tcIdController = TextEditingController();
  final TextEditingController _taxNumberController = TextEditingController(); // Kurumsal için
  final TextEditingController _taxOfficeController = TextEditingController();
  final TextEditingController _openingBalanceAmountController = TextEditingController();
  bool _hasOpeningBalance = false;
  bool _isActive = true;
  bool _isDefaultRetailCustomer = false;
  
  // Para birimi tercihi ve açılış bakiyesi
  String? _selectedCurrencyPreference; // buying_rate veya selling_rate
  String? _selectedOpeningBalanceCurrency; // TRY, USD, EUR, GBP

  // MOCK DATA - İletişim Bilgileri form verileri
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _faxController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _districtController = TextEditingController();
  final TextEditingController _postalCodeController = TextEditingController();

  // MOCK DATA - Fatura Ayarları form verileri
  final TextEditingController _defaultDueDateController = TextEditingController();
  final TextEditingController _criticalBalanceThresholdController = TextEditingController();
  bool _sendNotificationOnCriticalBalance = true;

  // MOCK DATA - Hesaplar ve Yetkiler form verileri
  final List<BankAccountData> _bankAccounts = [];
  final List<AuthorizedPersonData> _authorizedPersons = [];
  
  // MOCK DATA - Para Birimleri
  final List<String> _currencies = ['Türk Lirası', 'USD', 'EUR', 'GBP'];

  // Değişiklik takibi için initial değerler
  Map<String, dynamic> _initialFormValues = {};
  bool _isFormDirty = false;

  // ScaffoldMessenger ile güvenli SnackBar göster
  void _showSnackBar(String message, {Color? backgroundColor}) {
    try {
      if (mounted && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              message,
              style: const TextStyle(
                fontFamily: 'Inter',
                color: Colors.white,
                fontWeight: FontWeight.w500,
                letterSpacing: -0.2,
              ),
            ),
            backgroundColor: backgroundColor ?? Colors.green,
          ),
        );
      }
    } catch (e) {
      // ScaffoldMessenger bulunamazsa hata mesajını logla
      debugPrint('⚠️ ScaffoldMessenger hatası: $e');
      // Alternatif olarak dialog gösterebiliriz
      if (mounted && context.mounted) {
        _showErrorDialog(message);
      }
    }
  }

  // Form değerlerini karşılaştır ve dirty durumunu güncelle
  void _checkFormDirty() {
    final currentValues = _getCurrentFormValues();
    bool isDirty = false;
    
    for (final key in currentValues.keys) {
      if (_initialFormValues[key] != currentValues[key]) {
        isDirty = true;
        break;
      }
    }
    
    if (_isFormDirty != isDirty) {
      setState(() {
        _isFormDirty = isDirty;
      });
    }
  }

  // Mevcut form değerlerini al
  Map<String, dynamic> _getCurrentFormValues() {
    return {
      'branch': _selectedBranch,
      'customerType': _selectedCustomerType,
      'legalType': _selectedLegalType,
      'currencyPreference': _selectedCurrencyPreference,
      'firstName': _firstNameController.text,
      'lastName': _lastNameController.text,
      'tradeName': _tradeNameController.text,
      'tcId': _tcIdController.text,
      'taxNumber': _taxNumberController.text,
      'taxOffice': _taxOfficeController.text,
      'hasOpeningBalance': _hasOpeningBalance,
      'openingBalanceAmount': _openingBalanceAmountController.text,
      'openingBalanceCurrency': _selectedOpeningBalanceCurrency,
      'isActive': _isActive,
      'isDefaultRetailCustomer': _isDefaultRetailCustomer,
      'email': _emailController.text,
      'phone': _phoneController.text,
      'fax': _faxController.text,
      'address': _addressController.text,
      'city': _cityController.text,
      'district': _districtController.text,
      'postalCode': _postalCodeController.text,
      'defaultDueDate': _defaultDueDateController.text,
      'criticalBalanceThreshold': _criticalBalanceThresholdController.text,
      'sendNotificationOnCriticalBalance': _sendNotificationOnCriticalBalance,
    };
  }

  // Initial değerleri kaydet
  void _saveInitialFormValues() {
    _initialFormValues = _getCurrentFormValues();
  }

  // Geri butonu widget'ı
  Widget _buildBackButton() {
    if (widget.customerId == null) return const SizedBox.shrink();
    
    return Row(
      children: [
        GestureDetector(
          onTap: () => _handleBackButton(),
          child: const Icon(
            Icons.arrow_back,
            color: Colors.black87,
            size: 24,
          ),
        ),
        const SizedBox(width: 12),
      ],
    );
  }

  // Geri butonuna basıldığında
  Future<void> _handleBackButton() async {
    _checkFormDirty();
    
    if (_isFormDirty) {
      final shouldSave = await _showUnsavedChangesDialog();
      if (shouldSave == true) {
        // Kaydet
        await _saveCustomer();
      } else if (shouldSave == false) {
        // Kaydetmeden çık
        if (mounted && context.canPop()) {
          context.pop();
        }
      }
      // null ise iptal edildi, hiçbir şey yapma
    } else {
      if (context.canPop()) {
        context.pop();
      }
    }
  }

  // 2x2 Grid için seçim kutusu widget'ı
  Widget _buildSelectionBox({
    required IconData icon,
    required String placeholder,
    required String? value,
    required VoidCallback onTap,
  }) {
    final bool hasValue = value != null && value.isNotEmpty;
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: hasValue ? const Color(0xFF2E7D32) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: hasValue ? Colors.white : Colors.grey[600],
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                hasValue ? value : placeholder,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 13,
                  fontWeight: hasValue ? FontWeight.w600 : FontWeight.w400,
                  color: hasValue ? Colors.white : Colors.grey[600],
                  letterSpacing: -0.2,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Icon(
              Icons.keyboard_arrow_down,
              size: 20,
              color: hasValue ? Colors.white70 : Colors.grey[400],
            ),
          ],
        ),
      ),
    );
  }

  // Şube seçim sheet'i
  void _showBranchSelectionSheet() {
    if (_branchesList.isEmpty) return;
    
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Şube Seçimi',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(height: 16),
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: _branchesList.length,
                itemBuilder: (context, index) {
                  final branch = _branchesList[index];
                  final isSelected = _selectedBranch == branch.id;
                  return ListTile(
                    leading: Icon(
                      isSelected ? Icons.check_circle : Icons.circle_outlined,
                      color: isSelected ? const Color(0xFF2E7D32) : Colors.grey,
                    ),
                    title: Text(
                      branch.name,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                        color: isSelected ? const Color(0xFF2E7D32) : Colors.black87,
                      ),
                    ),
                    onTap: () {
                      setState(() {
                        _selectedBranch = branch.id;
                      });
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),
            SizedBox(height: MediaQuery.of(context).padding.bottom + 16),
            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  // Müşteri tipi seçim sheet'i
  void _showCustomerTypeSelectionSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Müşteri Tipi',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(height: 16),
            ...List.generate(_customerTypes.length, (index) {
              final isSelected = _selectedCustomerType == _customerTypes[index];
              return ListTile(
                leading: Icon(
                  isSelected ? Icons.check_circle : Icons.circle_outlined,
                  color: isSelected ? const Color(0xFF2E7D32) : Colors.grey,
                ),
                title: Text(
                  _customerTypesLabels[index],
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: isSelected ? const Color(0xFF2E7D32) : Colors.black87,
                  ),
                ),
                onTap: () {
                  setState(() {
                    _selectedCustomerType = _customerTypes[index];
                  });
                  Navigator.pop(context);
                },
              );
            }),
            SizedBox(height: MediaQuery.of(context).padding.bottom + 16),
            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  // Yasal tür seçim sheet'i
  void _showLegalTypeSelectionSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Yasal Tür',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(height: 16),
            ...List.generate(_legalTypes.length, (index) {
              final isSelected = _selectedLegalType == _legalTypes[index];
              return ListTile(
                leading: Icon(
                  isSelected ? Icons.check_circle : Icons.circle_outlined,
                  color: isSelected ? const Color(0xFF2E7D32) : Colors.grey,
                ),
                title: Text(
                  _legalTypesLabels[index],
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: isSelected ? const Color(0xFF2E7D32) : Colors.black87,
                  ),
                ),
                onTap: () {
                  setState(() {
                    _selectedLegalType = _legalTypes[index];
                  });
                  Navigator.pop(context);
                },
              );
            }),
            SizedBox(height: MediaQuery.of(context).padding.bottom + 16),
            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  // Para birimi tercihi seçim sheet'i
  void _showCurrencyPreferenceSelectionSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Kur Hesaplama Tercihi',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(height: 16),
            ...List.generate(_currencyPreferences.length, (index) {
              final isSelected = _selectedCurrencyPreference == _currencyPreferences[index];
              return ListTile(
                leading: Icon(
                  isSelected ? Icons.check_circle : Icons.circle_outlined,
                  color: isSelected ? const Color(0xFF2E7D32) : Colors.grey,
                ),
                title: Text(
                  _currencyPreferencesLabels[index],
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: isSelected ? const Color(0xFF2E7D32) : Colors.black87,
                  ),
                ),
                onTap: () {
                  setState(() {
                    _selectedCurrencyPreference = _currencyPreferences[index];
                  });
                  Navigator.pop(context);
                },
              );
            }),
            SizedBox(height: MediaQuery.of(context).padding.bottom + 16),
            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  // Hata dialog'u
  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.red, size: 28),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Hata',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.2,
                ),
              ),
            ),
          ],
        ),
        content: Text(
          message,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 14,
            height: 1.5,
            letterSpacing: -0.2,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text(
              'Tamam',
              style: TextStyle(
                fontFamily: 'Inter',
                color: Color(0xFF2E7D32),
                fontWeight: FontWeight.w600,
                letterSpacing: -0.2,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Kaydedilmemiş değişiklikler dialog'u
  Future<bool?> _showUnsavedChangesDialog() async {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          children: [
            const Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 28),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Kaydedilmemiş Değişiklikler',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.2,
                ),
              ),
            ),
          ],
        ),
        content: const Text(
          'Değiştirdiğiniz veriler kaydedilmedi. Kaydetmek ister misiniz?',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 14,
            letterSpacing: -0.2,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(null), // İptal
            child: Text(
              'İptal',
              style: TextStyle(
                fontFamily: 'Inter',
                color: Colors.grey,
                letterSpacing: -0.2,
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(false), // Kaydetme
            child: const Text(
              'Kaydetme',
              style: TextStyle(
                fontFamily: 'Inter',
                color: Colors.red,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.2,
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true), // Kaydet
            child: const Text(
              'Kaydet',
              style: TextStyle(
                fontFamily: 'Inter',
                color: Color(0xFF2E7D32),
                fontWeight: FontWeight.w600,
                letterSpacing: -0.2,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Genel Bilgiler zorunlu alan kontrolü
  bool _validateGeneralInfo() {
    if (_selectedBranch == null ||
        _selectedCustomerType == null ||
        _selectedLegalType == null ||
        _selectedCurrencyPreference == null) {
      return false;
    }
    
    // Bireysel müşteri için first_name ve last_name zorunlu
    if (_selectedLegalType == 'individual') {
      if (_firstNameController.text.trim().isEmpty ||
        _lastNameController.text.trim().isEmpty) {
      return false;
    }
    }
    
    // Kurumsal müşteri için trade_name zorunlu
    if (_selectedLegalType == 'corporate') {
      if (_tradeNameController.text.trim().isEmpty) {
        return false;
      }
    }
    
    return true;
  }

  // Açılış bakiyesi uyarısı
  void _showOpeningBalanceRequiredDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          'Açılış Bakiyesi Tutarı Gerekli',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 18,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.2,
          ),
        ),
        content: const Text(
          'Açılış bakiyesi açıksa lütfen bir tutar girin veya açılış bakiyesini kapatın.',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 14,
            letterSpacing: -0.2,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text(
              'Tamam',
              style: TextStyle(
                fontFamily: 'Inter',
                color: Color(0xFF2E7D32),
                fontWeight: FontWeight.w600,
                letterSpacing: -0.2,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Genel Bilgiler eksik uyarısı göster
  void _showGeneralInfoRequiredDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          'Zorunlu Bilgiler Eksik',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 18,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.2,
          ),
        ),
        content: const Text(
          'Lütfen Genel Bilgiler sekmesindeki zorunlu alanları doldurun. '
          'Diğer bilgiler opsiyoneldir.',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 14,
            letterSpacing: -0.2,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              // Genel Bilgiler sekmesine geç
              setState(() {
                _selectedTab = CustomerTabType.general;
              });
            },
            child: const Text(
              'Genel Bilgiler\'e Git',
              style: TextStyle(
                fontFamily: 'Inter',
                color: Color(0xFF2E7D32),
                fontWeight: FontWeight.w600,
                letterSpacing: -0.2,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text(
              'Tamam',
              style: TextStyle(
                fontFamily: 'Inter',
                color: Colors.grey,
                letterSpacing: -0.2,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Dropdown seçenekleri
  final List<String> _customerTypes = ['customer', 'supplier', 'both'];
  final List<String> _customerTypesLabels = ['Müşteri', 'Tedarikçi', 'Her İkisi'];
  final List<String> _legalTypes = ['individual', 'corporate'];
  final List<String> _legalTypesLabels = ['Bireysel', 'Kurumsal'];
  final List<String> _currencyPreferences = ['buying_rate', 'selling_rate'];
  final List<String> _currencyPreferencesLabels = ['Alış Kuru', 'Satış Kuru'];
  final List<String> _openingBalanceCurrencies = ['TRY', 'USD', 'EUR', 'GBP'];
  final List<String> _openingBalanceCurrencySymbols = ['₺', '\$', '€', '£'];

  @override
  void initState() {
    super.initState();
    // Varsayılan olarak 1 banka hesabı ve 1 yetkili kişi ekle
    _bankAccounts.add(BankAccountData(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
    )..isDefault = true); // İlk hesap varsayılan olarak seçili
    
    _authorizedPersons.add(AuthorizedPersonData(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
    )..isPrimary = true); // İlk yetkili kişi birincil olarak seçili

    // Varsayılan seçimler
    _selectedCustomerType = 'customer'; // Müşteri tipi: Müşteri
    _selectedLegalType = 'individual'; // Yasal tür: Bireysel
    _selectedCurrencyPreference = 'buying_rate'; // Para birimi hesaplama tercihi: Alış Kuru
    
    // Şubeleri yükle
    _loadBranches();
    
    // Eğer düzenleme modundaysa müşteri bilgilerini yükle
    if (widget.customerId != null) {
      _loadCustomerData();
    } else {
      // Yeni müşteri ekleme modunda initial değerleri kaydet
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _saveInitialFormValues();
      });
    }
  }

  Future<void> _loadCustomerData() async {
    if (widget.customerId == null) return;
    
    setState(() {
      _isLoadingCustomer = true;
    });

    try {
      final result = await _fastSaleRepository.getCustomerDetail(widget.customerId!);
      
      if (result?.success == true && result?.data != null) {
        setState(() {
          _customerData = result!.data as Map<String, dynamic>;
          _populateFormFields(_customerData!);
        });
      } else {
        if (mounted) {
          _showSnackBar(
            result?.message ?? 'Müşteri bilgileri yüklenemedi',
              backgroundColor: Colors.red,
          );
        }
      }
    } catch (e) {
      if (mounted) {
        _showSnackBar(
          'Hata: $e',
            backgroundColor: Colors.red,
        );
      }
    } finally {
      setState(() {
        _isLoadingCustomer = false;
      });
    }
  }

  void _populateFormFields(Map<String, dynamic> customer) {
    // Genel Bilgiler
    if (customer['branch_id'] != null) {
      _selectedBranch = customer['branch_id'] as int?;
    }
    if (customer['type'] != null) {
      final typeIndex = _customerTypes.indexOf(customer['type']);
      if (typeIndex >= 0) {
        _selectedCustomerType = _customerTypes[typeIndex];
      }
    }
    if (customer['legal_type'] != null) {
      final legalTypeIndex = _legalTypes.indexOf(customer['legal_type']);
      if (legalTypeIndex >= 0) {
        _selectedLegalType = _legalTypes[legalTypeIndex];
      }
    }
    if (customer['currency_preference_for_calculations'] != null) {
      final prefIndex = _currencyPreferences.indexOf(customer['currency_preference_for_calculations']);
      if (prefIndex >= 0) {
        _selectedCurrencyPreference = _currencyPreferences[prefIndex];
      }
    }
    
    // İsim bilgileri
    if (customer['first_name'] != null) {
      _firstNameController.text = customer['first_name'].toString();
    }
    if (customer['last_name'] != null) {
      _lastNameController.text = customer['last_name'].toString();
    }
    if (customer['trade_name'] != null) {
      _tradeNameController.text = customer['trade_name'].toString();
    }
    if (customer['identity_number'] != null) {
      _tcIdController.text = customer['identity_number'].toString();
    }
    if (customer['tax_number'] != null) {
      _taxNumberController.text = customer['tax_number'].toString();
    }
    if (customer['tax_office'] != null) {
      _taxOfficeController.text = customer['tax_office'].toString();
    }
    
    // Aktif durumu
    if (customer['is_active'] != null) {
      _isActive = customer['is_active'] as bool? ?? true;
    }
    
    // İletişim bilgileri
    if (customer['email'] != null) {
      _emailController.text = customer['email'].toString();
    }
    if (customer['phone'] != null) {
      _phoneController.text = customer['phone'].toString();
    }
    if (customer['address'] != null) {
      _addressController.text = customer['address'].toString();
    }
    // Diğer alanlar da benzer şekilde doldurulabilir
    
    // Form doldurulduktan sonra initial değerleri kaydet
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _saveInitialFormValues();
    });
  }
  
  Future<void> _loadBranches() async {
    setState(() {
      _isLoadingBranches = true;
    });
    
    try {
      final result = await _dailyReportRepository.getBranches();
      if (result?.success == true && result?.data != null) {
        setState(() {
          _branchesList = result!.data!;

          // Varsayılan şubeyi seç
          if (_branchesList.isNotEmpty) {
            final defaultBranch = _branchesList.firstWhere(
              (b) => b.isDefault,
              orElse: () => _branchesList.first,
            );
            _selectedBranch = defaultBranch.id;
          }
        });
      }
    } catch (e) {
      print('Error loading branches: $e');
    } finally {
      setState(() {
        _isLoadingBranches = false;
      });
    }
  }
  
  void _resetForm() {
    setState(() {
      // Genel Bilgiler
      // Şube: mevcut listeye göre varsayılan/ilk şube
      if (_branchesList.isNotEmpty) {
        final defaultBranch = _branchesList.firstWhere(
          (b) => b.isDefault,
          orElse: () => _branchesList.first,
        );
        _selectedBranch = defaultBranch.id;
      } else {
        _selectedBranch = null;
      }

      // Müşteri tipi / yasal tür / para birimi tercihi varsayılanları
      _selectedCustomerType = 'customer';
      _selectedLegalType = 'individual';
      _selectedCurrencyPreference = 'buying_rate';

      _firstNameController.clear();
      _lastNameController.clear();
      _tradeNameController.clear();
      _tcIdController.clear();
      _taxNumberController.clear();
      _taxOfficeController.clear();
      _hasOpeningBalance = false;
      _openingBalanceAmountController.clear();
      _selectedOpeningBalanceCurrency = null;
      _isActive = true;
      _isDefaultRetailCustomer = false;
      
      // İletişim Bilgileri
      _emailController.clear();
      _phoneController.clear();
      _faxController.clear();
      _addressController.clear();
      _cityController.clear();
      _districtController.clear();
      _postalCodeController.clear();
      
      // Fatura Ayarları
      _defaultDueDateController.clear();
      _criticalBalanceThresholdController.clear();
      _sendNotificationOnCriticalBalance = true;
      
      // Banka Hesapları ve Yetkili Kişiler
      for (var account in _bankAccounts) {
        account.dispose();
      }
      _bankAccounts.clear();
      // Varsayılan olarak 1 banka hesabı ekle
      _bankAccounts.add(BankAccountData(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
      )..isDefault = true);
      
      for (var person in _authorizedPersons) {
        person.dispose();
      }
      _authorizedPersons.clear();
      // Varsayılan olarak 1 yetkili kişi ekle
      _authorizedPersons.add(AuthorizedPersonData(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
      )..isPrimary = true);
      
      // İlk sekmeye dön
      _selectedTab = CustomerTabType.general;
    });
  }
  
  Future<void> _saveCustomer() async {
    if (!_validateGeneralInfo()) {
      _showGeneralInfoRequiredDialog();
      return;
    }

    // Açılış bakiyesi açıksa tutar zorunlu
    if (_hasOpeningBalance &&
        _openingBalanceAmountController.text.trim().isEmpty) {
      _showOpeningBalanceRequiredDialog();
      return;
    }
    
    setState(() {
      _isSaving = true;
    });
    
    try {
      // Müşteri verilerini hazırla
      final customerData = <String, dynamic>{
        'branch_id': _selectedBranch,
        'type': _selectedCustomerType,
        'customer_legal_type': _selectedLegalType,
        'currency_preference_for_calculations': _selectedCurrencyPreference,
        'is_active': _isActive,
        'is_default_retail_customer': _isDefaultRetailCustomer,
        
        // Bireysel müşteri için
        if (_selectedLegalType == 'individual') 
          'first_name': _firstNameController.text.trim().isNotEmpty ? _firstNameController.text.trim() : null,
        if (_selectedLegalType == 'individual')
          'last_name': _lastNameController.text.trim().isNotEmpty ? _lastNameController.text.trim() : null,
        if (_selectedLegalType == 'individual')
          'identity_number': _tcIdController.text.trim().isNotEmpty ? _tcIdController.text.trim() : null,
        
        // Kurumsal müşteri için
        if (_selectedLegalType == 'corporate')
          'trade_name': _tradeNameController.text.trim().isNotEmpty ? _tradeNameController.text.trim() : null,
        if (_selectedLegalType == 'corporate')
          'tax_number': _taxNumberController.text.trim().isNotEmpty ? _taxNumberController.text.trim() : null,
        
        'tax_office': _taxOfficeController.text.trim().isNotEmpty ? _taxOfficeController.text.trim() : null,
        
        // İletişim Bilgileri
        'email': _emailController.text.trim().isNotEmpty ? _emailController.text.trim() : null,
        'phone': _phoneController.text.trim().isNotEmpty ? _phoneController.text.trim() : null,
        'fax': _faxController.text.trim().isNotEmpty ? _faxController.text.trim() : null,
        'address': _addressController.text.trim().isNotEmpty ? _addressController.text.trim() : null,
        'city': _cityController.text.trim().isNotEmpty ? _cityController.text.trim() : null,
        'district': _districtController.text.trim().isNotEmpty ? _districtController.text.trim() : null,
        'postal_code': _postalCodeController.text.trim().isNotEmpty ? _postalCodeController.text.trim() : null,
        
        // Fatura Ayarları
        'default_due_days': _defaultDueDateController.text.trim().isNotEmpty ? int.tryParse(_defaultDueDateController.text.trim()) : null,
        'critical_balance_threshold': _criticalBalanceThresholdController.text.trim().isNotEmpty ? double.tryParse(_criticalBalanceThresholdController.text.trim()) : null,
        'send_notifications_on_critical_balance': _sendNotificationOnCriticalBalance,
        
        // Açılış Bakiyesi - Sadece true ise gönder
        if (_hasOpeningBalance) ...{
          'opening_balance': true,
          if (_openingBalanceAmountController.text.trim().isNotEmpty)
            'opening_balance_amount':
                double.tryParse(_openingBalanceAmountController.text.trim()) ??
                    0.0,
          // Backend tarafı para birimi zorunlu istediği için her zaman gönder
          'opening_balance_currency':
              _selectedOpeningBalanceCurrency ?? 'TRY',
        },
        
        // Banka Hesapları - Sadece dolu olanları gönder
        'bank_accounts': _bankAccounts
            .where((account) =>
                account.bankNameController.text.trim().isNotEmpty ||
                account.branchNameController.text.trim().isNotEmpty ||
                account.accountNumberController.text.trim().isNotEmpty ||
                account.ibanController.text.trim().isNotEmpty)
            .map((account) {
          return {
            'bank_name': account.bankNameController.text.trim().isNotEmpty
                ? account.bankNameController.text.trim()
                : null,
            'branch_name': account.branchNameController.text.trim().isNotEmpty
                ? account.branchNameController.text.trim()
                : null,
            'account_number': account.accountNumberController.text.trim().isNotEmpty
                ? account.accountNumberController.text.trim()
                : null,
            'iban': account.ibanController.text.trim().isNotEmpty
                ? account.ibanController.text.trim()
                : null,
            'currency': account.selectedCurrency ?? 'TRY',
            'is_default': account.isDefault,
          };
        }).toList(),
        
        // Yetkili Kişiler - Sadece dolu olanları gönder
        'authorized_persons': _authorizedPersons
            .where((person) =>
                person.fullNameController.text.trim().isNotEmpty ||
                person.positionController.text.trim().isNotEmpty ||
                person.phoneController.text.trim().isNotEmpty ||
                person.emailController.text.trim().isNotEmpty)
            .map((person) {
          return {
            'name': person.fullNameController.text.trim().isNotEmpty
                ? person.fullNameController.text.trim()
                : null,
            'position': person.positionController.text.trim().isNotEmpty
                ? person.positionController.text.trim()
                : null,
            'phone': person.phoneController.text.trim().isNotEmpty
                ? person.phoneController.text.trim()
                : null,
            'email': person.emailController.text.trim().isNotEmpty
                ? person.emailController.text.trim()
                : null,
            'is_primary': person.isPrimary,
          };
        }).toList(),
      };
      
      // Boş string'leri null'a çevir
      customerData.forEach((key, value) {
        if (value is String && value.isEmpty) {
          customerData[key] = null;
        }
      });
      
      // Null değerleri ve boş listeleri temizle
      customerData.removeWhere((key, value) {
        if (value == null) return true;
        if (value is List && value.isEmpty) return true;
        return false;
      });
      
      final BaseResponse<dynamic>? result;
      
      if (widget.customerId != null) {
        // Düzenleme modu
        result = await _fastSaleRepository.updateCustomer(widget.customerId!, customerData);
      } else {
        // Ekleme modu
        result = await _fastSaleRepository.createCustomer(customerData);
      }
      
      if (result?.success == true) {
        // Cache'leri temizle
        CustomerListHandler.clearCustomerCache();
        CustomerSelectionSheet.clearCustomerCache();
        
        if (mounted) {
          if (widget.customerId != null) {
            // Düzenleme modu - başarı mesajı göster ve geri dön
            _showSnackBar(
                  'Müşteri başarıyla güncellendi',
                backgroundColor: Colors.green,
            );
            // Geri dön
            if (context.canPop()) {
              context.pop();
            }
          } else {
            // Ekleme modu - formu sıfırla
            _resetForm();
            
            _showSnackBar(
                  'Müşteri başarıyla oluşturuldu',
                backgroundColor: Colors.green,
            );
          }
        }
      } else {
        if (mounted) {
          final errorMessage = result?.message ?? (widget.customerId != null 
              ? 'Müşteri güncellenirken bir hata oluştu' 
              : 'Müşteri oluşturulurken bir hata oluştu');
          _showErrorDialog(errorMessage);
        }
      }
    } catch (e) {
      if (mounted) {
        _showErrorDialog('Hata: $e');
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _tradeNameController.dispose();
    _tcIdController.dispose();
    _taxNumberController.dispose();
    _taxOfficeController.dispose();
    _openingBalanceAmountController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _faxController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _districtController.dispose();
    _postalCodeController.dispose();
    _defaultDueDateController.dispose();
    _criticalBalanceThresholdController.dispose();
    
    // Banka hesapları ve yetkili kişiler controller'larını temizle
    for (var account in _bankAccounts) {
      account.dispose();
    }
    for (var person in _authorizedPersons) {
      person.dispose();
    }
    
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoadingCustomer) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Tab Navigation
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: _buildTabNavigation(),
            ),
            
            const SizedBox(height: 16),
            
            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: _buildTabContent(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOpeningBalanceCurrencySelector() {
    // Varsayılan olarak TRY seçili olsun
    _selectedOpeningBalanceCurrency ??= 'TRY';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: DropdownButton<String>(
        value: _selectedOpeningBalanceCurrency,
        underline: const SizedBox(),
        icon: Icon(
          Icons.keyboard_arrow_down,
          size: 18,
          color: Colors.grey[600],
        ),
        items: List.generate(_openingBalanceCurrencies.length, (index) {
          final code = _openingBalanceCurrencies[index];
          final sym = _openingBalanceCurrencySymbols[index];
          return DropdownMenuItem<String>(
            value: code,
            child: Text(
              '$sym $code',
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 12,
                letterSpacing: -0.2,
              ),
            ),
          );
        }),
        onChanged: (value) {
          setState(() {
            _selectedOpeningBalanceCurrency = value;
          });
        },
        isDense: true,
        style: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 12,
          color: Colors.black87,
          letterSpacing: -0.2,
        ),
      ),
    );
  }

  Widget _buildTabNavigation() {
    return Column(
      children: [
        // İlk satır - 2 buton
        Row(
          children: [
            Expanded(
              child: _buildTabButton(
                label: 'Genel Bilgiler',
                type: CustomerTabType.general,
                isSelected: _selectedTab == CustomerTabType.general,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildTabButton(
                label: 'İletişim Bilgileri',
                type: CustomerTabType.contact,
                isSelected: _selectedTab == CustomerTabType.contact,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        // İkinci satır - 2 buton
        Row(
          children: [
            Expanded(
              child: _buildTabButton(
                label: 'Hesaplar ve Yetkiler',
                type: CustomerTabType.accounts,
                isSelected: _selectedTab == CustomerTabType.accounts,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildTabButton(
                label: 'Fatura Ayarları',
                type: CustomerTabType.invoiceSettings,
                isSelected: _selectedTab == CustomerTabType.invoiceSettings,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTabButton({
    required String label,
    required CustomerTabType type,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTab = type;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2E7D32) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : Colors.grey[700],
              letterSpacing: -0.2,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_selectedTab) {
      case CustomerTabType.general:
        return _buildGeneralInfoTab();
      case CustomerTabType.contact:
        return _buildContactInfoTab();
      case CustomerTabType.accounts:
        return _buildAccountsTab();
      case CustomerTabType.invoiceSettings:
        return _buildInvoiceSettingsTab();
    }
  }

  Widget _buildGeneralInfoTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Geri butonu ve Temel Bilgiler başlığı
        Row(
          children: [
            _buildBackButton(),
            const Text(
              'Temel Bilgiler',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
                letterSpacing: -0.2,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        
        // 2x2 Grid - Şube, Müşteri Tipi, Yasal Tür, Para Birimi
        _isLoadingBranches
            ? const Center(child: Padding(
                padding: EdgeInsets.all(16),
                child: CircularProgressIndicator(),
              ))
            : Column(
                children: [
                  // İlk satır: Şube ve Müşteri Tipi
                  Row(
                    children: [
                      Expanded(
                        child: _buildSelectionBox(
                          icon: Icons.store_outlined,
                          placeholder: 'Şube Seçimi',
                          value: _selectedBranch != null && _branchesList.isNotEmpty
                              ? _branchesList.firstWhere((b) => b.id == _selectedBranch, orElse: () => _branchesList.first).name
                              : null,
                          onTap: () => _showBranchSelectionSheet(),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildSelectionBox(
                          icon: Icons.person_outline,
                          placeholder: 'Müşteri Tipi',
                          value: _selectedCustomerType != null
                              ? _customerTypesLabels[_customerTypes.indexOf(_selectedCustomerType!)]
                              : null,
                          onTap: () => _showCustomerTypeSelectionSheet(),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // İkinci satır: Yasal Tür ve Para Birimi
                  Row(
                    children: [
                      Expanded(
                        child: _buildSelectionBox(
                          icon: Icons.business_outlined,
                          placeholder: 'Yasal Tür',
                          value: _selectedLegalType != null
                              ? _legalTypesLabels[_legalTypes.indexOf(_selectedLegalType!)]
                              : null,
                          onTap: () => _showLegalTypeSelectionSheet(),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildSelectionBox(
                          icon: Icons.currency_exchange_outlined,
                          placeholder: 'Kur Tercihi',
                          value: _selectedCurrencyPreference != null
                              ? _currencyPreferencesLabels[_currencyPreferences.indexOf(_selectedCurrencyPreference!)]
                              : null,
                          onTap: () => _showCurrencyPreferenceSelectionSheet(),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
        
        const SizedBox(height: 16),
        
        // Bireysel müşteri için alanlar
        if (_selectedLegalType == 'individual') ...[
          // Ad ve Soyad (Yan Yana)
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  label: 'Ad *',
                  controller: _firstNameController,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildTextField(
                  label: 'Soyad *',
                  controller: _lastNameController,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // TC Kimlik Numarası
          _buildTextField(
            label: 'TC Kimlik Numarası',
            controller: _tcIdController,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(11),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Vergi Dairesi
          _buildTextField(
            label: 'Vergi Dairesi',
            controller: _taxOfficeController,
          ),
        ],
        
        // Kurumsal müşteri için alanlar
        if (_selectedLegalType == 'corporate') ...[
          // Ticari Unvan
          _buildTextField(
            label: 'Ticari Unvan *',
            controller: _tradeNameController,
          ),
          
          const SizedBox(height: 16),
          
          // Vergi Numarası
          _buildTextField(
            label: 'Vergi Numarası',
            controller: _taxNumberController,
            keyboardType: TextInputType.number,
          ),
          
          const SizedBox(height: 16),
          
          // Vergi Dairesi
          _buildTextField(
            label: 'Vergi Dairesi',
            controller: _taxOfficeController,
          ),
        ],
        
        const SizedBox(height: 16),
        
        // Açılış Bakiyesi Toggle
        _buildToggleField(
          label: 'Açılış Bakiyesi',
          value: _hasOpeningBalance,
          onChanged: (value) {
            setState(() {
              _hasOpeningBalance = value;
            });
          },
        ),
        
        // Açılış Bakiyesi Alanları (Görünürlük kontrolü)
        if (_hasOpeningBalance) ...[
          const SizedBox(height: 16),

          // Açılış Bakiyesi Tutarı ve Para Birimi
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Açılış Bakiyesi Tutarı',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: _openingBalanceAmountController,
                        keyboardType: const TextInputType.numberWithOptions(
                            decimal: true),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          focusedErrorBorder: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                          isDense: true,
                        ),
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  _buildOpeningBalanceCurrencySelector(),
                ],
              ),
            ],
          ),
        ],
        
        const SizedBox(height: 16),
        
        // Aktif ve Varsayılan Perakende Müşterisi Toggle (Tek Satırda)
        Row(
          children: [
            Expanded(
              child: _buildToggleFieldInContainer(
                label: 'Aktif',
                value: _isActive,
                onChanged: (value) {
                  setState(() {
                    _isActive = value;
                  });
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildToggleFieldInContainer(
                label: 'Varsayılan Perakende Müşterisi',
                value: _isDefaultRetailCustomer,
                onChanged: (value) {
                  setState(() {
                    _isDefaultRetailCustomer = value;
                  });
                },
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 24),
        
        // Kaydet Butonu
        SizedBox(
          width: double.infinity,
          child: GestureDetector(
            onTap: _isSaving ? null : _saveCustomer,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: const Color(0xFF2E7D32),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: _isSaving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Text(
                  'Kaydet',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
        
        // NavBar için alt boşluk
        const SizedBox(height: 50),
      ],
    );
  }

  Widget _buildContactInfoTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Geri butonu ve başlık
        Row(
          children: [
            _buildBackButton(),
            const Text(
              'İletişim Bilgileri',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        
        // E Posta
        _buildTextField(
          label: 'E Posta',
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
        ),
        
        const SizedBox(height: 16),
        
        // Telefon
        _buildTextField(
          label: 'Telefon',
          controller: _phoneController,
          keyboardType: TextInputType.phone,
        ),
        
        const SizedBox(height: 16),
        
        // Faks
        _buildTextField(
          label: 'Faks',
          controller: _faxController,
          keyboardType: TextInputType.phone,
        ),
        
        const SizedBox(height: 16),
        
        // Adres (Multi-line)
        _buildTextField(
          label: 'Adres',
          controller: _addressController,
          maxLines: 4,
        ),
        
        const SizedBox(height: 16),
        
        // Şehir ve İlçe (Yan Yana)
        Row(
          children: [
            Expanded(
              child: _buildTextField(
                label: 'Şehir',
                controller: _cityController,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildTextField(
                label: 'İlçe',
                controller: _districtController,
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 16),
        
        // Posta Kodu
        _buildTextField(
          label: 'Posta Kodu',
          controller: _postalCodeController,
          keyboardType: TextInputType.number,
        ),
        
        const SizedBox(height: 24),
        
        // Kaydet Butonu
        SizedBox(
          width: double.infinity,
          child: GestureDetector(
            onTap: _isSaving ? null : () {
              if (_validateGeneralInfo()) {
                _saveCustomer();
              } else {
                _showGeneralInfoRequiredDialog();
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: const Color(0xFF2E7D32),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: _isSaving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Text(
                  'Kaydet',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
        
        // NavBar için alt boşluk
        const SizedBox(height: 50),
      ],
    );
  }

  Widget _buildAccountsTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Geri butonu ve başlık
        Row(
          children: [
            _buildBackButton(),
            const Text(
              'Hesaplar ve Yetkiler',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        
        // Banka Hesapları Bölümü
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Banka Hesapları',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _bankAccounts.add(BankAccountData(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                    ));
                    // Yeni eklenen hesap varsayılan değil (en az bir varsayılan hesap zaten var)
                  });
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.add,
                      size: 18,
                      color: const Color(0xFF2E7D32),
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      'Hesap Ekle',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2E7D32),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        
        const SizedBox(height: 16),
        
        // Banka Hesapları Listesi
        if (_bankAccounts.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Text(
                'Henüz banka hesabı eklenmedi',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ),
          )
        else
          ...(_bankAccounts.asMap().entries.map((entry) {
            int index = entry.key;
            BankAccountData account = entry.value;
            return Padding(
              padding: EdgeInsets.only(bottom: index < _bankAccounts.length - 1 ? 16 : 0),
              child: _buildBankAccountCard(account, index + 1),
            );
          })),
        
        const SizedBox(height: 32),
        
        // Yetkili Kişiler Bölümü
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Yetkili Kişiler',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _authorizedPersons.add(AuthorizedPersonData(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                    ));
                    // Yeni eklenen kişi birincil değil (en az bir birincil kişi zaten var)
                  });
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.add,
                      size: 18,
                      color: const Color(0xFF2E7D32),
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      'Yetkili Ekle',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2E7D32),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        
        const SizedBox(height: 16),
        
        // Yetkili Kişiler Listesi
        if (_authorizedPersons.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Text(
                'Henüz yetkili kişi eklenmedi',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ),
          )
        else
          ...(_authorizedPersons.asMap().entries.map((entry) {
            int index = entry.key;
            AuthorizedPersonData person = entry.value;
            return Padding(
              padding: EdgeInsets.only(bottom: index < _authorizedPersons.length - 1 ? 16 : 0),
              child: _buildAuthorizedPersonCard(person, index + 1),
            );
          })),
        
        const SizedBox(height: 24),
        
        // Kaydet Butonu
        SizedBox(
          width: double.infinity,
          child: GestureDetector(
            onTap: _isSaving ? null : () {
              if (_validateGeneralInfo()) {
                _saveCustomer();
              } else {
                _showGeneralInfoRequiredDialog();
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: const Color(0xFF2E7D32),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: _isSaving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Text(
                  'Kaydet',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
        
        // NavBar için alt boşluk
        const SizedBox(height: 50),
      ],
    );
  }

  Widget _buildBankAccountCard(BankAccountData account, int accountNumber) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Başlık ve Kaldır Butonu
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Banka Hesabı #$accountNumber',
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _bankAccounts.removeWhere((item) => item.id == account.id);
                  });
                },
                child: const Text(
                  'Kaldır',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Banka Adı
          _buildTextFieldInCard(
            label: 'Banka Adı',
            controller: account.bankNameController,
          ),
          
          const SizedBox(height: 16),
          
          // Şube Adı
          _buildTextFieldInCard(
            label: 'Şube Adı',
            controller: account.branchNameController,
          ),
          
          const SizedBox(height: 16),
          
          // Hesap Numarası
          _buildTextFieldInCard(
            label: 'Hesap Numarası',
            controller: account.accountNumberController,
            keyboardType: TextInputType.number,
          ),
          
          const SizedBox(height: 16),
          
          // IBAN
          _buildTextFieldInCard(
            label: 'IBAN',
            controller: account.ibanController,
          ),
          
          const SizedBox(height: 16),
          
          // Para Birimi
          _buildDropdownFieldInCard(
            label: 'Para Birimi',
            value: account.selectedCurrency,
            items: _currencies,
            placeholder: 'Seçiniz',
            onChanged: (value) {
              setState(() {
                account.selectedCurrency = value;
              });
            },
          ),
          
          const SizedBox(height: 16),
          
          // Varsayılan Hesap Toggle
          _buildToggleField(
            label: 'Varsayılan Hesap',
            value: account.isDefault,
            onChanged: (value) {
              setState(() {
                if (value) {
                  // Bu hesap varsayılan yapılıyorsa, diğer tüm hesapların varsayılan durumunu kapat
                  for (var otherAccount in _bankAccounts) {
                    if (otherAccount.id != account.id) {
                      otherAccount.isDefault = false;
                    }
                  }
                  account.isDefault = true;
                } else {
                  // Eğer son kalan varsayılan hesap kapatılmaya çalışılıyorsa, izin verme
                  // En az bir hesap varsayılan olmalı
                  final defaultCount = _bankAccounts.where((a) => a.isDefault).length;
                  if (defaultCount > 1) {
                    account.isDefault = false;
                  }
                }
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAuthorizedPersonCard(AuthorizedPersonData person, int personNumber) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Başlık ve Kaldır Butonu
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Yetkili Kişi #$personNumber',
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _authorizedPersons.removeWhere((item) => item.id == person.id);
                  });
                },
                child: const Text(
                  'Kaldır',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Ad Soyad
          _buildTextFieldInCard(
            label: 'Ad Soyad',
            controller: person.fullNameController,
          ),
          
          const SizedBox(height: 16),
          
          // Pozisyon
          _buildTextFieldInCard(
            label: 'Pozisyon',
            controller: person.positionController,
          ),
          
          const SizedBox(height: 16),
          
          // Telefon
          _buildTextFieldInCard(
            label: 'Telefon',
            controller: person.phoneController,
            keyboardType: TextInputType.phone,
          ),
          
          const SizedBox(height: 16),
          
          // E-posta
          _buildTextFieldInCard(
            label: 'E-posta',
            controller: person.emailController,
            keyboardType: TextInputType.emailAddress,
          ),
          
          const SizedBox(height: 16),
          
          // Birincil Yetkinlik Toggle
          _buildToggleField(
            label: 'Birincil Yetkinlik',
            value: person.isPrimary,
            onChanged: (value) {
              setState(() {
                if (value) {
                  // Bu kişi birincil yapılıyorsa, diğer tüm kişilerin birincil durumunu kapat
                  for (var otherPerson in _authorizedPersons) {
                    if (otherPerson.id != person.id) {
                      otherPerson.isPrimary = false;
                    }
                  }
                  person.isPrimary = true;
                } else {
                  // Eğer son kalan birincil kişi kapatılmaya çalışılıyorsa, izin verme
                  // En az bir kişi birincil olmalı
                  final primaryCount = _authorizedPersons.where((p) => p.isPrimary).length;
                  if (primaryCount > 1) {
                    person.isPrimary = false;
                  }
                }
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTextFieldInCard({
    required String label,
    required TextEditingController controller,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Inter',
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
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            decoration: const InputDecoration(
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              focusedErrorBorder: InputBorder.none,
              contentPadding: EdgeInsets.zero,
              isDense: true,
            ),
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownFieldInCard({
    required String label,
    required String? value,
    required List<String> items,
    required String placeholder,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Inter',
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
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            underline: const SizedBox(),
            icon: Icon(Icons.keyboard_arrow_down, size: 20, color: Colors.grey[600]),
            hint: Text(
              placeholder,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            items: items.map((item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                  ),
                ),
              );
            }).toList(),
            onChanged: onChanged,
            isDense: true,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInvoiceSettingsTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Geri butonu ve başlık
        Row(
          children: [
            _buildBackButton(),
            const Text(
              'Fatura Ayarları',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        
        // Varsayılan Vade Günü
        _buildTextField(
          label: 'Varsayılan Vade Günü',
          controller: _defaultDueDateController,
          keyboardType: TextInputType.number,
        ),
        
        const SizedBox(height: 16),
        
        // Kritik Bakiye Eşiği
        _buildTextField(
          label: 'Kritik Bakiye Eşiği',
          controller: _criticalBalanceThresholdController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
        ),
        
        const SizedBox(height: 16),
        
        // Kritik Bakiyede Bildirim Gönder Toggle
        _buildToggleField(
          label: 'Kritik Bakiyede Bildirim Gönder',
          value: _sendNotificationOnCriticalBalance,
          onChanged: (value) {
            setState(() {
              _sendNotificationOnCriticalBalance = value;
            });
          },
        ),
        
        const SizedBox(height: 24),
        
        // Kaydet Butonu
        SizedBox(
          width: double.infinity,
          child: GestureDetector(
            onTap: _isSaving ? null : () {
              if (_validateGeneralInfo()) {
                _saveCustomer();
              } else {
                _showGeneralInfoRequiredDialog();
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: const Color(0xFF2E7D32),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: _isSaving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Text(
                  'Kaydet',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
        
        // NavBar için alt boşluk
        const SizedBox(height: 50),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String? value,
    required List<String> items,
    required String placeholder,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Inter',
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
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            underline: const SizedBox(),
            icon: Icon(Icons.keyboard_arrow_down, size: 20, color: Colors.grey[600]),
            hint: Text(
              placeholder,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            items: items.map((item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                  ),
                ),
              );
            }).toList(),
            onChanged: onChanged,
            isDense: true,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    TextInputType? keyboardType,
    int maxLines = 1,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Inter',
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
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            maxLines: maxLines,
            inputFormatters: inputFormatters,
            decoration: const InputDecoration(
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              focusedErrorBorder: InputBorder.none,
              contentPadding: EdgeInsets.zero,
              isDense: true,
            ),
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildToggleField({
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: const Color(0xFF2E7D32),
        ),
      ],
    );
  }

  Widget _buildToggleFieldInContainer({
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              label,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFF2E7D32),
          ),
        ],
      ),
    );
  }
}

// MOCK DATA - Banka Hesabı Veri Modeli
class BankAccountData {
  final String id;
  final TextEditingController bankNameController = TextEditingController();
  final TextEditingController branchNameController = TextEditingController();
  final TextEditingController accountNumberController = TextEditingController();
  final TextEditingController ibanController = TextEditingController();
  String? selectedCurrency;
  bool isDefault = false;

  BankAccountData({required this.id});

  void dispose() {
    bankNameController.dispose();
    branchNameController.dispose();
    accountNumberController.dispose();
    ibanController.dispose();
  }
}

// MOCK DATA - Yetkili Kişi Veri Modeli
class AuthorizedPersonData {
  final String id;
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController positionController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  bool isPrimary = false;

  AuthorizedPersonData({required this.id});

  void dispose() {
    fullNameController.dispose();
    positionController.dispose();
    phoneController.dispose();
    emailController.dispose();
  }
}

