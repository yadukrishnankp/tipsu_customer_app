import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../app constant/ColorConstants.dart';
import '../../../widgets/food_list_tile.dart';
import '../../Cart/ui/cart_bottom_sheet.dart';
import '../../OnBoard/controller/SplashScreenController.dart';
import '../../RestaurentMenu/ui/ProductSingleView.dart';
import '../../widgets/MessageText.dart';
import '../state/food_search_state.dart';
class FoodSearchResults extends StatefulWidget {
  const FoodSearchResults({Key? key}) : super(key: key);

  @override
  State<FoodSearchResults> createState() => _FoodSearchResultsState();
}

class _FoodSearchResultsState extends State<FoodSearchResults> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
      body: Consumer(builder: (context, ref, child) {
        SearchFoodState state=ref.watch(searchFoodProvider);
        if(state is SearchFoodResult){
          if(state.entity!=null && state.entity.response=="Success"){
            if(state.entity.foodlist!.length!=0){
              return ListView.builder(
                itemCount: state.entity.foodlist!.length,
                itemBuilder: (context, index) {
                  return InkWell(
                      onTap: (){
                        Get.to(ProductSingleView(
                          foodId: state.entity.foodlist![index].id.toString(),
                          rlogId: state.entity.foodlist![index].rloginId.toString(),
                          rid: state.entity.foodlist![index].rid.toString(),
                          name:state.entity.foodlist![index].foodname.toString() ,
                        ),preventDuplicates: false);
                      },
                      child: FoodListTile(entity: state.entity.foodlist![index],));
                },);
            }
          }
          else{
            return Container(child: Center(child: MessageText(text: state.entity.message.toString(),)));
          }
        }
        else if(state is SearchFoodLoading){
          return Container(child: Center(child: MessageText(text: "Loading",)));
        }
        else if(state is SearchFoodInitial){
          return Container(child: Center(child: MessageText(text: "Search Foods",)));
        }
        return Container(child: Center(child: MessageText(text: "Something went wrong",)));

      },),
    );
  }
}
