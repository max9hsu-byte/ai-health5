# AI Health App Figma Import Pack（完整頁面版）

這份素材包提供高端醫療風的 Figma 匯入資源，適用於：
- iOS / Android 行動 App UI
- 企業 ESG 後台 Web UI
- 繁體中文主語系，並預留多國語系架構

## 內容
- `screens/`：全部畫面 SVG，可直接拖曳匯入 Figma
- `design_tokens.json`：色彩、字體、間距、元件規範
- `i18n_keys_zh-TW.json`：建議的繁體中文語系 key
- `figma_import_guide.md`：匯入與重建指引
- `screen_manifest.csv`：畫面清單與用途說明
- `preview.html`：瀏覽器預覽

## 建議作法
1. 在 Figma 建立新檔
2. 建立 pages：Design System / Components / User App / Enterprise / Prototype
3. 先匯入 `design_tokens.json` 對照建立樣式
4. 將 `screens/` 裡的 SVG 拖曳到對應 page
5. 把重複元素拆成 components：Button / Card / Tag / Input / Nav Bar / Header
