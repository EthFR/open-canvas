  ;; Function 11498
  ;; Exports: Uf = pencil_paint_get_anti_alias
  (func $pencil_paint_get_anti_alias (type 1) (param $paint i32) (result i32)
    local.get $paint
    i32.load offset=48
    i32.const 1
    i32.and)
