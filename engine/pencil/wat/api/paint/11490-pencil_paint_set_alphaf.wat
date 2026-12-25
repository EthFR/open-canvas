  ;; Function 11490
  ;; Public source: SkPaint::setAlphaf(float) | src/core/SkPaint.cpp | match: exact
  ;; Exports: Lf = pencil_paint_set_alphaf
  (func $pencil_paint_set_alphaf (type 20) (param $paint i32) (param $alphaf f32)
    local.get $paint
    f32.const 0x1p+0 (;=1;)
    local.get $alphaf
    local.get $alphaf
    f32.const 0x1p+0 (;=1;)
    f32.gt
    select
    local.tee $alphaf
    f32.const 0x0p+0 (;=0;)
    local.get $alphaf
    f32.const 0x0p+0 (;=0;)
    f32.gt
    select
    f32.store offset=36)
