  ;; Function 11376
  ;; Exports: Fh = pencil_path_is_empty
  (func $pencil_path_is_empty (type 1) (param $path i32) (result i32)
    local.get $path
    i32.load
    i32.load offset=56
    i32.eqz)
