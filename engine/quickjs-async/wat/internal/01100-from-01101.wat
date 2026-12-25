  ;; Function 1101
  ;; Initial table slot: 60
  (func $fn_1101 (type 0) (param i32 i32)
    local.get 1
    local.get 1
    i32.load
    i32.const 1
    i32.add
    i32.store)
  ;; Function 1102
  ;; Initial table slot: 59
  (func $fn_1102 (type 22) (param i32 i32 i32) (result i64)
    (local i64 i64 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 16
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 1
      i32.load
      local.set 0
      local.get 1
      i64.load offset=8 align=4
      local.set 3
      local.get 1
      i32.load offset=4
      local.set 1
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i64.load
        local.set 3
        local.get 2
        i32.const 8
        i32.add
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 3
        i64.const 12884901888
        i32.const 1
        local.get 1
        call $fn_29
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        return
      end
      unreachable
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i32.store offset=4
    local.get 2
    local.get 3
    i64.store offset=8 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i64.const 0)
