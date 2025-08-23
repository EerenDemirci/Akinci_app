import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:synclist/src/constant/custom_toast_notification.dart';
import 'package:toastification/toastification.dart';
import '../../../../config/theme/colors.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Map<String, dynamic>> incidentReports = [
    {
      'id': '1',
      'title': 'Su Borusu Patlaması',
      'location': 'Konak, İzmir',
      'date': '15 Haziran 2023',
      'status': 'Devam Ediyor',
      'priority': 'Yüksek',
      'details': 'Ana cadde üzerinde su borusu patlaması. Acil müdahale gerekli.',
      'assignee': 'Ahmet Yılmaz',
    },
    {
      'id': '2',
      'title': 'Kaldırım Çökmesi',
      'location': 'Bornova, İzmir',
      'date': '12 Haziran 2023',
      'status': 'Tamamlandı',
      'priority': 'Orta',
      'details': 'Üniversite caddesi üzerinde kaldırım çökmesi meydana geldi.',
      'assignee': 'Mehmet Demir',
    },
    {
      'id': '3',
      'title': 'Trafik Lambası Arızası',
      'location': 'Karşıyaka, İzmir',
      'date': '14 Haziran 2023',
      'status': 'Beklemede',
      'priority': 'Orta',
      'details': 'Karşıyaka meydandaki trafik lambası arızalı durumda.',
      'assignee': 'Zeynep Kaya',
    },
    {
      'id': '4',
      'title': 'Çöp Konteyneri Hasarı',
      'location': 'Bayraklı, İzmir',
      'date': '10 Haziran 2023',
      'status': 'Tamamlandı',
      'priority': 'Düşük',
      'details': 'Yeşil Park yanındaki çöp konteyneri hasarlı ve değiştirilmesi gerekiyor.',
      'assignee': 'Ali Yıldız',
    },
    {
      'id': '5',
      'title': 'Yol Çalışması',
      'location': 'Buca, İzmir',
      'date': '16 Haziran 2023',
      'status': 'Planlandı',
      'priority': 'Yüksek',
      'details': 'Buca merkez yol genişletme çalışması.',
      'assignee': 'Mustafa Öztürk',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'İzmir Çalışıyor',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              // Refresh data
              customToastNotification(context, 'Veriler yenileniyor...', ToastificationType.success);
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              context.go('/settings');
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _buildSummaryCards(),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'İhbarlar',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Expanded(
            child: _buildIncidentList(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add new incident report
          _showAddIncidentDialog();
        },
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildSummaryCards() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildSummaryCard(
                  title: 'Aktif İhbarlar',
                  value: '24',
                  icon: Icons.warning_amber_rounded,
                  color: AppColors.info,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildSummaryCard(
                  title: 'Bugün Tamamlanan',
                  value: '8',
                  icon: Icons.check_circle_outline,
                  color: AppColors.success,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildSummaryCard(
                  title: 'Yüksek Öncelikli',
                  value: '5',
                  icon: Icons.priority_high,
                  color: AppColors.error,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildSummaryCard(
                  title: 'Bekleyen İhbarlar',
                  value: '12',
                  icon: Icons.hourglass_empty,
                  color: AppColors.warning,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              color: color,
              size: 32,
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIncidentList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      itemCount: incidentReports.length,
      itemBuilder: (context, index) {
        final incident = incidentReports[index];
        Color statusColor;

        switch (incident['status']) {
          case 'Devam Ediyor':
            statusColor = AppColors.info;
            break;
          case 'Tamamlandı':
            statusColor = AppColors.success;
            break;
          case 'Beklemede':
            statusColor = AppColors.warning;
            break;
          case 'Planlandı':
            statusColor = AppColors.purple;
            break;
          default:
            statusColor = AppColors.grey100;
        }

        return Card(
          margin: const EdgeInsets.only(bottom: 16.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.all(16.0),
            title: Row(
              children: [
                Expanded(
                  child: Text(
                    incident['title'],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8.0,
                    vertical: 4.0,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    incident['status'],
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on,
                      size: 16,
                      color: AppColors.grey100,
                    ),
                    const SizedBox(width: 4),
                    Text(incident['location']),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today,
                      size: 16,
                      color: AppColors.grey100,
                    ),
                    const SizedBox(width: 4),
                    Text(incident['date']),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.person,
                      size: 16,
                      color: AppColors.grey100,
                    ),
                    const SizedBox(width: 4),
                    Text(incident['assignee']),
                  ],
                ),
              ],
            ),
            onTap: () {
              _showIncidentDetails(incident);
            },
          ),
        );
      },
    );
  }

  void _showIncidentDetails(Map<String, dynamic> incident) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      incident['title'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildDetailItem('Konum', incident['location'], Icons.location_on),
              _buildDetailItem('Tarih', incident['date'], Icons.calendar_today),
              _buildDetailItem('Durum', incident['status'], Icons.info_outline),
              _buildDetailItem('Öncelik', incident['priority'], Icons.flag),
              _buildDetailItem('Sorumlu', incident['assignee'], Icons.person),
              const SizedBox(height: 16),
              const Text(
                'Detaylar',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 8),
              Text(incident['details']),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      // Update status logic
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.edit),
                    label: const Text('Düzenle'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      // Complete incident
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.check_circle),
                    label: const Text('Tamamlandı'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.success,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDetailItem(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(
            icon,
            size: 20,
            color: AppColors.grey100,
          ),
          const SizedBox(width: 8),
          Text(
            '$label: ',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(value),
        ],
      ),
    );
  }

  void _showAddIncidentDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Yeni İhbar Ekle'),
          content: const Text('Yeni ihbar formu burada olacak. Gerekli form alanları eklenecek.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('İptal'),
            ),
            TextButton(
              onPressed: () {
                // Save new incident
                Navigator.pop(context);
                customToastNotification(context, 'Yeni ihbar kaydedildi', ToastificationType.success);
              },
              child: const Text('Kaydet'),
            ),
          ],
        );
      },
    );
  }
}
