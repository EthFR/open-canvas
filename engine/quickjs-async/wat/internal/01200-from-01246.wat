  ;; Function 1246
  ;; Initial table slot: 277
  (func $fn_1246 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64)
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
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i64.load offset=20 align=4
      local.set 7
      local.get 4
      i32.load offset=28
      local.set 6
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
        local.get 3
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_39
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
        local.tee 7
        i64.const 25769803776
        i64.ne
        local.set 2
      end
      global.get 1
      i32.const 2
      i32.eq
      local.get 6
      local.get 2
      global.get 1
      select
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          i64.load offset=8
          local.set 7
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 7
          call $fn_50
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 2
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            local.get 2
            i32.eqz
            global.get 1
            select
            local.tee 3
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              local.get 5
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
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
              br_if 1 (;@4;)
            end
            local.get 3
            local.get 1
            i32.wrap_i64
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
              i32.const 0
              local.get 3
              local.get 2
              call $fn_75
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 3
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 2
              call $fn_26
              i32.const 4
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 5
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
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
            local.get 3
            i32.const 0
            i32.ge_s
            i32.and
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i64.const 25769803776
            return
          end
        end
        global.get 1
        if (result i64)  ;; label = @3
          local.get 1
        else
          local.get 3
          i32.const 0
          i32.ne
          i64.extend_i32_u
          i64.const 4294967296
          i64.or
        end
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
    local.get 4
    local.get 7
    i64.store offset=20 align=4
    local.get 4
    local.get 6
    i32.store offset=28
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1247
  ;; Initial table slot: 276
  (func $fn_1247 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i64 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 68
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
      local.set 10
      local.get 4
      i64.load offset=44 align=4
      local.set 9
      local.get 4
      i64.load offset=52 align=4
      local.set 11
      local.get 4
      i64.load offset=60 align=4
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
        i64.const 25769803776
        local.set 12
        local.get 3
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        call $fn_104
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 10
      end
      local.get 3
      local.get 10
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
        local.get 8
        i64.const 12884901888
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
          i32.const 0
          call $fn_198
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
          i64.const -4294967296
          i64.and
          local.tee 6
          i64.const 25769803776
          i64.eq
          local.set 3
        end
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.const 1
            local.get 3
            select
            i32.eqz
            br_if 0 (;@4;)
            global.get 1
            i32.eqz
            local.get 5
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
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
              br_if 4 (;@1;)
              drop
              local.set 8
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 8
              i64.const -4294967296
              i64.and
              local.tee 6
              i64.const 25769803776
              i64.eq
              local.set 3
            end
            block  ;; label = @5
              global.get 1
              i32.const 1
              local.get 3
              select
              i32.eqz
              br_if 0 (;@5;)
              loop  ;; label = @6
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
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  local.get 8
                  local.get 3
                  call $fn_58
                  i32.const 3
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 6
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i64.const -4294967296
                  i64.and
                  local.tee 9
                  i64.const 25769803776
                  i64.eq
                  br_if 2 (;@5;)
                  local.get 2
                  i32.load offset=12
                  if  ;; label = @8
                    local.get 10
                    local.set 12
                    br 5 (;@3;)
                  end
                  local.get 6
                  i64.const -4294967297
                  i64.le_u
                  local.set 3
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 3
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      local.get 5
                      i32.const 4
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        call $fn_38
                        i32.const 4
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 5
                    i32.const 5
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 6
                      i64.const 0
                      call $fn_81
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
                    if  ;; label = @9
                      local.get 9
                      i64.const -4294967296
                      i64.and
                      local.tee 11
                      i64.const 25769803776
                      i64.eq
                      local.tee 3
                      br_if 1 (;@8;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 5
                    i32.const 6
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 6
                      i64.const 1
                      call $fn_81
                      i32.const 6
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 11
                    end
                    local.get 3
                    local.get 11
                    i64.const -4294967296
                    i64.and
                    i64.const 25769803776
                    i64.eq
                    global.get 1
                    select
                    local.tee 3
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      local.get 5
                      i32.const 7
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 9
                        call $fn_20
                        i32.const 7
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 5
                    i32.const 8
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 10
                      local.get 9
                      local.get 11
                      i32.const 16391
                      call $fn_161
                      i32.const 8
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
                      local.get 3
                      i32.const 0
                      i32.ge_s
                      local.tee 3
                      br_if 2 (;@7;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 5
                  i32.const 9
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 6
                    call $fn_20
                    i32.const 9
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
                local.get 5
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 6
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
                br_if 0 (;@6;)
              end
            end
            global.get 1
            i32.eqz
            local.get 1
            i64.const -4294967296
            i64.lt_u
            i32.and
            br_if 0 (;@4;)
            global.get 1
            i32.eqz
            local.get 5
            i32.const 11
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 1
              call $fn_69
              drop
              i32.const 11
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
          i32.const 12
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 8
            call $fn_20
            i32.const 12
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.set 8
            local.get 10
            local.set 1
          end
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 13
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 8
          call $fn_20
          i32.const 13
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 14
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 14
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
        local.get 12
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
    local.get 10
    i64.store offset=36 align=4
    local.get 4
    local.get 9
    i64.store offset=44 align=4
    local.get 4
    local.get 11
    i64.store offset=52 align=4
    local.get 4
    local.get 12
    i64.store offset=60 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 68
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1248
  ;; Initial table slot: 275
  (func $fn_1248 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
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
      local.set 7
      local.get 5
      i64.load offset=32 align=4
      local.set 12
      local.get 5
      i32.load offset=40
      local.set 9
      local.get 5
      i32.load offset=44
      local.set 10
      local.get 5
      i32.load offset=48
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
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 48
        i32.sub
        local.tee 2
        global.set 0
        local.get 3
        i64.load
        local.tee 12
        i64.const -4294967296
        i64.lt_u
        local.set 3
        i64.const 4294967297
        local.set 1
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          br_if 1 (;@2;)
          local.get 2
          i32.const 44
          i32.add
          local.set 3
          local.get 2
          i32.const 40
          i32.add
          local.set 6
          local.get 12
          i32.wrap_i64
          local.set 9
          i64.const 25769803776
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          local.get 6
          local.get 9
          i32.const 3
          call $fn_120
          i32.const 0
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
          local.get 3
          br_if 1 (;@2;)
          local.get 2
          i32.load offset=44
          local.set 10
          local.get 2
          i32.load offset=40
          local.set 11
          i32.const 0
          local.set 3
        end
        block (result i64)  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              local.get 6
              local.get 3
              local.get 11
              i32.ne
              global.get 1
              select
              local.tee 6
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i32.const 8
                  i32.add
                  local.set 7
                  local.get 10
                  local.get 3
                  i32.const 3
                  i32.shl
                  i32.add
                  i32.load offset=4
                  local.set 6
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 1
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 7
                  local.get 9
                  local.get 6
                  call $fn_75
                  i32.const 1
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 6
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i32.const 0
                  i32.lt_s
                  br_if 3 (;@4;)
                  local.get 6
                  i32.eqz
                  local.set 6
                end
                block  ;; label = @7
                  global.get 1
                  i32.const 1
                  local.get 6
                  select
                  i32.eqz
                  br_if 0 (;@7;)
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 7
                    call $fn_79
                    i32.const 2
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    i32.load offset=8
                    local.tee 6
                    i32.const 1
                    i32.and
                    i32.eqz
                    local.set 7
                    local.get 7
                    local.get 6
                    i32.const 2
                    i32.and
                    i32.eqz
                    local.get 4
                    i32.eqz
                    i32.or
                    i32.and
                    local.tee 6
                    br_if 1 (;@7;)
                    i64.const 4294967296
                    br 5 (;@3;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  i32.const 1
                  i32.add
                  local.set 3
                  br 2 (;@5;)
                end
              end
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 12
              call $fn_157
              i32.const 3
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
              local.get 3
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
              local.get 3
              i32.const 1
              i32.ne
              i64.extend_i32_u
              i64.const 4294967296
              i64.or
              br 2 (;@3;)
            end
          end
          local.get 1
          i64.const 25769803776
          global.get 1
          select
        end
        local.set 1
        global.get 1
        i32.eqz
        local.get 8
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 10
          local.get 11
          call $fn_89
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
        i32.const 48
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
    local.get 7
    i32.store offset=28
    local.get 5
    local.get 12
    i64.store offset=32 align=4
    local.get 5
    local.get 9
    i32.store offset=40
    local.get 5
    local.get 10
    i32.store offset=44
    local.get 5
    local.get 11
    i32.store offset=48
    global.get 2
    global.get 2
    i32.load
    i32.const 52
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1249
  ;; Initial table slot: 273
  (func $fn_1249 (type 2) (param i32 i64 i32 i32) (result i64)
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
      i64.load offset=4 align=4
      local.set 1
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
      local.set 7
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i64.load
        local.set 8
        i64.const 12884901888
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 8
        call $fn_39
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 8
      end
      local.get 7
      local.get 8
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      global.get 1
      select
      local.set 7
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 7
          br_if 1 (;@2;)
          i32.const 1
          local.get 2
          local.get 2
          i32.const 1
          i32.le_s
          select
          local.set 7
          i32.const 1
          local.set 2
        end
        loop  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 7
            i32.eq
            if  ;; label = @5
              local.get 8
              return
            end
            local.get 2
            i32.const 3
            i32.shl
            local.get 3
            i32.add
            i64.load
            local.tee 1
            i64.const 4294967296
            i64.or
            i64.const -4294967296
            i64.and
            i64.const 12884901888
            i64.ne
            local.set 4
          end
          local.get 4
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 6
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_39
              i32.const 1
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
              local.tee 4
              br_if 3 (;@2;)
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 8
              local.get 1
              i64.const 12884901888
              i32.const 1
              call $fn_739
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 4
            end
            global.get 1
            i32.const 1
            local.get 4
            select
            i32.eqz
            br_if 2 (;@2;)
            global.get 1
            i32.eqz
            local.get 6
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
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
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            br 1 (;@3;)
          end
        end
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 4
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 8
        call $fn_20
        i32.const 4
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 5
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_20
        i32.const 5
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
    local.get 8
    i64.store offset=20 align=4
    local.get 5
    local.get 7
    i32.store offset=28
    local.get 5
    local.get 4
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1250
  ;; Initial table slot: 272
  (func $fn_1250 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i32)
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i64.load offset=8
        local.set 4
        local.get 3
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 4
        call $fn_70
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
        i64.const 4294967296
        i64.or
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
  ;; Function 1251
  ;; Initial table slot: 271
  (func $fn_1251 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64 i64)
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
      local.set 10
      local.get 4
      i32.load offset=28
      local.set 5
      local.get 4
      i64.load offset=32 align=4
      local.set 11
      local.get 4
      i32.load offset=40
      local.set 7
      local.get 4
      i32.load offset=44
      local.set 8
      local.get 4
      i32.load offset=48
      local.set 9
      local.get 4
      i64.load offset=52 align=4
      local.set 13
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
        i32.const 32
        i32.sub
        local.tee 2
        global.set 0
        i64.const 25769803776
        local.set 10
        local.get 3
        i64.load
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
        call $fn_39
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 11
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 11
        i64.const -4294967296
        i64.and
        local.tee 1
        i64.const 25769803776
        i64.ne
        local.set 3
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
          i32.const 24
          i32.add
          local.set 7
          local.get 11
          i32.wrap_i64
          local.set 8
          local.get 2
          i32.const 28
          i32.add
          local.set 3
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          local.get 7
          local.get 8
          i32.const 3
          call $fn_120
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 3
        end
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.const 1
            local.get 3
            select
            i32.eqz
            if  ;; label = @5
              i64.const 12884901888
              local.set 1
              local.get 2
              i32.load offset=24
              local.set 7
              local.get 2
              i32.load offset=28
              local.set 8
              br 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              call $fn_104
              i32.const 2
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
              local.get 2
              i32.load offset=24
              local.set 7
              local.get 2
              i32.load offset=28
              local.set 8
              local.get 1
              i64.const 25769803776
              i64.eq
              if  ;; label = @6
                i64.const 25769803776
                local.set 1
                br 2 (;@4;)
              end
              i32.const 0
              local.set 3
            end
            loop  ;; label = @5
              local.get 5
              local.get 3
              local.get 7
              i32.ne
              global.get 1
              select
              local.tee 5
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 8
                  local.get 3
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 5
                  i32.load offset=4
                  local.set 9
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 3
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 9
                  call $fn_88
                  i32.const 3
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 10
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 10
                  i64.const 25769803776
                  i64.eq
                  local.tee 9
                  br_if 3 (;@4;)
                  local.get 2
                  local.get 10
                  i64.store offset=8
                  local.get 2
                  local.get 11
                  i64.store
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 4
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 11
                  local.get 0
                  local.get 2
                  i32.const 0
                  call $fn_840
                  i32.const 4
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 13
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 5
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 10
                  call $fn_20
                  i32.const 5
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 13
                  i64.const -4294967296
                  i64.and
                  local.tee 10
                  i64.const 12884901888
                  i64.ne
                  local.set 9
                end
                local.get 9
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 10
                    i64.const 25769803776
                    i64.eq
                    local.tee 9
                    br_if 4 (;@4;)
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
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    local.get 5
                    local.get 13
                    i32.const 16391
                    call $fn_31
                    i32.const 6
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 5
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    i32.const 0
                    i32.lt_s
                    local.tee 5
                    br_if 4 (;@4;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  i32.const 1
                  i32.add
                  local.set 3
                  br 2 (;@5;)
                end
              end
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 7
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 8
              local.get 7
              call $fn_89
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
          global.get 1
          i32.eqz
          local.get 6
          i32.const 8
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 8
            local.get 7
            call $fn_89
            i32.const 8
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 9
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 11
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
            local.get 1
            local.set 11
            i64.const 25769803776
            local.set 1
          end
        end
        local.get 10
        local.get 1
        global.get 1
        select
        local.set 10
        global.get 1
        i32.eqz
        local.get 6
        i32.const 10
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 11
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
        local.get 2
        i32.const 32
        i32.add
        global.set 0
        local.get 10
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
    local.get 10
    i64.store offset=20 align=4
    local.get 4
    local.get 5
    i32.store offset=28
    local.get 4
    local.get 11
    i64.store offset=32 align=4
    local.get 4
    local.get 7
    i32.store offset=40
    local.get 4
    local.get 8
    i32.store offset=44
    local.get 4
    local.get 9
    i32.store offset=48
    local.get 4
    local.get 13
    i64.store offset=52 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1252
  ;; Initial table slot: 267
  (func $fn_1252 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i64)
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
      i32.load offset=12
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 17
        local.get 4
        call $via_QTS_Dump_312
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
    i32.store offset=12
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1253
  ;; Initial table slot: 266
  (func $fn_1253 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i64)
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
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 2
        i32.const 0
        call $via_QTS_Dump_312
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
  ;; Function 1254
  ;; Initial table slot: 265
  (func $fn_1254 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i64)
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
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 1
        i32.const 0
        call $via_QTS_Dump_312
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
  ;; Function 1255
  ;; Initial table slot: 264
  (func $fn_1255 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i32)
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i64.load offset=8
        local.set 4
        local.get 3
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 4
        call $fn_824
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
        if  ;; label = @3
          i64.const 25769803776
          local.set 1
        else
          local.get 1
          i64.const -38654705664
          i64.ge_u
          if  ;; label = @4
            local.get 1
            i32.wrap_i64
            local.tee 0
            i32.load
            i32.const 1
            i32.add
            local.set 2
            local.get 0
            local.get 2
            i32.store
          end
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
  ;; Function 1256
  ;; Initial table slot: 262
  (func $fn_1256 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i32)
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i64.load offset=8
        local.set 4
        local.get 3
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 4
        i32.const 1
        call $fn_281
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
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          i64.const 25769803776
          return
        end
        local.get 1
        i64.const -38654705664
        i64.ge_u
        if  ;; label = @3
          local.get 1
          i32.wrap_i64
          local.tee 0
          i32.load
          i32.const 1
          i32.add
          local.set 2
          local.get 0
          local.get 2
          i32.store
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
  ;; Function 1257
  ;; Initial table slot: 260
  (func $fn_1257 (type 2) (param i32 i64 i32 i32) (result i64)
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
        local.get 3
        i64.load
        local.tee 1
        i64.const -4294967297
        i64.gt_u
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 6
        i64.const 8589934592
        i64.eq
        i32.or
        i32.eqz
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
        local.get 5
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 14745
          i32.const 0
          call $fn_23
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
      local.get 5
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_145
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      block  ;; label = @2
        local.get 2
        local.get 1
        i64.const 25769803776
        i64.ne
        global.get 1
        select
        local.tee 2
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
            local.tee 6
            i64.const -4294967296
            i64.and
            i64.const 12884901888
            i64.eq
            local.tee 2
            br_if 2 (;@2;)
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
            local.get 6
            call $fn_824
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          global.get 1
          local.get 2
          i32.or
          i32.eqz
          br_if 1 (;@2;)
          global.get 1
          i32.eqz
          local.get 5
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_20
            i32.const 3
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
    i32.store
    i64.const 0)
  ;; Function 1258
  ;; Initial table slot: 287
  (func $fn_1258 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 44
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
      local.set 8
      local.get 5
      i64.load offset=36 align=4
      local.set 9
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
        call $fn_39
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
        i64.eq
        local.set 6
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            br_if 1 (;@3;)
            local.get 3
            i64.load
            local.set 9
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 9
            call $fn_50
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
            i32.eqz
            local.tee 6
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 6
            local.get 1
            i32.wrap_i64
            global.get 1
            select
            local.set 6
            global.get 1
            i32.eqz
            local.get 7
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 2
              local.get 6
              local.get 3
              call $fn_75
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 6
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 0
            i32.lt_s
            i32.and
            br_if 2 (;@2;)
            local.get 6
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                i64.const 12884901888
                local.set 8
                block  ;; label = @7
                  local.get 2
                  i32.load8_u
                  i32.const 16
                  i32.and
                  i32.eqz
                  local.tee 6
                  br_if 0 (;@7;)
                  i32.const 24
                  i32.const 16
                  local.get 4
                  select
                  local.get 2
                  i32.add
                  i64.load
                  local.tee 8
                  i64.const -38654705664
                  i64.lt_u
                  local.tee 4
                  br_if 0 (;@7;)
                  local.get 8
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
                call $fn_79
                i32.const 3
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
            local.get 7
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_335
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
              local.tee 9
              i64.const 8589934592
              i64.eq
              if  ;; label = @6
                i64.const 12884901888
                local.set 8
                br 4 (;@2;)
              end
              local.get 9
              i64.const 25769803776
              i64.eq
              local.tee 6
              br_if 3 (;@2;)
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 5
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              call $fn_128
              i32.const 5
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 6
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 6
              i32.eqz
              local.tee 6
              br_if 1 (;@4;)
            end
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 3
        i32.const 0
        global.get 1
        select
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.const 6
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 3
        call $fn_26
        i32.const 6
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.const 7
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_20
        i32.const 7
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 32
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
    local.get 6
    i32.store offset=24
    local.get 5
    local.get 8
    i64.store offset=28 align=4
    local.get 5
    local.get 9
    i64.store offset=36 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 44
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1259
  ;; Initial table slot: 286
  (func $fn_1259 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 44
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
      i64.load offset=32 align=4
      local.set 9
      local.get 5
      i32.load offset=40
      local.set 7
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
        local.get 3
        i64.load
        local.set 9
        local.get 3
        i64.load offset=8
        local.set 8
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_39
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      block  ;; label = @2
        i64.const 25769803776
        local.get 7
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
        select
        local.tee 7
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if (result i64)  ;; label = @3
          global.get 1
          i32.eqz
          local.get 6
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 8
            call $fn_80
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
          global.get 1
          i32.eqz
          local.get 6
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 9
            call $fn_50
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.eqz
            br_if 2 (;@2;)
            i64.const 12884901888
            local.get 8
            local.get 4
            select
            local.set 9
            local.get 8
            i64.const 12884901888
            local.get 4
            select
            local.set 8
            i32.const 21765
            i32.const 19717
            local.get 4
            select
            local.set 3
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 2
            i64.const 12884901888
            local.get 9
            local.get 8
            local.get 3
            call $fn_121
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 3
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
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
          local.get 6
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 2
            call $fn_26
            i32.const 5
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          if (result i64)  ;; label = @4
            local.get 1
          else
            i64.const 25769803776
            i64.const 12884901888
            local.get 3
            i32.const 0
            i32.lt_s
            local.tee 0
            select
          end
        else
          local.get 1
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.eqz
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        i32.and
        select
        local.set 1
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          return
        end
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 6
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_20
        i32.const 6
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
    local.get 9
    i64.store offset=32 align=4
    local.get 5
    local.get 7
    i32.store offset=40
    global.get 2
    global.get 2
    i32.load
    i32.const 44
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1260
  ;; Initial table slot: 285
  (func $fn_1260 (type 21) (param i32 i64 i64) (result i64)
    (local i32 i32 i32)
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
      i64.load offset=4 align=4
      local.set 1
      local.get 4
      i64.load offset=12 align=4
      local.set 2
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i32.load offset=24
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
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i64.const 4294967296
        i64.or
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.eq
        local.set 5
      end
      local.get 5
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 3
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
        local.get 2
        i64.const -4294967296
        i64.and
        i64.const 8589934592
        i64.ne
        local.get 2
        i64.const -4294967297
        i64.le_u
        i32.and
        local.set 5
      end
      i64.const 12884901888
      local.get 1
      i32.const 0
      local.get 4
      local.get 5
      global.get 1
      select
      local.tee 4
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      global.get 1
      select
      select
      local.set 1
      local.get 4
      i32.eqz
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 3
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          i32.const 1
          call $fn_281
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 0
        end
        global.get 1
        if (result i64)  ;; label = @3
          local.get 1
        else
          i64.const 25769803776
          i64.const 12884901888
          local.get 0
          i32.const 0
          i32.lt_s
          select
        end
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
    local.get 5
    i32.store offset=20
    local.get 3
    local.get 4
    i32.store offset=24
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1261
  ;; Initial table slot: 284
  (func $fn_1261 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i64 i64)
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
      i64.load offset=12 align=4
      local.set 4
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 2
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_39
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
        local.tee 4
        i64.const 25769803776
        i64.eq
        if  ;; label = @3
          local.get 1
          return
        end
      end
      global.get 1
      i32.eqz
      local.get 2
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_221
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 4
      end
      global.get 1
      i32.eqz
      local.get 2
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_20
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
        local.get 4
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
  ;; Function 1262
  ;; Initial table slot: 283
  (func $fn_1262 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64)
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
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i64.load offset=20 align=4
      local.set 7
      local.get 4
      i32.load offset=28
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
        i32.const 32
        i32.sub
        local.tee 2
        global.set 0
        local.get 3
        i64.load
        local.set 7
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 7
        call $fn_50
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 3
      end
      local.get 5
      local.get 3
      i32.eqz
      global.get 1
      select
      local.set 5
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          if  ;; label = @4
            i64.const 12884901888
            local.set 1
            i64.const 25769803776
            local.set 7
            br 2 (;@2;)
          end
          i64.const 25769803776
          local.set 7
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_39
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
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 1
          i32.wrap_i64
          local.set 5
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          local.get 5
          local.get 3
          call $fn_75
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 5
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          local.get 5
          i32.eqz
          if  ;; label = @4
            i64.const 4294967296
            local.set 7
            br 2 (;@2;)
          end
          local.get 2
          i64.load32_u
          local.set 7
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_79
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
          local.get 7
          i64.const 2
          i64.shr_u
          i64.const 1
          i64.and
          i64.const 4294967296
          i64.or
          local.set 7
        end
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 4
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 3
        call $fn_26
        i32.const 4
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 5
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_20
        i32.const 5
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 32
        i32.add
        global.set 0
        local.get 7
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
    local.get 7
    i64.store offset=20 align=4
    local.get 4
    local.get 5
    i32.store offset=28
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1263
  ;; Initial table slot: 282
  (func $fn_1263 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i64 i64 i64)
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
      local.set 7
      local.get 4
      i64.load offset=28 align=4
      local.set 6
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
        i64.const 4294967296
        local.set 7
        local.get 3
        i64.load
        local.tee 6
        i64.const -4294967296
        i64.lt_u
        local.set 2
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.const 1
          local.get 2
          select
          i32.eqz
          br_if 0 (;@3;)
          global.get 1
          i32.eqz
          local.get 5
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_39
            i32.const 0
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
            i64.const 25769803776
            local.set 7
            local.get 1
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 6
            i32.wrap_i64
            local.tee 2
            i32.load
            i32.const 1
            i32.add
            local.set 3
            local.get 2
            local.get 3
            i32.store
            local.get 1
            i32.wrap_i64
            local.set 2
          end
          loop  ;; label = @4
            global.get 1
            i32.eqz
            local.get 5
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 6
              call $fn_335
              i32.const 1
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 6
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 6
              i64.const -4294967296
              i64.and
              local.tee 7
              i64.const 25769803776
              i64.ne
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
                local.get 6
                i32.wrap_i64
                local.get 2
                i32.eq
                local.get 7
                i64.const 8589934592
                i64.eq
                i32.or
                local.tee 3
                br_if 4 (;@2;)
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                call $fn_128
                i32.const 2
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
                i32.eqz
                local.tee 3
                br_if 2 (;@4;)
              end
            end
          end
          global.get 1
          i32.eqz
          local.get 5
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
          local.get 5
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_20
            i32.const 4
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          local.get 7
          i64.const 25769803776
          global.get 1
          select
          local.set 7
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 7
          return
        end
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 5
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 6
        call $fn_20
        i32.const 5
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 6
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_20
        i32.const 6
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i64.const 8589934592
        i64.ne
        i64.extend_i32_u
        i64.const 4294967296
        i64.or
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
    local.get 7
    i64.store offset=20 align=4
    local.get 4
    local.get 6
    i64.store offset=28 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1264
  ;; Initial table slot: 281
  (func $fn_1264 (type 2) (param i32 i64 i32 i32) (result i64)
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
        local.get 3
        i64.load
        local.set 6
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 6
        call $fn_50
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
        local.tee 3
        if  ;; label = @3
          i64.const 25769803776
          return
        end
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
        call $fn_39
        i32.const 1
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
      i64.eq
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
        local.get 5
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_26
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
          local.get 1
          return
        end
      end
      local.get 3
      local.get 1
      i32.wrap_i64
      global.get 1
      select
      local.set 3
      global.get 1
      i32.eqz
      local.get 5
      i32.const 3
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        i32.const 0
        local.get 3
        local.get 2
        call $fn_75
        i32.const 3
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 4
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_26
        i32.const 4
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 5
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_20
        i32.const 5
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
        local.get 3
        i32.const 0
        i32.ne
        i64.extend_i32_u
        i64.const 4294967296
        i64.or
        local.get 3
        i32.const 0
        i32.lt_s
        select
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
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1265
  ;; Initial table slot: 280
  (func $fn_1265 (type 2) (param i32 i64 i32 i32) (result i64)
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
        call $fn_39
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
  ;; Function 1266
  ;; Initial table slot: 279
  (func $fn_1266 (type 2) (param i32 i64 i32 i32) (result i64)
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
        i32.const 59
        i32.const 0
        i32.const 0
        call $via_QTS_Eval_289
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
  ;; Function 1267
  ;; Initial table slot: 294
  (func $fn_1267 (type 17) (param i32 i64 i32) (result i64)
    (local i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    i64.const 12884901888
    local.set 4
    block  ;; label = @1
      local.get 1
      call $fn_434
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=18
      i32.const 4
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const -1
      local.get 0
      i32.const 12
      i32.add
      call $fn_768
      local.set 3
      local.get 0
      i32.load offset=12
      local.get 3
      local.get 2
      select
      i64.extend_i32_u
      local.set 4
    end
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 1268
  ;; Initial table slot: 293
  (func $fn_1268 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i32 i32 i64)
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
      local.set 3
      local.get 2
      i64.load offset=8 align=4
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
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        call $fn_434
        local.tee 3
        i32.eqz
        local.set 5
        i64.const 12884901888
        local.set 6
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          br_if 1 (;@2;)
          local.get 3
          i32.load8_u offset=18
          i32.const 4
          i32.and
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          i32.load offset=68
          local.set 3
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          call $fn_52
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 6
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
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
    local.get 3
    i32.store offset=4
    local.get 2
    local.get 6
    i64.store offset=8 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1269
  ;; Initial table slot: 292
  (func $fn_1269 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i32)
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i64.load
        local.set 4
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 4
        local.get 1
        call $fn_516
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
        i64.const 25769803776
        local.get 0
        i32.const 0
        i32.ne
        i64.extend_i32_u
        i64.const 4294967296
        i64.or
        local.get 0
        i32.const 0
        i32.lt_s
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
  ;; Function 1270
  ;; Initial table slot: 291
  (func $fn_1270 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64)
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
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
        i32.load offset=20
        local.set 5
        local.get 4
        i32.load offset=24
        local.set 7
        local.get 4
        i32.load offset=28
        local.set 8
        local.get 4
        i32.load offset=32
        local.set 9
        local.get 4
        i64.load offset=4 align=4
        local.set 1
      end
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
        call $fn_80
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 2
      end
      i64.const 25769803776
      local.get 1
      i32.const 0
      local.get 7
      local.get 2
      global.get 1
      select
      local.tee 7
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      global.get 1
      select
      select
      local.set 1
      local.get 7
      i32.eqz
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
          local.tee 2
          i32.load16_u offset=6
          call $fn_256
          local.set 3
        end
        i32.const 24068
        local.get 8
        local.get 3
        global.get 1
        select
        local.tee 8
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if (result i32)  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.load offset=32
            local.tee 2
            i32.load16_u offset=17 align=1
            local.tee 3
            i32.const 1024
            i32.and
            i32.eqz
            local.set 5
          end
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              br_if 1 (;@4;)
              local.get 2
              i32.load offset=84
              local.tee 5
              i32.eqz
              br_if 1 (;@4;)
              local.get 2
              i32.load offset=72
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 5
              local.get 2
              call $fn_362
              i32.const 1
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
              return
            end
          end
          global.get 1
          if (result i32)  ;; label = @4
            local.get 2
          else
            local.get 3
            i32.const 2
            i32.shr_u
            i32.const 12
            i32.and
            i32.load offset=39192
          end
        else
          local.get 2
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.eqz
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        i32.and
        select
        local.set 2
        global.get 1
        i32.eqz
        local.get 6
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 58
          local.get 1
          i32.const 0
          call $fn_25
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
        local.get 9
        local.get 3
        local.get 1
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.eq
        global.get 1
        select
        local.tee 3
        global.get 1
        select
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
            i32.const 47
            call $fn_52
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 4
        i32.eq
        i32.or
        if (result i64)  ;; label = @3
          local.get 0
          local.get 2
          local.get 1
          i32.const 3232
          call $fn_199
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
    local.get 7
    i32.store offset=24
    local.get 4
    local.get 8
    i32.store offset=28
    local.get 4
    local.get 9
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1271
  ;; Initial table slot: 290
  (func $fn_1271 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 f64 f64 f64)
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
      i64.load offset=20 align=4
      local.set 14
      local.get 4
      i32.load offset=28
      local.set 6
      local.get 4
      i32.load offset=32
      local.set 7
      local.get 4
      i64.load offset=36 align=4
      local.set 15
      local.get 4
      i64.load offset=44 align=4
      local.set 16
      local.get 4
      f64.load offset=52 align=4
      local.set 18
      local.get 4
      i32.load offset=60
      local.set 8
      local.get 4
      i32.load offset=64
      local.set 9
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
          local.get 0
          i64.load offset=64
          local.set 14
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 14
          i32.const 14
          call $fn_106
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 15
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 15
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 15
          i32.wrap_i64
          local.tee 9
          local.get 1
          i64.const -4294967296
          i64.ge_u
          if (result i32)  ;; label = @4
            local.get 1
            i32.wrap_i64
            i32.load16_u offset=4
            i32.const 4096
            i32.and
          else
            i32.const 0
          end
          local.get 9
          i32.load16_u offset=4
          i32.const 61439
          i32.and
          local.tee 7
          i32.or
          i32.store16 offset=4
          i32.const 1
          local.get 2
          local.get 2
          i32.const 1
          i32.le_s
          select
          local.tee 10
          i32.const 1
          i32.sub
          local.tee 8
          i32.const 3
          i32.shl
          i32.const 24
          i32.add
          local.set 2
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_40
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 7
        end
        local.get 2
        local.get 7
        i32.eqz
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
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
              local.get 1
              i32.wrap_i64
              local.tee 2
              i32.load
              i32.const 1
              i32.add
              local.set 6
              local.get 2
              local.get 6
              i32.store
            end
            local.get 7
            local.get 1
            i64.store
            local.get 3
            i64.load
            local.tee 14
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
              local.get 14
              i32.wrap_i64
              local.tee 2
              i32.load
              i32.const 1
              i32.add
              local.set 6
              local.get 2
              local.get 6
              i32.store
            end
            local.get 7
            local.get 8
            i32.store offset=16
            local.get 7
            local.get 14
            i64.store offset=8
            local.get 7
            i32.const 24
            i32.add
            local.set 12
            i32.const 0
            local.set 2
            loop  ;; label = @5
              local.get 2
              local.get 8
              i32.ne
              if  ;; label = @6
                local.get 2
                i32.const 1
                i32.add
                local.tee 6
                i32.const 3
                i32.shl
                local.get 3
                i32.add
                i64.load
                local.tee 14
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 14
                  i32.wrap_i64
                  local.tee 13
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 4
                  local.get 13
                  local.get 4
                  i32.store
                end
                local.get 12
                local.get 2
                i32.const 3
                i32.shl
                i32.add
                local.get 14
                i64.store
                local.get 6
                local.set 2
                br 1 (;@5;)
              end
            end
            local.get 9
            local.get 7
            i32.store offset=32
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
            i32.const 50
            call $fn_826
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            i64.const 0
            local.set 14
            local.get 2
            i32.eqz
            local.set 2
          end
          block  ;; label = @4
            global.get 1
            i32.const 1
            local.get 2
            select
            i32.eqz
            br_if 0 (;@4;)
            global.get 1
            i32.eqz
            local.get 5
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 50
              local.get 1
              i32.const 0
              call $fn_25
              i32.const 4
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 16
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 16
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 2 (;@3;)
              local.get 16
              i64.const 4294967295
              i64.le_u
              if  ;; label = @6
                local.get 16
                i32.wrap_i64
                local.tee 2
                local.get 8
                i32.sub
                i32.const 0
                local.get 2
                local.get 10
                i32.ge_s
                select
                local.tee 2
                i64.extend_i32_u
                local.set 14
                br 2 (;@4;)
              end
              local.get 16
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              i32.const 8
              i32.sub
              i32.const -18
              i32.le_u
              local.set 2
            end
            block  ;; label = @5
              global.get 1
              i32.const 1
              local.get 2
              select
              i32.eqz
              if  ;; label = @6
                block  ;; label = @7
                  local.get 16
                  i64.const 9221120279990763520
                  i64.add
                  local.tee 14
                  i64.const 9223372036854775807
                  i64.and
                  i64.const 9218868437227405312
                  i64.gt_u
                  br_if 0 (;@7;)
                  local.get 14
                  f64.reinterpret_i64
                  f64.trunc
                  local.tee 19
                  local.get 8
                  f64.convert_i32_u
                  local.tee 20
                  f64.le
                  br_if 0 (;@7;)
                  local.get 19
                  local.get 20
                  f64.sub
                  local.set 18
                end
                local.get 18
                f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                f64.le
                local.get 18
                f64.const -0x1p+31 (;=-2.14748e+09;)
                f64.ge
                i32.and
                i32.eqz
                local.tee 2
                if  ;; label = @7
                  local.get 18
                  i64.reinterpret_f64
                  local.set 14
                  br 2 (;@5;)
                end
                local.get 18
                i64.reinterpret_f64
                local.tee 14
                local.get 18
                i32.trunc_sat_f64_s
                local.tee 2
                f64.convert_i32_s
                i64.reinterpret_f64
                i64.ne
                br_if 1 (;@5;)
                local.get 2
                i64.extend_i32_u
                local.set 14
                br 2 (;@4;)
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 16
                call $fn_20
                i32.const 5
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
            if  ;; label = @5
              i64.const -42949672960
              local.get 14
              i64.const 9221120279990763520
              i64.sub
              local.get 18
              i64.reinterpret_f64
              i64.const 9223372036854775807
              i64.and
              i64.const 9218868437227405312
              i64.gt_u
              local.tee 2
              select
              local.set 14
            end
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 15
            i32.const 50
            local.get 14
            i32.const 1
            call $fn_31
            i32.const 6
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 7
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 58
            local.get 1
            i32.const 0
            call $fn_25
            i32.const 7
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 14
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 14
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 14
            i64.const 32
            i64.shr_u
            i64.const 4294967291
            i64.sub
            local.tee 1
            i64.const -3
            i64.le_u
            local.set 2
          end
          global.get 1
          i32.const 2
          i32.eq
          local.get 11
          local.get 2
          global.get 1
          select
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 5
            i32.const 8
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 14
              call $fn_20
              i32.const 8
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 9
            i32.eq
            i32.or
            if (result i64)  ;; label = @5
              local.get 0
              i32.const 47
              call $fn_52
              i32.const 9
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            else
              local.get 14
            end
            local.set 14
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 10
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 24078
            local.get 14
            i32.const 24671
            call $fn_199
            i32.const 10
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 1
          i64.const 25769803776
          i64.eq
          i32.and
          br_if 0 (;@3;)
          global.get 1
          i32.eqz
          local.get 5
          i32.const 11
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 15
            i32.const 58
            local.get 1
            i32.const 1
            call $fn_31
            i32.const 11
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 0
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 15
            return
          end
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 12
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 15
          call $fn_20
          i32.const 12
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
        i64.const 25769803776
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
    local.get 14
    i64.store offset=20 align=4
    local.get 4
    local.get 6
    i32.store offset=28
    local.get 4
    local.get 7
    i32.store offset=32
    local.get 4
    local.get 15
    i64.store offset=36 align=4
    local.get 4
    local.get 16
    i64.store offset=44 align=4
    local.get 4
    local.get 18
    f64.store offset=52 align=4
    local.get 4
    local.get 8
    i32.store offset=60
    local.get 4
    local.get 9
    i32.store offset=64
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
  ;; Function 1272
  ;; Initial table slot: 288
  (func $fn_1272 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64)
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
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i64.load offset=20 align=4
      local.set 7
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
      i32.const 2
      i32.eq
      local.get 6
      local.get 2
      i32.const 0
      i32.le_s
      global.get 1
      select
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 5
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          i64.const 12884901888
          i32.const 0
          i32.const 0
          call $fn_29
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
          local.get 1
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i64.load
        local.set 7
        local.get 3
        i32.const 8
        i32.add
        local.set 3
        local.get 2
        i32.const 1
        i32.sub
        local.set 2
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
        local.get 2
        local.get 3
        call $fn_29
        i32.const 1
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
    local.get 4
    local.get 7
    i64.store offset=20 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1273
  ;; Initial table slot: 296
  (func $fn_1273 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i32 i32)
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
      local.tee 9
      i32.load
      local.set 0
      local.get 9
      i32.load offset=12
      local.set 2
      local.get 9
      i64.load offset=16 align=4
      local.set 4
      local.get 9
      i64.load offset=24 align=4
      local.set 5
      local.get 9
      i64.load offset=32 align=4
      local.set 6
      local.get 9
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
        local.get 3
        i64.load
        local.tee 1
        i64.const -4294967297
        i64.gt_u
        local.get 1
        i64.const 32
        i64.shr_u
        i64.const 4294967291
        i64.sub
        local.tee 4
        i64.const -3
        i64.gt_u
        i32.or
        i32.eqz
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
        local.get 8
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 6541
          i32.const 0
          call $fn_23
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
      local.get 8
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 226
        local.get 1
        i32.const 0
        call $fn_25
        i32.const 1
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
        local.tee 4
        i64.const 8589934592
        i64.ne
        local.set 2
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    if  ;; label = @9
                      local.get 4
                      i64.const 25769803776
                      i64.eq
                      local.tee 2
                      br_if 4 (;@5;)
                      local.get 4
                      i64.const 12884901888
                      i64.ne
                      local.tee 2
                      br_if 1 (;@8;)
                    end
                    local.get 1
                    i64.const -38654705664
                    i64.lt_u
                    local.tee 2
                    br_if 2 (;@6;)
                    local.get 1
                    i32.wrap_i64
                    local.tee 2
                    i32.load
                    i32.const 1
                    i32.add
                    local.set 3
                    local.get 2
                    local.get 3
                    i32.store
                    br 2 (;@6;)
                  end
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  local.get 5
                  call $fn_245
                  i32.const 2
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
                i32.const 3
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 5
                  call $fn_20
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
                  i64.const 25769803776
                  local.set 4
                  local.get 1
                  i64.const -4294967296
                  i64.and
                  local.tee 5
                  i64.const 25769803776
                  i64.eq
                  local.tee 2
                  br_if 2 (;@5;)
                end
              end
              local.get 5
              i64.const 12884901888
              global.get 1
              select
              local.set 5
              global.get 1
              i32.eqz
              local.get 8
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                i32.const 110
                local.get 1
                i32.const 0
                call $fn_25
                i32.const 4
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 6
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                i64.const -4294967296
                i64.and
                local.tee 4
                i64.const 25769803776
                i64.eq
                local.tee 2
                br_if 3 (;@3;)
                local.get 0
                i64.load offset=168
                local.set 4
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                local.get 4
                call $fn_516
                i32.const 5
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 2
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.const 0
                i32.lt_s
                br_if 3 (;@3;)
                local.get 2
                i32.eqz
                local.tee 2
                br_if 2 (;@4;)
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 6
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 6
                call $fn_20
                i32.const 6
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              local.get 4
              local.get 1
              global.get 1
              select
              local.set 4
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 4
              return
            end
          end
          local.get 5
          i64.const 25769803776
          global.get 1
          select
          local.set 5
          global.get 1
          i32.eqz
          local.get 8
          i32.const 7
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 42
            call $fn_137
            i32.const 7
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 4
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            i64.const 25769803776
            i64.eq
            local.tee 2
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 8
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 16
            call $fn_40
            i32.const 8
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            br_if 2 (;@2;)
            local.get 4
            local.set 5
          end
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 9
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          call $fn_20
          i32.const 9
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 8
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
        global.get 1
        i32.eqz
        local.get 8
        i32.const 11
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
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
          i64.const 25769803776
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.get 6
        i64.store offset=8
        local.get 2
        local.get 1
        i64.store
        local.get 4
        i64.const -4294967296
        i64.ge_u
        if  ;; label = @3
          local.get 4
          i32.wrap_i64
          local.get 2
          i32.store offset=32
        end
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
    i64.store offset=4 align=4
    local.get 3
    local.get 2
    i32.store offset=12
    local.get 3
    local.get 4
    i64.store offset=16 align=4
    local.get 3
    local.get 5
    i64.store offset=24 align=4
    local.get 3
    local.get 6
    i64.store offset=32 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1274
  ;; Initial table slot: 295
  (func $fn_1274 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64)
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
      i64.load offset=28 align=4
      local.set 11
      local.get 4
      i32.load offset=36
      local.set 8
      local.get 4
      i32.load offset=40
      local.set 9
      local.get 4
      i32.load offset=44
      local.set 10
      local.get 4
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      local.get 5
      local.get 2
      i32.const 4
      i32.shl
      i32.const 32
      i32.add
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
        local.set 7
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 5
        call $fn_40
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 5
      end
      local.get 5
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          i64.const 12884901888
          i64.store offset=24
          local.get 5
          i64.const 12884901888
          i64.store offset=16
          local.get 5
          i64.const 0
          i64.store
          local.get 5
          i32.const 0
          i32.store offset=8
          local.get 2
          i32.const 0
          local.get 2
          i32.const 0
          i32.gt_s
          local.tee 6
          select
          local.set 10
          local.get 5
          i32.const 32
          i32.add
          local.set 8
          i32.const 0
          local.set 2
        end
        block  ;; label = @3
          loop  ;; label = @4
            local.get 6
            local.get 2
            local.get 10
            i32.ne
            global.get 1
            select
            local.tee 6
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.const 3
                i32.shl
                local.get 3
                i32.add
                i64.load
                local.tee 1
                i64.const -4294967297
                i64.le_u
                local.set 6
              end
              local.get 6
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 7
                i32.const 1
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  call $fn_38
                  i32.const 1
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                br_if 3 (;@3;)
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                i32.const 226
                local.get 1
                i32.const 0
                call $fn_25
                i32.const 2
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
                i64.const 25769803776
                i64.eq
                br_if 3 (;@3;)
                local.get 0
                local.get 11
                call $fn_49
                local.set 6
              end
              i32.const 0
              local.get 9
              local.get 6
              global.get 1
              select
              local.tee 9
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              global.get 1
              select
              if  ;; label = @6
                local.get 1
                i32.wrap_i64
                local.tee 6
                i32.load
                i32.const 1
                i32.add
                local.set 4
                local.get 6
                local.get 4
                i32.store
                local.get 8
                local.get 5
                i32.load offset=4
                local.tee 6
                i32.const 3
                i32.shl
                i32.add
                local.tee 4
                local.get 1
                i64.store
                local.get 5
                local.get 6
                i32.const 2
                i32.add
                local.tee 6
                i32.store offset=4
                local.get 4
                local.get 11
                i64.store offset=8
                local.get 2
                i32.const 1
                i32.add
                local.set 2
                br 2 (;@4;)
              end
              local.get 9
              i32.eqz
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 7
                i32.const 3
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  i32.const 10953
                  i32.const 0
                  call $fn_23
                  i32.const 3
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 4
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 11
                  call $fn_20
                  i32.const 4
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                br_if 3 (;@3;)
              end
            end
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 40
            call $fn_137
            i32.const 5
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
            i64.const 25769803776
            i64.eq
            local.tee 2
            br_if 1 (;@3;)
            local.get 1
            i64.const -4294967296
            i64.ge_u
            if  ;; label = @5
              local.get 1
              i32.wrap_i64
              local.get 5
              i32.store offset=32
            end
            local.get 1
            return
          end
        end
        local.get 2
        i32.const 0
        global.get 1
        select
        local.set 2
        loop  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 5
            i32.load offset=4
            i32.lt_s
            local.set 3
          end
          local.get 3
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 8
              local.get 2
              i32.const 3
              i32.shl
              i32.add
              local.tee 3
              i64.load
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 6
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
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
            if  ;; label = @5
              local.get 2
              i32.const 1
              i32.add
              local.set 2
              br 2 (;@3;)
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
          local.set 2
          local.get 0
          i32.load offset=4
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 7
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 2
          local.get 5
          local.get 0
          call_indirect (type 0)
          i32.const 7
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
        i64.const 25769803776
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
    local.get 11
    i64.store offset=28 align=4
    local.get 4
    local.get 8
    i32.store offset=36
    local.get 4
    local.get 9
    i32.store offset=40
    local.get 4
    local.get 10
    i32.store offset=44
    global.get 2
    global.get 2
    i32.load
    i32.const 48
    i32.add
    i32.store
    i64.const 0)
