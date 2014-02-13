# egregore launching script
# chdh - 2013

cd src
cd bin
cd Pd-0.45-3.win
cd bin
pd.exe -noprefs -r 48000 -noadc -audiobuf 50 -blocksize 128 -send "os windows" ../../../../src/egregore.pd 
