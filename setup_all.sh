#!/usr/bin/env bash
# DCIT 26 one-time setup. Run from the dcit26-compilation folder:  bash setup_all.sh
# Existing code (lib/, pubspec.yaml, tests) is NOT overwritten.
set -e
for d in lab*/; do
  echo
  echo "===== Setting up $d ====="
  (cd "$d" && flutter create . --platforms=android,web && flutter pub get)
done
echo
echo "Setup finished. Now open a lab folder and run: flutter run -d chrome"
