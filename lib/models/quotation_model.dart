class QuotationModel {
  final String id;
  final String projectName;
  final String clientName;
  final double amount;
  final DateTime date;
  final String status; // Pending, Approved, Rejected

  QuotationModel({
    required this.id,
    required this.projectName,
    required this.clientName,
    required this.amount,
    required this.date,
    required this.status,
  });
}
