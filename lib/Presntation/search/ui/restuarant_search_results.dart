import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';
import 'package:tipsu_user_app/Presntation/UserProfile/ui/other_profile.dart';
import 'package:tipsu_user_app/Presntation/UserProfile/ui/restaurant_profile_copy.dart';
import 'package:tipsu_user_app/Presntation/search/state/reataurant_search_state.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';

import '../../../widgets/restaurant_profile_tile.dart';
import '../../widgets/MessageText.dart';
class RestaurantSearchResults extends StatefulHookConsumerWidget {
  const RestaurantSearchResults({Key? key}) : super(key: key);

  @override
  ConsumerState<RestaurantSearchResults> createState() => _RestaurantSearchResultsState();
}

class _RestaurantSearchResultsState extends ConsumerState<RestaurantSearchResults> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
      body: Consumer(builder: (context, ref, child) {
        SearchRestaurantState state=ref.watch(searchRestaurantProvider);
        if(state is SearchRestaurantResult){
          if(state.entity!=null && state.entity.response=="Success"){
            if(state.entity.restlist!.length!=0){
              return ListView.builder(
                itemCount: state.entity.restlist!.length,
                itemBuilder: (context, index) {
                return InkWell(
                  onTap: (){
                    if(ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString()==
                    state.entity.restlist![index].loginid.toString()){
                      Get.to(RestaurantProfileCopy,preventDuplicates: false);
                    }
                    else{
                      Get.to(OtherProfile(userId: state.entity.restlist![index].id.toString(),
                          loginId: state.entity.restlist![index].loginid.toString()),preventDuplicates: false);
                    }
                  },
                    child: RestaurantProfileTile(entity: state.entity.restlist![index],));
              },);
            }
          }
          else{
           return Container(child: Center(child: MessageText(text: state.entity.message.toString(),)));
          }
        }
        else if(state is SearchRestaurantLoading){
          return Container(child: Center(child: MessageText(text: "Loading",)));
        }
        else if(state is SearchRestaurantInitial){
          return Container(child: Center(child: MessageText(text: "Search Restaurant",)));
        }
        return Container(child: Center(child: MessageText(text: "Something went wrong",)));

      },),
    );
  }
}
