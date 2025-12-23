
import 'package:cached_network_image/cached_network_image.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';

import '../../../Data/Remote/Repository/HomeFeedRepository.dart';
import '../../../Domain/model/get_post_list_entity.dart';
import '../../../app constant/ApiConstant.dart';
import 'ContentVideoScreen.dart';
import 'content_screen.dart';

class TipsuShortVideo extends StatefulHookConsumerWidget {
  final String thumbnail;
  final String postId;
  final String rid;
  final String rloginId;
  const TipsuShortVideo({required this.thumbnail, required this.postId, required this.rid, required this.rloginId, Key? key}) : super(key: key);

  @override
  ConsumerState<TipsuShortVideo> createState() => _TipsuShortVideoState();
}


class _TipsuShortVideoState extends ConsumerState<TipsuShortVideo> {
 bool isLoading=true;
 bool isError=true;
 GetPostListEntity? entity;
 HomeFeedRepository repository=HomeFeedRepository();

 String page="1";
 String totalpage="0";



 getPostDetails(String postId,String rid,String rLoginId)async{
   setState(() {
     isLoading=true;
   });
   GetPostListEntity? getPostListEntity=await repository.getPostDetails(ref, postId, rid, rLoginId,);
   setState(() {
     isLoading=false;
   });
   if(getPostListEntity!.response=="Success"){
       setState(() {
         entity=getPostListEntity;
         isError=false;
         getMorePost();
       });

   }
 }

 bool alive=false;

 toggleAlive(){
   setState(() {
     alive=!alive;
   });
 }
 addComment(int index){
   GetPostListPostlist postlist=entity!.postlist![index];
   int count=int.parse(entity!.postlist![index].commentcount.toString());
   count=count+1;
   List<GetPostListPostlist>? list=entity!.postlist;
   list![index]=postlist.copyWith(commentcount:count.toString() );
   setState(() {
     entity=entity!.copyWith(postlist:list);
   });
 }
 removeComment(int index){
   GetPostListPostlist postlist=entity!.postlist![index];
   int count=int.parse(entity!.postlist![index].commentcount.toString());
   count=count-1;
   List<GetPostListPostlist>? list=entity!.postlist;
   list![index]=postlist.copyWith(commentcount:count.toString() );
   setState(() {
     entity=entity!.copyWith(postlist:list);
   });
 }

 addLike(int index){
   GetPostListPostlist postlist=entity!.postlist![index];
   int count=int.parse(entity!.postlist![index].likescount.toString());
   count=count+1;
   List<GetPostListPostlist>? list=entity!.postlist;
   list![index]=postlist.copyWith(likescount:count.toString(),liked:true );
   setState(() {
     entity=entity!.copyWith(postlist:list);
   });
 }
 removeLike(int index){
   GetPostListPostlist postlist=entity!.postlist![index];
   int count=int.parse(entity!.postlist![index].likescount.toString());
   if(count!=0){
     count=count-1;
   }
   List<GetPostListPostlist>? list=entity!.postlist;
   list![index]=postlist.copyWith(likescount:count.toString(),liked:false );
   setState(() {
     entity=entity!.copyWith(postlist:list);
   });
 }

 getMorePost()async{
   try{
     print("gettingmorepost");
     List<GetPostListPostlist>? oldData=entity!.postlist;
     GetPostListEntity? moreEntity=await repository.getPostList(ref,page);
     if(moreEntity!.response=="Success"){
       setState(() {
         page=moreEntity.nextpage.toString();
         totalpage=moreEntity.totalPages.toString();
         List<GetPostListPostlist>? newData=moreEntity!.postlist;
         print("oldCount"+entity!.postlist!.length.toString());
         entity= entity!.copyWith(postlist: [...oldData!,...newData!]);
         print("newCount"+entity!.postlist!.length.toString());
       });
     }

   }
   catch(e){
     print(e);
   }
 }
 @override
  void initState() {
    // TODO: implement initState
   WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
     getPostDetails(widget.postId, widget.rid, widget.rloginId);
   });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
      body: Container(
        child: (isError==true || isLoading==true)?Container(
            child: Center(
              child: Container(
                // height: 100.h,
                color: Colors.black,
                width: 100.w,
                child: CachedNetworkImage(
                  // color: Colors.black,
                    errorWidget: (context, url, error) {
                      return Container(
                        child: Container(
                          height: double.infinity,
                          width: double.infinity,
                          child: Center(child: CircularProgressIndicator(
                            color: ColorConstants.secondaryColorLight,
                          ),),
                          // color: Colors.black,
                        ),
                      );
                    },
                    fit: BoxFit.fill,
                    imageUrl: ApiConstant.BASE_URL + widget.thumbnail,
                    placeholder: (context, url) => Container(
                      height: 50.h,
                      child: CachedNetworkImage(
                        imageUrl: ApiConstant.BASE_URL + widget.thumbnail,
                      ),
                      width: double.infinity,
                      color: Colors.black,
                    )),
              ),
            )):Container(
          child:
          // PreloadPageView.builder(
          //   scrollDirection: Axis.vertical,
          //   preloadPagesCount: 1,
          //   itemCount: state.entity.postlist!.length,
          //   itemBuilder: (BuildContext context, int index) =>
          //       ContentScreen(
          //         thumbnail: state.entity.postlist![index].thumbnailurl
          //             .toString(),
          //         entity: state.entity.postlist![index],
          //       ),
          //   controller: PreloadPageController(initialPage: 0,viewportFraction: 1.0),
          //   onPageChanged: (int position) {
          //     print('page changed. current: $position');
          //   },
          // )
          TipsuShortVideoState(
              entity: entity!,
              addLike: addLike,
              removeLike: removeLike,
              addComment: addComment,
              removeComment: removeComment,
              alive: alive,
              toggleAlive: toggleAlive,
              child:Swiper(
            physics: AlwaysScrollableScrollPhysics(),
            itemBuilder: (BuildContext context, int index) {
              print("indexnumber" + index.toString());
              return ContentVideoScreen(
                thumbnail:entity!.postlist![index].thumbnailurl
                    .toString(),
                entity: entity!.postlist![index],
                index: index,
              );
            },
            itemCount:entity!.postlist!.length,
            scrollDirection: Axis.vertical,
            loop: false,
            onIndexChanged: (index){
              print("currentpage"+index.toString()+"total"+entity!.postlist!.length.toString());
              if(entity!.postlist!.length-index==3){
                getMorePost();
              }
            },
          )),
        )
      ),
    );
  }
}

class TipsuShortVideoState extends InheritedWidget{

  final GetPostListEntity entity;
  final Widget child;
  final Function addLike;
  final Function removeLike;
  final Function addComment;
  final Function removeComment;
  final bool alive;
  final Function toggleAlive;

  TipsuShortVideoState({required this.alive, required this.toggleAlive, required this.addComment, required this.removeComment, required this.removeLike, required this.addLike, Key? key, required this.entity, required this.child}) : super(key:key,child: child);

  static TipsuShortVideoState? of(BuildContext context){
    return (context.dependOnInheritedWidgetOfExactType<TipsuShortVideoState>());
  }
  @override
  bool updateShouldNotify(covariant InheritedWidget oldWidget) {
    // TODO: implement updateShouldNotify

    return true;
  }

}
