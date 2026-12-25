  ;; Function 11388
  ;; Exports: mh = pencil_path_contains
  (func $pencil_path_contains (type 61) (param $path i32) (param $pointX f32) (param $pointY f32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get $pointY
    f32.store offset=12
    local.get 3
    local.get $pointX
    f32.store offset=8
    local.get 3
    local.get 3
    i64.load offset=8 align=4
    i64.store
    local.get $path
    local.get 3
    call $via_path_contains_3518
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
