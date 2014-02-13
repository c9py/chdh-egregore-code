#!/bin/bash
# egregore launching script
# chdh - 2013

function do_loop_download {
	while [ 0 ]; do
		./src/bin/Pd-0.45-3.app/Contents/Resources/bin/pd -noprefs -noadc -nodac -nogui -stderr ../../../../../live/param_down_sub.pd
		echo "////////////////////////////// CRASH"
		echo date
	done
}

DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd $DIR

# launch download patch
do_loop_download &
pid_loop=$!

# launch egregore
./src/bin/Pd-0.45-3.app/Contents/Resources/bin/pd -noprefs -r 48000 -noadc -audiobuf 50 -blocksize 128 -send "os osx" -stderr ../../../../../egregore.pd

# finish
kill $pid_loop
pid_pd=`ps ax | grep live/param_down_sub | grep -v grep | awk '{print $1}'`
kill $pid_pd

exit 0