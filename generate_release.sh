#!/bin/bash

VERSION='0.5'

echo "///////////////// DELETE old releases"

cd ..
sudo rm -rf chdh-egregore-release/chdh-egregore-all
sudo rm -rf chdh-egregore-release/chdh-egregore-windows
sudo rm -rf chdh-egregore-release/chdh-egregore-linux
sudo rm -rf chdh-egregore-release/egregore_source.app
sudo rm -f chdh-egregore-release/chdh-egregore-all.zip
sudo rm -f chdh-egregore-release/chdh-egregore-windows.zip
sudo rm -f chdh-egregore-release/chdh-egregore-linux.tar.gz
sudo rm -rf chdh-egregore-release/egregore_source_"$VERSION"*


echo "///////////////// COPY all in chdh-egregore-all"
cp -r chdh-egregore chdh-egregore-release/egregore_source_"$VERSION"_all

cd chdh-egregore-release
echo "///////////////// CLEAN in chdh-egregore-all"

sudo rm -rf egregore_source_"$VERSION"_all/.git egregore_source_"$VERSION"_all/.gitignore
sudo rm -f egregore_source_"$VERSION"_all/TODO.txt
sudo rm -f egregore_source_"$VERSION"_all/data/data*.txt
sudo rm -f egregore_source_"$VERSION"_all/src/config.txt
sudo rm -f egregore_source_"$VERSION"_all/log.txt
sudo rm -f egregore_source_"$VERSION"_all/*~
sudo rm -rf egregore_source_"$VERSION"_all/template
sudo rm -f egregore_source_"$VERSION"_all/generate_release.sh
sudo rm -f egregore_source_"$VERSION"_all/.DS_Store
sudo rm -f egregore_source_"$VERSION"_all/*/.DS_Store
sudo rm -f egregore_source_"$VERSION"_all/*/*/.DS_Store
sudo rm -f egregore_source_"$VERSION"_all/*/*/*/.DS_Store
sudo rm -f egregore_source_"$VERSION"_all/*/*/*/*/.DS_Store
sudo rm -f egregore_source_"$VERSION"_all/*/*/*/*/*/.DS_Store
for FILE in egregore_source_"$VERSION"_all/src/presets/preset*.txt
do
 echo "" > $FILE
done

echo "///////////////// ZIP egregore_source_"$VERSION"_all"
zip -rq egregore_source_"$VERSION"_all.zip egregore_source_"$VERSION"_all

# LINUX
echo "///////////////// COPY all egregore_source_"$VERSION"_linux"
cp -r egregore_source_"$VERSION"_all egregore_source_"$VERSION"_linux
sudo rm -f egregore_source_"$VERSION"_linux/egregore_windows.bat
sudo rm -f egregore_source_"$VERSION"_linux/egregore_osx.sh
mv egregore_source_"$VERSION"_linux/egregore_linux.sh egregore_source_"$VERSION"_linux/egregore.sh
sudo rm -rf egregore_source_"$VERSION"_linux/src/bin/*
sudo rm -rf egregore_source_"$VERSION"_linux/src/lib/Gem
sudo rm -f egregore_source_"$VERSION"_linux/src/lib/*/*.pd_darwin 
sudo rm -f egregore_source_"$VERSION"_linux/src/lib/*/*.dll
sudo rm -f egregore_source_"$VERSION"_linux/src/lib/*/*/*.pd_darwin 
sudo rm -f egregore_source_"$VERSION"_linux/src/lib/*/*/*.dll
echo "///////////////// TAR egregore_source_"$VERSION"_linux"
tar -zcvf egregore_source_"$VERSION"_linux.tar.gz egregore_source_"$VERSION"_linux/ > /dev/null

# WINDOWS
echo "///////////////// COPY all in egregore_source_"$VERSION"_windows"
cp -r egregore_source_"$VERSION"_all egregore_source_"$VERSION"_windows
sudo rm -f egregore_source_"$VERSION"_windows/egregore_linux.sh
sudo rm -f egregore_source_"$VERSION"_windows/egregore_osx.sh
mv egregore_source_"$VERSION"_windows/egregore_windows.bat egregore_source_"$VERSION"_windows/egregore.bat
sudo rm -rf egregore_source_"$VERSION"_windows/src/bin/Pd-0.45-3.app
sudo rm -f egregore_source_"$VERSION"_windows/src/lib/*/*.pd_darwin 
sudo rm -f egregore_source_"$VERSION"_windows/src/lib/*/*.l_i386
sudo rm -f egregore_source_"$VERSION"_windows/src/lib/*/*.l_ia64
sudo rm -f egregore_source_"$VERSION"_windows/src/lib/*/*/*.pd_darwin 
sudo rm -f egregore_source_"$VERSION"_windows/src/lib/*/*/*.l_i386
sudo rm -f egregore_source_"$VERSION"_windows/src/lib/*/*/*.l_ia64
echo "///////////////// ZIP egregore_source_"$VERSION"_windows"
zip -rq egregore_source_"$VERSION"_windows.zip egregore_source_"$VERSION"_windows

# OSX
echo "///////////////// COPY all in egregore_source_"$VERSION"_osx"
mkdir egregore_source_"$VERSION"_osx
cp -r ../chdh-egregore/template/egregore_source.app egregore_source_"$VERSION"_osx/egregore_source.app
cp -r egregore_source_"$VERSION"_all/* egregore_source_"$VERSION"_osx/egregore_source.app/Contents/Resources
sudo rm egregore_source_"$VERSION"_osx/egregore_source.app/Contents/Resources/egregore_linux.sh
sudo rm egregore_source_"$VERSION"_osx/egregore_source.app/Contents/Resources/egregore_windows.bat
mv egregore_source_"$VERSION"_osx/egregore_source.app/Contents/Resources/egregore_osx.sh egregore_source_"$VERSION"_osx/egregore_source.app/Contents/Resources/script
sudo rm -rf egregore_source_"$VERSION"_osx/egregore_source.app/Contents/Resources/src/bin/Pd-0.45-3.win
sudo rm egregore_source_"$VERSION"_osx/egregore_source.app/Contents/Resources/src/bin/egregore_windows2.bat
sudo rm egregore_source_"$VERSION"_osx/egregore_source.app/Contents/Resources/src/lib/*/*.dll
sudo rm egregore_source_"$VERSION"_osx/egregore_source.app/Contents/Resources/src/lib/*/*.l_i386
sudo rm egregore_source_"$VERSION"_osx/egregore_source.app/Contents/Resources/src/lib/*/*.l_ia64
sudo rm egregore_source_"$VERSION"_osx/egregore_source.app/Contents/Resources/src/lib/*/*/*.dll
sudo rm egregore_source_"$VERSION"_osx/egregore_source.app/Contents/Resources/src/lib/*/*/*.l_i386
sudo rm egregore_source_"$VERSION"_osx/egregore_source.app/Contents/Resources/src/lib/*/*/*.l_ia64
cp egregore_source_"$VERSION"_all/README.txt egregore_source_"$VERSION"_osx/
echo "///////////////// ZIP egregore_source_osx"
zip -rq egregore_source_"$VERSION"_osx.zip egregore_source_"$VERSION"_osx

