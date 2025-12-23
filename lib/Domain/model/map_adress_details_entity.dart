import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/map_adress_details_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class MapAdressDetailsEntity {
	@JSONField(name: "plus_code")
	MapAdressDetailsPlusCode? plusCode;
	List<MapAdressDetailsResults>? results;
	String? status;

	MapAdressDetailsEntity();

	factory MapAdressDetailsEntity.fromJson(Map<String, dynamic> json) => $MapAdressDetailsEntityFromJson(json);

	Map<String, dynamic> toJson() => $MapAdressDetailsEntityToJson(this);

	MapAdressDetailsEntity copyWith({MapAdressDetailsPlusCode? plusCode, List<MapAdressDetailsResults>? results, String? status}) {
		return MapAdressDetailsEntity()
			..plusCode= plusCode ?? this.plusCode
			..results= results ?? this.results
			..status= status ?? this.status;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MapAdressDetailsPlusCode {
	@JSONField(name: "compound_code")
	String? compoundCode;
	@JSONField(name: "global_code")
	String? globalCode;

	MapAdressDetailsPlusCode();

	factory MapAdressDetailsPlusCode.fromJson(Map<String, dynamic> json) => $MapAdressDetailsPlusCodeFromJson(json);

	Map<String, dynamic> toJson() => $MapAdressDetailsPlusCodeToJson(this);

	MapAdressDetailsPlusCode copyWith({String? compoundCode, String? globalCode}) {
		return MapAdressDetailsPlusCode()
			..compoundCode= compoundCode ?? this.compoundCode
			..globalCode= globalCode ?? this.globalCode;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MapAdressDetailsResults {
	@JSONField(name: "address_components")
	List<MapAdressDetailsResultsAddressComponents>? addressComponents;
	@JSONField(name: "formatted_address")
	String? formattedAddress;
	MapAdressDetailsResultsGeometry? geometry;
	@JSONField(name: "place_id")
	String? placeId;
	List<String>? types;
	@JSONField(name: "plus_code")
	MapAdressDetailsResultsPlusCode? plusCode;

	MapAdressDetailsResults();

	factory MapAdressDetailsResults.fromJson(Map<String, dynamic> json) => $MapAdressDetailsResultsFromJson(json);

	Map<String, dynamic> toJson() => $MapAdressDetailsResultsToJson(this);

	MapAdressDetailsResults copyWith({List<MapAdressDetailsResultsAddressComponents>? addressComponents, String? formattedAddress, MapAdressDetailsResultsGeometry? geometry, String? placeId, List<String>? types, MapAdressDetailsResultsPlusCode? plusCode}) {
		return MapAdressDetailsResults()
			..addressComponents= addressComponents ?? this.addressComponents
			..formattedAddress= formattedAddress ?? this.formattedAddress
			..geometry= geometry ?? this.geometry
			..placeId= placeId ?? this.placeId
			..types= types ?? this.types
			..plusCode= plusCode ?? this.plusCode;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MapAdressDetailsResultsAddressComponents {
	@JSONField(name: "long_name")
	String? longName;
	@JSONField(name: "short_name")
	String? shortName;
	List<String>? types;

	MapAdressDetailsResultsAddressComponents();

	factory MapAdressDetailsResultsAddressComponents.fromJson(Map<String, dynamic> json) => $MapAdressDetailsResultsAddressComponentsFromJson(json);

	Map<String, dynamic> toJson() => $MapAdressDetailsResultsAddressComponentsToJson(this);

	MapAdressDetailsResultsAddressComponents copyWith({String? longName, String? shortName, List<String>? types}) {
		return MapAdressDetailsResultsAddressComponents()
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
class MapAdressDetailsResultsGeometry {
	MapAdressDetailsResultsGeometryBounds? bounds;
	MapAdressDetailsResultsGeometryLocation? location;
	@JSONField(name: "location_type")
	String? locationType;
	MapAdressDetailsResultsGeometryViewport? viewport;

	MapAdressDetailsResultsGeometry();

	factory MapAdressDetailsResultsGeometry.fromJson(Map<String, dynamic> json) => $MapAdressDetailsResultsGeometryFromJson(json);

	Map<String, dynamic> toJson() => $MapAdressDetailsResultsGeometryToJson(this);

	MapAdressDetailsResultsGeometry copyWith({MapAdressDetailsResultsGeometryBounds? bounds, MapAdressDetailsResultsGeometryLocation? location, String? locationType, MapAdressDetailsResultsGeometryViewport? viewport}) {
		return MapAdressDetailsResultsGeometry()
			..bounds= bounds ?? this.bounds
			..location= location ?? this.location
			..locationType= locationType ?? this.locationType
			..viewport= viewport ?? this.viewport;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MapAdressDetailsResultsGeometryBounds {
	MapAdressDetailsResultsGeometryBoundsNortheast? northeast;
	MapAdressDetailsResultsGeometryBoundsSouthwest? southwest;

	MapAdressDetailsResultsGeometryBounds();

	factory MapAdressDetailsResultsGeometryBounds.fromJson(Map<String, dynamic> json) => $MapAdressDetailsResultsGeometryBoundsFromJson(json);

	Map<String, dynamic> toJson() => $MapAdressDetailsResultsGeometryBoundsToJson(this);

	MapAdressDetailsResultsGeometryBounds copyWith({MapAdressDetailsResultsGeometryBoundsNortheast? northeast, MapAdressDetailsResultsGeometryBoundsSouthwest? southwest}) {
		return MapAdressDetailsResultsGeometryBounds()
			..northeast= northeast ?? this.northeast
			..southwest= southwest ?? this.southwest;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MapAdressDetailsResultsGeometryBoundsNortheast {
	double? lat;
	double? lng;

	MapAdressDetailsResultsGeometryBoundsNortheast();

	factory MapAdressDetailsResultsGeometryBoundsNortheast.fromJson(Map<String, dynamic> json) => $MapAdressDetailsResultsGeometryBoundsNortheastFromJson(json);

	Map<String, dynamic> toJson() => $MapAdressDetailsResultsGeometryBoundsNortheastToJson(this);

	MapAdressDetailsResultsGeometryBoundsNortheast copyWith({double? lat, double? lng}) {
		return MapAdressDetailsResultsGeometryBoundsNortheast()
			..lat= lat ?? this.lat
			..lng= lng ?? this.lng;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MapAdressDetailsResultsGeometryBoundsSouthwest {
	double? lat;
	double? lng;

	MapAdressDetailsResultsGeometryBoundsSouthwest();

	factory MapAdressDetailsResultsGeometryBoundsSouthwest.fromJson(Map<String, dynamic> json) => $MapAdressDetailsResultsGeometryBoundsSouthwestFromJson(json);

	Map<String, dynamic> toJson() => $MapAdressDetailsResultsGeometryBoundsSouthwestToJson(this);

	MapAdressDetailsResultsGeometryBoundsSouthwest copyWith({double? lat, double? lng}) {
		return MapAdressDetailsResultsGeometryBoundsSouthwest()
			..lat= lat ?? this.lat
			..lng= lng ?? this.lng;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MapAdressDetailsResultsGeometryLocation {
	double? lat;
	double? lng;

	MapAdressDetailsResultsGeometryLocation();

	factory MapAdressDetailsResultsGeometryLocation.fromJson(Map<String, dynamic> json) => $MapAdressDetailsResultsGeometryLocationFromJson(json);

	Map<String, dynamic> toJson() => $MapAdressDetailsResultsGeometryLocationToJson(this);

	MapAdressDetailsResultsGeometryLocation copyWith({double? lat, double? lng}) {
		return MapAdressDetailsResultsGeometryLocation()
			..lat= lat ?? this.lat
			..lng= lng ?? this.lng;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MapAdressDetailsResultsGeometryViewport {
	MapAdressDetailsResultsGeometryViewportNortheast? northeast;
	MapAdressDetailsResultsGeometryViewportSouthwest? southwest;

	MapAdressDetailsResultsGeometryViewport();

	factory MapAdressDetailsResultsGeometryViewport.fromJson(Map<String, dynamic> json) => $MapAdressDetailsResultsGeometryViewportFromJson(json);

	Map<String, dynamic> toJson() => $MapAdressDetailsResultsGeometryViewportToJson(this);

	MapAdressDetailsResultsGeometryViewport copyWith({MapAdressDetailsResultsGeometryViewportNortheast? northeast, MapAdressDetailsResultsGeometryViewportSouthwest? southwest}) {
		return MapAdressDetailsResultsGeometryViewport()
			..northeast= northeast ?? this.northeast
			..southwest= southwest ?? this.southwest;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MapAdressDetailsResultsGeometryViewportNortheast {
	double? lat;
	double? lng;

	MapAdressDetailsResultsGeometryViewportNortheast();

	factory MapAdressDetailsResultsGeometryViewportNortheast.fromJson(Map<String, dynamic> json) => $MapAdressDetailsResultsGeometryViewportNortheastFromJson(json);

	Map<String, dynamic> toJson() => $MapAdressDetailsResultsGeometryViewportNortheastToJson(this);

	MapAdressDetailsResultsGeometryViewportNortheast copyWith({double? lat, double? lng}) {
		return MapAdressDetailsResultsGeometryViewportNortheast()
			..lat= lat ?? this.lat
			..lng= lng ?? this.lng;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MapAdressDetailsResultsGeometryViewportSouthwest {
	double? lat;
	double? lng;

	MapAdressDetailsResultsGeometryViewportSouthwest();

	factory MapAdressDetailsResultsGeometryViewportSouthwest.fromJson(Map<String, dynamic> json) => $MapAdressDetailsResultsGeometryViewportSouthwestFromJson(json);

	Map<String, dynamic> toJson() => $MapAdressDetailsResultsGeometryViewportSouthwestToJson(this);

	MapAdressDetailsResultsGeometryViewportSouthwest copyWith({double? lat, double? lng}) {
		return MapAdressDetailsResultsGeometryViewportSouthwest()
			..lat= lat ?? this.lat
			..lng= lng ?? this.lng;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MapAdressDetailsResultsPlusCode {
	@JSONField(name: "compound_code")
	String? compoundCode;
	@JSONField(name: "global_code")
	String? globalCode;

	MapAdressDetailsResultsPlusCode();

	factory MapAdressDetailsResultsPlusCode.fromJson(Map<String, dynamic> json) => $MapAdressDetailsResultsPlusCodeFromJson(json);

	Map<String, dynamic> toJson() => $MapAdressDetailsResultsPlusCodeToJson(this);

	MapAdressDetailsResultsPlusCode copyWith({String? compoundCode, String? globalCode}) {
		return MapAdressDetailsResultsPlusCode()
			..compoundCode= compoundCode ?? this.compoundCode
			..globalCode= globalCode ?? this.globalCode;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}