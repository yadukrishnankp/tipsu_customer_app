import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../app constant/ColorConstants.dart';
import '../../app constant/CustomText.dart';

class AddressSingleView extends StatefulWidget {
  const AddressSingleView({Key? key}) : super(key: key);

  @override
  State<AddressSingleView> createState() => _AddressSingleViewState();
}

class _AddressSingleViewState extends State<AddressSingleView> {
  String _value = "";
  String gender = "My self";
  List<String> addressList=["Home","Work","Hotel",];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
          child: Column(
        children: [
          SizedBox(
            height: 10.h,
          ),
          ElevatedButton(
            onPressed: () {
              showModalBottomSheet(
                  isScrollControlled: true,
                  context: context,
                  backgroundColor: Colors.transparent,
                  builder: (BuildContext context) {
                    return StatefulBuilder(
                      builder: (context, setState) {
                        return Container(
                          height: 80.h,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: new BorderRadius.only(
                              topLeft: const Radius.circular(25.0),
                              topRight: const Radius.circular(25.0),
                            ),
                          ),
                          child: ListView(
                            children: [
                              Container(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 30),
                                  decoration: BoxDecoration(
                                    borderRadius: new BorderRadius.only(
                                      topLeft: const Radius.circular(25.0),
                                      topRight: const Radius.circular(25.0),
                                    ),
                                  ),
                                  child: Padding(
                                    padding:
                                        EdgeInsets.only(left: 2.h, right: 2.h),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        BoldText('Enter address details'),
                                        SizedBox(
                                          height: 2.h,
                                        ),
                                        NormalText(
                                          'Who are you ordering for?',
                                        ),
                                        Column(
                                          children: <Widget>[
                                            RadioListTile(
                                              title: Text("My self"),
                                              value: "My self",
                                              onChanged: (value) {
                                                setState(() {
                                                  gender = value.toString();
                                                });
                                              },
                                              groupValue: gender,
                                            ),
                                            RadioListTile(
                                              title: Text("Someone else"),
                                              value: "Someone else",
                                              onChanged: (value) {
                                                setState(() {
                                                  gender = value.toString();
                                                });
                                              },
                                              groupValue: gender,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  )),
                              Container(
                                margin: EdgeInsets.only(left: 2.h,right: 2.h),
                                child: Wrap(
                                  // list of length 3
                                  children: List.generate(
                                    addressList.length,
                                    (int index) {
                                      // choice chip allow us to
                                      // set its properties.
                                      return Padding(
                                        padding: EdgeInsets.only(left: 1.h,right: 1.h),
                                        child: Container(
                                          child: ChoiceChip(
                                            backgroundColor: addressList[index]==_value?ColorConstants.appThemeColorRed:Colors.white30,
                                            padding: EdgeInsets.all(8),
                                            label: Container(
                                              child: Padding(
                                                padding: EdgeInsets.only(left: 1.h,right: 1.h),
                                                child: Text(addressList[index],
                                                style: TextStyle(
                                                  color: addressList[index]==_value?Colors.white:Colors.black
                                                ),),
                                              ),
                                            ),
                                            // color of selected chip
                                            selectedColor: ColorConstants.appThemeColorRed,


                                            // selected chip value
                                            selected: _value == index,
                                            // onselected method
                                            onSelected: (bool selected) {
                                              setState(() {
                                                _value = selected ? addressList[index] : '';
                                              });
                                            },
                                          ),
                                        ),
                                      );
                                    },
                                  ).toList(),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(left: 2.5.h, right: 2.5.h, top: 2.5.h),
                                child: TextFormField(
                                    // controller: _controller.descriptionController,
                                    textInputAction: TextInputAction.newline,
                                    keyboardType: TextInputType.multiline,
                                    // maxLength: 100,
                                    // maxLines: null,
                                    decoration: InputDecoration(
                                        label: Text('Description'),
                                        hintText: 'Description',
                                        labelStyle: TextStyle(
                                          color: Colors.black26,
                                        ),
                                        contentPadding: EdgeInsets.symmetric(
                                            vertical: 2.h, horizontal: 1.8.h),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(8.0),
                                          borderSide: BorderSide(
                                              color: ColorConstants.smallFontColor, width: .2.h),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(8.0),
                                          borderSide: BorderSide(
                                            color: ColorConstants.smallFontColor,
                                            width: 0.9,
                                          ),
                                        ),
                                        // border: OutlineInputBorder(
                                        //     borderRadius: BorderRadius.circular(10),
                                        //     borderSide:
                                        //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
                                        filled: true,
                                        fillColor: Colors.white)),
                              ),
                              Padding(
                                padding: EdgeInsets.only(left: 2.5.h, right: 2.5.h, top: 2.5.h),
                                child: TextFormField(
                                  // controller: _controller.descriptionController,
                                    textInputAction: TextInputAction.newline,
                                    keyboardType: TextInputType.multiline,
                                    // maxLength: 100,
                                    // maxLines: null,
                                    decoration: InputDecoration(
                                        label: Text('Description'),
                                        hintText: 'Description',
                                        labelStyle: TextStyle(
                                          color: Colors.black26,
                                        ),
                                        contentPadding: EdgeInsets.symmetric(
                                            vertical: 2.h, horizontal: 1.8.h),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(8.0),
                                          borderSide: BorderSide(
                                              color: ColorConstants.smallFontColor, width: .2.h),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(8.0),
                                          borderSide: BorderSide(
                                            color: ColorConstants.smallFontColor,
                                            width: 0.9,
                                          ),
                                        ),
                                        // border: OutlineInputBorder(
                                        //     borderRadius: BorderRadius.circular(10),
                                        //     borderSide:
                                        //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
                                        filled: true,
                                        fillColor: Colors.white)),
                              ),
                              Padding(
                                padding: EdgeInsets.only(left: 2.5.h, right: 2.5.h, top: 2.5.h),
                                child: TextFormField(
                                  // controller: _controller.descriptionController,
                                    textInputAction: TextInputAction.newline,
                                    keyboardType: TextInputType.multiline,
                                    // maxLength: 100,
                                    // maxLines: null,
                                    decoration: InputDecoration(
                                        label: Text('Description'),
                                        hintText: 'Description',
                                        labelStyle: TextStyle(
                                          color: Colors.black26,
                                        ),
                                        contentPadding: EdgeInsets.symmetric(
                                            vertical: 2.h, horizontal: 1.8.h),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(8.0),
                                          borderSide: BorderSide(
                                              color: ColorConstants.smallFontColor, width: .2.h),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(8.0),
                                          borderSide: BorderSide(
                                            color: ColorConstants.smallFontColor,
                                            width: 0.9,
                                          ),
                                        ),
                                        // border: OutlineInputBorder(
                                        //     borderRadius: BorderRadius.circular(10),
                                        //     borderSide:
                                        //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
                                        filled: true,
                                        fillColor: Colors.white)),
                              ),
                              Padding(
                                padding: EdgeInsets.only(left: 2.5.h, right: 2.5.h, top: 2.5.h),
                                child: TextFormField(
                                  // controller: _controller.descriptionController,
                                    textInputAction: TextInputAction.newline,
                                    keyboardType: TextInputType.multiline,
                                    // maxLength: 100,
                                    // maxLines: null,
                                    decoration: InputDecoration(
                                        label: Text('Description'),
                                        hintText: 'Description',
                                        labelStyle: TextStyle(
                                          color: Colors.black26,
                                        ),
                                        contentPadding: EdgeInsets.symmetric(
                                            vertical: 2.h, horizontal: 1.8.h),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(8.0),
                                          borderSide: BorderSide(
                                              color: ColorConstants.smallFontColor, width: .2.h),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(8.0),
                                          borderSide: BorderSide(
                                            color: ColorConstants.smallFontColor,
                                            width: 0.9,
                                          ),
                                        ),
                                        // border: OutlineInputBorder(
                                        //     borderRadius: BorderRadius.circular(10),
                                        //     borderSide:
                                        //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
                                        filled: true,
                                        fillColor: Colors.white)),
                              ),
                              Padding(
                                padding: EdgeInsets.only(left: 2.h, right: 2.h,top: 16.h),
                                child: SizedBox(
                                  height: 6.h,
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () async {

                                    },
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                        left: 3.h,
                                        right: 3.h,
                                      ),
                                      child: Text(
                                        "Login",
                                        style:
                                        TextStyle(color: Colors.white, fontSize: 13.sp),
                                      ),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: ColorConstants.appThemeColorRed,
                                        shape: ContinuousRectangleBorder(
                                            borderRadius: BorderRadius.circular(2.h)),
                                        textStyle: TextStyle(
                                            fontSize: 10.sp, fontWeight: FontWeight.bold)),
                                  ),
                                ),
                              )

                            ],
                          ),
                        );
                      },
                    );
                  });
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF960019),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(5),
                      bottomRight: Radius.circular(5)),
                )),
            child: Text(
              'BottomSheet',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      )),
    );
  }
}
