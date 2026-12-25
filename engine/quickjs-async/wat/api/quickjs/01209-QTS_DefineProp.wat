  ;; Function 1209
  ;; Exports: la = QTS_DefineProp
  (func $QTS_DefineProp (type 117) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 68
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 9
      i32.load
      local.set 0
      local.get 9
      i32.load offset=8
      local.set 2
      local.get 9
      i32.load offset=12
      local.set 3
      local.get 9
      i32.load offset=16
      local.set 4
      local.get 9
      i32.load offset=20
      local.set 5
      local.get 9
      i32.load offset=24
      local.set 6
      local.get 9
      i32.load offset=28
      local.set 7
      local.get 9
      i32.load offset=32
      local.set 8
      local.get 9
      i64.load offset=36 align=4
      local.set 11
      local.get 9
      i64.load offset=44 align=4
      local.set 12
      local.get 9
      i64.load offset=52 align=4
      local.set 13
      local.get 9
      i64.load offset=60 align=4
      local.set 14
      local.get 9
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
        local.set 10
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i64.load
        local.set 11
      end
      global.get 1
      i32.eqz
      local.get 10
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 11
        call $fn_50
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
        local.get 1
        i64.load
        local.set 12
        local.get 3
        i64.load
        local.set 13
        i32.const 257
        i32.const 1
        local.get 8
        select
        i32.const 0
        local.get 6
        select
        i32.const 1028
        i32.const 4
        local.get 8
        select
        i32.const 0
        local.get 7
        select
        i32.or
        local.tee 1
        i32.const 2048
        i32.or
        local.set 3
        local.get 1
        local.get 3
        local.get 4
        i64.load
        local.tee 11
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.eq
        select
        local.tee 1
        i32.const 4096
        i32.or
        local.set 3
        local.get 1
        local.get 3
        local.get 5
        i64.load
        local.tee 14
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.eq
        select
        local.tee 1
        i32.const 8192
        i32.or
        local.get 1
        local.get 8
        select
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 10
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 12
        local.get 2
        local.get 13
        local.get 11
        local.get 14
        local.get 1
        call $fn_121
        drop
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 10
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_26
        i32.const 2
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      return
    end
    local.set 9
    global.get 2
    i32.load
    local.get 9
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 9
    local.get 0
    i32.store
    local.get 9
    local.get 1
    i32.store offset=4
    local.get 9
    local.get 2
    i32.store offset=8
    local.get 9
    local.get 3
    i32.store offset=12
    local.get 9
    local.get 4
    i32.store offset=16
    local.get 9
    local.get 5
    i32.store offset=20
    local.get 9
    local.get 6
    i32.store offset=24
    local.get 9
    local.get 7
    i32.store offset=28
    local.get 9
    local.get 8
    i32.store offset=32
    local.get 9
    local.get 11
    i64.store offset=36 align=4
    local.get 9
    local.get 12
    i64.store offset=44 align=4
    local.get 9
    local.get 13
    i64.store offset=52 align=4
    local.get 9
    local.get 14
    i64.store offset=60 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 68
    i32.add
    i32.store)
