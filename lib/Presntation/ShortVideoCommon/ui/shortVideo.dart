 import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../Domain/model/get_post_list_entity.dart';
import '../../../Domain/model/self_post_entity.dart';
import '../../ShortVideo/ui/content_screen.dart';
import '../controller/contentVideoController.dart';
import '../controller/short_video_controller.dart';
import 'contentVideo.dart';
class ShortVideo extends StatefulHookConsumerWidget {
 final  List<SelfPostPostlist> postlist;
 final  int index;
   const ShortVideo({required this.postlist, required this.index, Key? key}) : super(key: key);

   @override
   ConsumerState<ShortVideo> createState() => _ShortVideoState();
 }

 class _ShortVideoState extends ConsumerState<ShortVideo> {


   late List<Widget> _list=[];
     List<SelfPostPostlist>? posts;
   ShortVideoController? shortVideoController;
   PageController controller = PageController(
       initialPage:0
   );
   bool alive=false;

   toggleAlive(){
     setState(() {
       alive=!alive;
     });
   }

   addComment(int index){
     SelfPostPostlist postlist=posts![index];
     int count=int.parse(posts![index].commentcount.toString());
     count=count+1;
     List<SelfPostPostlist>? list=posts;
     list![index]=postlist.copyWith(commentcount:count.toString() );
     setState(() {
       posts=list;
     });
   }
   removeComment(int index){
     SelfPostPostlist postlist=posts![index];
     int count=int.parse(posts![index].commentcount.toString());
     count=count-1;
     List<SelfPostPostlist>? list=posts;
     list![index]=postlist.copyWith(commentcount:count.toString() );
     setState(() {
       posts=list;
     });
   }

   addLike(int index){
     SelfPostPostlist postlist=posts![index];
     int count=int.parse(posts![index].likescount.toString());
     count=count+1;
     List<SelfPostPostlist>? list=posts;
     list![index]=postlist.copyWith(likescount:count.toString(),liked:true );
     setState(() {
       posts=list;
     });
   }
   removeLike(int index){
     SelfPostPostlist postlist=posts![index];
     int count=int.parse(posts![index].likescount.toString());
     count=count-1;
     List<SelfPostPostlist>? list=posts;
     list![index]=postlist.copyWith(likescount:count.toString(),liked:false );
     setState(() {
       posts=list;
     });
   }
   @override
   void initState() {
     // TODO: implement initState

     // widget.postlist.forEach((element) {
     // });

     setState(() {
       posts=widget.postlist;
     });
     shortVideoController=ShortVideoController(list: _list);
     for(int i=0;i<widget.postlist.length;i++){
       shortVideoController!.videoList.add(ContentVideo(entity: posts![i],thumbnail: posts![i].thumbnailurl.toString(),shortVideoController: shortVideoController!,index: i,));
     }

     WidgetsBinding.instance.addPostFrameCallback((_) {
       if(controller.hasClients){
         controller.jumpToPage(widget.index);
       }

     });



     super.initState();
   }
   @override
   Widget build(BuildContext context) {
     return Container(child:
     ShortVideoState(
       postlist: posts!,
       addLike: addLike,
       removeLike: removeLike,
       addComment: addComment,
       removeComment: removeComment,
       alive: alive,
       toggleAlive: toggleAlive,
       child: PageView(
           controller: controller,
           scrollDirection: Axis.vertical,
           children: shortVideoController!.videoList!
       ),
     ),
     );
   }
 }

 class ShortVideoState extends InheritedWidget{
   final  List<SelfPostPostlist> postlist;
   final Widget child;
   final Function addLike;
   final Function removeLike;
   final Function addComment;
   final Function removeComment;
   final bool alive;
   final Function toggleAlive;
   ShortVideoState({required this.alive, required this.toggleAlive, required this.addComment, required this.removeComment, required this.removeLike, required this.addLike, Key? key, required this.postlist, required this.child}) : super(key:key,child: child);
   static ShortVideoState? of(BuildContext context){
     return (context.dependOnInheritedWidgetOfExactType<ShortVideoState>());
   }
  @override
  bool updateShouldNotify(covariant InheritedWidget oldWidget) {
    return true;
  }

 }
