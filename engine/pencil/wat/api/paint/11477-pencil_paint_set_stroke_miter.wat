  ;; Function 11477
  ;; Exports: Jf = pencil_paint_set_stroke_miter
  (func $pencil_paint_set_stroke_miter (type 20) (param $paint i32) (param $stroke_miter f32)
    local.get $stroke_miter
    f32.const 0x0p+0 (;=0;)
    f32.ge
    if  ;; label = @1
      local.get $paint
      local.get $stroke_miter
      f32.store offset=44
    end)
