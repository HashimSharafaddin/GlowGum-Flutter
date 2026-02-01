import 'package:auto_route/auto_route.dart';
import 'package:glowgum_flutter/config/constants.dart';
import 'package:glowgum_flutter/domain/models/processing_result.dart';
import 'package:glowgum_flutter/presentation/sharedWidgets/app_texts.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:glowgum_flutter/config/strings.dart';
import 'package:glowgum_flutter/presentation/sharedWidgets/main_button.dart';
import 'package:glowgum_flutter/presentation/sharedWidgets/screen_background_curved.dart';

import '../../../../config/app_dimensions.dart';
import '../../../../config/colors.dart';

@RoutePage()
class ProcessingResultScreen extends StatefulWidget {
  final ProcessingResultModel? resultModel;

  const ProcessingResultScreen({super.key, this.resultModel});

  @override
  ProcessingResultScreenState createState() => ProcessingResultScreenState();
}

class ProcessingResultScreenState extends State<ProcessingResultScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Strings.result.tr()),
        elevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            const ScreenBackgroundCurved(topLeft: true, bottomRight: true),
            Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
                    child: _pageBody(),
                  ),
                ),
                _bottomButtonBar(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _pageBody() {
    if (widget.resultModel == null) {
      return _emptyState();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _statusChip(),
        const SizedBox(height: 16),
        _imageCard(),
        const SizedBox(height: 20),
        _reportCard(),
      ],
    );
  }

  Widget _statusChip() {
    final model = widget.resultModel!;
    final isHealthy = model.status == '1' || (model.status?.toLowerCase() == 'healthy');
    final label = isHealthy ? Strings.healthy.tr() : Strings.inflamed.tr();
    final bgColor = isHealthy ? successColor : failedColor;
    final icon = isHealthy ? Icons.check_circle_rounded : Icons.info_rounded;

    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: bgColor.withOpacity(0.15),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: bgColor.withOpacity(0.5), width: 1.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 22, color: bgColor),
            const SizedBox(width: 10),
            AppText(
              text: label,
              size: 16,
              color: bgColor,
              isBold: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _imageCard() {
    final model = widget.resultModel!;
    final imageUrl = '$imageDirURL${model.processed_image_url}';

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        maxHeight: AppDimensions.getHeight(context, 42),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: colorPrimaryDark.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: colorPrimary.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            imageUrl,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                color: colorPrimaryLight.withOpacity(0.3),
                child: Center(
                  child: CircularProgressIndicator(
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded /
                            (loadingProgress.expectedTotalBytes ?? 1)
                        : null,
                    color: colorPrimary,
                    strokeWidth: 2,
                  ),
                ),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: colorPrimaryLight.withOpacity(0.5),
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.broken_image_outlined, size: 48, color: colorGrey),
                    const SizedBox(height: 12),
                    AppText(
                      text: 'Image unavailable',
                      size: 14,
                      color: colorGrey,
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _reportCard() {
    final model = widget.resultModel!;
    final reportText = model.statusReport ?? '';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: colorPrimaryDark.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: colorPrimary.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colorPrimary.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.description_rounded, size: 22, color: colorPrimary),
              ),
              const SizedBox(width: 12),
              AppText(
                text: Strings.report.tr(),
                size: 18,
                color: colorPrimaryDark,
                isBold: true,
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (reportText.isEmpty)
            AppText(
              text: '—',
              size: 14,
              color: colorGrey,
            )
          else
            SelectableText(
              reportText,
              style: const TextStyle(
                fontSize: 15,
                color: Colors.black87,
                height: 1.5,
                letterSpacing: 0.2,
              ),
            ),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 48),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.assignment_outlined, size: 64, color: colorGrey.withOpacity(0.6)),
            const SizedBox(height: 20),
            AppText(
              text: Strings.noData.tr(),
              size: 18,
              color: colorPrimaryDark,
              isBold: true,
            ),
            const SizedBox(height: 8),
            AppText(
              text: 'No result to display',
              size: 14,
              color: colorGrey,
            ),
          ],
        ),
      ),
    );
  }

  Widget _bottomButtonBar() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(16, 12, 16, 12 + MediaQuery.of(context).padding.bottom),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: MainButton(
        text: Strings.ok.tr(),
        onTap: () => AutoRouter.of(context).back(),
      ),
    );
  }
}
