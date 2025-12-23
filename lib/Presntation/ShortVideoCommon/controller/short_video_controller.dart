import 'package:flutter/material.dart';

class ShortVideoController{
  final List<Widget> list;
   List<Widget> videoList=[];
  ShortVideoController({required this.list}){
    videoList=list;
  }

  removeItem(int index){
    videoList.removeAt(index);
  }

}