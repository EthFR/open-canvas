  ;; Function 11560
  ;; Public source: SkFont::setLinearMetrics(bool) | src/core/SkFont.cpp | match: exact
  ;; Exports: le = pencil_font_set_linear_metrics
  (func $pencil_font_set_linear_metrics (type 2) (param $font i32) (param $linear_metrics i32)
    local.get $font
    local.get $font
    i32.load8_u offset=16
    i32.const 247
    i32.and
    i32.const 8
    i32.const 0
    local.get $linear_metrics
    select
    i32.or
    i32.store8 offset=16)
