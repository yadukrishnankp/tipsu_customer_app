import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';

class MathHelper{


  String  getPercentageAmount(double amount,WidgetRef ref){
    double percentage = ref.read(commisionProvider.notifier).state;
    double result = (percentage / 100) * amount;
    print("$percentage% of $amount is: $result");
    result=result+amount;
    return getDecimal(result.toString());
  }

  String  getDiscountAmount(double amount,double percentage,WidgetRef ref){
    double result = (percentage / 100) * amount;
    print("$percentage% of $amount is: $result");
    double val=amount-result;
    return getDecimal(val.toString());
  }

  String  getGstPercentageAmount(double amount,WidgetRef ref){
    double percentage = ref.read(gstProvider.notifier).state;
    double result = (percentage / 100) * amount;
    // print("$percentage% of $amount is: $result");
    // result=result+amount;
    return getDecimal(result.toString());
  }


  getDecimal(String value){
  double num=double.parse(value.toString());
  value=num.toStringAsFixed(2);
  return value;
  }
  bool isArithematic(int length,int index){
    bool val=false;
    if(length>=index){
      for(int i=1;i<=length;i++){
        int n=i;
        print("artnumber"+n.toString());
        n=n+3;
        if(index==n){
          val=true;
          break;
        }
      }
    }
    return val;
  }
}