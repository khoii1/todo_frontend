# Script to fix Firebase build issue on Windows
# Run this script after 'flutter pub get' or 'flutter clean'
# This script disables Firebase on Windows to avoid linker errors

$generatedPluginsFile = "flutter\generated_plugins.cmake"
$pluginRegistrantFile = "flutter\generated_plugin_registrant.cc"
$firebaseCMakeFile = "flutter\ephemeral\.plugin_symlinks\firebase_core\windows\CMakeLists.txt"

Write-Host "Fixing Firebase build issues on Windows..." -ForegroundColor Cyan

# Fix generated_plugins.cmake
if (Test-Path $generatedPluginsFile) {
    $content = Get-Content $generatedPluginsFile -Raw
    
    # Check if already fixed
    if ($content -notmatch "Skip firebase_core") {
        # Fix the foreach loop to skip firebase_core
        $content = $content -replace '(foreach\(plugin \$\{FLUTTER_PLUGIN_LIST\})', '$1`n  # Skip firebase_core on Windows due to linker errors with Firebase C++ SDK`n  if(NOT plugin STREQUAL "firebase_core")'
        $content = $content -replace '(endforeach\(plugin\))', '  endif()' + "`n" + '$1'
        
        Set-Content -Path $generatedPluginsFile -Value $content -NoNewline
        Write-Host "Fixed $generatedPluginsFile" -ForegroundColor Green
    } else {
        Write-Host "$generatedPluginsFile already fixed" -ForegroundColor Yellow
    }
}

# Fix generated_plugin_registrant.cc
if (Test-Path $pluginRegistrantFile) {
    $content = Get-Content $pluginRegistrantFile -Raw
    
    # Check if already fixed
    if ($content -match "FirebaseCorePluginCApiRegisterWithRegistrar" -and $content -notmatch "Firebase disabled") {
        # Comment out Firebase registration
        $content = $content -replace '#include <firebase_core/firebase_core_plugin_c_api.h>', '// Firebase disabled on Windows due to linker errors`n// #include <firebase_core/firebase_core_plugin_c_api.h>'
        $content = $content -replace 'FirebaseCorePluginCApiRegisterWithRegistrar\(', '// Firebase disabled on Windows due to linker errors`n  // FirebaseCorePluginCApiRegisterWithRegistrar('
        $content = $content -replace 'registry->GetRegistrarForPlugin\("FirebaseCorePluginCApi"\)\);', '// registry->GetRegistrarForPlugin("FirebaseCorePluginCApi"));'
        
        Set-Content -Path $pluginRegistrantFile -Value $content -NoNewline
        Write-Host "Fixed $pluginRegistrantFile" -ForegroundColor Green
    } else {
        Write-Host "$pluginRegistrantFile already fixed" -ForegroundColor Yellow
    }
}

# Create stub CMakeLists.txt for firebase_core plugin
$firebaseDir = "flutter\ephemeral\.plugin_symlinks\firebase_core\windows"
if (Test-Path $firebaseDir) {
    $stubContent = @"
# Firebase plugin disabled on Windows due to linker errors
# This is a stub file to prevent Firebase C++ SDK from being built
cmake_minimum_required(VERSION 3.14)

set(PROJECT_NAME "firebase_core")
project(`${PROJECT_NAME} LANGUAGES CXX)

set(PLUGIN_NAME "firebase_core_plugin")

# Create an empty stub library instead of building Firebase
add_library(`${PLUGIN_NAME} STATIC)

# Apply standard settings
apply_standard_settings(`${PLUGIN_NAME})

set_target_properties(`${PLUGIN_NAME} PROPERTIES
  CXX_VISIBILITY_PRESET hidden)

target_link_libraries(`${PLUGIN_NAME} PUBLIC flutter flutter_wrapper_plugin)

# Empty bundled libraries list
set(firebase_core_bundled_libraries
  ""
  PARENT_SCOPE
)
"@
    
    Set-Content -Path $firebaseCMakeFile -Value $stubContent -NoNewline
    Write-Host "Created stub CMakeLists.txt for firebase_core plugin" -ForegroundColor Green
}

Write-Host ""
Write-Host "Firebase fix applied successfully! You can now build the app." -ForegroundColor Green
Write-Host "Note: Firebase features will be disabled on Windows." -ForegroundColor Yellow
