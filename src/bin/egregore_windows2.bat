# egregore launching script
# chdh - 2013
cd Pd-0.45-3.win
cd bin
:loop
pd.exe -nogui -noprefs -nodac -noadc ../../../../src/live/param_down_sub.pd 

ping -n 2 localhost > nul
GOTO loop
