  ;; Function 1357
  ;; Exports: _ = QTS_GetFloat64
  (func $QTS_GetFloat64 (type 54) (param $context i32) (param $value i32) (result f64)
    (local i32 i32 i32 i64 f64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 20
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set $context
      local.get 2
      i32.load offset=8
      local.set 3
      local.get 2
      i64.load offset=12 align=4
      local.set 5
      local.get 2
      i32.load offset=4
      local.set 2
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        local.get 2
        i64.const 9221120237041090560
        i64.store offset=8
        local.get $value
        i64.load
        local.set 5
        local.get 2
        i32.const 8
        i32.add
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get $context
        local.get 3
        local.get 5
        call $fn_73
        drop
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        f64.load offset=8
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        return
      end
      unreachable
    end
    local.set $value
    global.get 2
    i32.load
    local.get $value
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee $value
    local.get $context
    i32.store
    local.get $value
    local.get 2
    i32.store offset=4
    local.get $value
    local.get 3
    i32.store offset=8
    local.get $value
    local.get 5
    i64.store offset=12 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    f64.const 0x0p+0 (;=0;))
