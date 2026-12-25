  ;; Function 11504
  ;; Exports: tf = pencil_mask_filter_make_blur
  (func $pencil_mask_filter_make_blur (type 67) (param i32 f32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 12
    i32.add
    local.get 0
    local.get 1
    local.get 2
    i32.const 0
    i32.ne
    call $via_mask_filter_make_blur_1742
    local.get 3
    i32.load offset=12
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
