  ;; Function 11538
  ;; Exports: Fe = pencil_image_filter_make_drop_shadow_only
  (func $pencil_image_filter_make_drop_shadow_only (type 101) (param f32 f32 f32 f32 f32 f32 f32 f32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 9
    global.set 0
    local.get 9
    local.get 7
    f32.store offset=48
    local.get 9
    local.get 6
    f32.store offset=44
    local.get 9
    local.get 5
    f32.store offset=40
    local.get 9
    local.get 4
    f32.store offset=36
    local.get 9
    i32.const 36
    i32.add
    call $fn_853
    local.set 10
    block  ;; label = @1
      block  ;; label = @2
        local.get 8
        if  ;; label = @3
          local.get 8
          i32.load offset=4
          local.tee 11
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 8
          local.get 11
          i32.const 1
          i32.add
          i32.store offset=4
        end
        local.get 9
        i32.const 0
        i32.store8 offset=32
        local.get 9
        i32.const 0
        i32.store8 offset=16
        local.get 9
        i32.const -64
        i32.sub
        local.get 10
        call $fn_537
        local.get 9
        local.get 8
        i32.store offset=56
        local.get 9
        i32.const 0
        i32.store offset=60
        local.get 9
        local.get 9
        v128.load offset=64 align=4
        v128.store align=8
        global.get 0
        i32.const 32
        i32.sub
        local.tee 8
        global.set 0
        local.get 9
        i32.load offset=60
        local.set 10
        local.get 9
        i32.const 0
        i32.store offset=60
        local.get 8
        local.get 10
        i32.store offset=28
        local.get 9
        i32.load offset=56
        local.set 10
        local.get 9
        i32.const 0
        i32.store offset=56
        local.get 8
        local.get 10
        i32.store offset=24
        local.get 8
        local.get 9
        v128.load align=4
        v128.store offset=8 align=8
        local.get 9
        i32.const 52
        i32.add
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 8
        i32.const 8
        i32.add
        local.get 8
        i32.const 28
        i32.add
        i32.const 1
        local.get 8
        i32.const 24
        i32.add
        local.get 9
        i32.const 16
        i32.add
        call $fn_3311
        block  ;; label = @3
          local.get 8
          i32.load offset=24
          local.tee 10
          i32.eqz
          br_if 0 (;@3;)
          local.get 10
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 10
          local.get 10
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 8
          i32.load offset=28
          local.tee 10
          i32.eqz
          br_if 0 (;@3;)
          local.get 10
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 10
          call $free
        end
        local.get 8
        i32.const 32
        i32.add
        global.set 0
        block  ;; label = @3
          local.get 9
          i32.load offset=56
          local.tee 8
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          i32.load offset=4
          local.tee 10
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 8
          local.get 10
          i32.const 1
          i32.sub
          i32.store offset=4
          local.get 10
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 8
          local.get 8
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 9
          i32.load offset=60
          local.tee 8
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          local.get 8
          i32.load
          local.tee 10
          i32.const 1
          i32.sub
          i32.store
          local.get 10
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 8
          i32.const 1
          i32.store
          local.get 8
          call $free
        end
        local.get 9
        i32.load offset=52
        local.get 9
        i32.const 80
        i32.add
        global.set 0
        return
      end
      call $fn_479
      unreachable
    end
    call $fn_407
    unreachable)
