  ;; Function 11407
  ;; Exports: Xg = pencil_path_builder_detach
  (func $pencil_path_builder_detach (type 1) (param $path_builder i32) (result i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    local.get $path_builder
    i32.const 0
    call $fn_391
    local.get 1)
