import 'package:auto_route/auto_route.dart';
import 'package:glowgum_flutter/config/strings.dart';
import 'package:glowgum_flutter/domain/models/history.dart';
import 'package:glowgum_flutter/domain/models/processing_result.dart';
import 'package:glowgum_flutter/domain/models/user.dart';
import 'package:glowgum_flutter/presentation/screens/uploadsHistory/bloc/history_bloc.dart';
import 'package:glowgum_flutter/presentation/sharedWidgets/app_texts.dart';
import 'package:glowgum_flutter/presentation/sharedWidgets/main_button.dart';
import 'package:glowgum_flutter/utils/common_themes.dart';
import 'package:glowgum_flutter/utils/shared_prefrences_helper.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../config/app_dimensions.dart';
import '../../../../config/colors.dart';
import '../../../../config/constants.dart';
import '../../../../config/theme/gen/assets.gen.dart';
import '../../../../routes/app_router.dart';
import '../../../../utils/common_methods.dart';
import '../../../sharedWidgets/screen_background_curved.dart';
import '../widgets/history_item_widget.dart';

@RoutePage()
class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  HistoryScreenState createState() => HistoryScreenState();
}

class HistoryScreenState extends State<HistoryScreen> with SingleTickerProviderStateMixin {
  SharedPreferences preferences = GetIt.instance();

  @override
  void initState() {
    super.initState();
    userData = getUser();
    BlocProvider.of<HistoryBloc>(context).add(GetDataFromServer(userId: userData!.userId));
  }


  Future<void> _refreshData() async {
    BlocProvider.of<HistoryBloc>(context).add(GetDataFromServer(userId: userData!.userId));
  }

  bool isLoading = false;
  bool isDataError = false;
  User? userData;

  List<HistoryModel> historyList = [];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text(Strings.prev_diagnosis.tr()),),

        body: SafeArea(
            child: Stack(
              alignment: Alignment.center,
              children: [
                ScreenBackgroundCurved(topLeft: true, bottomRight: true,),
                isDataError ? _noDataWidget() :Container(),
                Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.all(5),
                    width: double.infinity,
                    child: _pageBody()),

                isLoading? Center(child: CircularProgressIndicator()) : Container()
              ],
            )
        )
    );
  }



  _pageBody() {
    return BlocConsumer<HistoryBloc, HistoryState>(
      listener: (context, lvlState) async {

        if (lvlState is HistoryScreenStarted) {
          historyList.clear();
          isDataError = false;
          BlocProvider.of<HistoryBloc>(context).add(GetDataFromServer(userId: userData!.userId));
        }

        if (lvlState is DeleteHistoryITemSuccess) {
          CommonMethods.showMySnackBar(context, Text(lvlState.message));
          BlocProvider.of<HistoryBloc>(context).add(GetDataFromServer(userId: userData!.userId));
        }

        if (lvlState is IsDataLoading) {
          isLoading=lvlState.isLoading;
          setState(() {});
        }

        if (lvlState is IsDataError) {
          CommonMethods.showMySnackBar(context, Text(lvlState.error));
          isLoading=false;
          isDataError = true;
          setState(() {});
        }

        if (lvlState is GetHistoryListSuccess) {
          historyList.clear();
          historyList.addAll(lvlState.historyList);
          isLoading=false;
          isDataError = false;
          setState(() {});
        }
      },
      builder: (context, state) {
        return Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 5,),
              Flexible(
                child: RefreshIndicator(
                  onRefresh: _refreshData,
                  child: ListView.builder(
                    itemCount: historyList.length,
                    shrinkWrap: true,
                    padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 1),
                    scrollDirection: Axis.vertical,
                    itemBuilder: (context, index) {
                      return HistoryItemWidget(model : historyList[index], userData: userData!);
                    },
                  ),
                ),
              ),
            ]);
      },
    );
  }





  _noDataWidget() {
    return Center(
      child: Container(
          color: Colors.transparent,
          padding: EdgeInsets.symmetric(horizontal: 30),
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          width: double.infinity,
          child:
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                  margin: EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                  width: AppDimensions.getWidth(context, 30),
                  height: AppDimensions.getWidth(context, 30),
                  child : Image.asset(ProjectAssets.img.icNodata.path)),

              Padding(
                padding: EdgeInsets.symmetric(vertical: 5),
                child: AppText(text:  Strings.noData.tr(), color: colorPrimaryDark, size:  18,),
              ),
      
              SizedBox(height: 10,),

              MainButton(
                  text: Strings.retry.tr(),
                  suffixWidget: Icon(Icons.refresh, color: Colors.white),
                  onTap: () {
                    _refreshData();
                  }
                  )
            ])
      ),
    );
  }




}
