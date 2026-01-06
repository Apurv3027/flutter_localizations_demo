class Language {
  final String code;
  final String name;
  final String? flagEmoji;
  final String? flagAsset;

  const Language({
    required this.code,
    required this.name,
    this.flagEmoji,
    this.flagAsset,
  });
}