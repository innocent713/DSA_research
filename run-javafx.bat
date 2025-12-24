@echo off
javac --module-path "C:\DSAParkWise\javafx-sdk-25\lib" --add-modules javafx.controls,javafx.fxml ParkWiseApp.java
java --module-path "C:\DSAParkWise\javafx-sdk-25\lib" --add-modules javafx.controls,javafx.fxml ParkWiseApp
pause
