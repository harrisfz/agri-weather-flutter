# Student Guide: Running the Farm Weather + Firebase App

A step-by-step guide for beginners. No coding experience needed.
*Versi Bahasa Indonesia: [PANDUAN.md](PANDUAN.md).*

**What you will do:**

| Step | What | Rough time |
|---|---|---|
| 1 | Install Git, VS Code, Chrome and Flutter | 30–60 min (once) |
| 2 | Get the app's code from GitHub | 5 min |
| 3 | Run the app in Chrome (weather only) | 10 min |
| 4 | Set up Firebase for free (Spark plan) | 15 min |
| 5 | Try field notes, pest reports and alerts | 10 min |
| 6 | [If something goes wrong](#6-if-something-goes-wrong) | — |
| 7 | [Run it on Android and iPhone](#7-run-it-on-android-and-iphone) | optional |
| 8 | [What next](#8-what-next) | — |

> **Tip:** Step 1 downloads about 2–3 GB. Do it at home or on stable Wi-Fi
> before class. If campus Wi-Fi is slow or blocks downloads, try a phone
> hotspot.

The app **runs without Firebase**: weather and farm advice appear straight
away. Firebase is only needed for sign-in, field notes, pest reports and
alerts.

---

## 1. Install the tools

You need four things: **Git**, **VS Code**, **Google Chrome** and
**Flutter 3.44 or newer**.

### 1a. Git

- **Windows:** download from <https://git-scm.com/download/win>, install,
  keep clicking *Next* (the defaults are fine).
- **macOS:** open **Terminal**, type `git --version` and press Enter.
  If a window offers to "install the command line developer tools", click
  **Install** and wait.

### 1b. Google Chrome

Download from <https://www.google.com/chrome/> if you do not have it.
(On Windows, Microsoft Edge works too, see section 3.)

### 1c. VS Code and the Flutter extension

1. Install VS Code from <https://code.visualstudio.com/>.
2. Open VS Code. Click **Extensions** on the left (four squares), or press
   `Ctrl+Shift+X` (Mac: `Cmd+Shift+X`).
3. Search **Flutter**, pick the one by *Dart Code*, click **Install**.
   The Dart extension comes with it.

### 1d. Flutter SDK (through VS Code, the easiest way)

1. In VS Code press `Ctrl+Shift+P` (Mac: `Cmd+Shift+P`) to open the
   *Command Palette*.
2. Type `Flutter: New Project` and press Enter.
3. VS Code says the Flutter SDK is missing. Click **Download SDK**.
4. Choose where to keep Flutter:
   - **Windows:** create `C:\src` and pick it. **Not** `C:\Program Files`
     or any folder with spaces in its name.
   - **macOS:** create a `development` folder in your Home folder and pick it.
5. Wait for the download (5–15 minutes). If asked **"Add SDK to PATH"**,
   click **Add SDK to PATH**.
6. You can close the sample project VS Code made. **Quit VS Code completely
   and open it again** so the new PATH is picked up.

If this does not work, follow the official guide:
<https://docs.flutter.dev/get-started/install>.

### 1e. Check everything

In VS Code open **Terminal → New Terminal** and type:

```
flutter --version
flutter doctor
```

- `flutter --version` must show **3.44 or newer**. If older, run
  `flutter upgrade`.
- In `flutter doctor`, only **Flutter** and **Chrome** need a green ✓.
- ✗ or ! for **Android toolchain**, **Android Studio**, **Xcode** or
  **Visual Studio** can be **ignored**: they are for Android, iOS and
  desktop apps. We use Chrome.

---

## 2. Get the code

The code is on GitHub: **<https://github.com/harrisfz/agri-weather-flutter>**

**Option A: download a ZIP (easiest)**

1. Open the link, click the green **Code → Download ZIP** button.
2. **Extract** the ZIP:
   - Windows: right-click the ZIP → **Extract All…** → Extract.
     Do not open files from inside the ZIP.
   - macOS: double-click the ZIP.
3. Move the extracted folder (`agri-weather-flutter-main`) to a short path
   without spaces, such as `C:\Projects\` (Windows) or `Documents` (Mac).
   On Windows, avoid OneDrive folders.

**Option B: with Git** (if you are used to it)

```
git clone https://github.com/harrisfz/agri-weather-flutter.git
```

### Open it in VS Code

1. VS Code → **File → Open Folder…** → pick the project folder
   (the one that contains `pubspec.yaml`, not the folder above it).
2. If asked *"Do you trust the authors…?"*, click **Yes, I trust**.
3. Open **Terminal → New Terminal**. It already starts **inside the
   project folder**.

---

## 3. Run the app in Chrome

Type these in the VS Code terminal **one line at a time**, pressing Enter
after each and waiting for it to finish.

**Windows:**

```
flutter create .
copy lib\firebase_options.example.dart lib\firebase_options.dart
flutter pub get
flutter run -d chrome
```

**macOS / Linux:**

```
flutter create .
cp lib/firebase_options.example.dart lib/firebase_options.dart
flutter pub get
flutter run -d chrome
```

What they do:

| Command | What it does |
|---|---|
| `flutter create .` | Adds the Android / iOS / web folders. It does not overwrite files in `lib/`. Note the dot (`.`) at the end. |
| `copy …` / `cp …` | Creates your own Firebase settings file from the template. Until you fill it in, the app runs in "weather only" mode. |
| `flutter pub get` | Downloads the packages (`http` and the Firebase ones). |
| `flutter run -d chrome` | Opens the app in Chrome. The first time can take 1–3 minutes. |

> **Important:** if `flutter create .` adds `test/widget_test.dart`,
> **delete that file** (right-click → Delete in VS Code's file panel). It
> belongs to Flutter's default counter app and causes errors.

**What you should see:** Chrome opens **Farm Weather** with the weather,
today's advice and the next days' forecast. There is a card saying
*"Field notes and alerts are switched off"*. That is normal: Firebase is not
filled in yet.

Try changing the place under **Farm location**.

**While the app runs** (type in the terminal):

- `r` = *hot reload*: save a file, press `r`, the app updates in a second.
- `R` = full restart.
- `q` = quit.

**No Chrome (Windows)?** Use Edge: `flutter run -d edge`.

---

## 4. Set up Firebase (free)

Firebase is Google's ready-made backend. We use three parts, all free on the
**Spark plan** (no credit card):

- **Authentication**: email + password sign-in
- **Cloud Firestore**: an online database
- **Cloud Messaging (FCM)**: push notifications, sent by hand from the console

### 4.0 Choose: your own project or the class project?

- **Class project:** the lecturer has made one project for everyone and will
  give you its settings (step 4.5) in person or through a closed class
  channel. Skip 4.1–4.4 and go to **4.6**. Bonus: your pest reports are
  seen by the whole class.
- **Your own project** (recommended for practice at home): do 4.1–4.7 with
  your own Google account. Pest reports are shared only between the accounts
  in your project.

> ⚠️ **Never click *Upgrade* / *Blaze*.** Stay on the free Spark plan.
> Everything in this guide works on Spark.

> The Firebase console changes from time to time. If a menu name is a little
> different, use the **search box** at the top of the console, for example
> "Authentication" or "Firestore".

### 4.1 Create the Firebase project

1. Go to <https://console.firebase.google.com> and sign in with Google.
2. Click **Create a project** (or *Get started with a Firebase project*).
3. Name it, e.g. `farm-weather-yourname`. Accept the terms, **Continue**.
4. The app does not use Google Analytics, so you can turn it off to save
   time. You can also skip any AI (Gemini) offer.
5. Click **Create project**, wait, then **Continue**.

### 4.2 Turn on email/password sign-in

1. Left menu: **Build → Authentication → Get started**.
2. **Sign-in method** tab → click **Email/Password**.
3. Turn on the first **Email/Password** switch (not *Email link*), **Save**.

### 4.3 Create the Firestore database

1. Left menu: **Build → Firestore Database → Create database**.
2. If asked for an *edition*, choose **Standard edition**.
   Keep the Database ID as **(default)**.
3. **Location:** **asia-southeast2 (Jakarta)**. It cannot be changed later.
4. Choose **Start in production mode**, then **Create**.

### 4.4 Paste the security rules

1. On the Firestore page, open the **Rules** tab.
2. Delete everything in the editor.
3. Open [`firestore.rules`](firestore.rules) (in VS Code or on GitHub), copy
   **all** of it and paste it in.
4. Click **Publish**.

These rules give every user a private folder (`users/<your id>/...`) for
field notes, and one shared `pest_reports` collection that everyone signed in
can read, but only the author can change or delete.

### 4.5 Register a web app and get its settings

1. Click **⚙️ (gear) → Project settings** at the top left.
2. On the **General** tab, under **Your apps**, click the **Web `</>`** icon.
3. Give it a name, e.g. `farm-weather-web`. **Do not** tick *Firebase
   Hosting*. Click **Register app**.
4. Firebase shows code with `const firebaseConfig = { ... }`. Keep this page
   open. You do not need the `npm install` step it suggests.

To find it again later: **Project settings → General → Your apps → (your web
app) → SDK setup and configuration → Config**.

### 4.6 Fill in `lib/firebase_options.dart`

1. In VS Code open `lib/firebase_options.dart` (the copy you made in step 3,
   **not** the `.example` one).
2. Find `static const FirebaseOptions web = FirebaseOptions(`.
3. Replace each `YOUR_...` with the value from `firebaseConfig`:

| In `firebaseConfig` (console) | In `firebase_options.dart` (**web** block) |
|---|---|
| `apiKey: "AIza..."` | `apiKey: 'AIza...'` |
| `appId: "1:123...:web:abc..."` | `appId: '1:123...:web:abc...'` |
| `messagingSenderId: "123..."` | `messagingSenderId: '123...'` |
| `projectId: "farm-weather-..."` | `projectId: 'farm-weather-...'` |
| `authDomain: "....firebaseapp.com"` | `authDomain: '....firebaseapp.com'` |
| `storageBucket: "...."` | `storageBucket: '....'` |
| `measurementId` (if present) | not used, ignore it |

It should look roughly like this (example values only):

```dart
static const FirebaseOptions web = FirebaseOptions(
  apiKey: 'AIzaSyA-example-only-do-not-copy',
  appId: '1:123456789012:web:abc123def456',
  messagingSenderId: '123456789012',
  projectId: 'farm-weather-budi',
  authDomain: 'farm-weather-budi.firebaseapp.com',
  storageBucket: 'farm-weather-budi.firebasestorage.app',
);
```

Mind the single quotes `'...'` and the comma at the end of each line.
You can leave the **android** block as it is: we use Chrome.

4. Save (`Ctrl+S` / `Cmd+S`).
5. In the terminal where the app runs, press **R** (full restart). If it is
   still in weather-only mode, press **q** and run `flutter run -d chrome`
   again.

**What you should see:** a **Sign in** screen.

> 🔒 `lib/firebase_options.dart` is in `.gitignore`, so it is never uploaded
> to GitHub. **Never** put these values in slides, screenshots, chat groups
> or public code: anyone with them can use your project's free quota. Your
> data stays protected by the security rules.

### 4.7 (Optional) Alerts in Chrome

Only needed for **Farm alerts** (push notifications).

1. Copy the service worker template:
   - Windows: `copy web\firebase-messaging-sw.example.js web\firebase-messaging-sw.js`
   - macOS/Linux: `cp web/firebase-messaging-sw.example.js web/firebase-messaging-sw.js`
2. Open `web/firebase-messaging-sw.js` and replace the four `YOUR_...` values
   with the **same** values as in `firebase_options.dart` (`apiKey`, `appId`,
   `messagingSenderId`, `projectId`). Save.
3. In the console: **Project settings → Cloud Messaging → Web Push
   certificates → Generate key pair**. Copy the long key and paste it
   between the quotes of `webPushKey` in `lib/services/push_service.dart`
   (it is a public key, safe in code). Save.
4. Stop the app (**q**) and run `flutter run -d chrome` again.
   (Files in the `web` folder are not hot reloaded.)
5. **Important:** the Chrome window that `flutter run -d chrome` opens has
   notifications switched off. For alerts, run instead:

   ```
   flutter run -d web-server --web-port 8080
   ```

   and open <http://localhost:8080> in your **normal** Chrome. Sign-in, notes
   and pest reports work the same there.

---

## 5. Try the features

### 5a. Make an account and write a field note

1. On the Sign in screen, click **New here? Create an account**.
2. Enter a first name (optional), an email and a password (6+ characters).
   Any email works for practice: Firebase sends nothing to it.
3. Click **Create account**.
4. Scroll to **My field notes**, click **Write a note**, type something
   (e.g. "Yellow rice leaves in plot 3") and click **Save**.
5. In the Firebase console open **Firestore Database → Data → users →
   (your id) → field_notes**. Your note is there, with the weather at the time.

### 5b. Shared pest reports

1. You need **two accounts**. Either:
   - two laptops (or a classmate on the same project), or
   - one laptop: copy the app's address in Chrome (e.g.
     `http://localhost:54321`), open an **Incognito window**
     (`Ctrl+Shift+N` / `Cmd+Shift+N`), paste it, and create a second account.
2. Make sure both pick the **same place** under Farm location.
3. On the first account click **Report a pest**, choose a pest (e.g.
   *Brown planthopper (wereng coklat)*), a crop and a note, then **Send**.
4. On the second account the report appears by itself under
   **Pest reports near ...**, with a red pop-up at the bottom.
5. Only the author sees the delete button (🗑️ bin icon). Open
   `firestore.rules` and find out why the other account cannot delete it.

### 5c. Alerts (if you did 4.7)

1. Open the app at <http://localhost:8080> in your normal Chrome (step 4.7
   point 5), click **Turn on farm alerts**, then **Allow**.
2. Click **Copy token**.
3. In the Firebase console open **Run → Messaging → Create your first
   campaign → Firebase Notification messages**.
4. Write a title and text, e.g. *"Heavy rain tomorrow"* /
   *"Delay spraying and fertilising."*
5. Click **Send test message**, paste the token, click **Test**.

If the app's tab is open, the alert appears at the bottom of the screen. If
the tab is hidden (Chrome still running), the computer shows a normal
notification.

More exercises are in the [README](README.md#workshop-exercises).

---

## 6. If something goes wrong

Read the error message slowly: it usually contains a hint. Look it up below.
Still stuck? Paste the error into an AI assistant and ask *"What does this
error mean and how do I fix it? I am a beginner."*

### Installing and the terminal

| Symptom | Cause and fix |
|---|---|
| `'flutter' is not recognized…` (Windows) or `flutter: command not found` (Mac) | Flutter is not on the PATH. Close **all** VS Code and terminal windows, open again. Still failing? Windows: search "Edit environment variables for your account" → **Path** → **New** → `C:\src\flutter\bin`. Mac: run `echo 'export PATH="$HOME/development/flutter/bin:$PATH"' >> ~/.zprofile` and open a new terminal. |
| `flutter doctor` shows ✗ for Android, Xcode or Visual Studio | Ignore it. For Chrome only **Flutter** and **Chrome** need a ✓. |
| `Cannot find Chrome` / no Chrome device | Install Chrome. On Windows you can use `flutter run -d edge`. If Chrome is somewhere unusual, set `CHROME_EXECUTABLE` to the path of `chrome.exe`. |
| `'cp' is not recognized` or `copy: command not found` | Wrong command for your system. Windows uses `copy` with `\`, Mac uses `cp` with `/`. |
| Mac: "install command line developer tools" window | Click **Install**, wait, then repeat the command. |
| Windows: `Building with plugins requires symlink support` | Turn on **Developer Mode**: run `start ms-settings:developers`, switch Developer Mode on, then repeat `flutter pub get`. |
| Windows: very slow or stuck in a OneDrive folder | Move the project to `C:\Projects\`. Antivirus can also slow the first build: just wait. |

### During `flutter pub get` or `flutter run`

| Symptom | Cause and fix |
|---|---|
| `The current Dart SDK version is ... because farm_weather requires SDK version ^3.12.0` / `version solving failed` | Your Flutter is too old. Run `flutter upgrade`, then `flutter pub get` again. |
| `pub get` times out / cannot download | Internet problem. Try a phone hotspot and repeat. |
| `Target of URI doesn't exist: 'firebase_options.dart'` or `Error when reading 'lib/firebase_options.dart'` | You skipped the copy step. Run the second line of step 3 again. |
| Errors in `test/widget_test.dart` (`MyApp` not found) | Delete `test/widget_test.dart`. |
| `No pubspec.yaml file found` | The terminal is not in the project folder. Open the right folder with **File → Open Folder**. |
| Chrome opens but stays white | The first build is slow (1–3 minutes). Wait, or press **R**. |
| `Could not load the weather` | Check the internet, then click **Try again**. |

### Firebase

| Symptom | Cause and fix |
|---|---|
| After filling in the settings, still *"Field notes and alerts are switched off"* | A `YOUR_...` is left in the **web** block, there is a typo, or the app was not restarted. Check the file, save, press **q** and run `flutter run -d chrome`. The details are in the terminal (`Firebase is not available: ...`). |
| `api-key-not-valid` | `apiKey` was copied wrongly. Copy it again from the console, every character. |
| `operation-not-allowed` when creating an account | Email/Password is not turned on (step 4.2). |
| `email-already-in-use` | That email already has an account. Click **I already have an account** and sign in. |
| `invalid-credential` / `wrong-password` (the app says *"Wrong email or password"*) | Wrong email or password, **or the account does not exist yet**. For a new email, click **New here? Create an account** first. |
| `weak-password` | Use at least 6 characters. |
| `permission-denied` / `Missing or insufficient permissions` | The security rules were not published, or are the old ones. Redo step 4.4 with the current `firestore.rules`. |
| `The database (default) does not exist` / `NOT_FOUND` | Firestore was not created, or was created with a Database ID other than `(default)`. Redo step 4.3. |
| A classmate's pest reports do not appear | Make sure you are on the **same Firebase project** and picked the **same place**. |

### Alerts

| Symptom | Cause and fix |
|---|---|
| `Notifications are blocked…` | Click the lock/settings icon left of Chrome's address bar → **Notifications → Allow**, then reload. |
| Allowed, but no notification on the desktop | **Mac:** System Settings → Notifications → Google Chrome → allow. **Windows:** Settings → System → Notifications → turn on for Chrome, and turn off *Do not disturb / Focus*. |
| `This Chrome window was opened by "flutter run -d chrome"...` or `Cannot read properties of undefined (reading 'requestPermission')` | Flutter's Chrome window has notifications switched off. Run `flutter run -d web-server --web-port 8080` and open <http://localhost:8080> in your normal Chrome. |
| `Could not turn on alerts` with `failed-service-worker-registration` | `web/firebase-messaging-sw.js` is missing or not filled in. Redo step 4.7, then **q** and run again. |
| `Could not turn on alerts: ... Add your Web Push key` | Do step 4.7 point 3: paste the Web Push key into `webPushKey` in `lib/services/push_service.dart`, then **q** and run again. |
| `Could not turn on alerts` with another token error | Check that `webPushKey` is the key from **this** project, with no spaces, and that `web/firebase-messaging-sw.js` uses the same project. Restart. |
| A campaign to everyone does not arrive | Campaigns can take a few minutes. For a quick test use **Send test message** with your token. |

---

## 7. Run it on Android and iPhone

Chrome is enough for class. To try the app on a phone, this is what you
need. The app's code is the same; nothing has to change.

### 7a. Android (Windows or Mac)

**What you need:**

- **Android Studio** from <https://developer.android.com/studio>.
  Keep *Android SDK* and *Android Virtual Device* ticked when installing.
  It needs about 10 GB of disk space.
- Once Android Studio is installed, run once in a terminal:
  `flutter doctor --android-licenses` and answer `y` to everything.
  **Android toolchain** in `flutter doctor` should now be ✓.
- One of:
  - **Your own Android phone** (lightest for the laptop):
    **Settings → About phone →** tap **Build number** 7 times until it says
    "You are now a developer". Then open **Developer options** and turn on
    **USB debugging**. Connect the phone with a USB data cable and tap
    **Allow** on the phone. On Xiaomi/Redmi/POCO phones, also turn on
    **Install via USB**.
  - **An emulator**: Android Studio → **Device Manager → Create device**.
    Needs at least 8 GB of RAM. If the laptop struggles, use a phone.

**Run it:**

```
flutter devices
flutter run
```

`flutter devices` should list your phone or emulator. If there is more than
one device, pick its number when `flutter run` asks.

**Firebase on Android:** the **android** block in `firebase_options.dart`
must be filled in. The easiest way is the FlutterFire CLI (needs Node.js from
<https://nodejs.org>):

```
npm install -g firebase-tools
firebase login
dart pub global activate flutterfire_cli
flutterfire configure
```

Pick your project and tick **web** and **android**. It rewrites
`lib/firebase_options.dart` (web and android together) and creates
`android/app/google-services.json`. Both are in `.gitignore`.
If `flutterfire` is not recognised, add the Pub folder to your PATH:
Windows `%LOCALAPPDATA%\Pub\Cache\bin`, Mac `$HOME/.pub-cache/bin`.
On Windows, if PowerShell refuses to run `firebase` ("running scripts is
disabled"), use **Command Prompt** or run
`Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`.

Alerts on Android 13 and newer: the app asks for permission when you press
**Turn on farm alerts**. No `firebase-messaging-sw.js` is needed (that is for
Chrome only).

**Share it with friends (APK file):**

```
flutter build apk
```

The file is `build/app/outputs/flutter-apk/app-release.apk`. Send it; your
friend installs it (the phone asks to allow *Install unknown apps*). This APK
is signed with a debug key: fine for trying, not for Google Play.

### 7b. iPhone (Mac only)

**What you need:**

- A Mac with **Xcode** from the App Store (about 15 GB). Open Xcode once to
  finish installing, and add the **iOS Simulator** if it offers.
- **CocoaPods**: `brew install cocoapods` (needs Homebrew from <https://brew.sh>).
- **Simulator** (free): `open -a Simulator`, then `flutter run`.
- **A real iPhone** (also free): connect it, open `ios/Runner.xcworkspace`
  in Xcode → **Runner → Signing & Capabilities** → **Team**: add your Apple
  ID (Personal Team). On the iPhone turn on **Settings → Privacy & Security →
  Developer Mode**. Then `flutter run`. With a free Apple ID the app stops
  working after 7 days; run `flutter run` again to renew it.

**Firebase on iPhone:** run `flutterfire configure` again and also tick
**ios**. Without it, the app still runs on iPhone in weather-only mode.
If `pod install` complains about the *deployment target*, open `ios/Podfile`,
change the `platform :ios` line to `platform :ios, '15.0'`, and run again.

**What costs money on iPhone:** push notifications on iPhone need an APNs key
from the **Apple Developer Program** (USD 99 a year), which you also need for
TestFlight and the App Store. Sign-in, Firestore and pest reports stay free.

---

## 8. What next

Once the app runs in Chrome, this is the suggested path:

1. **Run it in Chrome** in class (steps 1–5).
2. **Run it on your own Android phone** (step 7a).
3. **Change the code for your own fields:** add your town or farming area in
   `lib/models/farm_location.dart`, and tune the advice rules in
   `lib/logic/farm_advice.dart` for a crop you know (pepper, rice, chili,
   oil palm...).
4. **Build one exercise** from the [README](README.md#workshop-exercises) or
   its *Latihan lanjutan* section, such as a planting calendar or an ESP32
   soil sensor reader.
5. **Share your app:** send the APK (step 7a), or put the web version online
   for free with **Firebase Hosting**:

   ```
   flutter build web
   firebase init hosting
   firebase deploy
   ```

   During `firebase init hosting`: pick your project, set the *public
   directory* to `build/web`, answer **Yes** to *single-page app*, **No** to GitHub, and **No**
   if asked to overwrite `build/web/index.html`. You get a link, `https://<your-project>.web.app`, that anyone
   can open.

Keep learning: <https://docs.flutter.dev/get-started/codelab> (the first
Flutter codelab) and <https://firebase.google.com/codelabs>.

---

## Notes

- The app's advice is a **teaching example**, not official agronomic advice.
- Weather data by [Open-Meteo.com](https://open-meteo.com) (CC BY 4.0).
- The code is under the [MIT License](LICENSE): free to use, change and share.
