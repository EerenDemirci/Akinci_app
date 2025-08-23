import 'package:flutter/material.dart';

import '../../../../config/theme/colors.dart';
import '../../../../constant/app_dimensions.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profil'),
      ),
    );
  }
}
