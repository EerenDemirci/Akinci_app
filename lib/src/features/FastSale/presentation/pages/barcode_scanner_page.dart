import 'package:flutter/material.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart' as qr_scanner;
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart' show openAppSettings;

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

    // Galeriden ekleme özelliği yakında eklenecek uyarısı göster
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Galeriden görsel seçme özelliği yakında eklenecek'),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 3),
        ),
      );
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
