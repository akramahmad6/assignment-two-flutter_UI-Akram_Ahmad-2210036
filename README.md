# Assignment Two - Flutter UI

**Student Name:** Akram Ahmad  
**Student ID:** 2210036  
**Student Email:** 2210036@iub.edu.bd

## Implemented Pages

1. **Home** (mandatory): balance summary, quick actions, and recent transactions.
2. **Reports** (selected optional page): monthly expense summary and spending breakdown.
3. **Profile** (mandatory): name, IUB ID, IUB email, and personal bio.

The bottom navigation uses `PageView` and `PageController` as required. Each quick action on the Home screen has a snackbar interaction.

## Run the App

Open this project folder in VS Code or Android Studio:

```powershell
cd "D:\Assignment-one-dart-Akram Ahmad-2210036\assignment-two-flutter_UI-Akram_Ahmad-2210036"
```

Flutter is installed locally at `C:\Users\HP\flutter`. For the current terminal session, add it to `PATH` and run the app:

```powershell
$env:Path = "C:\Users\HP\flutter\bin;$env:Path"
flutter pub get
flutter run
```

Start an Android emulator first from the Android Device Manager, or connect an Android phone with USB debugging enabled. The generated debug APK is at:

```text
build\app\outputs\flutter-apk\app-debug.apk
```

## Verification

```powershell
flutter analyze
flutter build apk --debug
```

Static analysis passes with no issues. The repository does not include the demo video; record it separately and upload it to Google Classroom.
