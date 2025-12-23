import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/AddPostRepository.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomSnackBar.dart';

import '../../../Domain/model/restaurant_list_entity.dart';

final getRestaurantProvider =
    StateNotifierProvider.autoDispose<GetRestaurantNotifier, GetRestaurantState>((ref) {

  return GetRestaurantNotifier(ref: ref);
});

abstract class GetRestaurantState {}

class GetRestaurantInitial extends GetRestaurantState {}

class GetRestaurantLoading extends GetRestaurantState {}

class GetRestaurantResult extends GetRestaurantState {
  final RestaurantListEntity entity;

  GetRestaurantResult({required this.entity});
}

class GetRestaurantError extends GetRestaurantState {}

class GetRestaurantNotifier extends StateNotifier<GetRestaurantState> {
  GetRestaurantNotifier({required this.ref})
      : super(GetRestaurantInitial()) {
    get();
  }

  final Ref ref;

  AddPostRepository repository = AddPostRepository();

  RestaurantListEntity? entity;

  get() async {
    try {
      state =GetRestaurantLoading();
      entity=await repository.getRestaurantList(ref);
      if (entity!=null) {
        state = GetRestaurantResult(entity: entity!);
      }
    } catch (e) {
      state = GetRestaurantError();
    }
  }
}
