#!/bin/bash

echo "///////////////// DELETE old releases"

cd ..
sudo rm -rf chdh-egregore-release/chdh-egregore-all
sudo rm -rf chdh-egregore-release/chdh-egregore-windows
sudo rm -rf chdh-egregore-release/chdh-egregore-linux
sudo rm -rf chdh-egregore-release/egregore_source.app
sudo rm -f chdh-egregore-release/chdh-egregore-all.zip
sudo rm -f chdh-egregore-release/chdh-egregore-windows.zip
sudo rm -f chdh-egregore-release/chdh-egregore-linux.tar.gz
sudo rm -rf chdh-egregore-release/egregore_source*


echo "///////////////// COPY all in chdh-egregore-all"
cp -r chdh-egregore chdh-egregore-release/egregore_source_0.5_all

cd chdh-egregore-release
echo "///////////////// CLEAN in chdh-egregore-all"

sudo rm -rf egregore_source_0.5_all/.git egregore_source_0.5_all/.gitignore
sudo rm -f egregore_source_0.5_all/TODO.txt
sudo rm -f egregore_source_0.5_all/data/data*.txt
sudo rm -f egregore_source_0.5_all/src/config.txt
sudo rm -f egregore_source_0.5_all/log.txt
sudo rm -f egregore_source_0.5_all/*~
sudo rm -rf egregore_source_0.5_all/template
sudo rm -f egregore_source_0.5_all/generate_release.sh
sudo rm -f egregore_source_0.5_all/.DS_Store
sudo rm -f egregore_source_0.5_all/*/.DS_Store
sudo rm -f egregore_source_0.5_all/*/*/.DS_Store
sudo rm -f egregore_source_0.5_all/*/*/*/.DS_Store
sudo rm -f egregore_source_0.5_all/*/*/*/*/.DS_Store
sudo rm -f egregore_source_0.5_all/*/*/*/*/*/.DS_Store


echo "///////////////// ZIP egregore_source_0.5_all"
zip -rq egregore_source_0.5_all.zip egregore_source_0.5_all

# LINUX
echo "///////////////// COPY all egregore_source_0.5_linux"
cp -r egregore_source_0.5_all egregore_source_0.5_linux
sudo rm -f egregore_source_0.5_linux/egregore_windows.bat
sudo rm -f egregore_source_0.5_linux/egregore_osx.sh
mv egregore_source_0.5_linux/egregore_linux.sh egregore_source_0.5_linux/egregore.sh
sudo rm -rf egregore_source_0.5_linux/src/bin/*
sudo rm -rf egregore_source_0.5_linux/src/lib/Gem
sudo rm -f egregore_source_0.5_linux/src/lib/*/*.pd_darwin 
sudo rm -f egregore_source_0.5_linux/src/lib/*/*.dll
sudo rm -f egregore_source_0.5_linux/src/lib/*/*/*.pd_darwin 
sudo rm -f egregore_source_0.5_linux/src/lib/*/*/*.dll
echo "///////////////// TAR egregore_source_0.5_linux"
tar -zcvf egregore_source_0.5_linux.tar.gz egregore_source_0.5_linux/ > /dev/null

# WINDOWS
echo "///////////////// COPY all in egregore_source_0.5_windows"
cp -r egregore_source_0.5_all egregore_source_0.5_windows
sudo rm -f egregore_source_0.5_windows/egregore_linux.sh
sudo rm -f egregore_source_0.5_windows/egregore_osx.sh
mv egregore_source_0.5_windows/egregore_windows.bat egregore_source_0.5_windows/egregore.bat
sudo rm -rf egregore_source_0.5_windows/src/bin/Pd-0.45-3.app
sudo rm -f egregore_source_0.5_windows/src/lib/*/*.pd_darwin 
sudo rm -f egregore_source_0.5_windows/src/lib/*/*.l_i386
sudo rm -f egregore_source_0.5_windows/src/lib/*/*.l_ia64
sudo rm -f egregore_source_0.5_windows/src/lib/*/*/*.pd_darwin 
sudo rm -f egregore_source_0.5_windows/src/lib/*/*/*.l_i386
sudo rm -f egregore_source_0.5_windows/src/lib/*/*/*.l_ia64
echo "///////////////// ZIP egregore_source_0.5_windows"
zip -rq egregore_source_0.5_windows.zip egregore_source_0.5_windows

# OSX
echo "///////////////// COPY all in egregore_source_0.5_osx"
mkdir egregore_source_0.5_osx
cp -r ../chdh-egregore/template/egregore_source.app egregore_source_0.5_osx/egregore_source.app
cp -r egregore_source_0.5_all/* egregore_source_0.5_osx/egregore_source.app/Contents/Resources
sudo rm egregore_source_0.5_osx/egregore_source.app/Contents/Resources/egregore_linux.sh
sudo rm egregore_source_0.5_osx/egregore_source.app/Contents/Resources/egregore_windows.bat
mv egregore_source_0.5_osx/egregore_source.app/Contents/Resources/egregore_osx.sh egregore_source_0.5_osx/egregore_source.app/Contents/Resources/script
sudo rm -rf egregore_source_0.5_osx/egregore_source.app/Contents/Resources/src/bin/Pd-0.45-3.win
sudo rm egregore_source_0.5_osx/egregore_source.app/Contents/Resources/src/bin/egregore_windows2.bat
sudo rm egregore_source_0.5_osx/egregore_source.app/Contents/Resources/src/lib/*/*.dll
sudo rm egregore_source_0.5_osx/egregore_source.app/Contents/Resources/src/lib/*/*.l_i386
sudo rm egregore_source_0.5_osx/egregore_source.app/Contents/Resources/src/lib/*/*.l_ia64
sudo rm egregore_source_0.5_osx/egregore_source.app/Contents/Resources/src/lib/*/*/*.dll
sudo rm egregore_source_0.5_osx/egregore_source.app/Contents/Resources/src/lib/*/*/*.l_i386
sudo rm egregore_source_0.5_osx/egregore_source.app/Contents/Resources/src/lib/*/*/*.l_ia64
cp egregore_source_0.5_all/README.txt egregore_source_0.5_osx/
echo "///////////////// ZIP egregore_source_osx"
zip -rq egregore_source_0.5_osx.zip egregore_source_0.5_osx

