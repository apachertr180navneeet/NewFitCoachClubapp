# FitCoachClub (`fitcoachclub`) — Project Documentation

## 1. Overview

**FitCoachClub** is a Flutter mobile application (Android & iOS) built for fitness club members to track their weight and body composition goals, log daily attendance via QR code scanning, view personalized meal plans, browse recipes and informative videos, purchase club products, view payment/order invoices, and receive push notifications from their coach/club.

- **Repository Root:** `NewFitCoachClub/`
- **Flutter Project Root:** `fitcoachclub/`
- **Package Name:** `fitcoachclub`
- **Pubspec Version:** `1.0.6+7` (Android `build.gradle.kts` `versionName`: `"1.0.15"`, `versionCode`: `15`)
- **Dart SDK:** `^3.7.2`
- **Android Application ID:** `com.fitcoachclub.fitcoachclub`
- **Developer Credit (in Splash Screen):** Digiyog Techosoft

---

## 2. Tech Stack & Key Dependencies

| Category | Packages / Tools |
|---|---|
| **Framework** | Flutter (Material), Dart `^3.7.2` |
| **State & Navigation** | `get` (`GetMaterialApp`, `GetxController`, `Get.to`, `Get.offAll`) |
| **Networking & Serialization** | `http`, `json_annotation`, `json_serializable`, `build_runner`, `logger` |
| **Local Storage** | `shared_preferences` (wrapped by `SharedPrefService`) |
| **Firebase & Notifications** | `firebase_core`, `firebase_messaging`, `flutter_local_notifications` |
| **UI & Charts** | `google_fonts`, `flutter_screenutil`, `fl_chart`, `percent_indicator`, `syncfusion_flutter_gauges`, `girix_code_gauge`, `flutter_staggered_grid_view`, `marquee`, `toastification`, `cached_network_image`, `flutter_svg`, `flutter_html` |
| **Hardware & Media** | `qr_code_scanner_plus`, `image_picker`, `flutter_image_compress`, `youtube_player_flutter` |
| **Device, Files & Sharing** | `device_info_plus`, `package_info_plus`, `pdf`, `path_provider`, `permission_handler`, `open_file`, `share_plus`, `url_launcher` |

---

## 3. Directory Structure

```text
NewFitCoachClub/
├── README.md
└── fitcoachclub/
    ├── pubspec.yaml
    ├── analysis_options.yaml
    ├── android/                     # Android config (Gradle Kotlin DSL, google-services.json)
    ├── ios/                         # iOS project configuration
    ├── assets/images/               # App logos, icons, and static images
    ├── test/
    │   └── widget_test.dart
    └── lib/
        ├── main.dart                # App entry point, Firebase init, NotificationService init
        ├── ObxController/
        │   └── UserController.dart  # Global GetX reactive state (userName, notificationType, daysLeft)
        ├── firebaseService/
        │   └── PushNotificationService.dart  # FCM + local notifications setup
        ├── network/
        │   ├── ApiHelper.dart       # Centralized HTTP POST & Multipart upload client
        │   └── ApiResponse.dart     # Generic API response wrapper
        ├── apiModel/                # 27 json_serializable response model folders
        ├── models/
        │   └── MonthItem.dart       # Month label/value helper model
        ├── ui/                      # All application screens
        ├── utils/                   # Colors, dates, SharedPreferences keys/service, dialogs, toasts
        ├── widgets/                 # Reusable UI components
        └── generated/
            └── assets.dart
```

---

## 4. Application Architecture

### 4.1 Entry Point & Startup Flow
1. `lib/main.dart` initializes `WidgetsFlutterBinding` and `Firebase.initializeApp()`, and registers `_firebaseMessagingBackgroundHandler` for background FCM messages.
2. `MyApp` initializes `NotificationService.init()` and checks `FirebaseMessaging.instance.getInitialMessage()` (for terminated-state notification launches) before rendering `GetMaterialApp` with `Splashscreenpage` as `home`.
3. `Splashscreenpage` (`lib/ui/SplashScreenPage.dart`) reads app version info and checks `PrefKeys.AUTH_TOKEN` in `SharedPrefService` when the user taps **Get started**:
   - Token present → navigates to `DashboardScreen`
   - Token absent → navigates to `LoginPage`

### 4.2 Navigation Structure (`DashboardScreen`)
`DashboardScreen` (`lib/ui/DashboardScreen.dart`) hosts a `PageView` with `NeverScrollableScrollPhysics` and a custom 5-item bottom navigation bar:
1. **Home** (`HomeScreenPage`)
2. **Products** (`Productlistscreen`)
3. **QR Scan** (Center action button — pushes `QRViewExample` to scan attendance QR codes)
4. **Advice** (`Advicepage`)
5. **Profile** (`ProfilePage`)

On startup, `DashboardScreen` also requests notification permissions, resolves the FCM token (with iOS APNS retry handling), and sends device/app info to the backend (`users/update-device-info`).

### 4.3 Networking Layer (`ApiHelper`)
`lib/network/ApiHelper.dart` provides:
- `postRequest<T>()`:
  - Attaches `Authorization: Bearer <token>` from `SharedPrefService` (`PrefKeys.AUTH_TOKEN`).
  - Uses a 10-second request timeout.
  - Supports configurable `maxRetries`, `retryDelaySeconds`, and `onRetryCountdown` callback for timeouts, `SocketException`, `ClientException`, invalid JSON, or non-success responses.
  - Logs requests and decoded responses using `logger`.
  - Expects JSON responses with `_status == true` on HTTP `200`.
  - Automatically clears `SharedPrefService` and redirects to `LoginPage` on HTTP `401` (token expired).
- `uploadMultipart()`:
  - Sends `POST` multipart form-data requests with Bearer auth (used for profile image and weight image uploads).

### 4.4 Local Persistence (`PrefKeys` & `SharedPrefService`)
`lib/utils/PrefKeys.dart` defines keys stored in `SharedPreferences`:
- `AUTH_TOKEN`
- `NOTIFICATION_KEY`
- `IS_PROFILE_COMPLETED`
- `LOGIN_USER_NAME`
- `LOGIN_USER_ID`
- `ATTENDANCE_ID`
- `LOGIN_USER_PROFILE_IMAGE`
- `LOGIN_USER_COACH_NAME`
- `LOGIN_USER_EMAIL`

---

## 5. Feature Modules & Screens (`lib/ui/`)

| Feature Area | Screens | Description |
|---|---|---|
| **Authentication** | `SplashScreenPage.dart`, `LoginPage.dart`, `ChangePasswordScreen.dart` | Token-based login, session check, password updates. |
| **Dashboard & Weight Tracking** | `HomeScreenPage.dart`, `WeightSettingPage.dart`, `WeightImagePage.dart`, `GraphDemoScreen.dart` | Displays greeting, plan/days left, goal vs. current/starting weight, 15/30-day weight charts, weight logging (with optional photo upload), and attendance check. |
| **Meal Plans & Recipes** | `TodaysMealPlanScreen.dart`, `RecipeListScreen.dart`, `RecipeDetailsPage.dart` | Daily meal plan breakdown and healthy recipe catalog with detail views. |
| **Body Composition & BMI** | `BodyCompositionScreen.dart`, `NewBodyCompositionScreen.dart`, `DisclamerPage.dart` | BMI calculator, body composition metrics, and health reference disclaimer links (WHO, NCBI, Mayo Clinic). |
| **Attendance & QR** | `QRViewExample.dart`, `QRCodePage.dart`, `CalendarPageDemo.dart` | Camera QR code scanning to mark attendance and monthly attendance calendar view. |
| **Advice & Content** | `AdvicePage.dart`, `InformativeVideosScreen.dart`, `YoutubePlayer.dart`, `ActivitiesListScreen.dart`, `AnnouncementAndAchivementScreen.dart` | Staggered tile hub linking to achievements/announcements, catalog, orders, recipes, payment history, and events/activities; YouTube video player. |
| **Shop, Orders & Payments** | `ProductListScreen.dart`, `ProductDetailsScreen.dart`, `CheckOutScreen.dart`, `AllPurchasedProductScreen.dart`, `InvoiceScreen.dart`, `PaymentHistoryScreen.dart` | Product catalog, product details, checkout/order placement, order history, invoice details/PDF generation, and payment history. |
| **Profile & Notifications** | `ProfilePage.dart`, `EditProfileScreen.dart`, `NotificationScreen.dart` | View/edit profile with image upload, app rating/store links, and notification inbox. |

---

## 6. Backend API Endpoints

All API requests target `https://fitcoachclub.com/api/` (and uploaded media under `https://fitcoachclub.com/storage/app/uploads/`):

- **Auth & User:**
  - `POST /api/login`
  - `POST /api/users/view-profile`
  - `POST /api/users/update-profile` (multipart)
  - `POST /api/users/change-password`
  - `POST /api/users/update-device-info`
  - `POST /api/users/notifications`
- **Dashboard & Tracking:**
  - `POST /api/dashboard`
  - `POST /api/dashboard/weight`
  - `POST /api/bmi-calculator`
  - `POST /api/body-composition`
- **Attendance:**
  - `POST /api/attendence`
  - `POST /api/attendence/check`
  - `POST /api/attendence/add`
  - `POST /api/attendence/update-weight` (JSON & multipart)
- **Content & Meals:**
  - `POST /api/meal-type`
  - `POST /api/recipes`
  - `POST /api/recipes/details`
  - `POST /api/videos`
  - `POST /api/activities`
  - `POST /api/achievements`
- **Commerce & Payments:**
  - `POST /api/products`
  - `POST /api/products/details`
  - `POST /api/orders`
  - `POST /api/orders/details`
  - `POST /api/orders/place-order`
  - `POST /api/payment-history`
  - `POST /api/rating/add`

---

## 7. Data Models (`lib/apiModel/`)

Each API endpoint has a corresponding `json_serializable` model (`.dart` + `.g.dart`) under `lib/apiModel/`:
- `ActivitiesResponseModel`
- `AnnouncementResponseModel`
- `BMIResponseModel`
- `BodyCompositionResponseModel`
- `ChangePasswordModel`
- `CheckAttendanceResponse`
- `DashboardProfileResponseModel`
- `GenericModel`
- `GetWavesModel`
- `GraphResponseModel`
- `LoginModel`
- `MealResponseModel`
- `MyOrdersResponseModel`
- `NotificationResponseModel`
- `PaymentHistoryResponseModel`
- `PlaceOrder`
- `ProductDetailsResponseModel`
- `ProductListResponseModel`
- `ProfileModel`
- `PurchaseProductDetailsResponseModel`
- `RecipeDetailsResponseModel`
- `RecipeResponseModel`
- `ScanQrCode`
- `UserModel`
- `ViewAttendanceResponseModel`
- `viewProfileModel`
- `YoutubeVideosResponseModel`

---

## 8. Development Notes

- **Code Generation:** Run `flutter pub run build_runner build` inside `fitcoachclub/` if modifying any `json_serializable` models under `lib/apiModel/`.
- **Firebase Configuration:** `fitcoachclub/android/app/google-services.json` is present for Android FCM; iOS uses APNS + FCM.
- **Release Signing:** `fitcoachclub/android/app/build.gradle.kts` currently references `signingConfigs.getByName("debug")` for `release` builds (`TODO` in file to configure release signing).
- **Tests:** `fitcoachclub/test/widget_test.dart` exists as the default test file.
