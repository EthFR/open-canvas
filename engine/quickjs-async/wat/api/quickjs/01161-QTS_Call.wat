  ;; Function 1161
  ;; Exports: na = QTS_Call
  (func $QTS_Call (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 32
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=8
      local.set 6
      local.get 5
      i64.load offset=12 align=4
      local.set 10
      local.get 5
      i32.load offset=20
      local.set 8
      local.get 5
      i64.load offset=24 align=4
      local.set 11
      local.get 5
      i32.load offset=4
      local.set 3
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
        local.set 9
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        local.tee 6
        local.set 8
        local.get 3
        i32.const 0
        local.get 3
        i32.const 0
        i32.gt_s
        select
        local.set 5
        local.get 6
        local.get 3
        i32.const 3
        i32.shl
        i32.const 15
        i32.add
        i32.const -16
        i32.and
        i32.sub
        local.tee 6
        global.set 0
        loop  ;; label = @3
          local.get 5
          local.get 7
          i32.ne
          if  ;; label = @4
            local.get 6
            local.get 7
            i32.const 3
            i32.shl
            i32.add
            local.get 7
            i32.const 2
            i32.shl
            local.get 4
            i32.add
            i32.load
            i64.load
            i64.store
            local.get 7
            i32.const 1
            i32.add
            local.set 7
            br 1 (;@3;)
          end
        end
        local.get 1
        i64.load
        local.set 11
        local.get 2
        i64.load
        local.set 10
      end
      global.get 1
      i32.eqz
      local.get 9
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 11
        local.get 10
        local.get 3
        local.get 6
        call $fn_29
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 10
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 10
        call $fn_48
        local.get 8
        global.set 0
        return
      end
      unreachable
    end
    local.set 1
    global.get 2
    i32.load
    local.get 1
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 1
    local.get 0
    i32.store
    local.get 1
    local.get 3
    i32.store offset=4
    local.get 1
    local.get 6
    i32.store offset=8
    local.get 1
    local.get 10
    i64.store offset=12 align=4
    local.get 1
    local.get 8
    i32.store offset=20
    local.get 1
    local.get 11
    i64.store offset=24 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i32.const 0)
