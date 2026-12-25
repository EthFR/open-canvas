  ;; Function 11361
  ;; Exports: wh = pencil_path_make_rect
  (func $pencil_path_make_rect (type 5) (param $rect i32) (param $direction i32) (param $startIndex i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    i32.const 8
    call $allocate_or_abort_207
    local.set 4
    local.get 3
    local.get $rect
    v128.load align=4
    v128.store
    local.get 4
    local.get 3
    local.get $direction
    i32.const 255
    i32.and
    local.get $startIndex
    call $fn_653
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
