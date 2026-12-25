  ;; Function 11390
  ;; Exports: _h = pencil_path_builder_snapshot
  (func $pencil_path_builder_snapshot (type 1) (param $path_builder i32) (result i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    local.get $path_builder
    i32.const 0
    call $fn_1784
    local.get 1)
