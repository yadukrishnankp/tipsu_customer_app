import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/map_place_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class MapPlaceEntity {
	@JSONField(name: "html_attributions")
	List<dynamic>? htmlAttributions;
	MapPlaceResult? result;
	String? status;

	MapPlaceEntity();

	factory MapPlaceEntity.fromJson(Map<String, dynamic> json) => $MapPlaceEntityFromJson(json);

	Map<String, dynamic> toJson() => $MapPlaceEntityToJson(this);

	MapPlaceEntity copyWith({List<dynamic>? htmlAttributions, MapPlaceResult? result, String? status}) {
		return MapPlaceEntity()
			..htmlAttributions= htmlAttributions ?? this.htmlAttributions
			..result= result ?? this.result
			..status= status ?? this.status;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MapPlaceResult {
	@JSONField(name: "address_components")
	List<MapPlaceResultAddressComponents>? addressComponents;
	@JSONField(name: "adr_address")
	String? adrAddress;
	@JSONField(name: "formatted_address")
	String? formattedAddress;
	MapPlaceResultGeometry? geometry;
	String? icon;
	@JSONField(name: "icon_background_color")
	String? iconBackgroundColor;
	@JSONField(name: "icon_mask_base_uri")
	String? iconMaskBaseUri;
	String? name;
	List<MapPlaceResultPhotos>? photos;
	@JSONField(name: "place_id")
	String? placeId;
	String? reference;
	List<String>? types;
	String? url;
	@JSONField(name: "utc_offset")
	int? utcOffset;
	String? vicinity;

	MapPlaceResult();

	factory MapPlaceResult.fromJson(Map<String, dynamic> json) => $MapPlaceResultFromJson(json);

	Map<String, dynamic> toJson() => $MapPlaceResultToJson(this);

	MapPlaceResult copyWith({List<MapPlaceResultAddressComponents>? addressComponents, String? adrAddress, String? formattedAddress, MapPlaceResultGeometry? geometry, String? icon, String? iconBackgroundColor, String? iconMaskBaseUri, String? name, List<MapPlaceResultPhotos>? photos, String? placeId, String? reference, List<String>? types, String? url, int? utcOffset, String? vicinity}) {
		return MapPlaceResult()
			..addressComponents= addressComponents ?? this.addressComponents
			..adrAddress= adrAddress ?? this.adrAddress
			..formattedAddress= formattedAddress ?? this.formattedAddress
			..geometry= geometry ?? this.geometry
			..icon= icon ?? this.icon
			..iconBackgroundColor= iconBackgroundColor ?? this.iconBackgroundColor
			..iconMaskBaseUri= iconMaskBaseUri ?? this.iconMaskBaseUri
			..name= name ?? this.name
			..photos= photos ?? this.photos
			..placeId= placeId ?? this.placeId
			..reference= reference ?? this.reference
			..types= types ?? this.types
			..url= url ?? this.url
			..utcOffset= utcOffset ?? this.utcOffset
			..vicinity= vicinity ?? this.vicinity;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MapPlaceResultAddressComponents {
	@JSONField(name: "long_name")
	String? longName;
	@JSONField(name: "short_name")
	String? shortName;
	List<String>? types;

	MapPlaceResultAddressComponents();

	factory MapPlaceResultAddressComponents.fromJson(Map<String, dynamic> json) => $MapPlaceResultAddressComponentsFromJson(json);

	Map<String, dynamic> toJson() => $MapPlaceResultAddressComponentsToJson(this);

	MapPlaceResultAddressComponents copyWith({String? longName, String? shortName, List<String>? types}) {
		return MapPlaceResultAddressComponents()
			..longName= longName ?? this.longName
			..shortName= shortName ?? this.shortName
			..types= types ?? this.types;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MapPlaceResultGeometry {
	MapPlaceResultGeometryLocation? location;
	MapPlaceResultGeometryViewport? viewport;

	MapPlaceResultGeometry();

	factory MapPlaceResultGeometry.fromJson(Map<String, dynamic> json) => $MapPlaceResultGeometryFromJson(json);

	Map<String, dynamic> toJson() => $MapPlaceResultGeometryToJson(this);

	MapPlaceResultGeometry copyWith({MapPlaceResultGeometryLocation? location, MapPlaceResultGeometryViewport? viewport}) {
		return MapPlaceResultGeometry()
			..location= location ?? this.location
			..viewport= viewport ?? this.viewport;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MapPlaceResultGeometryLocation {
	double? lat;
	double? lng;

	MapPlaceResultGeometryLocation();

	factory MapPlaceResultGeometryLocation.fromJson(Map<String, dynamic> json) => $MapPlaceResultGeometryLocationFromJson(json);

	Map<String, dynamic> toJson() => $MapPlaceResultGeometryLocationToJson(this);

	MapPlaceResultGeometryLocation copyWith({double? lat, double? lng}) {
		return MapPlaceResultGeometryLocation()
			..lat= lat ?? this.lat
			..lng= lng ?? this.lng;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MapPlaceResultGeometryViewport {
	MapPlaceResultGeometryViewportNortheast? northeast;
	MapPlaceResultGeometryViewportSouthwest? southwest;

	MapPlaceResultGeometryViewport();

	factory MapPlaceResultGeometryViewport.fromJson(Map<String, dynamic> json) => $MapPlaceResultGeometryViewportFromJson(json);

	Map<String, dynamic> toJson() => $MapPlaceResultGeometryViewportToJson(this);

	MapPlaceResultGeometryViewport copyWith({MapPlaceResultGeometryViewportNortheast? northeast, MapPlaceResultGeometryViewportSouthwest? southwest}) {
		return MapPlaceResultGeometryViewport()
			..northeast= northeast ?? this.northeast
			..southwest= southwest ?? this.southwest;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MapPlaceResultGeometryViewportNortheast {
	double? lat;
	double? lng;

	MapPlaceResultGeometryViewportNortheast();

	factory MapPlaceResultGeometryViewportNortheast.fromJson(Map<String, dynamic> json) => $MapPlaceResultGeometryViewportNortheastFromJson(json);

	Map<String, dynamic> toJson() => $MapPlaceResultGeometryViewportNortheastToJson(this);

	MapPlaceResultGeometryViewportNortheast copyWith({double? lat, double? lng}) {
		return MapPlaceResultGeometryViewportNortheast()
			..lat= lat ?? this.lat
			..lng= lng ?? this.lng;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MapPlaceResultGeometryViewportSouthwest {
	double? lat;
	double? lng;

	MapPlaceResultGeometryViewportSouthwest();

	factory MapPlaceResultGeometryViewportSouthwest.fromJson(Map<String, dynamic> json) => $MapPlaceResultGeometryViewportSouthwestFromJson(json);

	Map<String, dynamic> toJson() => $MapPlaceResultGeometryViewportSouthwestToJson(this);

	MapPlaceResultGeometryViewportSouthwest copyWith({double? lat, double? lng}) {
		return MapPlaceResultGeometryViewportSouthwest()
			..lat= lat ?? this.lat
			..lng= lng ?? this.lng;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MapPlaceResultPhotos {
	int? height;
	@JSONField(name: "html_attributions")
	List<String>? htmlAttributions;
	@JSONField(name: "photo_reference")
	String? photoReference;
	int? width;

	MapPlaceResultPhotos();

	factory MapPlaceResultPhotos.fromJson(Map<String, dynamic> json) => $MapPlaceResultPhotosFromJson(json);

	Map<String, dynamic> toJson() => $MapPlaceResultPhotosToJson(this);

	MapPlaceResultPhotos copyWith({int? height, List<String>? htmlAttributions, String? photoReference, int? width}) {
		return MapPlaceResultPhotos()
			..height= height ?? this.height
			..htmlAttributions= htmlAttributions ?? this.htmlAttributions
			..photoReference= photoReference ?? this.photoReference
			..width= width ?? this.width;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}