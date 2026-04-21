# 真正可 BUILD 的方式

由於 Flutter 官方對 Android/iOS 專案骨架格式很嚴格，
這份專案採用 **官方推薦最穩定做法**：

## 本機
```bash
flutter create . --platforms=android,ios
flutter pub get
flutter build apk --debug
flutter build apk --release
```

## Codemagic
專案已附上 `codemagic.yaml`，會先自動執行：
```bash
flutter create . --platforms=android --org com.example
```
再做 build。

## 為什麼這樣做
這能避免：
- unsupported Gradle project
- Android 專案骨架不相容
- 舊版 wrapper / build.gradle 問題
