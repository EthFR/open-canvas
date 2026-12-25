  ;; Function 11382
  ;; Exports: oh = pencil_path_get_bounds
  (func $pencil_path_get_bounds (type 2) (param $path i32) (param $boundsOut i32)
    local.get $boundsOut
    local.get $path
    i32.load
    i32.const 60
    i32.add
    v128.load align=4
    v128.store align=4)
