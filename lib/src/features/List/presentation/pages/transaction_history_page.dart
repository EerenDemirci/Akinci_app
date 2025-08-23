import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:synclist/gen/easy_localization_generator.dart';

class TransactionHistoryPage extends StatelessWidget {
  const TransactionHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);

    final List<TransactionModel> transactions = [
      TransactionModel(
        icon: Icons.add_circle,
        title: '"Süt" ürününü ekledi.',
        location: 'Evim > Alışveriş Listem',
        date: '16 Mayıs, 20:35',
        isCompleted: false,
      ),
      TransactionModel(
        icon: Icons.check_circle,
        title: '"Süt" ürününü aldı.',
        location: 'Evim > Alışveriş Listem',
        date: '16 Mayıs, 20:38',
        isCompleted: true,
      ),
      TransactionModel(
        icon: Icons.add_circle,
        title: '"Alışveriş Listem" listesini oluşturdu',
        location: 'Evim',
        date: '16 Mayıs, 20:35',
        isCompleted: false,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        leadingWidth: 30.w,
        backgroundColor: theme.theme.colorScheme.secondary,
        title: Text(
          '"Ayşe Yılmaz" ${LocaleKeys.transactionHistory.tr()}',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          color: theme.theme.colorScheme.secondary,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16.r),
            topRight: Radius.circular(16.r),
          ),
        ),
        child: ListView.builder(
          padding: EdgeInsets.symmetric(vertical: 16.h),
          itemCount: transactions.length,
          itemBuilder: (context, index) {
            final transaction = transactions[index];
            return _TransactionItem(
              icon: transaction.icon,
              title: transaction.title,
              location: transaction.location,
              date: transaction.date,
              isCompleted: transaction.isCompleted,
            );
          },
        ),
      ),
    );
  }
}

class TransactionModel {
  final IconData icon;
  final String title;
  final String location;
  final String date;
  final bool isCompleted;

  TransactionModel({
    required this.icon,
    required this.title,
    required this.location,
    required this.date,
    required this.isCompleted,
  });
}

class _TransactionItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String location;
  final String date;
  final bool isCompleted;

  const _TransactionItem({
    required this.icon,
    required this.title,
    required this.location,
    required this.date,
    required this.isCompleted,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                icon,
                color: isCompleted ? theme.theme.colorScheme.primary : theme.theme.textTheme.bodyMedium?.color,
                size: 24.sp,
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: theme.theme.textTheme.displayLarge?.color,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          location,
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: theme.theme.textTheme.bodyMedium?.color,
                          ),
                        ),
                        Text(
                          date,
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: theme.theme.textTheme.bodyMedium?.color,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Divider(height: 32.h, color: theme.theme.dividerColor),
      ],
    );
  }
}
