class NotificationItemModel {
  final int id;
  bool isUnread;
  final String title;
  final String subtitle;
  final String time;

  NotificationItemModel({
    required this.id,
    required this.isUnread,
    required this.title,
    required this.subtitle,
    required this.time,
  });
}
