import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/map_prediction_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class MapPredictionEntity {
	List<MapPredictionPredictions>? predictions;
	String? status;

	MapPredictionEntity();

	factory MapPredictionEntity.fromJson(Map<String, dynamic> json) => $MapPredictionEntityFromJson(json);

	Map<String, dynamic> toJson() => $MapPredictionEntityToJson(this);

	MapPredictionEntity copyWith({List<MapPredictionPredictions>? predictions, String? status}) {
		return MapPredictionEntity()
			..predictions= predictions ?? this.predictions
			..status= status ?? this.status;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MapPredictionPredictions {
	String? description;
	@JSONField(name: "matched_substrings")
	List<MapPredictionPredictionsMatchedSubstrings>? matchedSubstrings;
	@JSONField(name: "place_id")
	String? placeId;
	String? reference;
	@JSONField(name: "structured_formatting")
	MapPredictionPredictionsStructuredFormatting? structuredFormatting;
	List<MapPredictionPredictionsTerms>? terms;
	List<String>? types;

	MapPredictionPredictions();

	factory MapPredictionPredictions.fromJson(Map<String, dynamic> json) => $MapPredictionPredictionsFromJson(json);

	Map<String, dynamic> toJson() => $MapPredictionPredictionsToJson(this);

	MapPredictionPredictions copyWith({String? description, List<MapPredictionPredictionsMatchedSubstrings>? matchedSubstrings, String? placeId, String? reference, MapPredictionPredictionsStructuredFormatting? structuredFormatting, List<MapPredictionPredictionsTerms>? terms, List<String>? types}) {
		return MapPredictionPredictions()
			..description= description ?? this.description
			..matchedSubstrings= matchedSubstrings ?? this.matchedSubstrings
			..placeId= placeId ?? this.placeId
			..reference= reference ?? this.reference
			..structuredFormatting= structuredFormatting ?? this.structuredFormatting
			..terms= terms ?? this.terms
			..types= types ?? this.types;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MapPredictionPredictionsMatchedSubstrings {
	int? length;
	int? offset;

	MapPredictionPredictionsMatchedSubstrings();

	factory MapPredictionPredictionsMatchedSubstrings.fromJson(Map<String, dynamic> json) => $MapPredictionPredictionsMatchedSubstringsFromJson(json);

	Map<String, dynamic> toJson() => $MapPredictionPredictionsMatchedSubstringsToJson(this);

	MapPredictionPredictionsMatchedSubstrings copyWith({int? length, int? offset}) {
		return MapPredictionPredictionsMatchedSubstrings()
			..length= length ?? this.length
			..offset= offset ?? this.offset;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MapPredictionPredictionsStructuredFormatting {
	@JSONField(name: "main_text")
	String? mainText;
	@JSONField(name: "main_text_matched_substrings")
	List<MapPredictionPredictionsStructuredFormattingMainTextMatchedSubstrings>? mainTextMatchedSubstrings;
	@JSONField(name: "secondary_text")
	String? secondaryText;

	MapPredictionPredictionsStructuredFormatting();

	factory MapPredictionPredictionsStructuredFormatting.fromJson(Map<String, dynamic> json) => $MapPredictionPredictionsStructuredFormattingFromJson(json);

	Map<String, dynamic> toJson() => $MapPredictionPredictionsStructuredFormattingToJson(this);

	MapPredictionPredictionsStructuredFormatting copyWith({String? mainText, List<MapPredictionPredictionsStructuredFormattingMainTextMatchedSubstrings>? mainTextMatchedSubstrings, String? secondaryText}) {
		return MapPredictionPredictionsStructuredFormatting()
			..mainText= mainText ?? this.mainText
			..mainTextMatchedSubstrings= mainTextMatchedSubstrings ?? this.mainTextMatchedSubstrings
			..secondaryText= secondaryText ?? this.secondaryText;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MapPredictionPredictionsStructuredFormattingMainTextMatchedSubstrings {
	int? length;
	int? offset;

	MapPredictionPredictionsStructuredFormattingMainTextMatchedSubstrings();

	factory MapPredictionPredictionsStructuredFormattingMainTextMatchedSubstrings.fromJson(Map<String, dynamic> json) => $MapPredictionPredictionsStructuredFormattingMainTextMatchedSubstringsFromJson(json);

	Map<String, dynamic> toJson() => $MapPredictionPredictionsStructuredFormattingMainTextMatchedSubstringsToJson(this);

	MapPredictionPredictionsStructuredFormattingMainTextMatchedSubstrings copyWith({int? length, int? offset}) {
		return MapPredictionPredictionsStructuredFormattingMainTextMatchedSubstrings()
			..length= length ?? this.length
			..offset= offset ?? this.offset;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MapPredictionPredictionsTerms {
	int? offset;
	String? value;

	MapPredictionPredictionsTerms();

	factory MapPredictionPredictionsTerms.fromJson(Map<String, dynamic> json) => $MapPredictionPredictionsTermsFromJson(json);

	Map<String, dynamic> toJson() => $MapPredictionPredictionsTermsToJson(this);

	MapPredictionPredictionsTerms copyWith({int? offset, String? value}) {
		return MapPredictionPredictionsTerms()
			..offset= offset ?? this.offset
			..value= value ?? this.value;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}