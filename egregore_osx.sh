#!/bin/bash
# egregore launching script
# chdh - 2013

DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd $DIR
./src/bin/Pd-0.45-3.app/Contents/Resources/bin/pd -noprefs -lib ../../../../../lib/Gem/Gem -r 48000 -noadc -audiobuf 50 -blocksize 128 -send "os osx" ../../../../../egregore.pd

