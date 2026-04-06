enum AnnouncementType { school, government, weather, disaster, news }

class Announcement {
  final String id;
  final String title;
  final String body;
  final AnnouncementType type;
  final String sourceName;
  final String sourceType; // e.g. school, lgu, agency, media
  final bool isVerifiedSource;
  final DateTime createdAt;
  final String? location;
  final bool requiresAck;

  Announcement({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.sourceName,
    required this.sourceType,
    this.isVerifiedSource = true,
    required this.createdAt,
    this.location,
    this.requiresAck = false,
  });
}


