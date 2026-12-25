  ;; Function 11593
  ;; Exports: Bd = pencil_canvas_save_layer_rec
  (func $pencil_canvas_save_layer_rec (type 12) (param $canvas i32) (param $bounds i32) (param $paint i32) (param $backdrop i32) (param $flags i32) (param $tileMode i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 6
    global.set 0
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=48
    local.get $bounds
    if  ;; label = @1
      local.get 6
      local.get $bounds
      v128.load align=4
      v128.store offset=48
      local.get 6
      i32.const 48
      i32.add
      local.set 7
    end
    local.get 6
    i32.const 1065353216
    i32.store offset=44
    local.get 6
    local.get $flags
    i32.store offset=40
    local.get 6
    i32.const 0
    i32.store offset=36
    local.get 6
    local.get $tileMode
    i32.store offset=32
    local.get 6
    local.get $backdrop
    i32.store offset=28
    local.get 6
    i64.const 0
    i64.store offset=20 align=4
    local.get 6
    local.get $paint
    i32.store offset=16
    local.get 6
    local.get 7
    i32.store offset=12
    local.get $canvas
    local.get 6
    i32.const 12
    i32.add
    call $fn_2477
    local.get 6
    i32.const -64
    i32.sub
    global.set 0)
