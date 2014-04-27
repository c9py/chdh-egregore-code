#!/bin/bash
# egregore launching script
# chdh - 2013


# change to debug=1 to have more informations on pd log
debug=0

function do_loop_download {
	while [ 0 ]; do
        echo "STARTING param down sub pd">>../log.txt
		./src/bin/Pd-0.45-3.app/Contents/Resources/bin/pd -noprefs -noadc -nodac -nogui -send "debug "$debug"" -open "../../../../../abs/param_down_sub.pd" 2>> ../log.txt
		echo "////////////////////////////// CRASH"
		echo $(date)
        echo "CRASH : param_down_sub : $(date)">>../log.txt
	done
}

DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd $DIR

echo "////////////////////////////// START : $(date)" >> ../log.txt
echo "osx : $(uname -a)" >> ../log.txt
echo "HARDWARE" >> ../log.txt
echo "$(sysctl hw)" >> ../log.txt
# echo "osX : $(uname -r)" >> log.txt
# echo "pross : ">>log.txt
# cat /proc/cpuinfo | grep model | grep name >>log.txt


# launch download patch
do_loop_download &
pid_loop=$!

# launch egregore
echo "STARTING main pd">>../log.txt
./src/bin/Pd-0.45-3.app/Contents/Resources/bin/pd -noprefs -r 48000 -noadc -audiobuf 50 -blocksize 128 -midiindev 1 -send "debug "$debug"" -send "os osx" -open "../../../../../egregore.pd" 2>> ../log.txt

# finish
kill $pid_loop
pid_pd=`ps ax | grep abs/param_down_sub | grep -v grep | awk '{print $1}'`
kill $pid_pd
killall egregore_source

echo "////////////////////////////// STOP: $(date)" >>../log.txt

exit 0
