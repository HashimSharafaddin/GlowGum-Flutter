import 'package:auto_route/auto_route.dart';
import 'package:glowgum_flutter/domain/models/history.dart';
import 'package:glowgum_flutter/domain/models/user.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../config/colors.dart';
import '../../../../config/constants.dart';
import '../../../../config/strings.dart';
import '../../../../config/theme/gen/assets.gen.dart';
import '../../../../domain/models/processing_result.dart';
import '../../../../routes/app_router.dart';
import '../../../../utils/shared_prefrences_helper.dart';
import '../bloc/history_bloc.dart';

class HistoryItemWidget extends StatelessWidget {

  final HistoryModel model;
  final User userData;

  HistoryItemWidget({required this.model,required this.userData});


  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: colorPrimaryDark.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () async {
            final lngID = await getLangId();
            var resultModel = ProcessingResultModel(
              status: model.isHealthy,
              processed_image_url: model.imagePath,
              statusReport: lngID == 1 ? model.reportText : model.reportTextEng,
            );
            context.pushRoute(ProcessingResultRoute(resultModel: resultModel));
          },
          borderRadius: BorderRadius.circular(16),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Banner(
              message: getBannerText(model),
              color: getColorByStatus(model),
              location: BannerLocation.topStart,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(width: 15,),
                        Expanded(
                          child: Text(
                            model.date ?? '',
                            style: const TextStyle(
                              color: colorPrimaryDark,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {
                              BlocProvider.of<HistoryBloc>(context).add(
                                DeleteHistoryItemEvent(userId: userData.userId, historyId: model.id!),
                              );
                            },
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: failedColor.withOpacity(0.9),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(Icons.delete_outline_rounded, size: 24, color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      height: 200,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: colorPrimaryLight.withOpacity(0.3),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          '$imageDirURL${model.imagePath!}',
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Image.asset(ProjectAssets.img.logo.path),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }



  getBannerText(HistoryModel model) {
    return
      model.isHealthy == '1' ? Strings.healthy.tr() :  Strings.inflamed.tr();
  }

  getColorByStatus(HistoryModel model) {
    return model.isHealthy == '1' ? Colors.green : Colors.redAccent;
  }



}