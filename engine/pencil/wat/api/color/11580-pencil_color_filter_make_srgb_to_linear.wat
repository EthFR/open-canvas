  ;; Function 11580
  ;; Exports: Xd = pencil_color_filter_make_srgb_to_linear
  (func $pencil_color_filter_make_srgb_to_linear (type 19) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 12
    i32.add
    call $via_color_filter_make_srgb_to_linear_5176
    local.get 0
    i32.load offset=12
    local.get 0
    i32.const 16
    i32.add
    global.set 0)
