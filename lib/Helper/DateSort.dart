import '../Domain/model/MyUsers.dart';

class DateSort{


  List<MyUser>  sort(List<MyUser> userList){
    List<MyUser> ul=[];
    List<MyUser> result=[];
    userList.forEach((element) {
      final date=DateTime.fromMicrosecondsSinceEpoch(int.parse(element.lastTime.toString()));
      MyUser myUser=MyUser(id: element.id, lastTime: date.toString());
      ul.add(myUser);
    });
    result=buble(ul);
    return result;

  }

 List<MyUser> buble(List<MyUser> userList){
    List list=["2023-10-21 00:18:10.478","2023-10-21 00:29:26.270","2023-10-21 00:23:06.309"];
    int length=userList.length;
    print(userList.toString());
    for(int i=0; i<length-i;i++){
      for(int j=0;j<length-i-1;j++){
        var date1=DateTime.parse(userList[j].lastTime);
        var date2=DateTime.parse(userList[j+1].lastTime);
        if(date1.isBefore(date2)){
          MyUser temp=userList[j];
          userList[j]=userList[j+1];
          userList[j+1]=temp;
        }
      }
    }
    print(userList.toString());
    return userList;
  }
}