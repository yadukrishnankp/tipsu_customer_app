import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/post_inter_repo.dart';
import 'package:tipsu_user_app/Data/Remote/firebase/FirebaseAuthRepository.dart';
import 'package:tipsu_user_app/Domain/model/chat_post_entity.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';
import 'package:tipsu_user_app/Presntation/ShortVideo/ui/TipsuShortVideo.dart';
import 'package:tipsu_user_app/app%20constant/ApiConstant.dart';
import '../../../Domain/model/message.dart';
import '../../../Helper/MyDateUtil.dart';
import '../../../app constant/ColorConstants.dart';

class MessageCard extends StatefulHookConsumerWidget {
  final MessageModel entity;
  const MessageCard({required this.entity, Key? key}) : super(key: key);

  @override
  ConsumerState<MessageCard> createState() => _MessageCardState();
}

class _MessageCardState extends ConsumerState<MessageCard> {
  String username="";
  String title="";
  String url="";
  PostInterRepository repository=PostInterRepository();
  bool getval=false;
  ChatPostEntity? entity;

  @override
  void initState() {
    // TODO: implement initState
    // WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
    //   getPost();
    // });

    if(widget.entity.type==Type.file){
      if(getval==false){
        print('helooo');
        getPost();
      }
    }


    super.initState();

  }

  getPost()async{
     entity=await repository.getChatPost(ref, widget.entity.msg.toString());
    print('helooo'+widget.entity.msg.toString());
    if(entity!=null && entity!.response=="Success"){
      if(entity!.postdetails!.length!=0){
        setState(() {
          getval=true;
          username=entity!.postdetails![0].username.toString();
          title=entity!.postdetails![0].title.toString();
          url=entity!.postdetails![0].thumbnailurl.toString();
        });
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 10, right: 10, top: 0, bottom: 0),
      child: Container(
        child: widget.entity.fromId == ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString()
            ? _senderCard()
            : _recieverCard(),
      ),
    );
  }


 Widget postCard(){
    return Container(
      height: 25.h,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(3.h),
        color: ColorConstants.darkGery
      ),
      child:  InkWell(
        onTap: () {
          Get.to(TipsuShortVideo(postId:widget.entity.msg.toString() ,
              rid:entity!.postdetails![0].rid.toString(),
              rloginId: entity!.postdetails![0].rloginid.toString(),
              thumbnail: entity!.postdetails![0].thumbnailurl.toString()),
              preventDuplicates: false
          );
        },
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(3.h),
            color: Colors.grey,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(3.h),
            child: CachedNetworkImage(
              imageUrl: ApiConstant.BASE_URL+url.toString(),
              height: 100,
              width: 100,
              fit: BoxFit.cover,
              errorWidget: (context, url, error) => Container(color: Colors.grey,),
              placeholder: (context, url) => Center(
                child: CircularProgressIndicator(
                  color: ColorConstants.secondaryColorLight,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _recieverCard() {
    if(widget.entity.read.isEmpty){
      FirebaseAuthRepository.updateMessageReadStatus(widget.entity,ref);
    }
    return Column(
      children: [
        Row(children: [
          Expanded(
            flex:widget.entity.type==Type.file? 1:3,
            child:widget.entity.type==Type.file? postCard():
            Container(
              child: Row(children: [
                Flexible(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                        decoration: BoxDecoration(
                            color: Colors.grey,
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(20),
                                topRight: Radius.circular(20),
                                bottomRight: Radius.circular(20),
                                bottomLeft: Radius.circular(5))),
                        child: Padding(
                          padding: EdgeInsets.only(
                              left: 10, right: 10, top: 10, bottom: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                child: Text(
                                  widget.entity.msg ,
                                  style: GoogleFonts.ptSansCaption(
                                    color: ColorConstants.secondaryColorLight,
                                      height: 1.1
                                  ),
                                  overflow: TextOverflow.visible,
                                ),
                              ),
                              SizedBox(
                                height: 2,
                              ),
                            ],
                          ),
                        )),
                  ),
                )
              ]),
            ),
          ),
          Expanded(flex:widget.entity.type==Type.file? 2:1, child: Container()),
        ]),
        Container(
          child: Row(
            children: [
              // Flexible(
              //   child: Icon(
              //     Icons.done_all,
              //     size: 12,
              //   ),
              // ),
              Flexible(
                child: Padding(
                  padding: EdgeInsets.only(top: 0.2.h),
                  child: Text(
                    MyDateUtil.getFormattedTime(context: context, time: widget.entity.sent),
                    style: TextStyle(fontSize: 10,color: Colors.grey),
                  ),
                ),
              )
            ],
          ),
        )
      ],
    );
  }

  Widget _senderCard() {
    return Column(
      children: [
        Row(children: [
          Expanded(flex:widget.entity.type==Type.file? 2:1, child: Container()),
          Expanded(
            flex:widget.entity.type==Type.file? 1:3,
            child:widget.entity.type==Type.file? postCard()
           : Container(
              child: Row(children: [
                Flexible(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                        decoration: BoxDecoration(
                            color: ColorConstants.darkGery,
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(20),
                                topRight: Radius.circular(20),
                                bottomRight: Radius.circular(5),
                                bottomLeft: Radius.circular(20))),
                        child: Padding(
                          padding: EdgeInsets.only(
                              left: 10, right: 10, top: 10, bottom: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                child: Text(
                                  widget.entity.msg,
                                  style: GoogleFonts.ptSansCaption(
                                      color: ColorConstants.secondaryColorLight,
                                      height: 1.1
                                  ),
                                  overflow: TextOverflow.visible,
                                ),
                              ),
                              SizedBox(
                                height: 2,
                              ),
                            ],
                          ),
                        )),
                  ),
                )
              ]),
            ),
          ),
        ]),
        Container(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Flexible(
                child: Icon(
                  Icons.done_all,
                  size: 12,
                  color: widget.entity.read==''?Colors.grey:Colors.blue,
                ),
              ),
              Flexible(
                child: Padding(
                  padding: EdgeInsets.only(top: 0.2.h),
                  child: Text(
                    MyDateUtil.getFormattedTime(context: context, time: widget.entity.sent),
                    style: TextStyle(fontSize: 10,color: Colors.grey),
                  ),
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
