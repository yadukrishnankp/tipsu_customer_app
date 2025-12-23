import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;

class DateTiMeHelper{

 String ? timeAgo(String postTime){

   DateTime dateTimee = DateTime.parse(postTime);

   String formattedDateTime = DateFormat('yyyy-MM-dd HH:mm').format(dateTimee);

   print("timeformatdate"+formattedDateTime);

    // final dateTime=DateFormat("yyyy-MM-dd hh:mm").parse(formattedDateTime);
   final dateTime=DateTime.parse(formattedDateTime);

   print(DateTime.now().toString());
    String time=timeago.format(dateTime);
    print(time.toString());
    return time.toString();
  }
}