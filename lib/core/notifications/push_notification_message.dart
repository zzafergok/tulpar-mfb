class PushNotificationMessage {
  const PushNotificationMessage({
    required this.id,
    required this.data,
    this.title,
    this.body,
    this.sentTime,
  });

  factory PushNotificationMessage.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];
    final mappedData = <String, String>{
      if (rawData is Map)
        for (final entry in rawData.entries)
          entry.key.toString(): entry.value.toString(),
    };

    final rawSentAt = json['sentTime'] ?? json['sentAt'];
    return PushNotificationMessage(
      id: (json['id'] ?? json['messageId'] ?? '').toString(),
      title: json['title'] as String?,
      body: json['body'] as String?,
      data: Map<String, String>.unmodifiable(mappedData),
      sentTime: rawSentAt is String ? DateTime.tryParse(rawSentAt) : null,
    );
  }

  final String id;
  final String? title;
  final String? body;
  final Map<String, String> data;
  final DateTime? sentTime;

  bool get hasDisplayContent {
    return (title != null && title!.trim().isNotEmpty) ||
        (body != null && body!.trim().isNotEmpty);
  }
}
