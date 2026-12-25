  ;; Function 11277
  ;; Exports: rj = pencil_surface_make_raster
  (func $pencil_surface_make_raster (type 10) (param $width i32) (param $height i32) (param $colorType i32) (param $alphaType i32) (param $colorSpace i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 12
    i32.add
    local.tee 6
    local.get $width
    local.get $height
    local.get $colorType
    local.get $alphaType
    local.get $colorSpace
    call $fn_3668
    local.get 5
    i32.const 8
    i32.add
    local.get 6
    i32.const 0
    call $fn_1031
    local.get 5
    i32.load offset=8
    local.get 6
    call $fn_211
    drop
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
