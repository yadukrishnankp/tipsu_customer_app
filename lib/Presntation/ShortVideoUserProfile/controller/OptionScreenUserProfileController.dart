// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
//
// import '../../../Data/Remote/Repository/CartRepository.dart';
// import '../../../Domain/model/res_mess_entity.dart';
// import '../../../Domain/model/user_profile_entity.dart';
// import '../../Cart/state/GetCartState.dart';
// import '../../Dialog/CustomDialog.dart';
// import '../../Dialog/CustomSnackBar.dart';
//
// class OptionScreenUserProfileController{
//   final UserProfileSelfpostdtl entity;
//
//   OptionScreenUserProfileController({required this.entity});
//
//   CartRepository repository = CartRepository();
//
//   addToCart(WidgetRef ref,BuildContext context) async {
//     try {
//       if (entity.status == "Active") {
//         ResMessEntity? resMessEntity=await repository.addCart(
//             ref,
//             entity.rloginid.toString(),
//             entity.rid.toString(),
//             entity.foodid.toString(),
//             entity.id.toString(),
//             entity.price.toString(),
//             "1",
//             "0");
//         if(resMessEntity!.response=="Success" && resMessEntity.message=="Added successfully"){
//           // CustomSnackBar().messageSnackBar(context,resMessEntity.message.toString());
//           CustomDialog().addedToCartDialog(context);
//
//           ref.read(getcartProvider.notifier).getCart();
//         }
//         else if(resMessEntity.response=="Success" && resMessEntity.message=="Item already exist in cart"){
//           // CustomSnackBar().messageSnackBar(context,resMessEntity.message.toString());
//           CustomDialog().messageDialog(context, resMessEntity.message.toString());
//
//         }
//       } else if (entity.status == "Inactive") {
//         CustomDialog().messageDialog(context, "Currently Not Accepting Any Orders");
//
//         // CustomSnackBar().messageSnackBar(context,"Currently Not Accepting Any Orders");
//       }
//     } catch (e) {
//       print(e.toString());
//     }
//   }
// }