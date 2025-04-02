import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:glowgum_flutter/config/app_dimensions.dart';
import 'package:glowgum_flutter/config/strings.dart';
import 'package:glowgum_flutter/presentation/screens/auth/bloc/auth_bloc.dart';
import 'package:glowgum_flutter/presentation/screens/uploadNewImage/bloc/upload_image_bloc.dart';
import 'package:glowgum_flutter/presentation/sharedWidgets/app_texts.dart';
import 'package:glowgum_flutter/presentation/sharedWidgets/main_button.dart';
import 'package:glowgum_flutter/routes/app_router.dart';
import 'package:glowgum_flutter/utils/common_methods.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../config/colors.dart';
import '../../../sharedWidgets/screen_background_curved.dart';


@RoutePage()
class UploadImageScreen extends StatefulWidget {
  const UploadImageScreen({super.key});


  @override
  UploadImageScreenState createState() => UploadImageScreenState();
}

class UploadImageScreenState extends State<UploadImageScreen> with SingleTickerProviderStateMixin {

   SharedPreferences preferences = GetIt.instance();


  @override
  void initState()  {
    super.initState();
    // BlocProvider.of<LevelsBloc>(context).add(UploadImageScreenStarted());

  }



  @override
  Widget build(BuildContext context) {
    return
      Scaffold(

          appBar: AppBar(title: Text(Strings.diagnosis.tr()),),
          body:
          SafeArea(
              child:
              Stack(
                alignment: Alignment.center,
                children: [

                  ScreenBackgroundCurved(topLeft: true, bottomRight: true,),

                  Container(
                      alignment: Alignment.center,
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      width: double.infinity,
                      child: _pageBody()
                  ),
                ],
              )


        )
      );

  }



  _pageBody(){


    return
      BlocConsumer<UploadImageBloc , UploadImageState>(
        listener: (context, uploadState) async {


          if (uploadState is UploadScreenStarted) {
            setState(() {
              _image=null;
              selectedImage=null;
            });
          }

          if (uploadState is IsDataLoading) {

            if(uploadState.isLoading){
              showProgressDialog(context, Strings.send_image.tr());
            }
            else {
              Navigator.pop(context);
            }
          }


          if (uploadState is IsProcessError) {
            Navigator.pop(context);
            CommonMethods.showMySnackBar(context, Text(uploadState.error));
          }

          if (uploadState is ProcessSuccess) {
            Navigator.pop(context);
            context.pushRoute(ProcessingResultRoute(resultModel: uploadState.processingResult));
          }

        },
        builder: (context, state) {


          return
            Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [



                  const SizedBox(height: 5,),

                  _attachmentWidget()
                ]
            );
        },
      );



  }






   Widget _attachmentWidget(){

     return
       Column(
         crossAxisAlignment: CrossAxisAlignment.center,
         mainAxisAlignment: MainAxisAlignment.center,
         children: [
           
           
           Container(
             decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
             padding: EdgeInsets.all(10),
             child:
             Column(
               crossAxisAlignment: CrossAxisAlignment.center,
               mainAxisAlignment: MainAxisAlignment.center,
               children: [

                 AppText(text: Strings.choose_mouth_image.tr(), size: 18 ,color: Colors.black87,),

                 SizedBox(height: 25,),


                 AppText(text: Strings.choose_img_using.tr(), size: 14 ,color: Colors.black87,),

                 SizedBox(height: 15,),

                 Row(
                     crossAxisAlignment: CrossAxisAlignment.center,
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [



                       Container(
                         decoration: BoxDecoration(
                           color: colorPrimary,
                           borderRadius: BorderRadius.circular(8),
                         ),
                         child: IconButton(
                             padding: EdgeInsets.all(5),
                             icon: Icon(Icons.camera_alt, size:40, color: Colors.black,),
                             onPressed: () {
                               getImageFromCamera();
                             }),
                       ),


                       const SizedBox(width: 20),


                       Container(
                         decoration: BoxDecoration(
                           color: colorPrimaryLight,
                           borderRadius: BorderRadius.circular(8),
                         ),
                         child: IconButton(
                             padding: const EdgeInsets.all(5),
                             icon: Icon(Icons.image, size:40, color: Colors.black,),
                             onPressed: () {  getImageFromGallery(); }),
                       ),





                     ]
                 ),

                 SizedBox(height: 20,),



               ],
             )
             ,
           ),
           const SizedBox(width: 20),



           _image == null ? Container():
            Container(
              height: AppDimensions.getHeight(context, 40),
               margin: EdgeInsets.only(top: 20),
               padding: EdgeInsets.all(8),
               decoration: BoxDecoration(
                 color: Colors.white,
                 borderRadius: BorderRadius.circular(8),
               ),
               child:   Image.file(_image!),
           ),


           SizedBox(height: 20,),


           _image == null ? Container():
           MainButton(
             text: Strings.send_image.tr() ,
             onTap: () {
               var fileName = selectedImage!.path.split('/').last;
               BlocProvider.of<UploadImageBloc>(context).add(StartUploadEvent(file: selectedImage!, fileName: fileName));
             }
           ),


           SizedBox(height: 10,),

         ],
       );
   }


   File? _image;
   final picker = ImagePicker();
   File? selectedImage;

   //Image Picker function to get image from gallery
   Future getImageFromGallery() async {
     XFile? image = await picker.pickImage(source: ImageSource.gallery, imageQuality: 60, );
     setState(() {
       if (image != null) {
         _image = File(image.path);
         selectedImage = _image;
         setState(() {});
       }
     });
   }

   //Image Picker function to get image from camera
   Future getImageFromCamera() async {
     XFile? image = await picker.pickImage(source: ImageSource.camera, );
     setState(() {
       if (image != null) {
         _image = File(image.path);
         selectedImage = _image;
         setState(() {});
       }
     });
   }



}
