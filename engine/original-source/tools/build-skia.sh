#!/bin/bash
set -ex
OUT=${1:-O3}; EXTRA=$(printf '"%s",' $2)
apt-get update -qq && apt-get install -y -qq ninja-build python3 git curl >/dev/null
cd /work
if [ ! -d skia/.git ]; then git clone -q --filter=blob:none --no-checkout https://github.com/google/skia.git skia; fi
cd skia
[ -f DEPS ] || git checkout -q 168ddb88c5
git log -1 --format=%H
[ -f .synced ] || { GIT_SYNC_DEPS_SKIP_EMSDK=1 python3 tools/git-sync-deps >/work/sync.log 2>&1 || tail -20 /work/sync.log; python3 bin/fetch-gn; touch .synced; }
bin/gn gen out/$OUT --args="is_debug=false is_official_build=true is_component_build=false is_trivial_abi=true is_canvaskit=true werror=false target_cpu=\"wasm\" skia_emsdk_dir=\"/emsdk\" extra_cflags=[$EXTRA] skia_use_angle=false skia_use_dng_sdk=false skia_use_dawn=false skia_use_webgl=true skia_use_expat=false skia_use_fontconfig=false skia_use_freetype=true skia_use_libjpeg_turbo_decode=true skia_use_libjpeg_turbo_encode=true skia_use_libpng_decode=true skia_use_libpng_encode=true skia_use_libwebp_decode=true skia_use_libwebp_encode=true skia_use_lua=false skia_use_piex=false skia_use_system_freetype2=false skia_use_system_libjpeg_turbo=false skia_use_system_libpng=false skia_use_system_libwebp=false skia_use_system_zlib=false skia_use_vulkan=false skia_use_wuffs=true skia_use_zlib=true skia_enable_ganesh=true skia_enable_graphite=false skia_enable_skottie=false skia_use_icu=true skia_use_client_icu=false skia_use_libgrapheme=false skia_use_icu4x=false skia_use_system_icu=false skia_use_harfbuzz=true skia_use_system_harfbuzz=false skia_enable_fontmgr_custom_directory=false skia_enable_fontmgr_custom_embedded=true skia_enable_fontmgr_custom_empty=true skia_use_freetype_woff2=true skia_enable_skshaper=true skia_enable_skparagraph=true skia_enable_pdf=true"
ninja -k 0 -C out/$OUT skia modules/skparagraph modules/skshaper modules/skunicode 2>&1 | tail -40
ls -l out/$OUT/*.a
