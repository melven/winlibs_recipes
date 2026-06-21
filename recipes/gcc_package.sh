export MINGWPREFIX=$(cygpath -m $MINGWPREFIX)
export RELEASE="melven1"
export PACKAGEDESTDIR=..
#export PACKAGEDESTDIR='\\SERVER\Download\Programming\mingw-w64\winlibs.com\staged'
#export PACKAGEDESTDIR='\\SERVER\Download\Programming\mingw-w64\winlibs.com'
export GCC_SPECIFIC_VERSION=
export WITH_GCC=1
export WITH_GCC_OFFLOAD=
export WITH_GCC_TARGET_AVR=
export WITH_GDB=1
export WITH_ASM=0
export WITH_LLVM=
export WITH_CCACHE=1
export WITH_CMAKE=0
export WITH_NINJA=1
export WITH_DOXYGEN=0
export WITH_PEXPORTS=0
export WITH_EXTRA_TOOLS=0
export WITH_WINLIBS_TOOLS=0
export MAKE_ZIP=1
export MAKE_CHECKSUMS=1
export BASENAME=winlibs-$(if [ "0$WITH_GCC" -ne 0 ]; then echo -n "gcc-"; fi)$(if [ "0$WITH_LLVM" -ne 0 ]; then echo -n "llvm-"; fi)mingw-w64$(if [ "0$USE_UCRT" -ne 0 ]; then echo -n "ucrt"; else echo -n "msvcrt"; fi)
#export DEPENDENCIES=gcc,gdb,mingw-w64,binutils,make,pexports,dos2unix
#export DEPENDENCIES=gcc,mingw-w64,binutils,make,pexports,dos2unix$(if [ "0$WITH_GDB" -ne 0 ]; then echo -n ",gdb"; fi)$(if [ "0$WITH_ASM" -ne 0 ]; then echo -n ",yasm,nasm,jwasm"; fi)$(if [ "0$WITH_CCACHE" -ne 0 ]; then echo -n ",ccache"; fi)$(if [ "0$WITH_LLVM" -ne 0 ]; then echo -n ",llvm,lld,clang,compiler-rt,lldb,libunwind,clang-tools-extra"; fi)
#export DEPENDENCIES=gcc,mingw-w64,binutils,make,pexports,dos2unix$(if [ "0$WITH_GDB" -ne 0 ]; then echo -n ",gdb"; fi)$(if [ "0$WITH_ASM" -ne 0 ]; then echo -n ",yasm,nasm,jwasm"; fi)$(if [ "0$WITH_CCACHE" -ne 0 ]; then echo -n ",ccache"; fi)$(if [ "0$WITH_LLVM" -ne 0 ]; then echo -n ",llvm,lld,clang,compiler-rt,lldb,libunwind,clang-tools-extra"; fi)$(if [ "0$WITH_GCC_OFFLOAD" -ne 0 ]; then echo -n ",gcc-offload-nvptx,nvptx-gcc"; fi)
export DEPENDENCIES=$(if [ "0$WITH_GCC" -ne 0 ]; then echo -n "gcc$GCC_SPECIFIC_VERSION,"; fi)mingw-w64,binutils,make,dos2unix$(if [ "0$WITH_GDB" -ne 0 ]; then echo -n ",gdb"; fi)$(if [ "0$WITH_ASM" -ne 0 ]; then echo -n ",yasm,nasm,jwasm"; fi)$(if [ "0$WITH_CCACHE" -ne 0 ]; then echo -n ",ccache"; fi)$(if [ "0$WITH_CMAKE" -ne 0 ]; then echo -n ",cmake"; fi)$(if [ "0$WITH_LLVM" -ne 0 ]; then echo -n ",llvm-project,lldb-mi"; fi)$(if [ "0$WITH_GCC_OFFLOAD" -ne 0 ]; then echo -n ",gcc-offload-nvptx,nvptx-gcc"; fi)$(if [ "0$WITH_NINJA" -ne 0 ]; then echo -n ",ninja"; fi)$(if [ "0$WITH_DOXYGEN" -ne 0 ]; then echo -n ",doxygen"; fi)$(if [ "0$WITH_PEXPORTS" -ne 0 ]; then echo -n ",pexports"; fi)$(if [ "0$WITH_EXTRA_TOOLS" -ne 0 ]; then echo -n ",pedeps,ctags,cppcheck,premake5,ntldd,pkgconf"; fi)$(if [ "0$WITH_WINLIBS_TOOLS" -ne 0 ]; then echo -n ",winlibs-tools"; fi)
export OPTIONALDEPENDENCIES=
export BUILDDEPENDENCIES=pedeps
export OPTIONALBUILDDEPENDENCIES=
wl-wait4deps
PATH=$PATH:/C/Program\ Files/7-Zip SEVENZIP="$(which 7z.exe)"
if [ "0$WITH_GCC" -ne 0 ]; then
 #GCCVER=$(cat $MINGWPREFIX/var/lib/packages/gcc/version)
 GCCVER=$($MINGWPREFIX/share/gcc$GCC_SPECIFIC_VERSION/bin/gcc.exe --version|head -n1|sed -e "s/ ([a-z]*)$//"|sed -e "s/^.*) \([0-9][0-9. ]*\)$/\1/"|sed -e "s/ /-snapshot/")
fi
GCCTHREADS=$($MINGWPREFIX/share/gcc$GCC_SPECIFIC_VERSION/bin/gcc.exe -v 2>&1 | sed -ne "s/^.*--enable-threads=\([^ ]*\)\b.*$/\1/p")
GCCEH=$(echo -e "#include <iostream>\n#if defined(__USING_SJLJ_EXCEPTIONS__)\n#define EH \"sjlj\"\n#elif defined(__SEH__)\n#define EH \"seh\"\n#elif defined(__GCC_HAVE_DWARF2_CFI_ASM)\n#define EH \"dwarf\"\n#else\n#define EH \"unknown\"\n#endif\nint main() {\nstd::cout << EH;\nreturn 0;\n}" | g++ -xc++ -mconsole - -otest_eh.exe && ./test_eh.exe && rm -f test_eh.exe)
#GCCEH=$(echo -e "#include <iostream>\n#if defined(__USING_SJLJ_EXCEPTIONS__)\n#define EH \"sjlj\"\n#elif defined(__SEH__)\n#define EH \"seh\"\n#elif defined(__GCC_HAVE_DWARF2_CFI_ASM)\n#define EH \"dwarf\"\n#else\n#define EH \"unknown\"\n#endif\nint main() {\nstd::cout << EH;\nreturn 0;\n}" | $MINGWPREFIX/share/gcc$GCC_SPECIFIC_VERSION/bin/g++.exe -xc++ -mconsole - -otest_eh.exe && test_eh.exe && rm -f test_eh.exe)
if [ "0$WITH_LLVM" -ne 0 ]; then
 CLANGVER=$($MINGWPREFIX/share/llvm/bin/clang.exe --version|head -n1|sed -e "s/^.* \([0-9][0-9.]*[^ ]*\)\s*$/\1/")
fi
#MINGW64VER=$(cat $MINGWPREFIX/var/lib/packages/mingw-w64/version)
#MINGW64VER=$(sed -ne "s/^#define\s*__MINGW64_VERSION_MAJOR\s*\([0-9]*\)$/\1/p" $MINGWPREFIX/share/mingw-w64/include/_mingw_mac.h)$(sed -ne "s/^#define\s*__MINGW64_VERSION_MINOR\s*\([0-9]*\)$/.\1/p" $MINGWPREFIX/share/mingw-w64/include/_mingw_mac.h)$(sed -ne "s/^#define\s*__MINGW64_VERSION_BUGFIX\s*\([0-9]*\)$/.\1/p" $MINGWPREFIX/share/mingw-w64/include/_mingw_mac.h)
#MINGW64VER=$(echo -e "#include <stdio.h>\nint main() {\nprintf(\"%i.%i.%i\", __MINGW64_VERSION_MAJOR, __MINGW64_VERSION_MINOR, __MINGW64_VERSION_BUGFIX);\nreturn 0;\n}" | $MINGWPREFIX/share/gcc$GCC_SPECIFIC_VERSION/bin/gcc.exe -xc -mconsole -I$MINGWPREFIX/share/mingw-w64/include - -otest_ver.exe && test_ver.exe && rm -f test_ver.exe)
#MINGW64VER=$(echo -e "#include <stdio.h>\nint main() {\nprintf(\"%i.%i.%i\", __MINGW64_VERSION_MAJOR, __MINGW64_VERSION_MINOR, __MINGW64_VERSION_BUGFIX);\nreturn 0;\n}" | gcc -xc -mconsole -I$MINGWPREFIX/share/mingw-w64/include - -otest_ver.exe && test_ver.exe && rm -f test_ver.exe)
MINGW64VER=$(sed -ne "s/^#define __MINGW64_VERSION_MAJOR\s*//p" $MINGWPREFIX/share/mingw-w64/include/_mingw_mac.h).$(sed -ne "s/^#define __MINGW64_VERSION_MINOR\s*//p" $MINGWPREFIX/share/mingw-w64/include/_mingw_mac.h).$(sed -ne "s/^#define __MINGW64_VERSION_BUGFIX\s*//p" $MINGWPREFIX/share/mingw-w64/include/_mingw_mac.h)
ARCH=$(echo $RUNPLATFORM | sed -e "s/-.*$//")
BITS=$(if ( echo $RUNPLATFORM | grep -q "x86_64\|aarch64" ); then echo 64; else echo 32; fi)
ROOTFOLDER=mingw$(if ( echo $RUNPLATFORM | grep -q "aarch64" ); then echo "ARM64"; else echo "$BITS"; fi)
export BASENAME=winlibs-$ARCH$(if [ "0$WITH_GCC" -ne 0 ]; then echo -n "-$GCCTHREADS-$GCCEH"; fi)
export VERSION=$(if [ "0$WITH_GCC" -ne 0 ]; then echo -n "gcc-$GCCVER-"; fi)$(if [ "0$WITH_LLVM" -ne 0 ]; then echo -n "llvm-$CLANGVER-"; fi)mingw-w64$(if [ "0$USE_UCRT" -ne 0 ]; then echo -n "ucrt"; else echo -n "msvcrt"; fi)-$MINGW64VER-r$RELEASE
export INSTALLPREFIX=$PWD/inst_$BASENAME-$VERSION
rm -rf $INSTALLPREFIX &&
mkdir -p $INSTALLPREFIX/$ROOTFOLDER/bin $INSTALLPREFIX/$ROOTFOLDER/lib $INSTALLPREFIX/$ROOTFOLDER/include $INSTALLPREFIX/$ROOTFOLDER/$RUNPLATFORM &&
echo [Generate version information] &&
cat > $INSTALLPREFIX/$ROOTFOLDER/version_info << EOF &&
winlibs personal build version $VERSION

This is the winlibs $(if ( echo $RUNPLATFORM | grep -q "aarch64" ); then echo "ARM64"; else echo "Intel/AMD $BITS-bit"; fi) standalone build of:
EOF
if [ "0$WITH_GCC" -ne 0 ]; then
cat >> $INSTALLPREFIX/$ROOTFOLDER/version_info << EOF
- GCC $GCCVER
EOF
fi &&
if [ "0$WITH_GDB" -ne 0 ]; then
cat >> $INSTALLPREFIX/$ROOTFOLDER/version_info << EOF
- GDB $(PYTHONHOME=$PYDIR PATH=$PYDIR:$PATH $MINGWPREFIX/share/gdb/bin/gdb.exe --version|head -n1|sed -e "s/^.*) \([0-9][0-9. ]*\)$/\1/")
EOF
fi &&
if [ "0$WITH_LLVM" -ne 0 ]; then
cat >> $INSTALLPREFIX/$ROOTFOLDER/version_info << EOF
- LLVM/Clang/LLD/LLDB $($MINGWPREFIX/share/llvm/bin/clang.exe --version|head -n1|sed -e "s/^.* \([0-9][0-9.]*\)\s*$/\1/")
EOF
fi &&
cat >> $INSTALLPREFIX/$ROOTFOLDER/version_info << EOF &&
- MinGW-w64 $MINGW64VER (linked with $(if [ "0$USE_UCRT" -ne 0 ]; then echo -n "ucrt"; else echo -n "msvcrt"; fi))
- GNU Binutils $($MINGWPREFIX/share/binutils/bin/dlltool.exe --version|head -n1|sed -e "s/^.*) \([0-9][0-9. ]*\)$/\1/")
- GNU Make $($MINGWPREFIX/share/make/bin/mingw32-make.exe --version|head -n1|sed -e "s/^.* \([0-9][0-9. ]*\)$/\1/")
- dos2unix $($MINGWPREFIX/bin/dos2unix.exe --version|head -n1|sed -e "s/^dos2unix //; s/ (.*$//")
EOF
if [ "0$WITH_PEXPORTS" -ne 0 ]; then
cat >> $INSTALLPREFIX/$ROOTFOLDER/version_info << EOF
- PExports $($MINGWPREFIX/bin/pexports.exe|head -n1|sed -e "s/^PExports //; s/ *;.*$//")
EOF
fi &&
if [ "0$WITH_ASM" -ne 0 ]; then
cat >> $INSTALLPREFIX/$ROOTFOLDER/version_info << EOF
- Yasm $($MINGWPREFIX/bin/yasm.exe --version|head -n1|sed -e "s/^yasm //")
- NASM $($MINGWPREFIX/bin/nasm.exe --version|head -n1|sed -e "s/^NASM version //; s/ .*$//")
- JWasm $($MINGWPREFIX/bin/jwasm.exe --version|head -n1|sed -e "s/^JWasm v*//; s/,* .*$//")
EOF
fi &&
if [ "0$WITH_CCACHE" -ne 0 ]; then
cat >> $INSTALLPREFIX/$ROOTFOLDER/version_info << EOF
- ccache $($MINGWPREFIX/bin/ccache.exe --version|head -n1|sed -e "s/^ccache \(version \)*//")
EOF
fi &&
if [ "0$WITH_CMAKE" -ne 0 ]; then
cat >> $INSTALLPREFIX/$ROOTFOLDER/version_info << EOF
- CMake $($MINGWPREFIX/bin/cmake.exe --version|head -n1|sed -ne "s/^.* version //p")
EOF
fi &&
if [ "0$WITH_NINJA" -ne 0 ]; then
cat >> $INSTALLPREFIX/$ROOTFOLDER/version_info << EOF
- ninja $($MINGWPREFIX/bin/ninja.exe --version)
EOF
fi &&
if [ "0$WITH_DOXYGEN" -ne 0 ]; then
cat >> $INSTALLPREFIX/$ROOTFOLDER/version_info << EOF
- Doxygen $($MINGWPREFIX/bin/doxygen.exe --version|sed -e "s/ (GIT-NOTFOUND)//")
EOF
fi &&
if [ "0$WITH_EXTRA_TOOLS" -ne 0 ]; then
cat >> $INSTALLPREFIX/$ROOTFOLDER/version_info << EOF
- pedeps $($MINGWPREFIX/bin/copypedeps.exe -h|sed -ne "s/^[Vv]ersion: \([^ ]*\).*$/\1/p")
- Universal Ctags $($MINGWPREFIX/bin/ctags.exe --version|head -n1|sed -e "s/^.*[Cc]tags \([0-9][0-9.]*\).*$/\1/")
- Cppcheck $($MINGWPREFIX/bin/cppcheck.exe --version|head -n1|sed -e "s/^.* \([0-9][0-9.]*\)$/\1/")
- Premake $($MINGWPREFIX/bin/premake5 --version|head -n1|sed -e "s/^.* //")
- ntldd $($MINGWPREFIX/bin/ntldd.exe --version|head -n1|sed -e "s/^.* //")
- pkgconf $($MINGWPREFIX/share/pkgconf/bin/pkgconf.exe --version)
EOF
fi &&
if [ "0$WITH_WINLIBS_TOOLS" -ne 0 ]; then
cat >> $INSTALLPREFIX/$ROOTFOLDER/version_info << EOF
- winlibs-tools $($MINGWPREFIX/share/winlibs/bin/wl-build --version|head -1|sed -ne "s/^.*version \([^ ]*\).*$/\1/p")
EOF
fi &&
cat >> $INSTALLPREFIX/$ROOTFOLDER/version_info << EOF &&

Thread model: $($MINGWPREFIX/share/gcc$GCC_SPECIFIC_VERSION/bin/gcc.exe -v 2>&1 |sed -ne "s/^Thread model: //p")$(if $MINGWPREFIX/share/gcc$GCC_SPECIFIC_VERSION/bin/gcc.exe -v 2>&1 | grep -q "^Thread model: mcf"; then sed -ne "s/^#define\s*_MCF_ABI_VERSION_STRING\s*\"\(.*\)\"\s*$/ (MCF Gthread \1)/p" $MINGWPREFIX/include/mcfgthread/version.h; fi)
Runtime library: $(if [ "0$USE_UCRT" -ne 0 ]; then echo -n "UCRT (Windows 10 or higher, or when [Update for Universal C Runtime](https://support.microsoft.com/en-us/topic/update-for-universal-c-runtime-in-windows-322bf30f-4735-bb94-3949-49f5c49f4732) is installed on older Windows versions, not supported on systems older than Windows 7 SP1 and Windows Server 2008 R2 SP1)"; else echo -n "MSVCRT"; fi)

This build was compiled with $(if ${CC:-gcc} --version|grep -q clang; then echo "LLVM"; else echo "GCC"; fi) $(${CC:-gcc} --version|head -n1|sed -e "s/^clang version //"|sed -e "s/ ([a-z ]*)$//"|sed -e "s/^.*) \([0-9][0-9. ]*\)$/\1/"|sed -e "s/ /-snapshot/") and packaged on $(date +"%Y-%m-%d").

Please check out https://winlibs.com/ for the latest personal build.
EOF
$MINGWPREFIX/bin/unix2dos.exe < $INSTALLPREFIX/$ROOTFOLDER/version_info > $INSTALLPREFIX/$ROOTFOLDER/version_info.txt &&
rm -f $INSTALLPREFIX/$ROOTFOLDER/version_info &&
echo [Create mingwvars.bat] &&
cat > $INSTALLPREFIX/$ROOTFOLDER/mingwvars << EOF &&
@ECHO OFF
ECHO Setting up environment for using MinGW-w64 with GCC from %~dp0
SET PATH=%~dp0bin;%PATH%
SET CC=%~dp0bin/$RUNPLATFORM-gcc.exe
SET CXX=%~dp0bin/$RUNPLATFORM-g++.exe
SET FC=%~dp0bin/$RUNPLATFORM-gfortran.exe
SET F77=%~dp0bin/$RUNPLATFORM-gfortran.exe
SET LD=%~dp0bin/ld.exe
SET AR=%~dp0bin/$RUNPLATFORM-gcc-ar.exe
SET RANLIB=%~dp0bin/$RUNPLATFORM-gcc-ranlib.exe
SET WINDRES=%~dp0bin/windres.exe
SET RC=%~dp0bin/windres.exe
SET NM=%~dp0bin/$RUNPLATFORM-gcc-nm.exe
SET DLLTOOL=%~dp0bin/dlltool.exe
SET STRIP=%~dp0bin/strip.exe
SET PKG_CONFIG=%~dp0bin/pkgconf.exe
REM SET PKG_CONFIG_PATH=
REM To enable ccache remove REM from the next lines
REM SET CC=%~dp0bin/ccache.exe %CC%
REM SET CXX=%~dp0bin/ccache.exe %CXX%
EOF
$MINGWPREFIX/bin/unix2dos.exe < $INSTALLPREFIX/$ROOTFOLDER/mingwvars > $INSTALLPREFIX/$ROOTFOLDER/mingwvars.bat &&
rm -f $INSTALLPREFIX/$ROOTFOLDER/mingwvars &&
echo [Copying binutils] &&
cp -r -i $MINGWPREFIX/share/binutils/* $INSTALLPREFIX/$ROOTFOLDER/ &&
#cp -r -i $MINGWPREFIX/share/binutils/{include,lib,bin,share,$RUNPLATFORM} $INSTALLPREFIX/$ROOTFOLDER/ &&
#copypedeps -r -n $MINGWPREFIX/share/binutils/bin/*.{dll,exe} $INSTALLPREFIX/$ROOTFOLDER/bin/ &>/dev/null &&
#copypedeps -r -n $MINGWPREFIX/share/binutils/$RUNPLATFORM/bin/*.{dll,exe} $INSTALLPREFIX/$ROOTFOLDER/$RUNPLATFORM/bin/ &>/dev/null &&
# remove binutils libiberty (use libiberty from gcc)
rm -rf $INSTALLPREFIX/$ROOTFOLDER/include/libiberty &&
rm -f $INSTALLPREFIX/$ROOTFOLDER/lib/libiberty.a &&
# fix issue where libdep.dll.a is loaded instead of libdep.dll, see: https://sourceware.org/bugzilla/show_bug.cgi?id=27113
rm -f $INSTALLPREFIX/$ROOTFOLDER/lib/bfd-plugins/*.a &&
rm -f $INSTALLPREFIX/$ROOTFOLDER/share/info/dir &&
# TO DO: ldscripts in $ARCH/lib/ldscripts
echo [Copying make] &&
cp -r -i $MINGWPREFIX/share/make/* $INSTALLPREFIX/$ROOTFOLDER/ &&
#cp -i $MINGWPREFIX/share/make/bin/mingw32-make.exe $INSTALLPREFIX/$ROOTFOLDER/bin/make.exe &&
#copypedeps -r -n $MINGWPREFIX/share/make/bin/*.{dll,exe} $INSTALLPREFIX/$ROOTFOLDER/bin/ &&
rm -f $INSTALLPREFIX/$ROOTFOLDER/share/info/dir &&
echo [Copying dos2unix/unix2dos] &&
copypedeps -r -n $MINGWPREFIX/bin/dos2unix.exe $MINGWPREFIX/bin/unix2dos.exe $MINGWPREFIX/bin/mac2unix.exe $MINGWPREFIX/bin/unix2mac.exe $INSTALLPREFIX/$ROOTFOLDER/bin/ &>/dev/null &&
if [ "0$WITH_PEXPORTS" -ne 0 ]; then
 echo [Copying pexports] &&
 copypedeps -r -n $MINGWPREFIX/bin/pexports.exe $INSTALLPREFIX/$ROOTFOLDER/bin/ &>/dev/null
fi &&
if [ "0$WITH_GDB" -ne 0 ]; then
 echo [Copying gdb] &&
 #cp -r -i $MINGWPREFIX/share/gdb/* $INSTALLPREFIX/$ROOTFOLDER/ &&
 #cp -r -i $MINGWPREFIX/share/gdb/{bin,include} $INSTALLPREFIX/$ROOTFOLDER/ &&
 cp -r -i $MINGWPREFIX/share/gdb/bin $INSTALLPREFIX/$ROOTFOLDER/ &&
 #cp -r -i $MINGWPREFIX/share/gdb/{syscalls,system-gdbinit} $INSTALLPREFIX/$ROOTFOLDER/share/ &&
 mkdir -p $INSTALLPREFIX/$ROOTFOLDER/share/gdb &&
 cp -rf $MINGWPREFIX/share/gdb/share/gdb/* $INSTALLPREFIX/$ROOTFOLDER/share/gdb/
fi &&
echo [Copying mingw-w64] &&
cp -f $MINGWPREFIX/share/mingw-w64/bin/*.{dll,exe} $INSTALLPREFIX/$ROOTFOLDER/bin/ &&
cp -r -i $MINGWPREFIX/share/mingw-w64/{lib,include} $INSTALLPREFIX/$ROOTFOLDER/$RUNPLATFORM/ &&
( cp -rf $MINGWPREFIX/share/mingw-w64/*-w64-mingw32 $INSTALLPREFIX/$ROOTFOLDER/ &> /dev/null || true ) &&
mv -i $INSTALLPREFIX/$ROOTFOLDER/$RUNPLATFORM/lib/libmangle.a $INSTALLPREFIX/$ROOTFOLDER/lib/ &&
mv -i $INSTALLPREFIX/$ROOTFOLDER/$RUNPLATFORM/include/libmangle.h $INSTALLPREFIX/$ROOTFOLDER/include/ &&
if [ "0$WITH_GCC" -ne 0 ]; then
 echo [Copying gcc] &&
 cp -rf $MINGWPREFIX/share/gcc$GCC_SPECIFIC_VERSION/* $INSTALLPREFIX/$ROOTFOLDER/ &&
 rm -f $INSTALLPREFIX/$ROOTFOLDER/share/info/dir &&
 # manually copy libdl library archives
 ####see also: https://github.com/brechtsanders/winlibs_mingw/issues/62
 #cp -u $MINGWPREFIX/lib/libdl.a $MINGWPREFIX/lib/libdl.dll.a $INSTALLPREFIX/$ROOTFOLDER/lib/ &&
 cp -u $MINGWPREFIX/lib/libdl.a $MINGWPREFIX/lib/libdl.dll.a $INSTALLPREFIX/$ROOTFOLDER/$RUNPLATFORM/lib/ &&
 #( cp -u $MINGWPREFIX/share/gcc$GCC_SPECIFIC_VERSION/lib/gcc/$RUNPLATFORM/lib/*.a $INSTALLPREFIX/$ROOTFOLDER/$RUNPLATFORM/lib/ || true ) &&
 ( cp -u $MINGWPREFIX/share/gcc$GCC_SPECIFIC_VERSION/lib/gcc/$RUNPLATFORM/lib/*.a $INSTALLPREFIX/$ROOTFOLDER/$RUNPLATFORM/lib/ &> /dev/null || (
  mkdir -p $INSTALLPREFIX/$ROOTFOLDER/$RUNPLATFORM/$(echo $GCCVER|sed -e "s/-.*$//")
  cp -u $MINGWPREFIX/share/gcc$GCC_SPECIFIC_VERSION/lib/gcc/$RUNPLATFORM/$(echo $GCCVER|sed -e "s/-.*$//")/*.a $INSTALLPREFIX/$ROOTFOLDER/$RUNPLATFORM/$(echo $GCCVER|sed -e "s/-.*$//")/ 
 ) || true ) &&
 # manually copy libmcfgthread library archives
 if [ "$($MINGWPREFIX/share/gcc$GCC_SPECIFIC_VERSION/bin/gcc.exe -v 2>&1|sed -ne "s/^Thread model: //p")" == "mcf" ]; then
  mkdir -p $INSTALLPREFIX/$ROOTFOLDER/$RUNPLATFORM/include/mcfgthread &&
  cp -rf $MINGWPREFIX/include/mcfgthread/* $INSTALLPREFIX/$ROOTFOLDER/$RUNPLATFORM/include/mcfgthread/ &&
  cp -f $MINGWPREFIX/lib/libmcfgthread.a $MINGWPREFIX/lib/libmcfgthread.dll.a $INSTALLPREFIX/$ROOTFOLDER/$RUNPLATFORM/lib/
 fi
fi &&
if [ "0$WITH_ASM" -ne 0 ]; then
 echo [Copying yasm] &&
 cp -i $MINGWPREFIX/bin/vsyasm.exe $MINGWPREFIX/bin/yasm.exe $MINGWPREFIX/bin/ytasm.exe $INSTALLPREFIX/$ROOTFOLDER/bin/ &&
 cp -ri $MINGWPREFIX/lib/libyasm*.a $INSTALLPREFIX/$ROOTFOLDER/lib/ &&
 cp -ri $MINGWPREFIX/include/libyasm* $INSTALLPREFIX/$ROOTFOLDER/include/ &&
 echo [Copying nasm] &&
 cp -i $MINGWPREFIX/bin/nasm.exe $MINGWPREFIX/bin/ndisasm.exe $INSTALLPREFIX/$ROOTFOLDER/bin/ &&
 echo [Copying jwasm] &&
 cp -i $MINGWPREFIX/bin/jwasm.exe $INSTALLPREFIX/$ROOTFOLDER/bin/
fi &&
if [ "0$WITH_CCACHE" -ne 0 ]; then
 echo [Copying ccache] &&
 cp -i $MINGWPREFIX/bin/ccache.exe $INSTALLPREFIX/$ROOTFOLDER/bin/
fi &&
if [ "0$WITH_CMAKE" -ne 0 ]; then
 echo [Copying cmake] &&
 cp -i $MINGWPREFIX/bin/{cmake,cmcldeps,cpack,ctest}.exe $INSTALLPREFIX/$ROOTFOLDER/bin/ &&
 mkdir -p $INSTALLPREFIX/$ROOTFOLDER/share &&
 cp -rf $MINGWPREFIX/share/cmake-$($MINGWPREFIX/bin/cmake.exe --version|head -n1|sed -ne "s/^.* version \([0-9]*\.[0-9]*\).*$/\1/p") $INSTALLPREFIX/$ROOTFOLDER/share/ &&
 cp -f $MINGWPREFIX/bin/curl-ca-bundle.crt $INSTALLPREFIX/$ROOTFOLDER/bin/
fi &&
if [ "0$WITH_LLVM" -ne 0 ]; then
 echo [Copying llvm] &&
 cp -ri $MINGWPREFIX/share/llvm/{bin,libexec,share} $INSTALLPREFIX/$ROOTFOLDER/ &&
 mkdir -p $INSTALLPREFIX/$ROOTFOLDER/lib &&
 cp -ri $(find $MINGWPREFIX/share/llvm/lib/* -prune -type d) $INSTALLPREFIX/$ROOTFOLDER/lib/ &&
 cp -i $MINGWPREFIX/share/llvm/lib/*.dll.a $INSTALLPREFIX/$ROOTFOLDER/lib/
fi &&
if [ "0$WITH_GCC_OFFLOAD" -ne 0 ]; then
 echo [Copying nvptx-tools] &&
 cp -ri $MINGWPREFIX/share/nvptx-gcc/{bin,include,nvptx-none} $INSTALLPREFIX/$ROOTFOLDER/ &&
 cp -rn $MINGWPREFIX/share/nvptx-gcc/{lib,libexec} $INSTALLPREFIX/$ROOTFOLDER/
fi &&
if [ "0$WITH_GCC_TARGET_AVR" -ne 0 ]; then
 echo [Copying files for target AVR] &&
 cp -ri $MINGWPREFIX/share/avr-binutils/{bin,$RUNPLATFORM} $INSTALLPREFIX/$ROOTFOLDER/ &&
 cp -ri $MINGWPREFIX/share/avr-gcc/{bin,include} $INSTALLPREFIX/$ROOTFOLDER/ &&
 cp -rn $MINGWPREFIX/share/avr-gcc/{lib,libexec} $INSTALLPREFIX/$ROOTFOLDER/
fi &&
echo [Copying iconv] &&
cp -i $MINGWPREFIX/bin/iconv.exe $INSTALLPREFIX/$ROOTFOLDER/bin/ &&
echo [Copying dependancies] &&
#PATH=$MINGWPREFIX/share/python/bin:$PATH copypedeps -r -n $INSTALLPREFIX/$ROOTFOLDER/bin/*.dll $INSTALLPREFIX/$ROOTFOLDER/bin/ &>/dev/null &&
#PATH=$MINGWPREFIX/share/python/bin:$PATH copypedeps -r -n $INSTALLPREFIX/$ROOTFOLDER/bin/*.exe $INSTALLPREFIX/$ROOTFOLDER/bin/ &>/dev/null &&
PATH=$PYDIR:$PATH copypedeps -r -n $INSTALLPREFIX/$ROOTFOLDER/bin/ $INSTALLPREFIX/$ROOTFOLDER/bin/ &>/dev/null &&
if [ "0$WITH_GCC" -ne 0 ]; then
 #copypedeps -r -n $INSTALLPREFIX/$ROOTFOLDER/libexec/gcc/$RUNPLATFORM/$(echo $GCCVER|sed -e "s/-.*$//")/*.{dll,exe} $INSTALLPREFIX/$ROOTFOLDER/libexec/gcc/$RUNPLATFORM/$(echo $GCCVER|sed -e "s/-.*$//")/ &>/dev/null
 PATH=$MINGWPREFIX/share/gcc/bin:$MINGWPREFIX/share/binutils/bin:$PATH copypedeps -r -n $INSTALLPREFIX/$ROOTFOLDER/libexec/gcc/$RUNPLATFORM/$(echo $GCCVER|sed -e "s/-.*$//")/*.{dll,exe} $INSTALLPREFIX/$ROOTFOLDER/libexec/gcc/$RUNPLATFORM/$(echo $GCCVER|sed -e "s/-.*$//")/ &>/dev/null
fi &&
#copypedeps -r -n $INSTALLPREFIX/$ROOTFOLDER/$RUNPLATFORM/bin/*.{dll,exe} $INSTALLPREFIX/$ROOTFOLDER/$RUNPLATFORM/bin/ &>/dev/null &&
PATH=$MINGWPREFIX/share/binutils/bin:$PATH copypedeps -r -n $INSTALLPREFIX/$ROOTFOLDER/$RUNPLATFORM/bin/*.{dll,exe} $INSTALLPREFIX/$ROOTFOLDER/$RUNPLATFORM/bin/ &>/dev/null &&
if ls -1 $INSTALLPREFIX/$ROOTFOLDER/python*.dll &>/dev/null; then
 echo [Copying Python components] &&
 #copypedeps -r -n $MINGWPREFIX/share/python/bin/*.{dll,exe} $INSTALLPREFIX/$ROOTFOLDER/bin/ &&
 cp -rf $PYDIR/Lib/ $INSTALLPREFIX/$ROOTFOLDER/bin/ &&
 cp -rf $PYDIR/DLLs/ $INSTALLPREFIX/$ROOTFOLDER/bin/ &&
 find $INSTALLPREFIX -name __pycache__ -exec echo rm -rf {} \; | sh
fi &&
if [ "0$WITH_NINJA" -ne 0 ]; then
 echo [Copying Ninja] &&
 copypedeps -r -n $MINGWPREFIX/bin/ninja.exe $INSTALLPREFIX/$ROOTFOLDER/bin/ &>/dev/null
fi &&
if [ "0$WITH_DOXYGEN" -ne 0 ]; then
 echo [Copying Doxygen] &&
 copypedeps -r -n $MINGWPREFIX/bin/doxygen.exe $INSTALLPREFIX/$ROOTFOLDER/bin/ &>/dev/null
fi &&
if [ "0$WITH_EXTRA_TOOLS" -ne 0 ]; then
 echo [Copying pedeps] &&
 copypedeps -r -n $MINGWPREFIX/bin/{ctags,optscript,readtags}.exe $INSTALLPREFIX/$ROOTFOLDER/bin/ &>/dev/null &&
 #echo [Copying Ctags] &&
 #copypedeps -r -n $MINGWPREFIX/ctags.exe $INSTALLPREFIX/$ROOTFOLDER/bin/ &>/dev/null &&
 echo [Copying Universal Ctags] &&
 copypedeps -r -n $MINGWPREFIX/bin/{copypedeps,listpedeps}.exe $INSTALLPREFIX/$ROOTFOLDER/bin/ &>/dev/null &&
 echo [Copying Cppcheck] &&
 copypedeps -r -n $MINGWPREFIX/bin/cppcheck.exe $INSTALLPREFIX/$ROOTFOLDER/bin/ &>/dev/null &&
 mkdir -p $INSTALLPREFIX/$ROOTFOLDER/share/Cppcheck &&
 cp -rf $MINGWPREFIX/share/Cppcheck/* $INSTALLPREFIX/$ROOTFOLDER/share/Cppcheck/ &&
 echo [Copying Premake] &&
 copypedeps -r -n $MINGWPREFIX/bin/premake5.exe $INSTALLPREFIX/$ROOTFOLDER/bin/ &>/dev/null &&
 echo [Copying ntldd] &&
 copypedeps -r -n $MINGWPREFIX/bin/ntldd.exe $INSTALLPREFIX/$ROOTFOLDER/bin/ &>/dev/null
 echo [Copying pkgconf] &&
 copypedeps -r -n $MINGWPREFIX/share/pkgconf/bin/*.exe $INSTALLPREFIX/$ROOTFOLDER/bin/ &>/dev/null
fi &&
if [ "0$WITH_WINLIBS_TOOLS" -ne 0 ]; then
 echo [Copying winlibs-tools] &&
 copypedeps -r -n $MINGWPREFIX/share/winlibs/bin/*.exe $INSTALLPREFIX/$ROOTFOLDER/bin/ &>/dev/null
fi &&
echo [Creating archives] &&
pushd $INSTALLPREFIX &> /dev/null &&
rm -f $PACKAGEDESTDIR/$BASENAME-$VERSION.7z &&
"$SEVENZIP" a -r -mx9 -t7z -mqs $PACKAGEDESTDIR/$BASENAME-$VERSION.7z $ROOTFOLDER &&
if [ "0$MAKE_CHECKSUMS" -ne 0 ]; then
 sha256sum $PACKAGEDESTDIR/$BASENAME-$VERSION.7z | sed -e 's?^\\??; s? \*?  ?; s? [^ ]*[/\\]? ?' > $PACKAGEDESTDIR/$BASENAME-$VERSION.7z.sha256 &&
 sha512sum $PACKAGEDESTDIR/$BASENAME-$VERSION.7z | sed -e 's?^\\??; s? \*?  ?; s? [^ ]*[/\\]? ?' > $PACKAGEDESTDIR/$BASENAME-$VERSION.7z.sha512
fi &&
if [ "0$MAKE_ZIP" -ne 0 ]; then
 rm -f $PACKAGEDESTDIR/$BASENAME-$VERSION.zip &&
 "$SEVENZIP" a -r -mx9 -tzip $PACKAGEDESTDIR/$BASENAME-$VERSION.zip $ROOTFOLDER &&
 if [ "0$MAKE_CHECKSUMS" -ne 0 ]; then
  sha256sum $PACKAGEDESTDIR/$BASENAME-$VERSION.zip | sed -e 's?^\\??; s? \*?  ?; s? [^ ]*[/\\]? ?' > $PACKAGEDESTDIR/$BASENAME-$VERSION.zip.sha256 &&
  sha512sum $PACKAGEDESTDIR/$BASENAME-$VERSION.zip | sed -e 's?^\\??; s? \*?  ?; s? [^ ]*[/\\]? ?' > $PACKAGEDESTDIR/$BASENAME-$VERSION.zip.sha512
 fi
fi &&
popd &> /dev/null &&
echo [Archives created] &&
echo "Release tag:   $(if [ "0$WITH_GCC" -ne 0 ]; then echo -n "$GCCVER$GCCTHREADS-"; fi)$(if [ "0$WITH_LLVM" -ne 0 ]; then echo -n "$CLANGVER-"; fi)$MINGW64VER-$(if [ "0$USE_UCRT" -ne 0 ]; then echo -n "ucrt"; else echo -n "msvcrt"; fi)-r$RELEASE" &&
echo "Release title: $(if [ "0$WITH_GCC" -ne 0 ]; then echo -n "GCC $GCCVER ($($MINGWPREFIX/share/gcc$GCC_SPECIFIC_VERSION/bin/gcc.exe -v 2>&1 | sed -ne "s/^Thread model: //p" | tr '[:lower:]' '[:upper:]')$(if $MINGWPREFIX/share/gcc$GCC_SPECIFIC_VERSION/bin/gcc.exe -v 2>&1 | grep -q "^Thread model: mcf"; then sed -ne "s/^#define\s*_MCF_ABI_VERSION_STRING\s*\"\(.*\)\"\s*$/ (MCF Gthread \1)/p" $MINGWPREFIX/include/mcfgthread/version.h; fi) threads) + "; fi)$(if [ "0$WITH_LLVM" -ne 0 ]; then echo -n "LLVM $CLANGVER + "; fi)MinGW-w64 $MINGW64VER $(if [ "0$USE_UCRT" -ne 0 ]; then echo -n "UCRT"; else echo -n "MSVCRT"; fi) (release $RELEASE)" &&
echo [$ROOTFOLDER/version_info.txt] &&
cat $INSTALLPREFIX/$ROOTFOLDER/version_info.txt &&
cat << EOF &&

Available downloads:
- Files with extension \`.7z\` and \`.zip\` have the same contents.
  The \`.7z\` files are smaller but require [7-Zip](https://7-zip.org/) or [PeaZip](https://peazip.github.io/) to extract.
  The \`.zip\` files are larger but Windows can extract this file without additional tools.
- The \`i686\` download is the Windows Intel/AMD 32-bit version, which runs natively on and compiles for Windows 32-bit (also runs on Windows 64-bit in 32-bit mode).
  The \`x86_64\` download is the Windows Intel/AMD 64-bit version, which runs natively on and compiles for Windows 64-bit.
- The \`.sha256\` and  \`.sha512\` files are checksum files for validating the download.
EOF
if echo $GCCVER|grep -q snapshot; then
cat << EOF

_WARNING_: this is a snapshot version of $(echo $GCCVER | sed -e "s/-snapshot.*$//") (experimental), not recommended for production use.
EOF
fi &&
rm -rf $INSTALLPREFIX &&
echo [Done]
