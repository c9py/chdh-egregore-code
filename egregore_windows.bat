cd src
cd pd
cd bin
pd.exe -noprefs -r 48000 -noadc -audiobuf 50 -blocksize 128 -send "os windows" ../../../src/egregore.pd 
