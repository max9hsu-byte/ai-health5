# AI Health Merged Buildable Project

這份專案已合併：
- Flutter 完整 UI / AI 分析 / PDF 報告
- Repository / Local Storage / OCR Mapping

## 已整合內容
- `lib/screens/`：完整 UI 骨架
- `lib/state/`：AppState 與分析刷新
- `lib/services/ai_analysis_engine.dart`：AI 分析引擎
- `lib/services/premium_pdf_report_service.dart`：高端 PDF 報告
- `lib/services/ocr_mapping_service.dart`：OCR 映射服務
- `lib/data/datasources/local/`：JSON 本機儲存
- `lib/data/repositories/`：Repository 實作
- `lib/repositories/`：Repository 抽象
- `lib/models/`：UI / AI 模型
- `lib/domain/entities/`：資料層實體
- `lib/data/seed/`：seed 資料

## 如何建置
1. 在本機建立乾淨 Flutter 專案後，或直接在本專案目錄執行：
   - `flutter pub get`
   - `flutter run`
   - `flutter build apk --release`

## 說明
- 這份是合併後的可建置骨架版。
- Android / iOS 原生資料夾未內建，以避免舊版 Gradle 結構衝突。
- 請先在專案根目錄執行：
  `flutter create . --platforms=android,ios`
  然後再 `flutter pub get`
- 之後即可 build。
