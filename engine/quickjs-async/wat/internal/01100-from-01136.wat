  ;; Function 1136
  ;; Initial table slot: 51
  (func $fn_1136 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=8
      local.set 2
      local.get 4
      i32.load offset=12
      local.set 3
      local.get 4
      i32.load offset=16
      local.set 5
      local.get 4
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.set 5
        local.get 0
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 5
        local.get 0
        local.get 1
        local.get 2
        call $host_f
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 0
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 3
        local.get 0
        call $fn_776
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        call $free
        local.get 1
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 3
    i32.store offset=12
    local.get 4
    local.get 5
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i32.const 0)
  ;; Function 1137
  ;; Initial table slot: 50
  (func $fn_1137 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 28
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i64.load offset=12 align=4
      local.set 7
      local.get 3
      i32.load offset=20
      local.set 4
      local.get 3
      i32.load offset=24
      local.set 5
      local.get 3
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 2
        local.get 0
        local.get 1
        call $host_g
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.eqz
        if  ;; label = @3
          i32.const 0
          return
        end
        local.get 2
        call $fn_66
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        local.get 5
        local.get 1
        i32.const 33
        call $via_QTS_Eval_557
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 7
      end
      global.get 1
      i32.const 2
      i32.eq
      local.get 1
      local.get 7
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.ne
      global.get 1
      select
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 6
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 7
          call $fn_20
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 4
        local.get 7
        i32.wrap_i64
        global.get 1
        select
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        call $free
        local.get 4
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
    local.get 7
    i64.store offset=12 align=4
    local.get 3
    local.get 4
    i32.store offset=20
    local.get 3
    local.get 5
    i32.store offset=24
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i32.const 0)
