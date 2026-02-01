import 'package:glowgum_flutter/config/app_dimensions.dart';
import 'package:glowgum_flutter/config/colors.dart';
import 'package:glowgum_flutter/config/strings.dart';
import 'package:glowgum_flutter/config/theme/gen/assets.gen.dart';
import 'package:glowgum_flutter/utils/common_themes.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'app_texts.dart';

class ProgressDialog extends StatelessWidget {
  final String title;

  ProgressDialog({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
        alignment: AlignmentDirectional.center,
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: getCardShadow(),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: AppDimensions.getWidth(context, 22),
                height: AppDimensions.getWidth(context, 22),
                padding: const EdgeInsets.all(12),
                child: Image.asset(ProjectAssets.img.loading.path),
              ),
              const SizedBox(height: 16),
              AppText(
                size: 16,
                text: Strings.please_wait.tr(),
                color: colorPrimaryDark,
                isBold: true,
              ),
              const SizedBox(height: 4),
            ],
          ),
        ),
      ),
    );
  }
}
