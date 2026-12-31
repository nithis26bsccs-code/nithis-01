# SkillSprout — Implementation Plan

## Goal
- **App Name:** SkillSprout
- **Statement:** An offline-first Flutter mobile application that helps parents discover, filter, compare, and save local enrichment classes for their children across **Music**, **Dance**, **Art**, **Sports**, and **Robotics**.
- **Outcome:** Parents can open the app to browse curated classes by category, age group, schedule, and distance/price, view detailed class & instructor profiles, save favorites, and manage trial/enrollment inquiries locally—all with a clean Material 3 light/dark interface.

---

## Screens & Bottom Navigation

| Tab | Screen | Purpose (One-Line) |
|---|---|---|
| 1 | **Discover** (`discover_screen.dart`) | Browse featured classes, quick category chips (Music, Dance, Art, Sports, Robotics), and search/filter controls. |
| 2 | **Explore** (`explore_screen.dart`) | Full filterable class directory by category, age range, day/time, and price tier with sorting. |
| 3 | **Saved** (`saved_screen.dart`) | View bookmarked classes and compare side-by-side or manage scheduled trial requests. |
| 4 | **Guide** (`guide_screen.dart`) | Parent tips for choosing enrichment classes, age-readiness guide, and app theme/settings. |

*(Detail views like `class_detail_screen.dart` open via navigation push from Discover, Explore, or Saved.)*

---

## Data Model & Offline-First Persistence

- **Core Models (`lib/models/`):**
  - `SkillClass`: `id`, `title`, `category` (`music`, `dance`, `art`, `sports`, `robotics`), `providerName`, `instructor`, `ageMin`, `ageMax`, `scheduleDays`, `timeSlot`, `pricePerMonth`, `distanceKm`, `rating`, `description`, `highlights`, `isFeatured`.
  - `TrialRequest`: `id`, `classId`, `childName`, `childAge`, `preferredDate`, `notes`, `status` (`saved`, `requested`, `completed`), `createdAt`.
- **Local Persistence (`lib/services/` & `lib/providers/`):**
  - Curated offline catalog of classes across all 5 categories.
  - `shared_preferences` to persist bookmarked class IDs, child profile/age filter preferences, theme mode (light/dark/system), and trial requests.

---

## Theme & Folder Structure (`Source-Code/lib/`)

- **Theme:** Material 3 (`useMaterial3: true`) with light and dark `ColorScheme` in `lib/theme/app_theme.dart`, using a warm, approachable palette (teal/emerald primary with category-specific accent colors).
- **Folder Structure:**
  ```text
  Source-Code/lib/
  ├── main.dart
  ├── app.dart
  ├── core/
  │   └── constants.dart
  ├── models/
  │   ├── skill_class.dart
  │   └── trial_request.dart
  ├── providers/
  │   └── app_state.dart
  ├── routes/
  │   └── app_routes.dart
  ├── screens/
  │   ├── discover_screen.dart
  │   ├── explore_screen.dart
  │   ├── saved_screen.dart
  │   ├── guide_screen.dart
  │   └── class_detail_screen.dart
  ├── services/
  │   ├── class_catalog_service.dart
  │   └── storage_service.dart
  ├── theme/
  │   └── app_theme.dart
  ├── utils/
  │   └── formatters.dart
  └── widgets/
      ├── category_chip.dart
      └── class_card.dart
  ```

---

## Milestones (M1 – M6)

| Milestone | What It Delivers | Screenshot |
|---|---|---|
| **M1** | App shell, Material 3 light/dark theme, 4-tab `NavigationBar`, and `SkillClass` / `TrialRequest` models + curated offline catalog. | `assets/screenshots/01-discover-shell.png` |
| **M2** | **Discover Screen**: category chips (Music, Dance, Art, Sports, Robotics), featured classes carousel/list, and quick search bar. | `assets/screenshots/02-discover-feed.png` |
| **M3** | **Explore Screen**: multi-criteria filtering (category, age group, max price, schedule) and sorting. | `assets/screenshots/03-explore-filters.png` |
| **M4** | **Class Detail Screen**: full class info, instructor/schedule/pricing details, and Bookmark + Request Trial actions. | `assets/screenshots/04-class-detail.png` |
| **M5** | **Saved & Trials Screen**: persisted favorites list, trial request form/status tracking via `shared_preferences`. | `assets/screenshots/05-saved-trials.png` |
| **M6** | **Parent Guide & Polish**: age-readiness guide, light/dark theme toggle, empty-state polish, and full widget/unit tests. | `assets/screenshots/06-parent-guide.png` |

---

## Verification at Each Milestone
- `flutter analyze` → 0 errors/warnings.
- `flutter test` → all unit and widget tests pass.
- Chrome preview (`flutter run -d chrome --web-port=8080`) + screenshot saved to `assets/screenshots/NN-short-name.png`.

---

## Risks & Open Questions
- **Package Naming:** `Source-Code/pubspec.yaml` currently uses `name: rainwater_calculator`. We can keep the existing project structure safe and update the app title/UI to **SkillSprout** without breaking Android/web build configs.
- **Offline Catalog Scope:** Initial release uses a rich local dataset; future versions can plug in a REST/Firebase backend via `class_catalog_service.dart`.
