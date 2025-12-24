@echo off
cd /d "C:\DSAParkWise"
javac --module-path "C:\DSAParkWise\javafx-sdk-25\lib" --add-modules javafx.controls,javafx.graphics,javafx.web ParkWiseApp.java
set GOOGLE_MAPS_API_KEY=YOUR_ACTUAL_API_KEY
echo GOOGLE_MAPS_API_KEY is set to: %GOOGLE_MAPS_API_KEY%
java --module-path "C:\DSAParkWise\javafx-sdk-25\lib" --add-modules javafx.controls,javafx.graphics,javafx.web ParkWiseApp
pause