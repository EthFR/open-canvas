  ;; Function 13115
  ;; Exports: Tc = runtime_initialize
  (func $runtime_initialize (type 25)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.const 12
      i32.add
      local.get 0
      i32.const 8
      i32.add
      call $host_bb
      br_if 0 (;@1;)
      i32.const 1871336
      local.get 0
      i32.load offset=12
      i32.const 2
      i32.shl
      i32.const 4
      i32.add
      call $malloc
      local.tee 1
      i32.store
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      call $malloc
      local.tee 1
      if  ;; label = @2
        i32.const 1871336
        i32.load
        local.tee 2
        local.get 0
        i32.load offset=12
        i32.const 2
        i32.shl
        i32.add
        i32.const 0
        i32.store
        local.get 2
        local.get 1
        call $host_ab
        i32.eqz
        br_if 1 (;@1;)
      end
      i32.const 1871336
      i32.const 0
      i32.store
    end
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    i32.const 1856388
    i64.const -1
    i64.store align=4
    i32.const 12
    call $allocate_or_abort_207
    local.set 1
    local.get 3
    i32.const 12
    i32.add
    i32.const 57706
    call $fn_236
    local.set 4
    local.get 1
    i32.const 4
    call $allocate_or_abort_207
    local.tee 0
    i32.store
    local.get 1
    local.get 0
    i32.const 4
    i32.add
    local.tee 5
    i32.store offset=8
    block  ;; label = @1
      local.get 4
      i32.load
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 2
    i32.store
    local.get 1
    local.get 5
    i32.store offset=4
    local.get 4
    call $fn_209
    drop
    i32.const 1856396
    local.get 1
    i32.store
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    i32.const 1868304
    i64.const -1
    i64.store
    i32.const 1868296
    i64.const -1
    i64.store
    i32.const 1868320
    i64.const -1
    i64.store
    i32.const 1868312
    i64.const -1
    i64.store
    i32.const 1868336
    i64.const -1
    i64.store
    i32.const 1868328
    i64.const -1
    i64.store
    i32.const 1868352
    i64.const -1
    i64.store
    i32.const 1868344
    i64.const -1
    i64.store
    i32.const 1871460
    i32.const 8192
    i32.store
    i32.const 1871452
    i32.const 1939200
    i32.store
    i32.const 1871428
    i32.const 42
    i32.store
    i32.const 1871456
    i32.const 65536
    i32.store)
