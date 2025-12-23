import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tipsu_user_app/Presntation/widgets/MessageText.dart';

import '../../../app constant/ColorConstants.dart';
import '../state/SearchResultState.dart';
import 'RestaurantTileSearch.dart';

class SearchResults extends StatefulHookConsumerWidget {
  final String categoryId;
  const SearchResults({required this.categoryId, Key? key}) : super(key: key);

  @override
  ConsumerState<SearchResults> createState() => _SearchResultsState();
}

class _SearchResultsState extends ConsumerState<SearchResults> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        backgroundColor:ColorConstants.primaryColorDark,
        appBar: AppBar(
          centerTitle: true,
          elevation: 0,
          leading: InkWell(
            onTap: (){
              Get.back();
            },
            child: Icon(
              Icons.arrow_back_ios,
              color: ColorConstants.secondaryColorLight,
            ),
          ),
          // iconTheme: IconThemeData(
          //   color: Colors.black, //change your color here
          // ),
          backgroundColor: ColorConstants.primaryColorDark,
          title: Text(
            "Search results",
            style: GoogleFonts.ptSansCaption(
                textStyle: TextStyle(
                    color: ColorConstants.secondaryColorLight,
                    fontWeight: FontWeight.w400
                )
            ),
          ),
        ),
        body:Consumer(
          builder: (context, ref, child) {
            final state=ref.watch(searchResultProvider(widget.categoryId.toString()));
            if(state is SearchResultResults){
              if(state.entity.response=="Success"&& state.entity.restaurantlist!.length!=0){
                return ListView.builder(
                  itemCount: state.entity.restaurantlist!.length,
                  itemBuilder: (context, index) {
                    return RestaurantTileSearch(
                      entity:state.entity.restaurantlist![index],
                    );
                },);
              }
              else {
                return Container(
                  child: Center(
                    child: MessageText(text: state.entity.message.toString(),),
                  ),
                );
              }
            }
            else if(state is SearchResultInitial || state is SearchResultLoading){
              return Container(
                child: Center(
                  child: CircularProgressIndicator(
                    color: ColorConstants.secondaryColorLight,
                  ),
                ),
              );
            }

            return Container(
              child: Center(
                child: CircularProgressIndicator(
                  color: ColorConstants.secondaryColorLight,
                ),
              ),
            );


        },)
    );
  }
}
