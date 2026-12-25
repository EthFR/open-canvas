  ;; Function 11416
  ;; Exports: Wg = pencil_path_builder_add_rrect
  (func $pencil_path_builder_add_rrect (type 6) (param $builder i32) (param $roundedRect i32) (param $counterClockwise i32) (param $startIndex i32)
    (local i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get $roundedRect
    v128.load offset=16 align=4
    v128.store offset=80
    local.get 4
    local.get $roundedRect
    v128.load offset=32 align=4
    v128.store offset=96
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=56 align=8
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=40 align=8
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=8
    local.get 4
    i32.const 0
    i32.store offset=72
    local.get 4
    local.get $roundedRect
    v128.load align=4
    v128.store
    local.get 4
    i32.const 24
    i32.add
    local.tee $roundedRect
    local.get 4
    local.get 4
    i32.const 80
    i32.add
    call $fn_982
    local.get $builder
    local.get $roundedRect
    local.get $counterClockwise
    i32.const 0
    i32.ne
    local.get $startIndex
    call $fn_1376
    drop
    local.get 4
    i32.const 112
    i32.add
    global.set 0)
