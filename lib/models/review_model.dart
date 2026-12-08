class ReviewModel {
  final int id;
  final String clientName;
  final int rating; // 1 to 5
  final String text;
  final String vendorReply;

  ReviewModel({
    required this.id,
    required this.clientName,
    required this.rating,
    required this.text,
    this.vendorReply = '',
  });

  ReviewModel copyWith({
    int? id,
    String? clientName,
    int? rating,
    String? text,
    String? vendorReply,
  }) {
    return ReviewModel(
      id: id ?? this.id,
      clientName: clientName ?? this.clientName,
      rating: rating ?? this.rating,
      text: text ?? this.text,
      vendorReply: vendorReply ?? this.vendorReply,
    );
  }
}
