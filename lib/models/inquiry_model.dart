class InquiryModel {
  final int id;
  final String customerName;
  final String requirement;
  final String detailText;
  final String budgetRange;
  final String city;
  final String status; // New, Contacted, Quote sent, Converted, Closed
  final String timestamp;
  final String notes;

  InquiryModel({
    required this.id,
    required this.customerName,
    required this.requirement,
    required this.detailText,
    required this.budgetRange,
    required this.city,
    required this.status,
    required this.timestamp,
    this.notes = '',
  });

  InquiryModel copyWith({
    int? id,
    String? customerName,
    String? requirement,
    String? detailText,
    String? budgetRange,
    String? city,
    String? status,
    String? timestamp,
    String? notes,
  }) {
    return InquiryModel(
      id: id ?? this.id,
      customerName: customerName ?? this.customerName,
      requirement: requirement ?? this.requirement,
      detailText: detailText ?? this.detailText,
      budgetRange: budgetRange ?? this.budgetRange,
      city: city ?? this.city,
      status: status ?? this.status,
      timestamp: timestamp ?? this.timestamp,
      notes: notes ?? this.notes,
    );
  }
}
