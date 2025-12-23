import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:tipsu_user_app/Helper/MathHelper.dart';
import 'package:tipsu_user_app/Presntation/Cart/controller/CartController.dart';
import 'package:tipsu_user_app/app%20constant/ApiConstant.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';
import '../../Cart/ui/cart_bottom_sheet.dart';
import '../../ShortVideoCommon/ui/shortVideo.dart';
import '../../ShortVideoProductSingle/ui/TipsuShortProductSingle.dart';
import '../../widgets/MessageText.dart';
import '../controller/product_single_view_controller.dart';
import '../state/GetFoodSingleState.dart';

class ProductSingleView extends StatefulHookConsumerWidget {
  final String rid;
  final String rlogId;
  final String foodId;
  final String name;

  const ProductSingleView({
    required this.name,
      Key? key, required this.rid, required this.rlogId, required this.foodId})
      : super(key: key);

  @override
  ConsumerState<ProductSingleView> createState() => _ProductSingleViewState();
}

class _ProductSingleViewState extends ConsumerState<ProductSingleView> {
  int activeIndex = 0;
  final urlImages = [
    'https://www.bing.com/ck/a?!&&p=90d0c2fd6568436bJmltdHM9MTY4NzQ3ODQwMCZpZ3VpZD0yMjY5YWE2Mi1jMGQzLTZkMjAtM2I0ZC1iYjQ5YzE3ZTZjZmYmaW5zaWQ9NTUzNw&ptn=3&hsh=3&fclid=2269aa62-c0d3-6d20-3b4d-bb49c17e6cff&u=a1L2ltYWdlcy9zZWFyY2g_cT1CdXJnZXIgaW1hZ2UgYmxhY2sgYmFja2dyb3VuXGQmRk9STT1JUUZSQkEmaWQ9RDAxNUUyRDVGMTcxN0UyRjdDMDNGQUZFMDlERkY1QTNFMzFDNUFEQg&ntb=1',
    'https://thumbs.dreamstime.com/b/burger-fire-black-background-site-burger-fire-black-background-site-171834849.jpg',
    'https://th.bing.com/th/id/OIP.gFJvKzzKhOJ3bfnaZYbmagHaHZ?pid=ImgDet&w=1080&h=1079&rs=1',
  ];

  CartController cartController=CartController();
  ScrollController? _scrollViewController;

  
  ProductSingleViewController productSingleViewController=ProductSingleViewController();
  final GlobalKey secondComponentKey = GlobalKey();

  @override
  void initState() {
    // TODO: implement initState
    _scrollViewController = new ScrollController();
    setState(() {
      productSingleViewController.getFoodSingle(ref, widget.rid.toString(), widget.rlogId.toString(), widget.foodId.toString());
      productSingleViewController.getPost(widget.rid, widget.rlogId, ref,widget.foodId);
    });
    _scrollViewController!.addListener(pagination);

    super.initState();
  }

  void pagination() {
    if ((_scrollViewController!.position.pixels ==
        _scrollViewController!.position.maxScrollExtent) ) {
      if(productSingleViewController!.selfPostPage.toString()!="null" && productSingleViewController!.selfPostTotalPage.toString()!="null"){
        if(int.parse(productSingleViewController!.selfPostTotalPage.toString())>=int.parse(productSingleViewController!.selfPostPage.toString())){
          productSingleViewController!.getMorePost(widget.rid.toString(), widget.rlogId.toString(), ref,widget.foodId.toString());
        }
      }
     
    }
  }

  @override
  void dispose() {
    if (_scrollViewController != null) {
      _scrollViewController!.dispose();
      _scrollViewController!.removeListener(() {});
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final restName=useState("");
    return Scaffold(
        appBar: AppBar(
          backgroundColor: ColorConstants.primaryColorDark,
          centerTitle: true,
          title: Text(restName.value,style: GoogleFonts.ptSansCaption(
            color: ColorConstants.secondaryColorLight
          ),),
          leading: InkWell(
            onTap: (){
              Get.back();
            },
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: ColorConstants.secondaryColorLight,
            ),
          ),
        ),
        backgroundColor: ColorConstants.primaryColorDark,
        body: SingleChildScrollView(
          controller: _scrollViewController,
          child: Column(
            children: [
              ValueListenableBuilder(valueListenable: productSingleViewController.loading,
                  builder: (context, value, child) {
                if(value==false){
                  return             ValueListenableBuilder(valueListenable: productSingleViewController.foodEntity,
                    builder: (context, value, child) {
                      if(value.response=="Success"){
                        return      Column(

                          children: [
                            Container(
                              height: 40.h,
                              width: double.infinity,
                              child: CachedNetworkImage(
                                fit: BoxFit.cover,
                                imageUrl: ApiConstant.BASE_URL +
                                    value.foodlist![0].imageurl.toString(),
                                errorWidget: (context, url, error) {
                                  return Container(
                                    child: Center(
                                      child: Icon(Icons.image_not_supported_outlined,color: ColorConstants.secondaryColorLight,),
                                    ),
                                  );
                                },
                              ),
                            ),
                            // SizedBox(
                            //   // height: 1.h,
                            //   child: Center(
                            //     child: Padding(
                            //       padding: EdgeInsets.only(top: 2.h),
                            //       child: AnimatedSmoothIndicator(
                            //         activeIndex: activeIndex,
                            //         count: urlImages.length,
                            //         effect: ExpandingDotsEffect(
                            //             dotWidth: 10,
                            //             dotHeight: 10,
                            //             activeDotColor: Colors.grey,
                            //             dotColor: Colors.black),
                            //       ),
                            //     ),
                            //   ),
                            // ),
                            SizedBox(
                              height: 1.h,
                            ),
                            // SizedBox(
                            //   height: 10,
                            // ),
                            Padding(
                              padding: EdgeInsets.only(top: 2.h, left: 2.h),
                              child: Column(
                                children: [
                                  Align(
                                    alignment: Alignment.topLeft,
                                    child: Text(
                                      value.foodlist![0].foodname.toString(),
                                      style: GoogleFonts.ptSansCaption(
                                          textStyle: TextStyle(
                                              fontSize: 13.sp,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.white)),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 1.h,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Container(
                                    child: Padding(
                                      padding: EdgeInsets.only(left: 2.h),
                                      child: Align(
                                        alignment: Alignment.centerLeft,
                                        child: Container(
                                          // height: 2.2.h,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(10),
                                            color: const Color(0xff44444C),
                                          ),

                                          child: Container(
                                            margin: EdgeInsets.all(1.h),
                                            child: Text(
                                              value.foodlist![0].categoryname.toString(),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: GoogleFonts.ptSansCaption(
                                                  textStyle: TextStyle(
                                                      fontSize: 12.sp,
                                                      color: Colors.white,
                                                      fontWeight: FontWeight.w400)),
                                            ),
                                          ),
                                          //   fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: EdgeInsets.only(left: 1.h,right: 2.h),
                                    height: 3.h,
                                    width: 3.h,
                                    child:productSingleViewController.veg==true? Image.asset('Assets/veg.png',):Image.asset('Assets/nonveg.png',))
                              ],
                            ),
                            Padding(
                              padding: EdgeInsets.only(left: 2.h, right: 2.h,top: 1.h),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      value.isdeals=="Yes" &&
                                          value.deals![0].offertype=="Flat"?
                                          Text(
                                            MathHelper().getPercentageAmount(double.parse(value.deals![0].flatamount.toString()), ref)+ " Rs ",
                                            style: GoogleFonts.ptSansCaption(
                                                textStyle: TextStyle(
                                                    fontSize: 13.sp,
                                                    color: Color(0xff379237),
                                                    fontWeight: FontWeight.w400)),
                                          ): value.isdeals=="Yes" && value.deals![0].offertype=="Dis"?
                                          Text(
                                            MathHelper().getDiscountAmount(double.parse(value.foodlist![0].price.toString()),double.parse(value.deals![0].discountpercentage.toString()), ref)+ " Rs",
                                            style: GoogleFonts.ptSansCaption(
                                                textStyle: TextStyle(
                                                    fontSize: 13.sp,
                                                    color: Color(0xff379237),
                                                    fontWeight: FontWeight.w400)),
                                          ): value.isdeals=="Yes" && value.deals![0].offertype=="Buy"?Text(
                                            MathHelper().getPercentageAmount(double.parse(value.foodlist![0].price.toString()), ref)+ " Rs",
                                            style: GoogleFonts.ptSansCaption(
                                                textStyle: TextStyle(
                                                    fontSize: 13.sp,
                                                    color: Color(0xff379237),
                                                    fontWeight: FontWeight.w400)),
                                          )
                                      :Text(
                                        MathHelper().getPercentageAmount(double.parse(value.foodlist![0].price.toString()), ref)+ " Rs",
                                        style: GoogleFonts.ptSansCaption(
                                            textStyle: TextStyle(
                                                fontSize: 13.sp,
                                                color: Color(0xff379237),
                                                fontWeight: FontWeight.w400)),
                                      ),
                                      (value.isdeals=="Yes")&&
                                          (value.deals![0].offertype=="Flat"||value.deals![0].offertype=="Dis")? Text(
                                        MathHelper().getPercentageAmount(double.parse(value.foodlist![0].price.toString()), ref)+ " Rs",
                                        style: GoogleFonts.ptSansCaption(
                                            textStyle: TextStyle(
                                              decoration: TextDecoration.lineThrough,
                                                decorationColor: Colors.red,
                                                decorationThickness: 2,
                                                fontSize: 11.sp,
                                                color: Colors.grey,
                                                fontWeight: FontWeight.w400)),
                                      ):SizedBox(),
                                     value.isdeals=="Yes"? Text(
                                       value.deals![0].offertype=='Dis'?'Discount of ${value.deals![0].discountpercentage.toString()} % \n Minimum order value ${value.deals![0].minordervalue.toString()} Rs':
                                       value.deals![0].offertype=="Flat"?'Flat offer   ':
                                       'Buy one get one ( ${value.deals![0].buyquantity.toString()})',
                                        style: GoogleFonts.ptSansCaption(
                                            textStyle: TextStyle(
                                                // decoration: TextDecoration.lineThrough,
                                                // decorationColor: Colors.red,
                                                // decorationThickness: 2,
                                                fontSize: 11.sp,
                                                color: Colors.grey,
                                                fontWeight: FontWeight.w400)),
                                      ):SizedBox(),
                                    ],
                                  ),
                                  Container(
                                    // key: secondComponentKey,
                                    child: ElevatedButton(
                                        onPressed: () {
                                          showModalBottomSheet(
                                            backgroundColor: Colors.transparent,
                                            isScrollControlled: true,
                                            context: context,
                                            builder: (_) => CartBottomSheet(
                                              foodId: value.foodlist![0].id.toString(),
                                              rid: value.foodlist![0].rid.toString(),
                                              rLoginId: value.foodlist![0].rloginId.toString(),
                                              postId: "",
                                              screen: "other",
                                              cartId: "",
                                            ),
                                          );
                                          // cartController.addToCart(ref, context, widget.rlogId, widget.rid, widget.foodId, '0', value.foodlist![0].price.toString());
                                        },
                                        style: ElevatedButton.styleFrom(
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                BorderRadius.circular(2.h)),
                                            backgroundColor: ColorConstants.secondaryColorLight
                                        ),
                                        child: Text("Add To Cart",
                                          style: GoogleFonts.ptSansCaption(
                                              color: ColorConstants.primaryColorDark
                                          ),)),
                                  )

                                ],
                              ),
                            ),
                            SizedBox(
                              height: 2.h,
                            ),
                            Padding(
                              padding: EdgeInsets.only(left: 2.h),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "Description",
                                  style: GoogleFonts.ptSansCaption(
                                      textStyle: TextStyle(
                                        color: ColorConstants.secondaryColorLight,
                                        fontSize: 12.sp,
                                      )),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(left: 2.h, right: 2.h, top: 1.h),
                              child: Container(
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    value.foodlist![0].description.toString() ,
                                    style: GoogleFonts.ptSansCaption(
                                        textStyle: TextStyle(
                                          color: ColorConstants.secondaryColorLight,
                                          fontSize: 10.sp,
                                        )),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 2.h,
                            ),
                            Padding(
                              padding: EdgeInsets.only(left: 2.h),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "Related Posts",
                                  style: GoogleFonts.ptSansCaption(
                                      textStyle: TextStyle(
                                        color: ColorConstants.secondaryColorLight,
                                        fontSize: 12.sp,
                                      )),
                                ),
                              ),
                            ),

                            SizedBox(
                              height: 2.h,
                            )

                            // _buildItemsWidgets(),
                          ],
                        );

                      }
                      else if(value.response=="Warning" || value.response=="Error"){
                        return Container(
                          child: Center(
                              child: MessageText(text: "Something went wrong",)
                          ),
                        );
                      }
                      return Container(
                        child: Center(
                            child: MessageText(text: "Something went wrong",)
                        ),
                      );
                    },);

                }
                else if(value==true){
                  return Container(
                    child: Center(
                        child: CircularProgressIndicator(color: ColorConstants.secondaryColorLight,)
                    ),
                  );
                }
                    return Container();
                  },),
           ValueListenableBuilder(valueListenable: productSingleViewController!.selfPostData,
    builder: (context, value, child) {
      if(productSingleViewController!.selfPostLoading==true){
          return Container(child: Center(child: MessageText(text: "Loading",),),);

      }
      else if(productSingleViewController!.selfPostLoading==false){
          if(value==null){
            return Container(child: Center(child: MessageText(text: "Something went wrong",),),);

          }
          else if(value!=null){
            if(value.response=="Success"){
              return Padding(
                padding: EdgeInsets.only(top: 1.h, left: 1.h, right: 1.h),
                child: GridView.builder(
                  itemCount: value.postlist!.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 1,
                      crossAxisSpacing: 4.0,
                      mainAxisSpacing: 4.0),
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        Get.to(ShortVideo(
                          postlist: value.postlist!,
                          index: index,),preventDuplicates: false);
                      },
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(1.h),
                        child: CachedNetworkImage(
                          imageUrl: ApiConstant.BASE_URL+value.postlist![index].thumbnailurl.toString(),
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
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


    ],
          ),
        )
    );
  }

  Widget buildImage(String urlImage, int index) => Container(
        decoration: BoxDecoration(
          // borderRadius: BorderRadius.circular(10),
          image: DecorationImage(
            image: NetworkImage(urlImage),
            fit: BoxFit.cover,
          ),
        ),
        child: Row(
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 3.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                      padding: EdgeInsets.only(top: 5.5.h),
                      child: InkWell(
                        onTap: () {
                          Get.back();
                        },
                        child: Icon(
                          Icons.arrow_back_ios,
                          color: Colors.white,
                        ),
                      )),
                  SizedBox(
                    height: .5.h,
                  ),
                ],
              ),
            ),
            const Spacer(),
            Padding(
              padding: EdgeInsets.only(right: 3.h, top: 5.5.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: InkWell(
                      onTap: () {},
                      child: Icon(
                        Icons.add_shopping_cart_outlined,
                        color: Colors.white,
                        // size: 4.h,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          ],
        ),

        // margin: EdgeInsets.symmetric(horizontal: 12),
      );

  Widget buildIndicator() => Padding(
        padding: EdgeInsets.only(top: 2.h),
        child: AnimatedSmoothIndicator(
          activeIndex: activeIndex,
          count: urlImages.length,
          effect: ExpandingDotsEffect(
              dotWidth: 10,
              dotHeight: 10,
              activeDotColor: Colors.grey,
              dotColor: Colors.black),
        ),
      );

  Widget _buildItemsWidgets() {
    return GridView.count(
      crossAxisCount: 3,
      childAspectRatio: 0.83,
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      children: [
        for (int i = 1; i < 8; i++)
          Container(
            margin: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(20)),
            child: InkWell(
              onTap: () {},
              child: Image.asset(
                "Assets/burg.$i.jpeg",
                fit: BoxFit.cover,
              ),
            ),
          ),
      ],
    );
  }
}
