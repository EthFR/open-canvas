  ;; Function 11615
  ;; Exports: bd = pencil_canvas_draw_rect_array
  (func $pencil_canvas_draw_rect_array (type 4) (param $canvas i32) (param $rect i32) (param $paint i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get $rect
    v128.load align=4
    v128.store
    local.get $canvas
    local.get 3
    local.get $paint
    call $canvas_sort_rect_and_dispatch_559
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
