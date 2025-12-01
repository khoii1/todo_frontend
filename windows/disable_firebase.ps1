# Script tự động disable Firebase trên Windows
# Chạy script này sau mỗi lần flutter pub get hoặc flutter build

Write-Host "Disabling Firebase on Windows..." -ForegroundColor Yellow

$pluginRegistrant = "flutter\generated_plugin_registrant.cc"
$pluginsCmake = "flutter\generated_plugins.cmake"

# Fix generated_plugin_registrant.cc
if (Test-Path $pluginRegistrant) {
    $content = Get-Content $pluginRegistrant -Raw
    # Comment out Firebase include
    $content = $content -replace '#include <firebase_core/firebase_core_plugin_c_api\.h>', "// Firebase disabled on Windows - không hỗ trợ Windows, chỉ dùng cho mobile`r`n// #include <firebase_core/firebase_core_plugin_c_api.h>"
    # Comment out Firebase registration
    $content = $content -replace 'FirebaseCorePluginCApiRegisterWithRegistrar\(', "// Firebase disabled on Windows`r`n  // FirebaseCorePluginCApiRegisterWithRegistrar("
    $content = $content -replace 'registry->GetRegistrarForPlugin\("FirebaseCorePluginCApi"\)\);', "registry->GetRegistrarForPlugin(`"FirebaseCorePluginCApi`"));"
    Set-Content $pluginRegistrant -Value $content -NoNewline
    Write-Host "Fixed $pluginRegistrant" -ForegroundColor Green
}

# Fix generated_plugins.cmake - skip firebase_core
if (Test-Path $pluginsCmake) {
    $content = Get-Content $pluginsCmake -Raw
    if ($content -notmatch 'Skip firebase_core') {
        $oldPattern = 'foreach\(plugin \$\{FLUTTER_PLUGIN_LIST\}\)'
        $newPattern = "foreach(plugin `${FLUTTER_PLUGIN_LIST})`r`n  # Skip firebase_core on Windows - Firebase không hỗ trợ Windows, chỉ dùng cho mobile`r`n  if(NOT plugin STREQUAL `"firebase_core`")"
        $content = $content -replace $oldPattern, $newPattern
        
        $oldPattern2 = 'endforeach\(plugin\)'
        $newPattern2 = "  endif()`r`nendforeach(plugin)"
        $content = $content -replace $oldPattern2, $newPattern2
        
        Set-Content $pluginsCmake -Value $content -NoNewline
        Write-Host "Fixed $pluginsCmake" -ForegroundColor Green
    }
}

Write-Host ""
Write-Host "Firebase đã được disable trên Windows!" -ForegroundColor Green
Write-Host "Lưu ý: Các file này sẽ bị regenerate khi chạy flutter pub get, cần chạy lại script này." -ForegroundColor Yellow
