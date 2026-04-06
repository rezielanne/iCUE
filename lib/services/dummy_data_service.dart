import 'package:icue_ph/models/announcement.dart';

class DummyDataService {
  static List<Announcement> getAnnouncements() {
    final now = DateTime.now();
    return [
      Announcement(
        id: '1',
        title: 'Class Suspension – Quezon City',
        body:
            'All levels, public and private, are suspended today due to heavy rainfall and flooding.',
        type: AnnouncementType.school,
        sourceName: 'DepEd Quezon City',
        sourceType: 'school',
        createdAt: now.subtract(const Duration(minutes: 18)),
        location: 'Quezon City',
        requiresAck: true,
      ),
      Announcement(
        id: '2',
        title: 'Severe Tropical Storm Falco – Signal #2',
        body:
            'PAGASA has raised Tropical Cyclone Wind Signal #2 over Metro Manila and nearby provinces. Expect heavy rainfall and strong winds.',
        type: AnnouncementType.weather,
        sourceName: 'PAGASA',
        sourceType: 'agency',
        createdAt: now.subtract(const Duration(hours: 1)),
        location: 'Metro Manila',
      ),
      Announcement(
        id: '3',
        title: 'Magnitude 4.8 Earthquake',
        body:
            'An earthquake of magnitude 4.8 was recorded off the coast of Batangas. No damage expected; aftershocks possible.',
        type: AnnouncementType.disaster,
        sourceName: 'PHIVOLCS',
        sourceType: 'agency',
        createdAt: now.subtract(const Duration(hours: 3)),
        location: 'Batangas',
      ),
      Announcement(
        id: '4',
        title: 'New Evacuation Center Opened',
        body:
            'The LGU has opened a new evacuation center at the Barangay Hall for families affected by flooding.',
        type: AnnouncementType.government,
        sourceName: 'LGU Marikina',
        sourceType: 'lgu',
        createdAt: now.subtract(const Duration(days: 1)),
        location: 'Marikina',
      ),
    ];
  }
}


