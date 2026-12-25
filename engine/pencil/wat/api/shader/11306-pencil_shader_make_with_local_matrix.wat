  ;; Function 11306
  ;; Exports: Pi = pencil_shader_make_with_local_matrix
  (func $pencil_shader_make_with_local_matrix (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 2
    i64.const 69784829952
    i64.store offset=48
    local.get 2
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=32
    local.get 2
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=16
    local.get 2
    i32.const 16
    i32.add
    local.tee 3
    local.get 1
    v128.load align=4
    v128.store align=4
    local.get 3
    local.get 1
    i32.load offset=32
    i32.store offset=32
    local.get 3
    local.get 1
    v128.load offset=16 align=4
    v128.store offset=16 align=4
    local.get 3
    i32.const 128
    i32.store offset=36
    local.get 2
    i32.const 12
    i32.add
    local.get 0
    local.get 3
    call $fn_701
    local.get 2
    i32.load offset=12
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)
