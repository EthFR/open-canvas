  ;; Function 1181
  ;; Indirect dispatch signature inferred from the function type
  ;; Exports: $a = indirect_call_iiiii
  (func $indirect_call_iiiii (type 16) (param $tableIndex i32) (param $arg1 i32) (param $arg2 i32) (param $arg3 i32) (param $arg4 i32) (result i32)
    (local i32)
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
      local.tee $arg4
      i32.load
      local.set $tableIndex
      local.get $arg4
      i32.load offset=4
      local.set $arg1
      local.get $arg4
      i32.load offset=8
      local.set $arg2
      local.get $arg4
      i32.load offset=12
      local.set $arg3
      local.get $arg4
      i32.load offset=16
      local.set $arg4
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
        local.get $arg4
        local.get $tableIndex
        call_indirect (type 8)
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
    local.set 5
    global.get 2
    i32.load
    local.get 5
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 5
    local.get $tableIndex
    i32.store
    local.get 5
    local.get $arg1
    i32.store offset=4
    local.get 5
    local.get $arg2
    i32.store offset=8
    local.get 5
    local.get $arg3
    i32.store offset=12
    local.get 5
    local.get $arg4
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i32.const 0)
