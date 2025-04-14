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
import '../../../../utils/common_themes.dart';
import '../../../../utils/shared_prefrences_helper.dart';
import '../bloc/history_bloc.dart';

class HistoryItemWidget extends StatelessWidget {

  final HistoryModel model;
  final User userData;

  HistoryItemWidget({required this.model,required this.userData});


  @override
  Widget build(BuildContext context) {

    return

      Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white,
              boxShadow: getShadow(colorPrimaryLight.withOpacity(0.4))
          ),
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          width: double.infinity,
          child: InkWell(
              onTap: () async {
                final lngID = await getLangId();
                var resultModel = ProcessingResultModel(
                    status: model.isHealthy,
                    processed_image_url: model.imagePath,
                    statusReport:  lngID == 1 ? model.reportText : model.reportTextEng
                );

                context.pushRoute(ProcessingResultRoute(resultModel: resultModel));


              },
              child: ClipRect(
                  child: Banner(
                      message: getBannerText(model),
                      color: getColorByStatus(model),
                      location: BannerLocation.topStart,
                      child:
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child:
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,

                          children: [

                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [

                                Expanded(child: Container()),

                                Text(model.date ?? '', style: TextStyle(color: Colors.black, fontSize: 18),),

                                Expanded(child: Container()),

                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(color: failedColor, borderRadius: BorderRadius.circular(15),),
                                  child: IconButton(
                                      padding:  EdgeInsets.zero,
                                      icon: Icon(Icons.delete, size:25, color: Colors.white,),
                                      onPressed: () {
                                        BlocProvider.of<HistoryBloc>(context).add(DeleteHistoryItemEvent(userId: userData!.userId, historyId: model.id!));
                                      }),
                                ),

                              ],
                            ),

                            const SizedBox(height: 10,),

                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 10),
                              height: 200,
                              decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: Colors.white),
                              child:
                              Image.network('$imageDirURL${model.imagePath!}',
                                errorBuilder: (BuildContext context, Object exception, StackTrace? stackTrace) {
                                  return Image.asset(ProjectAssets.img.logo.path);
                                },
                              )

                            ),

                            SizedBox(height: 5,),
                          ],
                        ),
                      )
                  ))));
  }



  getBannerText(HistoryModel model) {
    return
      model.isHealthy == '1' ? Strings.healthy.tr() :  Strings.inflamed.tr();
  }

  getColorByStatus(HistoryModel model) {
    return model.isHealthy == '1' ? Colors.green : Colors.redAccent;
  }



}