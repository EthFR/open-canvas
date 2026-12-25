  ;; Function 1143
  ;; Initial table slot: 48
  (func $fn_1143 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 24
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 7
      i32.load
      local.set 0
      local.get 7
      i32.load offset=4
      local.set 2
      local.get 7
      i32.load offset=8
      local.set 3
      local.get 7
      i32.load offset=12
      local.set 4
      local.get 7
      i32.load offset=16
      local.set 5
      local.get 7
      i32.load offset=20
      local.set 7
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
        global.get 0
        i32.const 16
        i32.sub
        local.tee 4
        global.set 0
        local.get 4
        local.get 1
        i64.store offset=8
        block  ;; label = @3
          local.get 5
          i64.load
          local.tee 1
          i64.const -4294967296
          i64.lt_u
          br_if 0 (;@3;)
          i32.const 88932
          i32.load
          local.get 1
          i32.wrap_i64
          local.tee 5
          i32.load16_u offset=6
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          i32.load offset=32
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.load
          local.set 7
        end
        local.get 4
        i32.const 8
        i32.add
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 5
        local.get 2
        local.get 3
        local.get 7
        call $host_i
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
      if  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.eqz
          if  ;; label = @4
            i64.const 12884901888
            local.set 1
            br 1 (;@3;)
          end
          local.get 0
          i64.load
          local.set 1
          local.get 0
          call $free
        end
        local.get 4
        i32.const 16
        i32.add
        global.set 0
        local.get 1
        return
      end
      unreachable
    end
    local.set 6
    global.get 2
    i32.load
    local.get 6
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 6
    local.get 0
    i32.store
    local.get 6
    local.get 2
    i32.store offset=4
    local.get 6
    local.get 3
    i32.store offset=8
    local.get 6
    local.get 4
    i32.store offset=12
    local.get 6
    local.get 5
    i32.store offset=16
    local.get 6
    local.get 7
    i32.store offset=20
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i64.const 0)
