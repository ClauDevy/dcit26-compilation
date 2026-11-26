# Lab 5 - Navigation

Run: `flutter run -d chrome`

Screens: Home, Profile, About (each in `lib/screens/`). The Drawer is in `lib/widgets/app_drawer.dart`.

## Route design (chosen structure)

This app uses **one root Navigator** with plain `MaterialPageRoute` routes (no nested Navigator, no extra package):

- Home -> Profile with `Navigator.push`; back with `Navigator.pop` (or the AppBar back arrow).
- About is a distinct route pushed from the Drawer. It has its own Drawer and a button back to Home.
- Choosing Home in the Drawer closes the drawer and pops back to the first route (Home).
