import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/home_banner_entity.dart';

HomeBannerEntity $HomeBannerEntityFromJson(Map<String, dynamic> json) {
  final HomeBannerEntity homeBannerEntity = HomeBannerEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    homeBannerEntity.response = response;
  }
  final List<HomeBannerBanners>? banners = (json['banners'] as List<dynamic>?)
      ?.map(
          (e) => jsonConvert.convert<HomeBannerBanners>(e) as HomeBannerBanners)
      .toList();
  if (banners != null) {
    homeBannerEntity.banners = banners;
  }
  return homeBannerEntity;
}

Map<String, dynamic> $HomeBannerEntityToJson(HomeBannerEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['banners'] = entity.banners?.map((v) => v.toJson()).toList();
  return data;
}

extension HomeBannerEntityExtension on HomeBannerEntity {
  HomeBannerEntity copyWith({
    String? response,
    List<HomeBannerBanners>? banners,
  }) {
    return HomeBannerEntity()
      ..response = response ?? this.response
      ..banners = banners ?? this.banners;
  }
}

HomeBannerBanners $HomeBannerBannersFromJson(Map<String, dynamic> json) {
  final HomeBannerBanners homeBannerBanners = HomeBannerBanners();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    homeBannerBanners.id = id;
  }
  final String? image = jsonConvert.convert<String>(json['image']);
  if (image != null) {
    homeBannerBanners.image = image;
  }
  return homeBannerBanners;
}

Map<String, dynamic> $HomeBannerBannersToJson(HomeBannerBanners entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['image'] = entity.image;
  return data;
}

extension HomeBannerBannersExtension on HomeBannerBanners {
  HomeBannerBanners copyWith({
    int? id,
    String? image,
  }) {
    return HomeBannerBanners()
      ..id = id ?? this.id
      ..image = image ?? this.image;
  }
}