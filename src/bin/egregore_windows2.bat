REM egregore launching script
REM chdh - 2013
cd Pd-0.45-3.win
cd bin
echo log2 > ../../../../log2.txt

:loop

echo START param_down_sub %date% %time% >> ../../../../log2.txt
pd.exe -noprefs -nogui -noadc -nodac -send "debug 0" -open ../../../../src/abs/param_down_sub.pd 2>> ../../../../log2.txt
echo CRASH param_down_sub %date% %time% >> ../../../../log2.txt

ping -n 2 localhost > nul
GOTO loop
