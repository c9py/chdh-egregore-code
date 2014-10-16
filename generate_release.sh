#!/bin/bash

VERSION='0.9'

echo "///////////////// DELETE same release"

cd ..
sudo rm -rf chdh-egregore-release/egregore_source_"$VERSION"*

echo "///////////////// COPY all in egregore_source_"$VERSION"_all"
cp -r chdh-egregore chdh-egregore-release/egregore_source_"$VERSION"_all

cd chdh-egregore-release
echo "///////////////// CLEAN in egregore_source_"$VERSION"_all"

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
tar -zcf egregore_source_"$VERSION"_linux.tar.gz egregore_source_"$VERSION"_linux/ > /dev/null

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
cp egregore_source_"$VERSION"_all/manual.html egregore_source_"$VERSION"_osx/
cp egregore_source_"$VERSION"_all/LICENSE.txt egregore_source_"$VERSION"_osx/
cp -r egregore_source_"$VERSION"_all/doc egregore_source_"$VERSION"_osx/doc

echo "///////////////// ZIP egregore_source_"$VERSION"_osx"
zip -rq egregore_source_"$VERSION"_osx.zip egregore_source_"$VERSION"_osx

# -------------------------------------------------------------------------------------

echo "///////////////// COPY all in egregore_source_"$VERSION"_usb"

mkdir egregore_source_"$VERSION"_usb
mkdir egregore_source_"$VERSION"_usb/A.Egregore_software
cp -r egregore_source_"$VERSION"_linux egregore_source_"$VERSION"_usb/A.Egregore_software/Linux
cp -r egregore_source_"$VERSION"_osx egregore_source_"$VERSION"_usb/A.Egregore_software/OSX
cp -r egregore_source_"$VERSION"_windows egregore_source_"$VERSION"_usb/A.Egregore_software/Windows

rm -rf egregore_source_usb/A.Egregore_software/*/doc
rm -rf egregore_source_usb/A.Egregore_software/*/manual.html
rm -rf egregore_source_usb/A.Egregore_software/*/README.txt
rm -rf egregore_source_usb/A.Egregore_software/*/LICENSE.txt

cp -r egregore_source_"$VERSION"_all/doc egregore_source_"$VERSION"_usb/A.Egregore_software/
cp egregore_source_"$VERSION"_all/manual.html egregore_source_"$VERSION"_usb/A.Egregore_software/

# --

mkdir egregore_source_"$VERSION"_usb/B.Algorithm
cp ../chdh-egregore/template/map.pdf egregore_source_"$VERSION"_usb/B.Algorithm/map.pdf

# --
 
mkdir egregore_source_"$VERSION"_usb/C.Sources
cp -r egregore_source_"$VERSION"_all/* egregore_source_"$VERSION"_usb/C.Sources
rm egregore_source_"$VERSION"_usb/C.Sources/manual.html

# --
 
mkdir egregore_source_"$VERSION"_usb/D.Text
cp ../chdh-egregore/template/open_models_by_atau_tanaka.pdf egregore_source_"$VERSION"_usb/D.Text/Open_models_by_Atau_Tanaka.pdf

# --

cp ../chdh-egregore/template/README.txt egregore_source_"$VERSION"_usb/

zip -rq egregore_source_"$VERSION".zip egregore_source_"$VERSION"_usb
