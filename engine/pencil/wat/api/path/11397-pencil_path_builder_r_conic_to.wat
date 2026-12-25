  ;; Function 11397
  ;; Exports: Vh = pencil_path_builder_r_conic_to
  (func $pencil_path_builder_r_conic_to (type 119) (param $builder i32) (param $deltaX1 f32) (param $deltaY1 f32) (param $deltaX2 f32) (param $deltaY2 f32) (param $weight f32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get $deltaY1
    f32.store offset=28
    local.get 6
    local.get $deltaX1
    f32.store offset=24
    local.get 6
    local.get $deltaY2
    f32.store offset=20
    local.get 6
    local.get $deltaX2
    f32.store offset=16
    local.get 6
    local.get 6
    i64.load offset=24 align=4
    i64.store offset=8
    local.get 6
    local.get 6
    i64.load offset=16 align=4
    i64.store
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    local.get $builder
    call $fn_398
    local.get $builder
    i32.load offset=260
    local.tee 8
    i32.eqz
    if  ;; label = @1
      unreachable
    end
    local.get $builder
    i32.load offset=256
    local.get 8
    i32.const 3
    i32.shl
    i32.add
    local.tee 8
    i32.const 4
    i32.sub
    f32.load
    local.set $deltaY1
    local.get 7
    local.get 8
    i32.const 8
    i32.sub
    f32.load
    local.tee $deltaX1
    local.get 6
    f32.load offset=8
    f32.add
    f32.store offset=24
    local.get 7
    local.get $deltaY1
    local.get 6
    f32.load offset=12
    f32.add
    f32.store offset=28
    local.get 7
    local.get $deltaX1
    local.get 6
    f32.load
    f32.add
    f32.store offset=16
    local.get 7
    local.get $deltaY1
    local.get 6
    f32.load offset=4
    f32.add
    f32.store offset=20
    local.get 7
    local.get 7
    i64.load offset=24 align=4
    i64.store offset=8
    local.get 7
    local.get 7
    i64.load offset=16 align=4
    i64.store
    local.get $builder
    local.get 7
    i32.const 8
    i32.add
    local.get 7
    local.get $weight
    call $fn_607
    local.get 7
    i32.const 32
    i32.add
    global.set 0
    local.get 6
    i32.const 32
    i32.add
    global.set 0)
