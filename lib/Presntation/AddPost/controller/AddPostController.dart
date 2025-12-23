import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'dart:math';
import 'package:image_picker/image_picker.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/AddPostRepository.dart';
import 'package:tipsu_user_app/Presntation/Auth/ui/LoginScreen.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomSnackBar.dart';
import 'package:tipsu_user_app/Presntation/Home/ui/HomePage.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';
import 'package:tipsu_user_app/app%20constant/StringConstants.dart';
import '../../../Domain/model/food_list_entity.dart';
import '../../../Domain/model/get_restaurant_address_entity.dart';
import '../../../Domain/model/res_mess_entity.dart';
import '../../../Domain/model/restaurant_list_entity.dart';
import '../../UserProfile/state/get_post_restaurant_state.dart';
import '../../UserProfile/state/get_post_user_state.dart';

final restaurantListProvider = StateProvider.autoDispose<List<String>>((ref) {
  return [];
});
final foodListProvider = StateProvider.autoDispose<List<String>>((ref) {
  return [];
});

final restaurantSelectedProvider = StateProvider.autoDispose<RestaurantListRestaurantlist>((ref) {
  return RestaurantListRestaurantlist();
});
final foodSelectedProvider = StateProvider.autoDispose<FoodListFoodlist>((ref) {
  return FoodListFoodlist();
});
final thumbnailProvider = StateProvider.autoDispose<String>((ref) {
  return'';
});


class AddPostController {
  late List<String> restaurentList = [];
  late List<String> foodList = [];
  String restaurantSelected = "";
  String foodSelected = "";
  String rid = "";
  String rLogId = "";
  String categorySelected = "";
  String categoryId = "";
  String foodId="";
  String filter="";
  File videoFile=File('');
  bool isFileRename=false;
  AddPostRepository repository = AddPostRepository();
  RestaurantListEntity? restaurantListEntity;
  FoodListEntity? foodListEntity;
  String locationRestaurant="";
  TextEditingController categoryController = TextEditingController();
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  File? media;
  final ImagePicker _picker = ImagePicker();


  File changeFileNameOnlySync(File file, String newFileName) {
    var path = file.path;
    var lastSeperator = path.lastIndexOf(Platform.pathSeparator);
    var newPath = path.substring(0, lastSeperator + 1) + newFileName;
    return file.renameSync(newPath);
  }

  getRestaurantAddress(WidgetRef ref)async{
    try{
      GetRestaurantAddressEntity? entity=await repository.getRestaurantAddress(ref);
      if(entity!=null && entity.response=="Success"){
        locationRestaurant=entity.addressdetails![0].location.toString();
      }
    }
    catch(e){
      print(e);
    }
  }

  String generateNum() {
    print("hey");
    var rnd = Random();
    var next = rnd.nextDouble() * 1000000;
    while (next < 100000) {
      next *= 10;
    }
    print("math"+next.toInt().toString());
    return next.toInt().toString();
  }

 File reNameFile(String video){
    File videoFile=File(video);
    File resultFile = File(videoFile!.path);
    final extension = videoFile!.path.split('.').last;
    print("exten"+extension.toString());
    String genNum=generateNum();
    print(resultFile);
    String newFileName = "mynewfilename"+genNum+"."+extension.toString();
    File newFileResult = changeFileNameOnlySync(resultFile, newFileName);
    isFileRename=true;
    return newFileResult;
  }


  addPost(String video,String thumbnail,String filter,WidgetRef ref,BuildContext context) async {
    try {
      print("location"+ref.read(restaurantSelectedProvider.notifier).state.location.toString());
      String location=ref.read(restaurantSelectedProvider.notifier).state.location.toString();
      List<String> substrings = location.split(",");
      String lat=substrings[0].trim().toString();
      String lng=substrings[1].trim().toString();
      print(substrings[0].trim());
      print(substrings[1].trim());
      if(isFileRename==false){
        videoFile=reNameFile(video);
      }
      File thumbnailFile=File(ref.read(thumbnailProvider.notifier).state);
      CustomDialog().loadingDialog(context);
      ResMessEntity? entity = await repository.addPost(
         video: videoFile,
         thumbnail: thumbnailFile,
          title:titleController.text.toString(),
         description: descriptionController.text.toString(),
        rid : ref.read(restaurantSelectedProvider.notifier).state.id.toString(),
        rloginid : ref.read(restaurantSelectedProvider.notifier).state.loginId.toString(),
        foodid : ref.read(foodSelectedProvider.notifier).state.id.toString(),
        categoryid : ref.read(foodSelectedProvider.notifier).state.category.toString(),
        userid : ref.read(userDataProvider.notifier).state.logindetails!.profileid.toString(),
        uloginid : ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString(),
        lat: lat,
        lng: lng,
        filter: filter,
        ref : ref);
      Navigator.of(context).pop();
      if(entity!.response=="Success"){
        if(ref.read(userDataProvider.notifier).state.logindetails!.type.toString()=="Restaurant"){
          ref.read(getPostRestaurantProfileProvider.notifier).totalPage=await "0";
          ref.read(getPostRestaurantProfileProvider.notifier).page=await "1";
          ref.read(getPostRestaurantProfileProvider.notifier).getUserPost();
        }
        else{
          ref.read(getPostUserProfileProvider.notifier).totalPage=await "0";
          ref.read(getPostUserProfileProvider.notifier).page=await "1";
          ref.read(getPostUserProfileProvider.notifier).getUserPost();
        }

        CustomDialog().successDialog(context, 'Uploaded Successfully', 'home');
      }
      else if(entity.response=="Error" || entity.response=="Warning"){
        CustomDialog().messageDialog(context, entity.message.toString());
      }
      else{
        CustomDialog().messageDialog(context, "Something went wrong");

      }
    }
    catch (e) {
      print("adddpost"+e.toString());
      CustomDialog().messageDialog(context, "Server Error");

    }
  }



  addPostRestaurant(String video,String thumbnail,String filter,WidgetRef ref,BuildContext context) async {
    // try {
      String location=locationRestaurant.toString();
      List<String> substrings = location.split(",");
      String lat=substrings[0].trim().toString();
      String lng=substrings[1].trim().toString();
      print(substrings[0].trim());
      print(substrings[1].trim());
      if(isFileRename==false){
        videoFile=reNameFile(video);
      }
      File thumbnailFile=File(ref.read(thumbnailProvider.notifier).state);
      CustomDialog().loadingDialog(context);
      ResMessEntity? entity = await repository.addPost(
          video : videoFile,
          thumbnail : thumbnailFile,
          title :titleController.text.toString(),
          description :descriptionController.text.toString(),
          rid : ref.read(userDataProvider.notifier).state.logindetails!.profileid.toString(),
          rloginid : ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString(),
          foodid : ref.read(foodSelectedProvider.notifier).state.id.toString(),
          categoryid : ref.read(foodSelectedProvider.notifier).state.category.toString(),
          userid : ref.read(userDataProvider.notifier).state.logindetails!.profileid.toString(),
          uloginid : ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString(),
          lat: lat,
          lng: lng,
          filter: filter,
          ref :ref);
      Navigator.of(context).pop();
      if(entity!.response=="Success"){
        CustomDialog().successDialog(context, 'Uploaded Successfully', 'home');
      }
      else if(entity.response=="Error" || entity.response=="Warning"){
        CustomDialog().messageDialog(context, entity.message.toString());
      }
      else{
        CustomDialog().messageDialog(context, "Something went wrong");

      }
    // }

    // catch (e) {
    //   CustomDialog().messageDialog(context, "Server Error");
    //   print("adddpost"+e.toString());
    //
    // }
  }


  setRestaurant(String value, WidgetRef ref, BuildContext context) {
    restaurantListEntity!.restaurantlist!.forEach((element) {
      if (element.restauratname == value) {
        restaurantSelected = value;
        rid = element.id.toString();
        rLogId = element.loginId.toString();
        // getFood(ref, context, rid, rLogId);
      }
    });
  }

  setFoodItem(String value,WidgetRef ref) {
    foodListEntity!.foodlist!.forEach((element) {
      if (element.foodname.toString() == value) {
        categorySelected = element.categoryname.toString();
        categoryId = element.category.toString();
        categoryController.text = element.categoryname.toString();
        foodId=element.id.toString();
        // ref.read(foodSelectedProvider.notifier).state=value;
      }
    });
  }

  void videoPickFromGallery(BuildContext context,WidgetRef ref) async {
    final XFile? photo = await _picker.pickImage(source: ImageSource.gallery);
    if (photo == null) return;
    media = File(photo.path);
    ref.read(thumbnailProvider.notifier).state=media!.path;
  }



}
