class MyUser{
  MyUser({
    required this.id,
    required this.lastTime,

  });
  late final String id;
  late final String lastTime;

  MyUser.fromJson(Map<String, dynamic> json){
    id = json['id'].toString();
    lastTime = json['last_message'].toString();
  }
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['last_message'] = lastTime;
    return data;
  }
}