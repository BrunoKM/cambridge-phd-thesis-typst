= How to install LaTeX 

#heading(level: 2, numbering: none, outlined: false)[Windows OS]

#heading(level: 3, numbering: none, outlined: false)[TeXLive package - full version]
#enum(
[Download the TeXLive ISO (2.2GB) from\ 
#link("https://www.tug.org/texlive/")],
[Download WinCDEmu (if you don't have a virtual drive) from \ 
#link("http://wincdemu.sysprogs.org/download/")],
[To install Windows CD Emulator follow the instructions at\ 
#link("http://wincdemu.sysprogs.org/tutorials/install/")],
[Right click the iso and mount it using the WinCDEmu as shown in \ 
#link("http://wincdemu.sysprogs.org/tutorials/mount/")],
[Open your virtual drive and run setup.pl],
)

or

#heading(level: 3, numbering: none, outlined: false)[Basic MikTeX - TeX~ distribution]
#enum(
[Download Basic-MiKTeX (32bit or 64bit) from\ 
#link("http://miktex.org/download")],
[Run the installer],
[To add a new package go to Start → All Programs → MikTex → Maintenance (Admin) and choose Package Manager],
[Select or search for packages to install],
)

#heading(level: 3, numbering: none, outlined: false)[TexStudio - TeX~ editor]
#enum(
[Download TexStudio from\ 
#link("http://texstudio.sourceforge.net/#downloads")],
[Run the installer],
)

#heading(level: 2, numbering: none, outlined: false)[Mac OS X]
#heading(level: 3, numbering: none, outlined: false)[MacTeX - TeX~ distribution]
#enum(
[Download the file from\ 
#link("https://www.tug.org/mactex/")],
[Extract and double click to run the installer. It does the entire configuration, sit back and relax.],
)

#heading(level: 3, numbering: none, outlined: false)[TexStudio - TeX~ editor]
#enum(
[Download TexStudio from\ 
#link("http://texstudio.sourceforge.net/#downloads")],
[Extract and Start],
)

#heading(level: 2, numbering: none, outlined: false)[Unix/Linux]
#heading(level: 3, numbering: none, outlined: false)[TeXLive - TeX~ distribution]
#heading(level: 4, numbering: none, outlined: false)[Getting the distribution:]
#enum(
[TexLive can be downloaded from\ 
#link("http://www.tug.org/texlive/acquire-netinstall.html").],
[TexLive is provided by most operating system you can use (rpm,apt-get or yum) to get TexLive distributions],
)

#heading(level: 4, numbering: none, outlined: false)[Installation]
#enum(
[Mount the ISO file in the mnt directory
```sh
mount -t iso9660 -o ro,loop,noauto /your/texlive####.iso /mnt
```],
[Install wget on your OS (use rpm, apt-get or yum install)],
[Run the installer script install-tl.
```sh
  cd /your/download/directory
  ./install-tl
```],
[Enter command ‘i' for installation],
[Post-Installation configuration:\ 
#link("http://www.tug.org/texlive/doc/texlive-en/texlive-en.html#x1-320003.4.1")],
[Set the path for the directory of TexLive binaries in your .bashrc file],
)

#heading(level: 4, numbering: none, outlined: false)[For 32bit OS]
For Bourne-compatible shells such as bash, and using Intel x86 GNU/Linux and a default directory setup as an example, the file to edit might be ```sh
edit $~/.bashrc file and add following lines
PATH=/usr/local/texlive/2011/bin/i386-linux:$PATH; 
export PATH 
MANPATH=/usr/local/texlive/2011/texmf/doc/man:$MANPATH;
export MANPATH 
INFOPATH=/usr/local/texlive/2011/texmf/doc/info:$INFOPATH;
export INFOPATH
```
#heading(level: 4, numbering: none, outlined: false)[For 64bit OS]
```sh
edit $~/.bashrc file and add following lines
PATH=/usr/local/texlive/2011/bin/x86_64-linux:$PATH;
export PATH 
MANPATH=/usr/local/texlive/2011/texmf/doc/man:$MANPATH;
export MANPATH 
INFOPATH=/usr/local/texlive/2011/texmf/doc/info:$INFOPATH;
export INFOPATH
```

#heading(level: 4, numbering: none, outlined: false)[Fedora/RedHat/CentOS:]
```sh

sudo yum install texlive 
sudo yum install psutils 
```

#heading(level: 4, numbering: none, outlined: false)[SUSE:]
```sh
sudo zypper install texlive
```

#heading(level: 4, numbering: none, outlined: false)[Debian/Ubuntu:]
```sh

sudo apt-get install texlive texlive-latex-extra 
sudo apt-get install psutils
```
