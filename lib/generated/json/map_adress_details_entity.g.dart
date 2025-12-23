import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/map_adress_details_entity.dart';

MapAdressDetailsEntity $MapAdressDetailsEntityFromJson(
    Map<String, dynamic> json) {
  final MapAdressDetailsEntity mapAdressDetailsEntity = MapAdressDetailsEntity();
  final MapAdressDetailsPlusCode? plusCode = jsonConvert.convert<
      MapAdressDetailsPlusCode>(json['plus_code']);
  if (plusCode != null) {
    mapAdressDetailsEntity.plusCode = plusCode;
  }
  final List<MapAdressDetailsResults>? results = (json['results'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<MapAdressDetailsResults>(
          e) as MapAdressDetailsResults).toList();
  if (results != null) {
    mapAdressDetailsEntity.results = results;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    mapAdressDetailsEntity.status = status;
  }
  return mapAdressDetailsEntity;
}

Map<String, dynamic> $MapAdressDetailsEntityToJson(
    MapAdressDetailsEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['plus_code'] = entity.plusCode?.toJson();
  data['results'] = entity.results?.map((v) => v.toJson()).toList();
  data['status'] = entity.status;
  return data;
}

extension MapAdressDetailsEntityExtension on MapAdressDetailsEntity {
  MapAdressDetailsEntity copyWith({
    MapAdressDetailsPlusCode? plusCode,
    List<MapAdressDetailsResults>? results,
    String? status,
  }) {
    return MapAdressDetailsEntity()
      ..plusCode = plusCode ?? this.plusCode
      ..results = results ?? this.results
      ..status = status ?? this.status;
  }
}

MapAdressDetailsPlusCode $MapAdressDetailsPlusCodeFromJson(
    Map<String, dynamic> json) {
  final MapAdressDetailsPlusCode mapAdressDetailsPlusCode = MapAdressDetailsPlusCode();
  final String? compoundCode = jsonConvert.convert<String>(
      json['compound_code']);
  if (compoundCode != null) {
    mapAdressDetailsPlusCode.compoundCode = compoundCode;
  }
  final String? globalCode = jsonConvert.convert<String>(json['global_code']);
  if (globalCode != null) {
    mapAdressDetailsPlusCode.globalCode = globalCode;
  }
  return mapAdressDetailsPlusCode;
}

Map<String, dynamic> $MapAdressDetailsPlusCodeToJson(
    MapAdressDetailsPlusCode entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['compound_code'] = entity.compoundCode;
  data['global_code'] = entity.globalCode;
  return data;
}

extension MapAdressDetailsPlusCodeExtension on MapAdressDetailsPlusCode {
  MapAdressDetailsPlusCode copyWith({
    String? compoundCode,
    String? globalCode,
  }) {
    return MapAdressDetailsPlusCode()
      ..compoundCode = compoundCode ?? this.compoundCode
      ..globalCode = globalCode ?? this.globalCode;
  }
}

MapAdressDetailsResults $MapAdressDetailsResultsFromJson(
    Map<String, dynamic> json) {
  final MapAdressDetailsResults mapAdressDetailsResults = MapAdressDetailsResults();
  final List<
      MapAdressDetailsResultsAddressComponents>? addressComponents = (json['address_components'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<MapAdressDetailsResultsAddressComponents>(
          e) as MapAdressDetailsResultsAddressComponents).toList();
  if (addressComponents != null) {
    mapAdressDetailsResults.addressComponents = addressComponents;
  }
  final String? formattedAddress = jsonConvert.convert<String>(
      json['formatted_address']);
  if (formattedAddress != null) {
    mapAdressDetailsResults.formattedAddress = formattedAddress;
  }
  final MapAdressDetailsResultsGeometry? geometry = jsonConvert.convert<
      MapAdressDetailsResultsGeometry>(json['geometry']);
  if (geometry != null) {
    mapAdressDetailsResults.geometry = geometry;
  }
  final String? placeId = jsonConvert.convert<String>(json['place_id']);
  if (placeId != null) {
    mapAdressDetailsResults.placeId = placeId;
  }
  final List<String>? types = (json['types'] as List<dynamic>?)?.map(
          (e) => jsonConvert.convert<String>(e) as String).toList();
  if (types != null) {
    mapAdressDetailsResults.types = types;
  }
  final MapAdressDetailsResultsPlusCode? plusCode = jsonConvert.convert<
      MapAdressDetailsResultsPlusCode>(json['plus_code']);
  if (plusCode != null) {
    mapAdressDetailsResults.plusCode = plusCode;
  }
  return mapAdressDetailsResults;
}

Map<String, dynamic> $MapAdressDetailsResultsToJson(
    MapAdressDetailsResults entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['address_components'] =
      entity.addressComponents?.map((v) => v.toJson()).toList();
  data['formatted_address'] = entity.formattedAddress;
  data['geometry'] = entity.geometry?.toJson();
  data['place_id'] = entity.placeId;
  data['types'] = entity.types;
  data['plus_code'] = entity.plusCode?.toJson();
  return data;
}

extension MapAdressDetailsResultsExtension on MapAdressDetailsResults {
  MapAdressDetailsResults copyWith({
    List<MapAdressDetailsResultsAddressComponents>? addressComponents,
    String? formattedAddress,
    MapAdressDetailsResultsGeometry? geometry,
    String? placeId,
    List<String>? types,
    MapAdressDetailsResultsPlusCode? plusCode,
  }) {
    return MapAdressDetailsResults()
      ..addressComponents = addressComponents ?? this.addressComponents
      ..formattedAddress = formattedAddress ?? this.formattedAddress
      ..geometry = geometry ?? this.geometry
      ..placeId = placeId ?? this.placeId
      ..types = types ?? this.types
      ..plusCode = plusCode ?? this.plusCode;
  }
}

MapAdressDetailsResultsAddressComponents $MapAdressDetailsResultsAddressComponentsFromJson(
    Map<String, dynamic> json) {
  final MapAdressDetailsResultsAddressComponents mapAdressDetailsResultsAddressComponents = MapAdressDetailsResultsAddressComponents();
  final String? longName = jsonConvert.convert<String>(json['long_name']);
  if (longName != null) {
    mapAdressDetailsResultsAddressComponents.longName = longName;
  }
  final String? shortName = jsonConvert.convert<String>(json['short_name']);
  if (shortName != null) {
    mapAdressDetailsResultsAddressComponents.shortName = shortName;
  }
  final List<String>? types = (json['types'] as List<dynamic>?)?.map(
          (e) => jsonConvert.convert<String>(e) as String).toList();
  if (types != null) {
    mapAdressDetailsResultsAddressComponents.types = types;
  }
  return mapAdressDetailsResultsAddressComponents;
}

Map<String, dynamic> $MapAdressDetailsResultsAddressComponentsToJson(
    MapAdressDetailsResultsAddressComponents entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['long_name'] = entity.longName;
  data['short_name'] = entity.shortName;
  data['types'] = entity.types;
  return data;
}

extension MapAdressDetailsResultsAddressComponentsExtension on MapAdressDetailsResultsAddressComponents {
  MapAdressDetailsResultsAddressComponents copyWith({
    String? longName,
    String? shortName,
    List<String>? types,
  }) {
    return MapAdressDetailsResultsAddressComponents()
      ..longName = longName ?? this.longName
      ..shortName = shortName ?? this.shortName
      ..types = types ?? this.types;
  }
}

MapAdressDetailsResultsGeometry $MapAdressDetailsResultsGeometryFromJson(
    Map<String, dynamic> json) {
  final MapAdressDetailsResultsGeometry mapAdressDetailsResultsGeometry = MapAdressDetailsResultsGeometry();
  final MapAdressDetailsResultsGeometryBounds? bounds = jsonConvert.convert<
      MapAdressDetailsResultsGeometryBounds>(json['bounds']);
  if (bounds != null) {
    mapAdressDetailsResultsGeometry.bounds = bounds;
  }
  final MapAdressDetailsResultsGeometryLocation? location = jsonConvert.convert<
      MapAdressDetailsResultsGeometryLocation>(json['location']);
  if (location != null) {
    mapAdressDetailsResultsGeometry.location = location;
  }
  final String? locationType = jsonConvert.convert<String>(
      json['location_type']);
  if (locationType != null) {
    mapAdressDetailsResultsGeometry.locationType = locationType;
  }
  final MapAdressDetailsResultsGeometryViewport? viewport = jsonConvert.convert<
      MapAdressDetailsResultsGeometryViewport>(json['viewport']);
  if (viewport != null) {
    mapAdressDetailsResultsGeometry.viewport = viewport;
  }
  return mapAdressDetailsResultsGeometry;
}

Map<String, dynamic> $MapAdressDetailsResultsGeometryToJson(
    MapAdressDetailsResultsGeometry entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['bounds'] = entity.bounds?.toJson();
  data['location'] = entity.location?.toJson();
  data['location_type'] = entity.locationType;
  data['viewport'] = entity.viewport?.toJson();
  return data;
}

extension MapAdressDetailsResultsGeometryExtension on MapAdressDetailsResultsGeometry {
  MapAdressDetailsResultsGeometry copyWith({
    MapAdressDetailsResultsGeometryBounds? bounds,
    MapAdressDetailsResultsGeometryLocation? location,
    String? locationType,
    MapAdressDetailsResultsGeometryViewport? viewport,
  }) {
    return MapAdressDetailsResultsGeometry()
      ..bounds = bounds ?? this.bounds
      ..location = location ?? this.location
      ..locationType = locationType ?? this.locationType
      ..viewport = viewport ?? this.viewport;
  }
}

MapAdressDetailsResultsGeometryBounds $MapAdressDetailsResultsGeometryBoundsFromJson(
    Map<String, dynamic> json) {
  final MapAdressDetailsResultsGeometryBounds mapAdressDetailsResultsGeometryBounds = MapAdressDetailsResultsGeometryBounds();
  final MapAdressDetailsResultsGeometryBoundsNortheast? northeast = jsonConvert
      .convert<MapAdressDetailsResultsGeometryBoundsNortheast>(
      json['northeast']);
  if (northeast != null) {
    mapAdressDetailsResultsGeometryBounds.northeast = northeast;
  }
  final MapAdressDetailsResultsGeometryBoundsSouthwest? southwest = jsonConvert
      .convert<MapAdressDetailsResultsGeometryBoundsSouthwest>(
      json['southwest']);
  if (southwest != null) {
    mapAdressDetailsResultsGeometryBounds.southwest = southwest;
  }
  return mapAdressDetailsResultsGeometryBounds;
}

Map<String, dynamic> $MapAdressDetailsResultsGeometryBoundsToJson(
    MapAdressDetailsResultsGeometryBounds entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['northeast'] = entity.northeast?.toJson();
  data['southwest'] = entity.southwest?.toJson();
  return data;
}

extension MapAdressDetailsResultsGeometryBoundsExtension on MapAdressDetailsResultsGeometryBounds {
  MapAdressDetailsResultsGeometryBounds copyWith({
    MapAdressDetailsResultsGeometryBoundsNortheast? northeast,
    MapAdressDetailsResultsGeometryBoundsSouthwest? southwest,
  }) {
    return MapAdressDetailsResultsGeometryBounds()
      ..northeast = northeast ?? this.northeast
      ..southwest = southwest ?? this.southwest;
  }
}

MapAdressDetailsResultsGeometryBoundsNortheast $MapAdressDetailsResultsGeometryBoundsNortheastFromJson(
    Map<String, dynamic> json) {
  final MapAdressDetailsResultsGeometryBoundsNortheast mapAdressDetailsResultsGeometryBoundsNortheast = MapAdressDetailsResultsGeometryBoundsNortheast();
  final double? lat = jsonConvert.convert<double>(json['lat']);
  if (lat != null) {
    mapAdressDetailsResultsGeometryBoundsNortheast.lat = lat;
  }
  final double? lng = jsonConvert.convert<double>(json['lng']);
  if (lng != null) {
    mapAdressDetailsResultsGeometryBoundsNortheast.lng = lng;
  }
  return mapAdressDetailsResultsGeometryBoundsNortheast;
}

Map<String, dynamic> $MapAdressDetailsResultsGeometryBoundsNortheastToJson(
    MapAdressDetailsResultsGeometryBoundsNortheast entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['lat'] = entity.lat;
  data['lng'] = entity.lng;
  return data;
}

extension MapAdressDetailsResultsGeometryBoundsNortheastExtension on MapAdressDetailsResultsGeometryBoundsNortheast {
  MapAdressDetailsResultsGeometryBoundsNortheast copyWith({
    double? lat,
    double? lng,
  }) {
    return MapAdressDetailsResultsGeometryBoundsNortheast()
      ..lat = lat ?? this.lat
      ..lng = lng ?? this.lng;
  }
}

MapAdressDetailsResultsGeometryBoundsSouthwest $MapAdressDetailsResultsGeometryBoundsSouthwestFromJson(
    Map<String, dynamic> json) {
  final MapAdressDetailsResultsGeometryBoundsSouthwest mapAdressDetailsResultsGeometryBoundsSouthwest = MapAdressDetailsResultsGeometryBoundsSouthwest();
  final double? lat = jsonConvert.convert<double>(json['lat']);
  if (lat != null) {
    mapAdressDetailsResultsGeometryBoundsSouthwest.lat = lat;
  }
  final double? lng = jsonConvert.convert<double>(json['lng']);
  if (lng != null) {
    mapAdressDetailsResultsGeometryBoundsSouthwest.lng = lng;
  }
  return mapAdressDetailsResultsGeometryBoundsSouthwest;
}

Map<String, dynamic> $MapAdressDetailsResultsGeometryBoundsSouthwestToJson(
    MapAdressDetailsResultsGeometryBoundsSouthwest entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['lat'] = entity.lat;
  data['lng'] = entity.lng;
  return data;
}

extension MapAdressDetailsResultsGeometryBoundsSouthwestExtension on MapAdressDetailsResultsGeometryBoundsSouthwest {
  MapAdressDetailsResultsGeometryBoundsSouthwest copyWith({
    double? lat,
    double? lng,
  }) {
    return MapAdressDetailsResultsGeometryBoundsSouthwest()
      ..lat = lat ?? this.lat
      ..lng = lng ?? this.lng;
  }
}

MapAdressDetailsResultsGeometryLocation $MapAdressDetailsResultsGeometryLocationFromJson(
    Map<String, dynamic> json) {
  final MapAdressDetailsResultsGeometryLocation mapAdressDetailsResultsGeometryLocation = MapAdressDetailsResultsGeometryLocation();
  final double? lat = jsonConvert.convert<double>(json['lat']);
  if (lat != null) {
    mapAdressDetailsResultsGeometryLocation.lat = lat;
  }
  final double? lng = jsonConvert.convert<double>(json['lng']);
  if (lng != null) {
    mapAdressDetailsResultsGeometryLocation.lng = lng;
  }
  return mapAdressDetailsResultsGeometryLocation;
}

Map<String, dynamic> $MapAdressDetailsResultsGeometryLocationToJson(
    MapAdressDetailsResultsGeometryLocation entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['lat'] = entity.lat;
  data['lng'] = entity.lng;
  return data;
}

extension MapAdressDetailsResultsGeometryLocationExtension on MapAdressDetailsResultsGeometryLocation {
  MapAdressDetailsResultsGeometryLocation copyWith({
    double? lat,
    double? lng,
  }) {
    return MapAdressDetailsResultsGeometryLocation()
      ..lat = lat ?? this.lat
      ..lng = lng ?? this.lng;
  }
}

MapAdressDetailsResultsGeometryViewport $MapAdressDetailsResultsGeometryViewportFromJson(
    Map<String, dynamic> json) {
  final MapAdressDetailsResultsGeometryViewport mapAdressDetailsResultsGeometryViewport = MapAdressDetailsResultsGeometryViewport();
  final MapAdressDetailsResultsGeometryViewportNortheast? northeast = jsonConvert
      .convert<MapAdressDetailsResultsGeometryViewportNortheast>(
      json['northeast']);
  if (northeast != null) {
    mapAdressDetailsResultsGeometryViewport.northeast = northeast;
  }
  final MapAdressDetailsResultsGeometryViewportSouthwest? southwest = jsonConvert
      .convert<MapAdressDetailsResultsGeometryViewportSouthwest>(
      json['southwest']);
  if (southwest != null) {
    mapAdressDetailsResultsGeometryViewport.southwest = southwest;
  }
  return mapAdressDetailsResultsGeometryViewport;
}

Map<String, dynamic> $MapAdressDetailsResultsGeometryViewportToJson(
    MapAdressDetailsResultsGeometryViewport entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['northeast'] = entity.northeast?.toJson();
  data['southwest'] = entity.southwest?.toJson();
  return data;
}

extension MapAdressDetailsResultsGeometryViewportExtension on MapAdressDetailsResultsGeometryViewport {
  MapAdressDetailsResultsGeometryViewport copyWith({
    MapAdressDetailsResultsGeometryViewportNortheast? northeast,
    MapAdressDetailsResultsGeometryViewportSouthwest? southwest,
  }) {
    return MapAdressDetailsResultsGeometryViewport()
      ..northeast = northeast ?? this.northeast
      ..southwest = southwest ?? this.southwest;
  }
}

MapAdressDetailsResultsGeometryViewportNortheast $MapAdressDetailsResultsGeometryViewportNortheastFromJson(
    Map<String, dynamic> json) {
  final MapAdressDetailsResultsGeometryViewportNortheast mapAdressDetailsResultsGeometryViewportNortheast = MapAdressDetailsResultsGeometryViewportNortheast();
  final double? lat = jsonConvert.convert<double>(json['lat']);
  if (lat != null) {
    mapAdressDetailsResultsGeometryViewportNortheast.lat = lat;
  }
  final double? lng = jsonConvert.convert<double>(json['lng']);
  if (lng != null) {
    mapAdressDetailsResultsGeometryViewportNortheast.lng = lng;
  }
  return mapAdressDetailsResultsGeometryViewportNortheast;
}

Map<String, dynamic> $MapAdressDetailsResultsGeometryViewportNortheastToJson(
    MapAdressDetailsResultsGeometryViewportNortheast entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['lat'] = entity.lat;
  data['lng'] = entity.lng;
  return data;
}

extension MapAdressDetailsResultsGeometryViewportNortheastExtension on MapAdressDetailsResultsGeometryViewportNortheast {
  MapAdressDetailsResultsGeometryViewportNortheast copyWith({
    double? lat,
    double? lng,
  }) {
    return MapAdressDetailsResultsGeometryViewportNortheast()
      ..lat = lat ?? this.lat
      ..lng = lng ?? this.lng;
  }
}

MapAdressDetailsResultsGeometryViewportSouthwest $MapAdressDetailsResultsGeometryViewportSouthwestFromJson(
    Map<String, dynamic> json) {
  final MapAdressDetailsResultsGeometryViewportSouthwest mapAdressDetailsResultsGeometryViewportSouthwest = MapAdressDetailsResultsGeometryViewportSouthwest();
  final double? lat = jsonConvert.convert<double>(json['lat']);
  if (lat != null) {
    mapAdressDetailsResultsGeometryViewportSouthwest.lat = lat;
  }
  final double? lng = jsonConvert.convert<double>(json['lng']);
  if (lng != null) {
    mapAdressDetailsResultsGeometryViewportSouthwest.lng = lng;
  }
  return mapAdressDetailsResultsGeometryViewportSouthwest;
}

Map<String, dynamic> $MapAdressDetailsResultsGeometryViewportSouthwestToJson(
    MapAdressDetailsResultsGeometryViewportSouthwest entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['lat'] = entity.lat;
  data['lng'] = entity.lng;
  return data;
}

extension MapAdressDetailsResultsGeometryViewportSouthwestExtension on MapAdressDetailsResultsGeometryViewportSouthwest {
  MapAdressDetailsResultsGeometryViewportSouthwest copyWith({
    double? lat,
    double? lng,
  }) {
    return MapAdressDetailsResultsGeometryViewportSouthwest()
      ..lat = lat ?? this.lat
      ..lng = lng ?? this.lng;
  }
}

MapAdressDetailsResultsPlusCode $MapAdressDetailsResultsPlusCodeFromJson(
    Map<String, dynamic> json) {
  final MapAdressDetailsResultsPlusCode mapAdressDetailsResultsPlusCode = MapAdressDetailsResultsPlusCode();
  final String? compoundCode = jsonConvert.convert<String>(
      json['compound_code']);
  if (compoundCode != null) {
    mapAdressDetailsResultsPlusCode.compoundCode = compoundCode;
  }
  final String? globalCode = jsonConvert.convert<String>(json['global_code']);
  if (globalCode != null) {
    mapAdressDetailsResultsPlusCode.globalCode = globalCode;
  }
  return mapAdressDetailsResultsPlusCode;
}

Map<String, dynamic> $MapAdressDetailsResultsPlusCodeToJson(
    MapAdressDetailsResultsPlusCode entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['compound_code'] = entity.compoundCode;
  data['global_code'] = entity.globalCode;
  return data;
}

extension MapAdressDetailsResultsPlusCodeExtension on MapAdressDetailsResultsPlusCode {
  MapAdressDetailsResultsPlusCode copyWith({
    String? compoundCode,
    String? globalCode,
  }) {
    return MapAdressDetailsResultsPlusCode()
      ..compoundCode = compoundCode ?? this.compoundCode
      ..globalCode = globalCode ?? this.globalCode;
  }
}