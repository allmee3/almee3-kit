@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ==== رفع Almee3Kit إلى GitHub ==== > push-log.txt
if not exist ".git" (
  git init -b main >> push-log.txt 2>&1
  git remote add origin https://github.com/allmee3/almee3-kit.git >> push-log.txt 2>&1
)
git add -A >> push-log.txt 2>&1
git -c user.name="ABDULLAH ALAZMI" -c user.email="almee3@almee3.com" commit -m "Almee3Kit 1.0: colors, developer page (ar/en), share frame" >> push-log.txt 2>&1
git push -u origin main >> push-log.txt 2>&1
echo. >> push-log.txt
git rev-parse HEAD >> push-log.txt 2>&1
echo ==== انتهى ==== >> push-log.txt
del "%~f0"
