import 'package:flutter/material.dart';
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
                    const SizedBox(height: 24),
                    // Menu Items
                    _buildMenuItem(Icons.dashboard, 'DASHBOARD', isExpandable: false),
                    const SizedBox(height: 8),
                    _buildExpandableMenuItem(Icons.receipt, 'FATURALAR', [
                      'Tüm Faturalar',
                      'Taslaklar',
                      'Ödenmiş Faturalar',
                      'Ödenmemiş Faturalar',
                      'Vadesi Geçmiş Faturalar',
                    ]),
                    const SizedBox(height: 8),
                    _buildExpandableMenuItem(Icons.people, 'MÜŞTERİLER', [
                      'Tüm Müşteriler',
                      'Yeni Müşteri Ekle',
                    ]),
                    const SizedBox(height: 8),
                    _buildExpandableMenuItem(Icons.inventory_2, 'ÜRÜNLER', [
                      'Tüm Ürünler',
                      'Yeni Ürün Ekle',
                    ]),
                    const SizedBox(height: 8),
                    _buildExpandableMenuItem(Icons.bar_chart, 'RAPORLAR', [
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
          const Text(
            'MENÜ',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
              letterSpacing: 0.5,
            ),
          ),
          // Sağ butonlar
          Row(
            children: [
              // Ayarlar İkonu
              GestureDetector(
                onTap: () {
                  // TODO: Ayarlar sayfasına yönlendir
                },
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.settings,
                    color: Colors.black87,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Kapatma İkonu
              GestureDetector(
                onTap: widget.onToggle,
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
                  child: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size: 20,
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
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey[300]!,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Başlık
          Row(
            children: [
              Icon(
                Icons.store,
                color: const Color(0xFF2E7D32),
                size: 20,
              ),
              const SizedBox(width: 8),
              const Text(
                'Şube Seçimi',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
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
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: Colors.grey[300]!,
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.store_outlined,
                    color: const Color(0xFF2E7D32),
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _selectedBranch,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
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
    );
  }

  // Normal Menu Item (DASHBOARD)
  Widget _buildMenuItem(IconData icon, String title, {bool isExpandable = false}) {
    return GestureDetector(
      onTap: () {
        if (title == 'DASHBOARD') {
          context.go('/');
          widget.onToggle();
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.grey[200]!,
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
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: Colors.black87,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            // Başlık
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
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

  // Expandable Menu Item
  Widget _buildExpandableMenuItem(IconData icon, String title, List<String> subItems) {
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
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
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
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: isExpanded
                        ? const Color(0xFF2E7D32)
                        : Colors.grey[100],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    icon,
                    color: isExpanded ? Colors.white : Colors.black87,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                // Başlık
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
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
          child: isExpanded
              ? Column(
                  children: [
                    const SizedBox(height: 8),
                    ...subItems.map((subItem) => Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: GestureDetector(
                            onTap: () {
                              // TODO: Route yönlendirmeleri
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
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )),
                  ],
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}

