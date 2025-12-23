import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tipsu_user_app/Presntation/UserProfile/ui/user_profile_screen_copy.dart';
import 'package:tipsu_user_app/Presntation/search/state/user_search_state.dart';

import '../../../app constant/ColorConstants.dart';
import '../../../widgets/user_profile_tile.dart';
import '../../OnBoard/controller/SplashScreenController.dart';
import '../../UserProfile/ui/other_profile.dart';
import '../../widgets/MessageText.dart';
class UserSearchResults extends StatefulHookConsumerWidget {
  const UserSearchResults({Key? key}) : super(key: key);

  @override
  ConsumerState<UserSearchResults> createState() => _UserSearchResultsState();
}

class _UserSearchResultsState extends ConsumerState<UserSearchResults> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
      body: Consumer(builder: (context, ref, child) {
        SearchUserState state=ref.watch(searchUserProvider);
        if(state is SearchUserResult){
          if(state.entity!=null && state.entity.response=="Success"){
            if(state.entity.userlist!.length!=0){
              return ListView.builder(
                itemCount: state.entity.userlist!.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: (){
                      if(ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString()==
                          state.entity.userlist![index].loginid.toString()){
                          Get.to(UserProfileScreenCopy(),preventDuplicates: false);


                      }
                      else{
                        Get.to(OtherProfile(userId: state.entity.userlist![index].id.toString(),
                            loginId: state.entity.userlist![index].loginid.toString()),preventDuplicates: false);
                      }
                    },
                      child: UserProffileTile(entity: state.entity.userlist![index],));
                },);
            }
          }
          else{
            return Container(child: Center(child: MessageText(text: state.entity.message.toString(),)));
          }
        }
        else if(state is SearchUserLoading){
          return Container(child: Center(child: MessageText(text: "Loading",)));
        }
        else if(state is SearchUserInitial){
          return Container(child: Center(child: MessageText(text: "Search Users",)));
        }
        return Container(child: Center(child: MessageText(text: "Something went wrong",)));

      },),
    );
  }
}
