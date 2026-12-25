  ;; Function 11496
  ;; Exports: Rf = pencil_paint_get_stroke_cap
  (func $pencil_paint_get_stroke_cap (type 1) (param $paint i32) (result i32)
    local.get $paint
    i32.load offset=48
    i32.const 2
    i32.shr_u
    i32.const 3
    i32.and)
