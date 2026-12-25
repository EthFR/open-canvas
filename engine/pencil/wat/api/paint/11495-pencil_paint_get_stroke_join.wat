  ;; Function 11495
  ;; Exports: Sf = pencil_paint_get_stroke_join
  (func $pencil_paint_get_stroke_join (type 1) (param $paint i32) (result i32)
    local.get $paint
    i32.load offset=48
    i32.const 4
    i32.shr_u
    i32.const 3
    i32.and)
