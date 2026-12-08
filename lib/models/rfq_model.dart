class RfqModel {
  final String id;
  final String title;
  final String clientName;
  final String location;
  final double estimatedBudget;
  final DateTime deadline;
  final String description;
  final bool isApplied;

  RfqModel({
    required this.id,
    required this.title,
    required this.clientName,
    required this.location,
    required this.estimatedBudget,
    required this.deadline,
    required this.description,
    required this.isApplied,
  });
}
