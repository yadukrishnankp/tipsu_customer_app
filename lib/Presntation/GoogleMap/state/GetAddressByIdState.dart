

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/AddressRepository.dart';
import '../../../Domain/model/get_post_list_entity.dart';

abstract class GetAddressByIdState{}


class GetAddressByIdInitial extends GetAddressByIdState{}

class GetAddressByIdLoading extends GetAddressByIdState{}

class GetAddressByIdResult extends GetAddressByIdState{
  final GetPostListEntity entity;

  GetAddressByIdResult({required this.entity});
}

class GetAddressByIdError extends GetAddressByIdState{}

class GetAddressByIdNotifier extends StateNotifier<GetAddressByIdState> {
  final Ref ref;
  final String id;
  GetPostListEntity? entity;
  AddressRepository repository=AddressRepository();
  GetAddressByIdNotifier({required this.id, required this.ref}) : super(GetAddressByIdInitial()){
    getAddressById();
  }

  getAddressById()async{
    try{
      state=GetAddressByIdLoading();
      entity= await repository.getAddressById(ref, id);
      if(entity!=null){
        state =GetAddressByIdResult(entity: entity!);
      }
    }
    catch(e){
      state=GetAddressByIdError();
      print(e);
    }
  }


}