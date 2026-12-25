  ;; Function 11479
  ;; Public source: SkPaint::setStrokeCap(SkPaint::Cap) | src/core/SkPaint.cpp | match: exact
  ;; Exports: Hf = pencil_paint_set_stroke_cap
  (func $pencil_paint_set_stroke_cap (type 2) (param $paint i32) (param $stroke_cap i32)
    local.get $stroke_cap
    i32.const 2
    i32.le_u
    if  ;; label = @1
      local.get $paint
      local.get $paint
      i32.load offset=48
      i32.const -13
      i32.and
      local.get $stroke_cap
      i32.const 2
      i32.shl
      i32.or
      i32.store offset=48
    end)
