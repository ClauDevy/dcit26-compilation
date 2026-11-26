@echo off
REM DCIT 26 one-time setup. Run this from the dcit26-compilation folder.
REM For every lab project it adds the android/web platform folders and downloads packages.
REM Existing code (lib/, pubspec.yaml, tests) is NOT overwritten.
for /d %%D in (lab*) do (
  echo.
  echo ===== Setting up %%D =====
  pushd "%%D"
  call flutter create . --platforms=android,web
  call flutter pub get
  popd
)
echo.
echo Setup finished. Now open a lab folder and run: flutter run -d chrome
pause
