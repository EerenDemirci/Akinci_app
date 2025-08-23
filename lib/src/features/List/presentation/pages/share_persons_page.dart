import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:synclist/gen/easy_localization_generator.dart';

class SharePersonsPage extends StatelessWidget {
  const SharePersonsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(LocaleKeys.sharePersons.tr()),
      ),
    );
  }
}
