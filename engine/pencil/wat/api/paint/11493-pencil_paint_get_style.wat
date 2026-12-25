  ;; Function 11493
  ;; Exports: Of = pencil_paint_get_style
  (func $pencil_paint_get_style (type 1) (param $paint i32) (result i32)
    local.get $paint
    i32.load offset=48
    i32.const 6
    i32.shr_u
    i32.const 3
    i32.and)
