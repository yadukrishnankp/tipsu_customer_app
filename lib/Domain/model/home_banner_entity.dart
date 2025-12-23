import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/home_banner_entity.g.dart';
import 'dart:convert';
export 'package:tipsu_user_app/generated/json/home_banner_entity.g.dart';

@JsonSerializable()
class HomeBannerEntity {
	String? response = '';
	List<HomeBannerBanners>? banners = [];

	HomeBannerEntity();

	factory HomeBannerEntity.fromJson(Map<String, dynamic> json) => $HomeBannerEntityFromJson(json);

	Map<String, dynamic> toJson() => $HomeBannerEntityToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class HomeBannerBanners {
	int? id = 0;
	String? image = '';

	HomeBannerBanners();

	factory HomeBannerBanners.fromJson(Map<String, dynamic> json) => $HomeBannerBannersFromJson(json);

	Map<String, dynamic> toJson() => $HomeBannerBannersToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}