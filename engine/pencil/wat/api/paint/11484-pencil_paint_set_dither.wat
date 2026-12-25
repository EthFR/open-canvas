  ;; Function 11484
  ;; Exports: Kf = pencil_paint_set_dither
  (func $pencil_paint_set_dither (type 2) (param $paint i32) (param $dither i32)
    local.get $paint
    local.get $paint
    i32.load offset=48
    i32.const -3
    i32.and
    i32.const 2
    i32.const 0
    local.get $dither
    select
    i32.or
    i32.store offset=48)
