  ;; Function 11395
  ;; Exports: Sh = pencil_path_builder_r_line_to
  (func $pencil_path_builder_r_line_to (type 31) (param $builder i32) (param $deltaX f32) (param $deltaY f32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get $deltaY
    f32.store offset=12
    local.get 3
    local.get $deltaX
    f32.store offset=8
    local.get 3
    local.get 3
    i64.load offset=8 align=4
    i64.store
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get $builder
    call $fn_398
    local.get $builder
    i32.load offset=260
    local.tee 5
    i32.eqz
    if  ;; label = @1
      unreachable
    end
    local.get $builder
    i32.load offset=256
    local.get 5
    i32.const 3
    i32.shl
    i32.add
    local.tee 5
    i32.const 8
    i32.sub
    f32.load
    local.set $deltaX
    local.get 3
    f32.load
    local.set $deltaY
    local.get 4
    local.get 5
    i32.const 4
    i32.sub
    f32.load
    local.get 3
    f32.load offset=4
    f32.add
    f32.store offset=4
    local.get 4
    local.get $deltaX
    local.get $deltaY
    f32.add
    f32.store
    local.get $builder
    call $fn_398
    local.get $builder
    i32.const 256
    i32.add
    local.get 4
    call $fn_281
    local.get 4
    i32.const 1
    i32.store8 offset=15
    local.get $builder
    i32.const 300
    i32.add
    local.get 4
    i32.const 15
    i32.add
    call $fn_333
    local.get $builder
    local.get $builder
    i32.load offset=396
    i32.const 1
    i32.or
    i32.store offset=396
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
