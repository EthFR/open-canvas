  ;; Function 11610
  ;; Exports: Jd = pencil_canvas_get_device_clip_bounds
  (func $pencil_canvas_get_device_clip_bounds (type 2) (param $canvas i32) (param $boundsOut i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get $canvas
    call $fn_5143
    local.get $boundsOut
    local.get 2
    v128.load
    v128.store align=4
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
