enum AppNotificationKind { order, promo }

class AppNotification {
  final String id;
  final String title;
  final String body;
  final AppNotificationKind kind;
  final bool read;
  final String createdAtIso;
  final String? promoCode;

  const AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.kind,
    required this.read,
    required this.createdAtIso,
    this.promoCode,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'body': body,
        'kind': kind.name,
        'read': read,
        'createdAtIso': createdAtIso,
        'promoCode': promoCode,
      };

  factory AppNotification.fromJson(Map<String, dynamic> json) {
    final kindName = json['kind'] as String? ?? 'order';
    final kind = AppNotificationKind.values.firstWhere(
      (e) => e.name == kindName,
      orElse: () => AppNotificationKind.order,
    );
    return AppNotification(
      id: json['id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      kind: kind,
      read: json['read'] as bool? ?? false,
      createdAtIso: json['createdAtIso'] as String,
      promoCode: json['promoCode'] as String?,
    );
  }

  AppNotification copyWith({bool? read}) {
    return AppNotification(
      id: id,
      title: title,
      body: body,
      kind: kind,
      read: read ?? this.read,
      createdAtIso: createdAtIso,
      promoCode: promoCode,
    );
  }
}
