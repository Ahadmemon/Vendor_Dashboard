class GalleryModel {
  final int id;
  final String title;
  final int colorGradientIndex;

  GalleryModel({
    required this.id,
    required this.title,
    required this.colorGradientIndex,
  });

  GalleryModel copyWith({
    int? id,
    String? title,
    int? colorGradientIndex,
  }) {
    return GalleryModel(
      id: id ?? this.id,
      title: title ?? this.title,
      colorGradientIndex: colorGradientIndex ?? this.colorGradientIndex,
    );
  }
}
