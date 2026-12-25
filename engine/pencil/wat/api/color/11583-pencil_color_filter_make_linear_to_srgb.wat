  ;; Function 11583
  ;; Exports: Wd = pencil_color_filter_make_linear_to_srgb
  (func $pencil_color_filter_make_linear_to_srgb (type 19) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 12
    i32.add
    call $via_color_filter_make_linear_to_srgb_5177
    local.get 0
    i32.load offset=12
    local.get 0
    i32.const 16
    i32.add
    global.set 0)
