import 'dart:ui';
import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../List/presentation/notifications/selection_mode_notification.dart';
import 'sidebar.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key, required this.location, required this.child});
  final String location;
  final Widget child;

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> with SingleTickerProviderStateMixin {
  static const Color _selectedNavColor = Color(0xFF2E7D32);
  static const Color _unselectedNavColor = Colors.grey;
  int _currentIndex = 0;
  bool _isSelectionMode = false;
  bool _isSidebarOpen = false;
  late AnimationController _scaleController;

  final List<String> _labels = const [
    'Ana Sayfa',
    'Hızlı Satış',
    'Fatura Oluştur',
    'Muhasebe Raporu',
    'Gün Sonu Raporu',
  ];

  List<AdaptiveNavigationDestination> get _navigationDestinations => const [
        AdaptiveNavigationDestination(
          icon: 'house',
          selectedIcon: 'house.fill',
          label: '',
        ),
        AdaptiveNavigationDestination(
          icon: 'cart',
          selectedIcon: 'cart.fill',
          label: '',
        ),
        AdaptiveNavigationDestination(
          icon: 'doc.text',
          selectedIcon: 'doc.text.fill',
          label: '',
        ),
        AdaptiveNavigationDestination(
          icon: 'chart.bar',
          selectedIcon: 'chart.bar.fill',
          label: '',
        ),
        AdaptiveNavigationDestination(
          icon: 'chart.pie',
          selectedIcon: 'chart.pie.fill',
          label: '',
        ),
      ];

  Widget _buildMenuButton(BuildContext context) {
    if (PlatformInfo.isIOS) {
      return IconButton(
        icon: const Icon(
          CupertinoIcons.line_horizontal_3,
          color: Colors.black87,
        ),
        onPressed: _toggleSidebar,
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(),
      );
    }

    return IconButton(
      icon: SvgPicture.asset(
        'assets/icons/menu.svg',
        width: 24,
        height: 12,
        colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
      ),
      onPressed: _toggleSidebar,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(),
    );
  }

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _updateIndexBasedOnLocation();
  }

  @override
  void didUpdateWidget(Navbar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.location != widget.location) {
      _updateIndexBasedOnLocation();
    }
  }

  void _updateIndexBasedOnLocation() {
    setState(() {
      switch (widget.location) {
        case '/':
          _currentIndex = 0; // Ana Sayfa
          break;
        case '/fast-sale':
          _currentIndex = 1; // Hızlı Satış
          break;
        case '/new-invoice':
          _currentIndex = 2; // Fatura Oluştur
          break;
        case '/accounting-report':
          _currentIndex = 3; // Muhasebe Raporu
          break;
        case '/daily-report':
          _currentIndex = 4; // Gün Sonu Raporu
          break;
        default:
          // Sidebar'dan gidilen sayfalar için -1 (hiçbir ikon seçili olmasın)
          _currentIndex = -1;
          break;
      }
    });
  }

  void _goOtherTab(int index) {
    if (index == _currentIndex) return;

    // Güçlü titreşim efekti
    HapticFeedback.mediumImpact();

    setState(() {
      _currentIndex = index;
    });
    _scaleController.forward().then((_) => _scaleController.reverse());

    // Route yönlendirmeleri
    String path = '/';
    switch (index) {
      case 0: // Ana Sayfa
        path = '/';
        break;
      case 1: // Hızlı Satış
        path = '/fast-sale';
        break;
      case 2: // Fatura Oluştur
        path = '/new-invoice';
        break;
      case 3: // Muhasebe Raporu
        path = '/accounting-report';
        break;
      case 4: // Gün Sonu Raporu
        path = '/daily-report';
        break;
    }

    context.replace(path);
  }

  void _updateSelectionMode(bool isSelectionMode) {
    setState(() {
      _isSelectionMode = isSelectionMode;
    });
  }

  void _toggleSidebar() {
    HapticFeedback.mediumImpact();
    
    // Sidebar açılıyorsa klavyeyi kapat
    if (!_isSidebarOpen) {
      // Klavyeyi kapat
      FocusScope.of(context).unfocus();
      // Alternatif: SystemChannels.textInput.invokeMethod('TextInput.hide');
    }
    
    setState(() {
      _isSidebarOpen = !_isSidebarOpen;
    });
  }

  String _getPageTitle() {
    // Sidebar'dan gidilen sayfalar için özel başlıklar
    switch (widget.location) {
      case '/sales-invoices':
        return 'Satış Faturaları';
      case '/purchase-invoices':
        return 'Alış Faturaları';
      case '/invoice-inbox':
        return 'Gelen Kutusu';
      case '/customers':
        return 'Tüm Müşteriler';
      case '/add-customer':
        return 'Yeni Müşteri Ekle';
      case '/products':
        return 'Tüm Ürünler';
      case '/settings':
        return 'Ayarlar';
      case '/profile':
        return 'Profile';
      case '/qr-login':
        return 'QR Login';
      default:
        // Product detail route pattern check
        if (widget.location.startsWith('/product-detail/')) {
          return 'Ürün Detayı';
        }
        if (widget.location.startsWith('/edit-product/')) {
          return 'Ürün Düzenle';
        }
        if (widget.location == '/add-product') {
          return 'Yeni Ürün Ekle';
        }
        if (widget.location.startsWith('/customer-detail/')) {
          return 'Müşteri Detayları';
        }
        if (widget.location == '/financial-reports') {
          return 'Finansal Raporlar';
        }
        if (widget.location == '/sales-reports') {
          return 'Satış Raporları';
        }
        if (widget.location == '/customer-reports') {
          return 'Müşteri Raporları';
        }
        if (_currentIndex >= 0 && _currentIndex < _labels.length) {
          return _labels[_currentIndex];
        }
        return 'Easytrade'; // Default
    }
  }

  Widget _buildNavBarItem({
    required int index,
    required String iconPath,
    required double iconWidth,
    required double iconHeight,
    bool isCenter = false,
  }) {
    final bool isSelected = _currentIndex == index && _currentIndex != -1;

    return GestureDetector(
      onTap: () => _goOtherTab(index),
      child: Container(
        padding: EdgeInsets.all(isCenter ? 10 : 8),
        decoration: BoxDecoration(
          color: isSelected && !isCenter
              ? const Color(0xFF2E7D32).withOpacity(0.15)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(isSelected && !isCenter ? 40 : (isCenter ? 20 : 20)),
          border: isSelected && !isCenter
              ? Border.all(
                  color: const Color(0xFF2E7D32).withOpacity(0.4),
                  width: 1.0,
                )
              : null,
        ),
        child: Container(
          width: isCenter ? 40 : 28,
          height: isCenter ? 40 : 28,
          decoration: isCenter
              ? BoxDecoration(
                  color: isSelected
                      ? const Color(0xFF2E7D32)
                      : Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF2E7D32),
                    width: 2.5,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: const Color(0xFF2E7D32).withOpacity(0.4),
                            blurRadius: 16.0,
                            spreadRadius: 2.0,
                          ),
                        ]
                      : null,
                )
              : const BoxDecoration(
                  color: Colors.transparent,
                  shape: BoxShape.circle,
                ),
          child: Center(
            child: SvgPicture.asset(
              iconPath,
              width: isCenter ? iconWidth : iconWidth,
              height: isCenter ? iconHeight : iconHeight,
              colorFilter: ColorFilter.mode(
                isCenter
                    ? (isSelected ? Colors.white : const Color(0xFF2E7D32))
                    : (isSelected ? const Color(0xFF2E7D32) : Colors.grey),
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      height: 70,
      margin: const EdgeInsets.only(left: 16, right: 16, top: 12, bottom: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        color: const Color.fromARGB(255, 255, 255, 255),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 30,
            offset: const Offset(0, 15),
            spreadRadius: 2,
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 8),
            spreadRadius: 0,
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
            spreadRadius: 0,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(40),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              borderRadius: BorderRadius.circular(40),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Ana Sayfa
                _buildNavBarItem(
                  index: 0,
                  iconPath: 'assets/icons/home.svg',
                  iconWidth: 23,
                  iconHeight: 23,
                ),
                // Hızlı Satış
                _buildNavBarItem(
                  index: 1,
                  iconPath: 'assets/icons/cart-shopping-fast.svg',
                  iconWidth: 23,
                  iconHeight: 23,
                ),
                // Fatura Oluştur (Orta buton - özel tasarım)
                _buildNavBarItem(
                  index: 2,
                  iconPath: 'assets/icons/memo-circle-check.svg',
                  iconWidth: 20,
                  iconHeight: 20,
                  isCenter: true,
                ),
                // Muhasebe Raporu
                _buildNavBarItem(
                  index: 3,
                  iconPath: 'assets/icons/chart-histogram.svg',
                  iconWidth: 23,
                  iconHeight: 23,
                ),
                // Gün Sonu Raporu
                _buildNavBarItem(
                  index: 4,
                  iconPath: 'assets/icons/chart-pie-alt.svg',
                  iconWidth: 23,
                  iconHeight: 23,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  Widget _buildBody() {
    // widget.child GoRouter'dan geliyor ve StatefulNavigationShell içeriyor
    // AdaptiveScaffold bunu algılayıp body'yi çoğaltmamalı
    // NotificationListener wrapper'ı StatefulNavigationShell'i gizliyor,
    // bu yüzden body'yi direkt widget.child olarak veriyoruz
    // NotificationListener'ı Stack içinde ayrı bir katman olarak ekleyeceğiz
    return widget.child;
  }

  Widget _buildSidebarOverlay() {
    // Sidebar overlay'ini ayrı bir method olarak oluşturuyoruz
    if (!_isSidebarOpen) return const SizedBox.shrink();

    return Positioned.fill(
      child: GestureDetector(
        onTap: _toggleSidebar,
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: 10 * value,
                  sigmaY: 10 * value,
                ),
                child: Container(
                  color: Colors.black.withOpacity(0.3 * value),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  AdaptiveAppBar? _buildAppBar() {
    if (_isSidebarOpen) return null;

    final bool useNativeToolbar = PlatformInfo.isIOS26OrHigher();
    final pageTitle = _getPageTitle();

    // iOS 26+ için native toolbar kullan - title tıklanabilir olacak (overlay ile)
    if (PlatformInfo.isIOS && useNativeToolbar) {
      return AdaptiveAppBar(
        title: pageTitle, // Native toolbar'da gösterilecek
        useNativeToolbar: true,
        leading: null, // Soldaki menü butonunu kaldırıyoruz
        actions: [
          AdaptiveAppBarAction(
            iosSymbol: 'bell',
            icon: Icons.notifications_none_outlined,
            onPressed: () {
              // TODO: Bildirimler sayfasına yönlendir
            },
          ),
        ],
      );
    }

    // iOS <26 için custom CupertinoNavigationBar - title tıklanabilir değil
    if (PlatformInfo.isIOS) {
      return AdaptiveAppBar(
        title: pageTitle,
        useNativeToolbar: false,
        leading: _buildMenuButton(context), // iOS <26 için solda menü butonu
        cupertinoNavigationBar: CupertinoNavigationBar(
          automaticallyImplyLeading: false,
          leading: _buildMenuButton(context),
          middle: Text(
            pageTitle,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          trailing: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () {
              // TODO: Bildirimler sayfasına yönlendir
            },
            child: const Icon(
              CupertinoIcons.bell,
              color: Colors.black87,
            ),
          ),
        ),
      );
    }

    // Android için Material AppBar - title ortada
    return AdaptiveAppBar(
      title: pageTitle,
      useNativeToolbar: false,
      leading: _buildMenuButton(context),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: _buildMenuButton(context),
        title: Text(
          pageTitle,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_outlined),
            onPressed: () {
              // TODO: Bildirimler sayfasına yönlendir
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool showBottomNavigation = !_isSelectionMode && !_isSidebarOpen;
    final int? selectedIndex = _currentIndex >= 0 ? _currentIndex : null;
    final bool useNativeToolbar = PlatformInfo.isIOS26OrHigher();
    final bool isIOS = PlatformInfo.isIOS;

    // Body'yi direkt widget.child olarak veriyoruz
    // AdaptiveScaffold bunu StatefulNavigationShell olarak algılamalı
    // NotificationListener wrapper'ı StatefulNavigationShell'i gizliyor,
    // bu yüzden kaldırdık (geçici olarak SelectionModeNotification devre dışı)
    return Stack(
      children: [
        NotificationListener<SelectionModeNotification>(
          onNotification: (notification) {
            _updateSelectionMode(notification.isSelectionMode);
            return true;
          },
          child: AdaptiveScaffold(
            appBar: _buildAppBar(),
            body: _buildBody(), // widget.child direkt veriliyor
            bottomNavigationBar: showBottomNavigation
                ? AdaptiveBottomNavigationBar(
                    items: _navigationDestinations,
                    selectedIndex: selectedIndex,
                    onTap: _goOtherTab,
                    useNativeBottomBar: false, // GoRouter ile uyumlu olması için false
                    selectedItemColor: _selectedNavColor,
                    unselectedItemColor: _unselectedNavColor,
                    bottomNavigationBar: _buildBottomNavBar(),
                  )
                : null,
          ),
        ),
        // Sidebar overlay - body'nin üstüne gelir
        _buildSidebarOverlay(),
        // iOS 26+ için title'ın üzerine tıklanabilir overlay ekle
        if (isIOS && useNativeToolbar && !_isSidebarOpen)
          Positioned(
            top: MediaQuery.of(context).padding.top,
            left: 0,
            right: 0,
            height: 44, // Toolbar yüksekliği
            child: Center(
              child: GestureDetector(
                onTap: () {
                  // Title'a tıklayınca sidebar açılır
                  HapticFeedback.mediumImpact();
                  _toggleSidebar();
                },
                child: Container(
                  width: double.infinity,
                  height: 44,
                  color: Colors.transparent, // Tıklanabilir alan
                ),
              ),
            ),
          ),
        // Sidebar en üste, tüm öğelerin üstüne gelecek
        Sidebar(
          isOpen: _isSidebarOpen,
          onToggle: _toggleSidebar,
        ),
      ],
    );
  }
}
