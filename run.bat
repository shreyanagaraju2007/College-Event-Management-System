@echo off
rem Compile and run on Windows (run this from the project folder)
if not exist out mkdir out
dir /s /b src\*.java > sources.txt
javac -encoding UTF-8 -d out @sources.txt || (pause & exit /b 1)
del sources.txt
java -cp "out;lib/*" com.college.events.Main
pause
