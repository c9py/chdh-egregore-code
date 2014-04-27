REM egregore launching script
REM chdh - 2013



cd src
cd bin

echo START on windows %date% %time% >> ../../log.txt
start egregore_windows2.bat

cd Pd-0.45-3.win
cd bin
echo START main pd %date% %time% >> ../../../../log.txt

pd.exe -noprefs -r 48000 -noadc -audiobuf 50 -blocksize 128 -midiindev 1 -send "debug 0" -send "os windows" -open ../../../../src/egregore.pd 2>> ../../../../log.txt

echo STOP %date% %time% >> ../../../../log.txt


taskkill /t /F /im pd.exe
taskkill /t /F /im cmd.exe
