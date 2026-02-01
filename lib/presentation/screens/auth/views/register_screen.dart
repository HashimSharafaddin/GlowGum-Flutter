import 'package:auto_route/auto_route.dart';
import 'package:glowgum_flutter/routes/app_router.dart';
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
import '../../../../config/theme/gen/assets.gen.dart';
import '../../../../utils/common_methods.dart';
import '../../../../utils/shared_prefrences_helper.dart';
import '../../../sharedWidgets/app_logo_horizontal.dart';
import '../../../sharedWidgets/app_texts.dart';
import '../../../sharedWidgets/custom_input_widget.dart';
import '../../../sharedWidgets/main_button.dart';
import '../../../sharedWidgets/screen_background_curved.dart';
import '../bloc/auth_bloc.dart';


@RoutePage()
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});


  @override
  RegisterScreenState createState() => RegisterScreenState();
}

class RegisterScreenState extends State<RegisterScreen> with SingleTickerProviderStateMixin {

  

   final _formKey = GlobalKey<FormState>();
   var uFNameTextCtrl = TextEditingController();
   var uLNameTextCtrl = TextEditingController();
   var uNameTextCtrl = TextEditingController();
   var mobileTextCtrl = TextEditingController();
   var emailTextCtrl = TextEditingController();
   var uPasswordTextCtrl = TextEditingController();
   var confirmPasswordTextCtrl = TextEditingController();



   @override
  void initState()  {
    super.initState();
    
  }



  @override
  Widget build(BuildContext context) {

    return  Scaffold(
      // resizeToAvoidBottomInset: false,

        backgroundColor: colorPrimaryLight,
        body:


         LayoutBuilder(builder: (context, constraints) {
           return
               Stack(

                 children: [

                   ScreenBackgroundCurved(topLeft: true, bottomLeft: true,),

                   SafeArea(
                     child: Container(
                         alignment: Alignment.center,
                         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                         width: double.infinity,
                         child: _pageBody()
                     ),
                   ),
                 ],
               
           );
         })
    );
  }



   _pageBody(){
     return
       BlocConsumer<AuthBloc , AuthState>(
         listener: (context, scrnState) async {
           if (scrnState is AuthLoading) {
             if(scrnState.isLoading){
               showProgressDialog(context,Strings.register.tr());
             }
             else Navigator.pop(context);
             }


           if (scrnState is UserAuthenticationError) {
             Navigator.pop(context);
             CommonMethods.showMySnackBar(context, Text(scrnState.error));
           }

           if (scrnState is UserRegisteredSuccessful) {
             Navigator.pop(context);
             saveUser(scrnState.userModel);

             //save user
             context.pushRoute(MainRoute());
           }

         },
         builder: (context, state) {


           return
             Column(
               crossAxisAlignment: CrossAxisAlignment.center,
               mainAxisAlignment: MainAxisAlignment.start,
               mainAxisSize: MainAxisSize.max,
               children: [


                 Column(
                     mainAxisAlignment: MainAxisAlignment.center,
                     crossAxisAlignment: CrossAxisAlignment.center,
                     children: [

                       const SizedBox(height: 25,),
                       AppLogoHorizontal(),

                       const SizedBox(height: 20,),
                       Center(
                         child: AppText(
                           text: Strings.register.tr(),
                           size: 28,
                           color: colorPrimaryDark,
                           isBold: true,
                         ),
                       ),
                     ]),

                 const SizedBox(height: 8),



                 Flexible(flex: 10,
                   child:
                   ListView(
                       shrinkWrap: true,
                       children: [
                         _credentialsFields(),
                       ]
                   ),
                 ),




                 const SizedBox(height: 5,),

               ],
             );

           },
       );

   }



   _credentialsFields(){
     return
       Padding(
         padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
         child: Container(
           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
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
               crossAxisAlignment: CrossAxisAlignment.center,
               children: [
                 const SizedBox(height: 8),
                 CustomInputWidget(
                   kController: uFNameTextCtrl,
                   hintText: Strings.name.tr(),
                   prefixIcon: const Icon(Icons.person_outline, color: colorGrey),
                   action: TextInputAction.next,
                   validator: (value) {
                     if (!isValidFullName(value)) return Strings.enterValue.tr();
                     return null;
                   },
                   onSaved: (newValue) {}),
                 const SizedBox(height: 14),
                 CustomInputWidget(
                   kController: emailTextCtrl,
                   hintText: Strings.email.tr(),
                   action: TextInputAction.next,
                   keyboardType: TextInputType.emailAddress,
                   prefixIcon: const Icon(Icons.mail_outline, color: colorGrey),
                   validator: (value) {
                     if (value == null || value.isEmpty) return Strings.enterValue.tr();
                     if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(value)) {
                       return Strings.enterValue.tr();
                     }
                     return null;
                   },
                 ),
                 const SizedBox(height: 14),
                 CustomInputWidget(
                   kController: mobileTextCtrl,
                   action: TextInputAction.next,
                   hintText: Strings.mobile.tr(),
                   prefixIcon: const Icon(Icons.phone_android, color: colorGrey),
                   validator: (value) {
                     if (value == null || value.isEmpty) return Strings.enterValue.tr();
                     return null;
                   },
                   keyboardType: TextInputType.number,
                 ),
                 const SizedBox(height: 14),
                 CustomInputWidget(
                   kController: uPasswordTextCtrl,
                   obscureText: true,
                   prefixIcon: const Icon(Icons.lock_outline, color: colorGrey),
                   hintText: Strings.password.tr(),
                   validator: (value) {
                     if (value == null || value.isEmpty) return Strings.enterValue.tr();
                     if (value.length < 8) return Strings.passwordLengthMsg.tr();
                     return null;
                   },
                 ),

                 const SizedBox(height: 10),

                 CustomInputWidget(
                   kController: confirmPasswordTextCtrl,
                   obscureText: true,
                   prefixIcon: const Icon(Icons.lock_outline, color: colorGrey),
                   hintText: Strings.confirmPassword.tr(),
                   validator: (value) {
                     if (value == null || value.isEmpty) return Strings.enterValue.tr();
                     if (value.length < 8) return Strings.passwordLengthMsg.tr();
                     if (value != uPasswordTextCtrl.text) return Strings.passwordMismatchMsg.tr();
                     return null;
                   },
                 ),
                 const SizedBox(height: 24),


                 Material(
                   color: Colors.transparent,
                   child: InkWell(
                     onTap: () {
                       if (_formKey.currentState!.validate()) {
                         List<String> nameParts = uFNameTextCtrl.text.split(' ');
                         String firstName = nameParts.first;
                         String lastName = nameParts.length > 1 ? nameParts.last : '';
                         FocusManager.instance.primaryFocus?.unfocus();
                         BlocProvider.of<AuthBloc>(context).add(
                           RegisterNewUserEvent(
                             firstName: firstName,
                             lastName: lastName,
                             mobile: mobileTextCtrl.text,
                             email: emailTextCtrl.text,
                             password: uPasswordTextCtrl.text,
                           ),
                         );
                       }
                     },
                     borderRadius: BorderRadius.circular(16),
                     child: Ink(
                       child: Container(
                         width: AppDimensions.getWidth(context, 20),
                         height: AppDimensions.getWidth(context, 20),
                         decoration: BoxDecoration(
                           borderRadius: BorderRadius.circular(16),
                           // boxShadow: [
                           //   BoxShadow(
                           //     color: colorPrimary.withOpacity(0.3),
                           //     blurRadius: 12,
                           //     offset: const Offset(0, 4),
                           //   ),
                           // ],
                           image: DecorationImage(
                             fit: BoxFit.cover,
                             image: AssetImage(ProjectAssets.img.btnNext1.path),
                           ),
                         ),
                       ),
                     ),
                   ),
                 ),

                 const SizedBox(height: 20),


                 Row(
                   mainAxisAlignment: MainAxisAlignment.center,
                   crossAxisAlignment: CrossAxisAlignment.center,
                   children: [
                     AppText(text: Strings.loginLbl.tr(), size: 15, color: colorPrimaryDark),
                     const SizedBox(width: 6),
                     Material(
                       color: Colors.transparent,
                       child: InkWell(
                         onTap: () => context.pushRoute(LoginRoute()),
                         borderRadius: BorderRadius.circular(8),
                         child: Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                           child: AppText(
                             text: Strings.login.tr(),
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



   bool isValidFullName(String? fullName) {
     if (fullName== null) return false;
     if (fullName.isEmpty) return false;
     if (fullName.length < 3) return false;
     if (!fullName.contains(' ')) return false;


     // Regular expression to match alphabetic characters, spaces, hyphens, apostrophes, and periods
     final nameRegex = RegExp(r"^[a-zA-Z\s\-'.]+$");
     if (!nameRegex.hasMatch(fullName)) return false;
     // Check for consecutive spaces
     if (fullName.contains('  ')) return false;
     return true;
   }


}
