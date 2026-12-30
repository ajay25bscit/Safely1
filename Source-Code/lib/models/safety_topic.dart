import 'dart:convert';

class OfficialReference {
  const OfficialReference({
    required this.titleEn,
    required this.titleTa,
    required this.url,
    required this.authority,
  });

  final String titleEn;
  final String titleTa;
  final String url;
  final String authority;

  String title(String languageCode) =>
      languageCode == 'ta' ? titleTa : titleEn;

  factory OfficialReference.fromJson(Map<String, dynamic> json) {
    return OfficialReference(
      titleEn: json['title_en'] as String,
      titleTa: json['title_ta'] as String,
      url: json['url'] as String,
      authority: json['authority'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'title_en': titleEn,
        'title_ta': titleTa,
        'url': url,
        'authority': authority,
      };
}

class SafetyTopic {
  const SafetyTopic({
    required this.id,
    required this.categoryId,
    required this.slug,
    required this.titleEn,
    required this.titleTa,
    required this.summaryEn,
    required this.summaryTa,
    required this.rightsEn,
    required this.rightsTa,
    required this.exampleEn,
    required this.exampleTa,
    required this.actionsEn,
    required this.actionsTa,
    required this.precautionsEn,
    required this.precautionsTa,
    required this.references,
    required this.keywordsEn,
    required this.keywordsTa,
    required this.featured,
    required this.lastReviewed,
    this.categorySlug,
  });

  final int id;
  final int categoryId;
  final String slug;
  final String titleEn;
  final String titleTa;
  final String summaryEn;
  final String summaryTa;
  final List<String> rightsEn;
  final List<String> rightsTa;
  final String exampleEn;
  final String exampleTa;
  final List<String> actionsEn;
  final List<String> actionsTa;
  final List<String> precautionsEn;
  final List<String> precautionsTa;
  final List<OfficialReference> references;
  final String keywordsEn;
  final String keywordsTa;
  final bool featured;
  final String lastReviewed;
  final String? categorySlug;

  String title(String languageCode) =>
      languageCode == 'ta' ? titleTa : titleEn;
  String summary(String languageCode) =>
      languageCode == 'ta' ? summaryTa : summaryEn;
  String example(String languageCode) =>
      languageCode == 'ta' ? exampleTa : exampleEn;
  List<String> rights(String languageCode) =>
      languageCode == 'ta' ? rightsTa : rightsEn;
  List<String> actions(String languageCode) =>
      languageCode == 'ta' ? actionsTa : actionsEn;
  List<String> precautions(String languageCode) =>
      languageCode == 'ta' ? precautionsTa : precautionsEn;

  static List<String> _decodeList(Object? raw) {
    if (raw is List) return raw.map((e) => e.toString()).toList();
    if (raw is String) {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded.map((e) => e.toString()).toList();
      }
    }
    return const <String>[];
  }

  factory SafetyTopic.fromMap(Map<String, Object?> map) {
    final refsRaw = jsonDecode(map['references_json'] as String) as List;
    return SafetyTopic(
      id: map['id'] as int,
      categoryId: map['category_id'] as int,
      slug: map['slug'] as String,
      titleEn: map['title_en'] as String,
      titleTa: map['title_ta'] as String,
      summaryEn: map['summary_en'] as String,
      summaryTa: map['summary_ta'] as String,
      rightsEn: _decodeList(map['rights_en_json']),
      rightsTa: _decodeList(map['rights_ta_json']),
      exampleEn: map['example_en'] as String,
      exampleTa: map['example_ta'] as String,
      actionsEn: _decodeList(map['actions_en_json']),
      actionsTa: _decodeList(map['actions_ta_json']),
      precautionsEn: _decodeList(map['precautions_en_json']),
      precautionsTa: _decodeList(map['precautions_ta_json']),
      references: refsRaw
          .whereType<Map>()
          .map((e) => OfficialReference.fromJson(
              Map<String, dynamic>.from(e)))
          .toList(),
      keywordsEn: map['keywords_en'] as String,
      keywordsTa: map['keywords_ta'] as String,
      featured: (map['featured'] as int? ?? 0) == 1,
      lastReviewed:
          map['last_reviewed'] as String? ?? '2026-12-01',
      categorySlug: map['category_slug'] as String?,
    );
  }

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'category_id': categoryId,
      'slug': slug,
      'title_en': titleEn,
      'title_ta': titleTa,
      'summary_en': summaryEn,
      'summary_ta': summaryTa,
      'rights_en_json': jsonEncode(rightsEn),
      'rights_ta_json': jsonEncode(rightsTa),
      'example_en': exampleEn,
      'example_ta': exampleTa,
      'actions_en_json': jsonEncode(actionsEn),
      'actions_ta_json': jsonEncode(actionsTa),
      'precautions_en_json': jsonEncode(precautionsEn),
      'precautions_ta_json': jsonEncode(precautionsTa),
      'references_json': jsonEncode(
        references.map((r) => r.toJson()).toList(),
      ),
      'keywords_en': keywordsEn,
      'keywords_ta': keywordsTa,
      'featured': featured ? 1 : 0,
      'last_reviewed': lastReviewed,
    };
  }
}
