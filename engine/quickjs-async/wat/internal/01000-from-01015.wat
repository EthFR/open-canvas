  ;; Function 1015
  ;; Initial table slot: 31
  (func $fn_1015 (type 2) (param i32 i64 i32 i32) (result i64)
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
        i32.const 19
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
  ;; Function 1016
  ;; Initial table slot: 28
  (func $fn_1016 (type 23) (param i32 i64 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64 i64)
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
      local.tee 6
      i32.load
      local.set 0
      local.get 6
      i64.load offset=12 align=4
      local.set 2
      local.get 6
      i32.load offset=20
      local.set 3
      local.get 6
      i32.load offset=24
      local.set 4
      local.get 6
      i32.load offset=28
      local.set 5
      local.get 6
      i32.load offset=32
      local.set 8
      local.get 6
      i64.load offset=36 align=4
      local.set 10
      local.get 6
      i32.load offset=44
      local.set 9
      local.get 6
      i64.load offset=48 align=4
      local.set 12
      local.get 6
      i64.load offset=56 align=4
      local.set 13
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
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 8
        global.set 0
        local.get 5
        i32.const 1
        i32.and
        local.set 5
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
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
                local.get 8
                i32.const 24
                i32.add
                local.set 5
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.eqz
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 5
                local.get 1
                i32.const 98
                call $fn_131
                i32.const 0
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 5
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 5
                i32.eqz
                br_if 4 (;@2;)
                local.get 5
                i64.load
                local.tee 1
                i64.const -4294967296
                i64.ge_u
                local.set 9
              end
              block  ;; label = @6
                global.get 1
                i32.const 1
                local.get 9
                select
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.wrap_i64
                  i32.load8_u offset=5
                  i32.const 16
                  i32.and
                  local.tee 9
                  br_if 1 (;@6;)
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 1
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_279
                  i32.const 1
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
              if  ;; label = @6
                local.get 8
                i64.load offset=24
                local.tee 12
                i64.const -4294967296
                i64.and
                local.tee 13
                i64.const 12884901888
                i64.eq
                local.set 9
              end
              local.get 9
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 7
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  local.get 2
                  local.get 3
                  local.get 4
                  call $fn_339
                  i32.const 2
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 10
                end
                global.get 1
                i32.eqz
                br_if 4 (;@2;)
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
                local.get 4
                call $fn_340
                i32.const 3
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 13
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 13
                i64.const 25769803776
                i64.eq
                local.tee 3
                br_if 3 (;@3;)
                local.get 5
                i64.load
                local.set 1
                local.get 8
                local.get 2
                i64.store offset=16
                local.get 8
                local.get 13
                i64.store offset=8
                local.get 8
                local.get 1
                i64.store
                local.get 5
                i64.load offset=8
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 12
                local.get 1
                i32.const 3
                local.get 8
                call $fn_29
                i32.const 4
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
                i64.const -4294967297
                i64.gt_u
                br_if 2 (;@4;)
                local.get 1
                i64.const -4294967296
                i64.and
                local.tee 2
                i64.const 25769803776
                i64.eq
                local.tee 3
                br_if 2 (;@4;)
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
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
              local.get 7
              i32.const 6
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                call $fn_38
                i32.const 6
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              br_if 2 (;@3;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              i64.const 25769803776
              local.set 10
              local.get 8
              i32.const 24
              i32.add
              local.set 5
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 7
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 5
              local.get 1
              i32.const 94
              call $fn_131
              i32.const 7
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 5
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              i32.eqz
              br_if 3 (;@2;)
              local.get 5
              i32.load8_u offset=16
              i32.eqz
              local.set 9
              local.get 8
              i64.load offset=24
              local.set 1
            end
            local.get 9
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              local.get 7
              i32.const 8
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_20
                i32.const 8
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 9
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 10953
                i32.const 0
                call $fn_23
                i32.const 9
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
            if (result i32)  ;; label = @5
              local.get 9
            else
              local.get 1
              i64.const -4294967296
              i64.and
              local.tee 12
              i64.const 12884901888
              i64.eq
            end
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 5
                i64.load
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 10
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                local.get 2
                local.get 3
                local.get 4
                call $fn_29
                i32.const 10
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 10
              end
              global.get 1
              i32.eqz
              br_if 3 (;@2;)
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 11
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 3
              local.get 4
              call $fn_340
              i32.const 11
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 12
            end
            global.get 1
            i32.const 2
            i32.eq
            local.get 3
            local.get 12
            i64.const 25769803776
            i64.eq
            global.get 1
            select
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              local.get 7
              i32.const 12
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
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
              br_if 3 (;@2;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              i64.load
              local.set 10
              local.get 8
              local.get 12
              i64.store offset=16
              local.get 8
              local.get 2
              i64.store offset=8
              local.get 8
              local.get 10
              i64.store
              local.get 5
              i64.load offset=8
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 13
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 2
              i32.const 3
              local.get 8
              call $fn_29
              i32.const 13
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 10
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 14
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_20
              i32.const 14
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 15
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 12
              call $fn_20
              i32.const 15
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
          local.get 10
          local.get 1
          global.get 1
          select
          local.set 10
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 16
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 12
          call $fn_20
          i32.const 16
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 17
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 13
          call $fn_20
          i32.const 17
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
        local.get 8
        i32.const 32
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
    local.get 12
    i64.store offset=48 align=4
    local.get 6
    local.get 13
    i64.store offset=56 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const -64
    i32.sub
    i32.store
    i64.const 0)
  ;; Function 1017
  ;; Initial table slot: 27
  (func $fn_1017 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i32 i32 i32)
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
      local.tee 9
      i32.load
      local.set 0
      local.get 9
      i32.load offset=12
      local.set 2
      local.get 9
      i32.load offset=16
      local.set 3
      local.get 9
      i64.load offset=20 align=4
      local.set 4
      local.get 9
      i64.load offset=28 align=4
      local.set 5
      local.get 9
      i64.load offset=36 align=4
      local.set 6
      local.get 9
      i64.load offset=44 align=4
      local.set 7
      local.get 9
      i32.load offset=52
      local.set 11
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
        local.set 10
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i64.load offset=8
        local.set 6
        local.get 3
        i64.load
        local.set 4
      end
      global.get 1
      i32.eqz
      local.get 10
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 4
        call $fn_470
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 2
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            i64.const 25769803776
            local.get 11
            local.get 3
            local.get 2
            i32.const 0
            i32.ge_s
            global.get 1
            select
            local.tee 3
            global.get 1
            select
            local.tee 11
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if (result i64)  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i64.const -4294967296
                i64.and
                local.tee 5
                i64.const 12884901888
                i64.ne
                local.set 3
              end
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  br_if 1 (;@6;)
                  local.get 0
                  i32.load offset=16
                  i32.load offset=148
                  i64.load offset=8
                  local.set 1
                  local.get 2
                  i32.eqz
                  local.get 6
                  i64.const -4294967296
                  i64.and
                  local.tee 5
                  i64.const 12884901888
                  i64.ne
                  i32.or
                  local.tee 3
                  br_if 1 (;@6;)
                end
                global.get 1
                i32.eqz
                local.get 10
                i32.const 1
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 4
                  i32.const 64
                  local.get 4
                  i32.const 0
                  call $fn_25
                  i32.const 1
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
                  i64.const -4294967296
                  i64.and
                  local.tee 7
                  i64.const 25769803776
                  i64.eq
                  local.tee 3
                  if  ;; label = @8
                    local.get 5
                    return
                  end
                end
                global.get 1
                i32.eqz
                local.get 10
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 5
                  local.get 1
                  call $fn_70
                  i32.const 2
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 3
                end
                global.get 1
                i32.eqz
                local.get 10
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
                  local.get 3
                  i32.eqz
                  local.tee 3
                  br_if 1 (;@6;)
                  local.get 4
                  i64.const -38654705664
                  i64.lt_u
                  br_if 5 (;@2;)
                  local.get 4
                  i32.wrap_i64
                  local.tee 0
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 2
                  local.get 0
                  local.get 2
                  i32.store
                  br 5 (;@2;)
                end
              end
              local.get 3
              local.get 4
              i64.const -4294967296
              i64.lt_u
              global.get 1
              select
              local.set 3
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      br_if 1 (;@8;)
                      local.get 4
                      i32.wrap_i64
                      local.tee 3
                      i32.load16_u offset=6
                      i32.const 18
                      i32.ne
                      br_if 1 (;@8;)
                      local.get 3
                      i32.load offset=32
                      local.tee 2
                      i32.load
                      i32.const 1
                      i32.add
                      local.set 9
                      local.get 2
                      local.get 9
                      i32.store
                      local.get 2
                      i64.extend_i32_u
                      i64.const -30064771072
                      i64.or
                      local.set 4
                      local.get 6
                      i64.const -4294967296
                      i64.and
                      local.tee 5
                      i64.const 12884901888
                      i64.eq
                      local.set 2
                    end
                    local.get 2
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 3
                        i32.load offset=36
                        local.tee 2
                        i32.load
                        i32.const 1
                        i32.add
                        local.set 3
                        local.get 2
                        local.get 3
                        i32.store
                      end
                      global.get 1
                      i32.eqz
                      local.get 10
                      i32.const 4
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        i32.const 18
                        call $fn_87
                        i32.const 4
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 7
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 7
                        i64.const -4294967296
                        i64.and
                        i64.const 25769803776
                        i64.eq
                        if  ;; label = @11
                          i64.const 12884901888
                          local.set 6
                          br 7 (;@4;)
                        end
                        local.get 2
                        i64.extend_i32_u
                        i64.const -30064771072
                        i64.or
                        local.set 1
                        br 4 (;@6;)
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 6
                      i64.const -38654705664
                      i64.lt_u
                      local.tee 2
                      br_if 2 (;@7;)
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
                      br 2 (;@7;)
                    end
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 7
                          i64.const 12884901888
                          global.get 1
                          select
                          local.set 7
                          global.get 1
                          i32.eqz
                          local.get 10
                          i32.const 5
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 4
                            i32.const 112
                            local.get 4
                            i32.const 0
                            call $fn_25
                            i32.const 5
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 5
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 5
                            i64.const -4294967296
                            i64.and
                            i64.const 25769803776
                            i64.eq
                            if  ;; label = @13
                              i64.const 12884901888
                              local.set 6
                              br 10 (;@3;)
                            end
                            local.get 6
                            i64.const -4294967296
                            i64.and
                            i64.const 12884901888
                            i64.eq
                            local.set 2
                          end
                          local.get 2
                          global.get 1
                          i32.const 2
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            global.get 1
                            i32.eqz
                            local.get 10
                            i32.const 6
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 4
                              i32.const 113
                              local.get 4
                              i32.const 0
                              call $fn_25
                              i32.const 6
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 6
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 6
                              i64.const -4294967296
                              i64.and
                              local.tee 4
                              i64.const 25769803776
                              i64.ne
                              local.tee 2
                              br_if 5 (;@8;)
                              br 10 (;@3;)
                            end
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 5
                            local.set 4
                            local.get 6
                            i64.const -38654705665
                            i64.gt_u
                            local.tee 2
                            br_if 2 (;@10;)
                            br 4 (;@8;)
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 4
                          i64.const -38654705664
                          i64.ge_u
                          if  ;; label = @12
                            local.get 4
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
                          local.get 6
                          i64.const -38654705664
                          i64.lt_u
                          local.tee 2
                          br_if 2 (;@9;)
                        end
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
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
                      end
                    end
                    local.get 5
                    local.get 4
                    global.get 1
                    select
                    local.set 5
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    i64.const 12884901888
                    local.set 7
                    local.get 5
                    i64.const -4294967296
                    i64.and
                    local.tee 4
                    i64.const 12884901888
                    i64.eq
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
                    local.get 10
                    i32.const 7
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 47
                      call $fn_52
                      i32.const 7
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 4
                    end
                    global.get 1
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  global.get 1
                  i32.eqz
                  local.get 10
                  i32.const 8
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 5
                    call $fn_41
                    i32.const 8
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 4
                  end
                  global.get 1
                  i32.eqz
                  local.get 10
                  i32.const 9
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 5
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
                  if  ;; label = @8
                    local.get 4
                    local.set 5
                    local.get 4
                    i64.const -4294967296
                    i64.and
                    i64.const 25769803776
                    i64.eq
                    local.tee 2
                    br_if 5 (;@3;)
                  end
                end
                global.get 1
                i32.eqz
                local.get 10
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  i32.const 18
                  call $fn_87
                  i32.const 10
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
                  local.get 7
                  i64.const -4294967296
                  i64.and
                  local.tee 1
                  i64.const 25769803776
                  i64.eq
                  local.tee 2
                  br_if 3 (;@4;)
                end
                global.get 1
                i32.eqz
                local.get 10
                i32.const 11
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 4
                  local.get 6
                  call $fn_475
                  i32.const 11
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 1
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.const 25769803776
                  i64.eq
                  local.tee 2
                  br_if 3 (;@4;)
                end
                global.get 1
                i32.eqz
                local.get 10
                i32.const 12
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 6
                  call $fn_20
                  i32.const 12
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
              end
              global.get 1
              if (result i32)  ;; label = @6
                local.get 2
              else
                local.get 4
                i64.const -4294967296
                i64.and
                local.tee 5
                i64.const -30064771072
                i64.eq
                local.get 1
                i64.const -4294967296
                i64.and
                i64.const -30064771072
                i64.eq
                i32.and
                i32.eqz
              end
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 10
                i32.const 13
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  i32.const 17728
                  i32.const 0
                  call $fn_23
                  i32.const 13
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                local.get 10
                i32.const 14
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 7
                  call $fn_20
                  i32.const 14
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                local.get 10
                i32.const 15
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_20
                  i32.const 15
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                local.get 10
                i32.const 16
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 4
                  call $fn_20
                  i32.const 16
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
                  return
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 7
                i32.wrap_i64
                local.tee 2
                local.get 1
                i64.store32 offset=36
                local.get 2
                local.get 4
                i64.store32 offset=32
              end
              global.get 1
              i32.eqz
              local.get 10
              i32.const 17
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 7
                i32.const 89
                i64.const 0
                i32.const 2
                call $fn_31
                i32.const 17
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 0
              end
              local.get 1
              local.get 7
              global.get 1
              select
            else
              local.get 1
            end
            global.get 1
            i32.eqz
            local.get 11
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
            if  ;; label = @5
              local.get 1
              return
            end
          end
          local.get 5
          local.get 4
          global.get 1
          select
          local.set 5
        end
        global.get 1
        i32.eqz
        local.get 10
        i32.const 18
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
          call $fn_20
          i32.const 18
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 10
        i32.const 19
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          call $fn_20
          i32.const 19
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 10
        i32.const 20
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 7
          call $fn_20
          i32.const 20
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
        local.get 4
        return
      end
      unreachable
    end
    local.set 9
    global.get 2
    i32.load
    local.get 9
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 9
    local.get 0
    i32.store
    local.get 9
    local.get 1
    i64.store offset=4 align=4
    local.get 9
    local.get 2
    i32.store offset=12
    local.get 9
    local.get 3
    i32.store offset=16
    local.get 9
    local.get 4
    i64.store offset=20 align=4
    local.get 9
    local.get 5
    i64.store offset=28 align=4
    local.get 9
    local.get 6
    i64.store offset=36 align=4
    local.get 9
    local.get 7
    i64.store offset=44 align=4
    local.get 9
    local.get 11
    i32.store offset=52
    global.get 2
    global.get 2
    i32.load
    i32.const 56
    i32.add
    i32.store
    i64.const 0)
