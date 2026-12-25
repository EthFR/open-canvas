  ;; Function 11285
  ;; Exports: uj = pencil_surface_draw_to_canvas
  (func $pencil_surface_draw_to_canvas (type 158) (param i32 i32 f32 f32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    local.get 5
    i32.store offset=28
    local.get 7
    local.get 4
    i32.store offset=24
    local.get 7
    i64.const 0
    i64.store offset=16 align=4
    local.get 7
    i32.const 0
    i32.store8 offset=12
    local.get 7
    i32.const 0
    i32.store offset=8
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 7
    i32.const 8
    i32.add
    local.get 6
    local.get 0
    i32.load
    i32.load offset=64
    call_indirect (type 44)
    local.get 7
    i32.const 32
    i32.add
    global.set 0)
