


import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/AddressRepository.dart';

import '../../../Domain/model/get_address_list_entity.dart';
import '../../../Domain/model/get_post_list_entity.dart';
import '../../../Domain/model/res_mess_entity.dart';
import '../../OnBoard/controller/SplashScreenController.dart';

final getAddressListProvider = StateNotifierProvider.autoDispose<GetAddressListNotifier,GetAddressListState >((ref) {
  ref.watch(bearerProvider);
  return GetAddressListNotifier(ref: ref);
});

abstract class GetAddressListState{}

class GetAddressListInitial extends GetAddressListState{}

class GetAddressListLoading extends GetAddressListState{}

class GetAddressListResult extends GetAddressListState{
  final GetAddressListEntity entity;

  GetAddressListResult({required this.entity});
}

class GetAddressError extends GetAddressListState{}

class GetAddressListNotifier extends StateNotifier<GetAddressListState> {
  final Ref ref;
  GetAddressListEntity? entity;
  AddressRepository repository=AddressRepository();

  GetAddressListNotifier({required this.ref}) : super(GetAddressListInitial()){
    getAddress();
  }

  getAddress()async{
  try{
    state=GetAddressListLoading();
    entity= await repository.getAddress(ref);
    if(entity!=null){
      state =GetAddressListResult(entity: entity!);
    }
  }
  catch(e){
    state=GetAddressError();
    print(e);
  }
  }


}