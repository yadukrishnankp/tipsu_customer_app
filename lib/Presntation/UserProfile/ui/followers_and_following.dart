import 'package:flutter/material.dart';
import 'package:flutter_sticky_header/flutter_sticky_header.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import '../../../app constant/ColorConstants.dart';
import '../../../widgets/follower_tile.dart';
import '../../../widgets/following_tile.dart';
import '../../widgets/MessageText.dart';
import '../controller/followers_and_following_controller.dart';
class FollowersAndFollowing extends StatefulHookConsumerWidget {
  final String id;
  final String loginId;
  final String username;
  final bool isSelf;
  const FollowersAndFollowing({required this.isSelf, required this.username, required this.id, required this.loginId, Key? key}) : super(key: key);

  @override
  ConsumerState<FollowersAndFollowing> createState() => _FollowersAndFollowingState();
}

class _FollowersAndFollowingState extends ConsumerState<FollowersAndFollowing> {
  FollowersAndFollowingController controller=FollowersAndFollowingController();
  @override
  void initState() {
    // TODO: implement initState
    controller.getFollowers(ref, widget.id.toString(), widget.loginId.toString(),widget.isSelf);
    controller.getFolloweing(ref, widget.id.toString(), widget.loginId.toString(),widget.isSelf);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
      appBar: AppBar(
        backgroundColor: ColorConstants.primaryColorDark,
        elevation: 0,
        title: Text(widget.username,style: GoogleFonts.ptSansCaption(
          color: ColorConstants.secondaryColorLight
        ),),
        leading: InkWell(
          onTap: (){
            Get.back();
          },
          child: Icon(
            Icons.arrow_back_ios_new,
            color: ColorConstants.secondaryColorLight,
          ),
        ),
        actions: [],
      ),
      body: Container(
        child: NestedScrollView(
            // controller: _scrollViewController,
            headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
              return <Widget>[
                SliverStickyHeader(
                    sticky: false,
                    header: Container(
                      decoration: BoxDecoration(
                        color: ColorConstants.primaryColorDark,
                      ),
                      child: RefreshIndicator(
                          color: ColorConstants.primaryColorDark,
                          onRefresh: () async {
                            print("refreshing");

                          },
                          child:Container()
                      ),
                    ))
              ];
            },
            body: DefaultTabController(
              length: 2,
              child: Column(
                children: [
                  Container(color: ColorConstants.primaryColorDark,
                    child: TabBar(
                      indicatorColor:
                      ColorConstants.secondaryColorLight,
                      dividerColor: Colors.black,
                      // indicatorWeight: 1,
                      // indicatorPadding:
                      // EdgeInsets.only(left: 2.h, right: 2.h),
                      labelStyle: GoogleFonts.ptSansCaption(
                          color:
                          ColorConstants.secondaryColorLight),
                      tabs: [
                        Tab(
                          text: "Followers",
                        ),
                        Tab(
                          text: "Following",
                        )
                      ],
                    ),
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        ValueListenableBuilder(valueListenable: controller!.followerData,
                          builder: (context, value, child) {
                            if(controller!.followerLoading==true){
                              return Container(child: Center(child: MessageText(text: "Loading",),),);

                            }
                            else if(controller!.followerLoading==false){
                              if(value==null){
                                return Container(child: Center(child: MessageText(text: "Something went wrong",),),);

                              }
                              else if(value!=null){
                                if(value.response=="Success"){
                                  return Padding(
                                    padding: EdgeInsets.only(top: 1.h, left: 1.h, right: 1.h),
                                    child: ListView.builder(
                                      itemCount: value.followerslist!.length,
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemBuilder: (context, index) {
                                        return FollowerTile(entity: value.followerslist![index],
                                        uid: widget.id.toString(),
                                        uloginId: widget.loginId.toString(),);
                                        return Container(
                                          height: 4.h,
                                          color: Colors.green,
                                        );
                                      },
                                    ),
                                  );

                                }
                                else if(value.response=="Warning" || value.response=="Error"){
                                  return Container(child: Center(child: MessageText(text: value.message.toString(),),),);
                                }

                              }
                            }
                            return Container(child: Center(child: MessageText(text: "Loading",),),);
                          },),
                        ValueListenableBuilder(valueListenable: controller!.followingData,
                          builder: (context, value, child) {
                            if(controller!.followingLoading==true){
                              return Container(child: Center(child: MessageText(text: "Loading",),),);

                            }
                            else if(controller!.followingLoading==false){
                              if(value==null){
                                return Container(child: Center(child: MessageText(text: "Something went wrong",),),);

                              }
                              else if(value!=null){
                                if(value.response=="Success"){
                                  return Padding(
                                    padding: EdgeInsets.only(top: 1.h, left: 1.h, right: 1.h),
                                    child: ListView.builder(
                                      itemCount: value.followinglist!.length,
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemBuilder: (context, index) {
                                        return FollowingTile(entity: value.followinglist![index],
                                        uid: widget.id.toString(),
                                        uloginId: widget.loginId.toString(),);
                                        return Container(
                                          height: 4.h,
                                          color: Colors.green,
                                        );
                                      },
                                    ),
                                  );

                                }
                                else if(value.response=="Warning" || value.response=="Error"){
                                  return Container(child: Center(child: MessageText(text: value.message.toString(),),),);
                                }

                              }
                            }
                            return Container(child: Center(child: MessageText(text: "Loading",),),);
                          },)
                      ],
                    ),
                  ),

                ],
              ),
            ),
        ),
      ),
    );
  }
}
