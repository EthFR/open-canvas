  ;; Function 11358
  ;; Exports: Ch = pencil_path_make_transformed
  (func $pencil_path_make_transformed (type 3) (param $path i32) (param $matrix i32) (result i32)
    (local i32 f32 v128)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get $matrix
    f32.load offset=32
    local.set 3
    local.get 2
    local.get $matrix
    v128.load align=4
    v128.store
    local.get $matrix
    v128.load offset=16 align=4
    local.set 4
    local.get 2
    i32.const 128
    i32.store offset=36
    local.get 2
    local.get 3
    f32.store offset=32
    local.get 2
    local.get 4
    v128.store offset=16
    i32.const 8
    call $allocate_or_abort_207
    local.tee $matrix
    local.get $path
    local.get 2
    call $fn_652
    local.get 2
    i32.const 48
    i32.add
    global.set 0
    local.get $matrix)
