  ;; Function 11314
  ;; Exports: Oi = pencil_shader_make_blend
  (func $pencil_shader_make_blend (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 1
          i32.load offset=4
          local.tee 4
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 1
          local.get 4
          i32.const 1
          i32.add
          i32.store offset=4
        end
        local.get 3
        local.get 1
        i32.store offset=8
        local.get 2
        if  ;; label = @3
          local.get 2
          i32.load offset=4
          local.tee 1
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 2
          local.get 1
          i32.const 1
          i32.add
          i32.store offset=4
        end
        local.get 3
        local.get 2
        i32.store offset=4
        local.get 3
        i32.const 12
        i32.add
        local.get 0
        local.get 3
        i32.const 8
        i32.add
        local.get 3
        i32.const 4
        i32.add
        call $via_shader_make_blend_1495
        block  ;; label = @3
          local.get 3
          i32.load offset=4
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
          local.get 3
          i32.load offset=8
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
        local.get 3
        i32.load offset=12
        local.get 3
        i32.const 16
        i32.add
        global.set 0
        return
      end
      call $fn_479
      unreachable
    end
    call $fn_407
    unreachable)
