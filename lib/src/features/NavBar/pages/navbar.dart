import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../List/presentation/notifications/selection_mode_notification.dart';
import 'sidebar.dart';
import 'package:synclist/src/config/theme/colors.dart';
import '../../../core/services/token_refresh_manager.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key, required this.location, required this.child});
  final String location;
  final Widget child;

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> with SingleTickerProviderStateMixin {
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

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _updateIndexBasedOnLocation();
    
    // Token refresh manager'ı başlat
    TokenRefreshManager.instance.initialize();
    TokenRefreshManager.instance.startPeriodicRefresh();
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
    // Önce location'a göre kontrol et
    switch (widget.location) {
      case '/':
        return 'Ana Sayfa';
      case '/fast-sale':
        return 'Hızlı Satış';
      case '/new-invoice':
        return 'Fatura Oluştur';
      case '/accounting-report':
        return 'Muhasebe Raporu';
      case '/daily-report':
        return 'Gün Sonu Raporu';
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
      case '/edit-customer':
        return 'Müşteri Düzenle';
      case '/products':
        return 'Tüm Ürünler';
      case '/settings':
        return 'Ayarlar';
      case '/profile':
        return 'Profile';
      case '/qr-login':
        return 'QR Login';
      case '/cart':
        return 'Sepet';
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
        if (widget.location.startsWith('/edit-customer/')) {
          return 'Müşteri Düzenle';
        }
        if (widget.location.startsWith('/retail-sale-detail/')) {
          return 'Satış Detayları';
        }
        if (widget.location.startsWith('/financial-transaction-detail/')) {
          return 'Hareket Bilgileri';
        }
        if (widget.location == '/retail-sales-list') {
          return 'Satışlar';
        }
        if (widget.location.startsWith('/invoice-detail/')) {
          return 'Fatura Detayı';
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
        // Son çare olarak _currentIndex kullan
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
              ? AppColors.primary.withOpacity(0.15)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(isSelected && !isCenter ? 40 : (isCenter ? 20 : 20)),
          border: isSelected && !isCenter
              ? Border.all(
                  color: AppColors.primary.withOpacity(0.4),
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
                      ? AppColors.primary
                      : Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.primary,
                    width: 2.5,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.4),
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
                    ? (isSelected ? Colors.white : AppColors.primary)
                    : (isSelected ? AppColors.primary : Colors.grey),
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
    // Not: TokenRefreshManager singleton olduğu için dispose etmiyoruz,
    // sadece NavBar dispose olduğunda timer zaten WidgetsBindingObserver ile yönetiliyor
    super.dispose();
  }

  Widget _buildTopBarGradient() {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white,
            Colors.white.withOpacity(0.98),
            Colors.white.withOpacity(0.95),
            Colors.white.withOpacity(0.88),
            Colors.white.withOpacity(0.75),
            Colors.white.withOpacity(0.55),
            Colors.white.withOpacity(0.30),
            Colors.white.withOpacity(0.12),
            Colors.white.withOpacity(0.03),
            Colors.transparent,
          ],
          stops: const [0.0, 0.1, 0.2, 0.35, 0.50, 0.65, 0.78, 0.88, 0.95, 1.0],
        ),
      ),
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            color: Colors.transparent,
          ),
        ),
      ),
    );
  }

  Widget _buildTopBarIcons() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Sol: Menü ikonu
            IconButton(
              icon: SvgPicture.asset(
                'assets/icons/menu.svg',
                width: 24,
                height: 12,
                colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
              ),
              onPressed: _toggleSidebar,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
            // Orta: Sayfa adı
            Text(
              _getPageTitle(),
              style: const TextStyle(
                fontFamily: 'Plus Jakarta Sans',
                height: 1.2,
                letterSpacing: 0.2,
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            // Sağ: Bildirim ikonu
            IconButton(
              icon: SvgPicture.asset(
                'assets/icons/bell (2).svg',
                width: 20,
                height: 20,
                colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
              ),
              onPressed: () {
                // TODO: Bildirimler sayfasına yönlendir
              },
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      extendBody: true,
      body: Stack(
        children: [
          // Ana içerik - scroll edilebilir içerik navbar'ın arkasından geçer
          NotificationListener<SelectionModeNotification>(
            onNotification: (notification) {
              _updateSelectionMode(notification.isSelectionMode);
              return true;
            },
            child: Padding(
              padding: const EdgeInsets.only(top: 50),
              child: widget.child,
            ),
          ),
          // Üst bar gradient arka plan
          Positioned(
            height: 70,
            top: 0,
            left: 0,
            right: 0,
            child: _buildTopBarGradient(),
          ),
          // Üst bar ikonlar (ayrı positioning)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: _buildTopBarIcons(),
          ),
          // Alt navbar - Stack içinde, içerik arkasından geçer
          if (!_isSelectionMode && !_isSidebarOpen)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: _buildBottomNavBar(),
            ),
          // Sidebar overlay (blur efekti) - Stack içinde direkt Positioned kullan
          if (_isSidebarOpen)
            Positioned.fill(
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
            ),
          // Sidebar
          Sidebar(
            isOpen: _isSidebarOpen,
            onToggle: _toggleSidebar,
          ),
        ],
      ),
    );
  }
}
