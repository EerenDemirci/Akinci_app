import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:toastification/toastification.dart';

import '../../../../gen/easy_localization_generator.dart';
import '../../../constant/custom_toast_notification.dart';

Future<void> initializePaymentSheet(BuildContext context, String clientSecret) async {
  try {
    await Stripe.instance.initPaymentSheet(
      paymentSheetParameters: SetupPaymentSheetParameters(
        paymentIntentClientSecret: clientSecret,
        merchantDisplayName: 'RuyaLog',
        style: ThemeMode.dark,
        googlePay: PaymentSheetGooglePay(
          currencyCode: 'USD',
          merchantCountryCode: 'US',
          label: 'RuyaLog',
          buttonType: PlatformButtonType.buy,
        ),
      ),
    );
    await Stripe.instance.presentPaymentSheet().then((value) {
      print('Ödeme başarıyla tamamlandı!');
      print('Ödeme Durumu: Başarılı');
      customToastNotification(context, LocaleKeys.paymentSuccess.tr(), ToastificationType.success);
      //context.read<GetProfileBloc>().add(const GetProfileEvent.getProfile());
    });
  } on StripeException catch (e) {}
}
