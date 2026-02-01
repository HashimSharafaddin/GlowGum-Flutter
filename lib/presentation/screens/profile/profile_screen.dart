import 'package:auto_route/auto_route.dart';
import 'package:glowgum_flutter/domain/models/user.dart';
import 'package:glowgum_flutter/routes/app_router.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../config/app_dimensions.dart';
import '../../../../config/colors.dart';
import '../../../../config/strings.dart';
import '../../../../config/theme/gen/assets.gen.dart';
import '../../../../utils/common_methods.dart';
import '../../../../utils/shared_prefrences_helper.dart';
import '../../sharedWidgets/app_logo_horizontal.dart';
import '../../sharedWidgets/app_texts.dart';
import '../../sharedWidgets/custom_input_widget.dart';
import '../../sharedWidgets/main_button.dart';
import '../../sharedWidgets/screen_background_curved.dart';
import '../auth/bloc/auth_bloc.dart';
import '../uploadsHistory/bloc/history_bloc.dart';


@RoutePage()
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});


  @override
  ProfileScreenState createState() => ProfileScreenState();
}

class ProfileScreenState extends State<ProfileScreen> with SingleTickerProviderStateMixin {



  bool isEdit = false;

   final _formKey = GlobalKey<FormState>();
   var uFNameTextCtrl = TextEditingController();
   var mobileTextCtrl = TextEditingController();
   var emailTextCtrl = TextEditingController();
   var uPasswordTextCtrl = TextEditingController();
   var newPasswordTextCtrl = TextEditingController();



   User? userData;

   @override
  void initState()  {
    super.initState();
    userData = getUser();
    uFNameTextCtrl.text = userData!.name!;
    emailTextCtrl.text = userData!.email!;
    mobileTextCtrl.text = userData!.mobile!;
    setState(() {});
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Strings.profile.tr()),
        elevation: 0,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            const ScreenBackgroundCurved(topLeft: true, bottomLeft: true),
            Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              width: double.infinity,
              child: _pageBody(context),
            ),
          ],
        ),
      ),
    );
  }



   _pageBody(BuildContext context){
     return
       BlocConsumer<AuthBloc , AuthState>(
         listener: (context, scrnState) async {
           if (scrnState is AuthLoading) {
             if(scrnState.isLoading) showProgressDialog(context,Strings.register.tr());
             else Navigator.pop(context);
           }


           if (scrnState is UserAuthenticationError) {
             Navigator.pop(context);
             CommonMethods.showMySnackBar(context, Text(scrnState.error));
           }

           if (scrnState is UserRegisteredSuccessful) {
             Navigator.pop(context);
             saveUser(scrnState.userModel);
             BlocProvider.of<HistoryBloc>(context).add(const HomeScreenStartEvent());

             //save user
             context.back();
           }

         },
         builder: (context, state) {


           return
             Column(
               crossAxisAlignment: CrossAxisAlignment.center,
               mainAxisAlignment: MainAxisAlignment.start,
               mainAxisSize: MainAxisSize.max,
               children: [

                 const SizedBox(height: 24),
                 Container(
                   width: 88,
                   height: 88,
                   decoration: BoxDecoration(
                     color: colorPrimary.withOpacity(0.2),
                     shape: BoxShape.circle,
                     boxShadow: [
                       BoxShadow(
                         color: colorPrimary.withOpacity(0.2),
                         blurRadius: 16,
                         offset: const Offset(0, 4),
                       ),
                     ],
                   ),
                   child: Icon(
                     CupertinoIcons.person_crop_circle_fill,
                     size: 48,
                     color: colorPrimary,
                   ),
                 ),
                 const SizedBox(height: 28),


                 Flexible(
                   flex: 9,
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
               crossAxisAlignment: CrossAxisAlignment.center,
               children: [
                 const SizedBox(height: 8),
                 CustomInputWidget(
                     kController: uFNameTextCtrl,
                     hintText: Strings.name.tr(),
                     isEditable: isEdit,
                     prefixIcon: Icon(Icons.person, color: colorGrey,),
                     action: TextInputAction.next,
                     validator: (value) {
                       if (isValidFullName(value)) return  Strings.enterValue.tr();
                       return null;
                     },
                     onSaved: (newValue) {}),
         
                 const SizedBox(height: 15),
         
                 CustomInputWidget(
                     kController: emailTextCtrl,
                     hintText: Strings.email.tr(),
                     action: TextInputAction.next,
                     isEditable: isEdit,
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
                     },
                     onSaved: (newValue) {}),
         
                 const SizedBox(height: 15),
         
                 CustomInputWidget(
                     kController: mobileTextCtrl,
                     action: TextInputAction.next,
                     isEditable: isEdit,
                     hintText: Strings.mobile.tr(),
                     prefixIcon: Icon(Icons.phone_android_sharp, color: colorGrey,),
                     validator: (value) {
                       if (value == null || value.isEmpty) return  Strings.enterValue.tr();
                       return null;
                     },
                     keyboardType: TextInputType.number,
                     onSaved: (newValue) {}),
         
                 const SizedBox(height: 10),
         
                  isEdit ? _passwordFieldsWidget() : Container(),

                 Padding(
                   padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                   child: _buttonsWidget(),
                 )
               ],
             ),
           ),
         ),
       );
   }




   _buttonsWidget(){
     return
       isEdit ?
       Row(
       children: [

         Flexible(
           flex: 3,
           child:
           MainButton(
               text: Strings.save.tr(),
               suffixWidget: Icon(Icons.save, color: Colors.white,),
               onTap: () {

                 if (_formKey.currentState!.validate()) {
                   List<String> nameParts = uFNameTextCtrl.text.split(' '); // Split the string by spaces
                   String firstName = nameParts.first;
                   String lastName = nameParts.length > 1 ? nameParts.last : '';

                   FocusManager.instance.primaryFocus?.unfocus();

                   BlocProvider.of<AuthBloc>(context).add(
                       EditUserDataEvent(
                         firstName:  firstName,
                         lastName: lastName,
                         mobile:   mobileTextCtrl.text,
                         email: emailTextCtrl.text,
                         password: uPasswordTextCtrl.text,
                         newPassword: newPasswordTextCtrl.text
                     ));

                 }
               }
         ),

         ),


         SizedBox(width: 20,),

         Flexible(flex: 2,
           child:
           MainButton(
               text: Strings.cancel.tr(),
               color: colorGrey,
               suffixWidget: Icon(Icons.cancel, color: Colors.white,),
               onTap: () {
                 isEdit = false;
                 setState(() {});
           }),
         ),
       ],
     )  :

       MainButton(
           suffixWidget: Icon(Icons.edit, color: Colors.white,),
           text: Strings.edit.tr(),
           color: Colors.redAccent,
           onTap: () {
             isEdit = true;
             setState(() {});
           }
       );
   }



   bool isChangePassword = false ;

   _passwordFieldsWidget(){

     return

     Column(
       crossAxisAlignment: CrossAxisAlignment.start,
       children: [

         const SizedBox(height: 25),

         InkWell(
           child: AppText(text: Strings.changePass.tr(), size: 16,),
           onTap: () {
             isChangePassword = true;
             setState(() {});
           },
         ),

         SizedBox(height: 15,),

         isChangePassword ?
         Column(
           children: [

             CustomInputWidget(
                 kController: uPasswordTextCtrl,
                 obscureText: true,
                 prefixIcon: Icon(Icons.lock, color: colorGrey,),
                 hintText: Strings.password.tr(),
                 validator: (value) {
                   String newPass = newPasswordTextCtrl.text;

                   if (value == null || value.isEmpty) return Strings.enterValue.tr();
                   if (value.length<6) return Strings.passwordLengthMsg.tr();
                   if (newPass.isEmpty) return '${Strings.enter.tr()} ${Strings.newPassword.tr()}';
                   return null;
                 },
                 onSaved: (newValue) {}),


             const SizedBox(height: 15),


             CustomInputWidget(
                 kController: newPasswordTextCtrl,
                 obscureText: true,
                 prefixIcon: Icon(Icons.lock, color: colorGrey,),
                 hintText: Strings.newPassword.tr(),
                 validator: (value) {
                   String currPass = uPasswordTextCtrl.text;
                   if (value == null || value.isEmpty) return Strings.enterValue.tr();
                   if (value.length<6) return Strings.passwordLengthMsg.tr();
                   if (currPass.isEmpty) return '${Strings.enter.tr()} ${Strings.password.tr()}';
                   return null;
                 },
                 onSaved: (newValue) {}),

             const SizedBox(height: 15),


           ],
         ) : Container()

       ],
     );
   }


   footerWidget(){
     return
       Container(
           margin: EdgeInsets.symmetric(vertical: 15,horizontal: 8),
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
