//
//
// import 'package:flutter_riverpod/flutter_riverpod.dart';
//
// import '../../../Data/Remote/Repository/RestaurantMenuRepository.dart';
// import '../../../Domain/model/get_food_single_entity.dart';
//
// final getFoodSingleProvider = StateNotifierProvider.autoDispose.family<GetFoodSingleNotifier,GetFoodSingleState,GetFoodSingleFamily >((ref,family) {
//   return GetFoodSingleNotifier(ref: ref,family: family);
// });
//
//
// abstract class GetFoodSingleState{}
//
// class GetFoodInitial extends GetFoodSingleState{}
//
// class GetFoodLoading extends GetFoodSingleState{}
//
// class GetFoodResult extends GetFoodSingleState{
//   final GetFoodSingleEntity entity;
//
//   GetFoodResult({required this.entity});
// }
//
// class GetFoodSingleNotifier extends StateNotifier<GetFoodSingleState> {
//   final Ref ref;
//   final GetFoodSingleFamily family;
//   GetFoodSingleEntity? entity;
//   RestaurantMenuRepository repository=RestaurantMenuRepository();
//   GetFoodSingleNotifier({required this.ref, required this.family}) : super(GetFoodInitial()){
//     getFoodSingle();
//   }
//
//   getFoodSingle()async{
//     try{
//       state=GetFoodLoading();
//       entity=await repository.getFoodSingle(ref, family.rid, family.rloginId, family.foodId);
//       if(entity!=null && entity!.response=="Success"){
//         state=GetFoodResult(entity: entity!);
//       }
//     }
//     catch(e){
//
//     }
//   }
//
// }
//
// class GetFoodSingleFamily{
//   final String rid;
//   final String rloginId;
//   final String foodId;
//
//   GetFoodSingleFamily({required this.rid, required this.rloginId, required this.foodId});
// }