#!/bin/bash
# egregore launching script
# chdh - 2013

DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd $DIR
./src/bin/Pd-0.45-3.app/Contents/Resources/bin/pd -noprefs -r 48000 -noadc -audiobuf 50 -blocksize 128 -send "os osx" -stderr ../../../../../egregore.pd

