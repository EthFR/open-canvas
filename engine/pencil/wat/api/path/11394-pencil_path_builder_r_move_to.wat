  ;; Function 11394
  ;; Exports: Rh = pencil_path_builder_r_move_to
  (func $pencil_path_builder_r_move_to (type 31) (param $builder i32) (param $deltaX f32) (param $deltaY f32)
    (local i32 i32 i32 i32 i32 i32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get $deltaY
    f32.store offset=12
    local.get 4
    local.get $deltaX
    f32.store offset=8
    local.get 4
    local.get 4
    i64.load offset=8 align=4
    i64.store
    f32.const 0x0p+0 (;=0;)
    local.set $deltaX
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get $builder
    i32.const 256
    i32.add
    local.set 7
    local.get $builder
    i32.load offset=304
    local.set 8
    block  ;; label = @1
      block  ;; label = @2
        block (result f32)  ;; label = @3
          f32.const 0x0p+0 (;=0;)
          local.get $builder
          i32.load offset=260
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 8
          i32.eqz
          br_if 1 (;@2;)
          local.get $builder
          i32.load offset=300
          local.get 8
          i32.add
          i32.const 1
          i32.sub
          i32.load8_u
          i32.const 5
          i32.eq
          if  ;; label = @4
            local.get $builder
            i32.load offset=400
            local.tee 3
            i32.const 0
            i32.lt_s
            br_if 2 (;@2;)
            local.get 3
            local.get 6
            i32.ge_s
            br_if 2 (;@2;)
            local.get 7
            i32.load
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            local.tee 3
            f32.load offset=4
            local.set $deltaX
            local.get 3
            f32.load
            br 1 (;@3;)
          end
          local.get 7
          i32.load
          local.get 6
          i32.const 3
          i32.shl
          i32.add
          local.tee 3
          i32.const 4
          i32.sub
          f32.load
          local.set $deltaX
          local.get 3
          i32.const 8
          i32.sub
          f32.load
        end
        local.set $deltaY
        local.get 4
        f32.load
        local.set 9
        local.get 5
        local.get $deltaX
        local.get 4
        f32.load offset=4
        f32.add
        f32.store offset=4
        local.get 5
        local.get $deltaY
        local.get 9
        f32.add
        f32.store
        local.get $builder
        i32.const 300
        i32.add
        local.set 3
        block  ;; label = @3
          block  ;; label = @4
            local.get 8
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.load
            local.get 8
            i32.add
            i32.const 1
            i32.sub
            i32.load8_u
            br_if 0 (;@4;)
            local.get 6
            i32.eqz
            br_if 2 (;@2;)
            local.get 7
            i32.load
            local.get 6
            i32.const 3
            i32.shl
            i32.add
            i32.const 8
            i32.sub
            local.get 5
            i64.load
            i64.store align=4
            br 1 (;@3;)
          end
          local.get $builder
          local.get 6
          i32.store offset=400
          local.get 7
          local.get 5
          call $fn_281
          local.get 5
          i32.const 0
          i32.store8 offset=15
          local.get 3
          local.get 5
          i32.const 15
          i32.add
          call $fn_333
          local.get $builder
          i32.load8_u offset=404
          i32.const 1
          i32.sub
          i32.const 255
          i32.and
          i32.const 1
          i32.le_u
          if  ;; label = @4
            local.get $builder
            i32.const 0
            i32.store8 offset=404
          end
          local.get $builder
          i32.const 4
          i32.store offset=392
        end
        local.get 5
        i32.const 16
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      unreachable
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
