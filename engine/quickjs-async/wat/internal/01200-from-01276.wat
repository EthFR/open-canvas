  ;; Function 1276
  ;; Initial table slot: 302
  (func $fn_1276 (type 21) (param i32 i64 i64) (result i64)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i64.load offset=12 align=4
      local.set 2
      local.get 3
      i32.load offset=20
      local.set 4
      local.get 3
      i64.load offset=24 align=4
      local.set 7
      local.get 3
      i32.load offset=32
      local.set 6
      local.get 3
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
        local.set 5
      end
      local.get 4
      local.get 1
      i64.const -4294967297
      i64.le_u
      global.get 1
      select
      local.tee 4
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 5
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          call $fn_38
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
          i64.const 25769803776
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=56
        local.tee 4
        i64.load offset=312
        local.set 7
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 7
        call $fn_70
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 4
      end
      local.get 4
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 5
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 3394
          i32.const 0
          call $fn_23
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i64.const 25769803776
          return
        end
      end
      local.get 7
      i64.const 25769803776
      global.get 1
      select
      local.set 7
      global.get 1
      i32.eqz
      local.get 5
      i32.const 3
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 232
        call $fn_826
        i32.const 3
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
        local.get 6
        local.get 4
        i32.const 0
        i32.lt_s
        global.get 1
        select
        select
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 4
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 2
            i64.const -38654705664
            i64.ge_u
            i32.and
            if  ;; label = @5
              local.get 2
              i32.wrap_i64
              local.tee 4
              i32.load
              i32.const 1
              i32.add
              local.set 6
              local.get 4
              local.get 6
              i32.store
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 232
              local.get 2
              call $fn_60
              i32.const 4
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 0
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 0
              i32.ge_s
              br_if 2 (;@3;)
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          local.get 2
          i64.const -38654705664
          i64.ge_u
          i32.and
          if  ;; label = @4
            local.get 2
            i32.wrap_i64
            local.tee 4
            i32.load
            i32.const 1
            i32.add
            local.set 6
            local.get 4
            local.get 6
            i32.store
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 232
            local.get 2
            i32.const 7
            call $fn_31
            i32.const 5
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 0
          end
          global.get 1
          i32.eqz
          local.get 0
          i32.const 0
          i32.lt_s
          i32.and
          br_if 1 (;@2;)
        end
        local.get 7
        i64.const 12884901888
        global.get 1
        select
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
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
    local.get 2
    i64.store offset=12 align=4
    local.get 3
    local.get 4
    i32.store offset=20
    local.get 3
    local.get 7
    i64.store offset=24 align=4
    local.get 3
    local.get 6
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1277
  ;; Initial table slot: 301
  (func $fn_1277 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i64)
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
        local.get 3
      end
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        i32.const 197
        call $fn_52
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
  ;; Function 1278
  ;; Initial table slot: 300
  (func $fn_1278 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i64 i64 i64 i64 i64 i64)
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
      local.set 6
      local.get 4
      i64.load offset=28 align=4
      local.set 8
      local.get 4
      i64.load offset=36 align=4
      local.set 7
      local.get 4
      i64.load offset=44 align=4
      local.set 9
      local.get 4
      i64.load offset=52 align=4
      local.set 10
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        local.get 1
        i64.const -4294967297
        i64.le_u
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
          local.get 5
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            call $fn_38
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
            i64.const 25769803776
            local.set 8
            br 2 (;@2;)
          end
        end
        local.get 8
        i64.const 25769803776
        global.get 1
        select
        local.set 8
        global.get 1
        i32.eqz
        local.get 5
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 110
          local.get 1
          i32.const 0
          call $fn_25
          i32.const 1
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
          i64.const -4294967296
          i64.and
          local.tee 6
          i64.const 25769803776
          i64.eq
          local.tee 3
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          call $fn_67
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 6
        end
        block  ;; label = @3
          global.get 1
          i32.const 1
          local.get 3
          local.get 6
          i64.const 25769803776
          i64.eq
          global.get 1
          select
          local.tee 3
          select
          i32.eqz
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 3
            local.get 2
            i32.const 12
            i32.add
            global.get 1
            select
            local.set 3
            global.get 1
            i32.eqz
            local.get 5
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 7
              local.get 3
              call $fn_58
              i32.const 3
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
              local.get 10
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 2 (;@3;)
              local.get 2
              i32.load offset=12
              i32.eqz
              local.set 3
            end
            local.get 3
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              local.get 5
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 6
                local.get 9
                local.get 10
                call $fn_101
                i32.const 4
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 3
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.const 0
                i32.lt_s
                local.tee 3
                br_if 3 (;@3;)
                local.get 9
                i64.const 1
                i64.add
                local.set 9
                br 2 (;@4;)
              end
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 9
            i32.wrap_i64
            local.tee 3
            i32.const 0
            i32.ge_s
            if (result i64)  ;; label = @5
              local.get 9
              i64.const 2147483647
              i64.and
            else
              i64.const -42949672960
              local.get 3
              f64.convert_i32_u
              i64.reinterpret_f64
              local.tee 1
              i64.const 9221120279990763520
              i64.sub
              local.get 1
              i64.const 9218868437227405312
              i64.gt_u
              local.tee 3
              select
            end
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 6
            i32.const 50
            local.get 1
            call $fn_60
            i32.const 5
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 3
          end
          global.get 1
          i32.eqz
          local.get 3
          i32.const 0
          i32.lt_s
          i32.and
          br_if 0 (;@3;)
          global.get 1
          i32.eqz
          local.get 5
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 7
            call $fn_20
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
            local.get 6
            local.set 8
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 7
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          call $fn_20
          i32.const 7
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 8
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 7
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
        local.get 2
        i32.const 16
        i32.add
        global.set 0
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
    local.get 6
    i64.store offset=20 align=4
    local.get 4
    local.get 8
    i64.store offset=28 align=4
    local.get 4
    local.get 7
    i64.store offset=36 align=4
    local.get 4
    local.get 9
    i64.store offset=44 align=4
    local.get 4
    local.get 10
    i64.store offset=52 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1279
  ;; Initial table slot: 299
  (func $fn_1279 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 84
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
      i64.load offset=28 align=4
      local.set 9
      local.get 4
      i32.load offset=36
      local.set 6
      local.get 4
      i64.load offset=40 align=4
      local.set 10
      local.get 4
      i32.load offset=48
      local.set 7
      local.get 4
      i64.load offset=52 align=4
      local.set 11
      local.get 4
      i64.load offset=60 align=4
      local.set 12
      local.get 4
      i64.load offset=68 align=4
      local.set 14
      local.get 4
      i64.load offset=76 align=4
      local.set 15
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 48
        i32.sub
        local.tee 6
        global.set 0
        local.get 1
        i64.const -4294967297
        i64.le_u
        local.set 7
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 7
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 5
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              call $fn_38
              i32.const 0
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
          if  ;; label = @4
            i64.const 12884901888
            local.set 8
            local.get 3
            i64.load
            local.set 9
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 9
            call $fn_80
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 7
          end
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 7
                if  ;; label = @7
                  i64.const 12884901888
                  local.set 10
                  i64.const 12884901888
                  local.set 11
                  br 2 (;@5;)
                end
                local.get 3
                i64.load
                local.tee 11
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 11
                  i32.wrap_i64
                  local.tee 4
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 7
                  local.get 4
                  local.get 7
                  i32.store
                end
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                i32.const 110
                local.get 1
                i32.const 0
                call $fn_25
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 10
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 10
                i64.const -4294967296
                i64.and
                local.tee 9
                i64.const 25769803776
                i64.eq
                br_if 1 (;@5;)
                local.get 2
                i32.const 2
                i32.ge_s
                local.set 2
              end
              block  ;; label = @6
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    if  ;; label = @9
                      local.get 3
                      i64.load offset=8
                      local.tee 8
                      i64.const -38654705664
                      i64.lt_u
                      local.tee 2
                      br_if 2 (;@7;)
                      local.get 8
                      i32.wrap_i64
                      local.tee 2
                      i32.load
                      i32.const 1
                      i32.add
                      local.set 3
                      local.get 2
                      local.get 3
                      i32.store
                      br 2 (;@7;)
                    end
                    local.get 6
                    i32.const 12
                    i32.add
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  local.get 5
                  i32.const 3
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    local.get 10
                    local.get 2
                    call $fn_58
                    i32.const 3
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 8
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 8
                    i64.const -4294967296
                    i64.and
                    local.tee 9
                    i64.const 25769803776
                    i64.eq
                    br_if 4 (;@4;)
                    local.get 6
                    i32.load offset=12
                    local.tee 2
                    br_if 2 (;@6;)
                    i64.const 1
                    local.set 12
                  end
                end
                loop  ;; label = @7
                  local.get 2
                  local.get 6
                  i32.const 12
                  i32.add
                  global.get 1
                  select
                  local.set 2
                  global.get 1
                  i32.eqz
                  local.get 5
                  i32.const 4
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    local.get 10
                    local.get 2
                    call $fn_58
                    i32.const 4
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 15
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 15
                    i64.const -4294967296
                    i64.and
                    local.tee 9
                    i64.const 25769803776
                    i64.eq
                    br_if 4 (;@4;)
                    local.get 6
                    i32.load offset=12
                    i32.eqz
                    local.set 2
                  end
                  local.get 2
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 12
                      local.tee 14
                      i64.const 2147483648
                      i64.ge_u
                      if  ;; label = @10
                        i64.const -42949672960
                        local.get 12
                        f64.convert_i64_u
                        i64.reinterpret_f64
                        local.tee 9
                        i64.const 9221120279990763520
                        i64.sub
                        local.get 9
                        i64.const 9218868437227405312
                        i64.gt_u
                        select
                        local.set 14
                      end
                      local.get 6
                      local.get 14
                      i64.store offset=32
                      local.get 6
                      local.get 15
                      i64.store offset=24
                      local.get 6
                      local.get 8
                      i64.store offset=16
                      local.get 6
                      i32.const 16
                      i32.add
                      local.set 2
                    end
                    global.get 1
                    i32.eqz
                    local.get 5
                    i32.const 5
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 11
                      i64.const 12884901888
                      i32.const 3
                      local.get 2
                      call $fn_29
                      i32.const 5
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 9
                    end
                    global.get 1
                    i32.eqz
                    local.get 5
                    i32.const 6
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 15
                      call $fn_20
                      i32.const 6
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    local.get 5
                    i32.const 7
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 14
                      call $fn_20
                      i32.const 7
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 9
                      i64.const -4294967296
                      i64.and
                      local.tee 14
                      i64.const 25769803776
                      i64.eq
                      local.tee 2
                      br_if 4 (;@5;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 5
                    i32.const 8
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 8
                      call $fn_20
                      i32.const 8
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 12
                      i64.const 1
                      i64.add
                      local.set 12
                      local.get 9
                      local.set 8
                      br 2 (;@7;)
                    end
                  end
                end
                global.get 1
                i32.eqz
                local.get 5
                i32.const 9
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 11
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
                local.get 5
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 10
                  call $fn_20
                  i32.const 10
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                br_if 4 (;@2;)
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 11
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 8759
                i32.const 0
                call $fn_23
                i32.const 11
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 12
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 1
              call $fn_69
              drop
              i32.const 12
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 13
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 8
            call $fn_20
            i32.const 13
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 14
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 11
            call $fn_20
            i32.const 14
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 15
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 10
            call $fn_20
            i32.const 15
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        local.get 8
        i64.const 25769803776
        global.get 1
        select
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const 48
        i32.add
        global.set 0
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
    local.get 9
    i64.store offset=28 align=4
    local.get 4
    local.get 6
    i32.store offset=36
    local.get 4
    local.get 10
    i64.store offset=40 align=4
    local.get 4
    local.get 7
    i32.store offset=48
    local.get 4
    local.get 11
    i64.store offset=52 align=4
    local.get 4
    local.get 12
    i64.store offset=60 align=4
    local.get 4
    local.get 14
    i64.store offset=68 align=4
    local.get 4
    local.get 15
    i64.store offset=76 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 84
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1280
  ;; Initial table slot: 298
  (func $fn_1280 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 80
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
      local.set 11
      local.get 5
      i64.load offset=32 align=4
      local.set 9
      local.get 5
      i64.load offset=40 align=4
      local.set 10
      local.get 5
      i64.load offset=48 align=4
      local.set 12
      local.get 5
      i64.load offset=56 align=4
      local.set 14
      local.get 5
      i64.load offset=64 align=4
      local.set 15
      local.get 5
      i32.load offset=72
      local.set 7
      local.get 5
      i32.load offset=76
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 2
        global.set 0
        local.get 1
        i64.const -4294967297
        i64.le_u
        local.set 7
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 6
                i32.eqz
                i32.or
                if  ;; label = @7
                  local.get 0
                  call $fn_38
                  i32.const 0
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                br_if 1 (;@5;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i64.const 12884901888
                local.set 14
                i64.const 12884901888
                local.set 15
                local.get 3
                i64.load
                local.set 10
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 10
                call $fn_80
                i32.const 1
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 7
              end
              block  ;; label = @6
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 7
                    br_if 1 (;@7;)
                    local.get 3
                    i64.load
                    local.tee 15
                    i64.const -38654705664
                    i64.ge_u
                    local.tee 3
                    if  ;; label = @9
                      local.get 15
                      i32.wrap_i64
                      local.tee 3
                      i32.load
                      i32.const 1
                      i32.add
                      local.set 7
                      local.get 3
                      local.get 7
                      i32.store
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    i32.const 110
                    local.get 1
                    i32.const 0
                    call $fn_25
                    i32.const 2
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 14
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 14
                    i64.const -4294967296
                    i64.and
                    local.tee 10
                    i64.const 25769803776
                    i64.eq
                    br_if 2 (;@6;)
                    local.get 4
                    i32.const 1
                    i32.sub
                    local.set 3
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            block  ;; label = @13
                              local.get 3
                              br_table 0 (;@13;) 5 (;@8;) 2 (;@11;) 5 (;@8;) 3 (;@10;) 5 (;@8;) 4 (;@9;) 5 (;@8;)
                            end
                          end
                          loop  ;; label = @12
                            local.get 3
                            local.get 2
                            i32.const 12
                            i32.add
                            global.get 1
                            select
                            local.set 3
                            global.get 1
                            i32.eqz
                            local.get 6
                            i32.const 3
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 1
                              local.get 14
                              local.get 3
                              call $fn_58
                              i32.const 3
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 10
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 10
                              i64.const -4294967296
                              i64.and
                              i64.const 25769803776
                              i64.eq
                              br_if 7 (;@6;)
                              local.get 2
                              i32.load offset=12
                              if  ;; label = @14
                                i64.const 4294967297
                                local.set 9
                                br 11 (;@3;)
                              end
                              local.get 9
                              local.tee 11
                              i64.const 2147483648
                              i64.ge_u
                              if  ;; label = @14
                                i64.const -42949672960
                                local.get 9
                                f64.convert_i64_u
                                i64.reinterpret_f64
                                local.tee 11
                                i64.const 9221120279990763520
                                i64.sub
                                local.tee 12
                                local.get 11
                                i64.const 9218868437227405312
                                i64.gt_u
                                select
                                local.set 11
                              end
                              local.get 2
                              local.get 11
                              i64.store offset=24
                              local.get 2
                              local.get 10
                              i64.store offset=16
                              local.get 2
                              i32.const 16
                              i32.add
                              local.set 3
                            end
                            global.get 1
                            i32.eqz
                            local.get 6
                            i32.const 4
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 15
                              i64.const 12884901888
                              i32.const 2
                              local.get 3
                              call $fn_29
                              i32.const 4
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 12
                            end
                            global.get 1
                            i32.eqz
                            local.get 6
                            i32.const 5
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 10
                              call $fn_20
                              i32.const 5
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            local.get 6
                            i32.const 6
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 11
                              call $fn_20
                              i32.const 6
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 12
                              i64.const -4294967296
                              i64.and
                              local.tee 11
                              i64.const 25769803776
                              i64.eq
                              local.tee 3
                              br_if 6 (;@7;)
                              local.get 9
                              i64.const 1
                              i64.add
                              local.set 9
                            end
                            global.get 1
                            i32.eqz
                            local.get 6
                            i32.const 7
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 12
                              call $fn_46
                              i32.const 7
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 3
                            end
                            global.get 1
                            i32.const 1
                            local.get 3
                            select
                            i32.eqz
                            br_if 0 (;@12;)
                          end
                          global.get 1
                          i32.eqz
                          local.get 6
                          i32.const 8
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 1
                            i32.const 0
                            call $fn_69
                            i32.const 8
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 3
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            i64.const 25769803776
                            i64.const 4294967296
                            local.get 3
                            i32.const 0
                            i32.lt_s
                            select
                            local.set 9
                            br 9 (;@3;)
                          end
                        end
                        loop  ;; label = @11
                          local.get 3
                          local.get 2
                          i32.const 12
                          i32.add
                          global.get 1
                          select
                          local.set 3
                          global.get 1
                          i32.eqz
                          local.get 6
                          i32.const 9
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 1
                            local.get 14
                            local.get 3
                            call $fn_58
                            i32.const 9
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 9
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 9
                            i64.const -4294967296
                            i64.and
                            i64.const 25769803776
                            i64.eq
                            br_if 6 (;@6;)
                            local.get 2
                            i32.load offset=12
                            br_if 8 (;@4;)
                            local.get 11
                            local.tee 10
                            i64.const 2147483648
                            i64.ge_u
                            if  ;; label = @13
                              i64.const -42949672960
                              local.get 10
                              f64.convert_i64_u
                              i64.reinterpret_f64
                              local.tee 10
                              i64.const 9221120279990763520
                              i64.sub
                              local.tee 12
                              local.get 10
                              i64.const 9218868437227405312
                              i64.gt_u
                              select
                              local.set 10
                            end
                            local.get 2
                            local.get 10
                            i64.store offset=24
                            local.get 2
                            local.get 9
                            i64.store offset=16
                            local.get 2
                            i32.const 16
                            i32.add
                            local.set 3
                          end
                          global.get 1
                          i32.eqz
                          local.get 6
                          i32.const 10
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 15
                            i64.const 12884901888
                            i32.const 2
                            local.get 3
                            call $fn_29
                            i32.const 10
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 12
                          end
                          global.get 1
                          i32.eqz
                          local.get 6
                          i32.const 11
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 10
                            call $fn_20
                            i32.const 11
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 12
                            i64.const -4294967296
                            i64.and
                            local.tee 10
                            i64.const 25769803776
                            i64.eq
                            local.set 3
                          end
                          local.get 3
                          global.get 1
                          i32.const 2
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            global.get 1
                            i32.eqz
                            local.get 6
                            i32.const 12
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 9
                              call $fn_20
                              i32.const 12
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            br_if 5 (;@7;)
                          end
                          global.get 1
                          i32.eqz
                          local.get 6
                          i32.const 13
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 12
                            call $fn_46
                            i32.const 13
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 3
                          end
                          local.get 8
                          local.get 3
                          global.get 1
                          select
                          local.tee 8
                          global.get 1
                          i32.const 2
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            global.get 1
                            i32.eqz
                            local.get 6
                            i32.const 14
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 1
                              i32.const 0
                              call $fn_69
                              i32.const 14
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 3
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 3
                              i32.const 0
                              i32.ge_s
                              local.tee 3
                              br_if 10 (;@3;)
                            end
                            global.get 1
                            i32.eqz
                            local.get 6
                            i32.const 15
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 9
                              call $fn_20
                              i32.const 15
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              i64.const 25769803776
                              local.set 9
                              br 10 (;@3;)
                            end
                          end
                          local.get 8
                          i32.eqz
                          global.get 1
                          i32.const 2
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            global.get 1
                            i32.eqz
                            local.get 6
                            i32.const 16
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 9
                              call $fn_20
                              i32.const 16
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 11
                              i64.const 1
                              i64.add
                              local.set 11
                              br 2 (;@11;)
                            end
                          end
                        end
                      end
                      loop  ;; label = @10
                        local.get 3
                        local.get 2
                        i32.const 12
                        i32.add
                        global.get 1
                        select
                        local.set 3
                        global.get 1
                        i32.eqz
                        local.get 6
                        i32.const 17
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 1
                          local.get 14
                          local.get 3
                          call $fn_58
                          i32.const 17
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 10
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 10
                          i64.const -4294967296
                          i64.and
                          i64.const 25769803776
                          i64.eq
                          br_if 5 (;@6;)
                          local.get 2
                          i32.load offset=12
                          br_if 7 (;@4;)
                          local.get 9
                          local.tee 11
                          i64.const 2147483648
                          i64.ge_u
                          if  ;; label = @12
                            i64.const -42949672960
                            local.get 9
                            f64.convert_i64_u
                            i64.reinterpret_f64
                            local.tee 11
                            i64.const 9221120279990763520
                            i64.sub
                            local.tee 12
                            local.get 11
                            i64.const 9218868437227405312
                            i64.gt_u
                            select
                            local.set 11
                          end
                          local.get 2
                          local.get 11
                          i64.store offset=24
                          local.get 2
                          local.get 10
                          i64.store offset=16
                          local.get 2
                          i32.const 16
                          i32.add
                          local.set 3
                        end
                        global.get 1
                        i32.eqz
                        local.get 6
                        i32.const 18
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 15
                          i64.const 12884901888
                          i32.const 2
                          local.get 3
                          call $fn_29
                          i32.const 18
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 12
                        end
                        global.get 1
                        i32.eqz
                        local.get 6
                        i32.const 19
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 10
                          call $fn_20
                          i32.const 19
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        local.get 6
                        i32.const 20
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 11
                          call $fn_20
                          i32.const 20
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 12
                          i64.const -4294967296
                          i64.and
                          local.tee 11
                          i64.const 25769803776
                          i64.eq
                          local.tee 3
                          br_if 4 (;@7;)
                        end
                        global.get 1
                        i32.eqz
                        local.get 6
                        i32.const 21
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 12
                          call $fn_20
                          i32.const 21
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 9
                          i64.const 1
                          i64.add
                          local.set 9
                          br 1 (;@10;)
                        end
                      end
                    end
                    loop  ;; label = @9
                      local.get 3
                      local.get 2
                      i32.const 12
                      i32.add
                      global.get 1
                      select
                      local.set 3
                      global.get 1
                      i32.eqz
                      local.get 6
                      i32.const 22
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        local.get 14
                        local.get 3
                        call $fn_58
                        i32.const 22
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 10
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 10
                        i64.const -4294967296
                        i64.and
                        i64.const 25769803776
                        i64.eq
                        br_if 4 (;@6;)
                        local.get 2
                        i32.load offset=12
                        if  ;; label = @11
                          i64.const 4294967296
                          local.set 9
                          br 8 (;@3;)
                        end
                        local.get 9
                        local.tee 11
                        i64.const 2147483648
                        i64.ge_u
                        if  ;; label = @11
                          i64.const -42949672960
                          local.get 9
                          f64.convert_i64_u
                          i64.reinterpret_f64
                          local.tee 11
                          i64.const 9221120279990763520
                          i64.sub
                          local.tee 12
                          local.get 11
                          i64.const 9218868437227405312
                          i64.gt_u
                          select
                          local.set 11
                        end
                        local.get 2
                        local.get 11
                        i64.store offset=24
                        local.get 2
                        local.get 10
                        i64.store offset=16
                        local.get 2
                        i32.const 16
                        i32.add
                        local.set 3
                      end
                      global.get 1
                      i32.eqz
                      local.get 6
                      i32.const 23
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 15
                        i64.const 12884901888
                        i32.const 2
                        local.get 3
                        call $fn_29
                        i32.const 23
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 12
                      end
                      global.get 1
                      i32.eqz
                      local.get 6
                      i32.const 24
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 10
                        call $fn_20
                        i32.const 24
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      local.get 6
                      i32.const 25
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 11
                        call $fn_20
                        i32.const 25
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 12
                        i64.const -4294967296
                        i64.and
                        local.tee 11
                        i64.const 25769803776
                        i64.eq
                        local.tee 3
                        br_if 3 (;@7;)
                        local.get 9
                        i64.const 1
                        i64.add
                        local.set 9
                      end
                      global.get 1
                      i32.eqz
                      local.get 6
                      i32.const 26
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 12
                        call $fn_46
                        i32.const 26
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 3
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 3
                        i32.eqz
                        local.tee 3
                        br_if 1 (;@9;)
                      end
                    end
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 27
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 1
                      i32.const 0
                      call $fn_69
                      i32.const 27
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      i64.const 25769803776
                      i64.const 4294967297
                      local.get 3
                      i32.const 0
                      i32.lt_s
                      select
                      local.set 9
                      br 6 (;@3;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    call $fn_47
                    unreachable
                  end
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 28
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  i32.const 1
                  call $fn_69
                  drop
                  i32.const 28
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 29
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 15
                call $fn_20
                i32.const 29
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 30
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 14
                call $fn_20
                i32.const 30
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
              i64.const 25769803776
              local.set 9
              br 3 (;@2;)
            end
          end
          local.get 9
          i64.const 12884901888
          global.get 1
          select
          local.set 9
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 31
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 15
          call $fn_20
          i32.const 31
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 32
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 14
          call $fn_20
          i32.const 32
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
        i32.const 32
        i32.add
        global.set 0
        local.get 9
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
    local.get 11
    i64.store offset=24 align=4
    local.get 5
    local.get 9
    i64.store offset=32 align=4
    local.get 5
    local.get 10
    i64.store offset=40 align=4
    local.get 5
    local.get 12
    i64.store offset=48 align=4
    local.get 5
    local.get 14
    i64.store offset=56 align=4
    local.get 5
    local.get 15
    i64.store offset=64 align=4
    local.get 5
    local.get 7
    i32.store offset=72
    local.get 5
    local.get 8
    i32.store offset=76
    global.get 2
    global.get 2
    i32.load
    i32.const 80
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1281
  ;; Initial table slot: 297
  (func $fn_1281 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i32 i32 i32 i32 f64 f64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 72
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 10
      i32.load
      local.set 0
      local.get 10
      i32.load offset=12
      local.set 2
      local.get 10
      i32.load offset=16
      local.set 3
      local.get 10
      i32.load offset=20
      local.set 4
      local.get 10
      i64.load offset=24 align=4
      local.set 5
      local.get 10
      i64.load offset=32 align=4
      local.set 6
      local.get 10
      i32.load offset=40
      local.set 12
      local.get 10
      f64.load offset=44 align=4
      local.set 14
      local.get 10
      i64.load offset=52 align=4
      local.set 9
      local.get 10
      i64.load offset=60 align=4
      local.set 8
      local.get 10
      i32.load offset=68
      local.set 13
      local.get 10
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
        local.set 11
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 12
        global.set 0
        local.get 1
        i64.const -4294967297
        i64.le_u
        local.set 2
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 11
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              call $fn_38
              i32.const 0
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
          if  ;; label = @4
            local.get 12
            i64.const 0
            i64.store offset=8
            local.get 4
            i32.const 8
            i32.gt_u
            local.set 2
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              global.get 1
                              if (result i32)  ;; label = @14
                                local.get 13
                              else
                                local.get 2
                                br_if 2 (;@12;)
                                i32.const 1
                                local.get 4
                                i32.shl
                                local.tee 2
                                i32.const 84
                                i32.and
                                i32.eqz
                              end
                              global.get 1
                              i32.const 2
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 2
                                  i32.const 257
                                  i32.and
                                  i32.eqz
                                  local.tee 2
                                  br_if 3 (;@12;)
                                  local.get 3
                                  i64.load
                                  local.set 5
                                end
                                global.get 1
                                i32.eqz
                                local.get 11
                                i32.const 1
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 5
                                  call $fn_691
                                  i32.const 1
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 5
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 5
                                  i64.const -4294967296
                                  i64.and
                                  local.tee 6
                                  i64.const 25769803776
                                  i64.eq
                                  local.tee 2
                                  br_if 11 (;@4;)
                                end
                                global.get 1
                                i32.eqz
                                local.get 11
                                i32.const 2
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 12
                                  local.get 5
                                  call $fn_73
                                  i32.const 2
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 2
                                end
                                local.get 2
                                global.get 1
                                i32.const 2
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  global.get 1
                                  i32.eqz
                                  local.get 11
                                  i32.const 3
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 5
                                    call $fn_20
                                    i32.const 3
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                  end
                                  global.get 1
                                  i32.eqz
                                  br_if 11 (;@4;)
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 12
                                  f64.load
                                  local.tee 14
                                  i64.reinterpret_f64
                                  i64.const 9223372036854775807
                                  i64.and
                                  local.tee 6
                                  i64.const 9218868437227405313
                                  i64.ge_u
                                  local.set 2
                                end
                                local.get 2
                                global.get 1
                                i32.const 2
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  global.get 1
                                  i32.eqz
                                  local.get 11
                                  i32.const 4
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 5
                                    call $fn_20
                                    i32.const 4
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                  end
                                  global.get 1
                                  i32.eqz
                                  br_if 9 (;@6;)
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 6
                                  i64.const 9218868437227405312
                                  i64.ge_u
                                  local.tee 2
                                  br_if 2 (;@13;)
                                end
                                loop  ;; label = @15
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 5
                                    i64.const 32
                                    i64.shr_u
                                    local.tee 6
                                    i32.wrap_i64
                                    local.tee 2
                                    i32.const 8
                                    i32.sub
                                    i32.const -17
                                    i32.lt_u
                                    local.set 3
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          i32.const 8
                                          local.get 2
                                          local.get 3
                                          select
                                          local.tee 2
                                          br_table 0 (;@19;) 0 (;@19;) 0 (;@19;) 0 (;@19;) 2 (;@17;) 2 (;@17;) 2 (;@17;) 2 (;@17;) 1 (;@18;) 2 (;@17;)
                                        end
                                        local.get 5
                                        i64.const 4294967295
                                        i64.and
                                        local.set 5
                                        br 8 (;@10;)
                                      end
                                      local.get 5
                                      i64.const 9221120279990763520
                                      i64.add
                                      local.set 6
                                      i64.const 0
                                      local.set 5
                                      local.get 6
                                      i64.const 9223372036854775807
                                      i64.and
                                      local.tee 9
                                      i64.const 9218868437227405312
                                      i64.gt_u
                                      local.tee 2
                                      br_if 8 (;@9;)
                                      local.get 6
                                      f64.reinterpret_i64
                                      f64.trunc
                                      local.tee 15
                                      f64.const 0x0p+0 (;=0;)
                                      f64.add
                                      local.set 14
                                      local.get 15
                                      f64.const -0x1p+31 (;=-2.14748e+09;)
                                      f64.ge
                                      local.tee 3
                                      local.get 15
                                      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                                      f64.le
                                      i32.and
                                      i32.eqz
                                      local.tee 2
                                      if  ;; label = @18
                                        local.get 14
                                        i64.reinterpret_f64
                                        local.set 5
                                        br 7 (;@11;)
                                      end
                                      local.get 14
                                      i64.reinterpret_f64
                                      local.tee 5
                                      local.get 14
                                      i32.trunc_sat_f64_s
                                      local.tee 2
                                      f64.convert_i32_s
                                      i64.reinterpret_f64
                                      local.tee 6
                                      i64.ne
                                      local.tee 3
                                      br_if 6 (;@11;)
                                      local.get 2
                                      i64.extend_i32_u
                                      local.set 5
                                      br 7 (;@10;)
                                    end
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 11
                                  i32.const 5
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 5
                                    call $fn_135
                                    i32.const 5
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                    local.set 5
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 5
                                    i64.const -4294967296
                                    i64.and
                                    local.tee 6
                                    i64.const 25769803776
                                    i64.ne
                                    local.tee 2
                                    br_if 1 (;@15;)
                                  end
                                end
                                global.get 1
                                i32.eqz
                                br_if 4 (;@10;)
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 3
                                i64.load
                                local.set 6
                              end
                              global.get 1
                              i32.eqz
                              local.get 11
                              i32.const 6
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 6
                                call $fn_80
                                i32.const 6
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 2
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 2
                                br_if 10 (;@4;)
                                br 7 (;@7;)
                              end
                            end
                            global.get 1
                            i32.eqz
                            local.get 11
                            i32.const 7
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 5
                              call $fn_20
                              i32.const 7
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              i64.const 9007199254740991
                              local.set 9
                              local.get 14
                              f64.const 0x0p+0 (;=0;)
                              f64.lt
                              i32.eqz
                              local.tee 2
                              br_if 5 (;@8;)
                              br 7 (;@6;)
                            end
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            call $fn_47
                            unreachable
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          i64.const -42949672960
                          local.get 5
                          i64.const 9221120279990763520
                          i64.sub
                          local.get 14
                          i64.reinterpret_f64
                          i64.const 9223372036854775807
                          i64.and
                          local.tee 6
                          i64.const 9218868437227405312
                          i64.gt_u
                          local.tee 2
                          select
                          local.set 5
                        end
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 5
                        i64.const -4294967296
                        i64.and
                        local.tee 6
                        i64.const 25769803776
                        i64.eq
                        local.tee 2
                        br_if 6 (;@4;)
                      end
                    end
                    local.get 2
                    local.get 12
                    i32.const 8
                    i32.add
                    global.get 1
                    select
                    local.set 2
                    global.get 1
                    i32.eqz
                    local.get 11
                    i32.const 8
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 2
                      local.get 5
                      call $fn_480
                      i32.const 8
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 2
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      br_if 5 (;@4;)
                      local.get 12
                      i64.load offset=8
                      local.tee 9
                      i64.const 0
                      i64.lt_s
                      local.tee 2
                      br_if 3 (;@6;)
                    end
                  end
                  local.get 6
                  i64.const 12884901888
                  global.get 1
                  select
                  local.set 6
                end
                global.get 1
                i32.eqz
                local.get 11
                i32.const 9
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  i32.const 110
                  local.get 1
                  i32.const 0
                  call $fn_25
                  i32.const 9
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 8
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 8
                  i64.const -4294967296
                  i64.and
                  local.tee 5
                  i64.const 25769803776
                  i64.eq
                  local.tee 2
                  br_if 3 (;@4;)
                end
                global.get 1
                i32.eqz
                local.get 11
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  i32.const 41
                  call $fn_137
                  i32.const 10
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 5
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  i64.const 25769803776
                  i64.eq
                  local.tee 2
                  br_if 2 (;@5;)
                end
                global.get 1
                i32.eqz
                local.get 11
                i32.const 11
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  i32.const 48
                  call $fn_40
                  i32.const 11
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 2
                end
                global.get 1
                i32.const 2
                i32.eq
                local.get 3
                local.get 2
                i32.eqz
                global.get 1
                select
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  local.get 11
                  i32.const 12
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 5
                    call $fn_20
                    i32.const 12
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  br_if 2 (;@5;)
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  local.get 4
                  i32.store8 offset=40
                  local.get 1
                  i32.wrap_i64
                  local.tee 0
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 3
                  local.get 0
                  local.get 3
                  i32.store
                  local.get 2
                  local.get 1
                  i64.store
                  local.get 6
                  i64.const -38654705664
                  i64.ge_u
                  if  ;; label = @8
                    local.get 6
                    i32.wrap_i64
                    local.tee 0
                    i32.load
                    i32.const 1
                    i32.add
                    local.set 3
                    local.get 0
                    local.get 3
                    i32.store
                  end
                  local.get 2
                  local.get 9
                  i64.store offset=32
                  local.get 2
                  i64.const 12884901888
                  i64.store offset=24
                  local.get 2
                  local.get 8
                  i64.store offset=8
                  local.get 2
                  local.get 6
                  i64.store offset=16
                  local.get 2
                  local.get 2
                  i32.load16_u offset=40
                  i32.const 64767
                  i32.and
                  i32.store16 offset=40
                  local.get 5
                  i64.const -4294967296
                  i64.lt_u
                  br_if 5 (;@2;)
                  local.get 5
                  i32.wrap_i64
                  local.get 2
                  i32.store offset=32
                  br 5 (;@2;)
                end
              end
              global.get 1
              i32.eqz
              local.get 11
              i32.const 13
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 14154
                i32.const 0
                call $fn_51
                i32.const 13
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 11
            i32.const 14
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 8
              call $fn_20
              i32.const 14
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
          end
          global.get 1
          i32.eqz
          local.get 11
          i32.const 15
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 1
            call $fn_69
            drop
            i32.const 15
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        local.get 5
        i64.const 25769803776
        global.get 1
        select
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 12
        i32.const 16
        i32.add
        global.set 0
        local.get 5
        return
      end
      unreachable
    end
    local.set 10
    global.get 2
    i32.load
    local.get 10
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 10
    local.get 0
    i32.store
    local.get 10
    local.get 1
    i64.store offset=4 align=4
    local.get 10
    local.get 2
    i32.store offset=12
    local.get 10
    local.get 3
    i32.store offset=16
    local.get 10
    local.get 4
    i32.store offset=20
    local.get 10
    local.get 5
    i64.store offset=24 align=4
    local.get 10
    local.get 6
    i64.store offset=32 align=4
    local.get 10
    local.get 12
    i32.store offset=40
    local.get 10
    local.get 14
    f64.store offset=44 align=4
    local.get 10
    local.get 9
    i64.store offset=52 align=4
    local.get 10
    local.get 8
    i64.store offset=60 align=4
    local.get 10
    local.get 13
    i32.store offset=68
    global.get 2
    global.get 2
    i32.load
    i32.const 72
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1282
  ;; Initial table slot: 304
  (func $fn_1282 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64)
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
      local.set 6
      local.get 4
      i32.load offset=32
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
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 40
        call $via_QTS_Eval_45
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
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
          local.get 2
          i32.load offset=8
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
          local.get 5
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 13467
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
        if  ;; label = @3
          i64.const 12884901888
          local.set 8
          local.get 2
          i64.load offset=16
          local.tee 1
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.ne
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
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.store offset=8
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 6
            local.get 1
            i32.const 0
            call $fn_25
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            local.tee 3
            if  ;; label = @5
              local.get 2
              i32.const 0
              i32.store offset=8
              i64.const 25769803776
              return
            end
            local.get 2
            i64.load offset=16
            local.set 8
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 8
            i32.const 0
            i32.const 0
            call $fn_62
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 8
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.store offset=8
          end
        end
        local.get 6
        local.get 2
        i32.const 32
        i32.add
        global.get 1
        select
        local.set 6
        loop  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.load
            local.tee 3
            local.get 2
            i32.load offset=4
            i32.lt_s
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
              local.get 2
              local.get 3
              i32.const 1
              i32.add
              local.tee 7
              i32.store
              local.get 6
              local.get 3
              i32.const 3
              i32.shl
              i32.add
              local.tee 3
              i64.load
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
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
            br_if 1 (;@3;)
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i64.load offset=16
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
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
          local.get 2
          i64.load offset=24
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 6
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 6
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
          i64.const 12884901888
          i64.store offset=24
          local.get 2
          i64.const 12884901888
          i64.store offset=16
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
    local.get 6
    i32.store offset=28
    local.get 4
    local.get 7
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1283
  ;; Initial table slot: 303
  (func $fn_1283 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64 i64)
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
      local.tee 6
      i32.load
      local.set 0
      local.get 6
      i32.load offset=12
      local.set 2
      local.get 6
      i32.load offset=16
      local.set 3
      local.get 6
      i32.load offset=20
      local.set 4
      local.get 6
      i32.load offset=24
      local.set 5
      local.get 6
      i64.load offset=28 align=4
      local.set 10
      local.get 6
      i32.load offset=36
      local.set 7
      local.get 6
      i64.load offset=40 align=4
      local.set 11
      local.get 6
      i64.load offset=48 align=4
      local.set 13
      local.get 6
      i32.load offset=56
      local.set 9
      local.get 6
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
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        local.tee 2
        i32.const 16
        i32.sub
        local.tee 3
        global.set 0
        local.get 4
        i32.const 0
        i32.store
        i64.const 25769803776
        local.set 10
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 40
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
          local.get 2
          i32.load offset=8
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
          local.get 8
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 13467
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
          i32.const 1
          i32.store offset=8
          local.get 2
          i32.const 32
          i32.add
          local.set 9
          local.get 2
          i32.load
          local.set 5
        end
        block  ;; label = @3
          loop  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.load offset=4
              local.get 5
              i32.le_s
              if  ;; label = @6
                local.get 4
                i32.const 1
                i32.store
                i64.const 12884901888
                local.set 10
                br 3 (;@3;)
              end
              local.get 2
              i64.load offset=16
              local.tee 1
              i64.const -4294967296
              i64.and
              local.tee 10
              i64.const 12884901888
              i64.eq
              local.set 7
              local.get 9
              local.get 5
              i32.const 3
              i32.shl
              i32.add
              local.set 5
            end
            local.get 7
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                i64.const 25769803776
                local.set 10
                local.get 5
                i64.load offset=8
                local.set 11
                local.get 5
                i64.load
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
                local.get 1
                local.get 11
                call $fn_245
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 1
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i64.const -4294967296
                i64.and
                local.tee 11
                i64.const 25769803776
                i64.eq
                local.tee 7
                br_if 3 (;@3;)
                local.get 2
                local.get 1
                i64.store offset=16
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i64.load offset=24
              local.tee 11
              i64.const -4294967296
              i64.and
              local.tee 10
              i64.const 12884901888
              i64.eq
              local.set 7
            end
            local.get 7
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 10
              i64.const 25769803776
              global.get 1
              select
              local.set 10
              global.get 1
              i32.eqz
              local.get 8
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                i32.const 110
                local.get 1
                i32.const 0
                call $fn_25
                i32.const 3
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 11
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 11
                i64.const -4294967296
                i64.and
                local.tee 13
                i64.const 25769803776
                i64.eq
                local.tee 7
                br_if 3 (;@3;)
                local.get 2
                local.get 11
                i64.store offset=24
              end
            end
            local.get 7
            local.get 3
            i32.const 12
            i32.add
            global.get 1
            select
            local.set 7
            global.get 1
            i32.eqz
            local.get 8
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 11
              i32.const 0
              i32.const 0
              local.get 7
              call $fn_416
              i32.const 4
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
              local.get 10
              i64.const -4294967296
              i64.and
              local.tee 13
              i64.const 25769803776
              i64.eq
              local.set 7
            end
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 7
                br_if 1 (;@5;)
                local.get 3
                i32.load offset=12
                local.set 7
              end
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 7
                    br_table 5 (;@3;) 2 (;@6;) 0 (;@8;) 2 (;@6;)
                  end
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 5
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 10
                  i32.const 109
                  local.get 10
                  i32.const 0
                  call $fn_25
                  i32.const 5
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 13
                end
                local.get 7
                local.get 13
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                global.get 1
                select
                local.tee 7
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 6
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 10
                    call $fn_20
                    i32.const 6
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  br_if 2 (;@5;)
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 7
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 13
                  call $fn_46
                  i32.const 7
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 7
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  local.get 7
                  i32.store offset=12
                  local.get 7
                  br_if 1 (;@6;)
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 8
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 10
                  i32.const 68
                  local.get 10
                  i32.const 0
                  call $fn_25
                  i32.const 8
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 1
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 9
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 10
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
                  local.get 1
                  local.set 10
                  br 4 (;@3;)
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
                local.get 10
                call $fn_20
                i32.const 10
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 11
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_20
                i32.const 11
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 12
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 11
                call $fn_20
                i32.const 12
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i64.const 12884901888
                i64.store offset=24
                local.get 2
                i64.const 12884901888
                i64.store offset=16
                local.get 5
                i64.load offset=8
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 13
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_20
                i32.const 13
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 5
                i64.load
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 14
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_20
                i32.const 14
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.get 2
                i32.load
                i32.const 2
                i32.add
                local.tee 5
                i32.store
                br 2 (;@4;)
              end
            end
          end
          local.get 10
          i64.const 25769803776
          global.get 1
          select
          local.set 10
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.const 0
          i32.store offset=8
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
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
    i32.store offset=12
    local.get 6
    local.get 3
    i32.store offset=16
    local.get 6
    local.get 4
    i32.store offset=20
    local.get 6
    local.get 5
    i32.store offset=24
    local.get 6
    local.get 10
    i64.store offset=28 align=4
    local.get 6
    local.get 7
    i32.store offset=36
    local.get 6
    local.get 11
    i64.store offset=40 align=4
    local.get 6
    local.get 13
    i64.store offset=48 align=4
    local.get 6
    local.get 9
    i32.store offset=56
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1284
  ;; Initial table slot: 305
  (func $fn_1284 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i64 i64 i64 i64 i32 i32 i32 i32)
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
      local.tee 13
      i32.load
      local.set 0
      local.get 13
      i32.load offset=12
      local.set 2
      local.get 13
      i32.load offset=16
      local.set 3
      local.get 13
      i32.load offset=20
      local.set 4
      local.get 13
      i32.load offset=24
      local.set 5
      local.get 13
      i64.load offset=28 align=4
      local.set 6
      local.get 13
      i32.load offset=36
      local.set 10
      local.get 13
      i32.load offset=40
      local.set 12
      local.get 13
      i64.load offset=44 align=4
      local.set 8
      local.get 13
      i64.load offset=52 align=4
      local.set 9
      local.get 13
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
        local.set 11
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        local.tee 2
        i32.const 16
        i32.sub
        local.tee 3
        global.set 0
        local.get 4
        i32.const 0
        i32.store
        i64.const 25769803776
        local.set 6
      end
      global.get 1
      i32.eqz
      local.get 11
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 41
        call $via_QTS_Eval_45
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 2
      end
      local.get 10
      local.get 2
      i32.eqz
      global.get 1
      select
      local.set 10
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 10
          br_if 1 (;@2;)
          local.get 2
          i32.load16_u offset=40
          local.tee 10
          i32.const 256
          i32.and
          local.set 12
        end
        local.get 12
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 11
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 8774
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
          local.get 10
          i32.const 512
          i32.and
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.store
            i64.const 12884901888
            local.set 6
            br 2 (;@2;)
          end
          local.get 2
          local.get 10
          i32.const 256
          i32.or
          local.tee 12
          i32.store16 offset=40
          local.get 10
          i32.const 255
          i32.and
          local.set 10
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                block  ;; label = @15
                                  local.get 10
                                  br_table 0 (;@15;) 6 (;@9;) 2 (;@13;) 6 (;@9;) 3 (;@12;) 6 (;@9;) 4 (;@11;) 6 (;@9;) 5 (;@10;) 6 (;@9;)
                                end
                                local.get 5
                                i32.eqz
                                local.set 10
                              end
                              block  ;; label = @14
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 10
                                  if  ;; label = @16
                                    local.get 2
                                    i64.load offset=8
                                    local.tee 1
                                    i64.const -38654705664
                                    i64.lt_u
                                    local.tee 10
                                    br_if 2 (;@14;)
                                    local.get 1
                                    i32.wrap_i64
                                    local.tee 10
                                    i32.load
                                    i32.const 1
                                    i32.add
                                    local.set 12
                                    local.get 10
                                    local.get 12
                                    i32.store
                                    br 2 (;@14;)
                                  end
                                  local.get 2
                                  i64.load
                                  local.set 1
                                end
                                global.get 1
                                i32.eqz
                                local.get 11
                                i32.const 2
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 1
                                  i32.const 6
                                  local.get 1
                                  i32.const 0
                                  call $fn_25
                                  i32.const 2
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 1
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 1
                                  i64.const -4294967296
                                  i64.and
                                  local.tee 6
                                  i64.const 25769803776
                                  i64.eq
                                  local.tee 10
                                  br_if 10 (;@5;)
                                end
                              end
                              local.get 10
                              local.get 5
                              i32.const 1
                              i32.ne
                              global.get 1
                              select
                              local.set 10
                              block  ;; label = @14
                                loop  ;; label = @15
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 2
                                    i64.load offset=32
                                    local.tee 6
                                    i64.const 0
                                    i64.le_s
                                    local.tee 12
                                    br_if 2 (;@14;)
                                    local.get 2
                                    local.get 6
                                    i64.const 1
                                    i64.sub
                                    i64.store offset=32
                                    local.get 2
                                    i64.load
                                    local.set 6
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 11
                                  i32.const 3
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 6
                                    local.get 1
                                    local.get 4
                                    call $fn_58
                                    i32.const 3
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                    local.set 6
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 6
                                    i64.const -4294967296
                                    i64.and
                                    local.tee 8
                                    i64.const 25769803776
                                    i64.eq
                                    local.set 12
                                  end
                                  local.get 12
                                  global.get 1
                                  i32.const 2
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    global.get 1
                                    i32.eqz
                                    local.get 11
                                    i32.const 4
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 1
                                      call $fn_20
                                      i32.const 4
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                    end
                                    global.get 1
                                    i32.eqz
                                    br_if 12 (;@4;)
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 11
                                  i32.const 5
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 6
                                    call $fn_20
                                    i32.const 5
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    block  ;; label = @17
                                      local.get 10
                                      i32.eqz
                                      local.tee 12
                                      if  ;; label = @18
                                        local.get 4
                                        i32.const 1
                                        i32.store
                                        br 1 (;@17;)
                                      end
                                      local.get 4
                                      i32.load
                                      i32.eqz
                                      local.tee 12
                                      br_if 2 (;@15;)
                                    end
                                  end
                                end
                                global.get 1
                                i32.eqz
                                local.get 11
                                i32.const 6
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 1
                                  call $fn_20
                                  i32.const 6
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  i64.const 12884901888
                                  local.set 6
                                  br 12 (;@3;)
                                end
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 2
                                i64.load
                                local.set 6
                              end
                              global.get 1
                              i32.eqz
                              local.get 11
                              i32.const 7
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 6
                                local.get 1
                                local.get 4
                                call $fn_58
                                i32.const 7
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 6
                              end
                              global.get 1
                              i32.eqz
                              local.get 11
                              i32.const 8
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 1
                                call $fn_20
                                i32.const 8
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 6
                                i64.const -4294967296
                                i64.and
                                i64.const 25769803776
                                i64.ne
                                br_if 11 (;@3;)
                                br 10 (;@4;)
                              end
                            end
                            local.get 10
                            local.get 5
                            i32.eqz
                            global.get 1
                            select
                            local.set 10
                            block  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 10
                                if  ;; label = @15
                                  local.get 2
                                  i64.load offset=8
                                  local.tee 8
                                  i64.const -38654705664
                                  i64.lt_u
                                  local.tee 10
                                  br_if 2 (;@13;)
                                  local.get 8
                                  i32.wrap_i64
                                  local.tee 10
                                  i32.load
                                  i32.const 1
                                  i32.add
                                  local.set 12
                                  local.get 10
                                  local.get 12
                                  i32.store
                                  br 2 (;@13;)
                                end
                                local.get 2
                                i64.load
                                local.set 1
                              end
                              global.get 1
                              i32.eqz
                              local.get 11
                              i32.const 9
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 1
                                i32.const 6
                                local.get 1
                                i32.const 0
                                call $fn_25
                                i32.const 9
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 8
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 8
                                i64.const -4294967296
                                i64.and
                                local.tee 1
                                i64.const 25769803776
                                i64.eq
                                local.tee 10
                                br_if 9 (;@5;)
                              end
                            end
                            local.get 10
                            local.get 5
                            i32.const 1
                            i32.eq
                            global.get 1
                            select
                            local.set 10
                            loop  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 2
                                i64.load
                                local.set 1
                              end
                              global.get 1
                              i32.eqz
                              local.get 11
                              i32.const 10
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 1
                                local.get 8
                                local.get 4
                                call $fn_58
                                i32.const 10
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 6
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 6
                                i64.const -4294967296
                                i64.and
                                local.tee 1
                                i64.const 25769803776
                                i64.ne
                                local.set 12
                              end
                              local.get 12
                              global.get 1
                              i32.const 2
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 10
                                  br_if 7 (;@8;)
                                  local.get 4
                                  i32.load
                                  br_if 7 (;@8;)
                                  local.get 2
                                  local.get 2
                                  i64.load offset=32
                                  local.tee 1
                                  i64.const 1
                                  i64.add
                                  i64.store offset=32
                                  local.get 3
                                  local.get 1
                                  i64.const 2147483648
                                  i64.add
                                  i64.const 4294967295
                                  i64.le_u
                                  local.tee 12
                                  if (result i64)  ;; label = @16
                                    local.get 1
                                    i64.const 4294967295
                                    i64.and
                                  else
                                    i64.const -42949672960
                                    local.get 1
                                    f64.convert_i64_s
                                    i64.reinterpret_f64
                                    local.tee 1
                                    i64.const 9221120279990763520
                                    i64.sub
                                    local.get 1
                                    i64.const 9223372036854775807
                                    i64.and
                                    i64.const 9218868437227405312
                                    i64.gt_u
                                    local.tee 12
                                    select
                                  end
                                  local.tee 1
                                  i64.store offset=8
                                  local.get 3
                                  local.get 6
                                  i64.store
                                  local.get 2
                                  i64.load offset=16
                                  local.set 9
                                end
                                global.get 1
                                i32.eqz
                                local.get 11
                                i32.const 11
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 9
                                  i64.const 12884901888
                                  i32.const 2
                                  local.get 3
                                  call $fn_29
                                  i32.const 11
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 9
                                end
                                global.get 1
                                i32.eqz
                                local.get 11
                                i32.const 12
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 1
                                  call $fn_20
                                  i32.const 12
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 9
                                  i64.const -4294967296
                                  i64.and
                                  local.tee 1
                                  i64.const 25769803776
                                  i64.eq
                                  local.set 12
                                end
                                local.get 12
                                global.get 1
                                i32.const 2
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  global.get 1
                                  i32.eqz
                                  local.get 11
                                  i32.const 13
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 6
                                    call $fn_20
                                    i32.const 13
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 11
                                  i32.const 14
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 8
                                    call $fn_20
                                    i32.const 14
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                  end
                                  global.get 1
                                  i32.eqz
                                  br_if 10 (;@5;)
                                end
                                global.get 1
                                i32.eqz
                                local.get 11
                                i32.const 15
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 9
                                  call $fn_46
                                  i32.const 15
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 12
                                end
                                global.get 1
                                i32.const 1
                                local.get 12
                                select
                                i32.eqz
                                br_if 6 (;@8;)
                                global.get 1
                                i32.eqz
                                local.get 11
                                i32.const 16
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 6
                                  call $fn_20
                                  i32.const 16
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                end
                                global.get 1
                                i32.eqz
                                br_if 1 (;@13;)
                              end
                            end
                            global.get 1
                            i32.eqz
                            local.get 11
                            i32.const 17
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 8
                              call $fn_20
                              i32.const 17
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            br_if 8 (;@4;)
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            i32.const 6
                            i32.const 110
                            local.get 5
                            select
                            local.set 10
                            local.get 2
                            i64.load offset=24
                            local.set 1
                          end
                          loop  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 1
                              i64.const -4294967296
                              i64.and
                              local.tee 6
                              i64.const 12884901888
                              i64.eq
                              local.set 12
                            end
                            local.get 12
                            global.get 1
                            i32.const 2
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 12
                              local.get 5
                              i32.eqz
                              global.get 1
                              select
                              local.set 12
                              block  ;; label = @14
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 12
                                  if  ;; label = @16
                                    local.get 2
                                    i64.load offset=8
                                    local.tee 1
                                    i64.const -38654705664
                                    i64.lt_u
                                    local.tee 12
                                    br_if 2 (;@14;)
                                    local.get 1
                                    i32.wrap_i64
                                    local.tee 12
                                    i32.load
                                    i32.const 1
                                    i32.add
                                    local.set 13
                                    local.get 12
                                    local.get 13
                                    i32.store
                                    br 2 (;@14;)
                                  end
                                  local.get 2
                                  i64.load
                                  local.set 1
                                end
                                global.get 1
                                i32.eqz
                                local.get 11
                                i32.const 18
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 1
                                  i32.const 6
                                  local.get 1
                                  i32.const 0
                                  call $fn_25
                                  i32.const 18
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 1
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 1
                                  i64.const -4294967296
                                  i64.and
                                  local.tee 6
                                  i64.const 25769803776
                                  i64.eq
                                  local.tee 12
                                  br_if 10 (;@5;)
                                end
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 2
                                i64.load
                                local.set 6
                              end
                              global.get 1
                              i32.eqz
                              local.get 11
                              i32.const 19
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 6
                                local.get 1
                                local.get 4
                                call $fn_58
                                i32.const 19
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 6
                              end
                              global.get 1
                              i32.eqz
                              local.get 11
                              i32.const 20
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 1
                                call $fn_20
                                i32.const 20
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 6
                                i64.const -4294967296
                                i64.and
                                i64.const 25769803776
                                i64.eq
                                br_if 10 (;@4;)
                                local.get 5
                                i32.const 1
                                i32.eq
                                br_if 11 (;@3;)
                                local.get 4
                                i32.load
                                br_if 11 (;@3;)
                                local.get 2
                                local.get 2
                                i64.load offset=32
                                local.tee 1
                                i64.const 1
                                i64.add
                                i64.store offset=32
                                local.get 3
                                local.get 1
                                i64.const 2147483648
                                i64.add
                                i64.const 4294967295
                                i64.le_u
                                local.tee 12
                                if (result i64)  ;; label = @15
                                  local.get 1
                                  i64.const 4294967295
                                  i64.and
                                else
                                  i64.const -42949672960
                                  local.get 1
                                  f64.convert_i64_s
                                  i64.reinterpret_f64
                                  local.tee 1
                                  i64.const 9221120279990763520
                                  i64.sub
                                  local.get 1
                                  i64.const 9223372036854775807
                                  i64.and
                                  i64.const 9218868437227405312
                                  i64.gt_u
                                  local.tee 12
                                  select
                                end
                                local.tee 8
                                i64.store offset=8
                                local.get 3
                                local.get 6
                                i64.store
                                local.get 2
                                i64.load offset=16
                                local.set 1
                              end
                              global.get 1
                              i32.eqz
                              local.get 11
                              i32.const 21
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 1
                                i64.const 12884901888
                                i32.const 2
                                local.get 3
                                call $fn_29
                                i32.const 21
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 1
                              end
                              global.get 1
                              i32.eqz
                              local.get 11
                              i32.const 22
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 6
                                call $fn_20
                                i32.const 22
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                              end
                              global.get 1
                              i32.eqz
                              local.get 11
                              i32.const 23
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 8
                                call $fn_20
                                i32.const 23
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 1
                                i64.const -4294967296
                                i64.and
                                local.tee 6
                                i64.const 25769803776
                                i64.eq
                                br_if 9 (;@5;)
                                local.get 1
                                i64.const -4294967297
                                i64.le_u
                                local.set 12
                              end
                              local.get 12
                              global.get 1
                              i32.const 2
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                global.get 1
                                i32.eqz
                                local.get 11
                                i32.const 24
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 1
                                  call $fn_20
                                  i32.const 24
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                end
                                global.get 1
                                i32.eqz
                                local.get 11
                                i32.const 25
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  i32.const 6686
                                  i32.const 0
                                  call $fn_23
                                  i32.const 25
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                end
                                global.get 1
                                i32.eqz
                                br_if 9 (;@5;)
                              end
                              global.get 1
                              i32.eqz
                              local.get 11
                              i32.const 26
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 1
                                i32.const 226
                                local.get 1
                                i32.const 0
                                call $fn_25
                                i32.const 26
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 8
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 8
                                i64.const -4294967296
                                i64.and
                                local.tee 6
                                i64.const 8589934592
                                i64.eq
                                local.get 6
                                i64.const 12884901888
                                i64.eq
                                i32.or
                                i32.eqz
                                local.set 12
                              end
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 12
                                  global.get 1
                                  i32.const 2
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 6
                                      i64.const 25769803776
                                      i64.ne
                                      local.tee 12
                                      br_if 2 (;@15;)
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 11
                                    i32.const 27
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 1
                                      call $fn_20
                                      i32.const 27
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                    end
                                    global.get 1
                                    i32.eqz
                                    br_if 11 (;@5;)
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 11
                                  i32.const 28
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 8
                                    call $fn_20
                                    i32.const 28
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                  end
                                  global.get 1
                                  i32.eqz
                                  br_if 1 (;@14;)
                                end
                                global.get 1
                                i32.eqz
                                local.get 11
                                i32.const 29
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 1
                                  local.get 8
                                  call $fn_245
                                  i32.const 29
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 6
                                end
                                global.get 1
                                i32.eqz
                                local.get 11
                                i32.const 30
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 8
                                  call $fn_20
                                  i32.const 30
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                end
                                global.get 1
                                i32.eqz
                                local.get 11
                                i32.const 31
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 1
                                  call $fn_20
                                  i32.const 31
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 6
                                  local.tee 1
                                  i64.const -4294967296
                                  i64.and
                                  local.tee 6
                                  i64.const 25769803776
                                  i64.eq
                                  local.tee 12
                                  br_if 10 (;@5;)
                                end
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 2
                                local.get 1
                                i64.store offset=24
                              end
                            end
                            global.get 1
                            i32.eqz
                            local.get 11
                            i32.const 32
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 1
                              local.get 10
                              local.get 1
                              i32.const 0
                              call $fn_25
                              i32.const 32
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 1
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 1
                              i64.const -4294967296
                              i64.and
                              local.tee 6
                              i64.const 25769803776
                              i64.eq
                              br_if 7 (;@6;)
                              local.get 5
                              i32.const 1
                              i32.eq
                              local.get 6
                              i64.const 4294967296
                              i64.or
                              local.tee 6
                              i64.const 12884901888
                              i64.eq
                              i32.and
                              i32.eqz
                              local.set 12
                            end
                            local.get 12
                            global.get 1
                            i32.const 2
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 2
                                i64.load offset=24
                                local.set 6
                              end
                              global.get 1
                              i32.eqz
                              local.get 11
                              i32.const 33
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 6
                                local.get 1
                                local.get 4
                                call $fn_58
                                i32.const 33
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 6
                              end
                              global.get 1
                              i32.eqz
                              local.get 11
                              i32.const 34
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 1
                                call $fn_20
                                i32.const 34
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 6
                                i64.const -4294967296
                                i64.and
                                local.tee 1
                                i64.const 25769803776
                                i64.eq
                                br_if 8 (;@6;)
                                local.get 4
                                i32.load
                                i32.eqz
                                local.tee 12
                                br_if 11 (;@3;)
                              end
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 4
                              i32.const 0
                              i32.store
                              local.get 2
                              i64.load offset=24
                              local.set 1
                            end
                            global.get 1
                            i32.eqz
                            local.get 11
                            i32.const 35
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 1
                              i32.const 0
                              call $fn_69
                              i32.const 35
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 12
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 2
                              i64.load offset=24
                              local.set 1
                            end
                            global.get 1
                            i32.eqz
                            local.get 11
                            i32.const 36
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 1
                              call $fn_20
                              i32.const 36
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              i64.const 12884901888
                              local.set 1
                              local.get 2
                              i64.const 12884901888
                              i64.store offset=24
                              br 1 (;@12;)
                            end
                          end
                        end
                        local.get 10
                        local.get 5
                        i32.eqz
                        global.get 1
                        select
                        local.set 10
                        block  ;; label = @11
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 10
                            if  ;; label = @13
                              local.get 2
                              i64.load offset=8
                              local.tee 6
                              i64.const -38654705664
                              i64.lt_u
                              local.tee 10
                              br_if 2 (;@11;)
                              local.get 6
                              i32.wrap_i64
                              local.tee 10
                              i32.load
                              i32.const 1
                              i32.add
                              local.set 12
                              local.get 10
                              local.get 12
                              i32.store
                              br 2 (;@11;)
                            end
                            local.get 2
                            i64.load
                            local.set 1
                          end
                          global.get 1
                          i32.eqz
                          local.get 11
                          i32.const 37
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 1
                            i32.const 6
                            local.get 1
                            i32.const 0
                            call $fn_25
                            i32.const 37
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 6
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 6
                            i64.const -4294967296
                            i64.and
                            local.tee 1
                            i64.const 25769803776
                            i64.eq
                            local.tee 10
                            br_if 7 (;@5;)
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 2
                          i64.load
                          local.set 1
                        end
                        global.get 1
                        i32.eqz
                        local.get 11
                        i32.const 38
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 1
                          local.get 6
                          local.get 4
                          call $fn_58
                          i32.const 38
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 1
                        end
                        global.get 1
                        i32.eqz
                        local.get 11
                        i32.const 39
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 6
                          call $fn_20
                          i32.const 39
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          i64.const 25769803776
                          local.set 6
                          local.get 1
                          i64.const -4294967296
                          i64.and
                          i64.const 25769803776
                          i64.eq
                          br_if 8 (;@3;)
                          local.get 5
                          i32.const 1
                          i32.eq
                          br_if 4 (;@7;)
                          local.get 4
                          i32.load
                          br_if 4 (;@7;)
                          local.get 2
                          local.get 2
                          i64.load offset=32
                          local.tee 6
                          i64.const 1
                          i64.add
                          i64.store offset=32
                          local.get 3
                          local.get 6
                          i64.const 2147483648
                          i64.add
                          i64.const 4294967295
                          i64.le_u
                          local.tee 10
                          if (result i64)  ;; label = @12
                            local.get 6
                            i64.const 4294967295
                            i64.and
                          else
                            i64.const -42949672960
                            local.get 6
                            f64.convert_i64_s
                            i64.reinterpret_f64
                            local.tee 6
                            i64.const 9221120279990763520
                            i64.sub
                            local.get 6
                            i64.const 9223372036854775807
                            i64.and
                            local.tee 6
                            i64.const 9218868437227405312
                            i64.gt_u
                            local.tee 10
                            select
                          end
                          local.tee 8
                          i64.store offset=8
                          local.get 3
                          local.get 1
                          i64.store
                          local.get 2
                          i64.load offset=16
                          local.set 1
                        end
                        global.get 1
                        i32.eqz
                        local.get 11
                        i32.const 40
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 1
                          i64.const 12884901888
                          i32.const 2
                          local.get 3
                          call $fn_29
                          i32.const 40
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 6
                        end
                        global.get 1
                        i32.eqz
                        local.get 11
                        i32.const 41
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 8
                          call $fn_20
                          i32.const 41
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 6
                          i64.const -4294967296
                          i64.and
                          local.tee 1
                          i64.const 25769803776
                          i64.eq
                          br_if 6 (;@5;)
                          br 8 (;@3;)
                        end
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 2
                        i64.load offset=32
                        local.tee 6
                        i64.const 0
                        i64.gt_s
                        local.set 10
                      end
                      local.get 10
                      global.get 1
                      i32.const 2
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 10
                        local.get 5
                        i32.eqz
                        global.get 1
                        select
                        local.set 10
                        block  ;; label = @11
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 10
                            if  ;; label = @13
                              local.get 2
                              i64.load offset=8
                              local.tee 1
                              i64.const -38654705664
                              i64.lt_u
                              br_if 2 (;@11;)
                              local.get 1
                              i32.wrap_i64
                              local.tee 10
                              i32.load
                              i32.const 1
                              i32.add
                              local.set 12
                              local.get 10
                              local.get 12
                              i32.store
                              br 2 (;@11;)
                            end
                            local.get 2
                            i64.load
                            local.set 1
                          end
                          global.get 1
                          i32.eqz
                          local.get 11
                          i32.const 42
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 1
                            i32.const 6
                            local.get 1
                            i32.const 0
                            call $fn_25
                            i32.const 42
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 1
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 1
                            i64.const -4294967296
                            i64.and
                            local.tee 6
                            i64.const 25769803776
                            i64.eq
                            br_if 7 (;@5;)
                            local.get 2
                            i64.load offset=32
                            local.set 6
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 2
                          local.get 6
                          i64.const 1
                          i64.sub
                          i64.store offset=32
                          local.get 2
                          i64.load
                          local.set 6
                        end
                        global.get 1
                        i32.eqz
                        local.get 11
                        i32.const 43
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 6
                          local.get 1
                          local.get 4
                          call $fn_58
                          i32.const 43
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 6
                        end
                        global.get 1
                        i32.eqz
                        local.get 11
                        i32.const 44
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 1
                          call $fn_20
                          i32.const 44
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          i64.const 25769803776
                          local.get 6
                          local.get 6
                          i64.const -4294967296
                          i64.and
                          i64.const 25769803776
                          i64.eq
                          select
                          local.set 6
                          br 8 (;@3;)
                        end
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 4
                        i32.const 1
                        i32.store
                        local.get 2
                        i64.load
                        local.set 1
                      end
                      global.get 1
                      i32.eqz
                      local.get 11
                      i32.const 45
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        i32.const 0
                        call $fn_69
                        i32.const 45
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 0
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        i64.const 25769803776
                        i64.const 12884901888
                        local.get 0
                        select
                        local.set 6
                        br 7 (;@3;)
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      call $fn_47
                      unreachable
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 11
                  i32.const 46
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 8
                    call $fn_20
                    i32.const 46
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  br_if 4 (;@3;)
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  local.set 6
                  br 4 (;@3;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i64.load offset=24
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 11
              i32.const 47
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                i32.const 0
                call $fn_69
                drop
                i32.const 47
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i64.load offset=24
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 11
              i32.const 48
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_20
                i32.const 48
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i64.const 12884901888
                i64.store offset=24
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i64.load
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 11
            i32.const 49
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 1
              call $fn_69
              drop
              i32.const 49
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
          end
          local.get 6
          i64.const 25769803776
          global.get 1
          select
          local.set 6
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.load16_u offset=40
          i32.const 64767
          i32.and
          local.set 10
          local.get 2
          local.get 10
          local.get 5
          if (result i32)  ;; label = @4
            i32.const 1
          else
            local.get 4
            i32.load
            i32.const 1
            i32.and
          end
          i32.const 9
          i32.shl
          i32.or
          i32.store16 offset=40
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.const 16
        i32.add
        global.set 0
        local.get 6
        return
      end
      unreachable
    end
    local.set 13
    global.get 2
    i32.load
    local.get 13
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 13
    local.get 0
    i32.store
    local.get 13
    local.get 1
    i64.store offset=4 align=4
    local.get 13
    local.get 2
    i32.store offset=12
    local.get 13
    local.get 3
    i32.store offset=16
    local.get 13
    local.get 4
    i32.store offset=20
    local.get 13
    local.get 5
    i32.store offset=24
    local.get 13
    local.get 6
    i64.store offset=28 align=4
    local.get 13
    local.get 10
    i32.store offset=36
    local.get 13
    local.get 12
    i32.store offset=40
    local.get 13
    local.get 8
    i64.store offset=44 align=4
    local.get 13
    local.get 9
    i64.store offset=52 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1285
  ;; Initial table slot: 306
  (func $fn_1285 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i32 i32 i64 i64)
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
      i32.load offset=12
      local.set 2
      local.get 6
      i32.load offset=16
      local.set 3
      local.get 6
      i32.load offset=20
      local.set 4
      local.get 6
      i32.load offset=24
      local.set 5
      local.get 6
      i64.load offset=28 align=4
      local.set 8
      local.get 6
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
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 42
        call $via_QTS_Eval_45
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
          i64.const 25769803776
          return
        end
        local.get 5
        i32.eqz
        local.set 3
        local.get 2
        i64.load
        local.set 1
      end
      local.get 3
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i64.load offset=8
          local.set 8
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 8
          local.get 4
          call $fn_58
          i32.const 1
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
          return
        end
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 6
        local.get 1
        i32.const 0
        call $fn_25
        i32.const 2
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
        i64.const -4294967296
        i64.and
        local.tee 1
        i64.const 8589934592
        i64.ne
        local.set 3
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            local.get 3
            if  ;; label = @5
              local.get 1
              i64.const 25769803776
              i64.eq
              br_if 3 (;@2;)
              local.get 1
              i64.const 12884901888
              i64.ne
              br_if 1 (;@4;)
            end
            local.get 4
            i32.const 1
            i32.store
            i64.const 12884901888
            return
          end
          local.get 2
          i64.load
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 8
          i32.const 0
          i32.const 0
          local.get 4
          call $fn_416
          i32.const 3
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 8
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
    i32.store offset=12
    local.get 6
    local.get 3
    i32.store offset=16
    local.get 6
    local.get 4
    i32.store offset=20
    local.get 6
    local.get 5
    i32.store offset=24
    local.get 6
    local.get 8
    i64.store offset=28 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1286
  ;; Initial table slot: 315
  (func $fn_1286 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i32)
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
      i64.load offset=12 align=4
      local.set 4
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i64.load
        local.set 4
        local.get 0
        i64.load offset=208
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 4
        i32.const 3
        i32.const -1
        call $fn_424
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
    local.get 4
    i64.store offset=12 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1287
  ;; Initial table slot: 314
  (func $fn_1287 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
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
      i32.load offset=24
      local.set 6
      local.get 4
      i32.load offset=28
      local.set 7
      local.get 4
      i32.load offset=32
      local.set 8
      local.get 4
      i32.load offset=36
      local.set 10
      local.get 4
      i32.load offset=40
      local.set 11
      local.get 4
      i32.load offset=44
      local.set 12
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
        local.set 9
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        local.tee 2
        i32.const 32
        i32.sub
        local.tee 6
        global.set 0
        local.get 3
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 9
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_41
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      local.get 2
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.ne
      global.get 1
      select
      local.tee 2
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 2
        local.get 6
        i32.const 8
        i32.add
        global.get 1
        select
        local.set 2
        global.get 1
        i32.eqz
        local.get 9
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.const 0
          call $fn_68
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
          local.get 1
          i32.wrap_i64
          local.tee 7
          i32.const 16
          i32.add
          local.set 8
          local.get 7
          i32.load offset=4
          local.tee 2
          i32.const 2147483647
          i32.and
          local.tee 10
          i32.const 3
          i32.sub
          local.set 11
          local.get 10
          i32.const 6
          i32.sub
          local.set 12
          i32.const 0
          local.set 3
        end
        loop  ;; label = @3
          local.get 2
          local.get 3
          local.get 10
          i32.lt_s
          global.get 1
          select
          local.tee 2
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  local.get 7
                  i32.load offset=4
                  i32.const 0
                  i32.ge_s
                  local.tee 5
                  i32.eqz
                  if  ;; label = @8
                    local.get 8
                    local.get 3
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    br 1 (;@7;)
                  end
                  local.get 3
                  local.get 8
                  i32.add
                  i32.load8_u
                end
                local.tee 2
                i32.const 37
                i32.ne
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 3
                  local.get 12
                  i32.gt_s
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 1
                  i32.add
                  local.set 2
                  block (result i32)  ;; label = @8
                    local.get 5
                    i32.eqz
                    if  ;; label = @9
                      local.get 8
                      local.get 2
                      i32.const 1
                      i32.shl
                      i32.add
                      i32.load16_u
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.get 8
                    i32.add
                    i32.load8_u
                  end
                  i32.const 117
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 3
                  i32.const 2
                  i32.add
                  i32.const 4
                  call $fn_581
                  local.tee 2
                  i32.const 0
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 5
                  i32.add
                  local.set 3
                  br 1 (;@6;)
                end
                i32.const 37
                local.set 2
                local.get 3
                local.get 11
                i32.gt_s
                br_if 0 (;@6;)
                local.get 7
                local.get 3
                i32.const 1
                i32.add
                i32.const 2
                call $fn_581
                local.tee 2
                i32.const 0
                i32.ge_s
                local.set 5
                local.get 2
                i32.const 37
                local.get 5
                select
                local.set 2
                local.get 3
                i32.const 2
                i32.add
                local.get 3
                local.get 5
                select
                local.set 3
              end
              local.get 6
              i32.const 8
              i32.add
              local.set 5
            end
            global.get 1
            i32.eqz
            local.get 9
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 5
              local.get 2
              call $fn_133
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
            if  ;; label = @5
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              br 2 (;@3;)
            end
          end
        end
        global.get 1
        i32.eqz
        local.get 9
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
        local.get 0
        local.get 6
        i32.const 8
        i32.add
        global.get 1
        select
        local.set 0
        global.get 1
        i32.eqz
        local.get 9
        i32.const 4
        i32.eq
        i32.or
        if (result i64)  ;; label = @3
          local.get 0
          call $fn_61
          i32.const 4
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        else
          local.get 1
        end
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const 32
        i32.add
        global.set 0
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
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 6
    i32.store offset=24
    local.get 4
    local.get 7
    i32.store offset=28
    local.get 4
    local.get 8
    i32.store offset=32
    local.get 4
    local.get 10
    i32.store offset=36
    local.get 4
    local.get 11
    i32.store offset=40
    local.get 4
    local.get 12
    i32.store offset=44
    global.get 2
    global.get 2
    i32.load
    i32.const 48
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1288
  ;; Initial table slot: 313
  (func $fn_1288 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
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
      i32.load offset=28
      local.set 8
      local.get 4
      i32.load offset=32
      local.set 9
      local.get 4
      i32.load offset=36
      local.set 10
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
        i32.const 32
        i32.sub
        local.tee 2
        global.set 0
        local.get 3
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_41
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      local.get 3
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.ne
      global.get 1
      select
      local.tee 3
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.wrap_i64
          local.tee 8
          i32.load offset=4
          i32.const 2147483647
          i32.and
          local.set 5
          local.get 2
          i32.const 8
          i32.add
          local.set 3
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          local.get 5
          call $fn_68
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 3
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 8
          i32.const 16
          i32.add
          local.set 9
          local.get 8
          i32.load offset=4
          i32.const 2147483647
          i32.and
          local.set 10
          i32.const 0
          local.set 3
        end
        loop  ;; label = @3
          local.get 5
          local.get 3
          local.get 10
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
              local.get 8
              i32.load offset=4
              i32.const 0
              i32.ge_s
              local.set 5
            end
            block  ;; label = @5
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    if  ;; label = @9
                      local.get 3
                      local.get 9
                      i32.add
                      i32.load8_u
                      local.set 5
                      br 1 (;@8;)
                    end
                    local.get 9
                    local.get 3
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    local.tee 5
                    i32.const 255
                    i32.gt_u
                    local.tee 6
                    br_if 2 (;@6;)
                  end
                  i32.const 34720
                  local.get 5
                  i32.const 69
                  call $fn_239
                  i32.eqz
                  local.tee 6
                  br_if 1 (;@6;)
                  local.get 2
                  i32.const 8
                  i32.add
                  local.set 6
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 6
                  local.get 5
                  call $fn_133
                  i32.const 2
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 5
                end
                global.get 1
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 6
              local.get 2
              i32.const 8
              i32.add
              global.get 1
              select
              local.set 6
              global.get 1
              i32.eqz
              local.get 7
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 6
                local.get 5
                call $fn_297
                i32.const 3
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
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              br 2 (;@3;)
            end
          end
        end
        global.get 1
        i32.eqz
        local.get 7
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
        local.get 0
        local.get 2
        i32.const 8
        i32.add
        global.get 1
        select
        local.set 0
        global.get 1
        i32.eqz
        local.get 7
        i32.const 5
        i32.eq
        i32.or
        if (result i64)  ;; label = @3
          local.get 0
          call $fn_61
          i32.const 5
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        else
          local.get 1
        end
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
    local.get 8
    i32.store offset=28
    local.get 4
    local.get 9
    i32.store offset=32
    local.get 4
    local.get 10
    i32.store offset=36
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1289
  ;; Initial table slot: 312
  (func $fn_1289 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const -64
      i32.add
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
      i32.load offset=28
      local.set 8
      local.get 5
      i32.load offset=32
      local.set 9
      local.get 5
      i32.load offset=36
      local.set 10
      local.get 5
      i32.load offset=40
      local.set 11
      local.get 5
      i32.load offset=44
      local.set 12
      local.get 5
      i32.load offset=48
      local.set 13
      local.get 5
      i32.load offset=52
      local.set 14
      local.get 5
      i32.load offset=56
      local.set 15
      local.get 5
      i32.load offset=60
      local.set 16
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
        local.tee 2
        i32.const 32
        i32.sub
        local.tee 8
        global.set 0
        local.get 3
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_41
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      local.get 2
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      global.get 1
      select
      local.set 2
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          br_if 1 (;@2;)
          local.get 1
          i32.wrap_i64
          local.tee 13
          i32.load offset=4
          i32.const 2147483647
          i32.and
          local.set 3
          local.get 8
          i32.const 8
          i32.add
          local.set 2
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          local.get 3
          call $fn_68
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
          local.get 13
          i32.const 16
          i32.add
          local.set 11
          i32.const 0
          local.set 2
        end
        block  ;; label = @3
          loop  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 13
              i32.load offset=4
              local.tee 6
              i32.const 2147483647
              i32.and
              local.tee 12
              local.get 2
              i32.gt_s
              local.set 3
            end
            local.get 3
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.const 1
                i32.add
                local.set 10
                local.get 6
                i32.const 0
                i32.ge_s
                local.set 3
              end
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 3
                    if  ;; label = @9
                      local.get 2
                      local.get 11
                      i32.add
                      i32.load8_u
                      local.set 3
                      br 1 (;@8;)
                    end
                    local.get 11
                    local.get 2
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    local.tee 3
                    i32.const 255
                    i32.gt_u
                    local.tee 9
                    br_if 2 (;@6;)
                  end
                  block  ;; label = @8
                    local.get 3
                    i32.const 223
                    i32.and
                    i32.const 65
                    i32.sub
                    i32.const 26
                    i32.lt_u
                    local.get 3
                    i32.const 48
                    i32.sub
                    i32.const 10
                    i32.lt_u
                    i32.or
                    local.tee 9
                    br_if 0 (;@8;)
                    i32.const 23239
                    local.get 3
                    i32.const 9
                    call $fn_239
                    local.tee 9
                    br_if 0 (;@8;)
                    local.get 4
                    br_if 2 (;@6;)
                    local.get 3
                    call $fn_827
                    i32.eqz
                    local.tee 9
                    br_if 2 (;@6;)
                  end
                  local.get 8
                  i32.const 8
                  i32.add
                  local.set 2
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 2
                  local.get 3
                  call $fn_133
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
                if  ;; label = @7
                  local.get 10
                  local.set 2
                  br 3 (;@4;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.const 64512
                  i32.and
                  local.tee 9
                  i32.const 55296
                  i32.ne
                  if  ;; label = @8
                    local.get 9
                    i32.const 56320
                    i32.ne
                    local.tee 2
                    br_if 1 (;@7;)
                    i32.const 9401
                    local.set 9
                    br 5 (;@3;)
                  end
                  i32.const 9037
                  local.set 9
                  local.get 10
                  local.get 12
                  i32.ge_s
                  local.tee 12
                  br_if 4 (;@3;)
                  block (result i32)  ;; label = @8
                    local.get 6
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 11
                      local.get 10
                      i32.const 1
                      i32.shl
                      i32.add
                      i32.load16_u
                      br 1 (;@8;)
                    end
                    local.get 10
                    local.get 11
                    i32.add
                    i32.load8_u
                  end
                  local.tee 6
                  i32.const 64512
                  i32.and
                  i32.const 56320
                  i32.ne
                  br_if 4 (;@3;)
                  local.get 2
                  i32.const 2
                  i32.add
                  local.set 10
                  local.get 6
                  local.get 3
                  i32.const 10
                  i32.shl
                  i32.add
                  i32.const 56613888
                  i32.sub
                  local.set 3
                end
                local.get 3
                i32.const 127
                i32.le_s
                local.set 2
              end
              local.get 14
              local.get 2
              global.get 1
              select
              local.tee 14
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 2
                local.get 8
                i32.const 8
                i32.add
                global.get 1
                select
                local.set 2
                global.get 1
                i32.eqz
                local.get 7
                i32.const 3
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 2
                  local.get 3
                  call $fn_297
                  i32.const 3
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 10
                  local.set 2
                  br 3 (;@4;)
                end
              end
              local.get 14
              i32.eqz
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  i32.const 2047
                  i32.le_u
                  local.set 6
                  local.get 8
                  i32.const 8
                  i32.add
                  local.set 2
                end
                local.get 3
                i32.const 6
                i32.shr_u
                i32.const 192
                i32.or
                local.get 6
                i32.const 0
                local.get 15
                local.get 6
                global.get 1
                select
                local.tee 15
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                global.get 1
                select
                select
                local.set 6
                local.get 15
                i32.eqz
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 8
                    i32.const 8
                    i32.add
                    local.set 9
                    local.get 3
                    i32.const 65535
                    i32.le_u
                    local.set 6
                  end
                  local.get 3
                  i32.const 12
                  i32.shr_u
                  i32.const 224
                  i32.or
                  local.get 6
                  i32.const 0
                  local.get 16
                  local.get 6
                  global.get 1
                  select
                  local.tee 16
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  global.get 1
                  select
                  select
                  local.set 6
                  local.get 16
                  i32.eqz
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      i32.const 18
                      i32.shr_u
                      i32.const 240
                      i32.or
                      local.set 12
                      local.get 8
                      i32.const 8
                      i32.add
                      local.set 6
                    end
                    global.get 1
                    i32.eqz
                    local.get 7
                    i32.const 4
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 6
                      local.get 12
                      call $fn_297
                      i32.const 4
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    if (result i32)  ;; label = @9
                      local.get 6
                    else
                      local.get 3
                      i32.const 12
                      i32.shr_u
                      i32.const 63
                      i32.and
                      i32.const 128
                      i32.or
                    end
                    local.set 6
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 5
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 9
                    local.get 6
                    call $fn_297
                    i32.const 5
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  if (result i32)  ;; label = @8
                    local.get 6
                  else
                    local.get 3
                    i32.const 6
                    i32.shr_u
                    i32.const 63
                    i32.and
                    i32.const 128
                    i32.or
                  end
                  local.set 6
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 6
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 2
                  local.get 6
                  call $fn_297
                  i32.const 6
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                local.get 3
                local.get 3
                i32.const 63
                i32.and
                i32.const 128
                i32.or
                global.get 1
                select
                local.set 3
                global.get 1
                i32.eqz
                local.get 7
                i32.const 7
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 2
                  local.get 3
                  call $fn_297
                  i32.const 7
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 10
                  local.set 2
                  br 3 (;@4;)
                end
              end
            end
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 8
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_20
            i32.const 8
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          local.get 0
          local.get 8
          i32.const 8
          i32.add
          global.get 1
          select
          local.set 0
          global.get 1
          i32.eqz
          local.get 7
          i32.const 9
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            call $fn_61
            i32.const 9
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
        local.get 7
        i32.const 10
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 9
          call $fn_582
          i32.const 10
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 11
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 11
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 8
          i32.load offset=8
          i32.load offset=16
          local.tee 0
          i32.const 16
          i32.add
          local.set 2
          local.get 8
          i32.load offset=12
          local.set 3
          local.get 0
          i32.load offset=4
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 12
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 2
          local.get 3
          local.get 0
          call_indirect (type 0)
          i32.const 12
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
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
        local.get 8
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
    local.get 8
    i32.store offset=28
    local.get 5
    local.get 9
    i32.store offset=32
    local.get 5
    local.get 10
    i32.store offset=36
    local.get 5
    local.get 11
    i32.store offset=40
    local.get 5
    local.get 12
    i32.store offset=44
    local.get 5
    local.get 13
    i32.store offset=48
    local.get 5
    local.get 14
    i32.store offset=52
    local.get 5
    local.get 15
    i32.store offset=56
    local.get 5
    local.get 16
    i32.store offset=60
    global.get 2
    global.get 2
    i32.load
    i32.const -64
    i32.sub
    i32.store
    i64.const 0)
