#!/bin/bash
# egregore launching script
# chdh - 2013

DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$DIR"

# put cpu to full speed since it reduce audio dropout
# for i in `seq 0 15`; do cpufreq-selector -c $i --governor performance; done

# cat /proc/cpuinfo

    echo "////////////////////////////// START : $(date)" > log.txt
    echo "script version 0.5.1" >> log.txt
    echo "linux : $(uname -r)" >> log.txt
    echo "proc : ">>log.txt
    cat /proc/cpuinfo | grep model | grep name >>log.txt

function do_loop_download { 

  while [ true ]; do
    echo "STARTING param down sub pd">>../log.txt
    $pdbin -noprefs -nogui -noadc -nodac -stderr abs/param_down_sub.pd 2>>../log.txt
    echo ------------------------------------------
    echo --------------- CRASH --------------------
    date
    echo ------------------------------------------
    echo "CRASH : param_down_sub : $(date)">>../log.txt
  done
}

pdbin=null

pdversion=pd_$(which puredata) 
if [ $pdversion != "pd_" ]
then
    pdbin=puredata
fi

pdversion=pd_$(which pd) 
if [ $pdversion != "pd_" ]
then
    pdbin=pd
fi

pdversion=pd_$(which pd-extended) 
if [ $pdversion != "pd_" ]
then
    pdbin=pd-extended
fi

pdversion=pd_$(which pdextended) 
if [ $pdversion != "pd_" ]
then
    pdbin=pdextended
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
echo "using pd binary : $pdbin" >> log.txt
echo "pd version :" >> log.txt 
pd -version 2>> log.txt

cd src

do_loop_download &
pid_loop=$!

# pd -noprefs -nosleep -rt -r 48000 -noadc -audiobuf 50 -blocksize 128 -send "os linux" egregore.pd
echo "STARTING main pd">>../log.txt
$pdbin -noprefs -stderr -lib Gem -r 48000 -noadc -audiobuf 50 -blocksize 128 -send "os linux" egregore.pd 2>>../log.txt

kill $pid_loop
pkill -f abs/param_down_sub.pd

echo "////////////////////////////// STOP: $(date)" >>../log.txt
