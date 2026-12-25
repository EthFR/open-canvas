  ;; Function 11475
  ;; Exports: zf = pencil_paint_set_style
  (func $pencil_paint_set_style (type 2) (param $paint i32) (param $style i32)
    local.get $style
    i32.const 255
    i32.and
    local.tee $style
    i32.const 2
    i32.le_u
    if  ;; label = @1
      local.get $paint
      local.get $paint
      i32.load offset=48
      i32.const -193
      i32.and
      local.get $style
      i32.const 6
      i32.shl
      i32.const 192
      i32.and
      i32.or
      i32.store offset=48
    end)
