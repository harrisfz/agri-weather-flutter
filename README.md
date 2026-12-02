# Farm Weather + Firebase — a Flutter app with an API, sign-in and a database

A small Flutter app for the workshop **"AI, APIs & Flutter for Agriculture"**.

1. It asks a free weather API (Open-Meteo) for the forecast at a farming region.
2. It turns the numbers into simple advice: water or not, spray or not,
   disease risk, and whether it is a good day to sun-dry grain.
3. With **Firebase**, each person signs in and keeps a private
   **farm diary**: short field notes saved together with the weather.
4. **Farm alerts**: push notifications sent from the Firebase console,
   such as "Heavy rain expected tomorrow in Karawang".
5. **Shared pest reports**: report a pest you see, and everyone signed in
   sees a live list for their region, with a pop-up when a neighbour
   reports something new.

📘 **New to Flutter? Start here:** step-by-step student guide in
**[Bahasa Indonesia (PANDUAN.md)](PANDUAN.md)** or **[English (GUIDE.md)](GUIDE.md)**:
install the tools, run the app in Chrome, set up Firebase for free, and fix
common errors.

🎬 **[Videos to explore](VIDEOS.md)**: short videos on AI in farming, APIs,
Flutter and Firebase, picked to go with the lecture.

The weather needs **no account and no API key**. Firebase is optional: without
it the app still runs and shows the weather and advice.

## What you need

1. **Flutter 3.44 or newer** — <https://docs.flutter.dev/get-started/install>
2. **Google Chrome** (the easiest way to run the app in class)
3. **VS Code** with the *Flutter* extension
4. An internet connection

Check everything is ready with `flutter doctor`.

## Run it

Open a terminal **inside this folder**, then:

```
flutter create .
cp lib/firebase_options.example.dart lib/firebase_options.dart
flutter pub get
flutter run -d chrome
```

On Windows, use `copy lib\firebase_options.example.dart lib\firebase_options.dart`
for the second line.

- `flutter create .` adds the Android / iOS / web folders. It does **not**
  overwrite the files in `lib/`. If it adds `test/widget_test.dart`,
  **delete that file**: it belongs to Flutter's default counter app.
- The copy step creates your own settings file from the template. Until you
  fill it in, the app runs in "weather only" mode.
- `flutter pub get` downloads the packages (`http` and the Firebase ones).
- `flutter run -d chrome` opens the app in Chrome.

Save a file and press **r** in the terminal: the app updates in about a
second (*hot reload*). Press **R** for a full restart.

## Switch on Firebase (free)

Firebase is Google's ready-made backend. We use three parts of it, all free on
the **Spark plan** (no credit card):

- **Authentication**: email + password sign-in
- **Cloud Firestore**: an online database
- **Cloud Messaging (FCM)**: push notifications, sent by hand from the console

### A. Create the Firebase project (once, in the browser, about 10 minutes)

Usually the lecturer does this once for the class. You can also make your own
at home with any Google account.

1. Go to <https://console.firebase.google.com> → **Create a project**.
   Google Analytics is not needed. Never click *Upgrade*: stay on Spark.
2. **Build → Authentication → Get started → Sign-in method** → enable
   **Email/Password** → Save.
3. **Build → Firestore Database → Create database** → location
   **asia-southeast2 (Jakarta)** → **production mode**.
4. In Firestore's **Rules** tab, paste the contents of
   [`firestore.rules`](firestore.rules) and click **Publish**.
   These rules give every signed-in user a private folder
   (`users/<user id>/...`) for field notes, and one shared `pest_reports`
   collection that everyone signed in can read, where only the author can
   change or delete a report. So a whole class can share one project safely.

### B. Put the settings into the app (choose one)

**Option 1 — copy from the console (no extra tools).**
In the Firebase console: **Project settings (gear) → General → Your apps →
add a Web app (`</>`)**. Firebase shows a `firebaseConfig` block. Copy its
values into the **web** block of `lib/firebase_options.dart`, replacing every
`YOUR_...`. Restart the app (press **R**).

**Option 2 — let the FlutterFire CLI write the file.**
Install Node.js, then:

```
npm install -g firebase-tools
firebase login
dart pub global activate flutterfire_cli
flutterfire configure
```

Pick your project and tick **web** and **android**. It overwrites
`lib/firebase_options.dart` with the real settings.

**For alerts in Chrome**, also copy the service worker template and fill in
the same web values:

```
cp web/firebase-messaging-sw.example.js web/firebase-messaging-sw.js
```

(Windows: `copy web\firebase-messaging-sw.example.js web\firebase-messaging-sw.js`.
Run `flutter create .` before this, so the `web` folder exists.)

Then, in the Firebase console, open **Project settings → Cloud Messaging →
Web Push certificates → Generate key pair**, and paste the key into
`webPushKey` in `lib/services/push_service.dart`. It is a public key, so it is
safe in the code. Stop the app (**q**) and run it again.

Then run the app: you see a sign-in screen. Create an account (any email works
for practice), write a field note, and watch it appear under
**Firestore → Data → users → (your id) → field_notes** in the console.

### C. Try the shared pest reports

1. Open the app on two laptops (or in Chrome and a second Chrome window)
   and sign in with **two different accounts**. Pick the same region.
2. On one, press **Report a pest**, choose e.g. *Brown planthopper*, and send.
3. On the other, the report appears in **Pest reports near ...** by itself,
   with a red pop-up at the bottom of the screen.
4. Only the author sees the delete button on a report. Look at
   `firestore.rules` to see why the other account could not delete it even
   if it tried.

The pop-up only reaches people who have the app open. A push notification to
everyone in the region, even when their app is closed, needs a small program
on a server (Cloud Functions) that reacts to each new report. Cloud Functions
need the paid Blaze plan, so the sample leaves it out.

### D. Send a farm alert (push notification)

The Chrome window that `flutter run -d chrome` opens has notifications
switched off (Flutter starts it with `--disable-notifications`). For alerts,
run the app like this and open <http://localhost:8080> in your normal Chrome:

```
flutter run -d web-server --web-port 8080
```

1. In the app, press **Turn on farm alerts** and allow notifications.
   The card shows this device's **token**. Press **Copy token**.
2. In the Firebase console, open **Run → Messaging → Create your first
   campaign → Firebase Notification messages**.
3. Write a title and text, e.g. *"Heavy rain tomorrow"* /
   *"Karawang: 40 mm expected. Delay spraying and fertilising."*
4. **To one device, instantly:** click **Send test message**, paste the
   token, click **Test**.
   **To everyone:** click **Next**, choose your **Web app** as the target,
   then **Review → Publish**. Campaigns can take a few minutes to arrive.

If the app is open, the alert appears at the bottom of the screen. If the tab
is hidden or closed (Chrome still running), the computer shows a normal
notification. On Android the same button works; Android 13 and newer ask for
permission first.

Alerts sent from the console are free. Sending them automatically (for example
"every morning when rain is forecast") needs your own server or Cloud
Functions, and Cloud Functions require the paid Blaze plan.

### Keep your settings out of GitHub

`lib/firebase_options.dart`, `web/firebase-messaging-sw.js`,
`google-services.json`, `GoogleService-Info.plist`, `firebase.json` and `.env`
files are in [`.gitignore`](.gitignore), so git never uploads them. Only the
templates (`firebase_options.example.dart` and
`firebase-messaging-sw.example.js`) are in the repository.

The Firebase web settings identify a project rather than unlock it: the
**security rules** are what protect the data. Keeping them private is still
good practice, because anyone with them can use your project's free quota.
Never put them in slides, screenshots, chat groups or public code.

## What is in the folder

| File | What it does | Analogy |
|---|---|---|
| `lib/main.dart` | Starts the app, connects Firebase, picks the first screen | The front door |
| `lib/screens/sign_in_screen.dart` | Email + password sign-in | The gate guard |
| `lib/screens/home_screen.dart` | Weather, advice and forecast | The shop front |
| `lib/screens/field_notes_section.dart` | Write notes and see them live | The farm diary |
| `lib/services/weather_service.dart` | **Calls the weather API** | The waiter |
| `lib/services/auth_service.dart` | Signs in and out with Firebase | The membership desk |
| `lib/services/notes_service.dart` | Saves and reads notes in Firestore | The filing clerk |
| `lib/services/pest_service.dart` | Shares pest reports in Firestore | The village notice board |
| `lib/screens/pest_reports_section.dart` | Report a pest, see your region live | The notice board on screen |
| `lib/models/pest_report.dart` | One pest sighting | A pinned notice |
| `lib/logic/pest_alerts.dart` | Decides which reports get a pop-up | The neighbour who shouts "look!" |
| `lib/services/push_service.dart` | Asks permission and receives alerts | The village loudspeaker |
| `lib/screens/alerts_card.dart` | The "Turn on farm alerts" card | The loudspeaker switch |
| `web/firebase-messaging-sw.example.js` | Template: shows alerts when the tab is closed | The night watchman |
| `lib/models/weather.dart` | Turns the API's JSON into tidy data | Sorting the harvest |
| `lib/models/field_note.dart` | One diary note, to and from Firestore | A labelled index card |
| `lib/models/farm_location.dart` | The list of farming regions | The address book |
| `lib/logic/farm_advice.dart` | Turns weather numbers into advice | The agronomist |
| `lib/firebase_options.example.dart` | Template for your Firebase settings | A blank form |
| `firestore.rules` | Who may read and write what | The lock on each drawer |
| `test/` | Checks the advice rules and the data | Quality control |

## See the API with your own eyes

Paste this in a browser. What you see is exactly what the app receives:

```
https://api.open-meteo.com/v1/forecast?latitude=-6.32&longitude=107.34&current=temperature_2m,relative_humidity_2m,precipitation,wind_speed_10m,weather_code&daily=weather_code,temperature_2m_max,temperature_2m_min,precipitation_sum,precipitation_probability_max&timezone=auto&forecast_days=5
```

## Workshop exercises

1. **Change the colour** — in `main.dart`, change `Colors.green` to `Colors.brown`. Save, press `r`.
2. **Add your own location** — in `farm_location.dart`, copy one `FarmLocation(...)` block and enter your home town's latitude and longitude.
3. **Tune a rule** — in `farm_advice.dart`, change `hotDayTemp` from `32.0` to `30.0`. Does the advice change?
4. **Add a rule** — in `farm_advice.dart`, add a frost warning for highland vegetables when `today.minTemp` is below 5.
5. **Ask for more data** — in `weather_service.dart`, add `uv_index_max` to the `daily` list, then read and show it. (You will need to touch `weather.dart` and `home_screen.dart` too.)
6. **Use an AI assistant** — give it one file and ask: *"Explain this file line by line to someone who has never coded."*
7. **Firebase, easy** — in `notes_service.dart`, change `limit(20)` to `limit(5)`. Write six notes. What happens?
8. **Firebase, medium** — in `field_notes_section.dart`, show the temperature and rain chance saved with each note (look for `TRY IT`).
9. **Firebase, think** — sign out, make a second account, and look in the Firestore console. Why can't the second account see the first account's notes? Find the answer in `firestore.rules`.
10. **Alerts** — in `push_service.dart`, change the 🔔 to 🌧️ and the 10 seconds to 30. Ask a classmate to send your token a test alert from the console.
11. **Pests, easy** — in `pest_report.dart`, add a pest from your own region to `commonPests`.
12. **Pests, medium** — the rules already let authors edit their reports. Add an edit button next to the delete button in `pest_reports_section.dart`.

## Latihan lanjutan (more exercises)

Bigger ideas for a project or a follow-up session. Each uses the same recipe:
data from an API or Firestore, your agriculture rules, and a Flutter screen.

1. **Planting calendar from the forecast.** Ask Open-Meteo for 7 days
   (`forecast_days=7`) and mark the best days to plant, transplant or
   fertilise, using your own rules (for example: no heavy rain for 2 days
   after fertilising).
2. **Pest photo log.** Let users attach a photo to a pest report.
   Photos need **Cloud Storage for Firebase**, which now requires the paid
   Blaze plan. A free alternative for class: save only a short description,
   or a small, compressed picture inside the Firestore document (under 1 MB).
3. **Harvest and cost tracker.** Record seed, fertiliser, labour and harvest
   per plot in `users/<id>/plots/...`, then show profit per season.
   The existing rules already protect this folder.
4. **Soil sensor readings from an ESP32.** An ESP32 board with a soil
   moisture sensor sends a reading every 10 minutes to Firestore (through its
   REST API or an Arduino Firebase library). The app shows the latest value and
   a simple "water now?" rule. Give the device its own account and its own
   folder in the rules.
5. **Ask-AI advice in Indonesian.** Add a box where a farmer types a question
   ("Perlu semprot hari ini?"). Send the question plus today's weather to an
   AI model API and show the answer in Bahasa Indonesia. **Never put the AI
   API key in the app**: anyone can read it from the app files. Call the AI
   from a small server you control (for example a free-tier serverless
   function on another platform) that keeps the key secret. Calling outside
   services from Cloud Functions needs the Blaze plan.
6. **Automatic pest push to the region.** When a new pest report arrives,
   send a push notification to everyone in that region, even if their app is
   closed. This needs Cloud Functions (Blaze plan) reacting to new
   `pest_reports` documents.

Run the tests with `flutter test`.

## A note on the advice

The rules in `farm_advice.dart` are **simplified teaching examples**, not
official agronomic recommendations. Real thresholds depend on crop, variety,
growth stage and soil.

## Data credit

Weather data by [Open-Meteo.com](https://open-meteo.com), licensed CC BY 4.0.
Free for non-commercial use.

## License

The code is released under the [MIT License](LICENSE): students may use,
change and share it freely. Weather data stays under Open-Meteo's own terms.
