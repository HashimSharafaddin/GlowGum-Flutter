import 'package:auto_route/auto_route.dart';
import 'package:glowgum_flutter/presentation/screens/auth/bloc/auth_bloc.dart';
import 'package:glowgum_flutter/presentation/sharedWidgets/app_logo_horizontal.dart';
import 'package:glowgum_flutter/presentation/sharedWidgets/main_button.dart';
import 'package:glowgum_flutter/routes/app_router.dart';
import 'package:glowgum_flutter/utils/shared_prefrences_helper.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
// import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../config/app_dimensions.dart';
import '../../../../config/colors.dart';
import '../../../../config/strings.dart';
import '../../../../config/theme/gen/assets.gen.dart';
import '../../../../utils/common_methods.dart';
import '../../../sharedWidgets/app_texts.dart';
import '../../../sharedWidgets/custom_input_widget.dart';
import '../../../sharedWidgets/screen_background_curved.dart';


@RoutePage()
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});


  @override
  LoginScreenState createState() => LoginScreenState();
}

class LoginScreenState extends State<LoginScreen> with SingleTickerProviderStateMixin {

   SharedPreferences preferences = GetIt.instance();


  @override
  void initState()  {
    super.initState();
  }


   var uNameTextCtrl = TextEditingController();
   var uPasswordTextCtrl = TextEditingController();

   final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {

    return  Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: colorPrimaryLight,
        body:
        Stack(
          alignment: Alignment.center,
          children: [
            ScreenBackgroundCurved(topLeft: true, bottomLeft: true,),
            SafeArea(
              child:
              Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  width: double.infinity,
                  child: _pageBody()
                ),
                ),
              ],



        )
    );
  }


   _pageBody(){
     return
       BlocConsumer<AuthBloc , AuthState>(
         listener: (context, scrnState) async {
           if (scrnState is AuthLoading) {
             if(scrnState.isLoading) showProgressDialog(context,Strings.login.tr());
             else Navigator.pop(context);
           }


           if (scrnState is UserAuthenticationError) {
             Navigator.pop(context);
             CommonMethods.showMySnackBar(context, Text(scrnState.error));
           }

           if (scrnState is UserLoginSuccessful) {
             Navigator.pop(context);
             saveUser(scrnState.userModel);  //save user
             context.pushRoute(const MainRoute());
           }

         },
         builder: (context, state) {


           return

             Column(
                 mainAxisAlignment: MainAxisAlignment.start,
                 mainAxisSize: MainAxisSize.max,
                 crossAxisAlignment: CrossAxisAlignment.center,
                 children: [



           Column(
           mainAxisAlignment: MainAxisAlignment.center,
           crossAxisAlignment: CrossAxisAlignment.center,
           children: [

             const SizedBox(height: 25,),

             AppLogoHorizontal(),

             const SizedBox(height: 30,),

             Center(child: AppText(text: Strings.login.tr(), size: 35, color: Colors.black,)),

             const SizedBox(height: 15,),

           ]),


           Flexible(flex: 1, child: Container()),



                   Flexible(
                     flex: 5,
                     child:
                     ListView(
                         shrinkWrap: true,
                         children: [ _credentialsFields() ]
                     ),
                   ),



                   Flexible(flex: 1, child: footerWidget()),


                   SizedBox(height: 5,)
                 ]
             );
         },
       );

   }



   _credentialsFields(){
     return
       Padding(
         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
         child: Form(
           key: _formKey,
           child: Column(
               mainAxisAlignment: MainAxisAlignment.center,
               mainAxisSize: MainAxisSize.min,
               crossAxisAlignment: CrossAxisAlignment.center,
               children: [


                 const SizedBox(height: 5,),

                 CustomInputWidget(
                     kController: uNameTextCtrl,
                     keyboardType: TextInputType.emailAddress,
                     prefixIcon: const Icon(Icons.person, color: colorGrey,),
                     hintText: Strings.emailOrMobile.tr(),
                     // hintText: Strings.emailOrMobile,
                     validator: (value) {
                       if (value == null || value.isEmpty) return Strings.enterValue.tr();
                       return null;
                     },
                 ),

                 SizedBox(height: 15,),

                 CustomInputWidget(
                     kController: uPasswordTextCtrl,
                     obscureText: true,
                     prefixIcon: const Icon(Icons.lock, color: colorGrey,),
                     hintText: Strings.password.tr(),
                     validator: (value) {
                       if (value == null || value.isEmpty) return Strings.enterValue.tr();
                       return null;
                     },
                 ),

                 const SizedBox(height: 15,),

                 InkWell(
                   onTap: () {
                     if(_formKey.currentState!.validate()){
                       BlocProvider.of<AuthBloc>(context).add(LoginUserEvent(email: uNameTextCtrl.text, password: uPasswordTextCtrl.text));
                     }
                   },
                   child: Container(
                     width: AppDimensions.getWidth(context, 20),
                     height: AppDimensions.getWidth(context, 20),
                     decoration: BoxDecoration(
                         image: DecorationImage(fit: BoxFit.fill, image: AssetImage(ProjectAssets.img.btnNext1.path))),
                   ),
                 )


               ]
           ),
         ),
       );

   }



   footerWidget(){
     return
       Container(
           margin: const EdgeInsets.symmetric(vertical: 15,horizontal: 8),
           child:

           Row(
             mainAxisAlignment: MainAxisAlignment.center,
             crossAxisAlignment: CrossAxisAlignment.center,
             children: [
               AppText(text: Strings.registerLbl.tr(), size: 16, color: Colors.black ),
               const SizedBox(width: 5,),
               InkWell(child: AppText(text: Strings.register.tr(), size: 18, color: colorPrimary, ),
                 onTap: () {
                   context.pushRoute(const RegisterRoute());
                 },
               ),
             ],
           )
       );
   }


}
