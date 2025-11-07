import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
// GEÇİCİ: Yorum satırına alındı - Eski haline döndürürken gerekli olacak
// import 'package:package_info_plus/package_info_plus.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
// GEÇİCİ: Yorum satırına alındı - Eski haline döndürürken gerekli olacak
// import 'package:synclist/src/core/helpers/device_info_helper.dart';
import 'package:synclist/src/features/QrLogin/data/repositories/qr_login_repository.dart';
import 'package:synclist/src/features/QrLogin/presentation/widgets/qr_login_success_page.dart';

class QrLoginPage extends StatefulWidget {
  const QrLoginPage({super.key});

  @override
  State<QrLoginPage> createState() => _QrLoginPageState();
}

class _QrLoginPageState extends State<QrLoginPage> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  QRViewController? controller;
  bool _isProcessing = false;
  bool _hasError = false;
  String? _errorMessage;
  bool _isVerifying = false;
  bool _isVerified = false;
  String? _scannedToken;
  // GEÇİCİ: Kullanılmıyor ama eski haline döndürürken gerekli olacak
  // ignore: unused_field
  Map<String, dynamic>? _webDeviceInfo;
  final QrLoginRepository _repository = QrLoginRepository();

  @override
  void dispose() {
    // Önce kamerayı durdur, sonra dispose et
    controller?.pauseCamera();
    controller?.dispose();
    controller = null;
    super.dispose();
  }

  void _onQRViewCreated(QRViewController controller) {
    this.controller = controller;

    controller.scannedDataStream.listen((scanData) {
      if (_isProcessing || _isVerifying) return;

      final qrValue = scanData.code;
      if (qrValue == null || qrValue.isEmpty) return;

      setState(() {
        _isProcessing = true;
        _scannedToken = qrValue;
      });

      controller.pauseCamera();
      
      // GEÇİCİ: Direkt approve yapılıyor (verify adımı atlanıyor)
      // Eski hali: _verifyToken(qrValue);
      _approveLogin();
    }, onError: (error) {
      setState(() {
        _hasError = true;
        _errorMessage = error.toString();
      });
    });
  }

  // GEÇİCİ OLARAK YORUM SATIRINA ALINDI - Verify adımı atlanıyor, direkt approve yapılıyor
  // Eski haline geri döndürmek için yorumları kaldırın
  /*
  Future<void> _verifyToken(String token) async {
    setState(() {
      _isVerifying = true;
    });

    try {
      final deviceInfoHelper = DeviceInfoHelper();
      await deviceInfoHelper.init();
      final deviceName = deviceInfoHelper.getDeviceName();
      final os = deviceInfoHelper.getSystemName();
      
      final packageInfo = await PackageInfo.fromPlatform();
      final appVersion = packageInfo.version;

      final result = await _repository.verifyQrLoginToken(
        token: token,
        deviceName: deviceName,
        os: os,
        appVersion: appVersion,
      );

      print('QR Login Verify Result: $result');
      
      if (mounted) {
        if (result != null) {
          // API response formatını kontrol et
          // Response formatı: {success: true, data: {...}} veya {success: true, message: "...", data: {...}}
          final success = result['success'] == true || result['success'] == 'true';
          final data = result['data'] ?? result;
          
          print('QR Login Verify Success: $success');
          print('QR Login Verify Data: $data');
          
          if (success) {
            setState(() {
              _isVerified = true;
              _isProcessing = false;
              _isVerifying = false;
              _webDeviceInfo = data is Map<String, dynamic> 
                  ? data 
                  : {'device_name': data?.toString() ?? 'Web Cihaz'};
            });
          } else {
            setState(() {
              _isProcessing = false;
              _isVerifying = false;
              _hasError = true;
              _errorMessage = result['message'] ?? 'Token doğrulanamadı';
            });
          }
        } else {
          setState(() {
            _isProcessing = false;
            _isVerifying = false;
            _hasError = true;
            _errorMessage = 'Token doğrulanamadı';
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isProcessing = false;
          _isVerifying = false;
          _hasError = true;
          _errorMessage = 'Token doğrulanırken hata oluştu: $e';
        });
      }
    }
  }
  */

  Future<void> _approveLogin() async {
    if (_scannedToken == null) return;

    setState(() {
      _isProcessing = true;
    });

    try {
      final result = await _repository.approveQrLogin(token: _scannedToken!);
      
      if (mounted) {
        if (result != null) {
          final success = result['success'] == true || result['success'] == 'true';
          
          if (success) {
            // Kamerayı durdur ve dispose et
            try {
              await controller?.pauseCamera();
            } catch (e) {
              print('Kamera kapatma hatası (göz ardı ediliyor): $e');
            }
            controller?.dispose();
            controller = null;
            
            // Başarı sayfasını göster
            if (mounted) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => QrLoginSuccessPage(
                    onComplete: () {
                      // Başarı sayfasını kapat
                      if (Navigator.canPop(context)) {
                        Navigator.of(context).pop();
                      }
                      // QR login sayfasını da kapat ve ana sayfaya yönlendir
                      Future.delayed(const Duration(milliseconds: 100), () {
                        if (mounted) {
                          // Tüm sayfaları kapat ve ana sayfaya yönlendir
                          context.go('/');
                        }
                      });
                    },
                  ),
                ),
              );
            }
          } else {
            final errorMessage = result['message'] ?? 'Giriş onaylanırken hata oluştu';
            setState(() {
              _isProcessing = false;
            });
            // Hata durumunda kamerayı tekrar başlat
            controller?.resumeCamera();
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(errorMessage),
                  backgroundColor: Colors.red,
                ),
              );
            }
          }
        } else {
          setState(() {
            _isProcessing = false;
          });
          // Hata durumunda kamerayı tekrar başlat
          controller?.resumeCamera();
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Giriş onaylanırken hata oluştu'),
                backgroundColor: Colors.red,
              ),
            );
          }
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isProcessing = false;
        });
        // Hata durumunda kamerayı tekrar başlat
        controller?.resumeCamera();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Hata: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  // GEÇİCİ: Kullanılmıyor ama eski haline döndürürken gerekli olacak
  // ignore: unused_element
  Future<void> _rejectLogin() async {
    if (_scannedToken == null) return;

    setState(() {
      _isProcessing = true;
    });

    try {
      final result = await _repository.rejectQrLogin(token: _scannedToken!);
      
      if (mounted) {
        if (result != null) {
          final success = result['success'] == true || result['success'] == 'true';
          
          if (success) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Giriş reddedildi'),
                backgroundColor: Colors.orange,
              ),
            );
            context.pop();
          } else {
            final errorMessage = result['message'] ?? 'Giriş reddedilirken hata oluştu';
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(errorMessage),
                backgroundColor: Colors.red,
              ),
            );
          }
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Giriş reddedilirken hata oluştu'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Hata: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isProcessing = false;
        });
      }
    }
  }

  void _resetScanner() {
    setState(() {
      _isProcessing = false;
      _isVerifying = false;
      _isVerified = false;
      _scannedToken = null;
      _webDeviceInfo = null;
      _hasError = false;
      _errorMessage = null;
    });
    controller?.resumeCamera();
  }

  @override
  Widget build(BuildContext context) {
    // Hata durumu
    if (_hasError && !_isVerified) {
      return Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          title: const Text('QR Login'),
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          leading: IconButton(
            icon: const Icon(Icons.close),
            onPressed: () async {
              // Önce kamerayı düzgün kapat
              try {
                await controller?.pauseCamera();
              } catch (e) {
                print('Kamera kapatma hatası (göz ardı ediliyor): $e');
              }
              
              // Controller'ı temizle
              controller?.dispose();
              controller = null;
              
              // Navigate et
              if (mounted) {
                context.go('/');
              }
            },
          ),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 64,
                  color: Colors.red,
                ),
                const SizedBox(height: 24),
                const Text(
                  'Hata',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  _errorMessage ?? 'Bir hata oluştu',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: _resetScanner,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E7D32),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                  ),
                  child: const Text('Tekrar Dene'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // GEÇİCİ OLARAK YORUM SATIRINA ALINDI - Verify ekranı atlanıyor, direkt approve yapılıyor
    // Eski haline geri döndürmek için yorumları kaldırın
    /*
    // Token doğrulandı - Onay/Red ekranı
    if (_isVerified && _webDeviceInfo != null) {
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text('QR Login'),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.close),
            onPressed: () async {
              // Önce kamerayı düzgün kapat
              try {
                await controller?.pauseCamera();
              } catch (e) {
                print('Kamera kapatma hatası (göz ardı ediliyor): $e');
              }
              
              // Controller'ı temizle
              controller?.dispose();
              controller = null;
              
              // Navigate et
              if (mounted) {
                context.go('/');
              }
            },
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // QR Kod Okundu İkonu
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D32).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle,
                  size: 60,
                  color: Color(0xFF2E7D32),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'QR Kod Okundu!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 32),
              // Web Cihaz Bilgileri
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Colors.grey[200]!,
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Web Cihaz Bilgileri',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildInfoRow(
                      'Tarayıcı',
                      _webDeviceInfo!['browser'] ?? _webDeviceInfo!['device_name'] ?? 'Bilinmiyor',
                      Icons.computer,
                    ),
                    const SizedBox(height: 12),
                    _buildInfoRow(
                      'IP Adresi',
                      _webDeviceInfo!['ip'] ?? 'Bilinmiyor',
                      Icons.language,
                    ),
                    const SizedBox(height: 12),
                    _buildInfoRow(
                      'Tarih',
                      _webDeviceInfo!['time'] ?? DateTime.now().toString().split(' ')[0],
                      Icons.calendar_today,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              // Onay/Red Butonları
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _isProcessing ? null : _rejectLogin,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: const BorderSide(
                          color: Colors.red,
                          width: 2,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Reddet',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _isProcessing ? null : _approveLogin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2E7D32),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: _isProcessing
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                              ),
                            )
                          : const Text(
                              'Onayla',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    }
    */

    // QR Scanner ekranı
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('QR Login'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () async {
            // Önce kamerayı düzgün kapat
            try {
              await controller?.pauseCamera();
            } catch (e) {
              // Kamerayı kapatırken hata oluşursa devam et
              print('Kamera kapatma hatası (göz ardı ediliyor): $e');
            }
            
            // Controller'ı temizle
            controller?.dispose();
            controller = null;
            
            // Navigate et
            if (mounted) {
              context.go('/');
            }
          },
        ),
      ),
      body: Stack(
        children: [
          // QR Code Scanner
          QRView(
            key: qrKey,
            onQRViewCreated: _onQRViewCreated,
            overlay: QrScannerOverlayShape(
              borderColor: const Color(0xFF2E7D32),
              borderRadius: 10,
              borderLength: 30,
              borderWidth: 4,
              cutOutSize: 250,
            ),
          ),
          // GEÇİCİ OLARAK YORUM SATIRINA ALINDI - Verify loading ekranı atlanıyor
          // Eski haline geri döndürmek için yorumları kaldırın
          /*
          // Loading overlay
          if (_isVerifying)
            Container(
              color: Colors.black.withOpacity(0.7),
              child: const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Color(0xFF2E7D32),
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Token doğrulanıyor...',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          */
          // GEÇİCİ: Approve işlemi için loading overlay
          if (_isProcessing)
            Container(
              color: Colors.black.withOpacity(0.7),
              child: const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Color(0xFF2E7D32),
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Giriş onaylanıyor...',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          // Alt bilgi
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.7),
                  ],
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Web\'deki QR kodu tarayın',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _isProcessing
                        ? 'Giriş onaylanıyor...'
                        : 'QR kod otomatik olarak okunacaktır',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // GEÇİCİ: Kullanılmıyor ama eski haline döndürürken gerekli olacak
  // ignore: unused_element
  Widget _buildInfoRow(String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: const Color(0xFF2E7D32),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

