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


echo "///////////////// COPY all in chdh-egregore-all"
cp -r chdh-egregore chdh-egregore-release/chdh-egregore-all

cd chdh-egregore-release
echo "///////////////// CLEAN all in chdh-egregore-all"

sudo rm -rf chdh-egregore-all/.git chdh-egregore-all/.gitignore
sudo rm chdh-egregore-all/TODO.txt
sudo rm chdh-egregore-all/data/data*.txt
sudo rm chdh-egregore-all/src/config.txt
sudo rm -f chdh-egregore-all/*~
sudo rm -rf chdh-egregore-all/template
sudo rm chdh-egregore-all/generate_release.sh
sudo rm chdh-egregore-all/.DS_Store
sudo rm chdh-egregore-all/*/.DS_Store
sudo rm chdh-egregore-all/*/.DS_Store
sudo rm chdh-egregore-all/*/*/.DS_Store
sudo rm chdh-egregore-all/*/*/*/.DS_Store
sudo rm chdh-egregore-all/*/*/*/*/.DS_Store
sudo rm chdh-egregore-all/*/*/*/*/*/.DS_Store


echo "///////////////// ZIP all in chdh-egregore-all"
zip -rq chdh-egregore-all chdh-egregore-all

# LINUX
echo "///////////////// COPY all in chdh-egregore-linux"
cp -r chdh-egregore-all chdh-egregore-linux
sudo rm chdh-egregore-linux/egregore_windows.bat
sudo rm chdh-egregore-linux/egregore_osx.sh
mv chdh-egregore-linux/egregore_linux.sh chdh-egregore-linux/egregore.sh
sudo rm -rf chdh-egregore-linux/src/bin/*
sudo rm -rf chdh-egregore-linux/src/lib/Gem
sudo rm chdh-egregore-linux/src/lib/*/*.pd_darwin 
sudo rm chdh-egregore-linux/src/lib/*/*.dll
sudo rm chdh-egregore-linux/src/lib/*/*/*.pd_darwin 
sudo rm chdh-egregore-linux/src/lib/*/*/*.dll
echo "///////////////// TAR in chdh-egregore-linux"
tar -zcvf chdh-egregore-linux.tar.gz chdh-egregore-linux/ > /dev/null

# WINDOWS
echo "///////////////// COPY all in chdh-egregore-windows"
cp -r chdh-egregore-all chdh-egregore-windows
sudo rm chdh-egregore-windows/egregore_linux.sh
sudo rm chdh-egregore-windows/egregore_osx.sh
mv chdh-egregore-windows/egregore_windows.bat chdh-egregore-windows/egregore.bat
sudo rm -rf chdh-egregore-windows/src/bin/Pd-0.45-3.app
sudo rm chdh-egregore-windows/src/lib/*/*.pd_darwin 
sudo rm chdh-egregore-windows/src/lib/*/*.l_i386
sudo rm chdh-egregore-windows/src/lib/*/*.l_ia64
sudo rm chdh-egregore-windows/src/lib/*/*/*.pd_darwin 
sudo rm chdh-egregore-windows/src/lib/*/*/*.l_i386
sudo rm chdh-egregore-windows/src/lib/*/*/*.l_ia64
echo "///////////////// ZIP in chdh-egregore-windows"
zip -rq chdh-egregore-windows.zip chdh-egregore-windows

# OSX
echo "///////////////// COPY in egregore_source.app"
cp -r ../chdh-egregore/template/egregore_source.app egregore_source.app
cp -r chdh-egregore-all/* egregore_source.app/Contents/Resources
sudo rm egregore_source.app/Contents/Resources/egregore_linux.sh
sudo rm egregore_source.app/Contents/Resources/egregore_windows.bat
mv egregore_source.app/Contents/Resources/egregore_osx.sh egregore_source.app/Contents/Resources/script
sudo rm -rf egregore_source.app/Contents/Resources/src/bin/Pd-0.45-3.win
sudo rm egregore_source.app/Contents/Resources/src/bin/egregore_windows2.bat
sudo rm egregore_source.app/Contents/Resources/src/lib/*/*.dll
sudo rm egregore_source.app/Contents/Resources/src/lib/*/*.l_i386
sudo rm egregore_source.app/Contents/Resources/src/lib/*/*.l_ia64
sudo rm egregore_source.app/Contents/Resources/src/lib/*/*/*.dll
sudo rm egregore_source.app/Contents/Resources/src/lib/*/*/*.l_i386
sudo rm egregore_source.app/Contents/Resources/src/lib/*/*/*.l_ia64

