import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class Sidebar extends StatefulWidget {
  final bool isOpen;
  final VoidCallback onToggle;

  const Sidebar({
    super.key,
    required this.isOpen,
    required this.onToggle,
  });

  @override
  State<Sidebar> createState() => _SidebarState();
}

class _SidebarState extends State<Sidebar> {
  bool _isFaturalarExpanded = false;
  bool _isMusterilerExpanded = false;
  bool _isUrunlerExpanded = false;
  bool _isRaporlarExpanded = false;

  // MOCK DATA - Seçili şube
  String _selectedBranch = 'Ana Şube - Merkez';

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width * 0.75;
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOutCubic,
      left: widget.isOpen ? 0 : -width,
      top: 0, // Telefonun en üstünden başlar
      bottom: 0,
      width: width,
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 20,
                offset: const Offset(2, 0),
                spreadRadius: 0,
              ),
            ],
          ),
          child: Column(
            children: [
              // Sidebar Header
              _buildSidebarHeader(),
              // Scrollable Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                    // Şube Seçimi
                    _buildBranchSelection(),
                    // Menu Items
                    _buildMenuItem('assets/icons/home.svg', 'ANA SAYFA', isExpandable: false),
                    const SizedBox(height: 6),
                    _buildExpandableMenuItem('assets/icons/receipt.svg', 'FATURALAR', [
                      'Yeni Satış Faturası',
                      'Satış Faturaları',
                      'Yeni Alış Faturası',
                      'Alış Faturaları',
                      'Gelen Kutusu',
                    ]),
                    const SizedBox(height: 6),
                    _buildExpandableMenuItem('assets/icons/users.svg', 'MÜŞTERİLER', [
                      'Tüm Müşteriler',
                      'Yeni Müşteri Ekle',
                    ]),
                    const SizedBox(height: 6),
                    _buildExpandableMenuItem('assets/icons/box-open.svg', 'ÜRÜNLER', [
                      'Tüm Ürünler',
                      'Yeni Ürün Ekle',
                    ]),
                    const SizedBox(height: 6),
                    _buildExpandableMenuItem('assets/icons/file-medical-alt.svg', 'RAPORLAR', [
                      'Finansal Raporlar',
                      'Satış Raporları',
                      'Müşteri Raporları',
                    ]),
                    const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Sidebar Header
  Widget _buildSidebarHeader() {
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        MediaQuery.of(context).padding.top + 20,
        20,
        16,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // MENÜ Başlığı
          Text(
            'MENÜ',
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
              letterSpacing: 0.0001,
            ),
          ),
          // Sağ butonlar
          Row(
            children: [
              // Hesap İkonu
              GestureDetector(
                onTap: () {
                  HapticFeedback.mediumImpact();
                  context.go('/profile');
                  widget.onToggle();
                },
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      'assets/icons/user.svg',
                      width: 18,
                      height: 18,
                      fit: BoxFit.scaleDown,
                      colorFilter: const ColorFilter.mode(Colors.black87, BlendMode.srcIn),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // QR Login İkonu
              GestureDetector(
                onTap: () {
                  HapticFeedback.mediumImpact();
                  context.go('/qr-login');
                  widget.onToggle();
                },
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      'assets/icons/qr.svg',
                      width: 19,
                      height: 19,
                      fit: BoxFit.scaleDown,
                      colorFilter: const ColorFilter.mode(Colors.black87, BlendMode.srcIn),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Kapatma İkonu
              GestureDetector(
                onTap: () {
                  HapticFeedback.mediumImpact();
                  widget.onToggle();
                },
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2E7D32),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF2E7D32).withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 2.0), // azıcık sola kaydırdık
                      child: SvgPicture.asset(
                        'assets/icons/angle-left.svg',
                        width: 18,
                        height: 18,
                        fit: BoxFit.scaleDown,
                        colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                      ),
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

  // Şube Seçimi Bölümü
  Widget _buildBranchSelection() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: const Color(0xFF2E7D32),
              width: 0.3,
            ),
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
              // Başlık
              Row(
                children: [
                  SvgPicture.asset(
                    'assets/icons/city.svg',
                    width: 18,
                    height: 18,
                    colorFilter: const ColorFilter.mode(Color(0xFF2E7D32), BlendMode.srcIn),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Şube Seçimi',
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                      letterSpacing: 0.0001,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Dropdown
              GestureDetector(
                onTap: () {
                  // TODO: Şube seçim dialogunu aç
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: const Color(0xFFD9EAD3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        'assets/icons/shop.svg',
                        width: 18,
                        height: 18,
                        colorFilter: const ColorFilter.mode(Color(0xFF2E7D32), BlendMode.srcIn),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _selectedBranch,
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.0001,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.keyboard_arrow_down,
                        color: Colors.grey[600],
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // Divider - Kart ile menü öğeleri arasında
        const Divider(
          height: 20,
          thickness: 1,
          color: Color(0xFFE0E0E0),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  // Normal Menu Item (ANA SAYFA)
  Widget _buildMenuItem(String iconPath, String title, {bool isExpandable = false}) {
    // Mevcut route'u kontrol et
    final currentRoute = GoRouterState.of(context).uri.path;
    final isSelected = title == 'ANA SAYFA' && currentRoute == '/';
    
    return GestureDetector(
      onTap: () {
        if (title == 'ANA SAYFA') {
          HapticFeedback.selectionClick();
          context.go('/');
          widget.onToggle();
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF2E7D32).withOpacity(0.1)
              : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF2E7D32).withOpacity(0.3)
                : Colors.grey[200]!,
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // İkon
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF2E7D32)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: SvgPicture.asset(
                iconPath,
                width: 18,
                height: 18,
                colorFilter: ColorFilter.mode(
                  isSelected ? Colors.white : Colors.black87,
                  BlendMode.srcIn,
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Başlık
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.0001,
                  color: isSelected
                      ? const Color(0xFF2E7D32)
                      : Colors.black87,
                ),
              ),
            ),
            // Chevron (expandable ise)
            if (isExpandable)
              Icon(
                Icons.keyboard_arrow_down,
                color: Colors.grey[600],
                size: 20,
              ),
          ],
        ),
      ),
    );
  }

  void _navigateToSubItem(String parentTitle, String subItem) {
    if (parentTitle == 'FATURALAR') {
      switch (subItem) {
        case 'Yeni Satış Faturası':
          context.go('/new-invoice');
          break;
        case 'Satış Faturaları':
          context.go('/sales-invoices');
          break;
        case 'Yeni Alış Faturası':
          context.go('/new-invoice');
          break;
        case 'Alış Faturaları':
          context.go('/purchase-invoices');
          break;
        case 'Gelen Kutusu':
          context.go('/invoice-inbox');
          break;
      }
    } else if (parentTitle == 'MÜŞTERİLER') {
      switch (subItem) {
        case 'Tüm Müşteriler':
          context.go('/customers');
          break;
        case 'Yeni Müşteri Ekle':
          context.go('/add-customer');
          break;
      }
    } else if (parentTitle == 'ÜRÜNLER') {
      switch (subItem) {
        case 'Tüm Ürünler':
          context.go('/products');
          break;
        case 'Yeni Ürün Ekle':
          context.go('/add-product');
          break;
      }
    } else if (parentTitle == 'RAPORLAR') {
      switch (subItem) {
        case 'Finansal Raporlar':
          context.go('/financial-reports');
          break;
        case 'Satış Raporları':
          context.go('/sales-reports');
          break;
        case 'Müşteri Raporları':
          context.go('/customer-reports');
          break;
      }
    }
  }

  // Expandable Menu Item
  Widget _buildExpandableMenuItem(String iconPath, String title, List<String> subItems) {
    bool isExpanded = false;
    switch (title) {
      case 'FATURALAR':
        isExpanded = _isFaturalarExpanded;
        break;
      case 'MÜŞTERİLER':
        isExpanded = _isMusterilerExpanded;
        break;
      case 'ÜRÜNLER':
        isExpanded = _isUrunlerExpanded;
        break;
      case 'RAPORLAR':
        isExpanded = _isRaporlarExpanded;
        break;
    }

    return Column(
      children: [
        GestureDetector(
          onTap: () {
            HapticFeedback.selectionClick();
            setState(() {
              switch (title) {
                case 'FATURALAR':
                  _isFaturalarExpanded = !_isFaturalarExpanded;
                  break;
                case 'MÜŞTERİLER':
                  _isMusterilerExpanded = !_isMusterilerExpanded;
                  break;
                case 'ÜRÜNLER':
                  _isUrunlerExpanded = !_isUrunlerExpanded;
                  break;
                case 'RAPORLAR':
                  _isRaporlarExpanded = !_isRaporlarExpanded;
                  break;
              }
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            decoration: BoxDecoration(
              color: isExpanded
                  ? const Color(0xFF2E7D32).withOpacity(0.1)
                  : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isExpanded
                    ? const Color(0xFF2E7D32).withOpacity(0.3)
                    : Colors.grey[200]!,
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                // İkon
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isExpanded
                        ? const Color(0xFF2E7D32)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: SvgPicture.asset(
                    iconPath,
                    width: 18,
                    height: 18,
                    colorFilter: ColorFilter.mode(
                      isExpanded ? Colors.white : Colors.black87,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // Başlık
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      letterSpacing: 0.0001,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: isExpanded
                          ? const Color(0xFF2E7D32)
                          : Colors.black87,
                    ),
                  ),
                ),
                // Chevron
                AnimatedRotation(
                  duration: const Duration(milliseconds: 300),
                  turns: isExpanded ? 0.5 : 0.0,
                  child: Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.grey[600],
                    size: 20,
                  ),
                ),
              ],
            ),
          ),
        ),
        // Sub Items
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          child: isExpanded
              ? Column(
                  children: [
                    const SizedBox(height: 8),
                    ...subItems.asMap().entries.map((entry) {
                      final index = entry.key;
                      final subItem = entry.value;
                      return TweenAnimationBuilder<double>(
                        tween: Tween<double>(begin: 0.0, end: 1.0),
                        duration: Duration(milliseconds: 200 + (index * 30)),
                        curve: Curves.easeOut,
                        builder: (context, value, child) {
                          return Opacity(
                            opacity: value,
                            child: Transform.translate(
                              offset: Offset(0, 8 * (1 - value)),
                              child: child,
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: GestureDetector(
                            onTap: () {
                              HapticFeedback.mediumImpact();
                              _navigateToSubItem(title, subItem);
                              widget.onToggle();
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: Colors.grey[200]!,
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 6,
                                    height: 6,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF2E7D32),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      subItem,
                                      style: const TextStyle(
                                        fontFamily: 'Inter',
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.arrow_forward_ios,
                                    size: 14,
                                    color: Colors.grey[400],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ],
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}

