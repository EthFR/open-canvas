  ;; Function 11622
  ;; Exports: dd = pencil_canvas_draw_oval
  (func $pencil_canvas_draw_oval (type 4) (param $canvas i32) (param $bounds i32) (param $paint i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get $bounds
    v128.load align=4
    v128.store
    local.get $canvas
    local.get 3
    local.get $paint
    call $fn_3296
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
