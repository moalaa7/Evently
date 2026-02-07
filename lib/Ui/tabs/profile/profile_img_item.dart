import 'dart:io';
import 'dart:convert';
import 'package:evently/Utilis/app_assets.dart';
import 'package:evently/Utilis/app_color.dart';
import 'package:evently/models/my_user.dart';
import 'package:evently/provider/languge_provider.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class ProfileImgItem extends StatefulWidget {
  String imgPath;


  ProfileImgItem({super.key,  this.imgPath=AppAsset.imgPicker,  });

  @override
  State<ProfileImgItem> createState() => _ProfileImgItemState();
}

class _ProfileImgItemState extends State<ProfileImgItem> {
  File? _imageFile;

  @override
  Widget build(BuildContext context) {
    var languageprovider=Provider.of<LanguageProvider>(context);
    var userProvider=Provider.of<UserProvider>(context);
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return InkWell(
      onTap:() =>  _pickImage(),
      child: Container(
        clipBehavior: Clip.antiAlias,

      width: width*0.3,
      decoration: BoxDecoration(
        color: AppColor.grayColor,
        borderRadius:
        languageprovider.selectedLanguage=='en'?
        BorderRadius.only(
      topRight: Radius.circular(64),
      bottomLeft: Radius.circular(64),
      bottomRight: Radius.circular(64),
        ):BorderRadius.only(
      topLeft: Radius.circular(64),
      bottomLeft: Radius.circular(64),
      bottomRight: Radius.circular(64),
        ),
      ),
        child: buildProfileImage(userProvider.currentUser?.profileImage),

        //
      // child:_imageFile==null? Image.asset(widget.imgPath):
      //   Image.file(_imageFile!,fit: BoxFit.fill,),
      ),
    );

  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile == null) return;

    final imageFile = File(pickedFile.path);

    // 🔥 تحويل Base64
    final bytes = await imageFile.readAsBytes();
    final base64Image = base64Encode(bytes);

    final userProvider =
    Provider.of<UserProvider>(context, listen: false);

    MyUser user = MyUser(
      id: userProvider.currentUser!.id,
      name: userProvider.currentUser!.name,
      email: userProvider.currentUser!.email,
      profileImage: base64Image, // ✅ String
    );

    await userProvider.updateuser(user);
    setState(() {

    });
  }


  Widget buildProfileImage(String? base64Image) {
    if (base64Image == null || base64Image.isEmpty) {
      return Image.asset(AppAsset.imgPicker);
    }

    return Image.memory(
      base64Decode(base64Image),
      fit: BoxFit.cover,
    );
  }

//

  // Future<void> _pickImage() async {
  //   final picker = ImagePicker();
  //   final pickedFile = await picker.pickImage(source: ImageSource.gallery);
  //
  //
  //   if (pickedFile != null) {
  //     _imageFile = File(pickedFile.path);
  //     var userProvider = Provider.of<UserProvider>(context, listen: false);
  //
  //     MyUser user = MyUser(id: userProvider.currentUser!.id,
  //         name: userProvider.currentUser!.name,
  //         email: userProvider.currentUser!.email,
  //         profileImage: _imageFile);
  //
  //     userProvider.updateuser(user);
  //
  //   }
  //
  // }
}
