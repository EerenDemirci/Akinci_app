import 'package:flutter/material.dart';

import '../../../../config/theme/colors.dart';
import '../../../../constant/app_dimensions.dart';

class ActivityPage extends StatelessWidget {
  const ActivityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications,
            size: 100,
            color: AppColors.primary.withOpacity(0.3),
          ),
          SizedBox(height: AppDimensions.spacingL),
          Text(
            'Aktiviteler',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          SizedBox(height: AppDimensions.spacingM),
          Text(
            'Son aktivitelerinizi ve bildirimlerinizi görüntüleyin',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
