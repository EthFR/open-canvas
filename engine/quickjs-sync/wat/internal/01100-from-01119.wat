  ;; Function 1119
  ;; Initial table slot: 57
  (func $fn_1119 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    local.get 5
    i32.load offset=16
    call $fn_256
    local.tee 1
    i64.store offset=8
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 3
        i64.load offset=136
        local.set 1
        local.get 3
        i64.const 17179869184
        i64.store offset=136
        local.get 2
        local.get 1
        i64.store
        local.get 0
        local.get 1
        i32.const 1
        local.get 2
        local.get 2
        local.get 5
        call $fn_727
        drop
        br 1 (;@1;)
      end
      local.get 0
      local.get 0
      local.get 5
      i64.load
      i64.const 12884901888
      i32.const 1
      local.get 2
      i32.const 8
      i32.add
      call $fn_28
      call $fn_19
      local.get 0
      local.get 2
      i64.load offset=8
      call $fn_19
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    i64.const 12884901888)
  ;; Function 1120
  ;; Initial table slot: 45
  (func $fn_1120 (type 1) (param i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=4
    local.set 1
    local.get 2
    local.get 3
    i32.const 12
    i32.add
    local.get 0
    i32.load offset=4
    call $fn_177
    i32.const 0
    local.get 2
    local.get 3
    i32.const 8
    i32.add
    local.get 1
    call $fn_177
    select
    i32.eqz
    if  ;; label = @1
      i32.const 9712
      i32.const 18527
      i32.const 8161
      i32.const 10579
      call $host_b
      unreachable
    end
    local.get 3
    i32.load offset=8
    local.set 0
    local.get 3
    i32.load offset=12
    local.set 1
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 0
    local.get 1
    i32.lt_u
    local.get 0
    local.get 1
    i32.gt_u
    i32.sub)
