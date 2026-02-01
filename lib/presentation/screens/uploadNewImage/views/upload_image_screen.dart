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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(context.tr(Strings.diagnosis)),
        elevation: 0,
      ),
      body: SafeArea(
        child: Stack(
          alignment: Alignment.center,
          children: [
            const ScreenBackgroundCurved(topLeft: true, bottomRight: true),
            Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              width: double.infinity,
              child: _pageBody(),
            ),
          ],
        ),
      ),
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

            SingleChildScrollView(
                child: _attachmentWidget()
            );
        },
      );



  }






   Widget _attachmentWidget(){
     return Column(
       crossAxisAlignment: CrossAxisAlignment.center,
       mainAxisAlignment: MainAxisAlignment.center,
       children: [
         Container(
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
           padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.center,
             mainAxisAlignment: MainAxisAlignment.center,
             children: [
               AppText(
                 text: Strings.choose_mouth_image.tr(),
                 size: 18,
                 color: colorPrimaryDark,
                 isBold: true,
               ),
               const SizedBox(height: 12),
               AppText(
                 text: Strings.choose_img_using.tr(),
                 size: 14,
                 color: colorGrey,
               ),
               const SizedBox(height: 24),
               Row(
                 mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                   _pickButton(
                     icon: Icons.camera_alt_rounded,
                     color: colorPrimary,
                     onPressed: getImageFromCamera,
                   ),
                   const SizedBox(width: 24),
                   _pickButton(
                     icon: Icons.photo_library_rounded,
                     color: colorPrimaryLight,
                     onPressed: getImageFromGallery,
                   ),
                 ],
               ),
               const SizedBox(height: 20),
             ],
           ),
         ),
         const SizedBox(height: 24),
         if (_image != null)
           Container(
             height: AppDimensions.getHeight(context, 38),
             margin: const EdgeInsets.only(top: 8),
             padding: const EdgeInsets.all(10),
             decoration: BoxDecoration(
               color: Colors.white,
               borderRadius: BorderRadius.circular(16),
               boxShadow: [
                 BoxShadow(
                   color: colorPrimaryDark.withOpacity(0.06),
                   blurRadius: 12,
                   offset: const Offset(0, 2),
                 ),
               ],
             ),
             child: ClipRRect(
               borderRadius: BorderRadius.circular(12),
               child: Image.file(_image!, fit: BoxFit.contain),
             ),
           ),
         if (_image != null) const SizedBox(height: 20),
         if (_image != null)
           MainButton(
             text: Strings.send_image.tr(),
             onTap: () {
               var fileName = selectedImage!.path.split('/').last;
               BlocProvider.of<UploadImageBloc>(context).add(StartUploadEvent(file: selectedImage!, fileName: fileName));
             },
           ),
         const SizedBox(height: 12),
       ],
     );
   }

   Widget _pickButton({
     required IconData icon,
     required Color color,
     required VoidCallback onPressed,
   }) {
     return Material(
       color: Colors.transparent,
       child: InkWell(
         onTap: onPressed,
         borderRadius: BorderRadius.circular(16),
         child: Container(
           width: 72,
           height: 72,
           decoration: BoxDecoration(
             color: color,
             borderRadius: BorderRadius.circular(16),
             boxShadow: [
               BoxShadow(
                 color: colorPrimaryDark.withOpacity(0.1),
                 blurRadius: 10,
                 offset: const Offset(0, 4),
               ),
             ],
           ),
           child: Icon(icon, size: 36, color: colorPrimaryDark),
         ),
       ),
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
