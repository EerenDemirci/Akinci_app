import 'package:flutter/material.dart';

import '../../../../config/theme/colors.dart';
import '../../../../constant/app_dimensions.dart';

class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.explore,
            size: 100,
            color: AppColors.primary.withOpacity(0.3),
          ),
          SizedBox(height: AppDimensions.spacingL),
          Text(
            'Keşfet',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          SizedBox(height: AppDimensions.spacingM),
          Text(
            'Yeni içerik ve özellikleri keşfedin',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
