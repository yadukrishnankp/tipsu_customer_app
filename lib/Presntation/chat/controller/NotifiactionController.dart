
import 'package:flutter/cupertino.dart';

class NotificationController{
  int count=0;
  static final  NotificationController _instance=NotificationController._();
  static NotificationController get instance=>_instance;
  NotificationController._();

  void countIncrement(int i){
    count=count+i;
  }
  void resetCount(){
    count=0;
  }
}