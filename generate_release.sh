#!/bin/bash

cd ..
rm -rf chdh-egregore-source-all
rm -rf chdh-egregore-source-windows
rm -rf chdh-egregore-source-linux
rm -rf chdh-egregore-source-osx
cp -r chdh-egregore-source chdh-egregore-source-all

cd chdh-egregore-source-all
rm -rf .git .gitignore
rm TODO.txt
rm data/data*.txt
rm src/config.txt
rm -rf src/lib/Gem
cd ..

zip -r chdh-egregore-source-all chdh-egregore-source-all

cp chdh-egregore-source-all chdh-egregore-source-linux
rm chdh-egregore-source-linux/egregore_windows.bat
rm chdh-egregore-source-linux/egregore_osx.sh
mv chdh-egregore-source-linux/egregore_linux.sh egregore.sh
rm chdh-egregore-source-linux/src/bin/*
rm chdh-egregore-source-linux/src/lib/*/*.pd_darwin 
rm chdh-egregore-source-linux/src/lib/*/*.dll
rm chdh-egregore-source-linux/src/lib/*/*/*.pd_darwin 
rm chdh-egregore-source-linux/src/lib/*/*/*.dll
tar -zcvf chdh-egregore-source-linux.tar.gz chdh-egregore-source-linux/

cp chdh-egregore-source-all chdh-egregore-source-windows
rm chdh-egregore-source-windows/egregore_linux.sh
rm chdh-egregore-source-windows/egregore_osx.sh
mv chdh-egregore-source-windows/egregore_windows.bat egregore.bat
rm chdh-egregore-source-linux/src/bin/egregore_windows2.bat
rm -rf chdh-egregore-source-linux/src/bin/Pd-0.45-3.win
rm chdh-egregore-source-linux/src/lib/*/*.pd_darwin 
rm chdh-egregore-source-linux/src/lib/*/*.l_i386
rm chdh-egregore-source-linux/src/lib/*/*.l_ia64
rm chdh-egregore-source-linux/src/lib/*/*/*.pd_darwin 
rm chdh-egregore-source-linux/src/lib/*/*/*.l_i386
rm chdh-egregore-source-linux/src/lib/*/*/*.l_ia64
zip -r chdh-egregore-source-windows.zip chdh-egregore-source-windows

cp chdh-egregore-source-all chdh-egregore-source-osx
rm chdh-egregore-source-windows/egregore_linux.sh
rm chdh-egregore-source-windows/egregore_windows.bat
rm chdh-egregore-source-linux/src/bin/egregore_windows2.bat
rm -rf chdh-egregore-source-linux/src/bin/Pd-0.45-3.win
rm chdh-egregore-source-linux/src/lib/*/*.dll
rm chdh-egregore-source-linux/src/lib/*/*.l_i386
rm chdh-egregore-source-linux/src/lib/*/*.l_ia64
rm chdh-egregore-source-linux/src/lib/*/*/*.dll
rm chdh-egregore-source-linux/src/lib/*/*/*.l_i386
rm chdh-egregore-source-linux/src/lib/*/*/*.l_ia64




