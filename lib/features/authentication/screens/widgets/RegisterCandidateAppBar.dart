import 'package:flutter/material.dart';
import '../../../../utils/contants/image_strings.dart';
import '../../../../utils/contants/size.dart';
import '../../../../utils/device/device_utility.dart';

class RegisterCandidateAppBar extends StatelessWidget implements PreferredSizeWidget {
  const RegisterCandidateAppBar({
    super.key,
    required this.title,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leadingWidth: 280,
      leading: Padding(
        padding: const EdgeInsets.only(
          left: TSizes.defaultSpace,
          top: TSizes.defaultSpace,
        ),
        child: Text(
          title,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: TSizes.defaultSpace),
          child: Image(
            image: AssetImage(TImages.logo),
          ),
        ),
      ],
    );
  }

  /// REQUIRED for custom appbars
  @override
  Size get preferredSize => Size.fromHeight(TDeviceUtils.getAppBarHeight());
}