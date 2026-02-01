import 'package:auto_route/auto_route.dart';
import 'package:glowgum_flutter/config/constants.dart';
import 'package:glowgum_flutter/domain/models/information_model.dart';
import 'package:glowgum_flutter/domain/models/processing_result.dart';
import 'package:glowgum_flutter/presentation/sharedWidgets/app_texts.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../config/app_dimensions.dart';
import '../../../../config/colors.dart';
import '../../../../config/strings.dart';
import '../../../config/theme/gen/assets.gen.dart';
import '../../sharedWidgets/screen_background_curved.dart';


@RoutePage()
class NewsDetailsScreen extends StatefulWidget {
  final InformationModel? model;
  const NewsDetailsScreen({super.key, this.model});

  @override
  NewsDetailsScreenState createState() => NewsDetailsScreenState();
}

class NewsDetailsScreenState extends State<NewsDetailsScreen> with SingleTickerProviderStateMixin {

   SharedPreferences preferences = GetIt.instance();


  @override
  void initState()  {
    super.initState();
 
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Strings.lblNews.tr()),
        elevation: 0,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            const ScreenBackgroundCurved(topLeft: true, bottomRight: true),
            Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              width: double.infinity,
              child: _pageBody(),
            ),
          ],
        ),
      ),
    );
  }




  _pageBody(){
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        if (widget.model != null) ...[
          Container(
            width: double.infinity,
            height: AppDimensions.getHeight(context, 34),
            margin: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: colorPrimaryDark.withOpacity(0.06),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                widget.model!.imgUrl!,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Image.asset(ProjectAssets.img.logo.path),
              ),
            ),
          ),
          Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: colorPrimaryDark.withOpacity(0.06),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: widget.model!.title,
                  size: 20,
                  color: colorPrimaryDark,
                  isBold: true,
                ),
                const SizedBox(height: 12),
                AppText(
                  text: widget.model!.body,
                  size: 14,
                  color: Colors.black87,
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
