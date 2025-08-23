import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/config/svg/svgs.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../domain/repositories/list_repository.dart';
import '../Blocs/listBloc/sharing_area_bloc.dart';

class ShareListDialog extends StatefulWidget {
  final String workspaceId;
  const ShareListDialog({super.key, required this.workspaceId});

  @override
  State<ShareListDialog> createState() => _ShareListDialogState();
}

class _ShareListDialogState extends State<ShareListDialog> {
  String? invitationLink;

  @override
  void initState() {
    super.initState();
    _fetchInvitationLink();
  }

  Future<void> _fetchInvitationLink() async {
    final result = await ListRepository().createInvitationLinkForWorkspace(widget.workspaceId);
    if (result != null) {
      setState(() {
        invitationLink = result.parsedData?.createInvitationLinkForWorkspace;
      });
    }
  }

  Future<void> _shareToWhatsApp() async {
    if (invitationLink == null) return;

    final message = 'Bu listeyi seninle paylaşmak istiyorum: $invitationLink';
    final whatsappUrl = 'whatsapp://send?text=${Uri.encodeComponent(message)}';

    try {
      final uri = Uri.parse(whatsappUrl);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        // WhatsApp yüklü değilse web versiyonunu aç
        final webUrl = 'https://wa.me/?text=${Uri.encodeComponent(message)}';
        await launchUrl(Uri.parse(webUrl), mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      _showErrorSnackBar('WhatsApp açılamadı');
    }
  }

  Future<void> _shareToInstagram() async {
    if (invitationLink == null) return;

    // Instagram DM için URL (Instagram'ın resmi API'si yok, bu yüzden web versiyonunu kullanıyoruz)
    final message = 'Bu listeyi seninle paylaşmak istiyorum: $invitationLink';
    final instagramUrl = 'https://www.instagram.com/';

    try {
      await launchUrl(Uri.parse(instagramUrl), mode: LaunchMode.externalApplication);
      _showInfoSnackBar('Instagram açıldı. Linki kopyalayıp paylaşabilirsiniz.');
    } catch (e) {
      _showErrorSnackBar('Instagram açılamadı');
    }
  }

  Future<void> _shareToTelegram() async {
    if (invitationLink == null) return;

    final message = 'Bu listeyi seninle paylaşmak istiyorum: $invitationLink';
    final telegramUrl =
        'https://t.me/share/url?url=${Uri.encodeComponent(invitationLink!)}&text=${Uri.encodeComponent(message)}';

    try {
      final uri = Uri.parse(telegramUrl);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        // Telegram yüklü değilse web versiyonunu aç
        await launchUrl(Uri.parse('https://web.telegram.org/'), mode: LaunchMode.externalApplication);
        _showInfoSnackBar('Telegram Web açıldı. Linki kopyalayıp paylaşabilirsiniz.');
      }
    } catch (e) {
      _showErrorSnackBar('Telegram açılamadı');
    }
  }

  Future<void> _shareToFacebook() async {
    if (invitationLink == null) return;

    final facebookUrl = 'https://www.facebook.com/sharer/sharer.php?u=${Uri.encodeComponent(invitationLink!)}';

    try {
      final uri = Uri.parse(facebookUrl);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        _showErrorSnackBar('Facebook açılamadı');
      }
    } catch (e) {
      _showErrorSnackBar('Facebook açılamadı');
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: Duration(seconds: 3),
      ),
    );
  }

  void _showInfoSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.blue,
        duration: Duration(seconds: 3),
      ),
    );
  }

  Future<void> _copyToClipboard() async {
    if (invitationLink == null) return;

    try {
      await Clipboard.setData(ClipboardData(text: invitationLink!));
      _showInfoSnackBar('Link panoya kopyalandı!');
    } catch (e) {
      _showErrorSnackBar('Link kopyalanamadı');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.theme.colorScheme.surface,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                BlocBuilder<SharingAreaBloc, SharingAreaState>(
                  builder: (context, state) {
                    return Text(
                      '"${state.selectedArea?.name ?? 'Evim'}" ${LocaleKeys.share.tr()}',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        color: theme.theme.textTheme.displayLarge?.color,
                      ),
                    );
                  },
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.close, size: 24.r),
                ),
              ],
            ),
            Divider(height: 32.h, color: theme.theme.dividerColor),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _ShareButton(
                  icon: AssetSvg.wp.svg(),
                  color: Color.fromRGBO(40, 200, 85, 0.12),
                  onTap: () {
                    _shareToWhatsApp();
                  },
                ),
                _ShareButton(
                  icon: AssetSvg.insta.svg(),
                  color: Color.fromRGBO(194, 70, 219, 0.12),
                  onTap: () {
                    _shareToInstagram();
                  },
                ),
                _ShareButton(
                  icon: AssetSvg.telegram.svg(),
                  color: Color.fromRGBO(19, 191, 226, 0.12),
                  onTap: () {
                    _shareToTelegram();
                  },
                ),
                _ShareButton(
                  icon: AssetSvg.facebook.svg(),
                  color: Color.fromRGBO(0, 108, 248, 0.12),
                  onTap: () {
                    _shareToFacebook();
                  },
                ),
              ],
            ),
            SizedBox(height: 16.h),
            SizedBox(height: 24.h),
            Text(
              LocaleKeys.shareWithLink.tr(),
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: theme.theme.textTheme.bodyLarge?.color,
              ),
            ),
            SizedBox(height: 8.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: theme.theme.scaffoldBackgroundColor,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                children: [
                  AssetSvg.attachement.svg(),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      invitationLink ?? '',
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: _copyToClipboard,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.theme.colorScheme.primary,
                      foregroundColor: theme.theme.colorScheme.onPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    child: Text(
                      LocaleKeys.copy.tr(),
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: theme.theme.colorScheme.onPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }
}

class _ShareButton extends StatelessWidget {
  final SvgPicture icon;
  final Color color;
  final VoidCallback onTap;

  const _ShareButton({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 64.r,
        height: 64.r,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: icon,
        ),
      ),
    );
  }
}
