  ;; Function 11540
  ;; Exports: Pe = pencil_image_filter_make_displacement_map
  (func $pencil_image_filter_make_displacement_map (type 148) (param i32 i32 f32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 3
          i32.load offset=4
          local.tee 6
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 3
          local.get 6
          i32.const 1
          i32.add
          i32.store offset=4
        end
        local.get 5
        local.get 3
        i32.store offset=24
        local.get 4
        if  ;; label = @3
          local.get 4
          i32.load offset=4
          local.tee 3
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 4
          local.get 3
          i32.const 1
          i32.add
          i32.store offset=4
        end
        local.get 5
        local.get 4
        i32.store offset=20
        local.get 5
        i32.const 0
        i32.store8 offset=16
        local.get 5
        i32.const 0
        i32.store8
        local.get 5
        i32.const 28
        i32.add
        local.get 0
        local.get 1
        local.get 2
        local.get 5
        i32.const 24
        i32.add
        local.get 5
        i32.const 20
        i32.add
        local.get 5
        call $via_image_filter_make_displacement_map_5165
        block  ;; label = @3
          local.get 5
          i32.load offset=20
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 1
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          local.get 1
          i32.const 1
          i32.sub
          i32.store offset=4
          local.get 1
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 5
          i32.load offset=24
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 1
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          local.get 1
          i32.const 1
          i32.sub
          i32.store offset=4
          local.get 1
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 5
        i32.load offset=28
        local.get 5
        i32.const 32
        i32.add
        global.set 0
        return
      end
      call $fn_479
      unreachable
    end
    call $fn_407
    unreachable)
