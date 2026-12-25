  ;; Function 11417
  ;; Exports: Ug = pencil_path_builder_add_rect
  (func $pencil_path_builder_add_rect (type 6) (param $builder i32) (param $rect i32) (param $counterClockwise i32) (param $startIndex i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get $rect
    v128.load align=4
    v128.store
    local.get $builder
    local.get 4
    local.get $counterClockwise
    i32.const 0
    i32.ne
    local.get $startIndex
    call $fn_1045
    drop
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
