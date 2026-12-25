  ;; Function 11405
  ;; Exports: Zg = pencil_path_builder_is_empty
  (func $pencil_path_builder_is_empty (type 1) (param $path_builder i32) (result i32)
    local.get $path_builder
    i32.load offset=304
    i32.eqz)
