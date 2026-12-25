  ;; Function 1169
  ;; Indirect dispatch signature inferred from the function type
  ;; Exports: lb = indirect_call_iijijji
  (func $indirect_call_iijijji (type 105) (param $tableIndex i32) (param $arg1 i32) (param $arg2 i64) (param $arg3 i32) (param $arg4 i64) (param $arg5 i64) (param $arg6 i32) (result i32)
    (local i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 40
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee $arg6
      i32.load
      local.set $tableIndex
      local.get $arg6
      i32.load offset=4
      local.set $arg1
      local.get $arg6
      i64.load offset=8 align=4
      local.set $arg2
      local.get $arg6
      i32.load offset=16
      local.set $arg3
      local.get $arg6
      i64.load offset=20 align=4
      local.set $arg4
      local.get $arg6
      i64.load offset=28 align=4
      local.set $arg5
      local.get $arg6
      i32.load offset=36
      local.set $arg6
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
        local.get 7
      end
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get $arg1
        local.get $arg2
        local.get $arg3
        local.get $arg4
        local.get $arg5
        local.get $arg6
        local.get $tableIndex
        call_indirect (type 42)
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set $tableIndex
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get $tableIndex
        return
      end
      unreachable
    end
    local.set 7
    global.get 2
    i32.load
    local.get 7
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 7
    local.get $tableIndex
    i32.store
    local.get 7
    local.get $arg1
    i32.store offset=4
    local.get 7
    local.get $arg2
    i64.store offset=8 align=4
    local.get 7
    local.get $arg3
    i32.store offset=16
    local.get 7
    local.get $arg4
    i64.store offset=20 align=4
    local.get 7
    local.get $arg5
    i64.store offset=28 align=4
    local.get 7
    local.get $arg6
    i32.store offset=36
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i32.const 0)
