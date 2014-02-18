# egregore launching script
# chdh - 2013
# 

cd src
cd bin

start egregore_windows2.bat

cd Pd-0.45-3.win
cd bin

pd.exe -noprefs -r 48000 -noadc -audiobuf 50 -blocksize 128 -send "os windows" ../../../../src/egregore.pd 


taskkill /t /F /im pd.exe
taskkill /t /F /im cmd.exe

