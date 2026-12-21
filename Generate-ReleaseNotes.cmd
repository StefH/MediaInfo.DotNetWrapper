rem https://github.com/StefH/GitHubReleaseNotes

@echo off
setlocal

for /f "usebackq delims=" %%v in (`powershell -NoProfile -Command "[xml]$props = Get-Content 'src/MediaInfo.DotNetWrapper/MediaInfo.DotNetWrapper.csproj'; $props.Project.PropertyGroup | ForEach-Object { $_.Version } | Where-Object { $_ } | Select-Object -First 1"`) do set version=%%v
echo Version: %version%

if "%version%"=="" (
    echo Unable to determine Version from MediaInfo.DotNetWrapper.csproj
    exit /b 1
)

GitHubReleaseNotes --output ChangeLog.md --skip-empty-releases --exclude-labels question invalid documentation --version %version%
if errorlevel 1 exit /b %errorlevel%

rem GitHubReleaseNotes --output PackageReleaseNotes.txt --skip-empty-releases --exclude-labels question invalid documentation --template PackageReleaseNotes.template --version %version%
rem if errorlevel 1 exit /b %errorlevel%