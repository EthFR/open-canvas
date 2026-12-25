  ;; Function 11380
  ;; Exports: Ih = pencil_path_get_generation_id
  (func $pencil_path_get_generation_id (type 1) (param $path i32) (result i32)
    local.get $path
    i32.load
    i64.load offset=80
    i32.wrap_i64)
