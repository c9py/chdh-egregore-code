#!/bin/bash
# generate release
# edit VERSION

VERSION='1.0-RC3'

cd ../chdh-egregore-release

# -------------------------------------------------------------------------------------
# DELETE SAME PREVIOUS RELEASE
echo "///////////////// DELETE same release"
sudo rm -rf egregore_source_"$VERSION"*


# -------------------------------------------------------------------------------------
# COPY SOURCES
echo "///////////////// COPY all in egregore_source_"$VERSION"_all"
cp -r ../chdh-egregore egregore_source_"$VERSION"_all


# -------------------------------------------------------------------------------------
# CLEAN SOURCES
echo "///////////////// CLEAN in egregore_source_"$VERSION"_all"
sudo rm -rf egregore_source_"$VERSION"_all/.git egregore_source_"$VERSION"_all/.gitignore
sudo rm egregore_source_"$VERSION"_all/TODO.txt
sudo rm egregore_source_"$VERSION"_all/duplicate_iso.txt
sudo rm egregore_source_"$VERSION"_all/data/data*.txt
sudo rm egregore_source_"$VERSION"_all/data/null.txt
sudo rm egregore_source_"$VERSION"_all/data/config.txt
echo "custom_size 1920 1080" >> egregore_source_"$VERSION"_all/data/config.txt
echo "custom_offset 100 30" >> egregore_source_"$VERSION"_all/data/config.txt
echo "size 1" >> egregore_source_"$VERSION"_all/data/config.txt
echo "position 0" >> egregore_source_"$VERSION"_all/data/config.txt
echo "fps 0" >> egregore_source_"$VERSION"_all/data/config.txt
echo "fsaa 1" >> egregore_source_"$VERSION"_all/data/config.txt
echo "completed 0" >> egregore_source_"$VERSION"_all/data/config.txt
echo "nb_file 100" >> egregore_source_"$VERSION"_all/data/config.txt
sudo rm -f egregore_source_"$VERSION"_all/log.txt
sudo rm -f egregore_source_"$VERSION"_all/*~
sudo rm -rf egregore_source_"$VERSION"_all/template
sudo rm egregore_source_"$VERSION"_all/generate_release.sh
sudo rm -f egregore_source_"$VERSION"_all/.DS_Store
sudo rm -f egregore_source_"$VERSION"_all/*/.DS_Store
sudo rm -f egregore_source_"$VERSION"_all/*/*/.DS_Store
sudo rm -f egregore_source_"$VERSION"_all/*/*/*/.DS_Store
sudo rm -f egregore_source_"$VERSION"_all/*/*/*/*/.DS_Store
sudo rm -f egregore_source_"$VERSION"_all/*/*/*/*/*/.DS_Store
for FILE in egregore_source_"$VERSION"_all/data/presets/preset*.txt
do
 echo "" > $FILE
done
sudo chmod -R 777 egregore_source_"$VERSION"_all/data
#echo "///////////////// ZIP egregore_source_"$VERSION"_all"
#zip -rq egregore_source_"$VERSION"_all.zip egregore_source_"$VERSION"_all

# -------------------------------------------------------------------------------------
# CREATE TEMPLATE
echo "///////////////// CREATE TEMPLATE in egregore_source_"$VERSION"_template"
mkdir egregore_source_"$VERSION"_template
cp ../chdh-egregore/README.txt egregore_source_"$VERSION"_template/
mkdir egregore_source_"$VERSION"_template/A.Egregore_software
#cp -r egregore_source_"$VERSION"_linux egregore_source_"$VERSION"/A.Egregore_software/Linux
#cp -r egregore_source_"$VERSION"_osx egregore_source_"$VERSION"/A.Egregore_software/OSX
#cp -r egregore_source_"$VERSION"_windows egregore_source_"$VERSION"/A.Egregore_software/Windows

#rm -rf egregore_source_"$VERSION"_template/A.Egregore_software/*/doc
#rm -rf egregore_source_"$VERSION"_template/A.Egregore_software/*/manual.html
#rm -rf egregore_source_"$VERSION"_template/A.Egregore_software/*/README.txt
#rm -rf egregore_source_"$VERSION"_template/A.Egregore_software/*/LICENSE.txt

# --
mkdir egregore_source_"$VERSION"_template/B.Algorithm
cp ../chdh-egregore/template/map.pdf egregore_source_"$VERSION"_template/B.Algorithm/"Algorithm map".pdf
# -- 
mkdir egregore_source_"$VERSION"_template/C.Sources
cp -r egregore_source_"$VERSION"_all/* egregore_source_"$VERSION"_template/C.Sources
# -- 
mkdir egregore_source_"$VERSION"_template/D.Text
cp ../chdh-egregore/template/open_models_by_atau_tanaka.pdf egregore_source_"$VERSION"_template/D.Text/"Open Models by Atau Tanaka".pdf

# --
#cp ../chdh-egregore/template/README.txt egregore_source_"$VERSION"/


# -------------------------------------------------------------------------------------
# CREATE LINUX RELEASE
echo "///////////////// COPY all egregore_source_"$VERSION"_linux"
cp -r egregore_source_"$VERSION"_template egregore_source_"$VERSION"_linux
cp -r egregore_source_"$VERSION"_all/* egregore_source_"$VERSION"_linux/A.Egregore_software/
sudo rm egregore_source_"$VERSION"_linux/A.Egregore_software/LICENSE.txt
sudo rm egregore_source_"$VERSION"_linux/A.Egregore_software/README.txt
sudo rm egregore_source_"$VERSION"_linux/A.Egregore_software/egregore_windows.bat
sudo rm egregore_source_"$VERSION"_linux/A.Egregore_software/egregore_osx.sh
mv egregore_source_"$VERSION"_linux/A.Egregore_software/egregore_linux.sh egregore_source_"$VERSION"_linux/A.Egregore_software/egregore_source.sh
sudo rm -r egregore_source_"$VERSION"_linux/A.Egregore_software/src/bin/*
sudo rm -r egregore_source_"$VERSION"_linux/A.Egregore_software/src/lib/Gem
sudo rm egregore_source_"$VERSION"_linux/A.Egregore_software/src/lib/*/*.pd_darwin 
sudo rm egregore_source_"$VERSION"_linux/A.Egregore_software/src/lib/*/*.dll
sudo rm egregore_source_"$VERSION"_linux/A.Egregore_software/src/lib/*/*/*.pd_darwin 
sudo rm egregore_source_"$VERSION"_linux/A.Egregore_software/src/lib/*/*/*.dll
sudo chmod -R 777 egregore_source_"$VERSION"_linux/A.Egregore_software/data
sudo chmod -R 777 egregore_source_"$VERSION"_linux/C.Sources/src/bin/Pd-*.app
echo "///////////////// TAR egregore_source_"$VERSION"_linux"
tar -zcf egregore_source_"$VERSION"_linux.tar.gz egregore_source_"$VERSION"_linux/ > /dev/null


# -------------------------------------------------------------------------------------
# CREATE WINDOWS RELEASE
echo "///////////////// COPY all in egregore_source_"$VERSION"_windows"
cp -r egregore_source_"$VERSION"_template egregore_source_"$VERSION"_windows
cp -r egregore_source_"$VERSION"_all/* egregore_source_"$VERSION"_windows/A.Egregore_software/
sudo rm egregore_source_"$VERSION"_windows/A.Egregore_software/LICENSE.txt
sudo rm egregore_source_"$VERSION"_windows/A.Egregore_software/README.txt
sudo rm egregore_source_"$VERSION"_windows/A.Egregore_software/egregore_linux.sh
sudo rm egregore_source_"$VERSION"_windows/A.Egregore_software/egregore_osx.sh
mv egregore_source_"$VERSION"_windows/A.Egregore_software/egregore_windows.bat egregore_source_"$VERSION"_windows/A.Egregore_software/egregore_source.bat
sudo rm -rf egregore_source_"$VERSION"_windows/A.Egregore_software/src/bin/Pd-*.app
sudo rm egregore_source_"$VERSION"_windows/A.Egregore_software/src/lib/*/*.pd_darwin 
sudo rm egregore_source_"$VERSION"_windows/A.Egregore_software/src/lib/*/*.l_i386
sudo rm egregore_source_"$VERSION"_windows/A.Egregore_software/src/lib/*/*.l_ia64
sudo rm egregore_source_"$VERSION"_windows/A.Egregore_software/src/lib/*/*/*.pd_darwin 
sudo rm egregore_source_"$VERSION"_windows/A.Egregore_software/src/lib/*/*/*.l_i386
sudo rm egregore_source_"$VERSION"_windows/A.Egregore_software/src/lib/*/*/*.l_ia64
sudo chmod -R 777 egregore_source_"$VERSION"_windows/A.Egregore_software/data
sudo chmod -R 777 egregore_source_"$VERSION"_windows/C.Sources/src/bin/Pd-*.app


echo "///////////////// ZIP egregore_source_"$VERSION"_windows"
zip -rq egregore_source_"$VERSION"_windows.zip egregore_source_"$VERSION"_windows


# -------------------------------------------------------------------------------------
# CREATE OSX RELEASE
echo "///////////////// COPY all in egregore_source_"$VERSION"_osx"
cp -r egregore_source_"$VERSION"_template egregore_source_"$VERSION"_osx
#mkdir egregore_source_"$VERSION"_osx
cp -r ../chdh-egregore/template/egregore_source.app egregore_source_"$VERSION"_osx/A.Egregore_software/egregore_source.app
cp -r egregore_source_"$VERSION"_all/* egregore_source_"$VERSION"_osx/A.Egregore_software/egregore_source.app/Contents/Resources
sudo rm egregore_source_"$VERSION"_osx/A.Egregore_software/egregore_source.app/Contents/Resources/egregore_linux.sh
sudo rm egregore_source_"$VERSION"_osx/A.Egregore_software/egregore_source.app/Contents/Resources/egregore_windows.bat
mv egregore_source_"$VERSION"_osx/A.Egregore_software/egregore_source.app/Contents/Resources/egregore_osx.sh egregore_source_"$VERSION"_osx/A.Egregore_software/egregore_source.app/Contents/Resources/script
sudo rm -rf egregore_source_"$VERSION"_osx/A.Egregore_software/egregore_source.app/Contents/Resources/src/bin/Pd-*.win
sudo rm egregore_source_"$VERSION"_osx/A.Egregore_software/egregore_source.app/Contents/Resources/src/bin/egregore_windows2.bat
sudo rm egregore_source_"$VERSION"_osx/A.Egregore_software/egregore_source.app/Contents/Resources/src/lib/*/*.dll
sudo rm egregore_source_"$VERSION"_osx/A.Egregore_software/egregore_source.app/Contents/Resources/src/lib/*/*.l_i386
sudo rm egregore_source_"$VERSION"_osx/A.Egregore_software/egregore_source.app/Contents/Resources/src/lib/*/*.l_ia64
sudo rm egregore_source_"$VERSION"_osx/A.Egregore_software/egregore_source.app/Contents/Resources/src/lib/*/*/*.dll
sudo rm egregore_source_"$VERSION"_osx/A.Egregore_software/egregore_source.app/Contents/Resources/src/lib/*/*/*.l_i386
sudo rm egregore_source_"$VERSION"_osx/A.Egregore_software/egregore_source.app/Contents/Resources/src/lib/*/*/*.l_ia64
sudo chmod -R 777 egregore_source_"$VERSION"_osx/A.Egregore_software/egregore_source.app/Contents/Resources/data
cp egregore_source_"$VERSION"_all/manual.html egregore_source_"$VERSION"_osx/A.Egregore_software
sed 's/src\/doc/egregore_source.app\/Contents\/Resources\/src\/doc/' egregore_source_"$VERSION"_osx/A.Egregore_software/manual.html > egregore_source_"$VERSION"_osx/A.Egregore_software/test.html
rm egregore_source_"$VERSION"_osx/A.Egregore_software/manual.html
mv egregore_source_"$VERSION"_osx/A.Egregore_software/test.html egregore_source_"$VERSION"_osx/A.Egregore_software/manual.html
#cp egregore_source_"$VERSION"_all/LICENSE.txt egregore_source_"$VERSION"_osx/
#cp -r egregore_source_"$VERSION"_all/doc egregore_source_"$VERSION"_osx/doc

echo "///////////////// ZIP egregore_source_"$VERSION"_osx"
zip -rq egregore_source_"$VERSION"_osx.zip egregore_source_"$VERSION"_osx

# -------------------------------------------------------------------------------------

