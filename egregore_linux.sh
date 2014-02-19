#!/bin/bash
# egregore launching script
# chdh - 2013


# put cpu to full speed since it reduce audio dropout
# for i in `seq 0 15`; do cpufreq-selector -c $i --governor performance; done

# cat /proc/cpuinfo

function do_loop_download { 

  while [ true ]; do
    $pdbin -nogui -stderr live/param_down_sub.pd
    echo ------------------------------------------
    echo --------------- CRASH --------------------
    date
    echo ------------------------------------------
  done
}

DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd $DIR

pdbin=null

pdversion=pd_$(which puredata) 
if [ $pdversion != "pd_" ]
then
    pdbin=puredata
fi

pdversion=pd_$(which pdextended) 
if [ $pdversion != "pd_" ]
then
    pdbin=pdextended
fi

pdversion=pd_$(which pd) 
if [ $pdversion != "pd_" ]
then
    pdbin=pd
fi

if [ $pdbin = "null" ]
then
    echo "No version of pure data was found"
    echo "Please install a version (> 0.43)"
    echo "See instructions online :"
    echo "http://puredata.info/downloads/pd-extended"
    exit 0
fi

echo using pd binary : $pdbin

cd src

do_loop_download &
pid_loop=$!

# pd -noprefs -nosleep -rt -r 48000 -noadc -audiobuf 50 -blocksize 128 -send "os linux" egregore.pd
$pdbin -noprefs -stderr -lib Gem -r 48000 -noadc -audiobuf 50 -blocksize 128 -send "os linux" egregore.pd

kill $pid_loop
pkill -f live/param_down_sub.pd


