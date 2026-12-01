@echo off
echo ==========================================
echo   STARTING FLUTTER + DOCKER AUTOMATION    
echo ==========================================

echo [1/5] Cleaning old Flutter builds...
call flutter clean

echo [2/5] Building fresh Flutter Web files...
call flutter build web

echo [3/5] Building new Docker Image...
docker build -t my-flutter-app .

echo [4/5] Tagging Image as v1...
docker tag my-flutter-app rimla18/my-flutter-app:v1

echo [5/5] Pushing Image to Docker Hub Cloud...
docker push rimla18/my-flutter-app:v1

echo ==========================================
echo   SUCCESS! YOUR APP IS DEPLOYED TO THE CLOUD
echo ==========================================
pause
