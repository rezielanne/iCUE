# iCUE PH – Your Daily Source of Truth

A prototype project to the subject Technopreneurship to enhance prototyping and pitching skills

iCUE PH is a Flutter app concept that centralizes **verified** school announcements, LGU memos, weather forecasts, and disaster alerts for communities in the Philippines.

This project includes:

- Separate **User** and **Admin** flows in a single Flutter app
- Clean, modern UI built with **Material 3** and **Google Fonts**
- Dummy data layer you can later replace with real APIs (PAGASA, PHIVOLCS, DepEd, LGUs, media)

## Running the app

1. Install Flutter (3.x recommended).
2. In this project folder, run:

```bash
flutter pub get
flutter run
```

The app will launch with a **role selection screen**:

- **Student / Parent** → User experience (announcement feed, alerts, news)
- **School / LGU (Admin)** → Admin experience (overview dashboard + create announcement form)

All sample announcements in this demo are treated as coming from **verified official sources** to avoid misinformation. In a real deployment, the admin panel would be available only to **approved school and LGU accounts** and integrated with official data sources.


