import 'dart:convert';
import 'dart:io';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:number_to_words_english/number_to_words_english.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phonepe_payment_sdk/phonepe_payment_sdk.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/Cart/controller/CartController.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';
import 'Domain/model/get_cart_entity.dart';
import 'app constant/ColorConstants.dart';
import 'package:http/http.dart' as http;

class PhonePePayment extends StatefulHookConsumerWidget {
  final GetCartEntity cartEntity;
  final String total;
  final String deliveryCharge;
  const PhonePePayment({required this.cartEntity, required this.total, required this.deliveryCharge, Key? key}) : super(key: key);

  @override
  ConsumerState<PhonePePayment> createState() => _PhonePePaymentState();
}

class _PhonePePaymentState extends ConsumerState<PhonePePayment> {
  CartController cartController=CartController();
  String environment="PRODUCTION";
  String appId="a155cd8b34a946278338299da19fb7de";
  String merchantId="M22O3B5OSKZC5";
  bool enableLogging=false;
  String checkSum="";
  String saltKey="aab02701-6fd3-4359-b672-56d843a008af";
  String saltIndex="1";
  String callBackUrl="https://webhook.site/6eb8ce5a-3b7b-496e-b7a7-81758746e4de";
  String body="";
  String apiEndPoint="/pg/v1/pay";
  Object? result;
  int amountPay=0;



  String merchaanTransactionId="";
  String transactionId="";
  String amount="";
  String state="";
  String responseCode="";
  String paymenttype="";
  String utr="";
  String cardType="";
  String bankTransactionId="";
  String pgAuthorizationCode="";
  String arn="";
  String bankId="";
  String brn="";
  String message="";
  String pgTransactionId="";
  String pgServiceTransactionId="";
  double totalDouble=0.0;
  double totalRound =0;


  TextEditingController textEditingController=TextEditingController();


  resetValues(){
    merchaanTransactionId="";
    transactionId="";
    amount="";
    state="";
    responseCode="";
    paymenttype="";
    utr="";
    cardType="";
    bankTransactionId="";
    pgAuthorizationCode="";
    arn="";
    bankId="";
    brn="";
    message="";
    pgTransactionId="";
    pgServiceTransactionId="";
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    phonePeInIt();
    totalDouble=double.parse(widget.total.toString());
    totalRound=totalDouble.roundToDouble();
    amountPay=totalRound.toInt()*100;

    cartController.foodList.clear();
    widget.cartEntity.cartlist!.forEach((element) {
      Map<String, dynamic> json = {
        "foodid": element.foodid.toString(),
        "postid": element.postid.toString(),
        "postuid": element.uid,
        "postuloginid": element.uloginid.toString(),
        "qty": element.qty.toString(),
        "price": element.price.toString(),
        "isqty":element.isqty.toString(),
        "isaddons":element.isaddons.toString(),
        "cartid":element.id.toString()
      };
      cartController.foodList.add(json);
    });



  }

  addOrder()async{
    List<Map<String,dynamic>>paymentList=await [
      {
        "merchantId":merchantId,
        "message":message,
        "merchantTransactionId":merchaanTransactionId,
        "transactionId":transactionId,
        "amount":amount,
        "state":state,
        "responseCode":responseCode,
        "paymenttype":paymenttype,
        "utr":utr,
        "cardType":cardType,
        "pgTransactionId":pgTransactionId,
        "bankTransactionId":bankTransactionId,
        "pgAuthorizationCode":pgAuthorizationCode,
        "arn":arn,
        "bankId":bankId,
        "brn":brn,
        "pgServiceTransactionId":pgServiceTransactionId
      }
    ];
    cartController.addOrder(context, ref, widget.cartEntity.restaurantdetails![0].rid.toString(),
        widget.cartEntity.restaurantdetails![0].rloginid.toString(),
        widget.total.toString(),
        widget.cartEntity.deliverylist![0].pickupreferenceid.toString(),
        widget.cartEntity.deliverylist![0].dropreferenceid.toString(),
        widget.deliveryCharge.toString(),
      paymentList
    );

  }

  checkStatus() async {
    try {
      CustomDialog().paymentDialog(context, 'message');
      String url =
          "https://api.phonepe.com/apis/hermes/pg/v1/status/$merchantId/$merchaanTransactionId"; //Test


      String concatenatedString =
          "/pg/v1/status/$merchantId/$merchaanTransactionId$saltKey";

      var bytes = utf8.encode(concatenatedString);
      var digest = sha256.convert(bytes);
      String hashedString = digest.toString();

      //  combine with salt key
      String xVerify = "$hashedString###$saltIndex";

      Map<String, String> headers = {
        "Content-Type": "application/json",
        "X-MERCHANT-ID": merchantId,
        "X-VERIFY": xVerify,
      };


      await http.get(Uri.parse(url), headers: headers).then((value) async{
        Navigator.of(context).pop();
        Map<String, dynamic> res = jsonDecode(value.body);
        print(value.body.toString());
        print(value.statusCode.toString());
        print(res.toString());
        // CheckStatusEntity? entity=CheckStatusEntity.fromJson(res);
        try {
          // if(entity.success==true && entity.code=="PAYMENT_SUCCESS"){
          //   Navigator.of(context).pop();
          //   CustomDialog().orderSuccessDialog(context);
          // }
          if (res["code"] == "PAYMENT_SUCCESS" &&
              res['data']['responseCode'] == "SUCCESS") {
            transactionId=res['data']['transactionId'].toString();
            amount=res['data']['amount'].toString();
            state=res['data']['state'].toString();
            message=res['message'].toString();
            responseCode=res['data']['responseCode'].toString();
            paymenttype=res['data']['paymentInstrument']['type'].toString();
            if(res['data']['paymentInstrument']['type'].toString()=="UPI"){
              utr=res['data']['paymentInstrument']['utr'].toString();
              addOrder();
              Future.delayed(Duration(seconds: 4)).then((value) => Navigator.of(context).pop());

            }
            else if(res['data']['paymentInstrument']['type'].toString()=="CARD"){
              cardType=res['data']['paymentInstrument']['cardType'].toString();
              pgTransactionId=res['data']['paymentInstrument']['pgTransactionId'].toString();
              arn=res['data']['paymentInstrument']['arn'].toString();
              bankId=res['data']['paymentInstrument']['bankId'].toString();
              brn=res['data']['paymentInstrument']['brn'].toString();
              addOrder();
              Future.delayed(Duration(seconds: 4)).then((value) => Navigator.of(context).pop());
            }
            else   if(res['data']['paymentInstrument']['type'].toString()=="NETBANKING"){
              pgTransactionId=res['data']['paymentInstrument']['pgTransactionId'].toString();
              pgServiceTransactionId=res['data']['paymentInstrument']['pgServiceTransactionId'].toString();
              bankId=res['data']['paymentInstrument']['bankId'].toString();
              await addOrder();
              print('adorderfinish');
              Future.delayed(Duration(seconds: 4)).then((value) => Navigator.of(context).pop());
              print('autobackcalled');


            }






            // Navigator.of(context).pop();
            Fluttertoast.showToast(msg: res["message"]);
          }
          else if(res["code"] == "PAYMENT_PENDING"){
            checkStatus();
          }
          else if(res["code"] == "PAYMENT_ERROR"){

            CustomDialog().messageDialog(context, "Payment Failed");
            Fluttertoast.showToast(msg:"Payment Failed");
          }
          else{
            CustomDialog().messageDialog(context, res["code"].toString());
            Fluttertoast.showToast(msg:res["code"].toString());
          }
        } catch (e) {
          Navigator.of(context).pop();
          Fluttertoast.showToast(msg:" Something went wrong");
        }
      });
    } catch (e) {
      Navigator.of(context).pop();
      Fluttertoast.showToast(msg:" Error");
    }
  }

  void getPackageSignatureForAndroid() {
    if (Platform.isAndroid) {
      PhonePePaymentSdk.getPackageSignatureForAndroid()
          .then((packageSignature) => {
        setState(() {
          result = 'getPackageSignatureForAndroid - $packageSignature';
          textEditingController.text=packageSignature.toString();
          print(packageSignature.toString());
        })
      })
          .catchError((error) {
        handleError(error);
        return <dynamic>{};
      });
    }
  }
  void phonePeInIt() {
    PhonePePaymentSdk.init(environment, appId, merchantId, enableLogging)
        .then((val) => {
      setState(() {
        result = 'PhonePe SDK Initialized - $val';
      })
    })
        .catchError((error) {
      handleError(error);
      return <dynamic>{};
    });
  }

  getCheckSum(){
    merchaanTransactionId=ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString()+DateTime.now().millisecondsSinceEpoch.toString();
    final requestData={
      "merchantId": merchantId,
      "merchantTransactionId": merchaanTransactionId,
      "merchantUserId": "90223250",
      "amount": amountPay,
      "mobileNumber": "9999999999",
      "callbackUrl": callBackUrl,
      "paymentInstrument": {"type": "PAY_PAGE"}
    };
    String base64Body=base64.encode(utf8.encode(json.encode(requestData)));
    checkSum='${sha256.convert(utf8.encode(base64Body+apiEndPoint+saltKey)).toString()}###$saltIndex';
    return base64Body;
  }

  void startPgTransaction()async{
    try {
      var response = PhonePePaymentSdk.startPGTransaction(
          body, callBackUrl, checkSum, {}, apiEndPoint, "");
      response
          .then((val)async {

        if (val != null) {
          String status = val['status'].toString();
          String error = val['error'].toString();
          print("paymentstatus"+status+error.toString()+val.toString());

          if (status == 'SUCCESS') {
            result = "Flow complete - status : SUCCESS";
            await checkStatus();
          } else {
            result =
            "Flow complete - status : $status and error $error";
          }
        } else {
          result = "Flow Incomplete";
        }

      })
          .catchError((error) {
        handleError(error);
        return <dynamic>{};
      });
    } catch (error) {
      handleError(error);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     backgroundColor: ColorConstants.primaryColorDark ,
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 2.h,right: 2.h,bottom: 2.h),
        child: SizedBox(
          height: 5.h,
          child: ElevatedButton(
            child: Padding(
              padding: EdgeInsets.only(
                left: 3.h,
                right: 3.h,
              ),
              child: Text(
                "Pay Now",
                style: TextStyle(
                    color:
                    ColorConstants.primaryColorDark,
                    fontSize: 13.sp),
              ),
            ),
            style: ElevatedButton.styleFrom(
                backgroundColor: ColorConstants.secondaryColorLight,
                shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(3.h)),
                textStyle: TextStyle(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.bold,
                    color:
                    ColorConstants.primaryColorDark)),
            onPressed: () async{
              body=await getCheckSum().toString();
              // CustomDialog().paymentDialog(context, 'message');
              startPgTransaction();
              // getPackageSignatureForAndroid();
            },
          ),
        ),
      ),
      appBar:AppBar(
        centerTitle: true,
        title: Text(
          'Payment',
          style: TextStyle(color: ColorConstants.secondaryColorLight),
        ),
        backgroundColor: ColorConstants.primaryColorDark,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: ColorConstants.secondaryColorLight,
          ),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: Column(
        children: [
          Expanded(
            flex: 1,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    setState(() {

                    });
                  },
                  child: Text(totalRound.toString(),style: GoogleFonts.ptSansCaption(
                    color: ColorConstants.secondaryColorLight,
                    fontSize: 30.sp,
                    fontWeight: FontWeight.bold
                  ),),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 2.h,right: 2.h,top: 0.5.h),
                  child: Text(NumberToWordsEnglish.convert(totalRound.round()).toString()+" Ruppes only",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.ptSansCaption(
                    color: Colors.grey,
                    fontSize: 10.sp
                  ),),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 1.h,right: 1.h,top: 0.5.h),
                  child: Text("Do not close this app or page while payment processing",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.ptSansCaption(
                    color: ColorConstants.secondaryColorLight
                  ),),
                ),
                // Padding(
                //   padding: EdgeInsets.only(left: 1.h,right: 1.h,top: 0.5.h),
                //   child: Text(result.toString(),
                //     textAlign: TextAlign.center,
                //     style: GoogleFonts.ptSansCaption(
                //         color: ColorConstants.secondaryColorLight
                //     ),),
                // ),
                // Text(result.toString(),style: TextStyle(
                //   color: Colors.white
                // ),)

              ],
            ),
          ),
          Expanded(child: Container())
        ],
      ),
    );
  }

  void handleError(error) {
    setState(() {
      result={"error":error};
    });
  }
}


