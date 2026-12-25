  ;; Function 11396
  ;; Exports: Uh = pencil_path_builder_r_cubic_to
  (func $pencil_path_builder_r_cubic_to (type 160) (param $builder i32) (param $deltaX1 f32) (param $deltaY1 f32) (param $deltaX2 f32) (param $deltaY2 f32) (param $deltaX3 f32) (param $deltaY3 f32)
    (local i32 i32 i32 f32 f32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    local.get $deltaY1
    f32.store offset=44
    local.get 7
    local.get $deltaX1
    f32.store offset=40
    local.get 7
    local.get $deltaY2
    f32.store offset=36
    local.get 7
    local.get $deltaX2
    f32.store offset=32
    local.get 7
    local.get $deltaY3
    f32.store offset=28
    local.get 7
    local.get $deltaX3
    f32.store offset=24
    local.get 7
    local.get 7
    i64.load offset=40 align=4
    i64.store offset=16
    local.get 7
    local.get 7
    i64.load offset=32 align=4
    i64.store offset=8
    local.get 7
    local.get 7
    i64.load offset=24 align=4
    i64.store
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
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
    i32.const 8
    i32.sub
    f32.load
    local.set 10
    local.get 8
    i32.const 4
    i32.sub
    f32.load
    local.set 11
    local.get 7
    f32.load offset=16
    local.set $deltaY3
    local.get 7
    f32.load offset=20
    local.set $deltaX3
    local.get 7
    f32.load offset=8
    local.set $deltaY2
    local.get 7
    f32.load offset=12
    local.set $deltaX2
    local.get 7
    f32.load
    local.set $deltaY1
    local.get 7
    f32.load offset=4
    local.set $deltaX1
    local.get $builder
    call $fn_398
    local.get $builder
    i32.const 256
    i32.add
    i32.const 3
    call $fn_470
    local.tee 8
    local.get 11
    local.get $deltaX1
    f32.add
    f32.store offset=20
    local.get 8
    local.get 10
    local.get $deltaY1
    f32.add
    f32.store offset=16
    local.get 8
    local.get 11
    local.get $deltaX2
    f32.add
    f32.store offset=12
    local.get 8
    local.get 10
    local.get $deltaY2
    f32.add
    f32.store offset=8
    local.get 8
    local.get 11
    local.get $deltaX3
    f32.add
    f32.store offset=4
    local.get 8
    local.get 10
    local.get $deltaY3
    f32.add
    f32.store
    local.get 9
    i32.const 4
    i32.store8 offset=15
    local.get $builder
    i32.const 300
    i32.add
    local.get 9
    i32.const 15
    i32.add
    call $fn_333
    local.get $builder
    local.get $builder
    i32.load offset=396
    i32.const 8
    i32.or
    i32.store offset=396
    local.get 9
    i32.const 16
    i32.add
    global.set 0
    local.get 7
    i32.const 48
    i32.add
    global.set 0)
