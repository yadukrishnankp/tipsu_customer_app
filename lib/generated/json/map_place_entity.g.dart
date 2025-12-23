import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/map_place_entity.dart';

MapPlaceEntity $MapPlaceEntityFromJson(Map<String, dynamic> json) {
  final MapPlaceEntity mapPlaceEntity = MapPlaceEntity();
  final List<dynamic>? htmlAttributions = (json['html_attributions'] as List<
      dynamic>?)?.map(
          (e) => e).toList();
  if (htmlAttributions != null) {
    mapPlaceEntity.htmlAttributions = htmlAttributions;
  }
  final MapPlaceResult? result = jsonConvert.convert<MapPlaceResult>(
      json['result']);
  if (result != null) {
    mapPlaceEntity.result = result;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    mapPlaceEntity.status = status;
  }
  return mapPlaceEntity;
}

Map<String, dynamic> $MapPlaceEntityToJson(MapPlaceEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['html_attributions'] = entity.htmlAttributions;
  data['result'] = entity.result?.toJson();
  data['status'] = entity.status;
  return data;
}

extension MapPlaceEntityExtension on MapPlaceEntity {
  MapPlaceEntity copyWith({
    List<dynamic>? htmlAttributions,
    MapPlaceResult? result,
    String? status,
  }) {
    return MapPlaceEntity()
      ..htmlAttributions = htmlAttributions ?? this.htmlAttributions
      ..result = result ?? this.result
      ..status = status ?? this.status;
  }
}

MapPlaceResult $MapPlaceResultFromJson(Map<String, dynamic> json) {
  final MapPlaceResult mapPlaceResult = MapPlaceResult();
  final List<
      MapPlaceResultAddressComponents>? addressComponents = (json['address_components'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<MapPlaceResultAddressComponents>(
          e) as MapPlaceResultAddressComponents).toList();
  if (addressComponents != null) {
    mapPlaceResult.addressComponents = addressComponents;
  }
  final String? adrAddress = jsonConvert.convert<String>(json['adr_address']);
  if (adrAddress != null) {
    mapPlaceResult.adrAddress = adrAddress;
  }
  final String? formattedAddress = jsonConvert.convert<String>(
      json['formatted_address']);
  if (formattedAddress != null) {
    mapPlaceResult.formattedAddress = formattedAddress;
  }
  final MapPlaceResultGeometry? geometry = jsonConvert.convert<
      MapPlaceResultGeometry>(json['geometry']);
  if (geometry != null) {
    mapPlaceResult.geometry = geometry;
  }
  final String? icon = jsonConvert.convert<String>(json['icon']);
  if (icon != null) {
    mapPlaceResult.icon = icon;
  }
  final String? iconBackgroundColor = jsonConvert.convert<String>(
      json['icon_background_color']);
  if (iconBackgroundColor != null) {
    mapPlaceResult.iconBackgroundColor = iconBackgroundColor;
  }
  final String? iconMaskBaseUri = jsonConvert.convert<String>(
      json['icon_mask_base_uri']);
  if (iconMaskBaseUri != null) {
    mapPlaceResult.iconMaskBaseUri = iconMaskBaseUri;
  }
  final String? name = jsonConvert.convert<String>(json['name']);
  if (name != null) {
    mapPlaceResult.name = name;
  }
  final List<MapPlaceResultPhotos>? photos = (json['photos'] as List<dynamic>?)
      ?.map(
          (e) =>
      jsonConvert.convert<MapPlaceResultPhotos>(e) as MapPlaceResultPhotos)
      .toList();
  if (photos != null) {
    mapPlaceResult.photos = photos;
  }
  final String? placeId = jsonConvert.convert<String>(json['place_id']);
  if (placeId != null) {
    mapPlaceResult.placeId = placeId;
  }
  final String? reference = jsonConvert.convert<String>(json['reference']);
  if (reference != null) {
    mapPlaceResult.reference = reference;
  }
  final List<String>? types = (json['types'] as List<dynamic>?)?.map(
          (e) => jsonConvert.convert<String>(e) as String).toList();
  if (types != null) {
    mapPlaceResult.types = types;
  }
  final String? url = jsonConvert.convert<String>(json['url']);
  if (url != null) {
    mapPlaceResult.url = url;
  }
  final int? utcOffset = jsonConvert.convert<int>(json['utc_offset']);
  if (utcOffset != null) {
    mapPlaceResult.utcOffset = utcOffset;
  }
  final String? vicinity = jsonConvert.convert<String>(json['vicinity']);
  if (vicinity != null) {
    mapPlaceResult.vicinity = vicinity;
  }
  return mapPlaceResult;
}

Map<String, dynamic> $MapPlaceResultToJson(MapPlaceResult entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['address_components'] =
      entity.addressComponents?.map((v) => v.toJson()).toList();
  data['adr_address'] = entity.adrAddress;
  data['formatted_address'] = entity.formattedAddress;
  data['geometry'] = entity.geometry?.toJson();
  data['icon'] = entity.icon;
  data['icon_background_color'] = entity.iconBackgroundColor;
  data['icon_mask_base_uri'] = entity.iconMaskBaseUri;
  data['name'] = entity.name;
  data['photos'] = entity.photos?.map((v) => v.toJson()).toList();
  data['place_id'] = entity.placeId;
  data['reference'] = entity.reference;
  data['types'] = entity.types;
  data['url'] = entity.url;
  data['utc_offset'] = entity.utcOffset;
  data['vicinity'] = entity.vicinity;
  return data;
}

extension MapPlaceResultExtension on MapPlaceResult {
  MapPlaceResult copyWith({
    List<MapPlaceResultAddressComponents>? addressComponents,
    String? adrAddress,
    String? formattedAddress,
    MapPlaceResultGeometry? geometry,
    String? icon,
    String? iconBackgroundColor,
    String? iconMaskBaseUri,
    String? name,
    List<MapPlaceResultPhotos>? photos,
    String? placeId,
    String? reference,
    List<String>? types,
    String? url,
    int? utcOffset,
    String? vicinity,
  }) {
    return MapPlaceResult()
      ..addressComponents = addressComponents ?? this.addressComponents
      ..adrAddress = adrAddress ?? this.adrAddress
      ..formattedAddress = formattedAddress ?? this.formattedAddress
      ..geometry = geometry ?? this.geometry
      ..icon = icon ?? this.icon
      ..iconBackgroundColor = iconBackgroundColor ?? this.iconBackgroundColor
      ..iconMaskBaseUri = iconMaskBaseUri ?? this.iconMaskBaseUri
      ..name = name ?? this.name
      ..photos = photos ?? this.photos
      ..placeId = placeId ?? this.placeId
      ..reference = reference ?? this.reference
      ..types = types ?? this.types
      ..url = url ?? this.url
      ..utcOffset = utcOffset ?? this.utcOffset
      ..vicinity = vicinity ?? this.vicinity;
  }
}

MapPlaceResultAddressComponents $MapPlaceResultAddressComponentsFromJson(
    Map<String, dynamic> json) {
  final MapPlaceResultAddressComponents mapPlaceResultAddressComponents = MapPlaceResultAddressComponents();
  final String? longName = jsonConvert.convert<String>(json['long_name']);
  if (longName != null) {
    mapPlaceResultAddressComponents.longName = longName;
  }
  final String? shortName = jsonConvert.convert<String>(json['short_name']);
  if (shortName != null) {
    mapPlaceResultAddressComponents.shortName = shortName;
  }
  final List<String>? types = (json['types'] as List<dynamic>?)?.map(
          (e) => jsonConvert.convert<String>(e) as String).toList();
  if (types != null) {
    mapPlaceResultAddressComponents.types = types;
  }
  return mapPlaceResultAddressComponents;
}

Map<String, dynamic> $MapPlaceResultAddressComponentsToJson(
    MapPlaceResultAddressComponents entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['long_name'] = entity.longName;
  data['short_name'] = entity.shortName;
  data['types'] = entity.types;
  return data;
}

extension MapPlaceResultAddressComponentsExtension on MapPlaceResultAddressComponents {
  MapPlaceResultAddressComponents copyWith({
    String? longName,
    String? shortName,
    List<String>? types,
  }) {
    return MapPlaceResultAddressComponents()
      ..longName = longName ?? this.longName
      ..shortName = shortName ?? this.shortName
      ..types = types ?? this.types;
  }
}

MapPlaceResultGeometry $MapPlaceResultGeometryFromJson(
    Map<String, dynamic> json) {
  final MapPlaceResultGeometry mapPlaceResultGeometry = MapPlaceResultGeometry();
  final MapPlaceResultGeometryLocation? location = jsonConvert.convert<
      MapPlaceResultGeometryLocation>(json['location']);
  if (location != null) {
    mapPlaceResultGeometry.location = location;
  }
  final MapPlaceResultGeometryViewport? viewport = jsonConvert.convert<
      MapPlaceResultGeometryViewport>(json['viewport']);
  if (viewport != null) {
    mapPlaceResultGeometry.viewport = viewport;
  }
  return mapPlaceResultGeometry;
}

Map<String, dynamic> $MapPlaceResultGeometryToJson(
    MapPlaceResultGeometry entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['location'] = entity.location?.toJson();
  data['viewport'] = entity.viewport?.toJson();
  return data;
}

extension MapPlaceResultGeometryExtension on MapPlaceResultGeometry {
  MapPlaceResultGeometry copyWith({
    MapPlaceResultGeometryLocation? location,
    MapPlaceResultGeometryViewport? viewport,
  }) {
    return MapPlaceResultGeometry()
      ..location = location ?? this.location
      ..viewport = viewport ?? this.viewport;
  }
}

MapPlaceResultGeometryLocation $MapPlaceResultGeometryLocationFromJson(
    Map<String, dynamic> json) {
  final MapPlaceResultGeometryLocation mapPlaceResultGeometryLocation = MapPlaceResultGeometryLocation();
  final double? lat = jsonConvert.convert<double>(json['lat']);
  if (lat != null) {
    mapPlaceResultGeometryLocation.lat = lat;
  }
  final double? lng = jsonConvert.convert<double>(json['lng']);
  if (lng != null) {
    mapPlaceResultGeometryLocation.lng = lng;
  }
  return mapPlaceResultGeometryLocation;
}

Map<String, dynamic> $MapPlaceResultGeometryLocationToJson(
    MapPlaceResultGeometryLocation entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['lat'] = entity.lat;
  data['lng'] = entity.lng;
  return data;
}

extension MapPlaceResultGeometryLocationExtension on MapPlaceResultGeometryLocation {
  MapPlaceResultGeometryLocation copyWith({
    double? lat,
    double? lng,
  }) {
    return MapPlaceResultGeometryLocation()
      ..lat = lat ?? this.lat
      ..lng = lng ?? this.lng;
  }
}

MapPlaceResultGeometryViewport $MapPlaceResultGeometryViewportFromJson(
    Map<String, dynamic> json) {
  final MapPlaceResultGeometryViewport mapPlaceResultGeometryViewport = MapPlaceResultGeometryViewport();
  final MapPlaceResultGeometryViewportNortheast? northeast = jsonConvert
      .convert<MapPlaceResultGeometryViewportNortheast>(json['northeast']);
  if (northeast != null) {
    mapPlaceResultGeometryViewport.northeast = northeast;
  }
  final MapPlaceResultGeometryViewportSouthwest? southwest = jsonConvert
      .convert<MapPlaceResultGeometryViewportSouthwest>(json['southwest']);
  if (southwest != null) {
    mapPlaceResultGeometryViewport.southwest = southwest;
  }
  return mapPlaceResultGeometryViewport;
}

Map<String, dynamic> $MapPlaceResultGeometryViewportToJson(
    MapPlaceResultGeometryViewport entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['northeast'] = entity.northeast?.toJson();
  data['southwest'] = entity.southwest?.toJson();
  return data;
}

extension MapPlaceResultGeometryViewportExtension on MapPlaceResultGeometryViewport {
  MapPlaceResultGeometryViewport copyWith({
    MapPlaceResultGeometryViewportNortheast? northeast,
    MapPlaceResultGeometryViewportSouthwest? southwest,
  }) {
    return MapPlaceResultGeometryViewport()
      ..northeast = northeast ?? this.northeast
      ..southwest = southwest ?? this.southwest;
  }
}

MapPlaceResultGeometryViewportNortheast $MapPlaceResultGeometryViewportNortheastFromJson(
    Map<String, dynamic> json) {
  final MapPlaceResultGeometryViewportNortheast mapPlaceResultGeometryViewportNortheast = MapPlaceResultGeometryViewportNortheast();
  final double? lat = jsonConvert.convert<double>(json['lat']);
  if (lat != null) {
    mapPlaceResultGeometryViewportNortheast.lat = lat;
  }
  final double? lng = jsonConvert.convert<double>(json['lng']);
  if (lng != null) {
    mapPlaceResultGeometryViewportNortheast.lng = lng;
  }
  return mapPlaceResultGeometryViewportNortheast;
}

Map<String, dynamic> $MapPlaceResultGeometryViewportNortheastToJson(
    MapPlaceResultGeometryViewportNortheast entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['lat'] = entity.lat;
  data['lng'] = entity.lng;
  return data;
}

extension MapPlaceResultGeometryViewportNortheastExtension on MapPlaceResultGeometryViewportNortheast {
  MapPlaceResultGeometryViewportNortheast copyWith({
    double? lat,
    double? lng,
  }) {
    return MapPlaceResultGeometryViewportNortheast()
      ..lat = lat ?? this.lat
      ..lng = lng ?? this.lng;
  }
}

MapPlaceResultGeometryViewportSouthwest $MapPlaceResultGeometryViewportSouthwestFromJson(
    Map<String, dynamic> json) {
  final MapPlaceResultGeometryViewportSouthwest mapPlaceResultGeometryViewportSouthwest = MapPlaceResultGeometryViewportSouthwest();
  final double? lat = jsonConvert.convert<double>(json['lat']);
  if (lat != null) {
    mapPlaceResultGeometryViewportSouthwest.lat = lat;
  }
  final double? lng = jsonConvert.convert<double>(json['lng']);
  if (lng != null) {
    mapPlaceResultGeometryViewportSouthwest.lng = lng;
  }
  return mapPlaceResultGeometryViewportSouthwest;
}

Map<String, dynamic> $MapPlaceResultGeometryViewportSouthwestToJson(
    MapPlaceResultGeometryViewportSouthwest entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['lat'] = entity.lat;
  data['lng'] = entity.lng;
  return data;
}

extension MapPlaceResultGeometryViewportSouthwestExtension on MapPlaceResultGeometryViewportSouthwest {
  MapPlaceResultGeometryViewportSouthwest copyWith({
    double? lat,
    double? lng,
  }) {
    return MapPlaceResultGeometryViewportSouthwest()
      ..lat = lat ?? this.lat
      ..lng = lng ?? this.lng;
  }
}

MapPlaceResultPhotos $MapPlaceResultPhotosFromJson(Map<String, dynamic> json) {
  final MapPlaceResultPhotos mapPlaceResultPhotos = MapPlaceResultPhotos();
  final int? height = jsonConvert.convert<int>(json['height']);
  if (height != null) {
    mapPlaceResultPhotos.height = height;
  }
  final List<String>? htmlAttributions = (json['html_attributions'] as List<
      dynamic>?)?.map(
          (e) => jsonConvert.convert<String>(e) as String).toList();
  if (htmlAttributions != null) {
    mapPlaceResultPhotos.htmlAttributions = htmlAttributions;
  }
  final String? photoReference = jsonConvert.convert<String>(
      json['photo_reference']);
  if (photoReference != null) {
    mapPlaceResultPhotos.photoReference = photoReference;
  }
  final int? width = jsonConvert.convert<int>(json['width']);
  if (width != null) {
    mapPlaceResultPhotos.width = width;
  }
  return mapPlaceResultPhotos;
}

Map<String, dynamic> $MapPlaceResultPhotosToJson(MapPlaceResultPhotos entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['height'] = entity.height;
  data['html_attributions'] = entity.htmlAttributions;
  data['photo_reference'] = entity.photoReference;
  data['width'] = entity.width;
  return data;
}

extension MapPlaceResultPhotosExtension on MapPlaceResultPhotos {
  MapPlaceResultPhotos copyWith({
    int? height,
    List<String>? htmlAttributions,
    String? photoReference,
    int? width,
  }) {
    return MapPlaceResultPhotos()
      ..height = height ?? this.height
      ..htmlAttributions = htmlAttributions ?? this.htmlAttributions
      ..photoReference = photoReference ?? this.photoReference
      ..width = width ?? this.width;
  }
}