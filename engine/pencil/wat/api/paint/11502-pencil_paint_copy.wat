  ;; Function 11502
  ;; Exports: Vf = pencil_paint_copy
  (func $pencil_paint_copy (type 1) (param $paint i32) (result i32)
    i32.const 52
    call $allocate_or_abort_207
    local.get $paint
    call $fn_286)
