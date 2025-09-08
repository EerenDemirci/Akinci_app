import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:synclist/src/config/svg/svgs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../List/presentation/notifications/selection_mode_notification.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key, required this.location, required this.child});
  final String location;
  final Widget child;

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  int _currentIndex = 0;
  bool _isSelectionMode = false;

  // Keep instances of each page to avoid rebuilding them on tab changes

  @override
  void initState() {
    super.initState();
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
        case '/fast-sale':
          _currentIndex = 0;
          break;
        case '/profile':
          _currentIndex = 1;
          break;
      }
    });
  }

  void _goOtherTab(int index) {
    if (index == _currentIndex) return;

    setState(() {
      _currentIndex = index;
    });

    // Update the URL for deep linking without causing a page reload
    String path = '/fast-sale';
    switch (index) {
      case 0:
        path = '/fast-sale';
        break;
      case 1:
        path = '/retail';
        break;
      case 2:
        path = '/profile';
        break;
    }

    // Use replace instead of go to update URL without triggering a page reload
    context.replace(path);
  }

  void _updateSelectionMode(bool isSelectionMode) {
    setState(() {
      _isSelectionMode = isSelectionMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);
    return Scaffold(
      body: NotificationListener<SelectionModeNotification>(
        onNotification: (notification) {
          _updateSelectionMode(notification.isSelectionMode);
          return true;
        },
        child: widget.child,
      ),
      bottomNavigationBar: _isSelectionMode
          ? null
          : Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: ClipRRect(
                child: Stack(
                  children: [
                    BottomNavigationBar(
                      backgroundColor: theme.theme.brightness == Brightness.dark
                          ? const Color.fromRGBO(28, 28, 30, 0.72)
                          : Colors.white,
                      currentIndex: _currentIndex,
                      onTap: _goOtherTab,
                      selectedItemColor: theme.theme.brightness == Brightness.dark ? Colors.white : Colors.black,
                      unselectedItemColor: theme.theme.brightness == Brightness.dark ? Colors.grey : Colors.grey,
                      type: BottomNavigationBarType.fixed,
                      showSelectedLabels: false,
                      showUnselectedLabels: false,
                      selectedLabelStyle: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                      unselectedLabelStyle: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                      elevation: 0,
                      items: [
                        BottomNavigationBarItem(
                          icon: AssetSvg.listicon.svg(
                            // ignore: deprecated_member_use_from_same_package
                            color: theme.theme.brightness == Brightness.dark ? Colors.white : Color(0xff6B7280),
                            width: 40.r,
                            height: 40.r,
                          ),
                          // ignore: deprecated_member_use_from_same_package
                          activeIcon: AssetSvg.listicon.svg(color: theme.theme.primaryColor, width: 40.r, height: 40.r),
                          label: 'List',
                        ),
                        BottomNavigationBarItem(
                          icon: AssetSvg.retail.svg(
                            // ignore: deprecated_member_use_from_same_package
                            color: theme.theme.brightness == Brightness.dark ? Colors.white : Color(0xff6B7280),
                            width: 40.r,
                            height: 40.r,
                          ),
                          // ignore: deprecated_member_use_from_same_package
                          activeIcon: AssetSvg.retail.svg(color: theme.theme.primaryColor, width: 40.r, height: 40.r),
                          label: 'Perakende',
                        ),
                        BottomNavigationBarItem(
                          icon: AssetSvg.profile.svg(
                            // ignore: deprecated_member_use_from_same_package
                            color: theme.theme.brightness == Brightness.dark ? Colors.white : Color(0xff6B7280),
                            width: 40.r,
                            height: 40.r,
                          ),
                          // ignore: deprecated_member_use_from_same_package
                          activeIcon: AssetSvg.profile.svg(color: theme.theme.primaryColor, width: 40.r, height: 40.r),
                          label: 'Profile',
                        ),
                      ],
                    ),
                    // Top indicator line for selected item
                    Positioned(
                      top: 0,
                      left: MediaQuery.of(context).size.width / 2 * _currentIndex +
                          MediaQuery.of(context).size.width / 4 -
                          30,
                      child: Container(
                        width: 60,
                        height: 3,
                        decoration: BoxDecoration(
                          color: theme.theme.primaryColor,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
