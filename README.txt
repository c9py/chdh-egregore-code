Egregore source Version 0.5 19/02/2014

CONTENTS OF THIS FILE
---------------------
 * Introduction
 * Requirements
 * Installation
 * Troubleshooting
 * FAQ
 * Maintainers


INTRODUCTION
------------
This is an adptation of the instrument siftware used by chdh for the performance 
egregore in 2011-2013. 

REQUIREMENTS
------------
 * Hardware : 
   This patch should run on any recent computer with average performance in 2014.
   - CPU : a minimum of 2 core is mandatory. Intel core 2 duo 2GHz is a minimum
   - GPU : Intel HD 4000 works. Most ATI or NVIDIA GPU since 2010 should work as well
 * Software : 
   The software needed depend of your operating system and its version.
   - Linux (32 and 64 bits)
     Pure Data version >= 0.43 and Gem version >= 0.93.3 have to be installed on 
     your computer. 
   - OSX (from 10.5 to 10.9)
     Nothing have to be installed.
   - Windows XP / Vista / seven / 8 
     Nothing have to be installed.

INSTALLATION & LAUNCH
---------------------
 * OSX : Drag the egregore_source.app in your Application folder and click on it.
 * Linux : Uncompress the egregore_source.tar.gz, move the directory where you want
   on your computer and double-click on egregore.sh
 * Windows : Uncompress the egregore_source.zip, move the directory where you want
   on your computer and double-click on egregore.bat



CONTACT
-------
Visit the chdh website to have news and infos
  http://www.chdh.net



------ Usage --------------------------------------------------
-- OSX --
install:
Copy the directory where you want on your computer.

run:
Right-click on the "egregore_osx.sh" file. CHoose "Open file with..." and then choose "Utilities/Terminal" 
Ca doit changer

-- linux --
install:
you need at least (pd 0.43+ and gem 0.93.3),  (attention probleme avec la 12.04 : gem est en version 0.92.3)
--> sudo apt-get install puredata gem
--> for troubleshooting, see http://puredata.info/downloads/pd-extended

run:
double-click on "egregore_linux.sh" and choose "Open in Terminal"

-- windows --
install:
- Copy the directory where you want in your computer

run:
- double-click "egregore_windows.bat"

------------------ Using the patch ----------------------------------------
somes setting can be edited in the "config" section.
This section allow the control of the rendering windows size and position

In case of probleme, you can remove the src/config.txt file to use default parametters

You can play with the instrument using the fader in the main interface. 

------------------ confict with existing pure data instalation ------------
there should be no conflict with existing pd instalation :
Startup script should start pd with it's own preference, and did not overwrite preferences. 

------------------ sources ------------------------------------------------
data/
 this directory contend data controling the instrument.
 This data will be generated in live by chdh

src/
 src/abs : usefull pure data abstraction
 src/bin : osX and windows pure data binary
 src/etc : application icone file and various files
 src/instruments : instruments used for the performance (pure data patch)
 src/lib : various library (src + binary) used by the patch
 src/config.txt : computer specific configuration text file
 src/egregore.pd : main patch 

------------------ technical explanation ----------------------------------
The main part of the patch is composed of various parts :
 the instruments : algorythmes that create movement of 377 particules
 a summing bus that sums position generatd by all instruments (or allow manipulation of this data)
 a server that deals with the control parametters of the instrument
 an interface that send data to the server
 various logic to receive data from the internet
 a patch that display the particules displacements


Due to some small instabilities, a small part of the patch have been isolated. The startup script start this part in -nogui mode and and restarted it if it close.

------------------ License ------------------------------------------------
GNU GENERAL PUBLIC LICENSE Version 3
See License.txt for more details.

