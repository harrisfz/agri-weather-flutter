# Farm Weather + Firebase — a Flutter app with an API, sign-in and a database

A small Flutter app for the workshop **"AI, APIs & Flutter for Agriculture"**.

1. It asks a free weather API (Open-Meteo) for the forecast at a farming region.
2. It turns the numbers into simple advice: water or not, spray or not,
   disease risk, and whether it is a good day to sun-dry grain.
3. With **Firebase**, each person signs in and keeps a private
   **farm diary**: short field notes saved together with the weather.
4. **Firebase Analytics** counts how the app is used (sign-ups, regions
   chosen, notes saved) and shows it as charts in the Firebase console.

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
- **Google Analytics for Firebase**: usage charts (free with no limit on events)

### A. Create the Firebase project (once, in the browser, about 10 minutes)

Usually the lecturer does this once for the class. You can also make your own
at home with any Google account.

1. Go to <https://console.firebase.google.com> → **Create a project**.
   Leave **Google Analytics on** and pick or create a free Analytics account.
   (Forgot? Turn it on later in **Project settings → Integrations →
   Google Analytics**.) Never click *Upgrade*: stay on Spark.
2. **Build → Authentication → Get started → Sign-in method** → enable
   **Email/Password** → Save.
3. **Build → Firestore Database → Create database** → location
   **asia-southeast2 (Jakarta)** → **production mode**.
4. In Firestore's **Rules** tab, paste the contents of
   [`firestore.rules`](firestore.rules) and click **Publish**.
   These rules give every signed-in user a private folder
   (`users/<user id>/...`), so a whole class can share one project safely.

### B. Put the settings into the app (choose one)

**Option 1 — copy from the console (no extra tools).**
In the Firebase console: **Project settings (gear) → General → Your apps →
add a Web app (`</>`)**. Firebase shows a `firebaseConfig` block. Copy its
values into the **web** block of `lib/firebase_options.dart`, replacing every
`YOUR_...` (`measurementId` starts with `G-`). Restart the app (press **R**).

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

Then run the app: you see a sign-in screen. Create an account (any email works
for practice), write a field note, and watch it appear under
**Firestore → Data → users → (your id) → field_notes** in the console.

### C. See the analytics

The app sends four events: `sign_up`, `login`, `location_chosen` and
`note_saved`. It never sends emails, names or note text.

- **Analytics → Realtime** shows users and events from the last 30 minutes.
  New events usually appear within a minute or two.
- **Analytics → Events** and the dashboard fill in later: allow up to
  24 hours. For a live class demo, use Realtime.
- To watch every single event as it happens, install the
  *Google Analytics Debugger* Chrome extension, switch it on, reload the
  app, and open **Analytics → DebugView**.

### Keep your settings out of GitHub

`lib/firebase_options.dart`, `google-services.json`, `GoogleService-Info.plist`,
`firebase.json` and `.env` files are in [`.gitignore`](.gitignore), so git
never uploads them. Only the template (`firebase_options.example.dart`) is in
the repository.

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
| `lib/services/analytics_service.dart` | Counts sign-ups, regions and notes | The tally sheet |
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
10. **Analytics** — in `analytics_service.dart`, add a `refresh_pressed` event and call it from the refresh button in `home_screen.dart`. Press refresh a few times and find your event in **Analytics → Realtime**.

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
