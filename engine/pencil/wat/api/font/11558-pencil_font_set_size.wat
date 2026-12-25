  ;; Function 11558
  ;; Exports: de = pencil_font_set_size
  (func $pencil_font_set_size (type 20) (param $font i32) (param $size f32)
    local.get $font
    local.get $size
    f32.const 0x0p+0 (;=0;)
    local.get $size
    f32.const 0x0p+0 (;=0;)
    f32.gt
    select
    f32.store offset=4)
