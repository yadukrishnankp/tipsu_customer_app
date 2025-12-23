import 'package:photo_manager/photo_manager.dart';

class MediaPickerController {
  Future loadAlbums(RequestType requestType) async {
    var permission = await PhotoManager.requestPermissionExtend();
    List<AssetPathEntity> albumList = [];
    albumList = await PhotoManager.getAssetPathList(
      type: requestType,
    );

    // if (permission.isAuth == true) {
    //
    // } else {
    //   // PhotoManager.openSetting();
    // }

    return albumList;
  }

  Future loadAssets(AssetPathEntity selectedAlbum) async {
    print("count"+selectedAlbum.assetCountAsync.toString());
    List<AssetEntity> assetList = await selectedAlbum.getAssetListRange(
      start: 0,
      // ignore: deprecated_member_use
      end: await selectedAlbum.assetCountAsync,
    );
    return assetList;
  }
}