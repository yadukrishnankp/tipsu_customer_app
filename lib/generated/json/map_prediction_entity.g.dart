import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/map_prediction_entity.dart';

MapPredictionEntity $MapPredictionEntityFromJson(Map<String, dynamic> json) {
  final MapPredictionEntity mapPredictionEntity = MapPredictionEntity();
  final List<
      MapPredictionPredictions>? predictions = (json['predictions'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<MapPredictionPredictions>(
          e) as MapPredictionPredictions).toList();
  if (predictions != null) {
    mapPredictionEntity.predictions = predictions;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    mapPredictionEntity.status = status;
  }
  return mapPredictionEntity;
}

Map<String, dynamic> $MapPredictionEntityToJson(MapPredictionEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['predictions'] = entity.predictions?.map((v) => v.toJson()).toList();
  data['status'] = entity.status;
  return data;
}

extension MapPredictionEntityExtension on MapPredictionEntity {
  MapPredictionEntity copyWith({
    List<MapPredictionPredictions>? predictions,
    String? status,
  }) {
    return MapPredictionEntity()
      ..predictions = predictions ?? this.predictions
      ..status = status ?? this.status;
  }
}

MapPredictionPredictions $MapPredictionPredictionsFromJson(
    Map<String, dynamic> json) {
  final MapPredictionPredictions mapPredictionPredictions = MapPredictionPredictions();
  final String? description = jsonConvert.convert<String>(json['description']);
  if (description != null) {
    mapPredictionPredictions.description = description;
  }
  final List<
      MapPredictionPredictionsMatchedSubstrings>? matchedSubstrings = (json['matched_substrings'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<MapPredictionPredictionsMatchedSubstrings>(
          e) as MapPredictionPredictionsMatchedSubstrings).toList();
  if (matchedSubstrings != null) {
    mapPredictionPredictions.matchedSubstrings = matchedSubstrings;
  }
  final String? placeId = jsonConvert.convert<String>(json['place_id']);
  if (placeId != null) {
    mapPredictionPredictions.placeId = placeId;
  }
  final String? reference = jsonConvert.convert<String>(json['reference']);
  if (reference != null) {
    mapPredictionPredictions.reference = reference;
  }
  final MapPredictionPredictionsStructuredFormatting? structuredFormatting = jsonConvert
      .convert<MapPredictionPredictionsStructuredFormatting>(
      json['structured_formatting']);
  if (structuredFormatting != null) {
    mapPredictionPredictions.structuredFormatting = structuredFormatting;
  }
  final List<MapPredictionPredictionsTerms>? terms = (json['terms'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<MapPredictionPredictionsTerms>(
          e) as MapPredictionPredictionsTerms).toList();
  if (terms != null) {
    mapPredictionPredictions.terms = terms;
  }
  final List<String>? types = (json['types'] as List<dynamic>?)?.map(
          (e) => jsonConvert.convert<String>(e) as String).toList();
  if (types != null) {
    mapPredictionPredictions.types = types;
  }
  return mapPredictionPredictions;
}

Map<String, dynamic> $MapPredictionPredictionsToJson(
    MapPredictionPredictions entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['description'] = entity.description;
  data['matched_substrings'] =
      entity.matchedSubstrings?.map((v) => v.toJson()).toList();
  data['place_id'] = entity.placeId;
  data['reference'] = entity.reference;
  data['structured_formatting'] = entity.structuredFormatting?.toJson();
  data['terms'] = entity.terms?.map((v) => v.toJson()).toList();
  data['types'] = entity.types;
  return data;
}

extension MapPredictionPredictionsExtension on MapPredictionPredictions {
  MapPredictionPredictions copyWith({
    String? description,
    List<MapPredictionPredictionsMatchedSubstrings>? matchedSubstrings,
    String? placeId,
    String? reference,
    MapPredictionPredictionsStructuredFormatting? structuredFormatting,
    List<MapPredictionPredictionsTerms>? terms,
    List<String>? types,
  }) {
    return MapPredictionPredictions()
      ..description = description ?? this.description
      ..matchedSubstrings = matchedSubstrings ?? this.matchedSubstrings
      ..placeId = placeId ?? this.placeId
      ..reference = reference ?? this.reference
      ..structuredFormatting = structuredFormatting ?? this.structuredFormatting
      ..terms = terms ?? this.terms
      ..types = types ?? this.types;
  }
}

MapPredictionPredictionsMatchedSubstrings $MapPredictionPredictionsMatchedSubstringsFromJson(
    Map<String, dynamic> json) {
  final MapPredictionPredictionsMatchedSubstrings mapPredictionPredictionsMatchedSubstrings = MapPredictionPredictionsMatchedSubstrings();
  final int? length = jsonConvert.convert<int>(json['length']);
  if (length != null) {
    mapPredictionPredictionsMatchedSubstrings.length = length;
  }
  final int? offset = jsonConvert.convert<int>(json['offset']);
  if (offset != null) {
    mapPredictionPredictionsMatchedSubstrings.offset = offset;
  }
  return mapPredictionPredictionsMatchedSubstrings;
}

Map<String, dynamic> $MapPredictionPredictionsMatchedSubstringsToJson(
    MapPredictionPredictionsMatchedSubstrings entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['length'] = entity.length;
  data['offset'] = entity.offset;
  return data;
}

extension MapPredictionPredictionsMatchedSubstringsExtension on MapPredictionPredictionsMatchedSubstrings {
  MapPredictionPredictionsMatchedSubstrings copyWith({
    int? length,
    int? offset,
  }) {
    return MapPredictionPredictionsMatchedSubstrings()
      ..length = length ?? this.length
      ..offset = offset ?? this.offset;
  }
}

MapPredictionPredictionsStructuredFormatting $MapPredictionPredictionsStructuredFormattingFromJson(
    Map<String, dynamic> json) {
  final MapPredictionPredictionsStructuredFormatting mapPredictionPredictionsStructuredFormatting = MapPredictionPredictionsStructuredFormatting();
  final String? mainText = jsonConvert.convert<String>(json['main_text']);
  if (mainText != null) {
    mapPredictionPredictionsStructuredFormatting.mainText = mainText;
  }
  final List<
      MapPredictionPredictionsStructuredFormattingMainTextMatchedSubstrings>? mainTextMatchedSubstrings = (json['main_text_matched_substrings'] as List<
      dynamic>?)
      ?.map(
          (e) =>
      jsonConvert.convert<
          MapPredictionPredictionsStructuredFormattingMainTextMatchedSubstrings>(
          e) as MapPredictionPredictionsStructuredFormattingMainTextMatchedSubstrings)
      .toList();
  if (mainTextMatchedSubstrings != null) {
    mapPredictionPredictionsStructuredFormatting.mainTextMatchedSubstrings =
        mainTextMatchedSubstrings;
  }
  final String? secondaryText = jsonConvert.convert<String>(
      json['secondary_text']);
  if (secondaryText != null) {
    mapPredictionPredictionsStructuredFormatting.secondaryText = secondaryText;
  }
  return mapPredictionPredictionsStructuredFormatting;
}

Map<String, dynamic> $MapPredictionPredictionsStructuredFormattingToJson(
    MapPredictionPredictionsStructuredFormatting entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['main_text'] = entity.mainText;
  data['main_text_matched_substrings'] =
      entity.mainTextMatchedSubstrings?.map((v) => v.toJson()).toList();
  data['secondary_text'] = entity.secondaryText;
  return data;
}

extension MapPredictionPredictionsStructuredFormattingExtension on MapPredictionPredictionsStructuredFormatting {
  MapPredictionPredictionsStructuredFormatting copyWith({
    String? mainText,
    List<
        MapPredictionPredictionsStructuredFormattingMainTextMatchedSubstrings>? mainTextMatchedSubstrings,
    String? secondaryText,
  }) {
    return MapPredictionPredictionsStructuredFormatting()
      ..mainText = mainText ?? this.mainText
      ..mainTextMatchedSubstrings = mainTextMatchedSubstrings ??
          this.mainTextMatchedSubstrings
      ..secondaryText = secondaryText ?? this.secondaryText;
  }
}

MapPredictionPredictionsStructuredFormattingMainTextMatchedSubstrings $MapPredictionPredictionsStructuredFormattingMainTextMatchedSubstringsFromJson(
    Map<String, dynamic> json) {
  final MapPredictionPredictionsStructuredFormattingMainTextMatchedSubstrings mapPredictionPredictionsStructuredFormattingMainTextMatchedSubstrings = MapPredictionPredictionsStructuredFormattingMainTextMatchedSubstrings();
  final int? length = jsonConvert.convert<int>(json['length']);
  if (length != null) {
    mapPredictionPredictionsStructuredFormattingMainTextMatchedSubstrings
        .length = length;
  }
  final int? offset = jsonConvert.convert<int>(json['offset']);
  if (offset != null) {
    mapPredictionPredictionsStructuredFormattingMainTextMatchedSubstrings
        .offset = offset;
  }
  return mapPredictionPredictionsStructuredFormattingMainTextMatchedSubstrings;
}

Map<String,
    dynamic> $MapPredictionPredictionsStructuredFormattingMainTextMatchedSubstringsToJson(
    MapPredictionPredictionsStructuredFormattingMainTextMatchedSubstrings entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['length'] = entity.length;
  data['offset'] = entity.offset;
  return data;
}

extension MapPredictionPredictionsStructuredFormattingMainTextMatchedSubstringsExtension on MapPredictionPredictionsStructuredFormattingMainTextMatchedSubstrings {
  MapPredictionPredictionsStructuredFormattingMainTextMatchedSubstrings copyWith(
      {
        int? length,
        int? offset,
      }) {
    return MapPredictionPredictionsStructuredFormattingMainTextMatchedSubstrings()
      ..length = length ?? this.length
      ..offset = offset ?? this.offset;
  }
}

MapPredictionPredictionsTerms $MapPredictionPredictionsTermsFromJson(
    Map<String, dynamic> json) {
  final MapPredictionPredictionsTerms mapPredictionPredictionsTerms = MapPredictionPredictionsTerms();
  final int? offset = jsonConvert.convert<int>(json['offset']);
  if (offset != null) {
    mapPredictionPredictionsTerms.offset = offset;
  }
  final String? value = jsonConvert.convert<String>(json['value']);
  if (value != null) {
    mapPredictionPredictionsTerms.value = value;
  }
  return mapPredictionPredictionsTerms;
}

Map<String, dynamic> $MapPredictionPredictionsTermsToJson(
    MapPredictionPredictionsTerms entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['offset'] = entity.offset;
  data['value'] = entity.value;
  return data;
}

extension MapPredictionPredictionsTermsExtension on MapPredictionPredictionsTerms {
  MapPredictionPredictionsTerms copyWith({
    int? offset,
    String? value,
  }) {
    return MapPredictionPredictionsTerms()
      ..offset = offset ?? this.offset
      ..value = value ?? this.value;
  }
}