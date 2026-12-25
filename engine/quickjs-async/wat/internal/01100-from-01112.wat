  ;; Function 1112
  ;; Initial table slot: 47
  (func $fn_1112 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 32
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=4
      local.set 1
      local.get 4
      i32.load offset=8
      local.set 2
      local.get 4
      i64.load offset=12 align=4
      local.set 5
      local.get 4
      i64.load offset=20 align=4
      local.set 6
      local.get 4
      i32.load offset=28
      local.set 4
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
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load
        local.set 0
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 2
        local.get 0
        call $fn_52
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
        i64.const 25769803776
        i64.eq
        local.set 4
        local.get 1
        i32.load
        local.set 1
        i32.const 0
        local.set 0
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 2
        local.get 1
        call $fn_52
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 6
      end
      global.get 1
      local.get 4
      local.get 6
      i64.const 25769803776
      i64.eq
      i32.or
      i32.or
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.wrap_i64
        local.get 6
        i32.wrap_i64
        call $fn_517
        local.set 0
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 2
        local.get 5
        call $fn_20
        i32.const 2
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 3
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 2
        local.get 6
        call $fn_20
        i32.const 3
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 5
    i64.store offset=12 align=4
    local.get 3
    local.get 6
    i64.store offset=20 align=4
    local.get 3
    local.get 4
    i32.store offset=28
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i32.const 0)
