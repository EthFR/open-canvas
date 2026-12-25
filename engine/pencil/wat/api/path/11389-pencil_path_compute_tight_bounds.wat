  ;; Function 11389
  ;; Exports: nh = pencil_path_compute_tight_bounds
  (func $pencil_path_compute_tight_bounds (type 2) (param $path i32) (param $boundsOut i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get $path
    call $via_path_compute_tight_bounds_3517
    local.get $boundsOut
    local.get 2
    v128.load
    v128.store align=4
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
