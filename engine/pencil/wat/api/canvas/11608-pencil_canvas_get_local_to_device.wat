  ;; Function 11608
  ;; Exports: Gd = pencil_canvas_get_local_to_device
  (func $pencil_canvas_get_local_to_device (type 2) (param $canvas i32) (param $matrixOut i32)
    (local i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 2
    local.get $canvas
    i32.load offset=2596
    local.tee $canvas
    v128.load offset=12 align=4
    v128.store align=4
    local.get 2
    local.get $canvas
    v128.load offset=60 align=4
    v128.store offset=48 align=4
    local.get 2
    local.get $canvas
    v128.load offset=44 align=4
    v128.store offset=32 align=4
    local.get 2
    local.get $canvas
    v128.load offset=28 align=4
    v128.store offset=16 align=4
    local.get $matrixOut
    local.get 2
    f32.load
    f32.store
    local.get $matrixOut
    local.get 2
    f32.load offset=16
    f32.store offset=4
    local.get $matrixOut
    local.get 2
    f32.load offset=32
    f32.store offset=8
    local.get $matrixOut
    local.get 2
    f32.load offset=48
    f32.store offset=12
    local.get $matrixOut
    local.get 2
    f32.load offset=4
    f32.store offset=16
    local.get $matrixOut
    local.get 2
    f32.load offset=20
    f32.store offset=20
    local.get $matrixOut
    local.get 2
    f32.load offset=36
    f32.store offset=24
    local.get $matrixOut
    local.get 2
    f32.load offset=52
    f32.store offset=28
    local.get $matrixOut
    local.get 2
    f32.load offset=8
    f32.store offset=32
    local.get $matrixOut
    local.get 2
    f32.load offset=24
    f32.store offset=36
    local.get $matrixOut
    local.get 2
    f32.load offset=40
    f32.store offset=40
    local.get $matrixOut
    local.get 2
    f32.load offset=56
    f32.store offset=44
    local.get $matrixOut
    local.get 2
    f32.load offset=12
    f32.store offset=48
    local.get $matrixOut
    local.get 2
    f32.load offset=28
    f32.store offset=52
    local.get $matrixOut
    local.get 2
    f32.load offset=44
    f32.store offset=56
    local.get $matrixOut
    local.get 2
    f32.load offset=60
    f32.store offset=60
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)
