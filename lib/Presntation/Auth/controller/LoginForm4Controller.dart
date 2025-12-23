import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

final profileImageProvider=StateNotifierProvider<ProfileImageNotifier,ProfileImageState>((ref) => ProfileImageNotifier());
final bioProvider = StateProvider<TextEditingController>((ref) {
  return TextEditingController();
});
@immutable
abstract class ProfileImageState{

}

class ProfileImageNull extends ProfileImageState{}
class ProfileImageNotNull extends ProfileImageState{
  final File file;

  ProfileImageNotNull({required this.file});

}

class ProfileImageNotifier extends StateNotifier<ProfileImageState>{
  ProfileImageNotifier():super(ProfileImageNull());

  File? media;
  final ImagePicker _picker = ImagePicker();

  void imagePickFromGallery(BuildContext context,WidgetRef ref) async {
    final XFile? photo = await _picker.pickImage(source: ImageSource.gallery);
    if (photo == null) return;
    media = File(photo.path);
    if(photo!=null){
      state=ProfileImageNotNull(file:media! );
    }

    print("link"+media!.path.toString());


  }

}
class LoginForm4Controller{

}