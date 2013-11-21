#!/bin/sh
# put cpu to full speed since it reduce audio dropout
# for i in `seq 0 15`; do cpufreq-selector -c $i --governor performance; done

cat /proc/cpuinfo

cd src
cd ../src
# pd -noprefs -nosleep -rt -r 48000 -noadc -audiobuf 50 -blocksize 128 -send "os linux" egregore.pd
pd -noprefs                -r 48000 -noadc -audiobuf 50 -blocksize 128 -send "os linux" egregore.pd 
