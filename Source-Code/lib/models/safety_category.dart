class SafetyCategory {
  const SafetyCategory({
    required this.id,
    required this.slug,
    required this.nameEn,
    required this.nameTa,
    required this.taglineEn,
    required this.taglineTa,
    required this.iconKey,
    required this.colorHex,
    required this.sortOrder,
  });

  final int id;
  final String slug;
  final String nameEn;
  final String nameTa;
  final String taglineEn;
  final String taglineTa;
  final String iconKey;
  final String colorHex;
  final int sortOrder;

  String name(String languageCode) =>
      languageCode == 'ta' ? nameTa : nameEn;

  String tagline(String languageCode) =>
      languageCode == 'ta' ? taglineTa : taglineEn;

  factory SafetyCategory.fromMap(Map<String, Object?> map) {
    return SafetyCategory(
      id: map['id'] as int,
      slug: map['slug'] as String,
      nameEn: map['name_en'] as String,
      nameTa: map['name_ta'] as String,
      taglineEn: map['tagline_en'] as String,
      taglineTa: map['tagline_ta'] as String,
      iconKey: map['icon_key'] as String,
      colorHex: map['color_hex'] as String,
      sortOrder: map['sort_order'] as int,
    );
  }

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'slug': slug,
      'name_en': nameEn,
      'name_ta': nameTa,
      'tagline_en': taglineEn,
      'tagline_ta': taglineTa,
      'icon_key': iconKey,
      'color_hex': colorHex,
      'sort_order': sortOrder,
    };
  }
}
