  ;; Function 1180
  ;; Indirect dispatch signature inferred from the function type
  ;; Exports: ab = indirect_call_jiii
  (func $indirect_call_jiii (type 27) (param $tableIndex i32) (param $arg1 i32) (param $arg2 i32) (param $arg3 i32) (result i64)
    (local i32 i32 i64 i64)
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
      local.tee 4
      i32.load
      local.set $tableIndex
      local.get 4
      i32.load offset=8
      local.set $arg2
      local.get 4
      i32.load offset=12
      local.set $arg3
      local.get 4
      i64.load offset=16 align=4
      local.set 6
      local.get 4
      i32.load offset=4
      local.set $arg1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.eqz
      global.get 1
      i32.const 2
      i32.eq
      if (result i32)  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
      else
        local.get 5
      end
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get $arg1
        local.get $arg2
        local.get $arg3
        local.get $tableIndex
        call_indirect (type 22)
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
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
    local.get $tableIndex
    i32.store
    local.get 4
    local.get $arg1
    i32.store offset=4
    local.get 4
    local.get $arg2
    i32.store offset=8
    local.get 4
    local.get $arg3
    i32.store offset=12
    local.get 4
    local.get 6
    i64.store offset=16 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i64.const 0)
