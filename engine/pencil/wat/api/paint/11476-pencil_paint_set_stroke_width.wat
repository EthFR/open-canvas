  ;; Function 11476
  ;; Exports: Af = pencil_paint_set_stroke_width
  (func $pencil_paint_set_stroke_width (type 20) (param $paint i32) (param $width f32)
    local.get $width
    f32.const 0x0p+0 (;=0;)
    f32.ge
    if  ;; label = @1
      local.get $paint
      local.get $width
      f32.store offset=40
    end)
