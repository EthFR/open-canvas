  ;; Function 11635
  ;; Exports: xd = pencil_canvas_clip_rect
  (func $pencil_canvas_clip_rect (type 6) (param $canvas i32) (param $rect i32) (param $operation i32) (param $antiAlias i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get $rect
    v128.load align=4
    v128.store
    local.get $canvas
    local.get 4
    local.get $operation
    local.get $antiAlias
    i32.const 0
    i32.ne
    call $fn_1342
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
