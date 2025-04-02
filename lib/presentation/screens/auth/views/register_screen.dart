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
                       const SizedBox(height: 30,),
                       Center(child: AppText(text: Strings.register.tr() , size: 35, color: Colors.black,)),
                       // const SizedBox(height: 15,),

                     ]),

                 Flexible(flex: 1, child: Container()),



                 Flexible(flex: 9,
                   child:
                   ListView(
                       shrinkWrap: true,
                       children: [
                         _credentialsFields(),
                       ]
                   ),
                 ),

                 Flexible(flex: 1, child: footerWidget()),

                 // footerWidget(),

                 const SizedBox(height: 5,),

               ],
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
               crossAxisAlignment: CrossAxisAlignment.center,
               children: [


                 const SizedBox(height: 5,),

                 CustomInputWidget(
                     kController: uFNameTextCtrl,
                     hintText: Strings.name.tr(),
                     prefixIcon: Icon(Icons.person, color: colorGrey,),
                     action: TextInputAction.next,
                     validator: (value) {
                       if (isValidFullName(value))
                         return  Strings.enterValue.tr();
                       return null;
                     },
                     onSaved: (newValue) {}),
         
                 const SizedBox(height: 15),
         
                 CustomInputWidget(
                     kController: emailTextCtrl,
                     hintText: Strings.email.tr(),
                     action: TextInputAction.next,
                     keyboardType: TextInputType.emailAddress,
                     prefixIcon: Icon(Icons.mail, color: colorGrey,),
                     validator: (value) {
                       if (value == null || value.isEmpty) {
                         return  Strings.enterValue.tr();
                       }
                       else if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(value)) {
                         return  Strings.enterValue.tr();
                       }
         
                       return null;
                     }
                     ),
         
                 const SizedBox(height: 15),
         
                 CustomInputWidget(
                     kController: mobileTextCtrl,
                     action: TextInputAction.next,
                     hintText: Strings.mobile.tr(),
                     prefixIcon: Icon(Icons.phone_android_sharp, color: colorGrey,),
                     validator: (value) {
                       if (value == null || value.isEmpty) return  Strings.enterValue.tr();
                       return null;
                     },
                     keyboardType: TextInputType.number
                 ),
         
         
                 const SizedBox(height: 15),
         
         
                 CustomInputWidget(
                     kController: uPasswordTextCtrl,
                     obscureText: true,
                     prefixIcon: const Icon(Icons.lock, color: colorGrey,),
                     hintText: Strings.password.tr(),
                     validator: (value) {
                       if (value == null || value.isEmpty) return Strings.enterValue.tr();
                       if (value.length<6) return Strings.passwordLengthMsg.tr();
                       return null;
                     }),

                 const SizedBox(height: 20),

                 InkWell(
                   onTap: () {

                     if (_formKey.currentState!.validate()) {
                       List<String> nameParts = uFNameTextCtrl.text.split(' '); // Split the string by spaces
                       String firstName = nameParts.first;
                       String lastName = nameParts.length > 1 ? nameParts.last : '';

                       FocusManager.instance.primaryFocus?.unfocus();
                       BlocProvider.of<AuthBloc>(context).add(
                           RegisterNewUserEvent(
                               firstName:  firstName,
                               // firstName:  uFNameTextCtrl.text,
                               // lastName:  uLNameTextCtrl.text,
                               lastName: lastName,
                               mobile:   mobileTextCtrl.text,
                               email: emailTextCtrl.text,
                               password: uPasswordTextCtrl.text));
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
           padding: EdgeInsets.all(5),
           margin: EdgeInsets.symmetric(vertical: 5,horizontal: 8),
           child:
           Row(
             mainAxisAlignment: MainAxisAlignment.center,
             crossAxisAlignment: CrossAxisAlignment.center,
             children: [
               AppText(text: Strings.loginLbl.tr(), size: 16, color: Colors.black ),
               SizedBox(width: 5,),

               InkWell(child: AppText(text: Strings.login.tr(), size: 18, color: colorPrimary, ),
                 onTap: () {
                 context.pushRoute(LoginRoute());
                 },
               ),

             ],
           )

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
