  ;; Function 11321
  ;; Exports: zi = pencil_runtime_effect_make_for_color_filter
  (func $pencil_runtime_effect_make_for_color_filter (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 36
    i32.add
    local.get 0
    local.get 1
    call $fn_592
    local.set 1
    local.get 6
    i64.const 0
    i64.store offset=28 align=4
    local.get 6
    i32.const 0
    i32.store8 offset=12
    local.get 6
    i64.const 0
    i64.store offset=16 align=4
    local.get 6
    i32.const 0
    i32.store8 offset=24
    local.get 3
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 6
      i32.const 0
      i32.store8 offset=24
      local.get 6
      i64.const 0
      i64.store offset=16 align=4
      local.get 6
      i32.const 1
      i32.store offset=32
    end
    local.get 2
    if  ;; label = @1
      local.get 6
      i32.const 1
      i32.store8 offset=24
    end
    local.get 6
    i32.const 40
    i32.add
    local.get 1
    local.get 6
    i32.const 12
    i32.add
    call $fn_720
    block  ;; label = @1
      local.get 6
      i32.load offset=40
      local.tee 3
      if  ;; label = @2
        local.get 6
        i32.const 0
        i32.store offset=40
        br 1 (;@1;)
      end
      local.get 6
      i32.load offset=44
      i32.load
      local.tee 0
      call $malloc
      local.set 2
      local.get 6
      i32.const 44
      i32.add
      call $fn_364
      local.set 7
      local.get 0
      if  ;; label = @2
        local.get 2
        local.get 7
        local.get 0
        memory.copy
      end
      local.get 4
      local.get 2
      i32.store
      local.get 5
      local.get 0
      i32.store
    end
    local.get 6
    i32.const 44
    i32.add
    call $fn_209
    drop
    block  ;; label = @1
      block  ;; label = @2
        local.get 6
        i32.load offset=40
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=4
        local.tee 2
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get 2
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 1
      call $fn_209
      drop
      local.get 6
      i32.const 48
      i32.add
      global.set 0
      local.get 3
      return
    end
    call $fn_407
    unreachable)
