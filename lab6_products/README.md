# Lab 6 - Passing Product Data

Run: `flutter run -d chrome`

An in-memory `List<Product>` is shown with `ListView.builder`. Tapping a product opens a detail
screen and passes the selected `Product` object through the constructor.
The product `id` is plain data (not Flutter's widget `Key`).
