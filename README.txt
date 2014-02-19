EGREGORE SOURCE 
---------------
 * authors: chdh
 * web site: http://www.chdh.net
 * source code: http://sourceforge.net/p/chdh-egregore/code
 * date: 2014-02-20
 * version: 0.5 Beta1

CONTENTS OF THIS FILE
---------------------
 * Introduction
 * General Usage
 * Requirements
 * Installation
 * Troubleshooting
 * License

INTRODUCTION
------------
This is an adaptation of the software used by chdh for the performance 
egregore in 2011-2013. It is based on five different audiovisual instruments
that you can directly control. They will also be played by chdh live on the
19 February 2014

GENERAL USAGE
-------------
The egregore instrument is divided in five different behaviors, click on
the on/off button to activate them separatly and move the faders to change 
the state.

You can adjust the video settings by clicking on the [config] button. This 
section allows the control of the rendering window size and position. Use 
negative or big positive offset values to move the window on another screen.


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

FILE MANIFEST
-------------
 * data/ : This directory contend data controlling the instrument.
  This data will be generated in live by chdh
 * src/
   - abs/ : useful pure data abstraction
   - bin/ : osX and windows pure data binary
   - etc/ : application icon file and various files
   - instruments/ : instruments used for the performance (pure data patch)
   - lib/ : various library (src + binary) used by the patch
   - config.txt : computer specific configuration text file
   - egregore.pd : main patch 

CONTACT
-------
Visit the chdh website to have news and infos
  http://www.chdh.net

or contact us directly by mail
  info@chdh.net

TROUBLESHOOTING
--------------
 * Conflict with existing Pure Data installations : There should be no conflict 
  with existing pd instalation. Startup script should start pd with it's own 
  preference file, and do not overwrite preferences. 
 * If you have problem with your video settings and can't launch the application
  anymore, you can delete the config.txt file in the src folder. A new one with 
  basic value will be generated. 

LICENSE
-------
GNU GENERAL PUBLIC LICENSE Version 3
See License.txt for more details.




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


------------------ sources ------------------------------------------------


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

