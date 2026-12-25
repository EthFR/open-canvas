  ;; Function 1000
  ;; Initial table slot: 220
  (func $fn_1000 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 56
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
      i32.load offset=24
      local.set 6
      local.get 5
      i64.load offset=28 align=4
      local.set 9
      local.get 5
      i32.load offset=36
      local.set 8
      local.get 5
      i64.load offset=40 align=4
      local.set 10
      local.get 5
      i64.load offset=48 align=4
      local.set 11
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
        i32.const 32
        i32.sub
        local.tee 2
        global.set 0
        block  ;; label = @3
          local.get 1
          i64.const -4294967296
          i64.lt_u
          br_if 0 (;@3;)
          local.get 1
          i32.wrap_i64
          local.tee 6
          i32.load16_u offset=6
          i32.const 59
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=32
          local.set 8
        end
        local.get 2
        i32.const 16
        i32.add
        local.set 6
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 6
        call $fn_288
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
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 9
        i64.const 25769803776
        i64.ne
        local.set 6
      end
      block  ;; label = @2
        local.get 6
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 6
          local.get 8
          i32.eqz
          global.get 1
          select
          local.tee 6
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 7
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 6576
              i32.const 0
              call $fn_23
              i32.const 1
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=16
              local.tee 3
              i64.load offset=136
              local.set 9
              local.get 3
              i64.const 17179869184
              i64.store offset=136
              local.get 2
              local.get 9
              i64.store offset=8
              local.get 2
              i64.load offset=24
              local.set 9
              local.get 2
              i32.const 8
              i32.add
              local.set 3
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 9
              i64.const 12884901888
              i32.const 1
              local.get 3
              call $fn_29
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 10
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i64.load offset=8
              local.set 11
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 11
              call $fn_20
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 10
              call $fn_20
              i32.const 4
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i64.load offset=16
              local.set 10
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 5
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 10
              call $fn_20
              i32.const 5
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 6
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 9
              call $fn_20
              i32.const 6
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 7
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 48
            call $fn_64
            i32.const 7
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 6
          end
          local.get 6
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 6
              local.get 4
              i32.store offset=8
              local.get 3
              i64.load
              local.tee 9
              i64.const -38654705664
              i64.ge_u
              if  ;; label = @6
                local.get 9
                i32.wrap_i64
                local.tee 3
                i32.load
                i32.const 1
                i32.add
                local.set 4
                local.get 3
                local.get 4
                i32.store
              end
              local.get 6
              local.get 9
              i64.store offset=16
              local.get 1
              i64.const -38654705664
              i64.ge_u
              if  ;; label = @6
                local.get 1
                i32.wrap_i64
                local.tee 3
                i32.load
                i32.const 1
                i32.add
                local.set 4
                local.get 3
                local.get 4
                i32.store
              end
              local.get 6
              local.get 1
              i64.store offset=24
              local.get 6
              local.get 2
              i64.load offset=16
              i64.store offset=32
              local.get 6
              local.get 2
              i64.load offset=24
              local.tee 9
              i64.store offset=40
              local.get 8
              i32.load offset=12
              local.tee 3
              local.get 6
              i32.store offset=4
              local.get 6
              local.get 8
              i32.const 12
              i32.add
              i32.store offset=4
              local.get 6
              local.get 3
              i32.store
              local.get 8
              local.get 6
              i32.store offset=12
              local.get 8
              i32.load offset=4
              i32.const 3
              i32.eq
              br_if 3 (;@2;)
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 8
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 8
              call $fn_647
              i32.const 8
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i64.load offset=16
            local.set 9
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 9
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 9
            call $fn_20
            i32.const 9
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i64.load offset=24
            local.set 9
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 10
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 9
            call $fn_20
            i32.const 10
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 11
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_20
            i32.const 11
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        local.get 1
        i64.const 25769803776
        global.get 1
        select
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 32
        i32.add
        global.set 0
        local.get 1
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
    local.get 6
    i32.store offset=24
    local.get 5
    local.get 9
    i64.store offset=28 align=4
    local.get 5
    local.get 8
    i32.store offset=36
    local.get 5
    local.get 10
    i64.store offset=40 align=4
    local.get 5
    local.get 11
    i64.store offset=48 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 56
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1001
  ;; Initial table slot: 70
  (func $fn_1001 (type 22) (param i32 i32 i32) (result i64)
    (local i64 i64 i64 i64 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 36
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 1
      i32.load
      local.set 0
      local.get 1
      i64.load offset=8 align=4
      local.set 4
      local.get 1
      i64.load offset=16 align=4
      local.set 3
      local.get 1
      i32.load offset=24
      local.set 7
      local.get 1
      i64.load offset=28 align=4
      local.set 5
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
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 7
        global.set 0
        local.get 1
        i32.const 3
        i32.eq
        local.set 1
      end
      local.get 1
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i64.load offset=16
          local.set 3
          local.get 2
          i64.load offset=8
          local.set 4
          local.get 2
          i64.load
          local.set 5
          local.get 7
          i32.const 16
          i32.add
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 5
          call $fn_686
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 1
        end
        local.get 1
        local.get 1
        i32.const 0
        i32.lt_s
        global.get 1
        select
        local.set 1
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            if  ;; label = @5
              i64.const 25769803776
              local.set 3
              br 2 (;@3;)
            end
            local.get 7
            i32.const 16
            i32.add
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 3
            local.get 4
            i32.const 2
            local.get 1
            call $fn_29
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 3
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            i64.const -4294967296
            i64.and
            local.tee 4
            i64.const 25769803776
            i64.eq
            local.set 1
          end
          local.get 1
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=16
              local.tee 1
              i64.load offset=136
              local.set 3
              local.get 1
              i64.const 17179869184
              i64.store offset=136
              local.get 7
              local.get 3
              i64.store offset=8
              local.get 7
              i64.load offset=24
              local.set 3
              local.get 7
              i32.const 8
              i32.add
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 3
              i64.const 12884901888
              i32.const 1
              local.get 1
              call $fn_29
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 3
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 7
              i64.load offset=8
              local.set 4
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 4
              call $fn_20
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
            local.get 7
            i64.load offset=16
            local.set 4
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 4
            call $fn_20
            i32.const 4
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
            i64.load offset=24
            local.set 4
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 4
            call $fn_20
            i32.const 5
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 7
          i32.const 32
          i32.add
          global.set 0
          local.get 3
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 21647
        i32.const 18527
        i32.const 52462
        i32.const 18713
        call $host_b
        unreachable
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
    i64.store offset=8 align=4
    local.get 2
    local.get 3
    i64.store offset=16 align=4
    local.get 2
    local.get 7
    i32.store offset=24
    local.get 2
    local.get 5
    i64.store offset=28 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1002
  ;; Initial table slot: 169
  (func $fn_1002 (type 10) (param i32 i64)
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
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i64.load offset=4 align=4
      local.set 1
      local.get 2
      i32.load offset=12
      local.set 3
      local.get 2
      i32.load offset=16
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
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i64.const -4294967296
          i64.lt_u
          br_if 1 (;@2;)
          local.get 1
          i32.wrap_i64
          local.tee 3
          i32.load16_u offset=6
          i32.const 60
          i32.ne
          br_if 1 (;@2;)
          local.get 3
          i32.load offset=32
          local.tee 3
          i32.eqz
          local.tee 2
          br_if 1 (;@2;)
          local.get 3
          i64.load offset=16
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_156
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.load
          local.tee 2
          local.get 3
          i32.load offset=4
          local.tee 5
          i32.store offset=4
          local.get 5
          local.get 2
          i32.store
          local.get 3
          i64.const 0
          i64.store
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
        local.get 4
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 2
          local.get 3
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
    local.get 3
    i32.store offset=12
    local.get 4
    local.get 2
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store)
  ;; Function 1003
  ;; Initial table slot: 439
  (func $fn_1003 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i32)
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
        local.get 0
        local.get 1
        i32.const 60
        call $via_QTS_Eval_45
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
        i32.eqz
        if  ;; label = @3
          i64.const 25769803776
          return
        end
        i64.const 12884901888
        local.set 1
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i64.load offset=16
            local.tee 4
            i64.const -4294967296
            i64.and
            i64.const 12884901888
            i64.eq
            br_if 0 (;@4;)
            local.get 4
            i32.wrap_i64
            local.tee 0
            i32.load
            local.tee 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 4
            i64.const -38654705664
            i64.lt_u
            br_if 0 (;@4;)
            local.get 0
            local.get 2
            i32.const 1
            i32.add
            i32.store
          end
          local.get 4
          local.set 1
        end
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
    i64.store offset=4 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1004
  ;; Initial table slot: 171
  (func $fn_1004 (type 18) (param i32 i64 i32)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i64.load offset=4 align=4
      local.set 1
      local.get 4
      i32.load offset=12
      local.set 2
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
      i32.load offset=28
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
        local.set 3
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i64.const -4294967296
          i64.lt_u
          br_if 1 (;@2;)
          local.get 1
          i32.wrap_i64
          local.tee 6
          i32.load16_u offset=6
          i32.const 61
          i32.ne
          br_if 1 (;@2;)
          local.get 6
          i32.load offset=32
          local.tee 6
          i32.eqz
          br_if 1 (;@2;)
          local.get 6
          i32.const 16
          i32.add
          local.set 5
          local.get 6
          i32.const 12
          i32.add
          local.set 4
        end
        loop  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            local.get 5
            i32.load
            local.tee 5
            i32.ne
            local.set 7
          end
          local.get 7
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              i64.load offset=16
              local.tee 1
              i64.const -12884901888
              i64.ge_u
              local.set 7
            end
            local.get 7
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 7
              local.get 1
              i32.wrap_i64
              global.get 1
              select
              local.set 7
              global.get 1
              i32.eqz
              local.get 3
              i32.eqz
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 7
                local.get 2
                call_indirect (type 0)
                i32.const 0
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              i32.const 4
              i32.add
              local.set 5
              br 2 (;@3;)
            end
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          i64.load offset=24
          local.tee 1
          i64.const -12884901888
          i64.ge_u
          local.set 5
        end
        local.get 5
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 5
          local.get 1
          i32.wrap_i64
          global.get 1
          select
          local.set 5
          global.get 1
          i32.eqz
          local.get 3
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 5
            local.get 2
            call_indirect (type 0)
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          i32.load offset=20
          local.set 6
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          local.get 2
          call_indirect (type 0)
          i32.const 2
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
    i64.store offset=4 align=4
    local.get 3
    local.get 2
    i32.store offset=12
    local.get 3
    local.get 5
    i32.store offset=16
    local.get 3
    local.get 6
    i32.store offset=20
    local.get 3
    local.get 7
    i32.store offset=24
    local.get 3
    local.get 4
    i32.store offset=28
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store)
  ;; Function 1005
  ;; Initial table slot: 170
  (func $fn_1005 (type 10) (param i32 i64)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 36
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i64.load offset=4 align=4
      local.set 1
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
      i32.load offset=28
      local.set 8
      local.get 4
      i32.load offset=32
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
        local.set 2
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i64.const -4294967296
          i64.lt_u
          br_if 1 (;@2;)
          local.get 1
          i32.wrap_i64
          local.tee 3
          i32.load16_u offset=6
          i32.const 61
          i32.ne
          br_if 1 (;@2;)
          local.get 3
          i32.load offset=32
          local.tee 6
          i32.eqz
          local.tee 5
          br_if 1 (;@2;)
          local.get 0
          i32.const 16
          i32.add
          local.set 7
          local.get 6
          i32.const 12
          i32.add
          local.set 4
          local.get 6
          i32.load offset=16
          local.set 3
        end
        loop  ;; label = @3
          local.get 5
          local.get 3
          local.get 4
          i32.ne
          global.get 1
          select
          local.tee 5
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.load offset=4
              local.set 5
              local.get 3
              i64.load offset=8
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 2
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_156
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i64.load offset=24
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 2
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_156
              i32.const 1
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i64.load offset=16
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 2
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_35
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
              local.get 0
              i32.load offset=4
              local.set 8
            end
            global.get 1
            i32.eqz
            local.get 2
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 7
              local.get 3
              local.get 8
              call_indirect (type 0)
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              local.set 3
              br 2 (;@3;)
            end
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          i64.load offset=24
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 2
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_35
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
          local.get 6
          i32.load offset=20
          local.set 5
        end
        global.get 1
        i32.eqz
        local.get 2
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 5
          call $fn_192
          i32.const 5
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          i32.load
          local.tee 3
          local.get 6
          i32.load offset=4
          local.tee 5
          i32.store offset=4
          local.get 5
          local.get 3
          i32.store
          local.get 6
          i64.const 0
          i64.store
          local.get 0
          i32.load offset=4
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 2
        i32.const 6
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 7
          local.get 6
          local.get 0
          call_indirect (type 0)
          i32.const 6
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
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
    i64.store offset=4 align=4
    local.get 2
    local.get 3
    i32.store offset=12
    local.get 2
    local.get 5
    i32.store offset=16
    local.get 2
    local.get 6
    i32.store offset=20
    local.get 2
    local.get 7
    i32.store offset=24
    local.get 2
    local.get 8
    i32.store offset=28
    local.get 2
    local.get 4
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store)
  ;; Function 1006
  ;; Initial table slot: 441
  (func $fn_1006 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 48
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
      i64.load offset=24 align=4
      local.set 9
      local.get 4
      i32.load offset=32
      local.set 7
      local.get 4
      i64.load offset=36 align=4
      local.set 10
      local.get 4
      i32.load offset=44
      local.set 8
      local.get 4
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      local.get 9
      i64.const 25769803776
      global.get 1
      select
      local.set 9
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
        i32.const 61
        call $via_QTS_Eval_45
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 2
      end
      local.get 5
      local.get 2
      i32.eqz
      global.get 1
      select
      local.set 5
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          br_if 1 (;@2;)
          local.get 3
          i64.load
          local.tee 10
          call $fn_268
          i32.eqz
          local.set 3
        end
        local.get 3
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 6
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 11846
            i32.const 0
            call $fn_23
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.const 12
          i32.add
          local.set 8
          i64.const 4294967296
          local.set 9
          local.get 2
          i32.load offset=16
          local.set 3
        end
        loop  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 8
            local.get 3
            local.tee 2
            i32.eq
            br_if 2 (;@2;)
            local.get 2
            i32.load offset=4
            local.set 3
            local.get 2
            i64.load offset=24
            local.tee 1
            i64.const -4294967296
            i64.and
            i64.const 12884901888
            i64.ne
            local.tee 5
            if  ;; label = @5
              local.get 1
              i32.wrap_i64
              i32.load
              i32.eqz
              local.tee 5
              br_if 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 10
            call $fn_70
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 5
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            i32.eqz
            local.tee 5
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=16
            local.set 5
            local.get 2
            i64.load offset=8
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 5
            local.get 1
            call $fn_156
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
            local.get 0
            i32.load offset=16
            local.set 5
            local.get 2
            i64.load offset=24
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 5
            local.get 1
            call $fn_156
            i32.const 4
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i64.load offset=16
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_20
            i32.const 5
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.load
            local.tee 5
            local.get 2
            i32.load offset=4
            local.tee 7
            i32.store offset=4
            local.get 7
            local.get 5
            i32.store
            local.get 2
            i64.const 0
            i64.store
            local.get 0
            i32.load offset=16
            local.tee 5
            i32.const 16
            i32.add
            local.set 7
            local.get 5
            i32.load offset=4
            local.set 5
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 7
            local.get 2
            local.get 5
            call_indirect (type 0)
            i32.const 6
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i64.const 4294967297
            local.set 9
            br 1 (;@3;)
          end
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 9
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
    local.get 4
    local.get 9
    i64.store offset=24 align=4
    local.get 4
    local.get 7
    i32.store offset=32
    local.get 4
    local.get 10
    i64.store offset=36 align=4
    local.get 4
    local.get 8
    i32.store offset=44
    global.get 2
    global.get 2
    i32.load
    i32.const 48
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1007
  ;; Initial table slot: 440
  (func $fn_1007 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64)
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
      i64.load offset=20 align=4
      local.set 8
      local.get 4
      i32.load offset=28
      local.set 5
      local.get 4
      i64.load offset=32 align=4
      local.set 9
      local.get 4
      i64.load offset=40 align=4
      local.set 10
      local.get 4
      i32.load offset=48
      local.set 7
      local.get 4
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      local.get 8
      i64.const 25769803776
      global.get 1
      select
      local.set 8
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
        i32.const 61
        call $via_QTS_Eval_45
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 5
      end
      local.get 7
      local.get 5
      i32.eqz
      global.get 1
      select
      local.set 7
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 7
          br_if 1 (;@2;)
          local.get 3
          i64.load
          local.set 10
          i64.const 12884901888
          local.set 1
          local.get 2
          i32.const 3
          i32.ge_s
          if  ;; label = @4
            local.get 3
            i64.load offset=16
            local.set 1
          end
          local.get 3
          i64.load offset=8
          local.set 9
          local.get 10
          call $fn_268
          i32.eqz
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
          local.get 6
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 6440
            i32.const 0
            call $fn_23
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
            i64.const 25769803776
            return
          end
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 10
          local.get 9
          call $fn_70
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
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
          local.get 6
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 6408
            i32.const 0
            call $fn_23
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
        local.get 2
        local.get 1
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.eq
        global.get 1
        select
        local.set 2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            br_if 1 (;@3;)
            local.get 1
            call $fn_268
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 11846
            i32.const 0
            call $fn_23
            i32.const 4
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
        local.get 6
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 32
          call $fn_40
          i32.const 5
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
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          local.get 10
          call $fn_385
          i64.store offset=8
          local.get 9
          i64.const -38654705664
          i64.ge_u
          if  ;; label = @4
            local.get 9
            i32.wrap_i64
            local.tee 2
            i32.load
            i32.const 1
            i32.add
            local.set 3
            local.get 2
            local.get 3
            i32.store
          end
          local.get 0
          local.get 9
          i64.store offset=16
          local.get 0
          local.get 1
          call $fn_385
          i64.store offset=24
          local.get 5
          i32.load offset=12
          local.tee 2
          local.get 0
          i32.store offset=4
          local.get 0
          local.get 5
          i32.const 12
          i32.add
          i32.store offset=4
          local.get 0
          local.get 2
          i32.store
          local.get 5
          local.get 0
          i32.store offset=12
          i64.const 12884901888
          local.set 8
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 8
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
    local.get 8
    i64.store offset=20 align=4
    local.get 4
    local.get 5
    i32.store offset=28
    local.get 4
    local.get 9
    i64.store offset=32 align=4
    local.get 4
    local.get 10
    i64.store offset=40 align=4
    local.get 4
    local.get 7
    i32.store offset=48
    global.get 2
    global.get 2
    i32.load
    i32.const 52
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1008
  ;; Initial table slot: 39
  (func $fn_1008 (type 23) (param i32 i64 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 36
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 6
      i32.load
      local.set 0
      local.get 6
      i64.load offset=4 align=4
      local.set 1
      local.get 6
      i64.load offset=12 align=4
      local.set 2
      local.get 6
      i32.load offset=20
      local.set 3
      local.get 6
      i32.load offset=24
      local.set 5
      local.get 6
      i32.load offset=28
      local.set 8
      local.get 6
      i32.load offset=32
      local.set 6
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
        i32.const 32
        i32.sub
        local.tee 5
        global.set 0
        local.get 1
        i32.wrap_i64
        local.tee 6
        i32.load offset=32
        local.tee 8
        i32.eqz
        local.set 9
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 9
          br_if 1 (;@2;)
          local.get 8
          i32.load offset=8
          local.tee 9
          i32.load offset=4
          br_if 1 (;@2;)
          local.get 9
          i32.const 1
          i32.store offset=4
          local.get 6
          i32.load16_u offset=6
          i32.const 52
          i32.sub
          local.set 6
          local.get 3
          i32.const 0
          i32.le_s
          local.set 3
        end
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              if  ;; label = @6
                i64.const 12884901888
                local.set 1
                br 2 (;@4;)
              end
              local.get 6
              local.get 4
              i64.load
              local.tee 1
              i64.const -4294967296
              i64.lt_u
              i32.or
              local.tee 3
              br_if 1 (;@4;)
              local.get 8
              i64.load
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 2
              call $fn_70
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 3
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 1
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    i32.const 10687
                    i32.const 0
                    call $fn_23
                    i32.const 1
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  br_if 1 (;@6;)
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  i32.const 131
                  local.get 1
                  i32.const 0
                  call $fn_25
                  i32.const 2
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 2
                end
                global.get 1
                i32.eqz
                local.get 2
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.ne
                i32.and
                br_if 1 (;@5;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.load offset=16
                local.tee 3
                i64.load offset=136
                local.set 1
                local.get 3
                i64.const 17179869184
                i64.store offset=136
                local.get 8
                i64.load
                local.set 2
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 2
                local.get 1
                i32.const 1
                call $fn_649
                i32.const 3
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_20
                i32.const 4
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              br_if 3 (;@2;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 2
              call $fn_49
              br_if 2 (;@3;)
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 5
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 2
              call $fn_20
              i32.const 5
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
            local.get 8
            i64.load
            local.set 2
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 2
            local.get 1
            local.get 6
            call $fn_649
            i32.const 6
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 8
          i64.load
          local.set 10
          local.get 5
          local.get 2
          i64.store offset=16
          local.get 5
          local.get 1
          i64.store offset=8
          local.get 5
          local.get 10
          i64.store
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 7
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 70
          i32.const 3
          local.get 5
          call $fn_336
          i32.const 7
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 8
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_20
          i32.const 8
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
        i32.const 32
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
    i64.store offset=12 align=4
    local.get 4
    local.get 3
    i32.store offset=20
    local.get 4
    local.get 5
    i32.store offset=24
    local.get 4
    local.get 8
    i32.store offset=28
    local.get 4
    local.get 6
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1009
  ;; Initial table slot: 37
  (func $fn_1009 (type 23) (param i32 i64 i64 i32 i32 i32) (result i64)
    (local i32 i32)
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
      local.tee 6
      i32.load
      local.set 0
      local.get 6
      i64.load offset=4 align=4
      local.set 1
      local.get 6
      i32.load offset=12
      local.set 6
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
        local.get 1
        i32.wrap_i64
        local.tee 6
        i32.load16_u offset=6
        i32.const 55
        i32.sub
        local.set 5
        local.get 6
        i32.load offset=32
        local.set 6
        local.get 3
        i32.const 0
        i32.gt_s
        local.set 3
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              if  ;; label = @6
                local.get 4
                i64.load
                local.set 1
                local.get 6
                local.get 5
                i32.store offset=28
                local.get 5
                if  ;; label = @7
                  local.get 1
                  i64.const -38654705664
                  i64.lt_u
                  br_if 3 (;@4;)
                  local.get 1
                  i32.wrap_i64
                  local.tee 3
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 4
                  local.get 3
                  local.get 4
                  i32.store
                  br 3 (;@4;)
                end
                local.get 1
                i64.const -38654705664
                i64.lt_u
                br_if 1 (;@5;)
                local.get 1
                i32.wrap_i64
                local.tee 3
                i32.load
                i32.const 1
                i32.add
                local.set 4
                local.get 3
                local.get 4
                i32.store
                br 1 (;@5;)
              end
              local.get 6
              local.get 5
              i32.store offset=28
              i64.const 12884901888
              local.set 1
              local.get 5
              br_if 1 (;@4;)
            end
            local.get 6
            i32.load offset=96
            i32.const 8
            i32.sub
            local.get 1
            i64.store
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_139
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 6
        call $via_QTS_Eval_679
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i64.const 12884901888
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
    i64.store offset=4 align=4
    local.get 3
    local.get 6
    i32.store offset=12
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1010
  ;; Initial table slot: 36
  (func $fn_1010 (type 23) (param i32 i64 i64 i32 i32 i32) (result i64)
    (local i32 i32 i64)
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
      i64.load offset=4 align=4
      local.set 1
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
        local.set 7
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        i32.const 20
        call $fn_64
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 5
      end
      block  ;; label = @2
        local.get 5
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            i32.const 0
            i32.store offset=4
            local.get 5
            local.get 5
            i32.const 12
            i32.add
            local.tee 6
            i32.store offset=16
            local.get 5
            local.get 6
            i32.store offset=12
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
            local.get 2
            local.get 3
            local.get 4
            call $via_QTS_Eval_505
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 3
          end
          block  ;; label = @4
            global.get 1
            i32.const 1
            global.get 1
            if (result i32)  ;; label = @5
              local.get 4
            else
              local.get 5
              local.get 3
              i32.store offset=8
              local.get 3
              i32.eqz
            end
            select
            i32.eqz
            br_if 0 (;@4;)
            global.get 1
            i32.eqz
            local.get 7
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 3
              call $via_QTS_Eval_322
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 2
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            i32.and
            br_if 0 (;@4;)
            global.get 1
            i32.eqz
            local.get 7
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 2
              call $fn_20
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 59
              call $fn_87
              i32.const 4
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 1
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 1 (;@4;)
              local.get 5
              local.get 1
              i32.wrap_i64
              local.tee 0
              i32.store
              local.get 1
              i64.const -4294967296
              i64.lt_u
              br_if 3 (;@2;)
              local.get 0
              local.get 5
              i32.store offset=32
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=16
            local.set 0
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 5
            call $fn_648
            i32.const 5
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i64.const 25769803776
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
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
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1011
  ;; Initial table slot: 35
  (func $fn_1011 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 76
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
      i32.load offset=24
      local.set 6
      local.get 4
      i64.load offset=28 align=4
      local.set 12
      local.get 4
      i32.load offset=36
      local.set 8
      local.get 4
      i32.load offset=40
      local.set 9
      local.get 4
      i64.load offset=44 align=4
      local.set 13
      local.get 4
      i64.load offset=52 align=4
      local.set 14
      local.get 4
      i64.load offset=60 align=4
      local.set 15
      local.get 4
      i32.load offset=68
      local.set 10
      local.get 4
      i32.load offset=72
      local.set 11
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        local.tee 6
        i32.const 16
        i32.sub
        local.tee 9
        global.set 0
        local.get 3
        i64.load
        local.set 13
        i64.const 25769803776
        local.set 14
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 13
        call $fn_485
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 6
      end
      local.get 5
      local.get 6
      i32.eqz
      global.get 1
      select
      local.set 5
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          br_if 1 (;@2;)
          local.get 9
          i64.const 0
          i64.store offset=8
          local.get 2
          i32.const 2
          i32.ge_s
          local.set 5
        end
        local.get 5
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            i64.load offset=8
            local.set 12
            local.get 9
            i32.const 8
            i32.add
            local.set 5
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 5
            local.get 12
            call $via_QTS_bjson_decode_173
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 5
          end
          global.get 1
          i32.const 1
          local.get 5
          select
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          i32.load8_u offset=8
          local.set 5
        end
        local.get 5
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 7
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            call $fn_132
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          i32.load
          local.tee 5
          i64.extend_i32_s
          local.tee 12
          local.get 9
          i64.load offset=8
          local.tee 15
          i64.lt_u
          local.set 8
        end
        local.get 8
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 7
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 6253
            i32.const 0
            call $fn_51
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          local.get 15
          i32.wrap_i64
          local.tee 10
          i32.sub
          local.set 5
          local.get 2
          i32.const 3
          i32.lt_s
          local.set 2
        end
        block (result i32)  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              br_if 1 (;@4;)
              local.get 3
              i64.load offset=16
              local.tee 12
              i64.const -4294967296
              i64.and
              i64.const 12884901888
              i64.eq
              local.tee 2
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 9
              local.get 12
              call $via_QTS_bjson_decode_173
              i32.const 4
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
              br_if 3 (;@2;)
              local.get 9
              i64.load
              local.tee 12
              local.get 5
              i64.extend_i32_u
              i64.gt_u
              local.set 2
            end
            local.get 2
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              local.get 7
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 13014
                i32.const 0
                call $fn_51
                i32.const 5
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              br_if 3 (;@2;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 12
              i32.wrap_i64
              local.set 5
              i32.const 1
              local.set 3
              i32.const 0
              br 2 (;@3;)
            end
          end
          global.get 1
          if (result i32)  ;; label = @4
            local.get 2
          else
            i32.const 0
            local.set 3
            local.get 6
            i32.load offset=4
            i32.const -1
            i32.xor
            i32.const 31
            i32.shr_u
          end
        end
        local.set 2
        global.get 1
        i32.eqz
        local.get 7
        i32.const 6
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 33
          call $fn_87
          i32.const 6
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
          local.get 1
          i64.const -4294967296
          i64.and
          local.tee 12
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 6
          i32.load8_u offset=8
          local.set 8
        end
        block  ;; label = @3
          local.get 8
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 7
            i32.const 7
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              call $fn_132
              i32.const 7
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          block  ;; label = @4
            global.get 1
            i32.const 1
            global.get 1
            if (result i32)  ;; label = @5
              local.get 11
            else
              local.get 15
              local.get 6
              i32.load
              local.tee 8
              i64.extend_i32_s
              local.tee 12
              i64.le_u
            end
            select
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.eqz
              local.tee 3
              if  ;; label = @6
                local.get 8
                local.get 10
                i32.sub
                local.set 5
                br 2 (;@4;)
              end
              local.get 5
              i64.extend_i32_u
              local.get 15
              i64.add
              local.get 12
              i64.le_u
              local.tee 3
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 8
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 12981
              i32.const 0
              call $fn_51
              i32.const 8
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 9
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 28
            call $fn_40
            i32.const 9
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 3
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.eqz
            br_if 1 (;@3;)
            local.get 3
            local.get 1
            i32.wrap_i64
            local.tee 8
            i32.store offset=8
            local.get 13
            i32.wrap_i64
            local.set 0
            local.get 13
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load
              i32.const 1
              i32.add
              i32.store
            end
            local.get 3
            local.get 2
            i32.store offset=24
            local.get 3
            local.get 5
            i32.store offset=20
            local.get 3
            local.get 10
            i32.store offset=16
            local.get 3
            local.get 0
            i32.store offset=12
            local.get 6
            i32.load offset=16
            local.tee 0
            local.get 3
            i32.store offset=4
            local.get 3
            local.get 6
            i32.const 16
            i32.add
            i32.store offset=4
            local.get 3
            local.get 0
            i32.store
            local.get 6
            local.get 3
            i32.store offset=16
            local.get 8
            local.get 3
            i32.store offset=32
            local.get 1
            local.set 14
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 10
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 10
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
        local.get 9
        i32.const 16
        i32.add
        global.set 0
        local.get 14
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
    local.get 4
    local.get 6
    i32.store offset=24
    local.get 4
    local.get 12
    i64.store offset=28 align=4
    local.get 4
    local.get 8
    i32.store offset=36
    local.get 4
    local.get 9
    i32.store offset=40
    local.get 4
    local.get 13
    i64.store offset=44 align=4
    local.get 4
    local.get 14
    i64.store offset=52 align=4
    local.get 4
    local.get 15
    i64.store offset=60 align=4
    local.get 4
    local.get 10
    i32.store offset=68
    local.get 4
    local.get 11
    i32.store offset=72
    global.get 2
    global.get 2
    i32.load
    i32.const 76
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1012
  ;; Initial table slot: 33
  (func $fn_1012 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 4
      i32.sub
      i32.store
      global.get 2
      i32.load
      i32.load
      local.set 0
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
        local.get 4
      end
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        i32.const 18304
        i32.const 0
        call $fn_23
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
        i64.const 25769803776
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
    local.get 0
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1013
  ;; Initial table slot: 32
  (func $fn_1013 (type 2) (param i32 i64 i32 i32) (result i64)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i64.load offset=4 align=4
      local.set 1
      local.get 3
      i32.load offset=12
      local.set 2
      local.get 3
      i32.load offset=16
      local.set 3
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
        local.get 4
      end
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        i32.const 20
        call $fn_641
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
        local.get 1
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
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i64.const 0)
