  ;; Function 11421
  ;; Exports: Vg = pencil_path_builder_add_oval
  (func $pencil_path_builder_add_oval (type 6) (param $builder i32) (param $bounds i32) (param $counterClockwise i32) (param $startIndex i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get $bounds
    v128.load align=4
    v128.store
    local.get $builder
    local.get 4
    local.get $counterClockwise
    i32.const 0
    i32.ne
    local.get $startIndex
    call $fn_2074
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
