  ;; Function 11489
  ;; Exports: yf = pencil_paint_set_anti_alias
  (func $pencil_paint_set_anti_alias (type 2) (param $paint i32) (param $enabled i32)
    local.get $paint
    local.get $paint
    i32.load offset=48
    i32.const -2
    i32.and
    local.get $enabled
    i32.const 0
    i32.ne
    i32.or
    i32.store offset=48)
