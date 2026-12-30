enum HelplineGroup { emergency, women, child, cyber, senior, health, road, consumer }

class Helpline {
  const Helpline({
    required this.id,
    required this.number,
    required this.nameEn,
    required this.nameTa,
    required this.purposeEn,
    required this.purposeTa,
    required this.availabilityEn,
    required this.availabilityTa,
    required this.guidanceEn,
    required this.guidanceTa,
    required this.group,
    this.websiteUrl,
    this.isTollFree = true,
  });

  final String id;
  final String number;
  final String nameEn;
  final String nameTa;
  final String purposeEn;
  final String purposeTa;
  final String availabilityEn;
  final String availabilityTa;
  final String guidanceEn;
  final String guidanceTa;
  final HelplineGroup group;
  final String? websiteUrl;
  final bool isTollFree;

  String name(String languageCode) =>
      languageCode == 'ta' ? nameTa : nameEn;
  String purpose(String languageCode) =>
      languageCode == 'ta' ? purposeTa : purposeEn;
  String availability(String languageCode) =>
      languageCode == 'ta' ? availabilityTa : availabilityEn;
  String guidance(String languageCode) =>
      languageCode == 'ta' ? guidanceTa : guidanceEn;
}
