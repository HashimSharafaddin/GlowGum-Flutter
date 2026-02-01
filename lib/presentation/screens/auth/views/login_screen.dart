import 'package:auto_route/auto_route.dart';
import 'package:glowgum_flutter/presentation/screens/auth/bloc/auth_bloc.dart';
import 'package:glowgum_flutter/presentation/sharedWidgets/app_logo_horizontal.dart';
import 'package:glowgum_flutter/routes/app_router.dart';
import 'package:glowgum_flutter/utils/shared_prefrences_helper.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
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

                         Center(
                           child: AppText(
                             text: Strings.login.tr(),
                             size: 28,
                             color: colorPrimaryDark,
                             isBold: true,
                           ),
                         ),
                         const SizedBox(height: 20,),
                       ]

                   ),


                   Flexible(flex: 1, child: Container()),



                   Flexible(
                     flex: 7,
                     child:
                     ListView(
                         shrinkWrap: true,
                         children: [ _credentialsFields() ]
                     ),
                   ),




                   SizedBox(height: 5,)
                 ]
             );
         },
       );

   }



   _credentialsFields(){
     return
       Padding(
         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
         child: Container(
           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
           decoration: BoxDecoration(
             color: Colors.white,
             borderRadius: BorderRadius.circular(20),
             boxShadow: [
               BoxShadow(
                 color: colorPrimaryDark.withOpacity(0.06),
                 blurRadius: 16,
                 offset: const Offset(0, 4),
               ),
             ],
           ),
           child: Form(
             key: _formKey,
             child: Column(
               mainAxisAlignment: MainAxisAlignment.center,
               mainAxisSize: MainAxisSize.min,
               crossAxisAlignment: CrossAxisAlignment.center,
               children: [
                 const SizedBox(height: 8),
                 CustomInputWidget(
                   kController: uNameTextCtrl,
                   keyboardType: TextInputType.emailAddress,
                   prefixIcon: const Icon(Icons.person_outline, color: colorGrey),
                   hintText: Strings.emailOrMobile.tr(),
                   validator: (value) {
                     if (value == null || value.isEmpty) return Strings.enterValue.tr();
                     return null;
                   },
                 ),
                 const SizedBox(height: 16),
                 CustomInputWidget(
                   kController: uPasswordTextCtrl,
                   obscureText: true,
                   prefixIcon: const Icon(Icons.lock_outline, color: colorGrey),
                   hintText: Strings.password.tr(),
                   validator: (value) {
                     if (value == null || value.isEmpty) return Strings.enterValue.tr();
                     return null;
                   },
                 ),

                 const SizedBox(height: 24),

                 Material(
                   color: Colors.transparent,
                   child: InkWell(
                     onTap: () {
                       if (_formKey.currentState!.validate()) {
                         BlocProvider.of<AuthBloc>(context).add(LoginUserEvent(email: uNameTextCtrl.text, password: uPasswordTextCtrl.text));
                       }
                     },
                     borderRadius: BorderRadius.circular(16),
                     child: Ink(
                       child: Container(
                         width: AppDimensions.getWidth(context, 20),
                         height: AppDimensions.getWidth(context, 20),
                         decoration: BoxDecoration(
                           borderRadius: BorderRadius.circular(16),
                           image: DecorationImage(
                             fit: BoxFit.cover,
                             image: AssetImage(ProjectAssets.img.btnNext1.path),
                           ),
                         ),
                       ),
                     ),
                   ),
                 ),


                 const SizedBox(height: 24),


                 Row(
                   mainAxisAlignment: MainAxisAlignment.center,
                   crossAxisAlignment: CrossAxisAlignment.center,
                   children: [
                     AppText(text: Strings.registerLbl.tr(), size: 15, color: colorPrimaryDark),
                     const SizedBox(width: 6),
                     Material(
                       color: Colors.transparent,
                       child: InkWell(
                         onTap: () => context.pushRoute(const RegisterRoute()),
                         borderRadius: BorderRadius.circular(8),
                         child: Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                           child: AppText(
                             text: Strings.register.tr(),
                             size: 16,
                             color: colorPrimary,
                             isBold: true,
                           ),
                         ),
                       ),
                     ),
                   ],
                 ),



               ],
             ),
           ),
         ),
       );
   }






}
