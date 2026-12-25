  ;; Function 11356
  ;; Exports: Oh = pencil_path_set_is_volatile
  (func $pencil_path_set_is_volatile (type 2) (param $path i32) (param $enabled i32)
    local.get $path
    local.get $enabled
    i32.const 0
    i32.ne
    i32.store8 offset=5)
