class SafetyTip {
  const SafetyTip({
    required this.id,
    required this.slug,
    required this.categoryId,
    required this.tipEn,
    required this.tipTa,
    this.categorySlug,
  });

  final int id;
  final String slug;
  final int categoryId;
  final String tipEn;
  final String tipTa;
  final String? categorySlug;

  String text(String languageCode) =>
      languageCode == 'ta' ? tipTa : tipEn;

  factory SafetyTip.fromMap(Map<String, Object?> map) {
    return SafetyTip(
      id: map['id'] as int,
      slug: map['slug'] as String,
      categoryId: map['category_id'] as int,
      tipEn: map['tip_en'] as String,
      tipTa: map['tip_ta'] as String,
      categorySlug: map['category_slug'] as String?,
    );
  }

  Map<String, Object?> toMap() => {
        'id': id,
        'slug': slug,
        'category_id': categoryId,
        'tip_en': tipEn,
        'tip_ta': tipTa,
      };
}
