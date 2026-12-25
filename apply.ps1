# Used Phone Revival Android kit - applies onto C:\usedphone-app\android\app
# Before: copy the whole folder C:\wafa-app  ->  C:\usedphone-app   (WAFA kit base)
$ErrorActionPreference = 'Stop'
$R = 'C:\usedphone-app'
$T = "$R\android\app"
$K = Split-Path -Parent $MyInvocation.MyCommand.Path
if (-not (Test-Path "$T\build.gradle")) { Write-Host "ERROR: $T\build.gradle not found. Copy C:\wafa-app to C:\usedphone-app first."; exit 1 }
$utf8 = New-Object System.Text.UTF8Encoding $false

# 1) remove other app java folders (WAFA uses the Burum code in com\weaveapp\alias)
foreach ($d in @("$T\src\main\java\com\weaveapp\aliascall", "$T\src\main\java\com\weaveapp\baronu", "$T\src\main\java\com\weaveapp\wafa")) {
  if (Test-Path $d) { Remove-Item -Recurse -Force $d; Write-Host "removed $d" }
}
# 2) remove old launcher icons (.webp) - the kit uses .png and both together = "Duplicate resources"
Get-ChildItem "$T\src\main\res" -Recurse -Include 'ic_launcher*.webp','splash.webp' -ErrorAction SilentlyContinue | ForEach-Object { Remove-Item -Force $_.FullName; Write-Host ("removed " + $_.Name) }
# 2b) copy kit files (java, manifest, icons, splash, build.gradle)
Copy-Item -Recurse -Force "$K\app\*" "$T\"
Write-Host "copied kit files"
if (-not (Test-Path "$T\src\main\res\xml\file_paths.xml")) {
  Copy-Item -Force "$K\extra\file_paths.xml" "$T\src\main\res\xml\file_paths.xml"; Write-Host "added file_paths.xml"
}
# 3) strings.xml
$p = "$T\src\main\res\values\strings.xml"
$s = [IO.File]::ReadAllText($p)
$s = [regex]::Replace($s, '(<string name="app_name">)[^<]*(</string>)', '${1}중고폰 부활${2}')
$s = [regex]::Replace($s, '(<string name="title_activity_main">)[^<]*(</string>)', '${1}중고폰 부활${2}')
$s = [regex]::Replace($s, '(<string name="package_name">)[^<]*(</string>)', '${1}com.weaveapp.usedphone${2}')
$s = [regex]::Replace($s, '(<string name="custom_url_scheme">)[^<]*(</string>)', '${1}com.weaveapp.usedphone${2}')
[IO.File]::WriteAllText($p, $s, $utf8); Write-Host "strings.xml done"
# 4) capacitor.config.json (android copy + project root)
foreach ($p in @("$T\src\main\assets\capacitor.config.json", "$R\capacitor.config.json")) {
  if (-not (Test-Path $p)) { continue }
  $s = [IO.File]::ReadAllText($p)
  $s = [regex]::Replace($s, '"appId"\s*:\s*"[^"]*"', '"appId": "com.weaveapp.usedphone"')
  $s = [regex]::Replace($s, '"appName"\s*:\s*"[^"]*"', '"appName": "중고폰 부활"')
  $s = [regex]::Replace($s, '"url"\s*:\s*"[^"]*"', '"url": "https://wafa.kr/up/index.html"')
  $s = $s -replace 'baronu\.kr', 'wafa.kr' -replace 'aliascall\.com', 'wafa.kr'
  # app mark for server (UsedPhoneRevival in user agent)
  if ($s -notmatch 'appendUserAgent') { $s = $s -replace '^\s*\{', "{`n  `"appendUserAgent`": `"UsedPhoneRevival/1`"," }
  [IO.File]::WriteAllText($p, $s, $utf8); Write-Host "$p done"
}
# 5) check google-services.json
if (-not (Test-Path "$T\google-services.json")) { Write-Host "WARNING: google-services.json missing in $T" }
elseif (-not (Select-String -Path "$T\google-services.json" -Pattern 'com.weaveapp.usedphone' -Quiet)) { Write-Host "WARNING: google-services.json does not include com.weaveapp.usedphone - download it again from Firebase" }
else { Write-Host "google-services.json OK" }
Write-Host ""
Write-Host "DONE. Open C:\usedphone-app\android in Android Studio -> File > Sync Project with Gradle Files -> Build > Generate Signed App Bundle."
