import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/Home/state/HomeFilterState.dart';
import 'package:tipsu_user_app/Presntation/Home/state/StoryState.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';
import 'package:tipsu_user_app/widgets/FeedTileThumbnail.dart';
import 'package:tipsu_user_app/Presntation/Home/ui/StoryCircle.dart';
import 'package:tipsu_user_app/widgets/VideoPlayerWidget.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../../../Helper/MathHelper.dart';
import '../../../../utils/MathFn.dart';
import '../../../AppHome/ui/AppHome.dart';
import '../../../Cart/state/GetCartState.dart';
import '../../../ShortVideoCommon/ui/shortVideo.dart';
import '../../../ShortVideo/ui/TipsuShortVideo.dart';
import '../../../widgets/shimmer/HomeFeedShimmer.dart';
import '../../state/HomeFeedPostState.dart';
import '../FilterChip.dart';

final videoIndexProvider = StateProvider<int>((ref) {
  return 0;
});
final videoStatusProvider = StateProvider<bool>((ref) {
  return false;
});
final lastIndexProvider = StateProvider<int>((ref) {
  return 0;
});


class HomeFeed extends ConsumerStatefulWidget {
  const HomeFeed({Key? key}) : super(key: key);

  @override
  ConsumerState<HomeFeed> createState() => _HomeFeedState();
}

class _HomeFeedState extends ConsumerState<HomeFeed> {
  ScrollController? _scrollViewController;
  MathHelper? _mathHelper;
  bool _showAppbar = true;
  bool isScrollingDown = false;
  bool _visible = true;
  String? _currentItem;

  @override
  void initState() {
    _mathHelper=MathHelper();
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

    _scrollViewController = new ScrollController();
    _scrollViewController!.addListener(pagination);

    super.initState();

    // _scrollViewController!.addListener(() {
    //   if (_scrollViewController!.position.userScrollDirection ==
    //       ScrollDirection.reverse) {
    //     if (!isScrollingDown) {
    //       isScrollingDown = true;
    //       _showAppbar = false;
    //       setState(() {});
    //     }
    //   }
    //
    //   if (_scrollViewController!.position.userScrollDirection ==
    //       ScrollDirection.forward) {
    //     if (isScrollingDown) {
    //       isScrollingDown = false;
    //       _showAppbar = true;
    //       setState(() {});
    //     }
    //   }
    // });
  }

  void pagination() {
    if ((_scrollViewController!.position.pixels ==
        _scrollViewController!.position.maxScrollExtent) ) {
      print("reachedLimit"+ref.read(homeFeedPostProvider.notifier).totalPage.toString()+ref.read(homeFeedPostProvider.notifier).currentPage.toString());
      if(int.parse(ref.read(homeFeedPostProvider.notifier).totalPage)>=int.parse(ref.read(homeFeedPostProvider.notifier).currentPage)){

        ref.read(homeFeedPostProvider.notifier).getMorePost();
      }
    }
  }

  @override
  void dispose() {
    if(_scrollViewController!=null){
      _scrollViewController!.dispose();
      _scrollViewController!.removeListener(() {});

    }
    super.dispose();

  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: ColorConstants.primaryColorDark,
      onRefresh: () async {
         ref.read(homeFeedPostProvider.notifier).currentPage=await "1";
         ref.read(homeFeedPostProvider.notifier).totalPage= await "0";
         ref.read(homeFeedPostProvider.notifier).type=await "";
         ref.read(homeFeedPostProvider.notifier).interestId=await "";
         ref.read(filterProvider.notifier).onSelectChip("");
        ref.read(homeFeedPostProvider.notifier).getPost();
        ref.read(storyProvider.notifier).getPost();
      },
      child: Scaffold(
          backgroundColor: ColorConstants.primaryColorDark,
          // appBar: AppBar(
          //   centerTitle: true,
          //   toolbarHeight: 4.h,
          //   elevation: 0,
          //   backgroundColor: Colors.white,
          //   title: Container(
          //     child: IntrinsicHeight(
          //       child: Row(
          //         mainAxisAlignment: MainAxisAlignment.center,
          //         children: [
          //           Text(
          //             'Feed',
          //             style: TextStyle(color: Colors.red),
          //           ),
          //           VerticalDivider(
          //             color: Colors.black,
          //             thickness: 2,
          //           ),
          //           Text(
          //             'Menu',
          //             style: TextStyle(color: Colors.black),
          //           ),
          //         ],
          //       ),
          //     ),
          //   ),
          // ),
          body: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(left: 1.h, right: 1.h, bottom: 0),
                child: Consumer(builder: (context, ref, child) {
                  StoryState state=ref.watch(storyProvider);
                  if(state is StoryResult){
                    return AnimatedSize(
                      duration: Duration(milliseconds: 300),
                      // reverseDuration: Duration(milliseconds: 600),
                      curve: Curves.easeOut,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          height: _visible ? 14.h : 0,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: state.entity.postlist!.length,
                            itemBuilder: (context, index) {
                            return InkWell(
                              onTap: (){
                                Get.to(ShortVideo(
                                  postlist: state.entity.postlist!,
                                  index: index,),preventDuplicates: false);
                              },
                                child: StoryCircle(entity: state.entity.postlist![index]));
                          },),
                        ),
                      ),
                    );
                  }
                  return Container();
                },)
              ),
              Padding(
                padding: EdgeInsets.only(left: 2.h, right: 2.h, bottom: 1.h,top: 1.h),
                child: AnimatedSize(
                  duration: Duration(milliseconds: 300),
                  // reverseDuration: Duration(milliseconds: 600),
                  curve: Curves.easeOut,
                  child: Container(
                    height: _visible ? 3.h : 0,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text('See whats hot near you !',
                      style: GoogleFonts.ptSansCaption(
                        color: ColorConstants.secondaryColorLight,
                        fontSize: 13.sp
                      ),),
                    )
                  ),
                ),
              ),
              Container(
                child: Expanded(
                  child: Stack(
                    children: [
                      Consumer(
                        builder: (context, ref, child) {
                          HomeFeedPostState state =
                              ref.watch(homeFeedPostProvider);
                          if (state is HomeFeedPostResult) {
                            if (state.entity.response == "Success" &&
                                state.entity.postlist!.length != 0) {
                              return NotificationListener<UserScrollNotification>(
                                onNotification: (notification) {
                                  final ScrollDirection direction =
                                      notification.direction;
                                  SchedulerBinding.instance.addPostFrameCallback((timeStamp) async{
                                    await Future.delayed(Duration(milliseconds: 300));
                                    setState(() {
                                      if (direction == ScrollDirection.reverse) {

                                        _visible = false;
                                      } else if (direction ==
                                          ScrollDirection.forward) {

                                        _visible = true;
                                      }
                                    });
                                  });


                                  return true;
                                },
                                child: Container(
                                  color: ColorConstants.primaryColorDark,
                                  margin: EdgeInsets.only(left: 1.5.h, right: 1.5.h),
                                  child: MasonryGridView.count(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 1.5.h,
                                    crossAxisSpacing: 1.5.h,
                                    controller: _scrollViewController,
                                    itemCount: state.entity.postlist!.length,
                                    cacheExtent: 1000,
                                    itemBuilder: (context, index) {
                                      bool _isVisible = false;
                                      return VisibilityDetector(
                                        key: Key(index.toString()),
                                        onVisibilityChanged: (info) {
                                          if (info.visibleFraction == 1){
                                            ref.read(lastIndexProvider.notifier).state=index;
                                            ref.read(videoIndexProvider.notifier).state=index-2;
                                          }



                                        },
                                        child: GestureDetector(
                                          onLongPress: (){
                                            ref.read(videoIndexProvider.notifier).state=index;
                                          },
                                          child: Container(
                                            // height: 30.h,
                                            child: InkWell(
                                                onTap: () {
                                                  Get.to(TipsuShortVideo(
                                                    thumbnail: state.entity
                                                        .postlist![index].thumbnailurl
                                                        .toString(),
                                                    postId: state
                                                        .entity.postlist![index].id
                                                        .toString(),
                                                    rid: state
                                                        .entity.postlist![index].rid
                                                        .toString(),
                                                    rloginId: state.entity
                                                        .postlist![index].rloginid
                                                        .toString(),
                                                  ));
                                                },
                                                child: index == ref.watch(videoIndexProvider)
                                                    ?
                                                VideoPlayerWidget(
                                                        imgurl: state
                                                            .entity
                                                            .postlist![index]
                                                            .thumbnailurl
                                                            .toString(),
                                                        url: state.entity
                                                            .postlist![index].videourl
                                                            .toString(),
                                                        entity: state
                                                            .entity.postlist![index],
                                                  index: index,
                                                      )
                                                    : FeedTileThumbnail(
                                                        imgUrl: state
                                                            .entity
                                                            .postlist![index]
                                                            .thumbnailurl
                                                            .toString(),
                                                        entity: state
                                                            .entity.postlist![index],
                                                  index: index,
                                                      )
                                          ),
                                          ),
                                        ),
                                      );
                                      // return index == 3 ||
                                      //     index == 13 ||
                                      //     index == 23 ||
                                      //     index == 33 ||
                                      //     index == 43 ||
                                      //     index == 54 ||
                                      //     index == 63 ||
                                      //     index == 73 ||
                                      //     index == 83 ||
                                      //     index == 93 ||
                                      //     index == 103 ||
                                      //     index == 113 ||
                                      //     index == 123 ||
                                      //     index == 133 ||
                                      //     index == 143 ||
                                      //     index == 153 ||
                                      //     index == 164 ||
                                      //     index == 173 ||
                                      //     index == 183 ||
                                      //     index == 193 ||
                                      //     index == 203 ||
                                      //     index == 213
                                      //     ? VideoPlayerWidget(
                                      //   url: '',
                                      //   imgurl: '',
                                      // )
                                      //     : FeedTileThumbnail(
                                      //     imgUrl: posts[index].imageUrl.toString());

                                      // Container(
                                      //   child: Chewie(
                                      //     controller: chewieController,
                                      //   ),
                                      // );
                                      //   Center(
                                      //   child: _controller!.value.isInitialized
                                      //       ? AspectRatio(
                                      //     aspectRatio: _controller!.value.aspectRatio,
                                      //     child: ,
                                      //   )
                                      //       : Container(),
                                      // );
                                    },
                                  ),
                                ),
                              );
                            }
                          } else if (state is HomeFeedPostInitial ||
                              state is HomeFeedPostLoading) {
                            return Container(
                              child: HomeFeedShimmer(),
                            );
                          }
                          return Container(
                            child: HomeFeedShimmer(),
                          );
                          // Container(
                          //   margin: EdgeInsets.only(left: 1.h,right: 1.h),
                          //   child: MasonryGridView.count(
                          //     crossAxisCount: 2,
                          //     mainAxisSpacing: 1.h,
                          //     crossAxisSpacing: 1.h,
                          //     itemCount: posts.length,
                          //     cacheExtent: 1000,
                          //     itemBuilder: (context, index) {
                          //       bool _isVisible = false;
                          //       return index == 3 ||
                          //           index == 13 ||
                          //           index == 23 ||
                          //           index == 33 ||
                          //           index == 43 ||
                          //           index == 54 ||
                          //           index == 63 ||
                          //           index == 73 ||
                          //           index == 83 ||
                          //           index == 93 ||
                          //           index == 103 ||
                          //           index == 113 ||
                          //           index == 123 ||
                          //           index == 133 ||
                          //           index == 143 ||
                          //           index == 153 ||
                          //           index == 164 ||
                          //           index == 173 ||
                          //           index == 183 ||
                          //           index == 193 ||
                          //           index == 203 ||
                          //           index == 213
                          //           ? VideoPlayerWidget(
                          //         url: '',
                          //         imgurl: '',
                          //       )
                          //           : FeedTileThumbnail(
                          //           imgUrl: posts[index].imageUrl.toString());
                          //
                          //       // Container(
                          //       //   child: Chewie(
                          //       //     controller: chewieController,
                          //       //   ),
                          //       // );
                          //       //   Center(
                          //       //   child: _controller!.value.isInitialized
                          //       //       ? AspectRatio(
                          //       //     aspectRatio: _controller!.value.aspectRatio,
                          //       //     child: ,
                          //       //   )
                          //       //       : Container(),
                          //       // );
                          //     },
                          //   ),
                          // );
                        },
                      ),
                      AnimatedSize(
                        duration: Duration(milliseconds: 3),
                        curve: Curves.easeOut,
                        child: Padding(
                          padding: EdgeInsets.only(bottom: 0),
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: Padding(
                              padding: EdgeInsets.only(
                                  left: 1.h, right: 1.h, bottom: 1.h),
                              child: Container(
                                  decoration: BoxDecoration(
                                      // color: Colors.grey.withOpacity(0.8),
                                      borderRadius: BorderRadius.circular(2.h)),
                                  height: _visible ? 5.h : 0,
                                  // height: 10.h,
                                  child: Consumer(builder: (context, ref, child) {
                                    final state=ref.watch(filterProvider);
                                    if(state is FilterResult){
                                      return Container(
                                        margin: EdgeInsets.only(
                                            left: 0.5.h, right: 0.5.h),
                                        child: ListView.builder(
                                          scrollDirection: Axis.horizontal,
                                          shrinkWrap: true,
                                          itemCount: state.entity.filterlist!.length,
                                          itemBuilder: (context, index) {
                                            return FilterChipTag(selectedId: state.selected.toString(),entity: state.entity.filterlist![index],);
                                          },
                                          // physics: NeverScrollableScrollPhysics(),
                                        ),
                                      );
                                    }
                                    else if( state is  FilterInitial || state is FilterLoading || state is FilterError){
                                      return SizedBox();
                                    }
                                    return SizedBox();
                                  },)
                                  // Column(
                                  //   children: [
                                  //     Container(
                                  //         color: Colors.black38,
                                  //         child: Icon(
                                  //           Icons.close,
                                  //           color: Colors.white,
                                  //         )),
                                  //     SizedBox(
                                  //       height: 1.h,
                                  //     ),
                                  //     Center(
                                  //       child: Container(
                                  //         height: 3.5.h,
                                  //         decoration: BoxDecoration(
                                  //           borderRadius: BorderRadius.circular(
                                  //               10),
                                  //           color: Colors.black38,
                                  //         ),
                                  //         child: Row(
                                  //           mainAxisAlignment:
                                  //           MainAxisAlignment.center,
                                  //           mainAxisSize: MainAxisSize.min,
                                  //           children: [
                                  //             SizedBox(
                                  //               width: 1.h,
                                  //             ),
                                  //             Text(
                                  //               'Most rated',
                                  //               style:
                                  //               TextStyle(color: Colors.white),
                                  //             ),
                                  //             VerticalDivider(
                                  //               color: Colors.white,
                                  //               thickness: 1,
                                  //             ),
                                  //             Text(
                                  //               'Popular',
                                  //               style:
                                  //               TextStyle(color: Colors.white),
                                  //             ),
                                  //             VerticalDivider(
                                  //               color: Colors.white,
                                  //               thickness: 1,
                                  //             ),
                                  //             Text(
                                  //               'Fast Moving',
                                  //               style:
                                  //               TextStyle(color: Colors.white),
                                  //             ),
                                  //             VerticalDivider(
                                  //               color: Colors.white,
                                  //               thickness: 1,
                                  //             ),
                                  //             Text(
                                  //               'Top Discount',
                                  //               style:
                                  //               TextStyle(color: Colors.white),
                                  //             ),
                                  //             SizedBox(
                                  //               width: 1.h,
                                  //             ),
                                  //           ],
                                  //         ),
                                  //       ),
                                  //     ),
                                  //   ],
                                  // ),
                                  ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              Visibility(
                visible: ref.watch(homeFeedPostProvider.notifier).isGettingMorePost,
                  child: CircularProgressIndicator(color: ColorConstants.secondaryColorLight,))
            ],
          )),
    );
  }

// _thumbnailView(int index, WidgetRef ref) {
//   return Column(
//     children: [
//       ClipRRect(
//         borderRadius: BorderRadius.circular(15),
//         child: Image.network(
//           posts[index].imageUrl,
//           fit: BoxFit.cover,
//         ),
//       ),
//       Row(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             posts[index].title,
//             style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
//           ),
//           // GestureDetector(
//           //   onTap: () {
//           //     showModalBottomSheet(
//           //       backgroundColor: Colors.transparent,
//           //       context: context,
//           //       builder: (BuildContext context) {
//           //         return Container(
//           //           padding: const EdgeInsets.symmetric(vertical: 30),
//           //           height: MediaQuery.of(context).size.height / 2,
//           //           decoration: BoxDecoration(
//           //             color: Colors.white,
//           //             borderRadius: BorderRadius.circular(35),
//           //           ),
//           //           child: Column(
//           //             children: [
//           //               const Text(
//           //                 "Share to",
//           //                 style: TextStyle(
//           //                     fontWeight: FontWeight.bold,
//           //                     fontSize: 14),
//           //               ),
//           //               const SizedBox(
//           //                 height: 17,
//           //               ),
//           //               SizedBox(
//           //                 height: 100.0,
//           //                 child: ListView.builder(
//           //                   scrollDirection: Axis.horizontal,
//           //                   itemCount: sharePosts.length,
//           //                   itemBuilder: (context, index) {
//           //                     return SizedBox(
//           //                       width: 90,
//           //                       child: Column(children: [
//           //                         CircleAvatar(
//           //                           backgroundColor: Colors.black,
//           //                           radius: 35,
//           //                           backgroundImage: AssetImage(
//           //                             'assets/images/${sharePosts[index].imageUrl}',
//           //                           ),
//           //                         ),
//           //                         const Spacer(),
//           //                         Text(
//           //                           sharePosts[index].id,
//           //                           overflow: TextOverflow.ellipsis,
//           //                           style: const TextStyle(
//           //                               fontSize: 12,
//           //                               color: Colors.black,
//           //                               fontWeight: FontWeight.w500),
//           //                         )
//           //                       ]),
//           //                     );
//           //                   },
//           //                 ),
//           //               ),
//           //               const Padding(
//           //                 padding: EdgeInsets.symmetric(
//           //                     vertical: 7, horizontal: 15),
//           //                 child: Divider(
//           //                   color: Colors.grey,
//           //                   height: 5,
//           //                 ),
//           //               ),
//           //               const Spacer(),
//           //               Container(
//           //                 alignment: Alignment.centerLeft,
//           //                 padding: const EdgeInsets.symmetric(
//           //                     horizontal: 15),
//           //                 child: Column(
//           //                   crossAxisAlignment:
//           //                       CrossAxisAlignment.start,
//           //                   children: const [
//           //                     Text(
//           //                       "This Pin was inspired by your recent activity",
//           //                       style: TextStyle(fontSize: 14),
//           //                       textAlign: TextAlign.left,
//           //                     ),
//           //                     SizedBox(
//           //                       height: 20,
//           //                     ),
//           //                     Text(
//           //                       "Hide",
//           //                       style: TextStyle(
//           //                           fontSize: 19,
//           //                           fontWeight: FontWeight.w600),
//           //                     ),
//           //                     SizedBox(
//           //                       height: 12,
//           //                     ),
//           //                     Text(
//           //                       "Report",
//           //                       style: TextStyle(
//           //                           fontSize: 19,
//           //                           fontWeight: FontWeight.w600),
//           //                     )
//           //                   ],
//           //                 ),
//           //               ),
//           //               const Spacer(),
//           //               GestureDetector(
//           //                 onTap: () => Navigator.pop(context),
//           //                 child: Container(
//           //                   padding: const EdgeInsets.symmetric(
//           //                       vertical: 20, horizontal: 26),
//           //                   decoration: BoxDecoration(
//           //                       borderRadius:
//           //                           BorderRadius.circular(30),
//           //                       color: Colors.grey.shade300),
//           //                   child: const Text("Close",
//           //                       style: TextStyle(
//           //                           fontWeight: FontWeight.w600)),
//           //                 ),
//           //               )
//           //             ],
//           //           ),
//           //         );
//           //       },
//           //     );
//           //   },
//           //   child: const Icon(Icons.more_horiz),
//           // ),
//         ],
//       )
//     ],
//   );
// }
}

class Post {
  final String id;
  final String imageUrl;
  final String title;

  Post(
    this.id,
    this.imageUrl,
    this.title,
  );
}
