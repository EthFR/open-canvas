  ;; Function 11411
  ;; Exports: _g = pencil_path_builder_compute_bounds
  (func $pencil_path_builder_compute_bounds (type 2) (param $builder i32) (param $boundsOut i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get $builder
    call $fn_1541
    local.get $boundsOut
    local.get 2
    v128.load
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 2
    i32.load8_u offset=16
    select
    v128.store align=4
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
