import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/chat_user_search_entity.dart';

ChatUserSearchEntity $ChatUserSearchEntityFromJson(Map<String, dynamic> json) {
  final ChatUserSearchEntity chatUserSearchEntity = ChatUserSearchEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    chatUserSearchEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    chatUserSearchEntity.message = message;
  }
  final List<
      ChatUserSearchSearchlist>? searchlist = (json['searchlist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<ChatUserSearchSearchlist>(
          e) as ChatUserSearchSearchlist).toList();
  if (searchlist != null) {
    chatUserSearchEntity.searchlist = searchlist;
  }
  return chatUserSearchEntity;
}

Map<String, dynamic> $ChatUserSearchEntityToJson(ChatUserSearchEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['searchlist'] = entity.searchlist?.map((v) => v.toJson()).toList();
  return data;
}

extension ChatUserSearchEntityExtension on ChatUserSearchEntity {
  ChatUserSearchEntity copyWith({
    String? response,
    String? message,
    List<ChatUserSearchSearchlist>? searchlist,
  }) {
    return ChatUserSearchEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..searchlist = searchlist ?? this.searchlist;
  }
}

ChatUserSearchSearchlist $ChatUserSearchSearchlistFromJson(
    Map<String, dynamic> json) {
  final ChatUserSearchSearchlist chatUserSearchSearchlist = ChatUserSearchSearchlist();
  final String? fuid = jsonConvert.convert<String>(json['fuid']);
  if (fuid != null) {
    chatUserSearchSearchlist.fuid = fuid;
  }
  final String? floginid = jsonConvert.convert<String>(json['floginid']);
  if (floginid != null) {
    chatUserSearchSearchlist.floginid = floginid;
  }
  final String? name = jsonConvert.convert<String>(json['name']);
  if (name != null) {
    chatUserSearchSearchlist.name = name;
  }
  final String? bio = jsonConvert.convert<String>(json['bio']);
  if (bio != null) {
    chatUserSearchSearchlist.bio = bio;
  }
  final String? profileurl = jsonConvert.convert<String>(json['profileurl']);
  if (profileurl != null) {
    chatUserSearchSearchlist.profileurl = profileurl;
  }
  return chatUserSearchSearchlist;
}

Map<String, dynamic> $ChatUserSearchSearchlistToJson(
    ChatUserSearchSearchlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['fuid'] = entity.fuid;
  data['floginid'] = entity.floginid;
  data['name'] = entity.name;
  data['bio'] = entity.bio;
  data['profileurl'] = entity.profileurl;
  return data;
}

extension ChatUserSearchSearchlistExtension on ChatUserSearchSearchlist {
  ChatUserSearchSearchlist copyWith({
    String? fuid,
    String? floginid,
    String? name,
    String? bio,
    String? profileurl,
  }) {
    return ChatUserSearchSearchlist()
      ..fuid = fuid ?? this.fuid
      ..floginid = floginid ?? this.floginid
      ..name = name ?? this.name
      ..bio = bio ?? this.bio
      ..profileurl = profileurl ?? this.profileurl;
  }
}