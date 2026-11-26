# Lab 7 - Networking

Run: `flutter run -d chrome`

Fetches one random user from `https://randomuser.me/api/` when the Home screen starts.
Shows picture + name, a refresh button, and a Profile screen for the exact user shown.
Loading, error and retry states are handled. Data is synthetic sample data.

Password, salt and hash fields are **not** parsed or displayed.

Android only: make sure `android/app/src/main/AndroidManifest.xml` contains
`<uses-permission android:name="android.permission.INTERNET" />` above the `<application>` tag.
