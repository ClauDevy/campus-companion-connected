# Campus Companion (Connected Campus Hub) - DCIT 26 Finals Practical Laboratory Examination

**Group name:** GROUPNAME (replace with your group name)
**GitHub repository URL:** https://github.com/GITHUB-USERNAME/REPO-NAME (replace after pushing)

## Group roster and contribution map

| Member | Student number | Role | Coding task | Commits |
|---|---|---|---|---|
| Lopez, John Claude | 202400134 | Lead Developer & Quality Assurance | Project structure; Random User API model, service and community profile (card + detail) | Initial project structure; Random User API |
| Bajita, Prince Wacky | 202400796 | Project Manager | Campus resources (model, data, list tile, detail screen); README and evidence | Campus resources; README and evidence |
| Sison, John Benedict | 202404247 | System Analyst | Drawer, About and Profile screens; Home screen and widget test | Drawer, About and Profile; Home screen and test |

## Overview

Campus Companion is a connected campus hub built with Flutter and Dart for the DCIT 26 finals. Students can move between screens with a Drawer, browse campus resources, and view a community profile loaded from a web API.

## Features (Laboratories 5 to 8)

- **Navigation:** Home, Profile and About screens; Drawer with Home and About; Navigator.push and Navigator.pop; one root Navigator.
- **Campus resources:** at least three resources (ID, title, description, rating) in a scrollable list; tapping one opens its detail screen with the selected resource passed through the constructor.
- **Web API:** loads one random community profile from https://randomuser.me/api/ when the card starts. Shows loading, error and RETRY states. REFRESH loads another profile. Tapping the picture or card opens the exact same profile (no refetch). Password, salt and hash values are never shown.
- **Git and GitHub:** this repository was built with multiple commits from every member.

## File map

| File | Purpose | Owner |
|---|---|---|
| pubspec.yaml, analysis_options.yaml, .gitignore, lib/main.dart, lib/app_theme.dart | Project setup, theme | Lopez |
| lib/models/random_user.dart, lib/services/user_service.dart | API data layer | Lopez |
| lib/widgets/user_avatar.dart, lib/widgets/community_profile_card.dart, lib/screens/community_profile_screen.dart | Community profile UI | Lopez |
| lib/models/campus_resource.dart, lib/data/campus_resources.dart | Resource data | Bajita |
| lib/widgets/resource_tile.dart, lib/screens/resource_detail_screen.dart | Resource UI | Bajita |
| README.md, evidence/ | Documentation and screenshots | Bajita |
| lib/widgets/app_drawer.dart, lib/screens/about_screen.dart, lib/screens/profile_screen.dart | Navigation screens | Sison |
| lib/screens/home_screen.dart, test/widget_test.dart | Home screen and test | Sison |

## How to run

1. Install Flutter and open a terminal in this project folder.
2. If the `android/` and `web/` folders are missing, run once: `flutter create . --platforms=android,web`
3. Run `flutter pub get`
4. Android only: in `android/app/src/main/AndroidManifest.xml`, add `<uses-permission android:name="android.permission.INTERNET" />` just above the `<application` tag (the web API needs internet access).
5. Start an Android emulator (or plug in an Android phone with USB debugging) and run `flutter run`
   (`flutter run -d chrome` also works for a quick check). Internet access is required for the community profile.
6. Optional checks: `flutter analyze` and `flutter test`

## Notes

- The community profiles come from the Random User Generator and are synthetic sample data, not real people.
- Lab code was reused and adapted, as the open-resource policy allows.
- Screenshots are in the `evidence/` folder.
