# Flinduino Core NSIS Install Script
# Run "ant build" first (doesn't work with github-release build).
# Generates installer that installs the core inside the Arduino Program Files
# hardware folder.
# Author: Leah Wood
# Based on Flinduino Board Driver NSIS Install Script by Craig Dawson


# Set attributes that describe the installer.
Name "Flinduino Core"
Caption "Flinders Flinduino Core"
Outfile "Flinduino Core installer.exe"
ManifestSupportedOS "all"

# Default installation directory
InstallDir "C:\Program Files (x86)\Arduino\hardware"

# Requires admin
RequestExecutionLevel admin

# Set properties on the installer exe that will be generated.
VIAddVersionKey /LANG=1033 "ProductName" "Flinders Flinduino Core"
VIAddVersionKey /LANG=1033 "CompanyName" "Flinders University"
VIAddVersionKey /LANG=1033 "LegalCopyright" "Flinders University"
VIAddVersionKey /LANG=1033 "FileDescription" "Installer for Flinders Flinduino Core."
VIAddVersionKey /LANG=1033 "FileVersion" "2.3.0"
VIProductVersion "2.3.0.0"
VIFileVersion "2.3.0.0"


# Pages
Page directory
Page instfiles


# Sections define the components (drivers) that can be installed.
# The section name is displayed in the component select screen and if selected
# the code in the section will be executed during the install.
# Note that /o before the name makes the section optional and not selected by default.

Section
  # Set output path to the installation directory.
  SetOutPath $INSTDIR

  # Copy files there
  File /r "dist\windows\flinduino"
  
SectionEnd
