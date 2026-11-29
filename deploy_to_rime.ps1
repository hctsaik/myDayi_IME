# 將 user_setting 內所有檔案複製到 Rime 使用者目錄，方便重新部署後常見詞生效
# 使用：在 PowerShell 執行 .\deploy_to_rime.ps1

$RimeDir = "$env:APPDATA\Rime"
$Here = $PSScriptRoot

if (-not (Test-Path $RimeDir)) {
    Write-Host "找不到 Rime 目錄: $RimeDir" -ForegroundColor Red
    Write-Host "請先安裝小狼毫並至少執行過一次部署。" -ForegroundColor Yellow
    exit 1
}

# 檢查主詞表，避免複製了引用詞表的新設定後才發現缺檔。
if (-not (Test-Path (Join-Path $Here "dayi2_phrases.dict.yaml") -PathType Leaf)) {
    Write-Host "找不到合併詞表，請先執行 python build_dayi2_phrases.py。" -ForegroundColor Red
    exit 1
}

$files = @(
    "default.custom.yaml",
    "dayi2.schema.yaml",
    "dayi2.dict.yaml",
    "dayi2_phrases.dict.yaml",
    "dayi2.yaml",
    "common_words.dict.yaml",
    "common_words_import.dict.yaml"
)

foreach ($f in $files) {
    $src = Join-Path $Here $f
    if (Test-Path $src) {
        Copy-Item -Path $src -Destination (Join-Path $RimeDir $f) -Force
        Write-Host "已複製: $f"
    } else {
        Write-Host "略過（不存在）: $f" -ForegroundColor Yellow
    }
}

Write-Host ""
Write-Host "複製完成。接下來請：" -ForegroundColor Cyan
Write-Host "  1. 到 開始選單 → 小狼毫輸入法 → 重新部署" -ForegroundColor White
Write-Host "  2. 重新部署會把 dayi2_phrases 詞表併入 dayi2" -ForegroundColor Gray
