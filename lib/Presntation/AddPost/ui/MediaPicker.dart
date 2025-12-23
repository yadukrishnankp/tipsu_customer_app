import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:photo_manager_image_provider/photo_manager_image_provider.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/AddPost/ui/VideoTrimmer.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomSnackBar.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';

import '../controller/MediaPickerController.dart';
class MediaPicker extends StatefulWidget {
  final int maxCount;
  final RequestType requestType;
  const MediaPicker({required this.maxCount, required this.requestType, super.key});

  @override
  State<MediaPicker> createState() => _MediaPickerState();
}

class _MediaPickerState extends State<MediaPicker> {
  AssetPathEntity? selectedAlbum;
  List<AssetPathEntity> albumList = [];
  List<AssetEntity> assetList = [];
  List<AssetEntity> selectedAssetList = [];
  File? media;
  final ImagePicker _picker = ImagePicker();

  Future convertAssetsToFiles(List<AssetEntity> assetEntities) async {
    if(assetEntities.length!=0){
      final File? file = await assetEntities[0].originFile;
      if(file!=null){
        // File resultFile = File(file!.path);
        // final extension = file!.path.split('.').last;
        // print("exten"+extension.toString());
        // print(resultFile);
        // String newFileName = "mynewfilename."+extension.toString();
        // File newFileResult = changeFileNameOnlySync(resultFile, newFileName);
        // print("newName"+newFileResult.path.toString());
        Get.to(VideoTrimmer(media: file!));
      }

    }
    
  }

  File changeFileNameOnlySync(File file, String newFileName) {
    var path = file.path;
    var lastSeperator = path.lastIndexOf(Platform.pathSeparator);
    var newPath = path.substring(0, lastSeperator + 1) + newFileName;
    return file.renameSync(newPath);
  }

  void videoPickFromCamera(BuildContext context) async {
    final XFile? photo = await _picker.pickVideo(source: ImageSource.camera);
    if (photo == null) return;
    media = File(photo.path);
    // File resultFile = File(media!.path);
    // final extension = media!.path.split('.').last;
    // print("exten"+extension.toString());
    // print(resultFile);
    // String newFileName = "mynewfilename."+extension.toString();
    // File newFileResult = changeFileNameOnlySync(resultFile, newFileName);
    // print("newName"+newFileResult.path.toString());
    Navigator.push(
        context, MaterialPageRoute(builder: (context) => VideoTrimmer(media: media!,)));
  }

  @override
  void initState() {

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async{
      final PermissionState ps = await PhotoManager.requestPermissionExtend(); // the method can use optional param `permission`.
      if (ps.isAuth) {
        // Granted
        // You can to get assets here.
        print("granded");
      } else if (ps.hasAccess) {
        print("granded+");
        // Access will continue, but the amount visible depends on the user's selection.
      } else {
        print("rejected");
        // Limited(iOS) or Rejected, use `==` for more precise judgements.
        // You can call `PhotoManager.openSetting()` to open settings for further steps.
      }
    });
    MediaPickerController().loadAlbums(widget.requestType).then(
          (value) {
        setState(() {
          albumList = value;
          print("albumcount"+albumList.length.toString());
          selectedAlbum = value[0];
          print("albumcount"+selectedAlbum!.name.toString());


        });
        //LOAD RECENT ASSETS
        MediaPickerController().loadAssets(selectedAlbum!).then(
              (value) {
            setState(() {
              assetList = value;
            });
          },
        );
      },
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorConstants.primaryColorDark,
        appBar: AppBar(
          backgroundColor: ColorConstants.primaryColorDark,
          automaticallyImplyLeading: true,
          leading: InkWell(
            onTap: (){
              Get.back();
            },
            child: Icon(
              Icons.arrow_back_ios,color: ColorConstants.secondaryColorLight,
            ),
          ),
          elevation: 0,
          title: Padding(
            padding: EdgeInsets.only(right: 3.h),
            child: DropdownButton<AssetPathEntity>(
              value: selectedAlbum,
              dropdownColor: ColorConstants.darkGery,
              isDense: false,
              isExpanded: true,
              style: GoogleFonts.ptSansCaption(
                textStyle: TextStyle(
                  color: ColorConstants.secondaryColorLight
                )
              ),
              borderRadius: BorderRadius.circular(3.h),

              icon: Icon(Icons.arrow_drop_down),
              iconSize: 3.h,
              underline: SizedBox(),
              onChanged: (AssetPathEntity? value) {
                setState(() {
                  selectedAlbum = value;
                });
                MediaPickerController().loadAssets(selectedAlbum!).then(
                      (value) {
                    setState(() {
                      assetList = value;
                    });
                  },
                );
              },
              items: albumList.map<DropdownMenuItem<AssetPathEntity>>(
                      (AssetPathEntity album) {
                    return DropdownMenuItem<AssetPathEntity>(
                      value: album,
                      // ignore: deprecated_member_use
                      child: Text("${album.name} (${album.assetCountAsync.toString()})",
                      style:  GoogleFonts.ptSansCaption(
                          textStyle: TextStyle(
                          color: ColorConstants.secondaryColorLight,
                            fontSize: 13.sp
                      )
                    ),),
                    );
                  }).toList(),
            ),
          ),
          actions: [
            GestureDetector(
              onTap: () {
                // Navigator.pop(context, selectedAssetList);
                videoPickFromCamera(context);
              },
              child: const Center(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: 15,
                  ),
                  child: Icon(Icons.camera_alt),
                ),
              ),
            ),
          ],
        ),
        // bottomNavigationBar: BottomAppBar(
        //   child: InkWell(
        //     onTap: (){
        //
        //
        //     },
        //     child: Container(
        //       height: 6.h,
        //       color: ColorConstants.primaryColorDark,
        //       child: Center(
        //         child: Text('Next',style: TextStyle(
        //           fontWeight: FontWeight.bold,
        //           fontSize: 14.sp,
        //           color: ColorConstants.secondaryColorLight
        //         ),),
        //       ),
        //     ),
        //   ),
        // ),
        body: assetList.isEmpty
            ?  Center(
          child: CircularProgressIndicator(
            color: ColorConstants.secondaryColorLight,
          ),
        )
            : GridView.builder(
          physics: const BouncingScrollPhysics(),
          itemCount: assetList.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
          ),
          itemBuilder: (context, index) {
            AssetEntity assetEntity = assetList[index];
            return Padding(
              padding: const EdgeInsets.all(2),
              child: InkWell(
                onTap: (){
                  selectAsset(assetEntity: assetEntity);
                },
                  child: assetWidget(assetEntity)),
            );
          },
        ),
      ),
    );
  }

  Widget assetWidget(AssetEntity assetEntity) => Stack(
    children: [
      Positioned.fill(
        child: Padding(
          padding: EdgeInsets.all(
              selectedAssetList.contains(assetEntity) == true ? 15 : 0),
          child: AssetEntityImage(
            assetEntity,
            isOriginal: false,
            thumbnailSize: const ThumbnailSize.square(250),
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const Center(
                child: Icon(
                  Icons.error,
                  color: Colors.red,
                ),
              );
            },
          ),
        ),
      ),
      // if (assetEntity.type == AssetType.video)
      //   const Positioned.fill(
      //     child: Align(
      //       alignment: Alignment.bottomRight,
      //       child: Padding(
      //         padding: EdgeInsets.all(10),
      //         child: Icon(
      //           Icons.add_a_photo,
      //           color: Colors.red,
      //         ),
      //       ),
      //     ),
      //   ),
      // Positioned.fill(
      //   child: Align(
      //     alignment: Alignment.topRight,
      //     child: GestureDetector(
      //       onTap: () {
      //         selectAsset(assetEntity: assetEntity);
      //       },
      //       child: Padding(
      //         padding: const EdgeInsets.all(10),
      //         child: Container(
      //           decoration: BoxDecoration(
      //             color: selectedAssetList.contains(assetEntity) == true
      //                 ? ColorConstants.primaryColorDark
      //                 : Colors.black12,
      //             shape: BoxShape.circle,
      //             border: Border.all(
      //               color: Colors.white,
      //               width: 1.5,
      //             ),
      //           ),
      //           child: Padding(
      //             padding: const EdgeInsets.all(10),
      //             child: Text(
      //               "${selectedAssetList.indexOf(assetEntity) + 1}",
      //               style: TextStyle(
      //                 color:
      //                 selectedAssetList.contains(assetEntity) == true
      //                     ? Colors.white
      //                     : Colors.transparent,
      //               ),
      //             ),
      //           ),
      //         ),
      //       ),
      //     ),
      //   ),
      // ),
    ],
  );

  void selectAsset({
    required AssetEntity assetEntity,
  }) {
    selectedAssetList.clear();
    selectedAssetList.add(assetEntity);
    if(selectedAssetList.length==0){
      CustomSnackBar().messageSnackBar(context, 'Select Video');
    }
    else if(selectedAssetList.length!=0){
      convertAssetsToFiles(selectedAssetList);
    }
    // if(selectedAssetList.length==1){
    //   if (selectedAssetList.contains(assetEntity)) {
    //     setState(() {
    //       selectedAssetList.remove(assetEntity);
    //     });
    //
    //   }
    //   else{
    //     setState(() {
    //       selectedAssetList.clear();
    //       selectedAssetList.add(assetEntity);
    //     });
    //   }
    //
    // }
    //  else if (selectedAssetList.length < widget.maxCount) {
    //   setState(() {
    //     selectedAssetList.add(assetEntity);
    //   });
    // }
  }
}