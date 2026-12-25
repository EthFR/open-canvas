  ;; Function 1376
  ;; Exports: v = runtime_initialize
  (func $runtime_initialize (type 30)
    (local i32 i32 i32)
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
      call $host_e
      br_if 0 (;@1;)
      i32.const 90376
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
        i32.const 90376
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
        call $host_d
        i32.eqz
        br_if 1 (;@1;)
      end
      i32.const 90376
      i32.const 0
      i32.store
    end
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    i32.const 89112
    i32.const 89180
    i32.store
    i32.const 89076
    i32.const 8192
    i32.store
    i32.const 89072
    i32.const 5242880
    i32.store
    i32.const 89068
    i32.const 5333264
    i32.store
    i32.const 89040
    i32.const 42
    i32.store)
