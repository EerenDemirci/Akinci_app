import 'package:flutter/material.dart';
import 'package:synclist/src/features/Customer/presentation/widgets/financial_transaction_modal.dart';

class FinancialTransactionSelectionSheet extends StatelessWidget {
  final int customerId;
  final String customerName;
  final VoidCallback? onTransactionSaved;

  const FinancialTransactionSelectionSheet({
    super.key,
    required this.customerId,
    required this.customerName,
    this.onTransactionSaved,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          // Title
          const Text(
            'Finansal İşlem Seçin',
            style: TextStyle(
              fontFamily: 'Inter',
              letterSpacing: -0.2,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Tahsilat Al
          _buildTransactionOption(
            context: context,
            icon: Icons.arrow_downward,
            iconColor: Colors.green,
            label: 'Tahsilat Al',
            onTap: () => _showTransactionModal(context, 'income'),
          ),
          
          const SizedBox(height: 12),
          
          // Ödeme Yap
          _buildTransactionOption(
            context: context,
            icon: Icons.arrow_upward,
            iconColor: Colors.red,
            label: 'Ödeme Yap',
            onTap: () => _showTransactionModal(context, 'expense'),
          ),
          
          const SizedBox(height: 90),
        ],
      ),
    );
  }

  Widget _buildTransactionOption({
    required BuildContext context,
    required IconData icon,
    required Color iconColor,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: Colors.grey[400],
            ),
          ],
        ),
      ),
    );
  }

  void _showTransactionModal(BuildContext context, String transactionType) {
    // Önce selection sheet'i kapat, sonra modal'ı aç
    Navigator.pop(context);
    
    // Kısa bir gecikme ile modal'ı aç (sheet'in kapanması için)
    Future.delayed(const Duration(milliseconds: 200), () {
      if (context.mounted) {
        showDialog(
          context: context,
          barrierDismissible: true,
          builder: (dialogContext) => FinancialTransactionModal(
            customerId: customerId,
            customerName: customerName,
            transactionType: transactionType,
            onSave: (data) {
              // İşlem kaydedildikten sonra callback çağır
              if (onTransactionSaved != null) {
                onTransactionSaved!();
              }
            },
          ),
        );
      }
    });
  }
}

