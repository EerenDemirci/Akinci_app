import 'dart:io';
import 'package:flutter/material.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart' as qr_scanner;
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart' show openAppSettings;
import 'package:synclist/src/constant/image_picker_utils.dart';

class BarcodeScannerPage extends StatefulWidget {
  const BarcodeScannerPage({super.key});

  @override
  State<BarcodeScannerPage> createState() => _BarcodeScannerPageState();
}

class _BarcodeScannerPageState extends State<BarcodeScannerPage> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  qr_scanner.QRViewController? controller;
  bool _isProcessing = false;
  bool _hasError = false;
  String? _errorMessage;

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  void _onQRViewCreated(qr_scanner.QRViewController controller) {
    this.controller = controller;
    
    // QRView'in kendi izin kontrolünü dinle
    controller.scannedDataStream.listen((scanData) {
      if (_isProcessing) return;
      
      final barcodeValue = scanData.code;
      if (barcodeValue == null || barcodeValue.isEmpty) return;

      setState(() {
        _isProcessing = true;
      });

      // Barkod bulundu, kamerayı durdur ve geri dön
      controller.pauseCamera();
      
      if (mounted) {
        context.pop(barcodeValue);
      }
    }, onError: (error) {
      // İzin hatası veya başka bir hata
      setState(() {
        _hasError = true;
        _errorMessage = error.toString();
      });
    });
  }

  Future<void> _pickImageFromGallery() async {
    if (_isProcessing) {
      print('[BARKOD] ⚠️ Zaten işlem devam ediyor, yeni istek reddedildi');
      return;
    }

    print('[BARKOD] 📸 Galeriden görsel seçme başlatılıyor...');
    
    try {
      setState(() {
        _isProcessing = true;
      });

      // Galeriden görsel seç
      print('[BARKOD] 🔄 ImagePickerUtils.pickImageFromGallery çağrılıyor...');
      final File? imageFile = await ImagePickerUtils.pickImageFromGallery(
        imageQuality: 80,
        context: context,
      );

      print('[BARKOD] 📥 Görsel seçildi: ${imageFile != null ? imageFile.path : "null"}');

      if (imageFile == null) {
        print('[BARKOD] ❌ Görsel seçilmedi (null)');
        if (mounted) {
          setState(() {
            _isProcessing = false;
          });
          _showError('Görsel seçilmedi');
        }
        return;
      }

      if (!mounted) {
        print('[BARKOD] ❌ Widget mounted değil');
        setState(() {
          _isProcessing = false;
        });
        return;
      }

      // Görsel dosyasının var olup olmadığını kontrol et
      if (!await imageFile.exists()) {
        print('[BARKOD] ❌ Görsel dosyası bulunamadı: ${imageFile.path}');
        if (mounted) {
          setState(() {
            _isProcessing = false;
          });
          _showError('Görsel dosyası bulunamadı');
        }
        return;
      }

      print('[BARKOD] ✅ Görsel dosyası mevcut, barkod okuma başlatılıyor...');
      // Görselden barkod oku
      await _scanBarcodeFromImage(imageFile);
    } catch (e, stackTrace) {
      print('[BARKOD] ❌ Görsel seçme hatası: $e');
      print('[BARKOD] ❌ Stack trace: $stackTrace');
      if (mounted) {
        setState(() {
          _isProcessing = false;
        });
        _showError('Görsel seçilirken bir hata oluştu: ${e.toString()}');
      }
    }
  }

  Future<void> _scanBarcodeFromImage(File imageFile) async {
    try {
      print('[BARKOD] 🔍 Barkod okuma başlatılıyor...');
      print('[BARKOD] 📁 Görsel yolu: ${imageFile.path}');

      // Görselden barkod okuma - şimdilik desteklenmiyor
      // QR code scanner paketi sadece kamera akışından okuma yapıyor
      print('[BARKOD] ⚠️ Görselden barkod okuma özelliği henüz desteklenmiyor');
      if (mounted) {
        setState(() {
          _isProcessing = false;
        });
        _showError('Görselden barkod okuma özelliği henüz desteklenmiyor. Lütfen kameradan okutun.');
      }
    } catch (e, stackTrace) {
      print('[BARKOD] ❌ Barkod okuma hatası: $e');
      print('[BARKOD] ❌ Stack trace: $stackTrace');
      if (mounted) {
        setState(() {
          _isProcessing = false;
        });
        _showError('Barkod okunurken bir hata oluştu: ${e.toString()}');
      }
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    try {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.orange,
          duration: const Duration(seconds: 3),
        ),
      );
    } catch (e) {
      print('[BARKOD] ⚠️ ScaffoldMessenger hatası: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    // Hata durumu
    if (_hasError) {
      return Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          title: const Text('Barkod Okut'),
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          leading: IconButton(
            icon: const Icon(Icons.close),
            onPressed: () {
              if (mounted) {
                context.pop();
              }
            },
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.photo_library),
              onPressed: _isProcessing ? null : _pickImageFromGallery,
              tooltip: 'Galeriden görsel seç',
            ),
          ],
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.camera_alt_outlined,
                  size: 64,
                  color: Colors.white,
                ),
                const SizedBox(height: 24),
                const Text(
                  'Kamera İzni Gerekli',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  _errorMessage ?? 'Barkod okutmak için kamera iznine ihtiyacımız var. Lütfen ayarlardan kamera iznini açın.',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () async {
                    await openAppSettings();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E7D32),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                  ),
                  child: const Text('Ayarlara Git'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Barkod Okut'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            if (mounted) {
              context.pop();
            }
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.photo_library),
            onPressed: _isProcessing ? null : _pickImageFromGallery,
            tooltip: 'Galeriden görsel seç',
          ),
        ],
      ),
      body: Stack(
        children: [
          // QR Code Scanner
          qr_scanner.QRView(
            key: qrKey,
            onQRViewCreated: _onQRViewCreated,
            overlay: qr_scanner.QrScannerOverlayShape(
              borderColor: const Color(0xFF2E7D32),
              borderRadius: 10,
              borderLength: 30,
              borderWidth: 4,
              cutOutSize: 250,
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
                    'Barkodu kameraya hizalayın',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _isProcessing ? 'İşleniyor...' : 'Barkod otomatik olarak okunacaktır',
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
}
