  ;; Function 400
  (func $fn_400 (type 0) (param i32 i32)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=4
      local.set 1
      local.get 2
      i32.load offset=8
      local.set 2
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
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        local.tee 2
        i32.const 1
        i32.sub
        i32.store
        local.get 2
        i32.const 1
        i32.le_s
        local.set 2
      end
      local.get 2
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.load offset=8
          i32.const 1073741824
          i32.ge_u
          local.set 2
        end
        local.get 2
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 3
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_433
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            return
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 16
          i32.add
          local.set 2
          local.get 0
          i32.load offset=4
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 2
          local.get 1
          local.get 0
          call_indirect (type 0)
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      return
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store)
  ;; Function 401
  (func $fn_401 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i64 i64)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=12
      local.set 4
      local.get 3
      i64.load offset=16 align=4
      local.set 7
      local.get 3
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
        local.set 5
      end
      local.get 6
      local.get 2
      i32.eqz
      global.get 1
      select
      local.set 6
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.load8_s
              i32.const 58
              i32.sub
              i32.const -11
              i32.gt_u
              br_if 1 (;@4;)
              local.get 1
              local.get 2
              local.tee 4
              call $fn_696
              local.get 4
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 0
            i32.load offset=16
            local.get 1
            local.get 4
            call $fn_626
            local.tee 4
            br_if 2 (;@2;)
          end
          i32.const 0
          local.set 4
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          call $fn_362
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 7
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 7
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 7
          i32.wrap_i64
          local.set 1
          local.get 0
          i32.load offset=16
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_435
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 4
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 4
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 4
    i32.store offset=12
    local.get 3
    local.get 7
    i64.store offset=16 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i32.const 0)
  ;; Function 402
  ;; Direct call path from QTS_NewContext
  ;; Direct callers in the API: QTS_NewContext
  (func $via_QTS_NewContext_402 (type 86) (param i32 i32 i32 i32 i32 i32 i64 i32) (result i64)
    (local i32 i32 i32 i64)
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
      local.tee 8
      i32.load
      local.set 0
      local.get 8
      i32.load offset=8
      local.set 2
      local.get 8
      i32.load offset=12
      local.set 3
      local.get 8
      i32.load offset=16
      local.set 4
      local.get 8
      i32.load offset=20
      local.set 5
      local.get 8
      i64.load offset=24 align=4
      local.set 6
      local.get 8
      i32.load offset=32
      local.set 7
      local.get 8
      i32.load offset=36
      local.set 10
      local.get 8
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
        local.set 9
      end
      block  ;; label = @2
        local.get 7
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 9
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 6
            i32.const 12
            local.get 7
            call $via_QTS_NewContext_243
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 6
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 9
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          i32.const 12
          call $fn_106
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 6
        end
      end
      local.get 10
      local.get 7
      local.get 6
      i64.const 25769803776
      i64.ne
      global.get 1
      select
      local.tee 7
      global.get 1
      select
      local.tee 10
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.const 1
          i32.add
          i32.store
          local.get 6
          i32.wrap_i64
          local.tee 7
          local.get 5
          i32.store16 offset=42
          local.get 7
          local.get 4
          i32.store8 offset=41
          local.get 7
          local.get 3
          i32.store8 offset=40
          local.get 7
          local.get 1
          i32.store offset=36
          local.get 7
          local.get 0
          i32.store offset=32
          local.get 7
          local.get 7
          i32.load16_u offset=4
          i32.const 61439
          i32.and
          i32.const 4096
          i32.const 0
          local.get 4
          i32.const 2
          i32.sub
          i32.const 4
          i32.lt_u
          select
          i32.or
          i32.store16 offset=4
          local.get 2
          i32.const 24671
          local.get 2
          select
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 9
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_140
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 1
        end
        global.get 1
        i32.const 2
        i32.eq
        local.get 2
        local.get 1
        i32.eqz
        global.get 1
        select
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 9
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 6
            call $fn_20
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i64.const 25769803776
            return
          end
        end
        global.get 1
        i32.eqz
        local.get 9
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          local.get 1
          local.get 3
          call $fn_420
          i32.const 4
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 9
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_26
          i32.const 5
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      i64.const 25769803776
      local.get 6
      global.get 1
      i32.eqz
      local.get 10
      i32.eqz
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      i32.and
      select
      local.set 6
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
        return
      end
      unreachable
    end
    local.set 8
    global.get 2
    i32.load
    local.get 8
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 8
    local.get 0
    i32.store
    local.get 8
    local.get 1
    i32.store offset=4
    local.get 8
    local.get 2
    i32.store offset=8
    local.get 8
    local.get 3
    i32.store offset=12
    local.get 8
    local.get 4
    i32.store offset=16
    local.get 8
    local.get 5
    i32.store offset=20
    local.get 8
    local.get 6
    i64.store offset=24 align=4
    local.get 8
    local.get 7
    i32.store offset=32
    local.get 8
    local.get 10
    i32.store offset=36
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i64.const 0)
  ;; Function 403
  ;; Direct call path from QTS_NewContext
  (func $via_QTS_NewContext_403 (type 62) (param i32 i32 i32 i32 i32 i32) (result i64)
    (local i32 i32 i64 i64)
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
      local.tee 6
      i32.load
      local.set 0
      local.get 6
      i32.load offset=8
      local.set 2
      local.get 6
      i32.load offset=12
      local.set 3
      local.get 6
      i32.load offset=16
      local.set 4
      local.get 6
      i32.load offset=20
      local.set 5
      local.get 6
      i64.load offset=24 align=4
      local.set 8
      local.get 6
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i64.load offset=64
        local.set 8
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 5
        local.get 8
        i32.const 0
        call $via_QTS_NewContext_402
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 8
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
    local.get 1
    i32.store offset=4
    local.get 6
    local.get 2
    i32.store offset=8
    local.get 6
    local.get 3
    i32.store offset=12
    local.get 6
    local.get 4
    i32.store offset=16
    local.get 6
    local.get 5
    i32.store offset=20
    local.get 6
    local.get 8
    i64.store offset=24 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i64.const 0)
  ;; Function 404
  (func $fn_404 (type 19) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 28
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=8
      local.set 2
      local.get 4
      i32.load offset=12
      local.set 3
      local.get 4
      i32.load offset=16
      local.set 5
      local.get 4
      i32.load offset=20
      local.set 6
      local.get 4
      i32.load offset=24
      local.set 7
      local.get 4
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
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 144
        i32.sub
        local.tee 5
        global.set 0
        i32.const 23564
        local.set 6
        local.get 1
        i32.const 1
        i32.add
        local.set 1
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                br_table 4 (;@2;) 2 (;@4;) 2 (;@4;) 0 (;@6;) 1 (;@5;) 2 (;@4;)
              end
              i32.const 23501
              local.set 6
              br 1 (;@4;)
            end
            i32.const 7032
            local.set 6
          end
          local.get 5
          i32.const 80
          i32.add
          local.set 7
          local.get 0
          i32.load offset=16
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 1
          local.get 7
          local.get 3
          call $fn_134
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 1
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=16
          local.set 3
          local.get 5
          i32.const 16
          i32.add
          local.set 7
          local.get 2
          i32.load offset=16
          local.set 2
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 3
          local.get 7
          local.get 2
          call $fn_134
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 2
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          local.get 2
          i32.store offset=4
          local.get 5
          local.get 1
          i32.store
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          local.get 5
          call $fn_150
          i32.const 2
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
        local.get 5
        i32.const 144
        i32.add
        global.set 0
      end
      return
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
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 3
    i32.store offset=12
    local.get 4
    local.get 5
    i32.store offset=16
    local.get 4
    local.get 6
    i32.store offset=20
    local.get 4
    local.get 7
    i32.store offset=24
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store)
  ;; Function 405
  (func $fn_405 (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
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
      local.set 2
      local.get 5
      i32.load offset=12
      local.set 3
      local.get 5
      i32.load offset=16
      local.set 4
      local.get 5
      i32.load offset=20
      local.set 6
      local.get 5
      i32.load offset=24
      local.set 7
      local.get 5
      i32.load offset=28
      local.set 8
      local.get 5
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
        local.set 9
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 6
        global.set 0
        local.get 6
        i32.const 0
        i32.store offset=12
        local.get 6
        i64.const 0
        i64.store offset=4 align=4
        local.get 6
        i32.const 4
        i32.add
        local.set 8
      end
      global.get 1
      i32.eqz
      local.get 9
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 8
        call $fn_694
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
        local.get 6
        i32.load offset=12
        local.tee 1
        i32.const 0
        i32.gt_s
        local.set 3
        local.get 1
        i32.const 0
        local.get 3
        select
        local.set 3
        local.get 6
        i32.load offset=4
        local.set 1
      end
      loop  ;; label = @2
        local.get 4
        local.get 3
        local.get 7
        i32.ne
        global.get 1
        select
        local.tee 4
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 7
            i32.const 3
            i32.shl
            local.get 1
            i32.add
            i32.load offset=4
            local.set 4
          end
          global.get 1
          i32.eqz
          local.get 9
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 4
            call $fn_26
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 7
            i32.const 1
            i32.add
            local.set 7
            br 2 (;@2;)
          end
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 0
        i32.const 16
        i32.add
        local.set 3
        local.get 0
        i32.load offset=4
        local.set 0
      end
      global.get 1
      i32.eqz
      local.get 9
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 3
        local.get 1
        local.get 0
        call_indirect (type 0)
        i32.const 2
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const 16
        i32.add
        global.set 0
        local.get 2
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
    local.get 0
    i32.store
    local.get 5
    local.get 1
    i32.store offset=4
    local.get 5
    local.get 2
    i32.store offset=8
    local.get 5
    local.get 3
    i32.store offset=12
    local.get 5
    local.get 4
    i32.store offset=16
    local.get 5
    local.get 6
    i32.store offset=20
    local.get 5
    local.get 7
    i32.store offset=24
    local.get 5
    local.get 8
    i32.store offset=28
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i32.const 0)
  ;; Function 406
  (func $fn_406 (type 0) (param i32 i32)
    (local i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 8
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 1
      i32.load
      local.set 0
      local.get 1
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
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=68
        local.get 1
        i32.const 24
        i32.mul
        i32.add
        i32.load offset=4
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 2
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 17662
        call $fn_149
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      return
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i32.store offset=4
    global.get 2
    global.get 2
    i32.load
    i32.const 8
    i32.add
    i32.store)
  ;; Function 407
  (func $fn_407 (type 6) (param i32 i32 i32)
    (local i32 i32 i32)
    local.get 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.set 5
    i32.const 1
    local.set 2
    loop  ;; label = @1
      local.get 3
      local.get 5
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        local.tee 4
        i32.add
        local.get 2
        local.get 1
        local.get 4
        i32.add
        i32.load
        i32.const -1
        i32.xor
        i32.add
        local.tee 4
        i32.store
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 2
        local.get 4
        i32.gt_u
        local.set 2
        br 1 (;@1;)
      end
    end)
  ;; Function 408
  (func $fn_408 (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i64 i64 i32)
    local.get 3
    i64.extend_i32_u
    local.set 5
    i32.const 0
    local.set 3
    loop  ;; label = @1
      local.get 2
      local.get 3
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        local.tee 7
        i32.add
        local.get 4
        i64.extend_i32_u
        local.get 1
        local.get 7
        i32.add
        i64.load32_u
        local.get 5
        i64.mul
        i64.add
        local.tee 6
        i64.store32
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 6
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.set 4
        br 1 (;@1;)
      end
    end
    local.get 4)
  ;; Function 409
  (func $fn_409 (type 1) (param i32 i32 i32) (result i32)
    (local i32)
    loop  ;; label = @1
      local.get 1
      i32.load8_u
      local.tee 3
      if  ;; label = @2
        local.get 3
        local.get 0
        i32.load8_u
        i32.ne
        if  ;; label = @3
          i32.const 0
          return
        else
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          br 2 (;@1;)
        end
        unreachable
      end
    end
    local.get 2
    local.get 0
    i32.store
    i32.const 1)
  ;; Function 410
  (func $fn_410 (type 11) (param i32 i64) (result i32)
    (local i64 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i64.const 32
        i64.shr_u
        local.tee 2
        i64.const 4294967287
        i64.ne
        if  ;; label = @3
          local.get 2
          i32.wrap_i64
          local.tee 3
          i32.const 7
          i32.eq
          br_if 2 (;@1;)
          local.get 3
          br_if 1 (;@2;)
          local.get 0
          local.get 1
          i64.store32 offset=8
          local.get 0
          i64.const 4294967296
          i64.store align=4
          local.get 0
          return
        end
        local.get 1
        i32.wrap_i64
        return
      end
      call $fn_47
      unreachable
    end
    local.get 0
    local.get 1
    i64.store32 offset=8
    local.get 0
    i64.const 4294967296
    i64.store align=4
    local.get 0)
  ;; Function 411
  (func $fn_411 (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32)
    local.get 2
    i32.load offset=4
    local.set 5
    local.get 0
    i32.load offset=4
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 5
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.add
        i32.const 16
        i32.add
        local.get 2
        local.get 3
        i32.add
        i32.const 16
        i32.add
        local.get 4
        call $fn_126
        return
      end
      i32.const 0
      local.get 2
      local.get 3
      i32.const 1
      i32.shl
      i32.add
      i32.const 16
      i32.add
      local.get 0
      local.get 1
      i32.add
      i32.const 16
      i32.add
      local.get 4
      call $fn_708
      i32.sub
      return
    end
    local.get 2
    i32.const 16
    i32.add
    local.set 2
    local.get 0
    local.get 1
    i32.const 1
    i32.shl
    i32.add
    i32.const 16
    i32.add
    local.set 1
    local.get 5
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 1
      local.get 2
      local.get 3
      i32.add
      local.get 4
      call $fn_708
      return
    end
    local.get 4
    i32.const 0
    local.get 4
    i32.const 0
    i32.gt_s
    select
    local.set 4
    local.get 2
    local.get 3
    i32.const 1
    i32.shl
    i32.add
    local.set 3
    i32.const 0
    local.set 0
    loop  ;; label = @1
      local.get 0
      local.get 4
      i32.eq
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 0
      i32.const 1
      i32.shl
      local.set 2
      local.get 0
      i32.const 1
      i32.add
      local.set 0
      local.get 1
      local.get 2
      i32.add
      i32.load16_u
      local.get 2
      local.get 3
      i32.add
      i32.load16_u
      i32.sub
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
    end
    local.get 2)
  ;; Function 412
  (func $fn_412 (type 7) (param i32 i64) (result i64)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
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
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 1
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      i32.and
      if  ;; label = @2
        local.get 1
        i64.const 4294967295
        i64.and
        i64.const 30064771072
        i64.or
        return
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_699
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
        local.get 0
        i64.extend_i32_u
        i64.const -38654705664
        i64.or
        i64.const 25769803776
        local.get 0
        select
        return
      end
      unreachable
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i64.store offset=4 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i64.const 0)
  ;; Function 413
  (func $fn_413 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=12
      local.set 5
      local.get 3
      i32.load offset=16
      local.set 4
      local.get 3
      i32.load offset=20
      local.set 7
      local.get 3
      i32.load offset=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      local.get 5
      i32.const -1
      global.get 1
      select
      local.set 5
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
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 0
        call $fn_217
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 2
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          br_if 1 (;@2;)
          local.get 1
          i32.load offset=40
          local.tee 7
          local.get 1
          i32.load offset=20
          local.tee 2
          i32.load offset=32
          i32.add
          local.set 4
          local.get 4
          local.get 2
          i32.load offset=28
          i32.gt_u
          local.set 2
        end
        local.get 2
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 2
          local.get 1
          i32.const 20
          i32.add
          global.get 1
          select
          local.set 2
          global.get 1
          i32.eqz
          local.get 6
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 2
            local.get 1
            local.get 4
            call $fn_711
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          global.get 1
          i32.const 1
          local.get 2
          select
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 5
          local.get 1
          i32.load16_u offset=6
          i32.const 9
          i32.eq
          local.set 4
          local.get 1
          i32.load offset=36
          local.set 2
        end
        block  ;; label = @3
          local.get 4
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            loop  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 5
                local.get 7
                i32.eq
                br_if 3 (;@3;)
                local.get 5
                i32.const -2147483648
                i32.or
                local.set 4
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                local.get 4
                i32.const 39
                call $fn_127
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 4
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 4
                local.get 2
                i32.load
                i32.store
                local.get 5
                i32.const 1
                i32.add
                local.set 5
                local.get 2
                i32.const 4
                i32.add
                local.set 2
                br 1 (;@5;)
              end
            end
          end
          loop  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              local.get 7
              i32.eq
              br_if 2 (;@3;)
              local.get 5
              i32.const -2147483648
              i32.or
              local.set 4
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 4
              i32.const 7
              call $fn_127
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 4
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 4
              local.get 2
              i64.load
              i64.store
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              local.get 2
              i32.const 8
              i32.add
              local.set 2
              br 1 (;@4;)
            end
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=16
          local.tee 0
          i32.const 16
          i32.add
          local.set 5
          local.get 1
          i32.load offset=36
          local.set 2
          local.get 0
          i32.load offset=4
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 5
          local.get 2
          local.get 0
          call_indirect (type 0)
          i32.const 4
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 0
          i32.store offset=40
          local.get 1
          i64.const 0
          i64.store offset=32
          local.get 1
          local.get 1
          i32.load16_u offset=4
          i32.const 63359
          i32.and
          i32.store16 offset=4
          i32.const 0
          local.set 5
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 5
    i32.store offset=12
    local.get 3
    local.get 4
    i32.store offset=16
    local.get 3
    local.get 7
    i32.store offset=20
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i32.const 0)
  ;; Function 414
  (func $fn_414 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=4
      local.set 1
      local.get 4
      i32.load offset=8
      local.set 2
      local.get 4
      i32.load offset=12
      local.set 3
      local.get 4
      i32.load offset=16
      local.set 4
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
      block  ;; label = @2
        global.get 1
        if (result i32)  ;; label = @3
          local.get 5
        else
          i32.const 0
          local.set 4
          local.get 2
          i32.load
          i32.load
          i32.const 26
          i32.shr_u
          local.get 3
          i32.eq
        end
        global.get 1
        i32.eqz
        i32.and
        br_if 0 (;@2;)
        global.get 1
        i32.eqz
        local.get 6
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          call $fn_217
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 0
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const -1
          local.set 4
          local.get 0
          br_if 1 (;@2;)
          local.get 2
          i32.load
          local.tee 0
          i32.load
          i32.const 67108863
          i32.and
          local.set 1
          local.get 0
          local.get 3
          i32.const 26
          i32.shl
          local.get 1
          i32.or
          i32.store
          i32.const 0
          local.set 4
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 4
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
    local.get 0
    i32.store
    local.get 5
    local.get 1
    i32.store offset=4
    local.get 5
    local.get 2
    i32.store offset=8
    local.get 5
    local.get 3
    i32.store offset=12
    local.get 5
    local.get 4
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i32.const 0)
  ;; Function 415
  (func $fn_415 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 1
        i32.const 257
        i32.and
        i32.const 257
        i32.eq
        local.get 1
        i32.const 1024
        i32.and
        i32.const 0
        local.get 0
        local.get 1
        i32.xor
        i32.const 4
        i32.and
        select
        i32.or
        br_if 1 (;@1;)
        local.get 1
        i32.const 14848
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 6144
        i32.and
        i32.eqz
        local.get 0
        i32.const 48
        i32.and
        local.tee 3
        i32.const 16
        i32.eq
        i32.eq
        br_if 1 (;@1;)
        local.get 0
        i32.const 2
        i32.and
        local.get 3
        i32.const 16
        i32.eq
        i32.or
        br_if 0 (;@2;)
        local.get 1
        i32.const 514
        i32.and
        i32.const 514
        i32.eq
        br_if 1 (;@1;)
      end
      i32.const 1
      local.set 2
    end
    local.get 2)
  ;; Function 416
  (func $fn_416 (type 23) (param i32 i64 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 52
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 7
      i32.load
      local.set 0
      local.get 7
      i64.load offset=4 align=4
      local.set 1
      local.get 7
      i64.load offset=12 align=4
      local.set 2
      local.get 7
      i32.load offset=20
      local.set 3
      local.get 7
      i32.load offset=24
      local.set 4
      local.get 7
      i32.load offset=28
      local.set 5
      local.get 7
      i32.load offset=32
      local.set 8
      local.get 7
      i64.load offset=36 align=4
      local.set 10
      local.get 7
      i32.load offset=44
      local.set 9
      local.get 7
      i32.load offset=48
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
        local.tee 9
        global.set 0
        local.get 2
        i64.const -4294967296
        i64.lt_u
        local.set 8
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 8
            br_if 1 (;@3;)
            local.get 2
            i32.wrap_i64
            local.tee 8
            i32.load16_u offset=6
            i32.const 12
            i32.ne
            br_if 1 (;@3;)
            local.get 8
            i32.load8_u offset=41
            i32.const 12
            i32.ne
            br_if 1 (;@3;)
            local.get 3
            i32.eqz
            if  ;; label = @5
              local.get 9
              i64.const 12884901888
              i64.store offset=8
              local.get 9
              i32.const 8
              i32.add
              local.set 4
            end
            local.get 8
            i32.load16_s offset=42
            local.set 7
            local.get 8
            i32.load offset=36
            local.set 8
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 3
            local.get 4
            local.get 5
            local.get 7
            local.get 8
            call_indirect (type 15)
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 10
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 10
        i64.const 25769803776
        global.get 1
        select
        local.set 10
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          local.get 1
          local.get 3
          local.get 4
          call $fn_29
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 1
        end
        block  ;; label = @3
          global.get 1
          i32.const 2
          i32.eq
          local.get 3
          local.get 1
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.ne
          global.get 1
          select
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 1
            i64.const -4294967297
            i64.gt_u
            i32.and
            br_if 1 (;@3;)
            global.get 1
            i32.eqz
            local.get 6
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_20
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 6700
              i32.const 0
              call $fn_23
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            i32.const 0
            i32.store
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          i32.const 2
          i32.store
          local.get 1
          local.set 10
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 9
        i32.const 16
        i32.add
        global.set 0
        local.get 10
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
    local.get 1
    i64.store offset=4 align=4
    local.get 6
    local.get 2
    i64.store offset=12 align=4
    local.get 6
    local.get 3
    i32.store offset=20
    local.get 6
    local.get 4
    i32.store offset=24
    local.get 6
    local.get 5
    i32.store offset=28
    local.get 6
    local.get 8
    i32.store offset=32
    local.get 6
    local.get 10
    i64.store offset=36 align=4
    local.get 6
    local.get 9
    i32.store offset=44
    local.get 6
    local.get 7
    i32.store offset=48
    global.get 2
    global.get 2
    i32.load
    i32.const 52
    i32.add
    i32.store
    i64.const 0)
  ;; Function 417
  (func $fn_417 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=4
      local.set 2
      local.get 3
      i32.load offset=8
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
        local.set 4
      end
      block  ;; label = @2
        global.get 1
        i32.const 1
        local.get 3
        local.get 1
        i32.const 16384
        i32.and
        i32.eqz
        global.get 1
        select
        select
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 32768
          i32.and
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=16
          i32.load offset=148
          local.tee 1
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          i32.load8_u offset=36
          i32.const 1
          i32.and
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.const 3777
          call $fn_149
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 3
        i32.const -1
        global.get 1
        select
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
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
    local.get 2
    i32.store offset=4
    local.get 1
    local.get 3
    i32.store offset=8
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i32.const 0)
  ;; Function 418
  (func $fn_418 (type 0) (param i32 i32)
    (local i32)
    local.get 1
    local.get 0
    i32.load offset=244
    local.get 1
    i32.load offset=20
    i32.const 32
    local.get 0
    i32.load offset=232
    i32.sub
    i32.shr_u
    i32.const 2
    i32.shl
    i32.add
    local.tee 2
    i32.load
    i32.store offset=40
    local.get 2
    local.get 1
    i32.store
    local.get 0
    local.get 0
    i32.load offset=240
    i32.const 1
    i32.add
    i32.store offset=240)
  ;; Function 419
  (func $fn_419 (type 87) (param i32 i64 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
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
      local.tee 6
      i32.load
      local.set 0
      local.get 6
      i32.load offset=8
      local.set 3
      local.get 6
      i32.load offset=12
      local.set 4
      local.get 6
      i32.load offset=16
      local.set 5
      local.get 6
      i32.load offset=20
      local.set 7
      local.get 6
      i32.load offset=4
      local.set 2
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
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i64.const -4294967296
        i64.lt_u
        if  ;; label = @3
          i32.const 0
          return
        end
        local.get 1
        i32.wrap_i64
        local.tee 7
        i32.load offset=20
        local.tee 6
        i32.const 40
        i32.add
        local.set 9
        local.get 6
        i32.load offset=24
        local.get 2
        i32.and
        i32.const -1
        i32.xor
        i32.const 2
        i32.shl
        local.get 6
        i32.add
        i32.load
        local.set 6
        block  ;; label = @3
          loop  ;; label = @4
            local.get 6
            i32.eqz
            br_if 1 (;@3;)
            local.get 9
            local.get 6
            i32.const 3
            i32.shl
            i32.add
            local.tee 6
            i32.load offset=4
            local.get 2
            i32.ne
            if  ;; label = @5
              local.get 6
              i32.load
              i32.const 67108863
              i32.and
              local.set 6
              br 1 (;@4;)
            end
          end
          call $fn_47
          unreachable
        end
        local.get 5
        i32.const 7
        i32.and
        i32.const 48
        i32.or
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 7
        local.get 2
        local.get 5
        call $fn_127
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
        local.get 2
        i32.eqz
        if  ;; label = @3
          i32.const -1
          return
        end
        local.get 0
        local.get 0
        i32.load
        i32.const 1
        i32.add
        i32.store
        local.get 2
        local.get 4
        i32.store offset=4
        local.get 2
        local.get 0
        local.get 3
        i32.or
        i32.store
        i32.const 1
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
    i32.const 0)
  ;; Function 420
  (func $fn_420 (type 52) (param i32 i64 i32 i32)
    (local i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 28
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=12
      local.set 2
      local.get 5
      i32.load offset=16
      local.set 3
      local.get 5
      i64.load offset=20 align=4
      local.set 6
      local.get 5
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      local.get 6
      local.get 3
      i64.extend_i32_u
      global.get 1
      select
      local.set 6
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
        local.set 4
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 50
        local.get 6
        i32.const 1
        call $fn_31
        drop
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_52
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 6
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 58
        local.get 6
        i32.const 1
        call $fn_31
        drop
        i32.const 2
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      return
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
    local.get 6
    i64.store offset=20 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store)
  ;; Function 421
  (func $fn_421 (type 1) (param i32 i32 i32) (result i32)
    (local i64 i64 i64 i32 i32 i32 i32 i32 i32 i32 i32 f64 f64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 52
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 6
      i32.load
      local.set 0
      local.get 6
      i32.load offset=8
      local.set 2
      local.get 6
      i64.load offset=12 align=4
      local.set 3
      local.get 6
      i32.load offset=20
      local.set 7
      local.get 6
      i64.load offset=24 align=4
      local.set 4
      local.get 6
      i32.load offset=32
      local.set 9
      local.get 6
      i32.load offset=36
      local.set 10
      local.get 6
      i32.load offset=40
      local.set 11
      local.get 6
      i32.load offset=44
      local.set 12
      local.get 6
      i32.load offset=48
      local.set 13
      local.get 6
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
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 16
        i32.sub
        local.tee 12
        i64.load
        local.set 4
        local.get 1
        i32.const 8
        i32.sub
        local.tee 13
        i64.load
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 4
        i32.const 1
        call $fn_182
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 4
      end
      block  ;; label = @2
        global.get 1
        i32.const 1
        local.get 1
        local.get 4
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        global.get 1
        select
        local.tee 1
        select
        i32.eqz
        br_if 0 (;@2;)
        global.get 1
        i32.eqz
        local.get 8
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          i32.const 1
          call $fn_182
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 3
        end
        local.get 1
        local.get 3
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        global.get 1
        select
        local.set 1
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            if (result i32)  ;; label = @5
              local.get 10
            else
              local.get 1
              br_if 2 (;@3;)
              local.get 4
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              local.tee 1
              i32.const 8
              i32.sub
              i32.const -17
              i32.lt_u
              local.set 7
              i32.const 8
              local.get 1
              local.get 7
              select
              local.tee 9
              i32.const 5
              i32.add
              local.tee 1
              i32.const -2
              i32.lt_u
              local.get 3
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              local.tee 11
              i32.const 8
              i32.sub
              i32.const -17
              i32.lt_u
              local.set 7
              i32.const 8
              local.get 11
              local.get 7
              select
              local.tee 7
              i32.const 5
              i32.add
              local.tee 10
              i32.const -2
              i32.lt_u
              i32.or
              i32.eqz
            end
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                block (result i32)  ;; label = @7
                  local.get 7
                  i32.const -7
                  i32.ne
                  local.tee 7
                  local.get 9
                  i32.const -7
                  i32.ne
                  i32.or
                  i32.eqz
                  if  ;; label = @8
                    local.get 4
                    i32.wrap_i64
                    local.get 3
                    i32.wrap_i64
                    local.tee 7
                    call $fn_517
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 3
                  i32.const 0
                  call $fn_714
                end
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 4
                call $fn_20
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
                call $fn_20
                i32.const 3
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        i32.const 161
                        i32.sub
                        br_table 0 (;@10;) 1 (;@9;) 2 (;@8;) 3 (;@7;)
                      end
                      local.get 1
                      i32.const 31
                      i32.shr_u
                      local.set 0
                      br 5 (;@4;)
                    end
                    local.get 1
                    i32.const 0
                    i32.le_s
                    local.set 0
                    br 4 (;@4;)
                  end
                  local.get 1
                  i32.const 0
                  i32.gt_s
                  local.set 0
                  br 3 (;@4;)
                end
                local.get 1
                i32.const -1
                i32.xor
                i32.const 31
                i32.shr_u
                local.set 0
                br 2 (;@4;)
              end
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 9
                                  br_table 0 (;@15;) 0 (;@15;) 0 (;@15;) 3 (;@12;) 3 (;@12;) 3 (;@12;) 3 (;@12;) 2 (;@13;) 0 (;@15;) 1 (;@14;)
                                end
                                local.get 7
                                i32.const 8
                                i32.le_u
                                i32.const 0
                                i32.const 1
                                local.get 7
                                i32.shl
                                i32.const 263
                                i32.and
                                select
                                br_if 9 (;@5;)
                                local.get 9
                                i32.const 7
                                i32.ne
                                local.get 10
                                i32.const -2
                                i32.lt_u
                                i32.or
                                local.tee 9
                                br_if 2 (;@12;)
                                br 6 (;@8;)
                              end
                              local.get 9
                              i32.const -9
                              i32.ne
                              br_if 1 (;@12;)
                            end
                            local.get 10
                            i32.const -3
                            i32.gt_u
                            local.tee 9
                            br_if 2 (;@10;)
                          end
                          local.get 7
                          i32.const 7
                          i32.ne
                          local.tee 9
                          local.get 7
                          i32.const -9
                          i32.ne
                          i32.and
                          i32.eqz
                          local.tee 7
                          local.get 1
                          i32.const -2
                          i32.ge_u
                          i32.and
                          local.tee 1
                          br_if 2 (;@9;)
                        end
                        global.get 1
                        i32.eqz
                        local.get 8
                        i32.const 4
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 4
                          call $fn_111
                          i32.const 4
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 4
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 4
                          i64.const -4294967296
                          i64.and
                          i64.const 25769803776
                          i64.eq
                          local.tee 1
                          br_if 9 (;@2;)
                        end
                        global.get 1
                        i32.eqz
                        local.get 8
                        i32.const 5
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 3
                          call $fn_111
                          i32.const 5
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 3
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 3
                          i64.const -4294967296
                          i64.and
                          i64.const 25769803776
                          i64.eq
                          br_if 8 (;@3;)
                          local.get 3
                          i64.const 32
                          i64.shr_u
                          i32.wrap_i64
                          local.set 11
                          br 5 (;@6;)
                        end
                      end
                      global.get 1
                      i32.eqz
                      local.get 1
                      i32.const -2
                      i32.lt_u
                      i32.and
                      br_if 1 (;@8;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 8
                    i32.const 6
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 4
                      call $fn_330
                      i32.const 6
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 4
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 4
                      i64.const 32
                      i64.shr_u
                      local.tee 5
                      i64.const 7
                      i64.ne
                      local.get 5
                      i32.wrap_i64
                      i32.const -9
                      i32.ne
                      local.tee 7
                      i32.and
                      br_if 2 (;@7;)
                      local.get 10
                      i32.const -2
                      i32.lt_u
                      br_if 3 (;@6;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 7
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    call $fn_330
                    i32.const 7
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 3
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i64.const 32
                    i64.shr_u
                    local.tee 5
                    i32.wrap_i64
                    local.tee 11
                    i32.const 7
                    i32.eq
                    local.get 5
                    i64.const 4294967287
                    i64.eq
                    local.tee 7
                    i32.or
                    br_if 2 (;@6;)
                  end
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 8
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 4
                  call $fn_20
                  i32.const 8
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 9
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 3
                  call $fn_20
                  i32.const 9
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 0
                  br 3 (;@4;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 4
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.tee 1
                i32.const 8
                i32.sub
                i32.const -17
                i32.lt_u
                local.set 7
                block  ;; label = @7
                  i32.const 8
                  local.get 1
                  local.get 7
                  select
                  local.tee 9
                  i32.const -9
                  i32.eq
                  local.get 9
                  i32.const 7
                  i32.eq
                  local.tee 7
                  i32.or
                  br_if 0 (;@7;)
                  i32.const 8
                  local.get 11
                  local.get 11
                  i32.const 8
                  i32.sub
                  i32.const -17
                  i32.lt_u
                  select
                  local.tee 7
                  i32.const -9
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 7
                  i32.const 7
                  i32.ne
                  br_if 2 (;@5;)
                end
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 10
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 2
                local.get 4
                local.get 3
                call $fn_713
                i32.const 10
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 0
              end
              global.get 1
              i32.eqz
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i64.const 9221120279990763520
              i64.add
              f64.reinterpret_i64
              local.get 3
              i32.wrap_i64
              f64.convert_i32_s
              local.get 7
              i32.const 8
              i32.eq
              select
              local.set 14
              local.get 4
              i64.const 9221120279990763520
              i64.add
              local.tee 3
              f64.reinterpret_i64
              local.get 4
              i32.wrap_i64
              f64.convert_i32_s
              local.get 9
              i32.const 8
              i32.eq
              select
              local.set 15
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.const 161
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 2 (;@7;) 3 (;@6;)
                    end
                    local.get 14
                    local.get 15
                    f64.gt
                    local.set 0
                    br 4 (;@4;)
                  end
                  local.get 14
                  local.get 15
                  f64.ge
                  local.set 0
                  br 3 (;@4;)
                end
                local.get 14
                local.get 15
                f64.lt
                local.set 0
                br 2 (;@4;)
              end
              local.get 14
              local.get 15
              f64.le
              local.set 0
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 12
            local.get 0
            i64.extend_i32_u
            i64.const 4294967296
            i64.or
            i64.store
            i32.const 0
            return
          end
        end
        local.get 3
        local.get 4
        global.get 1
        select
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.const 11
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 3
        call $fn_20
        i32.const 11
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 12
        i64.const 12884901888
        i64.store
        local.get 13
        i64.const 12884901888
        i64.store
        i32.const -1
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
    local.get 1
    i32.store offset=4
    local.get 6
    local.get 2
    i32.store offset=8
    local.get 6
    local.get 3
    i64.store offset=12 align=4
    local.get 6
    local.get 7
    i32.store offset=20
    local.get 6
    local.get 4
    i64.store offset=24 align=4
    local.get 6
    local.get 9
    i32.store offset=32
    local.get 6
    local.get 10
    i32.store offset=36
    local.get 6
    local.get 11
    i32.store offset=40
    local.get 6
    local.get 12
    i32.store offset=44
    local.get 6
    local.get 13
    i32.store offset=48
    global.get 2
    global.get 2
    i32.load
    i32.const 52
    i32.add
    i32.store
    i32.const 0)
  ;; Function 422
  (func $fn_422 (type 63) (param i64 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.wrap_i64
      local.tee 4
      i32.load16_u offset=6
      i32.const 12
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=36
      local.get 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      local.get 4
      i32.load16_s offset=42
      i32.eq
      local.set 3
    end
    local.get 3)
  ;; Function 423
  (func $fn_423 (type 6) (param i32 i32 i32)
    (local i32 i32 i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 28
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=12
      local.set 4
      local.get 3
      i32.load offset=16
      local.set 5
      local.get 3
      i64.load offset=20 align=4
      local.set 7
      local.get 3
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
        local.set 6
      end
      loop  ;; label = @2
        local.get 5
        local.get 2
        local.get 4
        i32.ne
        global.get 1
        select
        local.tee 5
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            i32.const 3
            i32.shl
            local.get 1
            i32.add
            local.tee 5
            i64.load
            local.set 7
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 7
            call $fn_20
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.add
            local.set 4
            br 2 (;@2;)
          end
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 0
        i32.const 16
        i32.add
        local.set 2
        local.get 0
        i32.load offset=4
        local.set 0
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 2
        local.get 1
        local.get 0
        call_indirect (type 0)
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      return
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 4
    i32.store offset=12
    local.get 3
    local.get 5
    i32.store offset=16
    local.get 3
    local.get 7
    i64.store offset=20 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store)
  ;; Function 424
  (func $fn_424 (type 31) (param i32 i64 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64)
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
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i64.load offset=12 align=4
      local.set 2
      local.get 5
      i32.load offset=20
      local.set 3
      local.get 5
      i32.load offset=24
      local.set 4
      local.get 5
      i32.load offset=28
      local.set 6
      local.get 5
      i32.load offset=32
      local.set 7
      local.get 5
      i32.load offset=36
      local.set 8
      local.get 5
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
        local.set 9
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 7
        global.set 0
        local.get 2
        i64.const 32
        i64.shr_u
        i64.const 4294967291
        i64.sub
        i64.const -3
        i64.le_u
        local.set 6
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          if  ;; label = @4
            local.get 2
            i64.const -38654705664
            i64.lt_u
            br_if 2 (;@2;)
            local.get 2
            i32.wrap_i64
            local.tee 0
            i32.load
            i32.const 1
            i32.add
            local.set 3
            local.get 0
            local.get 3
            i32.store
            br 2 (;@2;)
          end
          local.get 7
          i32.const 12
          i32.add
          local.set 6
        end
        global.get 1
        i32.eqz
        local.get 9
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          local.get 2
          call $fn_226
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 6
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          i32.eqz
          if  ;; label = @4
            i64.const 25769803776
            local.set 2
            br 2 (;@2;)
          end
          local.get 7
          i32.load offset=12
          local.set 8
        end
        global.get 1
        i32.eqz
        local.get 9
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 6
          local.get 8
          i32.const 21339
          local.get 3
          local.get 4
          call $fn_729
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 2
        end
        global.get 1
        i32.eqz
        local.get 9
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          call $fn_82
          i32.const 2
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
        local.get 7
        i32.const 16
        i32.add
        global.set 0
        local.get 2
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
    local.get 0
    i32.store
    local.get 5
    local.get 1
    i64.store offset=4 align=4
    local.get 5
    local.get 2
    i64.store offset=12 align=4
    local.get 5
    local.get 3
    i32.store offset=20
    local.get 5
    local.get 4
    i32.store offset=24
    local.get 5
    local.get 6
    i32.store offset=28
    local.get 5
    local.get 7
    i32.store offset=32
    local.get 5
    local.get 8
    i32.store offset=36
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i64.const 0)
  ;; Function 425
  ;; Initial table slot: 289
  (func $fn_425 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 60
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=12
      local.set 2
      local.get 5
      i32.load offset=16
      local.set 3
      local.get 5
      i32.load offset=20
      local.set 4
      local.get 5
      i64.load offset=24 align=4
      local.set 8
      local.get 5
      i32.load offset=32
      local.set 6
      local.get 5
      i64.load offset=36 align=4
      local.set 9
      local.get 5
      i64.load offset=44 align=4
      local.set 11
      local.get 5
      i64.load offset=52 align=4
      local.set 12
      local.get 5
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        i64.const 25769803776
        local.set 8
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_80
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 6
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          br_if 1 (;@2;)
          local.get 3
          i64.load
          local.set 9
          local.get 3
          i64.load offset=8
          local.tee 11
          i64.const 32
          i64.shr_u
          local.tee 12
          i64.const 3
          i64.ne
          local.set 3
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            block  ;; label = @5
              local.get 3
              if  ;; label = @6
                local.get 4
                i32.const 2
                i32.eq
                local.tee 3
                br_if 3 (;@3;)
                local.get 12
                i64.const 2
                i64.eq
                local.tee 3
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
              local.get 4
              i32.const 2
              i32.eq
              local.tee 3
              br_if 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 9
            i32.const 0
            i32.const 0
            call $fn_29
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 8
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 3
        local.get 2
        i32.const 12
        i32.add
        global.get 1
        select
        local.set 3
        global.get 1
        i32.eqz
        local.get 7
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          local.get 11
          call $fn_536
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 3
        end
        block  ;; label = @3
          global.get 1
          if (result i32)  ;; label = @4
            local.get 4
          else
            local.get 3
            i32.eqz
            br_if 2 (;@2;)
            local.get 2
            i32.load offset=12
            local.set 6
            local.get 4
            i32.const 1
            i32.and
          end
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 7
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 9
              local.get 6
              local.get 3
              call $fn_339
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 8
            end
            global.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 9
            local.get 6
            local.get 3
            call $fn_29
            i32.const 4
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 8
          end
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          local.get 6
          call $fn_423
          i32.const 5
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
        local.get 8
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
    local.get 0
    i32.store
    local.get 5
    local.get 1
    i64.store offset=4 align=4
    local.get 5
    local.get 2
    i32.store offset=12
    local.get 5
    local.get 3
    i32.store offset=16
    local.get 5
    local.get 4
    i32.store offset=20
    local.get 5
    local.get 8
    i64.store offset=24 align=4
    local.get 5
    local.get 6
    i32.store offset=32
    local.get 5
    local.get 9
    i64.store offset=36 align=4
    local.get 5
    local.get 11
    i64.store offset=44 align=4
    local.get 5
    local.get 12
    i64.store offset=52 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i64.const 0)
  ;; Function 426
  (func $fn_426 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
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
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=4
      local.set 1
      local.get 5
      i32.load offset=8
      local.set 2
      local.get 5
      i32.load offset=12
      local.set 3
      local.get 5
      i32.load offset=16
      local.set 5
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
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          if (result i32)  ;; label = @4
            local.get 7
          else
            local.get 1
            i32.load offset=8
            i32.load offset=32
            local.tee 5
            i32.load offset=32
            local.set 4
            block (result i32)  ;; label = @5
              local.get 3
              if  ;; label = @6
                local.get 4
                local.get 2
                i32.const 12
                i32.mul
                i32.add
                local.set 3
                i32.const 16
                br 1 (;@5;)
              end
              local.get 4
              local.get 2
              i32.const 12
              i32.mul
              i32.add
              local.get 5
              i32.load16_u offset=40
              i32.const 12
              i32.mul
              i32.add
              local.set 3
              i32.const 20
            end
            local.set 4
            local.get 3
            i32.load8_u offset=8
            i32.const 4
            i32.and
          end
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.load16_u offset=10
              local.tee 3
              local.get 5
              i32.load16_u offset=48
              i32.ge_u
              br_if 2 (;@3;)
              local.get 1
              local.get 4
              i32.add
              i32.load
              local.get 2
              i32.const 3
              i32.shl
              i32.add
              local.set 5
              local.get 1
              i32.load offset=24
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 2
              if  ;; label = @6
                local.get 5
                local.get 2
                i32.load offset=16
                i32.ne
                br_if 4 (;@2;)
                local.get 2
                local.get 2
                i32.load
                i32.const 1
                i32.add
                i32.store
                local.get 2
                return
              end
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 32
              call $fn_40
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 2
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.eqz
              if  ;; label = @6
                i32.const 0
                return
              end
              local.get 2
              i32.const 1
              i32.store
              local.get 0
              i32.load offset=16
              local.set 0
              local.get 2
              local.get 2
              i32.load8_u offset=4
              i32.const 224
              i32.and
              i32.const 3
              i32.or
              i32.store8 offset=4
              local.get 0
              i32.load offset=80
              local.tee 4
              local.get 2
              i32.const 8
              i32.add
              local.tee 7
              i32.store offset=4
              local.get 2
              local.get 0
              i32.const 80
              i32.add
              i32.store offset=12
              local.get 2
              local.get 4
              i32.store offset=8
              local.get 0
              local.get 7
              i32.store offset=80
              local.get 2
              local.get 1
              i32.store offset=28
              local.get 2
              local.get 3
              i32.store16 offset=24
              local.get 2
              i32.const 0
              i32.store8 offset=7
              local.get 2
              i32.const 0
              i32.store16 offset=5 align=1
              local.get 1
              i32.load offset=24
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              local.get 2
              i32.store
              local.get 1
              i32.load8_u offset=36
              i32.const 4
              i32.and
              if  ;; label = @6
                local.get 1
                i32.const 56
                i32.sub
                local.tee 0
                i32.load
                i32.const 1
                i32.add
                local.set 1
                local.get 0
                local.get 1
                i32.store
              end
              local.get 2
              local.get 5
              i32.store offset=16
              local.get 2
              return
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const 17924
            i32.const 18527
            i32.const 16632
            i32.const 13691
            call $host_b
            unreachable
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const 5576
          i32.const 18527
          i32.const 16634
          i32.const 13691
          call $host_b
          unreachable
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 14183
        i32.const 18527
        i32.const 16638
        i32.const 13691
        call $host_b
        unreachable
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
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 3
    i32.store offset=12
    local.get 4
    local.get 5
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i32.const 0)
  ;; Function 427
  (func $fn_427 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 28
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i64.load offset=8 align=4
      local.set 5
      local.get 2
      i32.load offset=16
      local.set 3
      local.get 2
      i64.load offset=20 align=4
      local.set 6
      local.get 2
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
        local.set 4
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_721
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
        i64.const -4294967296
        i64.and
        local.tee 6
        i64.const 12884901888
        i64.ne
        local.set 1
      end
      i32.const 0
      local.get 3
      local.get 1
      global.get 1
      select
      local.tee 3
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if (result i32)  ;; label = @2
        global.get 1
        i32.const 2
        i32.eq
        local.get 1
        local.get 6
        i64.const 25769803776
        i64.ne
        global.get 1
        select
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 4
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 5
            call $fn_20
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const 1
            return
          end
        end
        local.get 0
        i32.const -1
        global.get 1
        select
      else
        local.get 0
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.eqz
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      i32.and
      select
      local.set 0
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        return
      end
      unreachable
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i32.store offset=4
    local.get 2
    local.get 5
    i64.store offset=8 align=4
    local.get 2
    local.get 3
    i32.store offset=16
    local.get 2
    local.get 6
    i64.store offset=20 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i32.const 0)
  ;; Function 428
  (func $fn_428 (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 2
    i32.const 39406
    i32.add
    i32.load8_u
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        local.get 2
        i32.const 1
        i32.sub
        i32.and
        br_if 0 (;@2;)
        local.get 2
        i32.clz
        local.tee 5
        i32.const 31
        i32.eq
        br_if 0 (;@2;)
        i32.const 31
        local.get 5
        i32.sub
        local.tee 6
        local.get 7
        i32.mul
        local.set 8
        local.get 3
        local.set 5
        loop  ;; label = @3
          local.get 0
          local.get 5
          local.get 5
          local.get 7
          local.get 5
          local.get 7
          i32.lt_s
          select
          local.tee 2
          i32.sub
          local.tee 5
          i32.add
          local.get 1
          i64.load32_u offset=4
          local.get 6
          local.get 2
          call $fn_576
          local.get 5
          i32.eqz
          br_if 2 (;@1;)
          local.get 1
          local.get 8
          i32.const 2
          call $fn_345
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 2
      i32.const 2
      i32.shl
      i32.const 39448
      i32.add
      local.set 11
      local.get 2
      i32.const 10
      i32.ne
      local.set 12
      local.get 3
      local.set 9
      loop  ;; label = @2
        local.get 9
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load
        local.set 6
        local.get 11
        i32.load
        local.tee 10
        i64.extend_i32_u
        local.set 13
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 6
          i32.const 1
          i32.sub
          local.tee 8
          i32.const 0
          i32.lt_s
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 6
            i32.const 2
            i32.shl
            i32.add
            local.tee 6
            local.get 6
            i32.load
            local.tee 6
            i64.extend_i32_u
            local.get 5
            i64.extend_i32_u
            i64.const 32
            i64.shl
            i64.or
            local.get 13
            i64.div_u
            i32.wrap_i64
            local.tee 5
            i32.store
            local.get 6
            local.get 5
            local.get 10
            i32.mul
            i32.sub
            local.set 5
            local.get 8
            local.set 6
            br 1 (;@3;)
          end
        end
        local.get 1
        call $fn_360
        local.get 0
        local.get 9
        local.get 9
        local.get 7
        local.get 7
        local.get 9
        i32.gt_s
        select
        local.tee 6
        i32.sub
        local.tee 9
        i32.add
        local.set 10
        local.get 12
        i32.eqz
        if  ;; label = @3
          local.get 10
          local.get 5
          local.get 6
          call $fn_577
          br 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 6
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 10
          local.get 6
          i32.const 1
          i32.sub
          local.tee 6
          i32.add
          i32.const 48
          i32.const 87
          local.get 5
          local.get 5
          local.get 2
          i32.div_u
          local.tee 5
          local.get 2
          i32.mul
          i32.sub
          local.tee 8
          i32.const 10
          i32.lt_s
          select
          local.get 8
          i32.add
          i32.store8
          br 0 (;@3;)
        end
        unreachable
      end
      unreachable
    end
    local.get 3
    local.get 4
    i32.ne
    if (result i32)  ;; label = @1
      local.get 0
      local.get 4
      i32.add
      local.set 1
      local.get 3
      local.get 4
      i32.sub
      local.tee 0
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.add
        local.get 1
        local.get 0
        memory.copy
      end
      local.get 1
      i32.const 46
      i32.store8
      local.get 3
      i32.const 1
      i32.add
    else
      local.get 4
    end)
  ;; Function 429
  (func $fn_429 (type 13) (param i32 i32) (result i64)
    (local i64 i64 i32)
    i64.const 1
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          br_table 2 (;@1;) 1 (;@2;) 0 (;@3;)
        end
        local.get 0
        i32.const 5
        i32.ne
        local.get 0
        i32.const 10
        i32.ne
        i32.and
        local.get 1
        i32.const 17
        i32.gt_u
        i32.or
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 2
          i32.shl
          i32.const 39900
          i32.add
          i64.load32_u
          local.set 2
          local.get 1
          i32.const 14
          i32.ge_u
          if (result i64)  ;; label = @4
            local.get 1
            i32.const 39958
            i32.add
            i64.load8_u
            i64.const 32
            i64.shl
            local.get 2
            i64.or
          else
            local.get 2
          end
          local.get 1
          i32.const 0
          local.get 0
          i32.const 10
          i32.eq
          select
          i64.extend_i32_u
          i64.shl
          return
        end
        i32.const 30
        local.get 1
        i32.clz
        i32.sub
        local.set 4
        local.get 0
        i64.extend_i32_u
        local.tee 3
        local.set 2
        loop  ;; label = @3
          local.get 4
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 2
          local.get 2
          i64.mul
          local.get 3
          i64.const 1
          local.get 1
          local.get 4
          i32.shr_u
          i32.const 1
          i32.and
          select
          i64.mul
          local.set 2
          local.get 4
          i32.const 1
          i32.sub
          local.set 4
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 0
      i64.extend_i32_u
      local.set 2
    end
    local.get 2)
  ;; Function 430
  (func $fn_430 (type 9) (param i32)
    (local i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 16
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 1
      i32.load
      local.set 0
      local.get 1
      i32.load offset=4
      local.set 3
      local.get 1
      i32.load offset=8
      local.set 4
      local.get 1
      i32.load offset=12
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
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load
        i32.load offset=16
        local.tee 3
        i32.const 16
        i32.add
        local.set 4
        local.get 0
        i32.load offset=4
        local.set 1
        local.get 3
        i32.load offset=4
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 2
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 4
        local.get 1
        local.get 3
        call_indirect (type 0)
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=12
        local.get 0
        i64.const 0
        i64.store offset=4 align=4
        local.get 0
        i32.const -1
        i32.store offset=20
      end
      return
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 3
    i32.store offset=4
    local.get 2
    local.get 4
    i32.store offset=8
    local.get 2
    local.get 1
    i32.store offset=12
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store)
  ;; Function 431
  (func $fn_431 (type 3) (param i32 i32) (result i32)
    (local i32)
    block (result i32)  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 1
        i32.const 127
        i32.le_u
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.store8
          local.get 0
          i32.const 1
          i32.add
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 1
          i32.const 2047
          i32.le_u
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 6
            i32.shr_u
            i32.const 192
            i32.or
            i32.store8
            local.get 0
            local.set 2
            br 1 (;@3;)
          end
          block (result i32)  ;; label = @4
            local.get 1
            i32.const 65535
            i32.le_u
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 12
              i32.shr_u
              i32.const 224
              i32.or
              i32.store8
              local.get 0
              i32.const 1
              i32.add
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 1
              i32.const 2097151
              i32.le_u
              if  ;; label = @6
                local.get 0
                local.get 1
                i32.const 18
                i32.shr_u
                i32.const 240
                i32.or
                i32.store8
                local.get 0
                local.set 2
                br 1 (;@5;)
              end
              block (result i32)  ;; label = @6
                local.get 1
                i32.const 67108863
                i32.le_u
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  i32.const 24
                  i32.shr_u
                  i32.const 248
                  i32.or
                  i32.store8
                  local.get 0
                  i32.const 1
                  i32.add
                  br 1 (;@6;)
                end
                i32.const 0
                local.get 1
                i32.const 0
                i32.lt_s
                br_if 5 (;@1;)
                drop
                local.get 0
                local.get 1
                i32.const 30
                i32.shr_u
                i32.const 252
                i32.or
                i32.store8
                local.get 0
                local.get 1
                i32.const 24
                i32.shr_u
                i32.const 63
                i32.and
                i32.const 128
                i32.or
                i32.store8 offset=1
                local.get 0
                i32.const 2
                i32.add
              end
              local.tee 2
              local.get 1
              i32.const 18
              i32.shr_u
              i32.const 63
              i32.and
              i32.const 128
              i32.or
              i32.store8
            end
            local.get 2
            local.get 1
            i32.const 12
            i32.shr_u
            i32.const 63
            i32.and
            i32.const 128
            i32.or
            i32.store8 offset=1
            local.get 2
            i32.const 2
            i32.add
          end
          local.tee 2
          local.get 1
          i32.const 6
          i32.shr_u
          i32.const 63
          i32.and
          i32.const 128
          i32.or
          i32.store8
        end
        local.get 2
        local.get 1
        i32.const 63
        i32.and
        i32.const 128
        i32.or
        i32.store8 offset=1
        local.get 2
        i32.const 2
        i32.add
      end
      local.get 0
      i32.sub
    end)
  ;; Function 432
  (func $fn_432 (type 6) (param i32 i32 i32)
    (local i32 i64)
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
      local.tee 1
      i32.load
      local.set 0
      local.get 1
      i32.load offset=8
      local.set 2
      local.get 1
      i64.load offset=12 align=4
      local.set 4
      local.get 1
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
        local.set 3
      end
      local.get 2
      local.get 2
      i32.const 4
      i32.shr_u
      i32.const 1
      i32.sub
      global.get 1
      select
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  br_table 0 (;@7;) 2 (;@5;) 3 (;@4;) 4 (;@3;)
                end
                local.get 1
                i32.load
                local.set 2
              end
              local.get 2
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 4
                local.get 2
                i64.extend_i32_u
                i64.const -4294967296
                i64.or
                global.get 1
                select
                local.set 4
                global.get 1
                i32.eqz
                local.get 3
                i32.eqz
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 4
                  call $fn_35
                  i32.const 0
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.load offset=4
                local.tee 1
                i32.eqz
                br_if 4 (;@2;)
                local.get 1
                i64.extend_i32_u
                i64.const -4294967296
                i64.or
                local.set 4
              end
              global.get 1
              i32.eqz
              local.get 3
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 4
                call $fn_35
                i32.const 1
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                return
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.load
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 3
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_142
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              return
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.load
            local.set 0
          end
          global.get 1
          i32.eqz
          local.get 3
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            call $fn_764
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            return
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i64.load
          local.set 4
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 4
          call $fn_35
          i32.const 4
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      return
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 4
    i64.store offset=12 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store)
  ;; Function 433
  (func $fn_433 (type 0) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 16
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=4
      local.set 1
      local.get 2
      i32.load offset=8
      local.set 3
      local.get 2
      i32.load offset=12
      local.set 2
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
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load offset=8
        local.tee 3
        i32.const -1073741824
        i32.ge_u
        local.set 2
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            block  ;; label = @5
              local.get 2
              if  ;; label = @6
                local.get 0
                i32.load offset=56
                local.set 6
                local.get 1
                i32.load offset=12
                local.set 5
                br 1 (;@5;)
              end
              local.get 0
              i32.load offset=56
              local.tee 6
              local.get 0
              i32.load offset=52
              local.get 3
              local.get 0
              i32.load offset=36
              i32.const 1
              i32.sub
              i32.and
              i32.const 2
              i32.shl
              i32.add
              local.tee 2
              i32.load
              local.tee 5
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 3
              local.get 1
              i32.eq
              if  ;; label = @6
                local.get 2
                local.get 3
                i32.load offset=12
                i32.store
                br 1 (;@5;)
              end
              loop  ;; label = @6
                local.get 3
                local.set 2
                local.get 5
                i32.eqz
                br_if 3 (;@3;)
                local.get 6
                local.get 2
                i32.load offset=12
                local.tee 5
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.tee 3
                local.get 1
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 2
              local.get 3
              i32.load offset=12
              i32.store offset=12
            end
            local.get 6
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            local.get 0
            i32.load offset=60
            i32.const 1
            i32.shl
            i32.const 1
            i32.or
            i32.store
            local.get 0
            local.get 5
            i32.store offset=60
            local.get 1
            i32.load offset=8
            local.tee 3
            i32.const -1073741824
            i32.ge_u
            local.get 3
            i32.const 1073741823
            i32.and
            i32.const 1
            i32.sub
            i32.const 1073741822
            i32.lt_u
            i32.and
            i32.eqz
            local.set 2
          end
          local.get 2
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 16
              i32.add
              local.set 3
              local.get 0
              i32.load offset=4
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 3
              local.get 1
              local.get 2
              call_indirect (type 0)
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=40
            local.tee 0
            i32.const 1
            i32.sub
            i32.store offset=40
            local.get 0
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            return
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const 22403
          i32.const 18527
          i32.const 2966
          i32.const 6497
          call $host_b
          unreachable
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 22197
        i32.const 18527
        i32.const 2992
        i32.const 6497
        call $host_b
        unreachable
      end
      return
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
    i32.store offset=4
    local.get 4
    local.get 3
    i32.store offset=8
    local.get 4
    local.get 2
    i32.store offset=12
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store)
  ;; Function 434
  (func $fn_434 (type 33) (param i64) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.wrap_i64
      local.tee 2
      i32.load16_u offset=6
      call $fn_256
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=32
      local.set 1
    end
    local.get 1)
  ;; Function 435
  ;; Direct callers in the API: QTS_bjson_decode
  (func $fn_435 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 16
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=4
      local.set 1
      local.get 3
      i32.load offset=8
      local.set 4
      local.get 3
      i32.load offset=12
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
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 3
        global.set 0
        local.get 3
        i32.const 12
        i32.add
        local.get 1
        call $fn_712
        i32.eqz
        local.set 4
      end
      block (result i32)  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            br_if 1 (;@3;)
            local.get 3
            i32.load offset=12
            local.tee 4
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 2
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_400
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          local.get 4
          i32.const -2147483648
          i32.or
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 2
        i32.const 1
        i32.eq
        i32.or
        if (result i32)  ;; label = @3
          local.get 0
          local.get 1
          i32.const 1
          call $fn_327
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        else
          local.get 1
        end
      end
      local.set 1
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.const 16
        i32.add
        global.set 0
        local.get 1
        return
      end
      unreachable
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i32.store offset=4
    local.get 2
    local.get 4
    i32.store offset=8
    local.get 2
    local.get 3
    i32.store offset=12
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i32.const 0)
