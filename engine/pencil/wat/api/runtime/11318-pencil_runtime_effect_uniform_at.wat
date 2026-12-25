  ;; Function 11318
  ;; Exports: Di = pencil_runtime_effect_uniform_at
  (func $pencil_runtime_effect_uniform_at (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=40
    local.tee 3
    local.get 0
    i32.load offset=36
    local.tee 0
    i32.sub
    i32.const 24
    i32.div_s
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
          call $fn_631
          unreachable
        end
        local.get 4
        i32.const 178956970
        i32.ge_u
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 3
      block  ;; label = @2
        local.get 1
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 1
        local.get 4
        i32.ge_s
        br_if 0 (;@2;)
        i32.const 1
        local.set 4
        i32.const 1
        local.set 5
        local.get 0
        local.get 1
        i32.const 24
        i32.mul
        i32.add
        local.tee 0
        i32.load offset=12
        local.tee 6
        i32.const 1
        i32.sub
        local.tee 1
        i32.const 9
        i32.le_u
        if  ;; label = @3
          local.get 1
          i32.const 2
          i32.shl
          local.tee 1
          i32.load offset=893364
          local.set 3
          local.get 1
          i32.load offset=893324
          local.set 5
          local.get 1
          i32.load offset=893284
          local.set 4
        end
        local.get 2
        local.get 6
        i32.store
        local.get 2
        local.get 0
        i32.load offset=16
        i32.store offset=4
        local.get 2
        local.get 0
        i32.load offset=8
        i32.store offset=8
        local.get 2
        local.get 0
        i32.load offset=20
        i32.store offset=12
        local.get 2
        local.get 0
        i32.load offset=4
        i32.store offset=16
        local.get 2
        local.get 0
        i32.load offset=20
        i32.const 1
        i32.and
        i32.store offset=20
        local.get 0
        i32.load offset=20
        local.set 1
        local.get 2
        local.get 3
        i32.store offset=36
        local.get 2
        local.get 5
        i32.store offset=32
        local.get 2
        local.get 4
        i32.store offset=28
        local.get 2
        local.get 1
        i32.const 1
        i32.shr_u
        i32.const 1
        i32.and
        i32.store offset=24
        local.get 0
        i32.load
        local.set 3
      end
      local.get 3
      return
    end
    call $fn_613
    unreachable)
