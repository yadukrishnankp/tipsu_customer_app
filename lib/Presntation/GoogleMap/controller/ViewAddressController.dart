import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tipsu_user_app/Data/Local/SharedPreferenceUser.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/AddressRepository.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomSnackBar.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';

import '../../../Domain/model/get_address_list_entity.dart';
import '../../../Domain/model/res_mess_entity.dart';
import '../../Cart/state/GetCartState.dart';
import '../../Home/state/FetchLocationState.dart';
import '../state/GetAddressListState.dart';

final defaultAddressProvider = StateProvider<GetAddressListAddresslist>((ref) {
  ref.watch(bearerProvider);
  return GetAddressListAddresslist();
});
final addreesSelectStatusProvider = StateProvider<bool>((ref) {
  return false;
});


class ViewAddressController {
  AddressRepository repository = AddressRepository();

 Future<void> setDefaultAddress(GetAddressListAddresslist entity, WidgetRef ref)async {
    print("addressselected"+entity.apartmentAddress.toString());
    SharedPreferenceUser preferenceUser=SharedPreferenceUser();
    LatLng position=await LatLng(double.parse(entity.lat.toString()), double.parse(entity.long.toString()));
    await ref.read(locationProvider.notifier).getAddressDetails(position);
    ref
        .read(defaultAddressProvider.notifier)
        .state = entity;
    ref
        .read(addreesSelectStatusProvider.notifier)
        .state = true;
    preferenceUser.saveAddress(entity);
    ref.read(getcartProvider.notifier).getCart();
  }

  void deleteAddress(BuildContext context, WidgetRef ref, String id) async {
    CustomDialog().loadingDialog(context);
    ResMessEntity? entity = await repository.deleteAddressById(ref, id);
    Navigator.of(context).pop();
    if (entity!.response == "Success") {
      // CustomSnackBar().messageSnackBar(context, 'Successfully deleted');
      ref.read(getAddressListProvider.notifier).getAddress();
      CustomDialog().successDialog(context, 'Address deleted successfully', 'pop');
    }
    else if(entity.response=="Warning"|| entity.response=="Error"){
      CustomDialog().messageDialog(context, entity.message.toString());
      // CustomSnackBar().messageSnackBar(context, entity.message.toString());

    }
  }
}