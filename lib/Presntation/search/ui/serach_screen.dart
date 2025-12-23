import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_sticky_header/flutter_sticky_header.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/search/state/user_search_state.dart';
import 'package:tipsu_user_app/Presntation/search/ui/restuarant_search_results.dart';
import 'package:tipsu_user_app/Presntation/search/ui/user_search_results.dart';
import '../../../app constant/ColorConstants.dart';
import '../../../app constant/CustomText.dart';
import '../../AppHome/ui/AppHome.dart';
import '../../Cart/state/GetCartState.dart';
import '../state/food_search_state.dart';
import '../state/reataurant_search_state.dart';
import 'food_search_results.dart';
class SearchScreen extends StatefulHookConsumerWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  List<String> searchList = [
    "Restaurant",
    "User",
    "Food",
  ];
  TextEditingController textEditingController=TextEditingController();
  ValueNotifier<String> selectedItem=ValueNotifier("Restaurant");

  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if(ref.read(cartVisibleProvider.notifier).state==true){
        ref.read(fabVisibilityProvider.notifier).state=true;
        if(ref.read(containerVisibleProvider)){
          ref.read(containerVisibleProvider.notifier).state=true;
        }
        else{
          ref.read(containerVisibleProvider.notifier).state=false;
        }
      }
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final search=useState(false);
    return Scaffold(
      resizeToAvoidBottomInset : false,
      backgroundColor: ColorConstants.primaryColorDark,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: ColorConstants.primaryColorDark,
        title: BoldText('Search'),
        centerTitle: true,
        automaticallyImplyLeading: false,
        // leading: Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black),
      ),
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            SliverStickyHeader(
                sticky: false,
                header:           Column(
                  children: [
                    Container(
                      color: ColorConstants.primaryColorDark,
                      child: Padding(
                        padding: EdgeInsets.only(left: 2.h, right: 2.h, bottom: 2.h),
                        child: TextFormField(
                          controller: textEditingController,
                            style: TextStyle(fontSize: 14.sp, color: Colors.white),
                            onChanged: (value) {
                              if(value.length!=0){
                                search.value=true;
                                if(selectedItem.value=="Restaurant"){
                                  ref.read(searchRestaurantProvider.notifier).getSearchResult(ref, value.toString());
                                }
                                else if(selectedItem.value=="User"){
                                  ref.read(searchUserProvider.notifier).getSearchResult(ref, value.toString());
                                }
                                else if(selectedItem.value=="Food"){
                                  ref.read(searchFoodProvider.notifier).getSearchResult(ref, value.toString());
                                }
                              }
                            },
                            decoration: InputDecoration(
                              hintText: "search restaurants, users and foods",
                                hintStyle: GoogleFonts.ptSansCaption(color: Colors.grey,fontSize: 11.sp),
                                contentPadding:
                                EdgeInsets.only(top: 0.1.h, bottom: 0.1.h),
                                prefixIcon: Icon(
                                  Icons.search,
                                  color: Colors.white,
                                ),
                               suffixIcon:  search.value==true?  InkWell(
                                 onTap: (){
                                   search.value=false;
                                   textEditingController.clear();
                                   if(selectedItem.value=="Restaurant"){
                                     ref.read(searchRestaurantProvider.notifier).reset();
                                   }
                                   else if(selectedItem.value=="User"){
                                     ref.read(searchUserProvider.notifier).reset();
                                   }
                                   else if(selectedItem.value=="Food"){
                                     ref.read(searchFoodProvider.notifier).reset();
                                   }
                                 },
                                 child: Icon(
                                   Icons.close,
                                   color: Colors.white,
                                 ),
                               ):SizedBox(),
                                filled: true,
                                fillColor: ColorConstants.darkGery,

                                // Set border for enabled state (default)
                                enabledBorder: OutlineInputBorder(
                                  borderSide:
                                  const BorderSide(width: 0, color: Colors.black),
                                  borderRadius: BorderRadius.circular(3.h),
                                ),
                                // Set border for focused state
                                focusedBorder: OutlineInputBorder(
                                  borderSide:
                                  const BorderSide(width: 3, color: Colors.black),
                                  borderRadius: BorderRadius.circular(3.h),
                                ))),
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 2.h, right: 2.h),
                      child: Wrap(
                        // list of length 3
                        children: List.generate(
                          searchList.length,
                              (int index) {
                            // choice chip allow us to
                            // set its properties.
                            return Padding(
                              padding: EdgeInsets.only(
                                left: 1.h,
                                right: 1.h,
                              ),
                              child: Container(
                                child: ChoiceChip(
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(2.h),
                                    side: BorderSide.none
                                  ),
                                  backgroundColor: searchList[index] == selectedItem.value
                                      ? ColorConstants.darkGery
                                      : ColorConstants.primaryColorDark,
                                  padding: EdgeInsets.all(8),
                                  label: Container(
                                    child: Padding(
                                      padding: EdgeInsets.only(left: 1.h, right: 1.h),
                                      child: Text(
                                        searchList[index],
                                        style: TextStyle(
                                            color: searchList[index] == selectedItem.value
                                                ? ColorConstants.secondaryColorLight
                                                : ColorConstants.secondaryColorLight),
                                      ),
                                    ),
                                  ),
                                  // color of selected chip
                                  selectedColor: ColorConstants.appThemeColorRed,

                                  // selected chip value
                                  selected: selectedItem.value == index,
                                  // onselected method
                                  onSelected: (bool selected) {
                                    setState(() {
                                      selectedItem.value = selected ? searchList[index] : '';
                                    });
                                  },
                                ),
                              ),
                            );
                          },
                        ).toList(),
                      ),
                    )                  ],
                )
            )
          ];
        },
        body:ValueListenableBuilder(builder: (context, value, child) {
          if(value=="Restaurant"){
            return  RestaurantSearchResults();
          }
          else if(value=="User"){
            return UserSearchResults();
          }
          else if(value=="Food") {
            return FoodSearchResults();
          }
          return Container();
        }, valueListenable: selectedItem,),
      ),
    );


  }


}
