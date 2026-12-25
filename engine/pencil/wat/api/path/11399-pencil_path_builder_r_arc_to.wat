  ;; Function 11399
  ;; Exports: $g = pencil_path_builder_r_arc_to
  (func $pencil_path_builder_r_arc_to (type 161) (param $builder i32) (param $radiusX f32) (param $radiusY f32) (param $rotation f32) (param $largeArc i32) (param $sweep i32) (param $deltaX f32) (param $deltaY f32)
    (local i32 i32 i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    local.get $radiusY
    f32.store offset=28
    local.get 8
    local.get $radiusX
    f32.store offset=24
    local.get 8
    local.get $deltaY
    f32.store offset=20
    local.get 8
    local.get $deltaX
    f32.store offset=16
    local.get 8
    local.get 8
    i64.load offset=24 align=4
    i64.store offset=8
    local.get 8
    local.get 8
    i64.load offset=16 align=4
    i64.store
    local.get $largeArc
    i32.eqz
    local.set 9
    local.get $sweep
    i32.const 0
    i32.ne
    local.set 10
    global.get 0
    i32.const 32
    i32.sub
    local.tee $largeArc
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get $builder
        i32.load offset=260
        local.tee $sweep
        if (result i64)  ;; label = @3
          local.get $sweep
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get $builder
          i32.load offset=256
          local.get $sweep
          i32.const 3
          i32.shl
          i32.add
          i32.const 8
          i32.sub
          i64.load align=4
        else
          i64.const 0
        end
        local.set 11
        local.get $largeArc
        local.get 8
        i64.load offset=8 align=4
        local.tee 12
        i64.store offset=24
        local.get $largeArc
        local.get 8
        f32.load
        local.get 11
        i32.wrap_i64
        f32.reinterpret_i32
        f32.add
        f32.store offset=16
        local.get $largeArc
        local.get 8
        f32.load offset=4
        local.get 11
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        f32.reinterpret_i32
        f32.add
        f32.store offset=20
        local.get $largeArc
        local.get 12
        i64.store offset=8
        local.get $largeArc
        local.get $largeArc
        i64.load offset=16 align=4
        i64.store
        local.get $builder
        local.get $largeArc
        i32.const 8
        i32.add
        local.get $rotation
        local.get 9
        local.get 10
        local.get $largeArc
        call $fn_3486
        local.get $largeArc
        i32.const 32
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      unreachable
    end
    local.get 8
    i32.const 32
    i32.add
    global.set 0)
