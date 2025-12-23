

class NotificationCountModel{
  NotificationCountModel({
    required this.id,
    required this.count,

  });
  late final String id;
  late final int count;

  NotificationCountModel.fromJson(Map<String, dynamic> json){
    id = json['id'].toString();
    count = json['count'];
  }
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['count'] = count;
    return data;
  }
}