  ;; Function 11364
  ;; Exports: Ah = pencil_path_make_line
  (func $pencil_path_make_line (type 152) (param $x0 f32) (param $y0 f32) (param $x1 f32) (param $y1 f32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    i32.const 8
    call $allocate_or_abort_207
    local.set 5
    local.get 4
    i32.const 2
    i32.store offset=28
    local.get 4
    local.get $y1
    f32.store offset=20
    local.get 4
    local.get $x1
    f32.store offset=16
    local.get 4
    local.get $y0
    f32.store offset=12
    local.get 4
    local.get $x0
    f32.store offset=8
    local.get 4
    local.get 4
    i32.const 8
    i32.add
    i32.store offset=24
    local.get 4
    local.get 4
    i64.load offset=24 align=4
    i64.store
    local.get 5
    local.get 4
    i32.const 0
    call $fn_1239
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 5)
