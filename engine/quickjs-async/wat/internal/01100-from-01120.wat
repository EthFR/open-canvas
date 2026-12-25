  ;; Function 1120
  ;; Initial table slot: 57
  (func $fn_1120 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i32 i64)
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
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i64.load offset=4 align=4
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
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        local.get 5
        i32.load offset=16
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 3
        call $fn_257
        i32.const 0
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
        local.get 2
        local.get 1
        i64.store offset=8
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 1
        i64.const 25769803776
        i64.eq
        local.set 3
      end
      block  ;; label = @2
        local.get 3
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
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
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 1
            local.get 2
            local.get 2
            local.get 5
            call $fn_727
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.const 8
          i32.add
          local.set 3
          local.get 5
          i64.load
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          i64.const 12884901888
          i32.const 1
          local.get 3
          call $fn_29
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 3
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i64.load offset=8
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 4
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        i64.const 12884901888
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
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    local.get 4
    local.get 5
    i32.store offset=20
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1121
  ;; Initial table slot: 45
  (func $fn_1121 (type 1) (param i32 i32 i32) (result i32)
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
    call $fn_178
    i32.const 0
    local.get 2
    local.get 3
    i32.const 8
    i32.add
    local.get 1
    call $fn_178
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
