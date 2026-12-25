#!/bin/bash
set -x
cd /work/skia/out/$1; L="$2"; N=$3
A=$(ls *.a | grep -v -e jpeg12 -e jpeg16 -e sse41 -e skunicode)
echo 'int main(){return 0;}' > /tmp/m.cpp
em++ $L --profiling-funcs /tmp/m.cpp -Wl,--whole-archive $A libskunicode_core.a -Wl,--no-whole-archive libskunicode_icu.a libjpeg12.a libjpeg16.a -Wl,--allow-multiple-definition @/b/roots.rsp -sALLOW_MEMORY_GROWTH -sMAX_WEBGL_VERSION=2 -sFILESYSTEM=0 -sERROR_ON_UNDEFINED_SYMBOLS=0 -o /b/$N.js 2>&1 | tail -15
ls -l /b/$N.wasm
/emsdk/upstream/bin/llvm-objdump -h /b/$N.wasm | head -20
