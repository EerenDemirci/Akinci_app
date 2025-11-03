import 'package:flutter/material.dart';

enum CustomerTabType {
  general, // Genel Bilgiler
  contact, // İletişim Bilgileri
  accounts, // Hesaplar ve Yetkiler
  invoiceSettings, // Fatura Ayarları
}

class AddCustomerPage extends StatefulWidget {
  const AddCustomerPage({super.key});

  @override
  State<AddCustomerPage> createState() => _AddCustomerPageState();
}

class _AddCustomerPageState extends State<AddCustomerPage> {
  CustomerTabType _selectedTab = CustomerTabType.general;

  // MOCK DATA - Genel Bilgiler form verileri
  String? _selectedBranch;
  String? _selectedCustomerType;
  String? _selectedLegalType;
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _tcIdController = TextEditingController();
  final TextEditingController _taxOfficeController = TextEditingController();
  final TextEditingController _balanceController = TextEditingController();
  bool _hasOpeningBalance = false;
  bool _isActive = true;
  bool _isDefaultRetailCustomer = false;
  
  // MOCK DATA - Açılış Bakiyesi için dropdown'lar
  String? _selectedCurrencyPreference;
  String? _selectedCustomerGroup;
  String? _selectedSalesRepresentative;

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
  List<BankAccountData> _bankAccounts = [];
  List<AuthorizedPersonData> _authorizedPersons = [];
  
  // MOCK DATA - Para Birimleri
  final List<String> _currencies = ['Türk Lirası', 'USD', 'EUR', 'GBP'];

  // Genel Bilgiler zorunlu alan kontrolü
  bool _validateGeneralInfo() {
    if (_selectedBranch == null ||
        _selectedCustomerType == null ||
        _selectedLegalType == null ||
        _firstNameController.text.trim().isEmpty ||
        _lastNameController.text.trim().isEmpty) {
      return false;
    }
    return true;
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
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: const Text(
          'Lütfen Genel Bilgiler sekmesindeki zorunlu alanları doldurun. '
          'Diğer bilgiler opsiyoneldir.',
          style: TextStyle(
            fontSize: 14,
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
                color: Color(0xFF2E7D32),
                fontWeight: FontWeight.w600,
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
                color: Colors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // MOCK DATA - Dropdown seçenekleri
  final List<String> _branches = ['Şube 1', 'Şube 2', 'Merkez Şube', 'Depo'];
  final List<String> _customerTypes = ['Perakende', 'Toptan', 'Kurumsal'];
  final List<String> _legalTypes = ['Bireysel', 'Kurumsal'];
  final List<String> _currencyPreferences = ['TL', 'USD', 'EUR', 'GBP'];
  final List<String> _customerGroups = ['Grup 1', 'Grup 2', 'VIP', 'Standart'];
  final List<String> _salesRepresentatives = ['Temsilci 1', 'Temsilci 2', 'Temsilci 3'];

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
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _tcIdController.dispose();
    _taxOfficeController.dispose();
    _balanceController.dispose();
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
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : Colors.grey[700],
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
        const Text(
          'Temel Bilgiler',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 16),
        
        // Şube
        _buildDropdownField(
          label: 'Şube',
          value: _selectedBranch,
          items: _branches,
          placeholder: 'Seçiniz',
          onChanged: (value) {
            setState(() {
              _selectedBranch = value;
            });
          },
        ),
        
        const SizedBox(height: 16),
        
        // Müşteri Tipi
        _buildDropdownField(
          label: 'Müşteri Tipi',
          value: _selectedCustomerType,
          items: _customerTypes,
          placeholder: 'Seçiniz',
          onChanged: (value) {
            setState(() {
              _selectedCustomerType = value;
            });
          },
        ),
        
        const SizedBox(height: 16),
        
        // Yasal Tür
        _buildDropdownField(
          label: 'Yasal Tür',
          value: _selectedLegalType,
          items: _legalTypes,
          placeholder: 'Seçiniz',
          onChanged: (value) {
            setState(() {
              _selectedLegalType = value;
            });
          },
        ),
        
        const SizedBox(height: 16),
        
        // Ad ve Soyad (Yan Yana)
        Row(
          children: [
            Expanded(
              child: _buildTextField(
                label: 'Ad',
                controller: _firstNameController,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildTextField(
                label: 'Soyad',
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
        ),
        
        const SizedBox(height: 16),
        
        // Vergi Dairesi
        _buildTextField(
          label: 'Vergi Dairesi',
          controller: _taxOfficeController,
        ),
        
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
          
          // Bakiye
          _buildTextField(
            label: 'Bakiye',
            controller: _balanceController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
          ),
          
          const SizedBox(height: 16),
          
          // Para Birimi Hesaplama Tercihi
          _buildDropdownField(
            label: 'Para Birimi Hesaplama Tercihi',
            value: _selectedCurrencyPreference,
            items: _currencyPreferences,
            placeholder: 'Seçiniz',
            onChanged: (value) {
              setState(() {
                _selectedCurrencyPreference = value;
              });
            },
          ),
          
          const SizedBox(height: 16),
          
          // Müşteri Grupları
          _buildDropdownField(
            label: 'Müşteri Grupları',
            value: _selectedCustomerGroup,
            items: _customerGroups,
            placeholder: 'Seçiniz',
            onChanged: (value) {
              setState(() {
                _selectedCustomerGroup = value;
              });
            },
          ),
          
          const SizedBox(height: 16),
          
          // Satış Temsilcisi
          _buildDropdownField(
            label: 'Satış Temsilcisi',
            value: _selectedSalesRepresentative,
            items: _salesRepresentatives,
            placeholder: 'Seçiniz',
            onChanged: (value) {
              setState(() {
                _selectedSalesRepresentative = value;
              });
            },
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
            onTap: () {
              // TODO: Müşteriyi kaydet
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: const Color(0xFF2E7D32),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Center(
                child: Text(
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
      ],
    );
  }

  Widget _buildContactInfoTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'İletişim Bilgileri',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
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
            onTap: () {
              if (_validateGeneralInfo()) {
                // TODO: Müşteriyi kaydet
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
              child: const Center(
                child: Text(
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
      ],
    );
  }

  Widget _buildAccountsTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Banka Hesapları Bölümü
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Banka Hesapları',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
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
                  fontSize: 14,
                  color: Colors.grey[600],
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
                  fontSize: 14,
                  color: Colors.grey[600],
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
            onTap: () {
              if (_validateGeneralInfo()) {
                // TODO: Müşteriyi kaydet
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
              child: const Center(
                child: Text(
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
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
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
            style: const TextStyle(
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
        const Text(
          'Fatura Ayarları',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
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
            onTap: () {
              if (_validateGeneralInfo()) {
                // TODO: Müşteriyi kaydet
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
              child: const Center(
                child: Text(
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
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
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
            style: const TextStyle(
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

