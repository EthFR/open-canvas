  ;; Function 11478
  ;; Exports: If = pencil_paint_set_stroke_join
  (func $pencil_paint_set_stroke_join (type 2) (param $paint i32) (param $stroke_join i32)
    local.get $stroke_join
    i32.const 255
    i32.and
    local.tee $stroke_join
    i32.const 2
    i32.le_u
    if  ;; label = @1
      local.get $paint
      local.get $paint
      i32.load offset=48
      i32.const -49
      i32.and
      local.get $stroke_join
      i32.const 4
      i32.shl
      i32.const 240
      i32.and
      i32.or
      i32.store offset=48
    end)
