@echo off
echo Restarting Komorebi...
komorebic stop --whkd --bar
timeout /t 2 /nobreak > nul
komorebic start --whkd --bar
komorebic transparency enable
echo Komorebi restarted successfully!