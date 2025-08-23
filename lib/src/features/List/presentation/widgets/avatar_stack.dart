import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AvatarStack extends StatelessWidget {
  final List<String> avatarUrls;
  final List<String>? names; // İsimler listesi eklendi
  final Color backgroundColor;
  final double? avatarRadius;
  final double? spacing;
  final double? borderWidth;
  final Color? borderColor;
  final bool isFilter;

  const AvatarStack({
    super.key,
    required this.avatarUrls,
    this.names, // İsimler parametresi eklendi
    required this.backgroundColor,
    this.avatarRadius,
    this.spacing,
    this.borderWidth,
    this.borderColor,
    this.isFilter = false,
  });

  @override
  Widget build(BuildContext context) {
    final double effectiveAvatarRadius = avatarRadius ?? 18.r;
    final double effectiveSpacing = spacing ?? 20.w;
    final double effectiveBorderWidth = borderWidth ?? 2.w;

    Widget avatarWidget(String url, int index) {
      final bool hasValidUrl = url.isNotEmpty;
      final String? name = names != null && index < names!.length ? names![index] : null;

      if (!hasValidUrl && name != null && name.isNotEmpty) {
        // Avatar yoksa ismin baş harfini göster
        String initials = '';
        if (name.isNotEmpty) {
          initials = name.substring(0, 1).toUpperCase();
        }

        final avatar = CircleAvatar(
          radius: effectiveAvatarRadius,
          backgroundColor: backgroundColor,
          child: Text(
            initials,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        );

        return isFilter
            ? ColorFiltered(
                colorFilter: const ColorFilter.matrix([
                  0.2126,
                  0.7152,
                  0.0722,
                  0,
                  0,
                  0.2126,
                  0.7152,
                  0.0722,
                  0,
                  0,
                  0.2126,
                  0.7152,
                  0.0722,
                  0,
                  0,
                  0,
                  0,
                  0,
                  1,
                  0,
                ]),
                child: avatar,
              )
            : avatar;
      } else if (hasValidUrl) {
        // Avatar varsa normal göster
        final avatar = CircleAvatar(
          radius: effectiveAvatarRadius,
          backgroundImage: NetworkImage(url),
        );

        return isFilter
            ? ColorFiltered(
                colorFilter: const ColorFilter.matrix([
                  0.2126,
                  0.7152,
                  0.0722,
                  0,
                  0,
                  0.2126,
                  0.7152,
                  0.0722,
                  0,
                  0,
                  0.2126,
                  0.7152,
                  0.0722,
                  0,
                  0,
                  0,
                  0,
                  0,
                  1,
                  0,
                ]),
                child: avatar,
              )
            : avatar;
      } else {
        // Ne avatar ne de isim varsa boş avatar göster
        final avatar = CircleAvatar(
          radius: effectiveAvatarRadius,
          backgroundColor: backgroundColor,
          child: Icon(
            Icons.person,
            color: Colors.white,
            size: effectiveAvatarRadius * 0.8,
          ),
        );

        return isFilter
            ? ColorFiltered(
                colorFilter: const ColorFilter.matrix([
                  0.2126,
                  0.7152,
                  0.0722,
                  0,
                  0,
                  0.2126,
                  0.7152,
                  0.0722,
                  0,
                  0,
                  0.2126,
                  0.7152,
                  0.0722,
                  0,
                  0,
                  0,
                  0,
                  0,
                  1,
                  0,
                ]),
                child: avatar,
              )
            : avatar;
      }
    }

    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: (effectiveSpacing * (avatarUrls.length - 1)) + (effectiveAvatarRadius * 2),
        maxWidth: (effectiveSpacing * (avatarUrls.length - 1)) + (effectiveAvatarRadius * 2),
        minHeight: effectiveAvatarRadius * 2,
        maxHeight: effectiveAvatarRadius * 2,
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: List.generate(
          avatarUrls.length,
          (index) => Positioned(
            right: index * effectiveSpacing,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: borderColor ?? backgroundColor,
                  width: effectiveBorderWidth,
                ),
              ),
              child: avatarWidget(avatarUrls[index], index),
            ),
          ),
        ).reversed.toList(),
      ),
    );
  }
}
