import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get/get.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomSnackBar.dart';
import '../../../Data/Remote/firebase/FirebaseAuthRepository.dart';
import '../../../app constant/ColorConstants.dart';
import '../controller/LoginScreenController.dart';
import 'EmailConfirmation.dart';
import 'LoginOrSignup.dart';

class Login extends StatefulHookConsumerWidget {
  Login({Key? key}) : super(key: key);


  @override
  ConsumerState<Login> createState() => _LoginState();
}

class _LoginState extends ConsumerState<Login> {
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  FocusNode passWordFocusNode=FocusNode();
  FocusNode emailFocusNode=FocusNode();
  LoginScreenController _controller = LoginScreenController();
  bool _obsecure=true;


  final formGlobalKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    // final _obsecure = useState(true);
    return WillPopScope(
      onWillPop: () async {
        Get.back();
        return true;
      },
      child: Container(
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          backgroundColor: ColorConstants.primaryColorDark,
          body:
              ListView(
                // physics: const NeverScrollableScrollPhysics(),
                children: [
                  SizedBox(
                    height: 20.h,
                  ),
                  Container(
                    margin: EdgeInsets.only(left: 3.h, right: 3.h),
                    height: 60.h,
                    decoration: BoxDecoration(
                        color: ColorConstants.secondaryColorLight,
                        borderRadius: BorderRadius.circular(2.h)),
                    child: Form(
                      key: formGlobalKey,
                      child: Column(
                        children: [
                          SizedBox(
                            height: 2.h,
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                              left: 2.h,
                              top: 4.h,
                            ),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Email',
                                style: GoogleFonts.ptSansCaption(
                                    fontSize: 17.sp,
                                    fontWeight: FontWeight.w400,
                                    color: ColorConstants.primaryColorDark),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 2.h, right: 2.h),
                            child: TextFormField(
                              focusNode: emailFocusNode,
                                validator: (value) {
                                  if (value.toString().isEmpty) {
                                    return "Enter email";
                                  } else {
                                    return null;
                                  }
                                },
                                controller: usernameController,
                                keyboardType: TextInputType.emailAddress,
                                style: GoogleFonts.ptSansCaption(
                                    color: ColorConstants.primaryColorDark),
                                decoration: InputDecoration(
                                    hintText: 'Type your email',
                                    hintStyle: GoogleFonts.ptSansCaption(
                                        color: Colors.grey),
                                    contentPadding:
                                        EdgeInsets.only(bottom: 0, top: 1.h),
                                    enabledBorder: UnderlineInputBorder(
                                      borderSide: BorderSide(
                                          color: ColorConstants
                                              .secondaryColorLight), //<-- SEE HERE
                                    ),
                                    focusedBorder: UnderlineInputBorder(
                                      borderSide: BorderSide(
                                          color: ColorConstants
                                              .primaryColorDark), //<-- SEE HERE
                                    ))),
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                              left: 2.h,
                              top: 4.h,
                            ),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Password',
                                style: GoogleFonts.ptSansCaption(
                                    fontSize: 17.sp,
                                    fontWeight: FontWeight.w400,
                                    color: ColorConstants.primaryColorDark),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 2.h, right: 2.h),
                            child: TextFormField(
                              focusNode: passWordFocusNode,
                                validator: (value) {
                                  if (value.toString().isEmpty) {
                                    return "Enter password";
                                  } else {
                                    return null;
                                  }
                                },
                                controller: passwordController,
                                obscureText: _obsecure,
                                keyboardType: TextInputType.visiblePassword,
                                style: GoogleFonts.ptSansCaption(
                                    color: ColorConstants.primaryColorDark),
                                decoration: InputDecoration(
                                    suffixIcon: InkWell(
                                      onTap: () {
                                        if (passWordFocusNode.hasFocus) {
                                          passWordFocusNode.unfocus();
                                          Future.delayed(Duration(milliseconds: 250)).then((value) {
                                            if (_obsecure == true) {
                                              setState(() {
                                                _obsecure = false;
                                              });
                                            } else if (_obsecure == false) {
                                              setState(() {
                                                _obsecure = true;
                                              });
                                            }
                                          });
                                        }
                                        else if (emailFocusNode.hasFocus) {
                                          emailFocusNode.unfocus();
                                          Future.delayed(Duration(milliseconds: 250)).then((value) {
                                            if (_obsecure == true) {
                                              setState(() {
                                                _obsecure = false;
                                              });
                                            } else if (_obsecure == false) {
                                              setState(() {
                                                _obsecure = true;
                                              });
                                            }
                                          });
                                        }
                                        else{
                                          if (_obsecure == true) {
                                            setState(() {
                                              _obsecure = false;
                                            });
                                          } else if (_obsecure == false) {
                                            setState(() {
                                              _obsecure = true;
                                            });
                                          }
                                        }


                                        // if (passWordFocusNode.hasFocus) {
                                        //   print("focus");
                                        //   passWordFocusNode.unfocus();
                                        // }

                                      },
                                      child: SizedBox(
                                        child: _obsecure == true
                                            ? Icon(
                                                Icons.visibility_off,
                                                color:
                                                    ColorConstants.primaryColorDark,
                                              )
                                            : Icon(
                                                Icons.visibility,
                                                color:
                                                    ColorConstants.primaryColorDark,
                                              ),
                                      ),
                                    ),
                                    hintText: 'Type your password',
                                    hintStyle: GoogleFonts.ptSansCaption(
                                        color: Colors.grey),
                                    contentPadding: EdgeInsets.only(top: 1.h),
                                    enabledBorder: UnderlineInputBorder(
                                      borderSide: BorderSide(
                                          color: ColorConstants
                                              .secondaryColorLight), //<-- SEE HERE
                                    ),
                                    focusedBorder: UnderlineInputBorder(
                                      borderSide: BorderSide(
                                          color: ColorConstants
                                              .primaryColorDark), //<-- SEE HERE
                                    ))),
                          ),
                          SizedBox(
                            height: 2.h,
                          ),
                          Padding(
                            padding: EdgeInsets.only(right: 2.h),
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: ElevatedButton(
                                  onPressed: () {
                                    if (formGlobalKey.currentState!.validate()) {
                                      formGlobalKey.currentState!.save();
                                      _controller.userAuthentication(context, usernameController.text.toString(), passwordController.text.toString(), ref);
                                    }

                                  },
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                          ColorConstants.primaryColorDark,
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(2.h))),
                                  child: Padding(
                                    padding: EdgeInsets.only(left: 1.h, right: 1.h),
                                    child: Icon(Icons.arrow_forward_ios_rounded),
                                  )),
                            ),
                          ),
                          SizedBox(
                            height: 2.h,
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 2.h, right: 2.h),
                            child: Row(
                              children: [
                                Expanded(
                                    flex: 3,
                                    child: Divider(
                                      color: ColorConstants.primaryColorDark,
                                    )),
                                Expanded(
                                    flex: 1,
                                    child: Align(
                                      alignment: Alignment.center,
                                      child: Padding(
                                        padding:
                                            EdgeInsets.only(left: 1.h, right: 1.h),
                                        child: Text(
                                          'or',
                                          style: GoogleFonts.ptSansCaption(
                                              color:
                                                  ColorConstants.primaryColorDark,
                                              fontSize: 12.sp),
                                        ),
                                      ),
                                    )),
                                Expanded(
                                    flex: 3,
                                    child: Divider(
                                      color: ColorConstants.primaryColorDark,
                                    ))
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 3.h,
                          ),
                          // Padding(
                          //   padding: EdgeInsets.only(left: 2.h, right: 2.h),
                          //   child: Row(
                          //     mainAxisAlignment: MainAxisAlignment.spaceAround,
                          //     children: [
                          //       InkWell(
                          //         onTap: () {
                          //           signInWithGoogle().then((value) {
                          //             _controller.signInWithGoogle(context, FirebaseAuthRepository.auth.currentUser!.displayName.toString(),
                          //                 FirebaseAuthRepository.auth.currentUser!.email.toString(),
                          //                 FirebaseAuthRepository.auth.currentUser!.uid.toString(),
                          //                 ref);
                          //           });
                          //           // _controller.signIn(context,ref);
                          //           // if (Platform.isIOS) {
                          //           //   _controller.signInIos(context);
                          //           // } else if (Platform.isAndroid) {
                          //           //   _controller.signIn(context, ref);
                          //           // }
                          //         },
                          //         child: Image.asset(
                          //           'Assets/googlelogo.png',
                          //           height: 4.2.h,
                          //         ),
                          //       ),
                          //       InkWell(
                          //         onTap: (){
                          //           signInWithFacebook();
                          //         },
                          //         child: Image.asset(
                          //           'Assets/fblogo.png',
                          //           height: 3.6.h,
                          //         ),
                          //       ),
                          //       Image.asset(
                          //         'Assets/Login_applelogo.png',
                          //         height: 3.8.h,
                          //       ),
                          //     ],
                          //   ),
                          // ),
                          SizedBox(
                            height: 3.h,
                          ),
                          InkWell(
                            onTap: (){
                              Get.to(EmailConfirmation());
                            },
                            child: Text(
                              'Forgot password ?',
                              style: GoogleFonts.ptSansCaption(
                                  textStyle: TextStyle(
                                color: ColorConstants.primaryColorDark,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                decoration: TextDecoration.underline,
                                    decorationStyle: TextDecorationStyle.solid
                              )),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  Container(
                    height: 10.h,
                    child: Align(
                      alignment: Alignment.center,
                      child: InkWell(
                        onTap: () {
                          Get.back();
                        },
                        child: CircleAvatar(
                            backgroundColor: Colors.grey,
                            child: Icon(
                              Icons.close,
                              color: ColorConstants.secondaryColorLight,
                            )),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                ],
              ),

          // ],
          // ),
        ),
      ),
    );
  }

  Future<UserCredential?> signInWithGoogle() async {
    try {
      await InternetAddress.lookup("google.com");
      // Trigger the authentication flow
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      // Obtain the auth details from the request
      final GoogleSignInAuthentication? googleAuth =
      await googleUser?.authentication;
      // Create a new credential
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth?.accessToken,
        idToken: googleAuth?.idToken,
      );
      print("idToken"+credential.idToken.toString());
      
      // Once signed in, return the UserCredential
      return await FirebaseAuthRepository.auth.signInWithCredential(credential);
    } catch (e) {
      print("signInWithGoogle" + e.toString());
    }
  }

  googleSignOut()async{
    await FirebaseAuth.instance.signOut();
    await GoogleSignIn().signOut();
  }
  facebookSignOut()async{
    await FirebaseAuth.instance.signOut();
    await FacebookAuth.instance.logOut();
  }

  Future<UserCredential> signInWithFacebook() async {
    // Trigger the sign-in flow
    final LoginResult loginResult = await FacebookAuth.instance.login();

    // Create a credential from the access token
    final OAuthCredential facebookAuthCredential = FacebookAuthProvider.credential(loginResult.accessToken!.token);

    // Once signed in, return the UserCredential
    return FirebaseAuthRepository.auth.signInWithCredential(facebookAuthCredential);
  }

}
