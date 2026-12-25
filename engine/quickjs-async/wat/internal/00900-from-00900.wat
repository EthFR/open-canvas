  ;; Function 900
  ;; Initial table slot: 152
  (func $fn_900 (type 20) (param i32 i64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=12
      local.set 2
      local.get 3
      i32.load offset=16
      local.set 4
      local.get 3
      i32.load offset=20
      local.set 5
      local.get 3
      i32.load offset=24
      local.set 6
      local.get 3
      i32.load offset=28
      local.set 8
      local.get 3
      i64.load offset=32 align=4
      local.set 9
      local.get 3
      i64.load offset=40 align=4
      local.set 10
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const -64
        i32.add
        local.tee 5
        global.set 0
        local.get 5
        i32.const 56
        i32.add
        local.set 8
        i32.const -1
        local.set 4
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 8
        local.get 1
        i32.const 103
        call $fn_131
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 8
      end
      local.get 6
      local.get 8
      i32.eqz
      global.get 1
      select
      local.set 6
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          br_if 1 (;@2;)
          local.get 5
          i64.load offset=56
          local.tee 1
          i64.const -4294967296
          i64.and
          local.tee 9
          i64.const 12884901888
          i64.eq
          local.set 6
        end
        local.get 6
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 8
            i64.load
            local.set 1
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
            call $fn_76
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 4
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_88
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 9
        end
        local.get 6
        local.get 9
        i64.const 25769803776
        i64.eq
        global.get 1
        select
        local.tee 6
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
            local.get 1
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
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 8
          i64.load
          local.set 10
          local.get 5
          local.get 9
          i64.store offset=40
          local.get 5
          local.get 10
          i64.store offset=32
          local.get 8
          i64.load offset=8
          local.set 10
          local.get 5
          i32.const 32
          i32.add
          local.set 6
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
          local.get 10
          i32.const 2
          local.get 6
          call $fn_62
          i32.const 4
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
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 9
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
        local.get 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        i32.and
        br_if 0 (;@2;)
        global.get 1
        i32.eqz
        local.get 7
        i32.const 6
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_46
          i32.const 6
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 4
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          br_if 1 (;@2;)
          local.get 8
          i32.load
          local.set 4
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 7
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
          local.get 4
          local.get 2
          call $fn_75
          i32.const 7
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 2
        end
        block  ;; label = @3
          global.get 1
          i32.const 2
          i32.eq
          local.get 8
          local.get 2
          i32.const 0
          i32.ge_s
          global.get 1
          select
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.eqz
              br_if 2 (;@3;)
              local.get 5
              i32.load
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 8
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 5
              call $fn_79
              i32.const 8
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            local.get 2
            i32.const 1
            i32.and
            i32.and
            if  ;; label = @5
              local.get 4
              i32.load8_u offset=5
              i32.const 1
              i32.and
              br_if 2 (;@3;)
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 9
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 8488
              i32.const 0
              call $fn_23
              i32.const 9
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
            i32.const -1
            local.set 4
            br 2 (;@2;)
          end
        end
        local.get 4
        i32.const 0
        global.get 1
        select
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const -64
        i32.sub
        global.set 0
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
    i32.store offset=16
    local.get 3
    local.get 5
    i32.store offset=20
    local.get 3
    local.get 6
    i32.store offset=24
    local.get 3
    local.get 8
    i32.store offset=28
    local.get 3
    local.get 9
    i64.store offset=32 align=4
    local.get 3
    local.get 10
    i64.store offset=40 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 48
    i32.add
    i32.store
    i32.const 0)
  ;; Function 901
  ;; Initial table slot: 151
  (func $fn_901 (type 34) (param i32 i64 i32 i64 i64 i64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 96
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 7
      i32.load
      local.set 0
      local.get 7
      i32.load offset=12
      local.set 2
      local.get 7
      i64.load offset=16 align=4
      local.set 3
      local.get 7
      i64.load offset=24 align=4
      local.set 4
      local.get 7
      i64.load offset=32 align=4
      local.set 5
      local.get 7
      i32.load offset=40
      local.set 6
      local.get 7
      i32.load offset=44
      local.set 8
      local.get 7
      i32.load offset=48
      local.set 10
      local.get 7
      i32.load offset=52
      local.set 11
      local.get 7
      i64.load offset=56 align=4
      local.set 16
      local.get 7
      i32.load offset=64
      local.set 12
      local.get 7
      i32.load offset=68
      local.set 13
      local.get 7
      i64.load offset=72 align=4
      local.set 17
      local.get 7
      i32.load offset=80
      local.set 14
      local.get 7
      i64.load offset=84 align=4
      local.set 18
      local.get 7
      i32.load offset=92
      local.set 15
      local.get 7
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
        i32.const -64
        i32.add
        local.tee 10
        global.set 0
        i32.const -1
        local.set 14
        local.get 10
        i32.const 56
        i32.add
        local.set 12
      end
      global.get 1
      i32.eqz
      local.get 9
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 12
        local.get 1
        i32.const 105
        call $fn_131
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 12
      end
      local.get 11
      local.get 12
      i32.eqz
      global.get 1
      select
      local.set 11
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 11
          br_if 1 (;@2;)
          local.get 10
          i64.load offset=56
          local.tee 17
          i64.const -4294967296
          i64.and
          local.tee 1
          i64.const 12884901888
          i64.eq
          local.set 11
        end
        local.get 11
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 12
            i64.load
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 9
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 2
            local.get 3
            local.get 4
            local.get 5
            local.get 6
            call $fn_121
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 14
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 9
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_88
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 18
        end
        local.get 11
        local.get 18
        i64.const 25769803776
        i64.ne
        global.get 1
        select
        local.tee 11
        global.get 1
        i32.const 2
        i32.eq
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
            call $fn_104
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          local.get 11
          local.get 1
          i64.const 25769803776
          i64.ne
          global.get 1
          select
          local.tee 11
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 15
            local.get 6
            i32.const 2048
            i32.and
            global.get 1
            select
            local.tee 15
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if (result i32)  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 4
                i64.const -38654705664
                i64.ge_u
                local.tee 11
                if  ;; label = @7
                  local.get 4
                  i32.wrap_i64
                  local.tee 11
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 13
                  local.get 11
                  local.get 13
                  i32.store
                end
              end
              global.get 1
              i32.eqz
              local.get 9
              i32.const 4
              i32.eq
              i32.or
              if (result i32)  ;; label = @6
                local.get 0
                local.get 1
                i32.const 69
                local.get 4
                i32.const 7
                call $fn_31
                i32.const 4
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              else
                local.get 11
              end
            else
              local.get 11
            end
            local.get 6
            i32.const 4096
            i32.and
            global.get 1
            select
            local.tee 11
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if (result i32)  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 5
                i64.const -38654705664
                i64.ge_u
                local.tee 13
                if  ;; label = @7
                  local.get 5
                  i32.wrap_i64
                  local.tee 13
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 8
                  local.get 13
                  local.get 8
                  i32.store
                end
              end
              global.get 1
              i32.eqz
              local.get 9
              i32.const 5
              i32.eq
              i32.or
              if (result i32)  ;; label = @6
                local.get 0
                local.get 1
                i32.const 70
                local.get 5
                i32.const 7
                call $fn_31
                i32.const 5
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              else
                local.get 13
              end
            else
              local.get 13
            end
            local.get 6
            i32.const 8192
            i32.and
            global.get 1
            select
            local.tee 13
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if (result i32)  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                i64.const -38654705664
                i64.ge_u
                local.tee 8
                if  ;; label = @7
                  local.get 3
                  i32.wrap_i64
                  local.tee 8
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 7
                  local.get 8
                  local.get 7
                  i32.store
                end
              end
              global.get 1
              i32.eqz
              local.get 9
              i32.const 6
              i32.eq
              i32.or
              if (result i32)  ;; label = @6
                local.get 0
                local.get 1
                i32.const 68
                local.get 3
                i32.const 7
                call $fn_31
                i32.const 6
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              else
                local.get 8
              end
            else
              local.get 8
            end
            local.get 6
            i32.const 512
            i32.and
            global.get 1
            select
            local.tee 8
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if (result i32)  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                i32.const 1
                i32.shr_u
                i32.const 1
                i32.and
                local.tee 8
                i64.extend_i32_u
                i64.const 4294967296
                i64.or
                local.set 16
              end
              global.get 1
              i32.eqz
              local.get 9
              i32.const 7
              i32.eq
              i32.or
              if (result i32)  ;; label = @6
                local.get 0
                local.get 1
                i32.const 66
                local.get 16
                i32.const 7
                call $fn_31
                i32.const 7
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              else
                local.get 8
              end
            else
              local.get 8
            end
            local.get 6
            i32.const 1024
            i32.and
            global.get 1
            select
            local.tee 8
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if (result i32)  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                i32.const 2
                i32.shr_u
                i32.const 1
                i32.and
                local.tee 8
                i64.extend_i32_u
                i64.const 4294967296
                i64.or
                local.set 16
              end
              global.get 1
              i32.eqz
              local.get 9
              i32.const 8
              i32.eq
              i32.or
              if (result i32)  ;; label = @6
                local.get 0
                local.get 1
                i32.const 67
                local.get 16
                i32.const 7
                call $fn_31
                i32.const 8
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              else
                local.get 8
              end
            else
              local.get 8
            end
            local.get 6
            i32.const 256
            i32.and
            global.get 1
            select
            local.tee 8
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                i32.const 1
                i32.and
                local.tee 8
                i64.extend_i32_u
                i64.const 4294967296
                i64.or
                local.set 16
              end
              global.get 1
              i32.eqz
              local.get 9
              i32.const 9
              i32.eq
              i32.or
              if (result i32)  ;; label = @6
                local.get 0
                local.get 1
                i32.const 65
                local.get 16
                i32.const 7
                call $fn_31
                i32.const 9
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              else
                local.get 8
              end
              local.set 8
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 12
              i64.load
              local.set 16
              local.get 10
              local.get 1
              i64.store offset=48
              local.get 10
              local.get 18
              i64.store offset=40
              local.get 10
              local.get 16
              i64.store offset=32
              local.get 12
              i64.load offset=8
              local.set 16
              local.get 10
              i32.const 32
              i32.add
              local.set 8
            end
            global.get 1
            i32.eqz
            local.get 9
            i32.const 10
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 17
              local.get 16
              i32.const 3
              local.get 8
              call $fn_62
              i32.const 10
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 17
            end
            global.get 1
            i32.eqz
            local.get 9
            i32.const 11
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 18
              call $fn_20
              i32.const 11
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            local.get 9
            i32.const 12
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_20
              i32.const 12
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 17
              i64.const -4294967296
              i64.and
              local.tee 1
              i64.const 25769803776
              i64.eq
              local.tee 8
              br_if 3 (;@2;)
            end
            global.get 1
            i32.eqz
            local.get 9
            i32.const 13
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 17
              call $fn_46
              i32.const 13
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 8
            end
            local.get 8
            local.get 8
            i32.eqz
            global.get 1
            select
            local.tee 8
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                i32.const 16384
                i32.and
                i32.eqz
                local.tee 2
                if  ;; label = @7
                  i32.const 0
                  local.set 14
                  br 5 (;@2;)
                end
              end
              global.get 1
              i32.eqz
              local.get 9
              i32.const 14
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 10808
                i32.const 0
                call $fn_23
                i32.const 14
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
              i32.load
              local.set 8
            end
            global.get 1
            i32.eqz
            local.get 9
            i32.const 15
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 10
              local.get 8
              local.get 2
              call $fn_75
              i32.const 15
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
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
              local.get 6
              i32.const 257
              i32.and
              local.set 12
              local.get 2
              i32.eqz
              local.set 2
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    if  ;; label = @9
                      local.get 12
                      i32.const 256
                      i32.eq
                      br_if 2 (;@7;)
                      local.get 8
                      i32.load16_u offset=4
                      i32.const 256
                      i32.and
                      i32.eqz
                      br_if 2 (;@7;)
                      br 4 (;@5;)
                    end
                    local.get 10
                    i32.load
                    local.tee 2
                    local.get 6
                    call $fn_415
                    i32.eqz
                    local.set 8
                  end
                  block  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 8
                      br_if 1 (;@8;)
                      local.get 2
                      i32.const 1
                      i32.and
                      local.set 8
                    end
                    block  ;; label = @9
                      global.get 1
                      if (result i32)  ;; label = @10
                        local.get 8
                      else
                        local.get 8
                        br_if 1 (;@9;)
                        local.get 2
                        i32.const 48
                        i32.and
                        i32.const 16
                        i32.eq
                      end
                      global.get 1
                      i32.const 2
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 15
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 10
                            i64.load offset=16
                            local.set 1
                          end
                          global.get 1
                          i32.eqz
                          local.get 9
                          i32.const 16
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 4
                            local.get 1
                            call $fn_70
                            i32.const 16
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 2
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 2
                            i32.eqz
                            local.tee 2
                            br_if 4 (;@8;)
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 11
                          i32.eqz
                          local.tee 2
                          br_if 2 (;@9;)
                          local.get 10
                          i64.load offset=24
                          local.set 1
                        end
                        global.get 1
                        i32.eqz
                        local.get 9
                        i32.const 17
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 5
                          local.get 1
                          call $fn_70
                          i32.const 17
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 2
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 2
                          br_if 2 (;@9;)
                          br 3 (;@8;)
                        end
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 13
                        i32.eqz
                        local.get 2
                        i32.const 2
                        i32.and
                        i32.or
                        local.tee 2
                        br_if 1 (;@9;)
                        local.get 10
                        i64.load offset=8
                        local.set 1
                      end
                      global.get 1
                      i32.eqz
                      local.get 9
                      i32.const 18
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 3
                        local.get 1
                        call $fn_70
                        i32.const 18
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 2
                      end
                      global.get 1
                      local.get 2
                      i32.or
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 10
                      i32.load
                      local.tee 2
                      i32.const 1
                      i32.and
                      local.get 12
                      i32.const 256
                      i32.eq
                      i32.and
                      br_if 1 (;@8;)
                      local.get 2
                      i32.const 48
                      i32.and
                      i32.const 16
                      i32.eq
                      local.get 6
                      i32.const 514
                      i32.and
                      i32.const 512
                      i32.ne
                      i32.or
                      local.get 2
                      i32.const 3
                      i32.and
                      i32.const 2
                      i32.ne
                      i32.or
                      br_if 3 (;@6;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 9
                  i32.const 19
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 10
                    call $fn_79
                    i32.const 19
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                end
                global.get 1
                i32.eqz
                local.get 9
                i32.const 20
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  i32.const 3604
                  i32.const 0
                  call $fn_23
                  i32.const 20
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
              local.get 9
              i32.const 21
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 10
                call $fn_79
                i32.const 21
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
              i32.const 1
              local.set 14
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          local.get 9
          i32.const 22
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 18
            call $fn_20
            i32.const 22
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        global.get 1
        i32.eqz
        local.get 9
        i32.const 23
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 17
          call $fn_20
          i32.const 23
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
        local.get 10
        i32.const -64
        i32.sub
        global.set 0
        local.get 14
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
    local.get 0
    i32.store
    local.get 7
    local.get 1
    i64.store offset=4 align=4
    local.get 7
    local.get 2
    i32.store offset=12
    local.get 7
    local.get 3
    i64.store offset=16 align=4
    local.get 7
    local.get 4
    i64.store offset=24 align=4
    local.get 7
    local.get 5
    i64.store offset=32 align=4
    local.get 7
    local.get 6
    i32.store offset=40
    local.get 7
    local.get 8
    i32.store offset=44
    local.get 7
    local.get 10
    i32.store offset=48
    local.get 7
    local.get 11
    i32.store offset=52
    local.get 7
    local.get 16
    i64.store offset=56 align=4
    local.get 7
    local.get 12
    i32.store offset=64
    local.get 7
    local.get 13
    i32.store offset=68
    local.get 7
    local.get 17
    i64.store offset=72 align=4
    local.get 7
    local.get 14
    i32.store offset=80
    local.get 7
    local.get 18
    i64.store offset=84 align=4
    local.get 7
    local.get 15
    i32.store offset=92
    global.get 2
    global.get 2
    i32.load
    i32.const 96
    i32.add
    i32.store
    i32.const 0)
  ;; Function 902
  ;; Initial table slot: 150
  (func $fn_902 (type 20) (param i32 i64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=12
      local.set 2
      local.get 3
      i32.load offset=16
      local.set 4
      local.get 3
      i32.load offset=20
      local.set 6
      local.get 3
      i32.load offset=24
      local.set 8
      local.get 3
      i32.load offset=28
      local.set 7
      local.get 3
      i64.load offset=32 align=4
      local.set 9
      local.get 3
      i64.load offset=40 align=4
      local.set 10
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
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const -64
        i32.add
        local.tee 6
        global.set 0
        local.get 6
        i32.const 56
        i32.add
        local.set 8
        i32.const -1
        local.set 7
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 8
        local.get 1
        i32.const 104
        call $fn_131
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 8
      end
      local.get 4
      local.get 8
      i32.eqz
      global.get 1
      select
      local.set 4
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          br_if 1 (;@2;)
          local.get 6
          i64.load offset=56
          local.tee 1
          i64.const -4294967296
          i64.and
          local.tee 9
          i64.const 12884901888
          i64.eq
          local.set 4
        end
        local.get 4
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 8
            i64.load
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 2
            i32.const 0
            call $fn_219
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 7
          end
          global.get 1
          i32.eqz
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
          local.get 2
          call $fn_88
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 9
        end
        local.get 4
        local.get 9
        i64.const 25769803776
        i64.eq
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
          local.get 6
          local.get 9
          i64.store offset=40
          local.get 6
          local.get 10
          i64.store offset=32
          local.get 6
          i32.const 32
          i32.add
          local.set 4
          local.get 8
          i64.load offset=8
          local.set 10
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 10
          i32.const 2
          local.get 4
          call $fn_62
          i32.const 4
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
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
          local.get 9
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
          local.get 1
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          local.tee 4
          br_if 1 (;@2;)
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
          call $fn_46
          i32.const 6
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
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 7
            br 2 (;@2;)
          end
          local.get 8
          i32.load
          local.set 4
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
          local.get 4
          local.get 2
          call $fn_75
          i32.const 7
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 2
        end
        block  ;; label = @3
          global.get 1
          i32.const 2
          i32.eq
          local.get 4
          local.get 2
          i32.const 0
          i32.ge_s
          global.get 1
          select
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.eqz
              br_if 3 (;@2;)
              local.get 6
              i32.load8_u
              i32.const 1
              i32.and
              local.set 2
            end
            block  ;; label = @5
              local.get 2
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 8
                  i64.load
                  local.set 1
                end
                global.get 1
                i32.eqz
                local.get 5
                i32.const 8
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_157
                  i32.const 8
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
                  local.get 2
                  i32.const 0
                  i32.lt_s
                  br_if 2 (;@5;)
                  local.get 2
                  br_if 4 (;@3;)
                end
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 9
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 3569
                i32.const 0
                call $fn_23
                i32.const 9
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
            i32.const 10
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 6
              call $fn_79
              i32.const 10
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
            i32.const -1
            local.set 7
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 11
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          call $fn_79
          i32.const 11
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
        local.get 6
        i32.const -64
        i32.sub
        global.set 0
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
    i32.store offset=12
    local.get 3
    local.get 4
    i32.store offset=16
    local.get 3
    local.get 6
    i32.store offset=20
    local.get 3
    local.get 8
    i32.store offset=24
    local.get 3
    local.get 7
    i32.store offset=28
    local.get 3
    local.get 9
    i64.store offset=32 align=4
    local.get 3
    local.get 10
    i64.store offset=40 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 48
    i32.add
    i32.store
    i32.const 0)
  ;; Function 903
  ;; Initial table slot: 149
  (func $fn_903 (type 36) (param i32 i32 i32 i64) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=8
      local.set 2
      local.get 4
      i64.load offset=12 align=4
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
      i64.load offset=36 align=4
      local.set 19
      local.get 4
      i32.load offset=44
      local.set 10
      local.get 4
      i32.load offset=48
      local.set 12
      local.get 4
      i32.load offset=52
      local.set 11
      local.get 4
      i32.load offset=56
      local.set 13
      local.get 4
      i32.load offset=60
      local.set 15
      local.get 4
      i32.load offset=64
      local.set 14
      local.get 4
      i32.load offset=68
      local.set 16
      local.get 4
      i32.load offset=72
      local.set 17
      local.get 4
      i32.load offset=76
      local.set 18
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const -64
        i32.add
        local.tee 8
        global.set 0
        i32.const -1
        local.set 17
        local.get 8
        i32.const 56
        i32.add
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 5
        local.get 3
        i32.const 107
        call $fn_131
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 9
      end
      local.get 5
      local.get 9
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
          local.get 8
          i64.load offset=56
          local.tee 3
          i64.const -4294967296
          i64.and
          local.tee 19
          i64.const 12884901888
          i64.eq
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
            local.get 9
            i32.load
            local.set 6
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
            local.get 6
            i32.const 3
            call $fn_120
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 17
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 9
          i64.load offset=8
          local.set 19
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          local.get 19
          i32.const 1
          local.get 9
          call $fn_62
          i32.const 2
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
          i64.const -4294967296
          i64.and
          local.tee 19
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 8
          i32.const 0
          i32.store offset=44
          local.get 8
          i32.const 0
          i32.store offset=52
          local.get 8
          i32.const 0
          i32.store offset=48
          local.get 8
          i32.const 52
          i32.add
          local.set 5
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
          local.get 3
          call $fn_220
          i32.const 3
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
          local.get 8
          i32.load offset=52
          local.set 12
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            br_if 1 (;@3;)
            local.get 12
            i32.eqz
            local.set 5
          end
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              br_if 1 (;@4;)
              local.get 12
              i32.const 3
              i32.shl
              local.set 5
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 5
              call $fn_64
              i32.const 4
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 11
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 11
              br_if 1 (;@4;)
              i32.const 0
              local.set 11
              br 2 (;@3;)
            end
          end
          block (result i32)  ;; label = @4
            block  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  local.get 6
                  local.get 12
                  i32.eq
                  global.get 1
                  select
                  local.tee 5
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      i32.const 1
                      local.get 12
                      local.get 12
                      i32.const 1
                      i32.le_u
                      select
                      local.set 10
                      i32.const 1
                      local.set 6
                      loop  ;; label = @10
                        local.get 6
                        local.get 10
                        i32.eq
                        local.tee 5
                        br_if 3 (;@7;)
                        local.get 11
                        local.get 6
                        local.get 11
                        local.get 6
                        i32.const 3
                        i32.shl
                        i32.add
                        i32.load offset=4
                        call $fn_627
                        local.get 6
                        i32.const 1
                        i32.add
                        local.set 6
                        i32.const 0
                        i32.lt_s
                        local.tee 5
                        br_if 0 (;@10;)
                      end
                    end
                    global.get 1
                    i32.eqz
                    local.get 7
                    i32.const 5
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 3528
                      i32.const 0
                      call $fn_23
                      i32.const 5
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    i32.const 0
                    global.get 1
                    i32.eqz
                    br_if 4 (;@4;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 6
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 6
                    call $fn_164
                    i32.const 6
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 19
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 19
                    i64.const -4294967296
                    i64.and
                    local.tee 20
                    i64.const 25769803776
                    i64.eq
                    br_if 3 (;@5;)
                    local.get 19
                    i64.const 32
                    i64.shr_u
                    i64.const 4294967289
                    i64.sub
                    i64.const 2
                    i64.lt_u
                    local.tee 10
                    local.get 20
                    i64.const -34359738368
                    i64.eq
                    i32.or
                    i32.eqz
                    local.set 5
                  end
                  local.get 5
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    local.get 7
                    i32.const 7
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 19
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
                    local.get 7
                    i32.const 8
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 7812
                      i32.const 0
                      call $fn_23
                      i32.const 8
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    i32.const 0
                    global.get 1
                    i32.eqz
                    br_if 4 (;@4;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 9
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 19
                    call $fn_50
                    i32.const 9
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 10
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 10
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 19
                    call $fn_20
                    i32.const 10
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 10
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 11
                    local.get 6
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 5
                    i32.const 0
                    i32.store
                    local.get 5
                    local.get 10
                    i32.store offset=4
                    local.get 6
                    i32.const 1
                    i32.add
                    local.set 6
                    br 2 (;@6;)
                  end
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 9
                i64.load
                local.set 19
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 11
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 19
                call $fn_157
                i32.const 11
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 16
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.get 16
                i32.const 0
                i32.lt_s
                local.tee 5
                br_if 2 (;@4;)
                drop
                local.get 9
                i32.load8_u offset=17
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
                i32.const 12
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  call $fn_323
                  i32.const 12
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
                local.get 8
                i32.const 44
                i32.add
                local.set 6
                local.get 9
                i32.load
                local.set 10
                local.get 8
                i32.const 48
                i32.add
                local.set 5
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 13
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 6
                local.get 5
                local.get 10
                i32.const 3
                call $fn_120
                i32.const 13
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
                local.get 8
                i32.load offset=48
                local.set 6
                local.get 8
                i32.load offset=44
                local.set 10
                local.get 5
                br_if 3 (;@3;)
                i32.const 0
                local.set 5
              end
              loop  ;; label = @6
                local.get 13
                local.get 5
                local.get 6
                i32.ne
                global.get 1
                select
                local.tee 13
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 9
                    i32.load8_u offset=17
                    local.set 13
                  end
                  local.get 13
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    local.get 7
                    i32.const 14
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      call $fn_323
                      i32.const 14
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    br_if 5 (;@3;)
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 10
                    local.get 5
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 13
                    i32.load offset=4
                    local.set 18
                    local.get 8
                    i32.const 8
                    i32.add
                    local.set 15
                    local.get 9
                    i32.load
                    local.set 14
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 15
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 15
                    local.get 14
                    local.get 18
                    call $fn_75
                    i32.const 15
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
                    i32.const 0
                    i32.lt_s
                    local.tee 18
                    br_if 5 (;@3;)
                    local.get 14
                    i32.eqz
                    local.set 14
                  end
                  block  ;; label = @8
                    global.get 1
                    i32.const 1
                    local.get 14
                    select
                    i32.eqz
                    br_if 0 (;@8;)
                    global.get 1
                    i32.eqz
                    local.get 7
                    i32.const 16
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 15
                      call $fn_79
                      i32.const 16
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 16
                      if  ;; label = @10
                        local.get 8
                        i32.load offset=8
                        i32.const 1
                        i32.and
                        local.tee 15
                        br_if 2 (;@8;)
                      end
                      local.get 11
                      local.get 12
                      local.get 13
                      i32.load offset=4
                      call $fn_627
                      local.tee 13
                      i32.const 0
                      i32.lt_s
                      local.set 15
                    end
                    local.get 15
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      local.get 7
                      i32.const 17
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        i32.const 6962
                        i32.const 0
                        call $fn_23
                        i32.const 17
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      br_if 6 (;@3;)
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 16
                      br_if 1 (;@8;)
                      local.get 11
                      local.get 13
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 13
                      i32.const 1
                      i32.store
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    i32.const 1
                    i32.add
                    local.set 5
                    br 2 (;@6;)
                  end
                end
              end
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 16
                  br_if 1 (;@6;)
                  i32.const 0
                  local.set 9
                  loop  ;; label = @8
                    local.get 9
                    local.get 12
                    i32.eq
                    br_if 2 (;@6;)
                    local.get 9
                    i32.const 3
                    i32.shl
                    local.set 5
                    local.get 9
                    i32.const 1
                    i32.add
                    local.set 9
                    local.get 5
                    local.get 11
                    i32.add
                    i32.load
                    br_if 0 (;@8;)
                  end
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 18
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  i32.const 3285
                  i32.const 0
                  call $fn_23
                  i32.const 18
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
              i32.const 19
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 10
                local.get 6
                call $fn_89
                i32.const 19
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 20
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
                call $fn_20
                i32.const 20
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                local.get 11
                i32.store
                local.get 2
                local.get 12
                i32.store
                i32.const 0
                local.set 17
                br 4 (;@2;)
              end
            end
            local.get 6
            i32.const 0
            global.get 1
            select
          end
          local.set 6
          local.get 10
          i32.const 0
          global.get 1
          select
          local.set 10
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 21
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 10
          local.get 6
          call $fn_89
          i32.const 21
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 22
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 11
          local.get 12
          call $fn_89
          i32.const 22
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 23
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          call $fn_20
          i32.const 23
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
        i32.const -64
        i32.sub
        global.set 0
        local.get 17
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
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 3
    i64.store offset=12 align=4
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
    local.get 19
    i64.store offset=36 align=4
    local.get 4
    local.get 10
    i32.store offset=44
    local.get 4
    local.get 12
    i32.store offset=48
    local.get 4
    local.get 11
    i32.store offset=52
    local.get 4
    local.get 13
    i32.store offset=56
    local.get 4
    local.get 15
    i32.store offset=60
    local.get 4
    local.get 14
    i32.store offset=64
    local.get 4
    local.get 16
    i32.store offset=68
    local.get 4
    local.get 17
    i32.store offset=72
    local.get 4
    local.get 18
    i32.store offset=76
    global.get 2
    global.get 2
    i32.load
    i32.const 80
    i32.add
    i32.store
    i32.const 0)
  ;; Function 904
  ;; Initial table slot: 148
  (func $fn_904 (type 24) (param i32 i32 i64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i64.load offset=8 align=4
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
      i64.load offset=32 align=4
      local.set 11
      local.get 4
      i32.load offset=40
      local.set 9
      local.get 4
      i32.load offset=44
      local.set 10
      local.get 4
      i64.load offset=48 align=4
      local.set 12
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 96
        i32.sub
        local.tee 5
        global.set 0
        i32.const -1
        local.set 9
        local.get 5
        i32.const 88
        i32.add
        local.set 8
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 8
        local.get 2
        i32.const 106
        call $fn_131
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 8
      end
      local.get 10
      local.get 8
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
          local.get 8
          i32.load
          local.set 10
          local.get 5
          i64.load offset=88
          local.tee 2
          i64.const -4294967296
          i64.and
          local.tee 11
          i64.const 12884901888
          i64.eq
          local.set 7
        end
        local.get 7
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
            local.get 1
            local.get 10
            local.get 3
            call $fn_75
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 9
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          call $fn_88
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 11
        end
        local.get 7
        local.get 11
        i64.const 25769803776
        i64.eq
        global.get 1
        select
        local.tee 7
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
            local.get 2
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
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 8
          i64.load
          local.set 12
          local.get 5
          local.get 11
          i64.store offset=72
          local.get 5
          local.get 12
          i64.store offset=64
          local.get 8
          i64.load offset=8
          local.set 12
          local.get 5
          i32.const -64
          i32.sub
          local.set 7
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          local.get 12
          i32.const 2
          local.get 7
          call $fn_62
          i32.const 4
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 2
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 11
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
          i64.const -4294967296
          i64.and
          local.tee 11
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 11
          i64.const 12884901888
          i64.eq
          local.get 2
          i64.const -4294967297
          i64.gt_u
          i32.or
          i32.eqz
          local.set 7
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 7
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 6
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 2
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
                  br_if 1 (;@6;)
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 7
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 5
                  local.get 10
                  local.get 3
                  call $fn_75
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
                  local.get 7
                  i32.const 0
                  i32.lt_s
                  br_if 4 (;@3;)
                  local.get 7
                  i32.eqz
                  local.set 3
                end
                block  ;; label = @7
                  global.get 1
                  i32.const 1
                  local.get 3
                  select
                  i32.eqz
                  if  ;; label = @8
                    local.get 11
                    i64.const 12884901888
                    i64.ne
                    local.tee 3
                    br_if 1 (;@7;)
                    br 4 (;@4;)
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 8
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 5
                    call $fn_79
                    i32.const 8
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 11
                    i64.const 12884901888
                    i64.ne
                    local.tee 3
                    br_if 1 (;@7;)
                    local.get 5
                    i32.load8_u
                    i32.const 1
                    i32.and
                    i32.eqz
                    local.tee 1
                    br_if 2 (;@6;)
                    local.get 10
                    i32.load8_u offset=5
                    i32.const 1
                    i32.and
                    local.tee 1
                    br_if 4 (;@4;)
                    br 2 (;@6;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 8
                  i64.load
                  local.set 11
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 9
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 11
                  call $fn_157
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
                  i32.const 0
                  i32.lt_s
                  br_if 4 (;@3;)
                  local.get 5
                  i32.const 32
                  i32.add
                  local.set 3
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 3
                  local.get 2
                  call $fn_628
                  i32.const 10
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 3
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 11
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  call $fn_20
                  i32.const 11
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
                  i32.const 0
                  i32.lt_s
                  br_if 5 (;@2;)
                  local.get 5
                  local.get 5
                  i32.load offset=32
                  local.tee 3
                  i32.const 16
                  i32.or
                  local.get 3
                  local.get 3
                  i32.const 6144
                  i32.and
                  select
                  local.tee 3
                  i32.const 55
                  i32.and
                  local.tee 10
                  i32.store offset=32
                  block  ;; label = @8
                    local.get 7
                    if  ;; label = @9
                      local.get 5
                      i32.load
                      local.tee 9
                      local.get 10
                      i32.const 7424
                      i32.const 9984
                      local.get 3
                      i32.const 16
                      i32.and
                      select
                      i32.or
                      call $fn_415
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 3
                      i32.const 1
                      i32.and
                      br_if 4 (;@5;)
                      local.get 9
                      i32.const 1
                      i32.and
                      br_if 1 (;@8;)
                      local.get 3
                      i32.const 18
                      i32.and
                      br_if 4 (;@5;)
                      local.get 9
                      i32.const 2
                      i32.and
                      br_if 1 (;@8;)
                      br 4 (;@5;)
                    end
                    local.get 8
                    i32.eqz
                    local.tee 9
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const 1
                    i32.and
                    br_if 3 (;@5;)
                  end
                  local.get 5
                  i32.const 32
                  i32.add
                  local.set 1
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 12
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_79
                  i32.const 12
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
              i32.const 13
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 8604
                i32.const 0
                call $fn_23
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
                i32.const -1
                local.set 9
                br 4 (;@2;)
              end
            end
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                if  ;; label = @7
                  local.get 1
                  local.get 5
                  i64.load offset=56
                  i64.store offset=24
                  local.get 1
                  local.get 5
                  i64.load offset=48
                  i64.store offset=16
                  local.get 1
                  local.get 5
                  i64.load offset=40
                  i64.store offset=8
                  local.get 1
                  local.get 5
                  i64.load offset=32
                  local.tee 2
                  i64.store
                  br 2 (;@5;)
                end
                local.get 5
                i32.const 32
                i32.add
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 14
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_79
                i32.const 14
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
              i32.const 1
              local.set 9
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 9
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 15
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_20
          i32.const 15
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
        i32.const 96
        i32.add
        global.set 0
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
    i32.store offset=4
    local.get 4
    local.get 2
    i64.store offset=8 align=4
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
    local.get 11
    i64.store offset=32 align=4
    local.get 4
    local.get 9
    i32.store offset=40
    local.get 4
    local.get 10
    i32.store offset=44
    local.get 4
    local.get 12
    i64.store offset=48 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 56
    i32.add
    i32.store
    i32.const 0)
  ;; Function 905
  ;; Initial table slot: 79
  (func $fn_905 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i32)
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
      i32.load offset=12
      local.set 5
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
        i64.load
        local.tee 1
        i64.const -4294967296
        i64.lt_u
        local.set 2
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          br_if 1 (;@2;)
          local.get 1
          i32.wrap_i64
          local.tee 2
          i32.load16_u offset=6
          i32.const 50
          i32.ne
          br_if 1 (;@2;)
          local.get 2
          i32.load offset=32
          local.tee 2
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          i32.const 1
          i32.store8 offset=17
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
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
          local.get 5
          i64.const 8589934592
          i64.store
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i64.const 12884901888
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
    local.get 5
    i32.store offset=12
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i64.const 0)
  ;; Function 906
  ;; Initial table slot: 191
  (func $fn_906 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i64 i64 i64 i64)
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
      i64.load offset=20 align=4
      local.set 7
      local.get 5
      i64.load offset=28 align=4
      local.set 6
      local.get 5
      i64.load offset=36 align=4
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
        local.set 4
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
        local.set 7
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        i64.const 12884901888
        local.get 0
        local.get 3
        call $fn_651
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
        i64.const 25769803776
        i64.eq
        local.set 3
        i64.const 12884901888
        local.set 1
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              br_if 1 (;@4;)
              local.get 2
              local.get 6
              i64.store offset=8
              local.get 2
              i32.const 8
              i32.add
              local.set 3
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 79
              i32.const 0
              i32.const 0
              i32.const 1
              local.get 3
              call $fn_112
              i32.const 1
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
              i64.const 25769803776
              local.set 1
              local.get 8
              i64.const 25769803776
              i64.eq
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 4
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
              local.get 1
              i64.const 25769803776
              i64.ne
              br_if 2 (;@3;)
              local.get 8
              local.set 1
            end
          end
          global.get 1
          i32.eqz
          local.get 4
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
          local.get 4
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
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 135
          local.get 6
          i32.const 7
          call $fn_31
          drop
          i32.const 5
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.const 6
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 136
          local.get 8
          i32.const 7
          call $fn_31
          drop
          i32.const 6
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 7
        local.get 1
        global.get 1
        select
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 16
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
    local.get 6
    i64.store offset=28 align=4
    local.get 4
    local.get 8
    i64.store offset=36 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 44
    i32.add
    i32.store
    i64.const 0)
  ;; Function 907
  ;; Initial table slot: 208
  (func $fn_907 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64)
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
      local.set 9
      local.get 4
      i32.load offset=28
      local.set 6
      local.get 4
      i64.load offset=32 align=4
      local.set 10
      local.get 4
      i64.load offset=40 align=4
      local.set 12
      local.get 4
      i64.load offset=48 align=4
      local.set 13
      local.get 4
      i64.load offset=56 align=4
      local.set 14
      local.get 4
      i64.load offset=64 align=4
      local.set 15
      local.get 4
      i32.load offset=72
      local.set 7
      local.get 4
      i32.load offset=76
      local.set 8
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
        local.tee 2
        global.set 0
        i64.const 25769803776
        local.set 14
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 36
        call $via_QTS_Eval_45
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 6
      end
      local.get 6
      local.get 6
      i32.eqz
      global.get 1
      select
      local.set 6
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          br_if 1 (;@2;)
          local.get 2
          i32.const 16
          i32.add
          local.set 7
          local.get 2
          i32.const 32
          i32.add
          local.set 8
          local.get 2
          i32.const 24
          i32.add
          local.set 6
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
        if  ;; label = @3
          local.get 0
          local.get 9
          local.get 7
          local.get 8
          local.get 6
          call $fn_238
          i32.const 1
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
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          local.get 2
          i64.load offset=32
          local.set 9
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 9
          call $fn_20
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
          local.get 2
          i64.load offset=24
          local.set 15
          local.get 3
          i64.load
          local.set 10
          i64.const 12884901888
          local.set 9
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 15
          local.get 10
          i32.const 0
          i32.const 0
          call $fn_29
          i32.const 3
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 12
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 12
          i64.const -4294967296
          i64.and
          local.tee 10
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
            if  ;; label = @5
              i64.const 12884901888
              local.set 13
              br 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 12
              i32.const 110
              local.get 12
              i32.const 0
              call $fn_25
              i32.const 4
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 13
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 13
              i64.const -4294967296
              i64.and
              local.tee 10
              i64.const 25769803776
              i64.eq
              local.tee 3
              br_if 1 (;@4;)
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
              call $fn_476
              i32.const 5
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 9
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 9
              i64.const -4294967296
              i64.and
              local.tee 1
              i64.const 25769803776
              i64.eq
              local.tee 3
              br_if 1 (;@4;)
            end
            loop  ;; label = @5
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
              i32.const 6
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 12
                local.get 13
                local.get 3
                call $fn_58
                i32.const 6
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
                local.get 2
                local.get 1
                i64.store offset=40
                local.get 1
                i64.const -4294967296
                i64.and
                local.tee 10
                i64.const 25769803776
                i64.eq
                br_if 2 (;@4;)
                local.get 2
                i32.load offset=12
                if  ;; label = @7
                  local.get 9
                  local.set 14
                  br 4 (;@3;)
                end
                local.get 2
                i32.const 40
                i32.add
                local.set 3
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 7
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 9
                local.get 0
                local.get 3
                i32.const 1
                call $fn_478
                i32.const 7
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 10
              end
              global.get 1
              i32.eqz
              local.get 5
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
              if  ;; label = @6
                local.get 10
                i64.const -4294967296
                i64.and
                local.tee 1
                i64.const 25769803776
                i64.eq
                local.tee 3
                br_if 2 (;@4;)
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 9
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 10
                call $fn_20
                i32.const 9
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              br_if 0 (;@5;)
            end
          end
          global.get 1
          i32.eqz
          local.get 5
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
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 11
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 13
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
        local.get 5
        i32.const 12
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 12
          call $fn_20
          i32.const 12
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 13
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 15
          call $fn_20
          i32.const 13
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
    local.get 9
    i64.store offset=20 align=4
    local.get 4
    local.get 6
    i32.store offset=28
    local.get 4
    local.get 10
    i64.store offset=32 align=4
    local.get 4
    local.get 12
    i64.store offset=40 align=4
    local.get 4
    local.get 13
    i64.store offset=48 align=4
    local.get 4
    local.get 14
    i64.store offset=56 align=4
    local.get 4
    local.get 15
    i64.store offset=64 align=4
    local.get 4
    local.get 7
    i32.store offset=72
    local.get 4
    local.get 8
    i32.store offset=76
    global.get 2
    global.get 2
    i32.load
    i32.const 80
    i32.add
    i32.store
    i64.const 0)
  ;; Function 908
  ;; Initial table slot: 207
  (func $fn_908 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64)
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
      i32.load offset=20
      local.set 5
      local.get 4
      i64.load offset=24 align=4
      local.set 10
      local.get 4
      i32.load offset=32
      local.set 7
      local.get 4
      i64.load offset=36 align=4
      local.set 11
      local.get 4
      i64.load offset=44 align=4
      local.set 12
      local.get 4
      i64.load offset=52 align=4
      local.set 14
      local.get 4
      i32.load offset=60
      local.set 8
      local.get 4
      i64.load offset=64 align=4
      local.set 15
      local.get 4
      i32.load offset=72
      local.set 9
      local.get 4
      i64.load offset=76 align=4
      local.set 16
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
        local.set 14
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 36
        call $via_QTS_Eval_45
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 8
      end
      local.get 5
      local.get 8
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
          i32.const 8
          i32.add
          local.set 9
          local.get 2
          i32.const 16
          i32.add
          local.set 5
          local.get 3
          i64.load
          local.set 10
          local.get 2
          i32.const 24
          i32.add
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
          local.get 10
          local.get 9
          local.get 7
          local.get 5
          call $fn_238
          i32.const 1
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
          local.tee 5
          br_if 1 (;@2;)
          local.get 2
          i64.load offset=24
          local.set 10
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
          call $fn_20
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
          local.get 2
          i64.load offset=16
          local.set 15
          local.get 3
          i64.load
          local.set 16
          i64.const 12884901888
          local.set 10
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 15
          local.get 16
          i32.const 0
          i32.const 0
          call $fn_29
          i32.const 3
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 11
        end
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.const 1
            local.get 3
            local.get 11
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            global.get 1
            select
            local.tee 3
            select
            i32.eqz
            if  ;; label = @5
              i64.const 12884901888
              local.set 12
              br 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 11
              i32.const 110
              local.get 11
              i32.const 0
              call $fn_25
              i32.const 4
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 12
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 12
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              local.tee 3
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 5
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_476
              i32.const 5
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
              local.tee 1
              i64.const 25769803776
              i64.eq
              br_if 1 (;@4;)
              i32.const 0
              local.set 3
              block  ;; label = @6
                local.get 10
                i64.const -4294967296
                i64.lt_u
                local.tee 5
                br_if 0 (;@6;)
                local.get 10
                i32.wrap_i64
                local.tee 7
                i32.load16_u offset=6
                i32.const 36
                i32.ne
                local.tee 5
                br_if 0 (;@6;)
                local.get 7
                i32.load offset=32
                local.set 3
              end
            end
            loop  ;; label = @5
              local.get 5
              local.get 2
              i32.const 4
              i32.add
              global.get 1
              select
              local.set 5
              global.get 1
              i32.eqz
              local.get 6
              i32.const 6
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 11
                local.get 12
                local.get 5
                call $fn_58
                i32.const 6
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
                i64.const 25769803776
                i64.eq
                br_if 2 (;@4;)
                local.get 2
                i32.load offset=4
                if  ;; label = @7
                  local.get 10
                  local.set 14
                  br 4 (;@3;)
                end
                local.get 1
                i64.const 0
                local.get 1
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                i32.const 8
                i32.sub
                i32.const -17
                i32.ge_u
                select
                local.get 1
                local.get 1
                i64.const 9223372036854775807
                i64.and
                i64.const 2251756864012288
                i64.eq
                local.tee 5
                select
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 7
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 8
                local.get 1
                call $fn_154
                i32.const 7
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 7
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 8
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
                local.get 1
                call $fn_154
                i32.const 8
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 5
              end
              block  ;; label = @6
                local.get 7
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 9
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 1
                    call $fn_314
                    drop
                    i32.const 9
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
                i32.const 1
                local.get 5
                select
                i32.eqz
                br_if 0 (;@6;)
                global.get 1
                i32.eqz
                local.get 6
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 3
                  local.get 1
                  call $fn_383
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
                local.get 6
                i32.const 11
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_20
                  i32.const 11
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 7
                  br_if 2 (;@5;)
                  br 3 (;@4;)
                end
              end
              global.get 1
              i32.eqz
              local.get 6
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
              br_if 0 (;@5;)
            end
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 13
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 10
            call $fn_20
            i32.const 13
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 14
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 12
          call $fn_20
          i32.const 14
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 15
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 11
          call $fn_20
          i32.const 15
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 16
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 15
          call $fn_20
          i32.const 16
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
    local.get 10
    i64.store offset=24 align=4
    local.get 4
    local.get 7
    i32.store offset=32
    local.get 4
    local.get 11
    i64.store offset=36 align=4
    local.get 4
    local.get 12
    i64.store offset=44 align=4
    local.get 4
    local.get 14
    i64.store offset=52 align=4
    local.get 4
    local.get 8
    i32.store offset=60
    local.get 4
    local.get 15
    i64.store offset=64 align=4
    local.get 4
    local.get 9
    i32.store offset=72
    local.get 4
    local.get 16
    i64.store offset=76 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 84
    i32.add
    i32.store
    i64.const 0)
  ;; Function 909
  ;; Initial table slot: 206
  (func $fn_909 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64)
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
      local.set 11
      local.get 4
      i64.load offset=28 align=4
      local.set 12
      local.get 4
      i32.load offset=36
      local.set 7
      local.get 4
      i32.load offset=40
      local.set 6
      local.get 4
      i64.load offset=44 align=4
      local.set 13
      local.get 4
      i64.load offset=52 align=4
      local.set 15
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
        local.tee 2
        global.set 0
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 36
        call $via_QTS_Eval_45
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 7
      end
      local.get 6
      local.get 7
      i32.eqz
      global.get 1
      select
      local.set 6
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          if  ;; label = @4
            i64.const 25769803776
            local.set 1
            br 2 (;@2;)
          end
          i64.const 12884901888
          local.set 15
          local.get 2
          i32.const 16
          i32.add
          local.set 6
          local.get 2
          i32.const 24
          i32.add
          local.set 9
          local.get 2
          i32.const 32
          i32.add
          local.set 10
          local.get 3
          i64.load
          local.set 12
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 12
          local.get 6
          local.get 9
          local.get 10
          call $fn_238
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 6
        end
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.const 1
            local.get 6
            local.get 6
            i32.const 0
            i32.lt_s
            global.get 1
            select
            local.tee 6
            select
            i32.eqz
            if  ;; label = @5
              i64.const 12884901888
              local.set 12
              i64.const 12884901888
              local.set 1
              br 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_476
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
              local.get 1
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              if  ;; label = @6
                i64.const 12884901888
                local.set 12
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 1
                i64.const -4294967296
                i64.lt_u
                local.tee 6
                br_if 0 (;@6;)
                local.get 1
                i32.wrap_i64
                local.tee 6
                i32.load16_u offset=6
                i32.const 36
                i32.ne
                br_if 0 (;@6;)
                local.get 6
                i32.load offset=32
                local.set 8
              end
              local.get 7
              i64.load32_u offset=12
              local.tee 11
              local.get 2
              i64.load offset=16
              local.tee 12
              i64.le_s
              local.set 7
            end
            local.get 7
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              local.get 5
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                local.get 0
                local.get 0
                i32.const 1
                call $fn_313
                i32.const 3
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 12
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 12
                i64.const 25769803776
                i64.eq
                local.tee 7
                if  ;; label = @7
                  i64.const 25769803776
                  local.set 12
                  br 3 (;@4;)
                end
                local.get 2
                i64.load offset=24
                local.set 11
              end
              loop  ;; label = @6
                local.get 7
                local.get 2
                i32.const 12
                i32.add
                global.get 1
                select
                local.set 7
                global.get 1
                i32.eqz
                local.get 5
                i32.const 4
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 12
                  local.get 0
                  local.get 0
                  local.get 7
                  i32.const 1
                  call $fn_315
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
                if  ;; label = @7
                  local.get 2
                  local.get 13
                  i64.store offset=40
                  local.get 13
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.eq
                  br_if 3 (;@4;)
                  local.get 2
                  i32.load offset=12
                  br_if 4 (;@3;)
                  local.get 2
                  i32.const 40
                  i32.add
                  local.set 7
                  local.get 3
                  i64.load
                  local.set 13
                end
                global.get 1
                i32.eqz
                local.get 5
                i32.const 5
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 11
                  local.get 13
                  i32.const 1
                  local.get 7
                  call $fn_29
                  i32.const 5
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 13
                end
                global.get 1
                i32.eqz
                local.get 5
                i32.const 6
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 13
                  call $fn_46
                  i32.const 6
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 7
                end
                local.get 6
                local.get 7
                i32.const 0
                i32.lt_s
                global.get 1
                select
                local.tee 6
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    i64.load offset=40
                    local.set 11
                  end
                  global.get 1
                  i32.eqz
                  local.get 5
                  i32.const 7
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 11
                    call $fn_20
                    i32.const 7
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  br_if 3 (;@4;)
                end
                local.get 7
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    i64.load offset=40
                    local.set 13
                  end
                  global.get 1
                  i32.eqz
                  local.get 5
                  i32.const 8
                  i32.eq
                  i32.or
                  if (result i64)  ;; label = @8
                    local.get 0
                    local.get 8
                    local.get 13
                    call $fn_314
                    i32.const 8
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  else
                    local.get 13
                  end
                  local.set 13
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i64.load offset=40
                  local.set 13
                end
                global.get 1
                i32.eqz
                local.get 5
                i32.const 9
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 13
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
                br_if 0 (;@6;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i64.load
              local.set 11
              local.get 2
              i64.load offset=32
              local.set 12
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 10
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 12
              local.get 11
              i32.const 0
              i32.const 0
              call $fn_29
              i32.const 10
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 12
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 12
              i64.const -4294967296
              i64.and
              local.tee 11
              i64.const 25769803776
              i64.eq
              local.tee 3
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 11
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 12
              i32.const 110
              local.get 12
              i32.const 0
              call $fn_25
              i32.const 11
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 15
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 15
              i64.const -4294967296
              i64.and
              local.tee 11
              i64.const 25769803776
              i64.eq
              local.tee 3
              br_if 1 (;@4;)
            end
            loop  ;; label = @5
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
              i32.const 12
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 12
                local.get 15
                local.get 3
                call $fn_58
                i32.const 12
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
                local.get 2
                local.get 11
                i64.store offset=40
                local.get 11
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                br_if 2 (;@4;)
                local.get 2
                i32.load offset=12
                local.tee 3
                br_if 3 (;@3;)
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 13
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 8
                local.get 11
                call $fn_314
                drop
                i32.const 13
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 14
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 11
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
              br_if 0 (;@5;)
            end
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 15
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_20
            i32.const 15
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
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
        if  ;; label = @3
          local.get 2
          i64.load offset=24
          local.set 11
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 16
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 11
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
        if  ;; label = @3
          local.get 2
          i64.load offset=32
          local.set 11
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 17
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 11
          call $fn_20
          i32.const 17
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 18
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 12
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
        local.get 5
        i32.const 19
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 15
          call $fn_20
          i32.const 19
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
    local.get 11
    i64.store offset=20 align=4
    local.get 4
    local.get 12
    i64.store offset=28 align=4
    local.get 4
    local.get 7
    i32.store offset=36
    local.get 4
    local.get 6
    i32.store offset=40
    local.get 4
    local.get 13
    i64.store offset=44 align=4
    local.get 4
    local.get 15
    i64.store offset=52 align=4
    local.get 4
    local.get 8
    i32.store offset=60
    local.get 4
    local.get 9
    i32.store offset=64
    local.get 4
    local.get 10
    i32.store offset=68
    global.get 2
    global.get 2
    i32.load
    i32.const 72
    i32.add
    i32.store
    i64.const 0)
  ;; Function 910
  ;; Initial table slot: 205
  (func $fn_910 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64)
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
      local.set 10
      local.get 5
      i64.load offset=32 align=4
      local.set 11
      local.get 5
      i32.load offset=40
      local.set 7
      local.get 5
      i64.load offset=44 align=4
      local.set 13
      local.get 5
      i32.load offset=52
      local.set 8
      local.get 5
      i64.load offset=56 align=4
      local.set 14
      local.get 5
      i32.load offset=64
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 48
        i32.sub
        local.tee 2
        global.set 0
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 36
        call $via_QTS_Eval_45
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 7
      end
      local.get 4
      local.get 7
      i32.eqz
      global.get 1
      select
      local.set 4
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          if  ;; label = @4
            i64.const 25769803776
            local.set 11
            br 2 (;@2;)
          end
          i64.const 12884901888
          local.set 11
          local.get 2
          i32.const 24
          i32.add
          local.set 8
          local.get 2
          i32.const 32
          i32.add
          local.set 9
          local.get 3
          i64.load
          local.set 10
          local.get 2
          i32.const 16
          i32.add
          local.set 4
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 10
          local.get 4
          local.get 8
          local.get 9
          call $fn_238
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 4
        end
        local.get 4
        local.get 4
        i32.const 0
        i32.lt_s
        global.get 1
        select
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 4
              if  ;; label = @6
                i64.const 12884901888
                local.set 13
                i64.const 12884901888
                local.set 10
                br 2 (;@4;)
              end
              local.get 2
              i64.load offset=16
              local.tee 10
              local.get 7
              i64.load32_u offset=12
              local.tee 13
              i64.lt_s
              local.set 4
            end
            local.get 4
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                i64.load
                local.set 10
                local.get 2
                i64.load offset=32
                local.set 1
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
                local.get 10
                i32.const 0
                i32.const 0
                call $fn_29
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
                local.tee 1
                i64.const 25769803776
                i64.eq
                local.tee 3
                if  ;; label = @7
                  i64.const 12884901888
                  local.set 13
                  br 3 (;@4;)
                end
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 10
                i32.const 110
                local.get 10
                i32.const 0
                call $fn_25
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
                i64.const -4294967296
                i64.and
                local.tee 1
                i64.const 25769803776
                i64.eq
                br_if 2 (;@4;)
                i32.const 0
                local.set 3
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i64.const 12884901888
                i32.const 0
                i32.const 0
                i32.const 1
                call $fn_317
                i32.const 4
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
                local.tee 1
                i64.const 25769803776
                i64.eq
                br_if 2 (;@4;)
                block  ;; label = @7
                  local.get 11
                  i64.const -4294967296
                  i64.lt_u
                  local.tee 4
                  br_if 0 (;@7;)
                  local.get 11
                  i32.wrap_i64
                  local.tee 4
                  i32.load16_u offset=6
                  i32.const 36
                  i32.ne
                  local.tee 8
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load offset=32
                  local.set 3
                end
              end
              loop  ;; label = @6
                local.get 4
                local.get 2
                i32.const 12
                i32.add
                global.get 1
                select
                local.set 4
                global.get 1
                i32.eqz
                local.get 6
                i32.const 5
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 10
                  local.get 13
                  local.get 4
                  call $fn_58
                  i32.const 5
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
                  local.get 2
                  local.get 1
                  i64.store offset=40
                  local.get 1
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.eq
                  br_if 3 (;@4;)
                  local.get 2
                  i32.load offset=12
                  br_if 4 (;@3;)
                  local.get 2
                  local.get 1
                  i64.const 0
                  local.get 1
                  i64.const 32
                  i64.shr_u
                  i32.wrap_i64
                  i32.const 8
                  i32.sub
                  i32.const -17
                  i32.ge_u
                  select
                  local.tee 14
                  local.get 1
                  local.get 1
                  i64.const 9223372036854775807
                  i64.and
                  i64.const 2251756864012288
                  i64.eq
                  local.tee 4
                  select
                  local.tee 1
                  i64.store offset=40
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 6
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 7
                  local.get 1
                  call $fn_154
                  i32.const 6
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 4
                end
                block  ;; label = @7
                  global.get 1
                  i32.const 1
                  local.get 4
                  local.get 4
                  i32.eqz
                  global.get 1
                  select
                  local.tee 4
                  select
                  i32.eqz
                  br_if 0 (;@7;)
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 7
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 1
                    call $fn_154
                    i32.const 7
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 4
                  end
                  global.get 1
                  i32.const 1
                  local.get 4
                  select
                  i32.eqz
                  br_if 0 (;@7;)
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 8
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 1
                    call $fn_383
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
                  local.get 6
                  i32.const 9
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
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
                    br_if 2 (;@6;)
                    br 4 (;@4;)
                  end
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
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
            if  ;; label = @5
              i64.const 12884901888
              local.set 13
              i64.const 25769803776
              local.set 10
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 11
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 2
              local.get 2
              i32.const 1
              call $fn_313
              i32.const 11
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
              i64.const 25769803776
              i64.eq
              local.tee 4
              br_if 1 (;@4;)
              i32.const 0
              local.set 7
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 12
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i64.const 12884901888
              i32.const 0
              i32.const 0
              i32.const 1
              call $fn_317
              i32.const 12
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 11
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 11
              i64.const -4294967296
              i64.and
              local.tee 10
              i64.const 25769803776
              i64.eq
              local.set 4
            end
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 4
                br_if 1 (;@5;)
                block  ;; label = @7
                  local.get 11
                  i64.const -4294967296
                  i64.lt_u
                  local.tee 4
                  br_if 0 (;@7;)
                  local.get 11
                  i32.wrap_i64
                  local.tee 4
                  i32.load16_u offset=6
                  i32.const 36
                  i32.ne
                  local.tee 8
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load offset=32
                  local.set 7
                end
                local.get 2
                i64.load offset=24
                local.set 14
              end
              loop  ;; label = @6
                local.get 4
                local.get 2
                i32.const 12
                i32.add
                global.get 1
                select
                local.set 4
                global.get 1
                i32.eqz
                local.get 6
                i32.const 13
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  local.get 2
                  local.get 2
                  local.get 4
                  i32.const 1
                  call $fn_315
                  i32.const 13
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
                  local.get 2
                  local.get 10
                  i64.store offset=40
                  local.get 10
                  i64.const -4294967296
                  i64.and
                  local.tee 10
                  i64.const 25769803776
                  i64.eq
                  br_if 2 (;@5;)
                  local.get 2
                  i32.load offset=12
                  if  ;; label = @8
                    local.get 1
                    local.set 10
                    br 5 (;@3;)
                  end
                  local.get 3
                  i64.load
                  local.set 10
                  local.get 2
                  i32.const 40
                  i32.add
                  local.set 4
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 14
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 14
                  local.get 10
                  i32.const 1
                  local.get 4
                  call $fn_29
                  i32.const 14
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 10
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 15
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 10
                  call $fn_46
                  i32.const 15
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 4
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  i32.const 0
                  i32.gt_s
                  local.set 8
                  local.get 2
                  i64.load offset=40
                  local.set 10
                end
                block  ;; label = @7
                  local.get 8
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      local.get 10
                      i64.const 0
                      local.get 10
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      i32.const 8
                      i32.sub
                      i32.const -17
                      i32.ge_u
                      select
                      local.get 10
                      local.get 10
                      i64.const 9223372036854775807
                      i64.and
                      i64.const 2251756864012288
                      i64.eq
                      local.tee 4
                      select
                      local.tee 10
                      i64.store offset=40
                    end
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 16
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 7
                      local.get 10
                      call $fn_154
                      i32.const 16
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
                      local.get 2
                      i64.load offset=40
                      local.set 10
                    end
                    local.get 4
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      local.get 6
                      i32.const 17
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 10
                        call $fn_20
                        i32.const 17
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      br_if 3 (;@6;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 18
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 7
                      local.get 10
                      call $fn_383
                      i32.const 18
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
                      local.get 2
                      i64.load offset=40
                      local.set 10
                    end
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 19
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 10
                      call $fn_20
                      i32.const 19
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 4
                      br_if 3 (;@6;)
                      br 2 (;@7;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 20
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 10
                    call $fn_20
                    i32.const 20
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
                    i32.const 0
                    i32.ge_s
                    local.tee 4
                    br_if 2 (;@6;)
                  end
                end
              end
            end
            local.get 10
            local.get 1
            global.get 1
            select
            local.set 10
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 21
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 11
            call $fn_20
            i32.const 21
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          local.get 11
          i64.const 25769803776
          global.get 1
          select
          local.set 11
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
        local.get 6
        i32.const 22
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 22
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
          i64.load offset=32
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 23
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 23
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 24
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 10
          call $fn_20
          i32.const 24
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 25
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 13
          call $fn_20
          i32.const 25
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
        local.get 11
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
    local.get 10
    i64.store offset=24 align=4
    local.get 5
    local.get 11
    i64.store offset=32 align=4
    local.get 5
    local.get 7
    i32.store offset=40
    local.get 5
    local.get 13
    i64.store offset=44 align=4
    local.get 5
    local.get 8
    i32.store offset=52
    local.get 5
    local.get 14
    i64.store offset=56 align=4
    local.get 5
    local.get 9
    i32.store offset=64
    global.get 2
    global.get 2
    i32.load
    i32.const 68
    i32.add
    i32.store
    i64.const 0)
  ;; Function 911
  ;; Initial table slot: 204
  (func $fn_911 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64 i64 i64 i64)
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
      local.set 9
      local.get 4
      i32.load offset=28
      local.set 6
      local.get 4
      i64.load offset=32 align=4
      local.set 10
      local.get 4
      i64.load offset=40 align=4
      local.set 11
      local.get 4
      i32.load offset=48
      local.set 7
      local.get 4
      i64.load offset=52 align=4
      local.set 12
      local.get 4
      i32.load offset=60
      local.set 8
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
        i32.const 32
        i32.sub
        local.tee 2
        global.set 0
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 36
        call $via_QTS_Eval_45
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 7
      end
      local.get 6
      local.get 7
      i32.eqz
      global.get 1
      select
      local.set 6
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          if  ;; label = @4
            i64.const 25769803776
            local.set 10
            br 2 (;@2;)
          end
          local.get 2
          i32.const 16
          i32.add
          local.set 6
          local.get 2
          i32.const 24
          i32.add
          local.set 8
          local.get 3
          i64.load
          local.set 1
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
          local.get 2
          local.get 6
          local.get 8
          call $fn_238
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 6
        end
        local.get 6
        local.get 6
        i32.const 0
        i32.lt_s
        global.get 1
        select
        local.set 6
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            if  ;; label = @5
              i64.const 25769803776
              local.set 10
              i64.const 12884901888
              local.set 1
              local.get 2
              i64.load offset=24
              local.set 12
              i64.const 12884901888
              local.set 11
              br 2 (;@3;)
            end
            i64.const 4294967296
            local.set 10
            i64.const 12884901888
            local.set 11
            local.get 2
            i64.load offset=24
            local.set 12
            local.get 7
            i64.load32_u offset=12
            local.tee 9
            local.get 2
            i64.load
            i64.lt_s
            if  ;; label = @5
              i64.const 12884901888
              local.set 1
              br 2 (;@3;)
            end
            local.get 3
            i64.load
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 12
            local.get 1
            i32.const 0
            i32.const 0
            call $fn_29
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
            local.tee 9
            i64.const 25769803776
            i64.eq
            local.set 3
          end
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
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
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
              br_if 4 (;@1;)
              drop
              local.set 11
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 11
              i64.const -4294967296
              i64.and
              local.tee 9
              i64.const 25769803776
              i64.eq
              local.tee 3
              br_if 1 (;@4;)
            end
            loop  ;; label = @5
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
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                local.get 11
                local.get 3
                call $fn_58
                i32.const 4
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 9
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 9
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                br_if 2 (;@4;)
                local.get 2
                i32.load offset=12
                if  ;; label = @7
                  i64.const 4294967297
                  local.set 10
                  br 4 (;@3;)
                end
                local.get 9
                i64.const 0
                local.get 9
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                i32.const 8
                i32.sub
                i32.const -17
                i32.ge_u
                select
                local.get 9
                local.get 9
                i64.const 9223372036854775807
                i64.and
                i64.const 2251756864012288
                i64.eq
                local.tee 3
                select
                local.set 9
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 7
                local.get 9
                call $fn_154
                i32.const 5
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 3
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 6
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 9
                call $fn_20
                i32.const 6
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.const 1
              local.get 3
              select
              i32.eqz
              br_if 0 (;@5;)
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 7
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 0
              call $fn_69
              drop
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
          i64.load offset=16
          local.set 9
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 8
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 9
          call $fn_20
          i32.const 8
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 9
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 12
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
        local.get 5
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
        local.get 5
        i32.const 11
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 11
          call $fn_20
          i32.const 11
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
    local.get 9
    i64.store offset=20 align=4
    local.get 4
    local.get 6
    i32.store offset=28
    local.get 4
    local.get 10
    i64.store offset=32 align=4
    local.get 4
    local.get 11
    i64.store offset=40 align=4
    local.get 4
    local.get 7
    i32.store offset=48
    local.get 4
    local.get 12
    i64.store offset=52 align=4
    local.get 4
    local.get 8
    i32.store offset=60
    global.get 2
    global.get 2
    i32.load
    i32.const -64
    i32.sub
    i32.store
    i64.const 0)
  ;; Function 912
  ;; Initial table slot: 203
  (func $fn_912 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64)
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
      i32.load offset=20
      local.set 5
      local.get 4
      i32.load offset=24
      local.set 6
      local.get 4
      i64.load offset=28 align=4
      local.set 10
      local.get 4
      i64.load offset=36 align=4
      local.set 12
      local.get 4
      i64.load offset=44 align=4
      local.set 11
      local.get 4
      i64.load offset=52 align=4
      local.set 14
      local.get 4
      i32.load offset=60
      local.set 8
      local.get 4
      i32.load offset=64
      local.set 9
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
        i32.const 48
        i32.sub
        local.tee 2
        global.set 0
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 36
        call $via_QTS_Eval_45
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 5
      end
      local.get 6
      local.get 5
      i32.eqz
      global.get 1
      select
      local.set 6
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          if  ;; label = @4
            i64.const 25769803776
            local.set 10
            br 2 (;@2;)
          end
          local.get 3
          i64.load
          local.set 10
          local.get 2
          i32.const 24
          i32.add
          local.set 8
          local.get 2
          i32.const 32
          i32.add
          local.set 9
          i64.const 12884901888
          local.set 12
          local.get 2
          i32.const 16
          i32.add
          local.set 6
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 10
          local.get 6
          local.get 8
          local.get 9
          call $fn_238
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 6
        end
        local.get 6
        local.get 6
        i32.const 0
        i32.lt_s
        global.get 1
        select
        local.set 6
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            if  ;; label = @5
              i64.const 25769803776
              local.set 10
              br 2 (;@3;)
            end
            local.get 5
            i64.load32_u offset=12
            local.tee 11
            local.get 2
            i64.load offset=16
            i64.gt_s
            local.tee 5
            if  ;; label = @5
              i64.const 4294967296
              local.set 10
              br 2 (;@3;)
            end
            i64.const 25769803776
            local.set 12
            i64.const 25769803776
            local.set 10
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 2
            local.get 2
            i32.const 1
            call $fn_313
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
            i64.const 25769803776
            i64.eq
            local.tee 5
            br_if 1 (;@3;)
            local.get 2
            i64.load offset=24
            local.set 12
          end
          block  ;; label = @4
            loop  ;; label = @5
              local.get 5
              local.get 2
              i32.const 12
              i32.add
              global.get 1
              select
              local.set 5
              global.get 1
              i32.eqz
              local.get 7
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                local.get 2
                local.get 2
                local.get 5
                i32.const 1
                call $fn_315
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
                local.get 2
                local.get 11
                i64.store offset=40
                local.get 11
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                br_if 2 (;@4;)
                local.get 2
                i32.load offset=12
                if  ;; label = @7
                  i64.const 4294967297
                  local.set 10
                  br 3 (;@4;)
                end
                local.get 3
                i64.load
                local.set 11
                local.get 2
                i32.const 40
                i32.add
                local.set 5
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
                local.get 11
                i32.const 1
                local.get 5
                call $fn_29
                i32.const 4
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
                local.get 2
                i64.load offset=40
                local.set 14
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 14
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
                local.get 11
                call $fn_46
                i32.const 6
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
                i32.const 0
                i32.lt_s
                br_if 2 (;@4;)
                local.get 5
                br_if 1 (;@5;)
              end
            end
            local.get 10
            i64.const 4294967296
            global.get 1
            select
            local.set 10
          end
          local.get 12
          local.get 1
          global.get 1
          select
          local.set 12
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
        local.get 7
        i32.const 7
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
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
        if  ;; label = @3
          local.get 2
          i64.load offset=32
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 8
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 8
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 9
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 12
          call $fn_20
          i32.const 9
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
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 6
    i32.store offset=24
    local.get 4
    local.get 10
    i64.store offset=28 align=4
    local.get 4
    local.get 12
    i64.store offset=36 align=4
    local.get 4
    local.get 11
    i64.store offset=44 align=4
    local.get 4
    local.get 14
    i64.store offset=52 align=4
    local.get 4
    local.get 8
    i32.store offset=60
    local.get 4
    local.get 9
    i32.store offset=64
    global.get 2
    global.get 2
    i32.load
    i32.const 68
    i32.add
    i32.store
    i64.const 0)
  ;; Function 913
  ;; Initial table slot: 202
  (func $fn_913 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64)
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
      local.set 10
      local.get 4
      i64.load offset=28 align=4
      local.set 11
      local.get 4
      i32.load offset=36
      local.set 6
      local.get 4
      i32.load offset=40
      local.set 7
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
      local.set 8
      local.get 4
      i32.load offset=72
      local.set 9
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
        local.tee 2
        global.set 0
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 36
        call $via_QTS_Eval_45
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 6
      end
      local.get 7
      local.get 6
      i32.eqz
      global.get 1
      select
      local.set 7
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 7
          if  ;; label = @4
            i64.const 25769803776
            local.set 11
            br 2 (;@2;)
          end
          i64.const 12884901888
          local.set 14
          local.get 2
          i32.const 24
          i32.add
          local.set 8
          local.get 2
          i32.const 32
          i32.add
          local.set 9
          local.get 3
          i64.load
          local.set 11
          local.get 2
          i32.const 8
          i32.add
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
          local.get 11
          local.get 7
          local.get 8
          local.get 9
          call $fn_238
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 7
        end
        local.get 7
        local.get 7
        i32.const 0
        i32.lt_s
        global.get 1
        select
        local.set 7
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              if (result i32)  ;; label = @6
                local.get 7
              else
                local.get 7
                if  ;; label = @7
                  i64.const 25769803776
                  local.set 11
                  i64.const 12884901888
                  local.set 1
                  br 4 (;@3;)
                end
                local.get 6
                i64.load32_u offset=12
                local.tee 10
                local.get 2
                i64.load offset=8
                local.tee 11
                i64.le_s
              end
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 11
                i64.const 25769803776
                global.get 1
                select
                local.set 11
                global.get 1
                i32.eqz
                local.get 5
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  local.get 2
                  local.get 2
                  i32.const 1
                  call $fn_313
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
                if  ;; label = @7
                  local.get 1
                  i64.const 25769803776
                  i64.eq
                  local.tee 6
                  if  ;; label = @8
                    i64.const 25769803776
                    local.set 1
                    br 5 (;@3;)
                  end
                  local.get 2
                  i64.load offset=24
                  local.set 10
                end
                loop  ;; label = @7
                  local.get 6
                  local.get 2
                  i32.const 20
                  i32.add
                  global.get 1
                  select
                  local.set 6
                  global.get 1
                  i32.eqz
                  local.get 5
                  i32.const 3
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    local.get 2
                    local.get 2
                    local.get 6
                    i32.const 1
                    call $fn_315
                    i32.const 3
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 13
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    local.get 13
                    i64.store offset=40
                    local.get 13
                    i64.const -4294967296
                    i64.and
                    i64.const 25769803776
                    i64.eq
                    br_if 5 (;@3;)
                    local.get 2
                    i32.load offset=20
                    br_if 4 (;@4;)
                    local.get 3
                    i64.load
                    local.set 13
                    local.get 2
                    i32.const 40
                    i32.add
                    local.set 6
                  end
                  global.get 1
                  i32.eqz
                  local.get 5
                  i32.const 4
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 10
                    local.get 13
                    i32.const 1
                    local.get 6
                    call $fn_29
                    i32.const 4
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 13
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    i64.load offset=40
                    local.set 15
                  end
                  global.get 1
                  i32.eqz
                  local.get 5
                  i32.const 5
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 15
                    call $fn_20
                    i32.const 5
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  local.get 5
                  i32.const 6
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 13
                    call $fn_46
                    i32.const 6
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 6
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    i32.const 0
                    i32.lt_s
                    br_if 5 (;@3;)
                    local.get 6
                    i32.eqz
                    local.tee 6
                    br_if 1 (;@7;)
                  end
                end
                global.get 1
                i32.eqz
                br_if 1 (;@5;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i64.const 25769803776
                local.set 11
                local.get 3
                i64.load
                local.set 10
                local.get 2
                i64.load offset=32
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 7
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                local.get 10
                i32.const 0
                i32.const 0
                call $fn_29
                i32.const 7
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
                local.tee 10
                i64.const 25769803776
                i64.eq
                local.tee 3
                br_if 3 (;@3;)
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 8
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                i32.const 110
                local.get 1
                i32.const 0
                call $fn_25
                i32.const 8
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 14
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 14
                i64.const -4294967296
                i64.and
                local.tee 10
                i64.const 25769803776
                i64.eq
                local.tee 3
                br_if 3 (;@3;)
              end
              loop  ;; label = @6
                local.get 3
                local.get 2
                i32.const 20
                i32.add
                global.get 1
                select
                local.set 3
                global.get 1
                i32.eqz
                local.get 5
                i32.const 9
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  local.get 14
                  local.get 3
                  call $fn_58
                  i32.const 9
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
                  local.get 2
                  local.get 10
                  i64.store offset=40
                  i64.const 25769803776
                  local.set 11
                  local.get 10
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.eq
                  br_if 4 (;@3;)
                  local.get 2
                  i32.load offset=20
                  br_if 3 (;@4;)
                  local.get 2
                  local.get 10
                  i64.const 0
                  local.get 10
                  i64.const 32
                  i64.shr_u
                  i32.wrap_i64
                  i32.const 8
                  i32.sub
                  i32.const -17
                  i32.ge_u
                  select
                  local.get 10
                  local.get 10
                  i64.const 9223372036854775807
                  i64.and
                  i64.const 2251756864012288
                  i64.eq
                  local.tee 3
                  select
                  local.tee 11
                  i64.store offset=40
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
                  local.get 11
                  call $fn_154
                  i32.const 10
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 3
                end
                global.get 1
                i32.eqz
                local.get 5
                i32.const 11
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 11
                  call $fn_20
                  i32.const 11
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
                end
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 12
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                i32.const 0
                call $fn_69
                drop
                i32.const 12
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
              i64.const 4294967296
              local.set 11
              br 2 (;@3;)
            end
          end
          local.get 11
          i64.const 4294967297
          global.get 1
          select
          local.set 11
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i64.load offset=24
          local.set 10
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 13
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 10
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
        if  ;; label = @3
          local.get 2
          i64.load offset=32
          local.set 10
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 14
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 10
          call $fn_20
          i32.const 14
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 15
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 15
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 16
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 14
          call $fn_20
          i32.const 16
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
        local.get 11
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
    local.get 11
    i64.store offset=28 align=4
    local.get 4
    local.get 6
    i32.store offset=36
    local.get 4
    local.get 7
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
    local.get 8
    i32.store offset=68
    local.get 4
    local.get 9
    i32.store offset=72
    global.get 2
    global.get 2
    i32.load
    i32.const 76
    i32.add
    i32.store
    i64.const 0)
  ;; Function 914
  ;; Initial table slot: 200
  (func $fn_914 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64)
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
      local.set 11
      local.get 5
      i32.load offset=36
      local.set 7
      local.get 5
      i64.load offset=40 align=4
      local.set 12
      local.get 5
      i32.load offset=48
      local.set 9
      local.get 5
      i64.load offset=52 align=4
      local.set 13
      local.get 5
      i64.load offset=60 align=4
      local.set 14
      local.get 5
      i32.load offset=68
      local.set 10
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
        i32.const 32
        i32.sub
        local.tee 7
        global.set 0
        local.get 4
        i32.const 35
        i32.add
        local.set 6
        i64.const 25769803776
        local.set 11
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 6
        call $via_QTS_Eval_45
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 6
      end
      local.get 9
      local.get 6
      i32.eqz
      global.get 1
      select
      local.set 9
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 9
          br_if 1 (;@2;)
          local.get 3
          i64.load
          local.set 14
          i64.const 12884901888
          local.set 13
          local.get 2
          i32.const 2
          i32.ge_s
          local.tee 2
          if (result i64)  ;; label = @4
            local.get 3
            i64.load offset=8
          else
            local.get 13
          end
          local.set 13
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 14
          call $fn_80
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
          local.get 2
          br_if 1 (;@2;)
          local.get 6
          i32.const 4
          i32.add
          local.set 9
          local.get 6
          i32.load offset=8
          local.set 3
        end
        loop  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.get 9
            i32.eq
            if  ;; label = @5
              i64.const 12884901888
              local.set 11
              br 3 (;@2;)
            end
            local.get 3
            i32.const 4
            i32.sub
            i32.load8_u
            local.set 2
          end
          i32.const 0
          local.get 10
          local.get 2
          global.get 1
          select
          local.tee 10
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          global.get 1
          select
          if  ;; label = @4
            local.get 3
            i32.load offset=4
            local.set 3
          end
          local.get 10
          i32.eqz
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.const 8
              i32.sub
              local.tee 2
              i32.load
              i32.const 1
              i32.add
              local.set 6
              local.get 2
              local.get 6
              i32.store
              local.get 3
              i64.load offset=16
              local.tee 11
              i64.const -38654705664
              i64.ge_u
              local.tee 6
              if  ;; label = @6
                local.get 11
                i32.wrap_i64
                local.tee 6
                i32.load
                i32.const 1
                i32.add
                local.set 5
                local.get 6
                local.get 5
                i32.store
              end
              local.get 7
              local.get 11
              i64.store offset=8
              block  ;; label = @6
                local.get 4
                br_if 0 (;@6;)
                local.get 3
                i64.load offset=24
                local.tee 11
                i64.const -38654705664
                i64.lt_u
                local.tee 6
                br_if 0 (;@6;)
                local.get 11
                i32.wrap_i64
                local.tee 6
                i32.load
                i32.const 1
                i32.add
                local.set 5
                local.get 6
                local.get 5
                i32.store
              end
              local.get 7
              local.get 1
              i64.store offset=16
              local.get 7
              local.get 11
              i64.store
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 14
              local.get 13
              i32.const 3
              local.get 7
              call $fn_29
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 11
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 7
              i64.load
              local.set 12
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
              call $fn_20
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            local.get 6
            local.get 4
            i32.eqz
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
                local.get 7
                i64.load offset=8
                local.set 12
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 12
                call $fn_20
                i32.const 4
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
              local.get 0
              i32.load offset=16
              local.set 6
              local.get 3
              i32.load offset=4
              local.set 3
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 5
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 6
              local.get 2
              call $fn_501
              i32.const 5
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 11
              i64.const -4294967296
              i64.and
              local.tee 12
              i64.const 25769803776
              i64.eq
              local.tee 2
              br_if 3 (;@2;)
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 6
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 11
              call $fn_20
              i32.const 6
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
          end
          global.get 1
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const 32
        i32.add
        global.set 0
        local.get 11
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
    local.get 11
    i64.store offset=28 align=4
    local.get 5
    local.get 7
    i32.store offset=36
    local.get 5
    local.get 12
    i64.store offset=40 align=4
    local.get 5
    local.get 9
    i32.store offset=48
    local.get 5
    local.get 13
    i64.store offset=52 align=4
    local.get 5
    local.get 14
    i64.store offset=60 align=4
    local.get 5
    local.get 10
    i32.store offset=68
    global.get 2
    global.get 2
    i32.load
    i32.const 72
    i32.add
    i32.store
    i64.const 0)
  ;; Function 915
  ;; Initial table slot: 11
  (func $fn_915 (type 2) (param i32 i64 i32 i32) (result i64)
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
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 7
        i64.const 12884901888
        i64.eq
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
          i32.const 23298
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
      if  ;; label = @2
        local.get 0
        local.get 3
        i64.load
        local.tee 7
        call $fn_49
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
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 10993
          i32.const 0
          call $fn_23
          i32.const 1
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
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 61
        call $fn_87
        i32.const 2
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      local.get 6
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
      local.tee 6
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 5
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 32
          call $fn_64
          i32.const 3
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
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
        if  ;; label = @3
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
          local.get 2
          i32.const 2
          i32.store offset=8
          local.get 0
          i32.load offset=16
          local.tee 3
          i32.load offset=112
          local.tee 4
          local.get 2
          i32.store offset=4
          local.get 2
          local.get 3
          i32.const 112
          i32.add
          i32.store offset=4
          local.get 2
          local.get 4
          i32.store
          local.get 3
          local.get 2
          i32.store offset=112
          local.get 2
          local.get 2
          i32.const 12
          i32.add
          local.tee 3
          i32.store offset=16
          local.get 2
          local.get 3
          i32.store offset=12
          local.get 0
          local.get 0
          i32.load
          i32.const 1
          i32.add
          i32.store
          local.get 2
          local.get 0
          i32.store offset=20
          local.get 7
          i64.const -38654705664
          i64.ge_u
          if  ;; label = @4
            local.get 7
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
          local.get 7
          i64.store offset=24
          local.get 1
          i64.const -4294967296
          i64.ge_u
          if  ;; label = @4
            local.get 1
            i32.wrap_i64
            local.get 2
            i32.store offset=32
          end
        end
      end
      i64.const 25769803776
      local.get 1
      global.get 1
      i32.eqz
      local.get 6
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
  ;; Function 916
  ;; Initial table slot: 199
  (func $fn_916 (type 17) (param i32 i64 i32) (result i64)
    (local i32)
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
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
        i64.load offset=4 align=4
        local.set 1
        local.get 2
        i32.load offset=12
        local.set 2
      end
      local.get 2
      local.get 2
      i32.const 35
      i32.add
      global.get 1
      select
      local.set 2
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
        local.get 1
        local.get 2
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
        local.get 0
        i32.load offset=12
        local.tee 0
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 0
          i64.extend_i32_u
          return
        end
        local.get 0
        f64.convert_i32_u
        i64.reinterpret_f64
        local.tee 1
        i64.const 9218868437227405312
        i64.gt_u
        local.set 0
        i64.const -42949672960
        local.get 1
        i64.const 9221120279990763520
        i64.sub
        local.get 0
        select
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
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i64.const 0)
  ;; Function 917
  ;; Initial table slot: 198
  (func $fn_917 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32)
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
      i32.load offset=32
      local.set 8
      local.get 5
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      local.get 2
      local.get 4
      i32.const 35
      i32.add
      global.get 1
      select
      local.set 2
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
      local.get 9
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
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
        local.get 2
        i32.load offset=24
        i32.const 2
        i32.shl
        local.tee 3
        if  ;; label = @3
          local.get 2
          i32.load offset=16
          i32.const 0
          local.get 3
          memory.fill
        end
        local.get 2
        i32.load offset=8
        local.set 4
        local.get 2
        i32.const 4
        i32.add
        local.set 3
      end
      loop  ;; label = @2
        i64.const 12884901888
        local.get 1
        i32.const 0
        local.get 7
        local.get 6
        local.get 3
        local.get 4
        i32.eq
        global.get 1
        select
        local.tee 6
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
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            i32.const 8
            i32.sub
            local.set 6
            local.get 0
            i32.load offset=16
            local.set 8
            local.get 4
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
            local.get 8
            local.get 2
            local.get 6
            call $fn_504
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
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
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
    local.get 8
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i64.const 0)
  ;; Function 918
  ;; Initial table slot: 195
  (func $fn_918 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64)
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
      local.set 9
      local.get 5
      i32.load offset=32
      local.set 6
      local.get 5
      i32.load offset=36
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
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        local.get 4
        i32.const 1
        i32.shr_s
        local.set 7
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 7
        call $via_QTS_Eval_45
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.eqz
        local.set 6
        i64.const 25769803776
        local.set 9
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          br_if 1 (;@2;)
          local.get 4
          i32.const 1
          i32.and
          local.tee 4
          i32.eqz
          local.set 6
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            br_if 1 (;@3;)
            local.get 0
            local.get 3
            i64.load offset=8
            local.tee 1
            call $fn_49
            local.tee 6
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 10953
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
            local.set 9
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          i64.load
          local.tee 1
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          i32.const 8
          i32.sub
          i32.const -17
          i32.ge_u
          local.set 6
          local.get 2
          local.get 1
          i64.const 0
          local.get 6
          select
          local.get 1
          local.get 1
          i64.const 9223372036854775807
          i64.and
          i64.const 2251756864012288
          i64.eq
          select
          local.tee 9
          i64.store offset=8
          local.get 7
          i32.load
          i32.eqz
          local.set 6
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            br_if 1 (;@3;)
            local.get 9
            call $fn_268
            local.tee 6
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 3868
            i32.const 0
            call $fn_23
            i32.const 2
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
            local.set 9
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 7
          local.get 9
          call $fn_154
          i32.const 3
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 6
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            if  ;; label = @5
              local.get 6
              i64.load offset=32
              local.set 1
              br 2 (;@3;)
            end
            local.get 3
            i64.load offset=8
            local.set 1
          end
          block  ;; label = @4
            local.get 4
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 3
              local.get 2
              i32.const 8
              i32.add
              global.get 1
              select
              local.set 3
              global.get 1
              i32.eqz
              local.get 8
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                i64.const 12884901888
                i32.const 1
                local.get 3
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
                i64.const 25769803776
                local.set 9
                local.get 1
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                local.tee 3
                br_if 4 (;@2;)
                local.get 2
                i64.load offset=8
                local.set 9
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 7
                local.get 9
                call $fn_314
                i32.const 5
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 9
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i64.load offset=8
                local.set 9
                br 2 (;@4;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i64.const -38654705664
              i64.lt_u
              local.tee 3
              br_if 1 (;@4;)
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
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 7
            local.get 9
            call $fn_477
            i32.const 6
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 3
          end
          global.get 1
          i32.const 2
          i32.eq
          local.get 4
          local.get 3
          i32.eqz
          global.get 1
          select
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 8
            i32.const 7
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_20
              i32.const 7
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              i64.const 25769803776
              local.set 9
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.get 1
            i64.store offset=32
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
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
            local.set 3
            local.get 0
            local.get 3
            i32.store
          end
          local.get 1
          local.set 9
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 16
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
    local.get 9
    i64.store offset=24 align=4
    local.get 5
    local.get 6
    i32.store offset=32
    local.get 5
    local.get 7
    i32.store offset=36
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i64.const 0)
  ;; Function 919
  ;; Initial table slot: 197
  (func $fn_919 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i64)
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
      i64.load offset=4 align=4
      local.set 1
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 4
    end
    block (result i32)  ;; label = @1
      local.get 2
      local.get 4
      i32.const 35
      i32.add
      global.get 1
      select
      local.set 2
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
        local.get 2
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
        local.get 3
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        local.get 1
        call $fn_314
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
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i64.const 0)
  ;; Function 920
  ;; Initial table slot: 196
  (func $fn_920 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32)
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
      i64.load offset=4 align=4
      local.set 1
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 4
    end
    block (result i32)  ;; label = @1
      local.get 2
      local.get 4
      i32.const 35
      i32.add
      global.get 1
      select
      local.set 2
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
        local.get 2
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
        local.get 3
        i64.load
        local.tee 1
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.const 8
        i32.sub
        i32.const -17
        i32.ge_u
        local.set 3
        local.get 1
        i64.const 0
        local.get 3
        select
        local.get 1
        local.get 1
        i64.const 9223372036854775807
        i64.and
        i64.const 2251756864012288
        i64.eq
        select
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        local.get 1
        call $fn_154
        i32.const 1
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
        i32.ne
        i64.extend_i32_u
        i64.const 4294967296
        i64.or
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
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i64.const 0)
  ;; Function 921
  ;; Initial table slot: 192
  (func $fn_921 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 112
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
      local.set 10
      local.get 5
      i64.load offset=32 align=4
      local.set 11
      local.get 5
      i32.load offset=40
      local.set 7
      local.get 5
      i64.load offset=44 align=4
      local.set 12
      local.get 5
      i64.load offset=52 align=4
      local.set 13
      local.get 5
      i64.load offset=60 align=4
      local.set 14
      local.get 5
      i64.load offset=68 align=4
      local.set 15
      local.get 5
      i64.load offset=76 align=4
      local.set 17
      local.get 5
      i32.load offset=84
      local.set 8
      local.get 5
      i64.load offset=88 align=4
      local.set 16
      local.get 5
      i64.load offset=96 align=4
      local.set 18
      local.get 5
      i64.load offset=104 align=4
      local.set 19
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
        i32.const 48
        i32.sub
        local.tee 2
        global.set 0
        local.get 3
        i64.load offset=8
        local.set 19
        i64.const 25769803776
        local.set 17
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 19
        call $fn_80
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 8
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 8
          br_if 1 (;@2;)
          local.get 3
          i64.load
          local.set 1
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
          i32.const 0
          call $fn_198
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 13
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 13
          i64.const -4294967296
          i64.and
          local.tee 1
          i64.const 25769803776
          i64.eq
          local.tee 3
          br_if 1 (;@2;)
          i64.const 12884901888
          local.set 10
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 13
          i32.const 110
          local.get 13
          i32.const 0
          call $fn_25
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 16
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 16
          i64.const -4294967296
          i64.and
          local.tee 1
          i64.const 25769803776
          i64.eq
          local.set 3
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.const 1
              local.get 3
              select
              i32.eqz
              if  ;; label = @6
                i64.const 12884901888
                local.set 12
                i64.const 12884901888
                local.set 11
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 4
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 3
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    i64.const 12884901888
                    i32.const 0
                    i32.const 0
                    i32.const 0
                    call $fn_317
                    i32.const 3
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 11
                  end
                  global.get 1
                  i32.eqz
                  br_if 1 (;@6;)
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 4
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  i64.const 8589934592
                  call $fn_145
                  i32.const 4
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 11
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 11
                i64.const -4294967296
                i64.and
                local.tee 1
                i64.const 25769803776
                i64.eq
                local.tee 3
                if  ;; label = @7
                  i64.const 12884901888
                  local.set 12
                  br 2 (;@5;)
                end
              end
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  local.get 18
                  i64.const 9007199254740991
                  i64.eq
                  global.get 1
                  select
                  local.tee 3
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 5
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 7175
                      i32.const 0
                      call $fn_23
                      i32.const 5
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      i64.const 12884901888
                      local.set 10
                      i64.const 12884901888
                      local.set 12
                      br 2 (;@7;)
                    end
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
                  local.get 6
                  i32.const 6
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 13
                    local.get 16
                    local.get 3
                    call $fn_58
                    i32.const 6
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 12
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    local.get 12
                    i64.store offset=16
                    local.get 12
                    i64.const -4294967296
                    i64.and
                    local.tee 1
                    i64.const 25769803776
                    i64.eq
                    if  ;; label = @9
                      i32.const 0
                      local.set 7
                      i64.const 12884901888
                      local.set 10
                      br 4 (;@5;)
                    end
                    local.get 2
                    i32.load offset=12
                    if  ;; label = @9
                      local.get 11
                      local.set 17
                      br 6 (;@3;)
                    end
                    local.get 2
                    local.get 12
                    i64.store offset=32
                    local.get 2
                    local.get 18
                    local.tee 1
                    i64.const 2147483648
                    i64.ge_u
                    if (result i64)  ;; label = @9
                      i64.const -42949672960
                      local.get 1
                      f64.convert_i64_u
                      i64.reinterpret_f64
                      local.tee 1
                      i64.const 9221120279990763520
                      i64.sub
                      local.tee 14
                      local.get 1
                      i64.const 9218868437227405312
                      i64.gt_u
                      select
                    else
                      local.get 1
                    end
                    i64.store offset=40
                    local.get 2
                    i32.const 32
                    i32.add
                    local.set 3
                    local.get 0
                    i64.load offset=208
                    local.set 1
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 7
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 19
                    local.get 1
                    i32.const 2
                    local.get 3
                    call $fn_29
                    i32.const 7
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 10
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    local.get 10
                    i64.store offset=24
                    local.get 10
                    i64.const -4294967296
                    i64.and
                    local.tee 1
                    i64.const 25769803776
                    i64.eq
                    local.tee 3
                    br_if 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 4
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        i32.const 0
                        local.set 7
                        local.get 2
                        i32.const 24
                        i32.add
                        local.set 3
                      end
                      global.get 1
                      i32.eqz
                      local.get 6
                      i32.const 8
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 11
                        local.get 0
                        local.get 3
                        i32.const 0
                        call $fn_629
                        i32.const 8
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 1
                      end
                      global.get 1
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 9
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 10
                      call $fn_50
                      i32.const 9
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 7
                    end
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 10
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 10
                      call $fn_20
                      i32.const 10
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      i64.const 12884901888
                      local.set 10
                      local.get 7
                      i32.eqz
                      local.tee 3
                      br_if 2 (;@7;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 11
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 11
                      local.get 7
                      local.get 11
                      i32.const 0
                      call $fn_25
                      i32.const 11
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 1
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i64.const -4294967296
                    i64.and
                    local.tee 15
                    i64.const 12884901888
                    i64.ne
                    local.set 3
                  end
                  block  ;; label = @8
                    global.get 1
                    i32.const 1
                    local.get 3
                    select
                    i32.eqz
                    if  ;; label = @9
                      local.get 15
                      i64.const 25769803776
                      i64.eq
                      local.tee 3
                      br_if 5 (;@4;)
                      br 1 (;@8;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 12
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      call $fn_67
                      i32.const 12
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 1
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i64.const 25769803776
                      i64.eq
                      local.tee 3
                      if  ;; label = @10
                        i64.const 25769803776
                        local.set 1
                        br 6 (;@4;)
                      end
                    end
                    local.get 4
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 2
                        local.get 1
                        i64.store offset=40
                        local.get 2
                        local.get 10
                        i64.store offset=32
                        local.get 2
                        i32.const 32
                        i32.add
                        local.set 3
                      end
                      global.get 1
                      i32.eqz
                      local.get 6
                      i32.const 13
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 11
                        local.get 0
                        local.get 3
                        i32.const 0
                        call $fn_478
                        i32.const 13
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 15
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 15
                        i64.const -4294967296
                        i64.and
                        local.tee 14
                        i64.const 25769803776
                        i64.eq
                        local.tee 3
                        br_if 6 (;@4;)
                      end
                      global.get 1
                      i32.eqz
                      local.get 6
                      i32.const 14
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 15
                        call $fn_20
                        i32.const 14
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
                    if  ;; label = @9
                      local.get 1
                      i64.const -38654705664
                      i64.ge_u
                      local.tee 3
                      if  ;; label = @10
                        local.get 1
                        i32.wrap_i64
                        local.tee 3
                        i32.load
                        i32.const 1
                        i32.add
                        local.set 8
                        local.get 3
                        local.get 8
                        i32.store
                      end
                    end
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 15
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 11
                      local.get 7
                      local.get 1
                      i32.const 7
                      call $fn_31
                      i32.const 15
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
                      i32.lt_s
                      local.tee 3
                      br_if 5 (;@4;)
                    end
                  end
                  local.get 3
                  local.get 2
                  i32.const 16
                  i32.add
                  global.get 1
                  select
                  local.set 3
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 16
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    i32.const 1
                    local.get 3
                    i32.const 0
                    call $via_QTS_Dump_495
                    i32.const 16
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
                    local.tee 14
                    i64.const 25769803776
                    i64.eq
                    local.tee 3
                    br_if 4 (;@4;)
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 17
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    call $fn_20
                    i32.const 17
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 18
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 10
                    call $fn_20
                    i32.const 18
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 19
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 7
                    call $fn_26
                    i32.const 19
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 20
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 12
                    call $fn_20
                    i32.const 20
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
                    i64.const 12884901888
                    i64.store offset=16
                    local.get 2
                    i64.const 12884901888
                    i64.store offset=24
                    local.get 18
                    i64.const 1
                    i64.add
                    local.set 18
                    br 2 (;@6;)
                  end
                end
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 21
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 13
                i32.const 1
                call $fn_69
                drop
                i32.const 21
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              local.get 7
              i32.const 0
              global.get 1
              select
              local.set 7
            end
            local.get 1
            i64.const 12884901888
            global.get 1
            select
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 22
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 7
            call $fn_26
            i32.const 22
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 23
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_20
            i32.const 23
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 24
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 10
            call $fn_20
            i32.const 24
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 25
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 12
            call $fn_20
            i32.const 25
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 26
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 11
            call $fn_20
            i32.const 26
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 27
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 13
          call $fn_20
          i32.const 27
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 28
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 16
          call $fn_20
          i32.const 28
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
        local.get 17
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
    local.get 10
    i64.store offset=24 align=4
    local.get 5
    local.get 11
    i64.store offset=32 align=4
    local.get 5
    local.get 7
    i32.store offset=40
    local.get 5
    local.get 12
    i64.store offset=44 align=4
    local.get 5
    local.get 13
    i64.store offset=52 align=4
    local.get 5
    local.get 14
    i64.store offset=60 align=4
    local.get 5
    local.get 15
    i64.store offset=68 align=4
    local.get 5
    local.get 17
    i64.store offset=76 align=4
    local.get 5
    local.get 8
    i32.store offset=84
    local.get 5
    local.get 16
    i64.store offset=88 align=4
    local.get 5
    local.get 18
    i64.store offset=96 align=4
    local.get 5
    local.get 19
    i64.store offset=104 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 112
    i32.add
    i32.store
    i64.const 0)
  ;; Function 922
  ;; Initial table slot: 404
  (func $fn_922 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64)
    i64.const 4294967296
    local.set 1
    local.get 3
    i64.load
    local.tee 4
    i64.const -4294967296
    i64.ge_u
    if (result i64)  ;; label = @1
      local.get 4
      i32.wrap_i64
      i32.load16_u offset=6
      i32.const 21
      i32.sub
      i32.const 65535
      i32.and
      i32.const 13
      i32.lt_u
      i64.extend_i32_u
      i64.const 4294967296
      i64.or
    else
      i64.const 4294967296
    end)
  ;; Function 923
  ;; Initial table slot: 411
  (func $fn_923 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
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
      i64.load offset=52 align=4
      local.set 13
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
        local.tee 7
        i32.const 16
        i32.sub
        local.tee 10
        global.set 0
        i64.const 25769803776
        local.set 13
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 19
        call $via_QTS_Eval_45
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 6
      end
      local.get 7
      local.get 6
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
          local.get 6
          i32.load8_u offset=9
          local.set 7
        end
        local.get 7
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
            i32.const 9940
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
        local.get 2
        local.get 2
        i32.const 0
        i32.gt_s
        global.get 1
        select
        local.set 2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            block  ;; label = @5
              local.get 2
              if  ;; label = @6
                local.get 3
                i64.load
                local.tee 12
                i64.const -4294967296
                i64.and
                i64.const 12884901888
                i64.ne
                local.tee 2
                br_if 1 (;@5;)
              end
              local.get 10
              local.get 6
              i64.load32_s
              local.tee 12
              i64.store offset=8
              br 2 (;@3;)
            end
            local.get 10
            i32.const 8
            i32.add
            local.set 2
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 2
            local.get 12
            call $via_QTS_bjson_decode_173
            i32.const 2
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
          local.get 6
          i32.load8_u offset=8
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
          local.get 8
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            call $fn_132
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
        block (result i32)  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            if  ;; label = @5
              local.get 10
              i64.load offset=8
              local.set 12
              i32.const 0
              br 2 (;@3;)
            end
            local.get 10
            i64.load offset=8
            local.set 12
            i32.const 0
            local.get 6
            i32.load offset=4
            local.tee 3
            i32.const 0
            i32.lt_s
            local.tee 4
            br_if 1 (;@3;)
            drop
            local.get 10
            local.get 3
            i64.extend_i32_u
            local.tee 14
            i64.store
            local.get 12
            local.get 14
            i64.gt_u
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
            local.get 8
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 12916
              i32.const 0
              call $fn_23
              i32.const 4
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
          if (result i32)  ;; label = @4
            local.get 2
          else
            local.get 10
            i32.const 0
            local.get 6
            i32.load offset=28
            i32.const 44
            i32.eq
            select
          end
        end
        local.set 2
        local.get 3
        local.get 12
        i64.eqz
        global.get 1
        select
        local.tee 3
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 3
          local.get 1
          i64.const -4294967296
          i64.lt_u
          global.get 1
          select
          local.set 3
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              br_if 1 (;@4;)
              local.get 1
              i32.wrap_i64
              local.tee 3
              i32.load16_u offset=6
              i32.const 19
              i32.ne
              local.tee 4
              br_if 1 (;@4;)
              local.get 3
              i32.load offset=32
              local.tee 3
              i32.eqz
              local.tee 4
              br_if 1 (;@4;)
              local.get 3
              i32.load8_u offset=8
              local.tee 4
              br_if 1 (;@4;)
              local.get 3
              i32.load offset=28
              local.set 4
            end
            local.get 4
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.load offset=12
                local.set 9
                local.get 0
                i32.load offset=16
                local.set 7
                local.get 3
                i32.load offset=24
                local.set 6
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 7
                local.get 6
                local.get 9
                local.get 4
                call_indirect (type 6)
                i32.const 5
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
              i32.store8 offset=8
              local.get 3
              i32.const 0
              i32.store
              local.get 3
              i32.const 0
              i32.store offset=12
              local.get 3
              call $fn_479
            end
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i64.const 12884901888
            i64.const 0
            local.get 2
            i32.const 19
            call $via_QTS_bjson_decode_388
            i32.const 6
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 13
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          i32.load offset=12
          local.set 7
          local.get 12
          local.get 6
          i32.load
          local.tee 9
          i64.extend_i32_s
          local.tee 1
          i64.eq
          local.set 4
          local.get 6
          i32.load offset=28
          local.set 3
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            if  ;; label = @5
              local.get 7
              local.set 4
              br 2 (;@3;)
            end
            local.get 12
            i64.const 2147483648
            i64.ge_u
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
            local.get 8
            i32.const 7
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 12916
              i32.const 0
              call $fn_51
              i32.const 7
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
            local.get 12
            i32.wrap_i64
            local.set 11
            local.get 3
            i32.const 44
            i32.ne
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
            local.get 8
            i32.const 8
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 11
              call $fn_64
              i32.const 8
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
              i32.eqz
              br_if 3 (;@2;)
              local.get 9
              local.get 11
              local.get 9
              local.get 11
              i32.lt_s
              select
              local.tee 3
              if  ;; label = @6
                local.get 4
                local.get 7
                local.get 3
                memory.copy
              end
              local.get 6
              i32.load offset=24
              local.set 9
              local.get 6
              i32.load offset=28
              local.set 11
              local.get 0
              i32.load offset=16
              local.set 3
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 9
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 3
              local.get 9
              local.get 7
              local.get 11
              call_indirect (type 6)
              i32.const 9
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              i32.const 44
              local.set 3
              br 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 10
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 7
            local.get 11
            call $fn_181
            i32.const 10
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
            i32.eqz
            br_if 2 (;@2;)
            i32.const 44
            local.set 3
            local.get 1
            local.get 12
            i64.ge_u
            br_if 1 (;@3;)
            local.get 11
            local.get 9
            i32.sub
            local.tee 7
            i32.eqz
            br_if 1 (;@3;)
            local.get 4
            local.get 9
            i32.add
            i32.const 0
            local.get 7
            memory.fill
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          i32.const 1
          i32.store8 offset=8
          local.get 6
          i32.const 0
          i32.store
          local.get 6
          i32.const 0
          i32.store offset=12
          local.get 6
          call $fn_479
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 11
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i64.const 12884901888
          local.get 12
          local.get 2
          i32.const 19
          local.get 4
          local.get 3
          i32.const 0
          call $fn_299
          i32.const 11
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 13
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 10
        i32.const 16
        i32.add
        global.set 0
        local.get 13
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
    local.get 5
    local.get 13
    i64.store offset=52 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i64.const 0)
  ;; Function 924
  ;; Initial table slot: 408
  (func $fn_924 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i32 i32 i32)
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
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=12
      local.set 3
      local.get 2
      i32.load offset=16
      local.set 4
      local.get 2
      i32.load offset=20
      local.set 5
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
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 19
        call $via_QTS_Eval_45
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 3
      end
      i64.const 25769803776
      local.get 4
      local.get 3
      global.get 1
      select
      local.tee 4
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if (result i64)  ;; label = @2
        global.get 1
        if (result i32)  ;; label = @3
          local.get 5
        else
          local.get 3
          i32.load8_u offset=9
        end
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
            i32.const 9903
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
        if (result i64)  ;; label = @3
          local.get 1
        else
          local.get 3
          i32.load8_u offset=8
          i32.const 0
          i32.ne
          i64.extend_i32_u
          i64.const 4294967296
          i64.or
        end
      else
        local.get 1
      end
      global.get 1
      i32.eqz
      local.get 4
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
    local.get 3
    i32.store offset=12
    local.get 2
    local.get 4
    i32.store offset=16
    local.get 2
    local.get 5
    i32.store offset=20
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i64.const 0)
  ;; Function 925
  ;; Initial table slot: 410
  (func $fn_925 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64 i64 i64 i64)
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
      local.set 9
      local.get 5
      i64.load offset=32 align=4
      local.set 10
      local.get 5
      i64.load offset=40 align=4
      local.set 11
      local.get 5
      i32.load offset=48
      local.set 7
      local.get 5
      i64.load offset=52 align=4
      local.set 12
      local.get 5
      i32.load offset=60
      local.set 8
      local.get 5
      i64.load offset=64 align=4
      local.set 13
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
        local.tee 2
        i32.const 32
        i32.sub
        local.tee 7
        global.set 0
        i64.const 25769803776
        local.set 9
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
        call $via_QTS_Eval_45
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 8
      end
      local.get 2
      local.get 8
      i32.eqz
      global.get 1
      select
      local.set 2
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          br_if 1 (;@2;)
          local.get 8
          i32.load8_u offset=8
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
            call $fn_132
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
          local.get 3
          i64.load
          local.set 11
          local.get 8
          i64.load32_s
          local.set 10
          local.get 7
          i32.const 24
          i32.add
          local.set 2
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
          local.get 11
          i64.const 0
          local.get 10
          local.get 10
          call $fn_102
          i32.const 2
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
          local.get 2
          br_if 1 (;@2;)
          local.get 7
          local.get 10
          i64.store offset=16
          local.get 3
          i64.load offset=8
          local.tee 11
          i64.const -4294967296
          i64.and
          local.tee 12
          i64.const 12884901888
          i64.ne
          local.set 2
        end
        local.get 2
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 2
          local.get 7
          i32.const 16
          i32.add
          global.get 1
          select
          local.set 2
          global.get 1
          i32.eqz
          local.get 6
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 2
            local.get 11
            i64.const 0
            local.get 10
            local.get 10
            call $fn_102
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          global.get 1
          if (result i64)  ;; label = @4
            local.get 10
          else
            local.get 2
            br_if 2 (;@2;)
            local.get 7
            i64.load offset=16
          end
          local.set 10
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 7
          i64.load offset=24
          local.set 13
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
          i64.const 12884901888
          call $via_QTS_Eval_276
          i32.const 4
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 11
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 11
          i64.const -4294967296
          i64.and
          local.tee 9
          i64.const 25769803776
          i64.eq
          if  ;; label = @4
            local.get 11
            local.set 9
            br 2 (;@2;)
          end
          local.get 10
          local.get 13
          i64.sub
          local.tee 10
          i64.const 0
          i64.gt_s
          local.set 2
          local.get 10
          i64.const 0
          local.get 2
          select
          local.set 12
          local.get 9
          i64.const 12884901888
          i64.eq
          local.set 2
        end
        block  ;; label = @3
          local.get 2
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 6
            i32.const 5
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i64.const 12884901888
              local.get 12
              i32.const 0
              local.get 4
              call $via_QTS_bjson_decode_388
              i32.const 5
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 9
            end
            global.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 7
            local.get 10
            i64.const 2147483647
            i64.le_s
            if (result i64)  ;; label = @5
              local.get 12
              i64.const 4294967295
              i64.and
            else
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
            end
            local.tee 9
            i64.store offset=8
            local.get 7
            i32.const 8
            i32.add
            local.set 2
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 11
            i32.const 1
            local.get 2
            call $fn_176
            i32.const 6
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 9
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 7
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 11
            call $fn_20
            i32.const 7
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
            i64.load offset=8
            local.set 11
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 8
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 11
            call $fn_20
            i32.const 8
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
          local.get 9
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          local.tee 2
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 9
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 9
          local.get 4
          call $via_QTS_Eval_45
          i32.const 9
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 2
        end
        block  ;; label = @3
          global.get 1
          i32.const 1
          local.get 3
          local.get 2
          i32.eqz
          global.get 1
          select
          local.tee 3
          select
          i32.eqz
          br_if 0 (;@3;)
          global.get 1
          i32.eqz
          local.get 6
          i32.const 10
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 9
            local.get 1
            call $fn_70
            i32.const 10
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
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
            local.get 6
            i32.const 11
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 9976
              i32.const 0
              call $fn_23
              i32.const 11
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
            local.get 2
            i32.load8_u offset=8
            local.set 3
          end
          block  ;; label = @4
            global.get 1
            if (result i32)  ;; label = @5
              local.get 3
            else
              local.get 3
              br_if 1 (;@4;)
              local.get 12
              local.get 2
              i64.load32_s
              i64.gt_s
            end
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              local.get 6
              i32.const 12
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 12280
                i32.const 0
                call $fn_23
                i32.const 12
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
              local.get 8
              i32.load8_u offset=8
              br_if 1 (;@4;)
              local.get 8
              i64.load32_s
              local.get 12
              local.get 13
              i64.add
              i64.lt_s
              br_if 1 (;@4;)
              local.get 12
              i32.wrap_i64
              local.tee 0
              i32.eqz
              br_if 3 (;@2;)
              local.get 2
              i32.load offset=12
              local.get 8
              i32.load offset=12
              local.get 13
              i32.wrap_i64
              i32.add
              local.get 0
              memory.copy
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 13
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            call $fn_132
            i32.const 13
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 14
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 9
          call $fn_20
          i32.const 14
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 9
        i64.const 25769803776
        global.get 1
        select
        local.set 9
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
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
    local.get 9
    i64.store offset=24 align=4
    local.get 5
    local.get 10
    i64.store offset=32 align=4
    local.get 5
    local.get 11
    i64.store offset=40 align=4
    local.get 5
    local.get 7
    i32.store offset=48
    local.get 5
    local.get 12
    i64.store offset=52 align=4
    local.get 5
    local.get 8
    i32.store offset=60
    local.get 5
    local.get 13
    i64.store offset=64 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 72
    i32.add
    i32.store
    i64.const 0)
  ;; Function 926
  ;; Initial table slot: 409
  (func $fn_926 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64)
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
      local.set 9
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        local.tee 2
        i32.const 16
        i32.sub
        local.tee 7
        global.set 0
        i64.const 25769803776
        local.set 9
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
        call $via_QTS_Eval_45
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 2
      end
      local.get 4
      local.get 2
      i32.eqz
      global.get 1
      select
      local.set 4
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          br_if 1 (;@2;)
          local.get 3
          i64.load
          local.tee 1
          i64.const -38654705664
          i64.ge_u
          if  ;; label = @4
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
          local.get 7
          i32.const 8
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
          local.get 1
          call $fn_480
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
          local.get 3
          br_if 1 (;@2;)
          local.get 2
          i32.load8_u offset=8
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
          local.get 2
          i32.load offset=4
          local.tee 3
          i32.const 0
          i32.lt_s
          local.set 4
        end
        local.get 4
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
            i32.const 15523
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
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.load offset=28
          i32.const 44
          i32.ne
          local.set 4
        end
        local.get 4
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 6
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 15514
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
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 7
          i64.load offset=8
          local.tee 1
          local.get 3
          i64.extend_i32_u
          i64.gt_u
          local.set 3
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            br_if 1 (;@3;)
            local.get 2
            i32.load8_u offset=9
            local.set 3
          end
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              if  ;; label = @6
                local.get 2
                i64.load32_s
                local.get 1
                i64.gt_s
                br_if 3 (;@3;)
                local.get 2
                local.get 1
                i64.store32
                br 2 (;@4;)
              end
              local.get 0
              local.set 3
              i32.const 1
              local.get 1
              i32.wrap_i64
              local.tee 0
              local.get 1
              i64.const 1
              i64.le_u
              select
              local.set 8
              local.get 2
              i32.load offset=12
              local.set 4
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 5
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 3
              local.get 4
              local.get 8
              call $fn_181
              i32.const 5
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
              i32.eqz
              br_if 3 (;@2;)
              block  ;; label = @6
                local.get 2
                i32.load
                local.tee 4
                i64.extend_i32_s
                local.tee 9
                local.get 1
                i64.ge_s
                br_if 0 (;@6;)
                local.get 0
                local.get 4
                i32.sub
                local.tee 8
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                local.get 4
                i32.add
                i32.const 0
                local.get 8
                memory.fill
              end
              local.get 2
              local.get 3
              i32.store offset=12
              local.get 2
              local.get 0
              i32.store
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            call $fn_479
            i64.const 12884901888
            local.set 9
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 6
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 12916
          i32.const 0
          call $fn_51
          i32.const 6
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
    local.get 9
    i64.store offset=24 align=4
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
  ;; Function 927
  ;; Initial table slot: 407
  (func $fn_927 (type 17) (param i32 i64 i32) (result i64)
    (local i32)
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
      i64.load offset=4 align=4
      local.set 1
      local.get 2
      i32.load offset=12
      local.set 2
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
        local.get 1
        local.get 2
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
        local.get 0
        i32.load offset=4
        i32.const 0
        i32.ge_s
        i64.extend_i32_u
        i64.const 4294967296
        i64.or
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
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i64.const 0)
  ;; Function 928
  ;; Initial table slot: 10
  (func $fn_928 (type 2) (param i32 i64 i32 i32) (result i64)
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
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 7
        i64.const 12884901888
        i64.eq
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
          i32.const 23298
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
      if  ;; label = @2
        local.get 3
        i64.load
        local.tee 7
        call $fn_268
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
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 6440
          i32.const 0
          call $fn_23
          i32.const 1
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
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 60
        call $fn_87
        i32.const 2
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      local.get 6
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
      local.tee 6
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 5
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 24
          call $fn_64
          i32.const 3
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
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
        if  ;; label = @3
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
          local.get 7
          call $fn_385
          local.set 7
          local.get 2
          i32.const 1
          i32.store offset=8
          local.get 2
          local.get 7
          i64.store offset=16
          local.get 0
          i32.load offset=16
          local.tee 0
          i32.load offset=112
          local.tee 3
          local.get 2
          i32.store offset=4
          local.get 2
          local.get 0
          i32.const 112
          i32.add
          i32.store offset=4
          local.get 2
          local.get 3
          i32.store
          local.get 0
          local.get 2
          i32.store offset=112
          local.get 1
          i64.const -4294967296
          i64.ge_u
          if  ;; label = @4
            local.get 1
            i32.wrap_i64
            local.get 2
            i32.store offset=32
          end
        end
      end
      i64.const 25769803776
      local.get 1
      global.get 1
      i32.eqz
      local.get 6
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
  ;; Function 929
  ;; Initial table slot: 406
  (func $fn_929 (type 17) (param i32 i64 i32) (result i64)
    (local i32)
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
      i64.load offset=4 align=4
      local.set 1
      local.get 2
      i32.load offset=12
      local.set 2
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
        local.get 1
        local.get 2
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
        local.get 0
        i32.load offset=4
        local.tee 2
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 2
          i64.extend_i32_u
          return
        end
        local.get 0
        i32.load
        local.tee 0
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 0
          i64.extend_i32_u
          return
        end
        local.get 0
        f64.convert_i32_u
        i64.reinterpret_f64
        local.tee 1
        i64.const 9218868437227405312
        i64.gt_u
        local.set 0
        i64.const -42949672960
        local.get 1
        i64.const 9221120279990763520
        i64.sub
        local.get 0
        select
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
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i64.const 0)
  ;; Function 930
  ;; Initial table slot: 405
  (func $fn_930 (type 17) (param i32 i64 i32) (result i64)
    (local i32)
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
      i64.load offset=4 align=4
      local.set 1
      local.get 2
      i32.load offset=12
      local.set 2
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
        local.get 1
        local.get 2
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
        local.get 0
        i32.load
        local.tee 0
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 0
          i64.extend_i32_u
          return
        end
        local.get 0
        f64.convert_i32_u
        i64.reinterpret_f64
        local.tee 1
        i64.const 9218868437227405312
        i64.gt_u
        local.set 0
        i64.const -42949672960
        local.get 1
        i64.const 9221120279990763520
        i64.sub
        local.get 0
        select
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
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i64.const 0)
  ;; Function 931
  ;; Initial table slot: 413
  (func $fn_931 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64)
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
      i64.load offset=24 align=4
      local.set 9
      local.get 4
      i32.load offset=32
      local.set 6
      local.get 4
      i32.load offset=36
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
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 7
        global.set 0
        local.get 7
        local.get 2
        i64.extend_i32_u
        local.tee 9
        i64.store offset=8
        local.get 7
        i32.const 8
        i32.add
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 1
        local.get 5
        call $fn_492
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
        local.set 5
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          br_if 1 (;@2;)
          local.get 2
          i32.const 0
          local.get 2
          i32.const 0
          i32.gt_s
          local.tee 5
          select
          local.set 2
        end
        loop  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 6
            i32.eq
            br_if 2 (;@2;)
            local.get 6
            i32.const 3
            i32.shl
            local.get 3
            i32.add
            i64.load
            local.tee 9
            i64.const -38654705664
            i64.ge_u
            local.tee 5
            if  ;; label = @5
              local.get 9
              i32.wrap_i64
              local.tee 5
              i32.load
              i32.const 1
              i32.add
              local.set 4
              local.get 5
              local.get 4
              i32.store
            end
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 6
            local.get 9
            call $via_QTS_bjson_decode_274
            i32.const 1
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
            local.get 6
            i32.const 1
            i32.add
            local.set 6
            local.get 5
            i32.const 0
            i32.ge_s
            local.tee 5
            br_if 1 (;@3;)
          end
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 2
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
        local.get 7
        i32.const 16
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
    local.get 9
    i64.store offset=24 align=4
    local.get 4
    local.get 6
    i32.store offset=32
    local.get 4
    local.get 7
    i32.store offset=36
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i64.const 0)
  ;; Function 932
  ;; Initial table slot: 412
  (func $fn_932 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 92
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
      local.set 9
      local.get 4
      i64.load offset=28 align=4
      local.set 10
      local.get 4
      i32.load offset=36
      local.set 6
      local.get 4
      i64.load offset=40 align=4
      local.set 11
      local.get 4
      i64.load offset=48 align=4
      local.set 12
      local.get 4
      i64.load offset=56 align=4
      local.set 14
      local.get 4
      i64.load offset=64 align=4
      local.set 15
      local.get 4
      i32.load offset=72
      local.set 7
      local.get 4
      i64.load offset=76 align=4
      local.set 16
      local.get 4
      i64.load offset=84 align=4
      local.set 17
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
        i32.const 32
        i32.sub
        local.tee 6
        global.set 0
        local.get 2
        i32.const 2
        i32.lt_s
        local.set 8
        local.get 3
        i64.load
        local.set 11
        i32.const 1
        local.set 7
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 17
          block (result i64)  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 8
              if  ;; label = @6
                i64.const 12884901888
                local.set 16
                i64.const 12884901888
                br 2 (;@4;)
              end
              i64.const 12884901888
              local.get 3
              i64.load offset=8
              local.tee 16
              i64.const -4294967296
              i64.and
              i64.const 12884901888
              i64.eq
              br_if 1 (;@4;)
              drop
              i64.const 12884901888
              local.set 15
              i64.const 12884901888
              local.set 12
              i64.const 12884901888
              local.set 9
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 16
              call $fn_80
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 7
            end
            global.get 1
            if (result i64)  ;; label = @5
              local.get 9
            else
              local.get 7
              br_if 2 (;@3;)
              i32.const 0
              local.set 7
              i64.const 12884901888
              local.get 2
              i32.const 2
              i32.eq
              local.tee 2
              br_if 1 (;@4;)
              drop
              local.get 3
              i64.load offset=16
            end
          end
          local.tee 9
          global.get 1
          select
          local.set 17
          global.get 1
          i32.eqz
          local.get 5
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 11
            i32.const 226
            local.get 11
            i32.const 0
            call $fn_25
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 15
          end
          block (result i64)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block (result i64)  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 15
                    i64.const -4294967296
                    i64.and
                    local.tee 10
                    i64.const 8589934592
                    i64.eq
                    local.get 10
                    i64.const 12884901888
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
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 10
                      i64.const 25769803776
                      i64.eq
                      br_if 4 (;@5;)
                      local.get 0
                      local.get 15
                      call $fn_49
                      i32.eqz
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
                      local.get 5
                      i32.const 2
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        i32.const 15695
                        i32.const 0
                        call $fn_23
                        i32.const 2
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      br_if 4 (;@5;)
                    end
                    local.get 2
                    local.get 6
                    i32.const 16
                    i32.add
                    global.get 1
                    select
                    local.set 2
                    global.get 1
                    i32.eqz
                    local.get 5
                    i32.const 3
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 2
                      local.get 11
                      local.get 15
                      call $via_QTS_bjson_decode_661
                      i32.const 3
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 10
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      i64.const 25769803776
                      local.get 10
                      i64.const 25769803776
                      i64.eq
                      local.tee 2
                      br_if 5 (;@4;)
                      drop
                      local.get 6
                      i64.load32_u offset=16
                      br 2 (;@7;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 5
                  i32.const 4
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 11
                    call $fn_39
                    i32.const 4
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 10
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 10
                    i64.const -4294967296
                    i64.and
                    local.tee 9
                    i64.const 25769803776
                    i64.eq
                    br_if 2 (;@6;)
                    local.get 6
                    i32.const 8
                    i32.add
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  local.get 5
                  i32.const 5
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 2
                    local.get 10
                    call $fn_57
                    i32.const 5
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 2
                  end
                  global.get 1
                  if (result i64)  ;; label = @8
                    local.get 9
                  else
                    local.get 2
                    i32.const 0
                    i32.lt_s
                    local.tee 2
                    br_if 2 (;@6;)
                    local.get 6
                    i64.load offset=8
                  end
                end
                local.set 9
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  local.get 9
                  i64.const 2147483648
                  i64.add
                  i64.const 4294967295
                  i64.le_u
                  if (result i64)  ;; label = @8
                    local.get 9
                    i64.const 4294967295
                    i64.and
                  else
                    i64.const -42949672960
                    local.get 9
                    f64.convert_i64_s
                    i64.reinterpret_f64
                    local.tee 11
                    i64.const 9221120279990763520
                    i64.sub
                    local.get 11
                    i64.const 9223372036854775807
                    i64.and
                    local.tee 11
                    i64.const 9218868437227405312
                    i64.gt_u
                    select
                  end
                  local.tee 14
                  i64.store offset=16
                  local.get 6
                  i32.const 16
                  i32.add
                  local.set 2
                end
                global.get 1
                i32.eqz
                local.get 5
                i32.const 6
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  i32.const 1
                  local.get 2
                  call $fn_492
                  i32.const 6
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 12
                end
                global.get 1
                i32.eqz
                local.get 5
                i32.const 7
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 14
                  call $fn_20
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
                  local.get 12
                  i64.const -4294967296
                  i64.and
                  local.tee 1
                  i64.const 25769803776
                  i64.eq
                  local.set 2
                end
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    br_if 1 (;@7;)
                    i64.const 0
                    local.set 14
                    local.get 9
                    i64.const 0
                    local.get 9
                    i64.const 0
                    i64.gt_s
                    local.tee 2
                    select
                    local.set 11
                  end
                  loop  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 11
                      local.get 14
                      i64.eq
                      local.tee 2
                      if  ;; label = @10
                        local.get 10
                        local.set 9
                        br 8 (;@2;)
                      end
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
                      local.get 14
                      call $via_QTS_Dump_115
                      i32.const 8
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
                      local.tee 1
                      i64.const 25769803776
                      i64.eq
                      local.tee 2
                      br_if 2 (;@7;)
                    end
                    block  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 7
                        if  ;; label = @11
                          local.get 9
                          local.set 1
                          br 2 (;@9;)
                        end
                        local.get 6
                        local.get 9
                        i64.store offset=16
                        local.get 6
                        local.get 14
                        i64.const 4294967295
                        i64.and
                        local.tee 1
                        i64.store offset=24
                        local.get 6
                        i32.const 16
                        i32.add
                        local.set 2
                      end
                      global.get 1
                      i32.eqz
                      local.get 5
                      i32.const 9
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 16
                        local.get 17
                        i32.const 2
                        local.get 2
                        call $fn_29
                        i32.const 9
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 1
                      end
                      global.get 1
                      i32.eqz
                      local.get 5
                      i32.const 10
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 9
                        call $fn_20
                        i32.const 10
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 1
                        i64.const -4294967296
                        i64.and
                        local.tee 9
                        i64.const 25769803776
                        i64.eq
                        local.tee 2
                        br_if 3 (;@7;)
                      end
                    end
                    global.get 1
                    i32.eqz
                    local.get 5
                    i32.const 11
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 12
                      local.get 14
                      local.get 1
                      call $via_QTS_Dump_155
                      i32.const 11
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
                      local.get 14
                      i64.const 1
                      i64.add
                      local.set 14
                      local.get 2
                      i32.const 0
                      i32.ge_s
                      local.tee 2
                      br_if 1 (;@8;)
                    end
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 10
                  local.set 9
                  br 4 (;@3;)
                end
              end
              local.get 10
              global.get 1
              i32.eqz
              br_if 1 (;@4;)
              drop
            end
            local.get 9
            i64.const 12884901888
            global.get 1
            select
          end
          local.set 9
          local.get 12
          i64.const 12884901888
          global.get 1
          select
          local.set 12
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 12
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 12
          call $fn_20
          i32.const 12
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 12
        i64.const 25769803776
        global.get 1
        select
        local.set 12
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 13
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 9
        call $fn_20
        i32.const 13
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 14
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 15
        call $fn_20
        i32.const 14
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
        i32.const 32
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
    local.get 9
    i64.store offset=20 align=4
    local.get 4
    local.get 10
    i64.store offset=28 align=4
    local.get 4
    local.get 6
    i32.store offset=36
    local.get 4
    local.get 11
    i64.store offset=40 align=4
    local.get 4
    local.get 12
    i64.store offset=48 align=4
    local.get 4
    local.get 14
    i64.store offset=56 align=4
    local.get 4
    local.get 15
    i64.store offset=64 align=4
    local.get 4
    local.get 7
    i32.store offset=72
    local.get 4
    local.get 16
    i64.store offset=76 align=4
    local.get 4
    local.get 17
    i64.store offset=84 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 92
    i32.add
    i32.store
    i64.const 0)
  ;; Function 933
  ;; Initial table slot: 452
  (func $fn_933 (type 13) (param i32 i32) (result i64)
    (local i64)
    i64.const -42949672960
    local.get 1
    i64.load
    local.tee 2
    i64.const 9221120279990763520
    i64.sub
    local.get 2
    i64.const 9223372036854775807
    i64.and
    i64.const 9218868437227405312
    i64.gt_u
    select)
  ;; Function 934
  ;; Initial table slot: 451
  (func $fn_934 (type 13) (param i32 i32) (result i64)
    (local i64)
    i64.const -42949672960
    local.get 1
    f32.load
    f64.promote_f32
    i64.reinterpret_f64
    local.tee 2
    i64.const 9221120279990763520
    i64.sub
    local.get 2
    i64.const 9223372036854775807
    i64.and
    i64.const 9218868437227405312
    i64.gt_u
    select)
  ;; Function 935
  ;; Initial table slot: 450
  (func $fn_935 (type 13) (param i32 i32) (result i64)
    (local i64)
    i64.const -42949672960
    local.get 1
    i32.load16_u
    call $fn_246
    i64.reinterpret_f64
    local.tee 2
    i64.const 9221120279990763520
    i64.sub
    local.get 2
    i64.const 9223372036854775807
    i64.and
    i64.const 9218868437227405312
    i64.gt_u
    select)
  ;; Function 936
  ;; Initial table slot: 449
  (func $fn_936 (type 13) (param i32 i32) (result i64)
    (local i64 i64 i32 i32)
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
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i64.load offset=4 align=4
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
        i64.load
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_521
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
    i64.store offset=4 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i64.const 0)
  ;; Function 937
  ;; Initial table slot: 448
  (func $fn_937 (type 13) (param i32 i32) (result i64)
    (local i64 i64 i32 i32)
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
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i64.load offset=4 align=4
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
        i64.load
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_412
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
    i64.store offset=4 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i64.const 0)
  ;; Function 938
  ;; Initial table slot: 447
  (func $fn_938 (type 13) (param i32 i32) (result i64)
    (local i64)
    local.get 1
    i32.load
    local.tee 0
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i64.extend_i32_u
      return
    end
    i64.const -42949672960
    local.get 0
    f64.convert_i32_u
    i64.reinterpret_f64
    local.tee 2
    i64.const 9221120279990763520
    i64.sub
    local.get 2
    i64.const 9218868437227405312
    i64.gt_u
    select)
  ;; Function 939
  ;; Initial table slot: 446
  (func $fn_939 (type 13) (param i32 i32) (result i64)
    local.get 1
    i64.load32_u)
  ;; Function 940
  ;; Initial table slot: 445
  (func $fn_940 (type 13) (param i32 i32) (result i64)
    local.get 1
    i64.load16_u)
  ;; Function 941
  ;; Initial table slot: 444
  (func $fn_941 (type 13) (param i32 i32) (result i64)
    local.get 1
    i64.load16_s
    i64.const 4294967295
    i64.and)
  ;; Function 942
  ;; Initial table slot: 443
  (func $fn_942 (type 13) (param i32 i32) (result i64)
    local.get 1
    i64.load8_s
    i64.const 4294967295
    i64.and)
  ;; Function 943
  ;; Initial table slot: 442
  (func $fn_943 (type 13) (param i32 i32) (result i64)
    local.get 1
    i64.load8_u)
  ;; Function 944
  ;; Initial table slot: 463
  (func $fn_944 (type 1) (param i32 i32 i32) (result i32)
    local.get 0
    f64.load
    local.get 1
    f64.load
    call $fn_481)
  ;; Function 945
  ;; Initial table slot: 462
  (func $fn_945 (type 1) (param i32 i32 i32) (result i32)
    local.get 0
    f32.load
    f64.promote_f32
    local.get 1
    f32.load
    f64.promote_f32
    call $fn_481)
  ;; Function 946
  ;; Initial table slot: 461
  (func $fn_946 (type 1) (param i32 i32 i32) (result i32)
    local.get 0
    i32.load16_u
    call $fn_246
    local.get 1
    i32.load16_u
    call $fn_246
    call $fn_481)
  ;; Function 947
  ;; Initial table slot: 460
  (func $fn_947 (type 1) (param i32 i32 i32) (result i32)
    (local i64 i64)
    local.get 0
    i64.load
    local.tee 3
    local.get 1
    i64.load
    local.tee 4
    i64.gt_u
    local.get 3
    local.get 4
    i64.lt_u
    i32.sub)
  ;; Function 948
  ;; Initial table slot: 459
  (func $fn_948 (type 1) (param i32 i32 i32) (result i32)
    (local i64 i64)
    local.get 0
    i64.load
    local.tee 3
    local.get 1
    i64.load
    local.tee 4
    i64.gt_s
    local.get 3
    local.get 4
    i64.lt_s
    i32.sub)
  ;; Function 949
  ;; Initial table slot: 457
  (func $fn_949 (type 1) (param i32 i32 i32) (result i32)
    local.get 0
    i32.load
    local.tee 0
    local.get 1
    i32.load
    local.tee 1
    i32.gt_s
    local.get 0
    local.get 1
    i32.lt_s
    i32.sub)
  ;; Function 950
  ;; Initial table slot: 456
  (func $fn_950 (type 1) (param i32 i32 i32) (result i32)
    local.get 0
    i32.load16_u
    local.get 1
    i32.load16_u
    i32.sub)
  ;; Function 951
  ;; Initial table slot: 455
  (func $fn_951 (type 1) (param i32 i32 i32) (result i32)
    local.get 0
    i32.load16_s
    local.get 1
    i32.load16_s
    i32.sub)
  ;; Function 952
  ;; Initial table slot: 454
  (func $fn_952 (type 1) (param i32 i32 i32) (result i32)
    local.get 0
    i32.load8_s
    local.get 1
    i32.load8_s
    i32.sub)
  ;; Function 953
  ;; Initial table slot: 453
  (func $fn_953 (type 1) (param i32 i32 i32) (result i32)
    local.get 0
    i32.load8_u
    local.get 1
    i32.load8_u
    i32.sub)
  ;; Function 954
  ;; Initial table slot: 433
  (func $fn_954 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 f64 f32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 88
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
      i32.load offset=32
      local.set 8
      local.get 5
      i32.load offset=36
      local.set 9
      local.get 5
      i64.load offset=40 align=4
      local.set 15
      local.get 5
      f64.load offset=48 align=4
      local.set 18
      local.get 5
      i32.load offset=56
      local.set 10
      local.get 5
      i32.load offset=60
      local.set 11
      local.get 5
      i32.load offset=64
      local.set 12
      local.get 5
      i32.load offset=68
      local.set 14
      local.get 5
      i64.load offset=72 align=4
      local.set 16
      local.get 5
      i64.load offset=80 align=4
      local.set 17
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
        local.set 13
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        local.tee 7
        i32.const 32
        i32.sub
        local.tee 8
        global.set 0
        i64.const 25769803776
        local.set 15
      end
      global.get 1
      i32.eqz
      local.get 13
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_92
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 9
      end
      local.get 7
      local.get 9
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
          local.get 9
          call $via_QTS_bjson_decode_94
          local.set 7
        end
        local.get 7
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 13
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            call $via_QTS_bjson_decode_148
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
          i32.const -1
          local.set 6
          local.get 9
          i32.load offset=40
          local.tee 7
          i32.eqz
          local.set 11
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 11
                br_if 1 (;@5;)
                i32.const 1
                local.set 10
                local.get 4
                i32.const 1
                i32.eq
                local.set 6
              end
              block  ;; label = @6
                local.get 6
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    i32.const -1
                    local.set 10
                    local.get 8
                    local.get 7
                    i32.const 1
                    i32.sub
                    local.tee 6
                    i32.store offset=28
                    i32.const -1
                    local.set 11
                    local.get 2
                    i32.const 2
                    i32.lt_s
                    local.tee 2
                    br_if 2 (;@6;)
                    local.get 6
                    i64.extend_i32_s
                    local.set 16
                    local.get 7
                    i64.extend_i32_s
                    local.set 17
                    local.get 3
                    i64.load offset=8
                    local.set 1
                  end
                  global.get 1
                  i32.eqz
                  local.get 13
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 8
                    local.get 1
                    i64.const -1
                    local.get 16
                    local.get 17
                    call $fn_102
                    i32.const 2
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    br_if 6 (;@2;)
                    local.get 8
                    local.get 8
                    i32.load
                    local.tee 2
                    i32.store offset=28
                    i32.const -1
                    local.set 6
                    local.get 2
                    i32.const 0
                    i32.ge_s
                    local.tee 2
                    br_if 2 (;@6;)
                    br 5 (;@3;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 8
                  i32.const 0
                  i32.store offset=28
                  local.get 2
                  i32.const 2
                  i32.lt_s
                  local.tee 2
                  if  ;; label = @8
                    local.get 7
                    local.set 11
                    br 2 (;@6;)
                  end
                  local.get 7
                  local.set 11
                  local.get 8
                  i32.const 28
                  i32.add
                  local.set 2
                  local.get 3
                  i64.load offset=8
                  local.set 1
                end
                global.get 1
                i32.eqz
                local.get 13
                i32.const 3
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  local.get 1
                  local.get 7
                  local.get 7
                  call $via_QTS_Dump_91
                  i32.const 3
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 2
                end
                global.get 1
                i32.const 1
                local.get 2
                select
                i32.eqz
                br_if 4 (;@2;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  i32.const -1
                  i32.ne
                  local.get 7
                  local.get 9
                  i32.load offset=40
                  local.tee 2
                  i32.le_u
                  i32.or
                  br_if 0 (;@7;)
                  local.get 3
                  i64.load32_u offset=4
                  i64.const 32
                  i64.shl
                  local.tee 1
                  i64.const 12884901888
                  i64.ne
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 6
                  local.get 8
                  i32.load offset=28
                  local.get 7
                  i32.lt_s
                  br_if 3 (;@4;)
                end
                local.get 7
                local.get 2
                local.get 2
                local.get 7
                i32.gt_s
                local.tee 6
                select
                local.tee 12
                i32.eqz
                local.set 2
              end
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  br_if 1 (;@6;)
                  local.get 8
                  i64.const 0
                  i64.store offset=16
                  local.get 8
                  i32.load offset=28
                  local.set 14
                  local.get 3
                  i64.load
                  local.tee 1
                  i64.const 32
                  i64.shr_u
                  i32.wrap_i64
                  local.tee 2
                  i32.const 8
                  i32.sub
                  i32.const -17
                  i32.lt_u
                  local.set 3
                  i32.const 8
                  local.get 2
                  local.get 3
                  select
                  local.tee 2
                  i32.const 7
                  i32.sub
                  local.set 3
                end
                block  ;; label = @7
                  block  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      block  ;; label = @10
                        block (result i32)  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 3
                              br_table 3 (;@10;) 1 (;@12;) 0 (;@13;)
                            end
                            local.get 2
                            i32.const -9
                            i32.eq
                            local.tee 3
                            br_if 2 (;@10;)
                            local.get 2
                            br_if 6 (;@6;)
                            local.get 8
                            local.get 1
                            i64.extend32_s
                            local.tee 1
                            i64.store offset=16
                            local.get 1
                            f64.convert_i64_s
                            local.set 18
                            i32.const 0
                            br 1 (;@11;)
                          end
                          local.get 1
                          i64.const 9221120279990763520
                          i64.add
                          f64.reinterpret_i64
                          local.tee 18
                          f64.const -0x1p+63 (;=-9.22337e+18;)
                          f64.ge
                          i32.eqz
                          local.get 18
                          f64.const 0x1p+63 (;=9.22337e+18;)
                          f64.lt
                          i32.eqz
                          i32.or
                          br_if 3 (;@8;)
                          local.get 8
                          local.get 18
                          i64.trunc_sat_f64_s
                          i64.store offset=16
                          local.get 18
                          f64.trunc
                          local.get 18
                          f64.ne
                        end
                        local.set 3
                        i32.const 1
                        local.set 7
                        br 3 (;@7;)
                      end
                      local.get 1
                      i32.wrap_i64
                      local.set 6
                      local.get 2
                      i32.const 7
                      i32.eq
                      if  ;; label = @10
                        local.get 8
                        local.get 6
                        i32.store offset=8
                        local.get 8
                        i64.const 4294967296
                        i64.store align=4
                        local.get 8
                        local.set 6
                      end
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 9
                            i32.load16_u offset=6
                            i32.const 28
                            i32.sub
                            br_table 1 (;@11;) 0 (;@12;) 6 (;@6;)
                          end
                          local.get 6
                          i32.load offset=4
                          local.tee 2
                          i32.const 2
                          i32.shl
                          local.tee 7
                          local.get 6
                          i32.const 4
                          i32.add
                          i32.add
                          i32.load
                          i32.const 0
                          i32.lt_s
                          br_if 5 (;@6;)
                          local.get 2
                          i32.const 3
                          i32.lt_u
                          local.tee 3
                          br_if 1 (;@10;)
                          local.get 2
                          i32.const 3
                          i32.ne
                          br_if 5 (;@6;)
                          local.get 6
                          i32.load offset=16
                          br_if 5 (;@6;)
                          br 1 (;@10;)
                        end
                        local.get 6
                        i32.load offset=4
                        i32.const 2
                        i32.gt_u
                        br_if 4 (;@6;)
                      end
                      local.get 8
                      i32.const 16
                      i32.add
                      local.set 2
                    end
                    global.get 1
                    i32.eqz
                    local.get 13
                    i32.const 4
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 2
                      local.get 1
                      call $fn_483
                      i32.const 4
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 0
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      br_if 7 (;@2;)
                      i32.const 1
                      local.set 3
                      i32.const 0
                      local.set 7
                      br 2 (;@7;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    i32.const 1
                    local.set 7
                    i32.const 1
                    local.set 3
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 14
                  local.get 12
                  local.get 4
                  i32.const 1
                  i32.eq
                  i32.sub
                  local.tee 0
                  i32.lt_s
                  local.set 2
                  local.get 14
                  local.get 0
                  local.get 2
                  select
                  local.set 0
                  local.get 11
                  local.get 12
                  local.get 11
                  local.get 12
                  i32.lt_s
                  select
                  local.set 2
                  i32.const -1
                  local.set 6
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              local.get 9
                                              i32.load16_u offset=6
                                              i32.const 21
                                              i32.sub
                                              br_table 1 (;@20;) 0 (;@21;) 1 (;@20;) 3 (;@18;) 4 (;@17;) 6 (;@15;) 7 (;@14;) 12 (;@9;) 12 (;@9;) 9 (;@12;) 10 (;@11;) 11 (;@10;) 16 (;@5;)
                                            end
                                            local.get 3
                                            br_if 14 (;@6;)
                                            local.get 8
                                            i64.load offset=16
                                            local.tee 15
                                            i64.const 128
                                            i64.add
                                            i64.const 256
                                            i64.ge_u
                                            br_if 14 (;@6;)
                                            br 1 (;@19;)
                                          end
                                          local.get 8
                                          i64.load offset=16
                                          local.tee 15
                                          i64.const 255
                                          i64.gt_u
                                          local.get 3
                                          i32.or
                                          br_if 13 (;@6;)
                                        end
                                        local.get 15
                                        i32.wrap_i64
                                        local.set 7
                                        local.get 9
                                        i32.load offset=36
                                        local.set 3
                                        local.get 4
                                        i32.const 1
                                        i32.eq
                                        if  ;; label = @19
                                          local.get 7
                                          i32.const 65535
                                          i32.and
                                          local.set 6
                                          loop  ;; label = @20
                                            local.get 0
                                            local.get 2
                                            i32.eq
                                            br_if 14 (;@6;)
                                            local.get 6
                                            local.get 0
                                            local.get 3
                                            i32.add
                                            i32.load8_u
                                            i32.eq
                                            br_if 12 (;@8;)
                                            local.get 0
                                            local.get 10
                                            i32.add
                                            local.set 0
                                            br 0 (;@20;)
                                          end
                                          unreachable
                                        end
                                        local.get 3
                                        i32.eqz
                                        br_if 12 (;@6;)
                                        local.get 0
                                        local.get 3
                                        i32.add
                                        local.get 7
                                        i32.const 65535
                                        i32.and
                                        local.get 12
                                        local.get 0
                                        i32.sub
                                        call $fn_239
                                        local.tee 0
                                        i32.eqz
                                        br_if 13 (;@5;)
                                        local.get 0
                                        local.get 3
                                        i32.sub
                                        local.set 6
                                        br 13 (;@5;)
                                      end
                                      local.get 3
                                      br_if 11 (;@6;)
                                      local.get 8
                                      i64.load offset=16
                                      local.tee 15
                                      i64.const 32768
                                      i64.add
                                      i64.const 65536
                                      i64.ge_u
                                      br_if 11 (;@6;)
                                      br 1 (;@16;)
                                    end
                                    local.get 8
                                    i64.load offset=16
                                    local.tee 15
                                    i64.const 65535
                                    i64.gt_u
                                    local.get 3
                                    i32.or
                                    br_if 10 (;@6;)
                                  end
                                  local.get 9
                                  i32.load offset=36
                                  local.set 3
                                  local.get 15
                                  i32.wrap_i64
                                  i32.const 65535
                                  i32.and
                                  local.set 6
                                  loop  ;; label = @16
                                    local.get 0
                                    local.get 2
                                    i32.eq
                                    br_if 10 (;@6;)
                                    local.get 6
                                    local.get 0
                                    i32.const 1
                                    i32.shl
                                    local.get 3
                                    i32.add
                                    i32.load16_u
                                    i32.eq
                                    br_if 8 (;@8;)
                                    local.get 0
                                    local.get 10
                                    i32.add
                                    local.set 0
                                    br 0 (;@16;)
                                  end
                                  unreachable
                                end
                                local.get 3
                                br_if 8 (;@6;)
                                local.get 8
                                i64.load offset=16
                                local.tee 15
                                i64.const 2147483648
                                i64.add
                                i64.const 4294967296
                                i64.ge_u
                                br_if 8 (;@6;)
                                br 1 (;@13;)
                              end
                              local.get 8
                              i64.load offset=16
                              local.tee 15
                              i64.const 4294967295
                              i64.gt_u
                              local.get 3
                              i32.or
                              br_if 7 (;@6;)
                            end
                            local.get 15
                            i32.wrap_i64
                            local.set 3
                            local.get 9
                            i32.load offset=36
                            local.set 6
                            loop  ;; label = @13
                              local.get 0
                              local.get 2
                              i32.eq
                              br_if 7 (;@6;)
                              local.get 6
                              local.get 0
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.load
                              local.get 3
                              i32.eq
                              br_if 5 (;@8;)
                              local.get 0
                              local.get 10
                              i32.add
                              local.set 0
                              br 0 (;@13;)
                            end
                            unreachable
                          end
                          local.get 7
                          i32.eqz
                          br_if 5 (;@6;)
                          local.get 18
                          i64.reinterpret_f64
                          i64.const 9223372036854775807
                          i64.and
                          i64.const 9218868437227405313
                          i64.ge_u
                          if  ;; label = @12
                            local.get 4
                            i32.const -1
                            i32.ne
                            br_if 9 (;@3;)
                            local.get 9
                            i32.load offset=36
                            local.set 3
                            loop  ;; label = @13
                              local.get 0
                              local.get 2
                              i32.eq
                              br_if 7 (;@6;)
                              local.get 0
                              i32.const 1
                              i32.shl
                              local.get 3
                              i32.add
                              i32.load16_u
                              i32.const 32767
                              i32.and
                              i32.const 31744
                              i32.gt_u
                              br_if 5 (;@8;)
                              local.get 0
                              local.get 10
                              i32.add
                              local.set 0
                              br 0 (;@13;)
                            end
                            unreachable
                          end
                          local.get 18
                          f64.const 0x0p+0 (;=0;)
                          f64.eq
                          if  ;; label = @12
                            local.get 9
                            i32.load offset=36
                            local.set 3
                            loop  ;; label = @13
                              local.get 0
                              local.get 2
                              i32.eq
                              br_if 7 (;@6;)
                              local.get 0
                              i32.const 1
                              i32.shl
                              local.get 3
                              i32.add
                              i32.load16_u
                              i32.const 32767
                              i32.and
                              i32.eqz
                              br_if 5 (;@8;)
                              local.get 0
                              local.get 10
                              i32.add
                              local.set 0
                              br 0 (;@13;)
                            end
                            unreachable
                          end
                          local.get 18
                          call $fn_331
                          local.tee 3
                          call $fn_246
                          local.get 18
                          f64.ne
                          br_if 5 (;@6;)
                          local.get 9
                          i32.load offset=36
                          local.set 6
                          loop  ;; label = @12
                            local.get 0
                            local.get 2
                            i32.eq
                            br_if 6 (;@6;)
                            local.get 6
                            local.get 0
                            i32.const 1
                            i32.shl
                            i32.add
                            i32.load16_u
                            local.get 3
                            i32.eq
                            br_if 4 (;@8;)
                            local.get 0
                            local.get 10
                            i32.add
                            local.set 0
                            br 0 (;@12;)
                          end
                          unreachable
                        end
                        local.get 7
                        i32.eqz
                        br_if 4 (;@6;)
                        local.get 18
                        i64.reinterpret_f64
                        i64.const 9223372036854775807
                        i64.and
                        i64.const 9218868437227405313
                        i64.ge_u
                        if  ;; label = @11
                          local.get 4
                          i32.const -1
                          i32.ne
                          br_if 8 (;@3;)
                          local.get 9
                          i32.load offset=36
                          local.set 3
                          loop  ;; label = @12
                            local.get 0
                            local.get 2
                            i32.eq
                            br_if 6 (;@6;)
                            local.get 0
                            i32.const 2
                            i32.shl
                            local.get 3
                            i32.add
                            i32.load
                            i32.const 2147483647
                            i32.and
                            i32.const 2139095040
                            i32.gt_u
                            br_if 4 (;@8;)
                            local.get 0
                            local.get 10
                            i32.add
                            local.set 0
                            br 0 (;@12;)
                          end
                          unreachable
                        end
                        local.get 18
                        f32.demote_f64
                        local.tee 19
                        f64.promote_f32
                        local.get 18
                        f64.ne
                        br_if 4 (;@6;)
                        local.get 9
                        i32.load offset=36
                        local.set 3
                        loop  ;; label = @11
                          local.get 0
                          local.get 2
                          i32.eq
                          br_if 5 (;@6;)
                          local.get 0
                          i32.const 2
                          i32.shl
                          local.get 3
                          i32.add
                          f32.load
                          local.get 19
                          f32.eq
                          br_if 3 (;@8;)
                          local.get 0
                          local.get 10
                          i32.add
                          local.set 0
                          br 0 (;@11;)
                        end
                        unreachable
                      end
                      local.get 7
                      i32.eqz
                      br_if 3 (;@6;)
                      local.get 9
                      i32.load offset=36
                      local.set 3
                      local.get 18
                      i64.reinterpret_f64
                      i64.const 9223372036854775807
                      i64.and
                      i64.const 9218868437227405313
                      i64.lt_u
                      if  ;; label = @10
                        loop  ;; label = @11
                          local.get 0
                          local.get 2
                          i32.eq
                          br_if 5 (;@6;)
                          local.get 0
                          i32.const 3
                          i32.shl
                          local.get 3
                          i32.add
                          f64.load
                          local.get 18
                          f64.eq
                          br_if 3 (;@8;)
                          local.get 0
                          local.get 10
                          i32.add
                          local.set 0
                          br 0 (;@11;)
                        end
                        unreachable
                      end
                      local.get 4
                      i32.const -1
                      i32.ne
                      br_if 6 (;@3;)
                      loop  ;; label = @10
                        local.get 0
                        local.get 2
                        i32.eq
                        br_if 4 (;@6;)
                        local.get 0
                        i32.const 3
                        i32.shl
                        local.get 3
                        i32.add
                        i64.load
                        i64.const 9223372036854775807
                        i64.and
                        i64.const 9218868437227405312
                        i64.gt_u
                        br_if 2 (;@8;)
                        local.get 0
                        local.get 10
                        i32.add
                        local.set 0
                        br 0 (;@10;)
                      end
                      unreachable
                    end
                    local.get 7
                    br_if 2 (;@6;)
                    local.get 9
                    i32.load offset=36
                    local.set 3
                    local.get 8
                    i64.load offset=16
                    local.set 1
                    loop  ;; label = @9
                      local.get 0
                      local.get 2
                      i32.eq
                      br_if 3 (;@6;)
                      local.get 0
                      i32.const 3
                      i32.shl
                      local.get 3
                      i32.add
                      i64.load
                      local.tee 15
                      local.get 1
                      i64.eq
                      br_if 1 (;@8;)
                      local.get 0
                      local.get 10
                      i32.add
                      local.set 0
                      br 0 (;@9;)
                    end
                    unreachable
                  end
                  local.get 0
                  local.set 6
                  br 2 (;@5;)
                end
              end
              local.get 6
              i32.const -1
              global.get 1
              select
              local.set 6
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const -1
            i32.ne
            i32.and
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.const 0
            i32.ge_s
            i64.extend_i32_u
            i64.const 4294967296
            i64.or
            local.set 15
            br 2 (;@2;)
          end
        end
        local.get 15
        local.get 6
        i64.extend_i32_u
        global.get 1
        select
        local.set 15
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 8
        i32.const 32
        i32.add
        global.set 0
        local.get 15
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
    local.get 8
    i32.store offset=32
    local.get 5
    local.get 9
    i32.store offset=36
    local.get 5
    local.get 15
    i64.store offset=40 align=4
    local.get 5
    local.get 18
    f64.store offset=48 align=4
    local.get 5
    local.get 10
    i32.store offset=56
    local.get 5
    local.get 11
    i32.store offset=60
    local.get 5
    local.get 12
    i32.store offset=64
    local.get 5
    local.get 14
    i32.store offset=68
    local.get 5
    local.get 16
    i64.store offset=72 align=4
    local.get 5
    local.get 17
    i64.store offset=80 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 88
    i32.add
    i32.store
    i64.const 0)
  ;; Function 955
  ;; Initial table slot: 432
  (func $fn_955 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64)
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
      i32.load offset=24
      local.set 6
      local.get 5
      i32.load offset=28
      local.set 7
      local.get 5
      i32.load offset=32
      local.set 9
      local.get 5
      i64.load offset=36 align=4
      local.set 15
      local.get 5
      i32.load offset=44
      local.set 10
      local.get 5
      i64.load offset=48 align=4
      local.set 16
      local.get 5
      i32.load offset=56
      local.set 11
      local.get 5
      i64.load offset=60 align=4
      local.set 17
      local.get 5
      i32.load offset=68
      local.set 12
      local.get 5
      i32.load offset=72
      local.set 13
      local.get 5
      i32.load offset=76
      local.set 14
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
        local.tee 7
        i32.const 32
        i32.sub
        local.tee 9
        global.set 0
        i64.const 25769803776
        local.set 15
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_92
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 6
      end
      local.get 7
      local.get 6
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
          local.get 6
          call $via_QTS_bjson_decode_94
          local.set 7
        end
        local.get 7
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
            call $via_QTS_bjson_decode_148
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
          local.get 6
          i32.load offset=40
          local.set 11
          i32.const 44
          local.set 10
          local.get 4
          local.get 2
          i32.const 0
          i32.le_s
          i32.or
          i32.eqz
          local.set 2
        end
        block  ;; label = @3
          local.get 2
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              i64.const 12884901888
              local.set 16
              local.get 11
              local.tee 2
              local.set 7
              local.get 3
              i64.load
              local.tee 17
              i64.const -4294967296
              i64.and
              i64.const 12884901888
              i64.eq
              local.tee 3
              br_if 2 (;@3;)
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 17
              call $fn_41
              i32.const 2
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
              local.tee 17
              i64.const 25769803776
              i64.eq
              br_if 3 (;@2;)
              i32.const -1
              local.set 10
              local.get 16
              i32.wrap_i64
              local.tee 12
              i32.load offset=4
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 12
                i32.load8_u offset=16
                local.set 10
              end
              local.get 11
              local.get 6
              i32.load offset=40
              local.tee 7
              i32.lt_s
              local.set 2
              local.get 11
              local.get 7
              local.get 2
              select
              local.set 2
              br 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 11
            local.tee 2
            local.set 7
            i64.const 12884901888
            local.set 16
          end
        end
        local.get 3
        local.get 9
        i32.const 8
        i32.add
        global.get 1
        select
        local.set 3
        global.get 1
        i32.eqz
        local.get 8
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          i32.const 0
          call $fn_68
          i32.const 3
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
          local.get 2
          i32.const 0
          local.get 2
          i32.const 0
          i32.gt_s
          select
          local.set 3
          i32.const 0
          local.set 2
        end
        block  ;; label = @3
          loop  ;; label = @4
            local.get 6
            local.get 2
            local.get 3
            i32.ne
            global.get 1
            select
            local.tee 6
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 6
              local.get 2
              i32.eqz
              global.get 1
              select
              local.set 6
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  br_if 1 (;@6;)
                  local.get 10
                  i32.const 0
                  i32.ge_s
                  local.set 6
                end
                local.get 6
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 6
                  local.get 9
                  i32.const 8
                  i32.add
                  global.get 1
                  select
                  local.set 6
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 4
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 6
                    local.get 10
                    call $fn_54
                    i32.const 4
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 6
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    i32.eqz
                    local.tee 6
                    br_if 2 (;@6;)
                    br 5 (;@3;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 12
                  i32.load offset=4
                  i32.const 2147483647
                  i32.and
                  local.set 13
                  local.get 9
                  i32.const 8
                  i32.add
                  local.set 6
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 5
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 6
                  local.get 12
                  i32.const 0
                  local.get 13
                  call $fn_77
                  i32.const 5
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 6
                end
                global.get 1
                i32.const 1
                local.get 6
                select
                i32.eqz
                br_if 3 (;@3;)
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 6
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                local.get 2
                call $fn_164
                i32.const 6
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 15
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 15
                i64.const -4294967296
                i64.and
                local.tee 17
                i64.const 8589934592
                i64.eq
                local.get 17
                i64.const 12884901888
                i64.eq
                local.tee 13
                i32.or
                i32.eqz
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
                if  ;; label = @7
                  local.get 17
                  i64.const 25769803776
                  i64.eq
                  br_if 4 (;@3;)
                  local.get 9
                  i32.const 8
                  i32.add
                  local.set 6
                end
                local.get 14
                local.get 4
                global.get 1
                select
                local.tee 14
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 7
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 15
                    call $fn_667
                    i32.const 7
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 15
                  end
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 8
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 6
                  local.get 15
                  call $via_QTS_Dump_174
                  i32.const 8
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 6
                end
                global.get 1
                i32.const 1
                local.get 6
                select
                i32.eqz
                br_if 3 (;@3;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.const 1
                i32.add
                local.set 2
                br 2 (;@4;)
              end
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 10
            i32.const 0
            i32.lt_s
            local.set 3
            i32.const 1
            local.get 7
            local.get 7
            i32.const 1
            i32.le_s
            select
            local.set 2
          end
          loop  ;; label = @4
            local.get 4
            local.get 2
            local.get 11
            i32.lt_s
            global.get 1
            select
            local.tee 4
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              block  ;; label = @6
                local.get 4
                local.get 3
                i32.eqz
                global.get 1
                select
                local.tee 4
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 4
                  local.get 9
                  i32.const 8
                  i32.add
                  global.get 1
                  select
                  local.set 4
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 9
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 4
                    local.get 10
                    call $fn_54
                    i32.const 9
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 4
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 4
                    br_if 5 (;@3;)
                    br 2 (;@6;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 12
                  i32.load offset=4
                  i32.const 2147483647
                  i32.and
                  local.set 7
                  local.get 9
                  i32.const 8
                  i32.add
                  local.set 4
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 4
                  local.get 12
                  i32.const 0
                  local.get 7
                  call $fn_77
                  i32.const 10
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 4
                end
                global.get 1
                i32.const 1
                local.get 4
                select
                i32.eqz
                br_if 3 (;@3;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.const 1
                i32.add
                local.set 2
                br 2 (;@4;)
              end
            end
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 11
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 16
            call $fn_20
            i32.const 11
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          local.get 0
          local.get 9
          i32.const 8
          i32.add
          global.get 1
          select
          local.set 0
          global.get 1
          i32.eqz
          local.get 8
          i32.const 12
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            call $fn_61
            i32.const 12
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 15
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 9
          i32.load offset=8
          i32.load offset=16
          local.tee 2
          i32.const 16
          i32.add
          local.set 3
          local.get 9
          i32.load offset=12
          local.set 4
          local.get 2
          i32.load offset=4
          local.set 2
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 13
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 3
          local.get 4
          local.get 2
          call_indirect (type 0)
          i32.const 13
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 14
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 16
          call $fn_20
          i32.const 14
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 15
        i64.const 25769803776
        global.get 1
        select
        local.set 15
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 9
        i32.const 32
        i32.add
        global.set 0
        local.get 15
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
    local.get 9
    i32.store offset=32
    local.get 5
    local.get 15
    i64.store offset=36 align=4
    local.get 5
    local.get 10
    i32.store offset=44
    local.get 5
    local.get 16
    i64.store offset=48 align=4
    local.get 5
    local.get 11
    i32.store offset=56
    local.get 5
    local.get 17
    i64.store offset=60 align=4
    local.get 5
    local.get 12
    i32.store offset=68
    local.get 5
    local.get 13
    i32.store offset=72
    local.get 5
    local.get 14
    i32.store offset=76
    global.get 2
    global.get 2
    i32.load
    i32.const 80
    i32.add
    i32.store
    i64.const 0)
  ;; Function 956
  ;; Initial table slot: 431
  (func $fn_956 (type 2) (param i32 i64 i32 i32) (result i64)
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
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_92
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
        i64.const 25769803776
        local.set 7
        local.get 2
        i32.load16_u offset=6
        local.set 6
        local.get 2
        i32.load offset=40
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
        i64.const 12884901888
        local.get 1
        local.get 6
        local.get 2
        call $via_QTS_bjson_decode_389
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.const 2
      i32.eq
      local.get 2
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.ne
      global.get 1
      select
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
          local.get 1
          local.get 0
          local.get 3
          call $fn_634
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 7
        end
        global.get 1
        i32.eqz
        local.get 5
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
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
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
    local.get 6
    i32.store offset=28
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i64.const 0)
  ;; Function 957
  ;; Initial table slot: 78
  (func $fn_957 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 f64)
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
      local.set 12
      local.get 3
      i32.load offset=24
      local.set 5
      local.get 3
      i32.load offset=28
      local.set 6
      local.get 3
      i32.load offset=32
      local.set 7
      local.get 3
      i32.load offset=36
      local.set 9
      local.get 3
      i32.load offset=40
      local.set 10
      local.get 3
      i32.load offset=44
      local.set 11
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
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 5
        global.set 0
        local.get 2
        i32.load offset=4
        local.set 6
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          br_if 1 (;@2;)
          local.get 0
          i32.load
          local.set 6
          block  ;; label = @4
            local.get 6
            local.get 2
            i32.load offset=8
            local.tee 4
            i32.load offset=40
            local.tee 0
            i32.lt_u
            if  ;; label = @5
              local.get 1
              i32.load
              local.tee 1
              local.get 0
              i32.lt_u
              br_if 1 (;@4;)
            end
            local.get 2
            i32.const 2
            i32.store offset=4
            br 2 (;@2;)
          end
          local.get 4
          i32.load offset=36
          local.get 2
          i32.load offset=28
          local.get 6
          i32.mul
          i32.add
          local.set 9
          local.get 2
          i32.load offset=24
          local.set 11
          local.get 2
          i32.load
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 9
          local.get 11
          call_indirect (type 13)
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 12
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          local.get 12
          i64.store offset=16
          local.get 2
          i32.load offset=24
          local.set 9
          local.get 4
          i32.load offset=36
          local.get 2
          i32.load offset=28
          local.get 1
          i32.mul
          i32.add
          local.set 4
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 4
          local.get 9
          call_indirect (type 13)
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 12
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          local.get 12
          i64.store offset=24
          local.get 5
          i32.const 16
          i32.add
          local.set 4
          local.get 2
          i64.load offset=16
          local.set 12
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 12
          i64.const 12884901888
          i32.const 2
          local.get 4
          call $fn_29
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 12
        end
        local.get 4
        local.get 12
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        global.get 1
        select
        local.set 4
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            if  ;; label = @5
              local.get 2
              i32.const 1
              i32.store offset=4
              br 2 (;@3;)
            end
            local.get 12
            i64.const 4294967295
            i64.le_u
            local.set 4
          end
          i32.const 0
          local.get 10
          local.get 4
          global.get 1
          select
          local.tee 10
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          global.get 1
          select
          if  ;; label = @4
            local.get 12
            i32.wrap_i64
            i32.const 31
            i32.shr_s
            local.tee 2
            local.get 12
            i64.const 0
            i64.ne
            i32.or
            local.set 7
          end
          block  ;; label = @4
            local.get 10
            i32.eqz
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 4
              local.get 5
              i32.const 8
              i32.add
              global.get 1
              select
              local.set 4
              global.get 1
              i32.eqz
              local.get 8
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 4
                local.get 12
                call $fn_105
                i32.const 3
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 4
              end
              global.get 1
              if (result i32)  ;; label = @6
                local.get 7
              else
                local.get 4
                i32.const 0
                i32.lt_s
                br_if 2 (;@4;)
                local.get 5
                f64.load offset=8
                local.tee 14
                f64.const 0x0p+0 (;=0;)
                f64.gt
                local.tee 2
                local.get 14
                f64.const 0x0p+0 (;=0;)
                f64.lt
                i32.sub
              end
              local.set 7
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 7
              br_if 2 (;@3;)
              local.get 1
              local.get 6
              i32.lt_u
              local.get 1
              local.get 6
              i32.gt_u
              i32.sub
              local.set 7
              br 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.store offset=4
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          i64.load offset=16
          local.set 12
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 12
          call $fn_20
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
          local.get 5
          i64.load offset=24
          local.set 12
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 12
          call $fn_20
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
        local.get 5
        i32.const 32
        i32.add
        global.set 0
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
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 4
    i32.store offset=12
    local.get 3
    local.get 12
    i64.store offset=16 align=4
    local.get 3
    local.get 5
    i32.store offset=24
    local.get 3
    local.get 6
    i32.store offset=28
    local.get 3
    local.get 7
    i32.store offset=32
    local.get 3
    local.get 9
    i32.store offset=36
    local.get 3
    local.get 10
    i32.store offset=40
    local.get 3
    local.get 11
    i32.store offset=44
    global.get 2
    global.get 2
    i32.load
    i32.const 48
    i32.add
    i32.store
    i32.const 0)
  ;; Function 958
  ;; Initial table slot: 429
  (func $fn_958 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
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
      local.set 7
      local.get 4
      i64.load offset=40 align=4
      local.set 12
      local.get 4
      i32.load offset=48
      local.set 9
      local.get 4
      i32.load offset=52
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
        i64.const 25769803776
        local.set 12
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_92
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
          local.get 2
          i32.const 12
          i32.add
          local.set 7
          local.get 6
          i32.load offset=40
          local.set 5
          local.get 3
          i64.load
          local.set 11
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 7
          local.get 11
          local.get 5
          local.get 5
          call $via_QTS_Dump_91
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
          br_if 1 (;@2;)
          local.get 6
          i32.load offset=32
          local.tee 7
          i32.load offset=16
          local.set 9
          local.get 6
          i32.load16_u offset=6
          local.get 2
          local.get 5
          i32.store offset=8
          i32.const 25639
          i32.add
          i32.load8_u
          local.set 10
          local.get 2
          i32.load offset=12
          local.set 6
          local.get 3
          i64.load offset=8
          local.tee 11
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.eq
          local.set 3
        end
        block (result i32)  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            if  ;; label = @5
              i32.const 3
              i32.const 4
              local.get 7
              i32.load offset=24
              select
              br 2 (;@3;)
            end
            local.get 2
            i32.const 8
            i32.add
            local.set 3
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 3
            local.get 11
            local.get 5
            local.get 5
            call $via_QTS_Dump_91
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 3
          end
          global.get 1
          if (result i32)  ;; label = @4
            local.get 3
          else
            local.get 3
            br_if 2 (;@2;)
            local.get 2
            i32.load offset=8
            local.set 5
            i32.const 4
          end
        end
        local.set 3
        global.get 1
        i32.eqz
        local.get 8
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_637
          i32.const 3
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 11
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 11
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 2
          local.get 11
          i64.store offset=24
          local.get 2
          local.get 1
          i64.store offset=16
          local.get 2
          local.get 9
          local.get 6
          local.get 10
          i32.shl
          i32.add
          i64.extend_i32_u
          i64.store offset=32
          local.get 5
          local.get 6
          i32.sub
          local.tee 5
          i32.const 0
          i32.gt_s
          local.set 6
          local.get 2
          local.get 5
          i32.const 0
          local.get 6
          select
          i64.extend_i32_u
          i64.store offset=40
          local.get 2
          i32.const 16
          i32.add
          local.set 5
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          local.get 5
          call $fn_392
          i32.const 4
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 12
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 11
          call $fn_20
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
        i32.const 48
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
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 6
    i32.store offset=24
    local.get 4
    local.get 11
    i64.store offset=28 align=4
    local.get 4
    local.get 7
    i32.store offset=36
    local.get 4
    local.get 12
    i64.store offset=40 align=4
    local.get 4
    local.get 9
    i32.store offset=48
    local.get 4
    local.get 10
    i32.store offset=52
    global.get 2
    global.get 2
    i32.load
    i32.const 56
    i32.add
    i32.store
    i64.const 0)
  ;; Function 959
  ;; Initial table slot: 428
  (func $fn_959 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64)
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
      local.set 7
      local.get 4
      i64.load offset=40 align=4
      local.set 12
      local.get 4
      i64.load offset=48 align=4
      local.set 13
      local.get 4
      i32.load offset=56
      local.set 9
      local.get 4
      i32.load offset=60
      local.set 10
      local.get 4
      i64.load offset=64 align=4
      local.set 14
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
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 2
        global.set 0
        i64.const 12884901888
        local.set 11
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_92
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
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              br_if 1 (;@4;)
              local.get 6
              call $via_QTS_bjson_decode_94
              local.set 5
            end
            local.get 5
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              local.get 8
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                call $via_QTS_bjson_decode_148
                i32.const 1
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
              local.get 2
              i32.const 12
              i32.add
              local.set 7
              local.get 3
              i64.load
              local.set 12
              local.get 6
              i32.load offset=40
              local.set 5
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 7
              local.get 12
              local.get 5
              local.get 5
              call $via_QTS_Dump_91
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 7
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 7
              br_if 1 (;@4;)
              local.get 2
              local.get 5
              i32.store offset=8
              local.get 3
              i64.load offset=8
              local.tee 12
              i64.const -4294967296
              i64.and
              local.tee 13
              i64.const 12884901888
              i64.ne
              local.set 3
            end
            local.get 3
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 3
              local.get 2
              i32.const 8
              i32.add
              global.get 1
              select
              local.set 3
              global.get 1
              i32.eqz
              local.get 8
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
                local.get 12
                local.get 5
                local.get 5
                call $via_QTS_Dump_91
                i32.const 3
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 3
              end
              global.get 1
              if (result i32)  ;; label = @6
                local.get 5
              else
                local.get 3
                br_if 2 (;@4;)
                local.get 2
                i32.load offset=8
              end
              local.set 5
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 6
              i32.load16_u offset=6
              local.set 10
              local.get 2
              local.get 1
              i64.store offset=16
              local.get 5
              local.get 2
              i32.load offset=12
              local.tee 3
              i32.sub
              local.tee 5
              i32.const 0
              i32.gt_s
              local.set 7
              local.get 2
              local.get 5
              i32.const 0
              local.get 7
              select
              local.tee 7
              i64.extend_i32_u
              local.tee 11
              i64.store offset=24
              local.get 2
              i32.const 16
              i32.add
              local.set 9
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 2
              local.get 9
              call $fn_392
              i32.const 4
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 11
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 11
              i64.const -4294967296
              i64.and
              local.tee 12
              i64.const 25769803776
              i64.eq
              br_if 1 (;@4;)
              local.get 5
              i32.const 0
              i32.le_s
              br_if 3 (;@2;)
              local.get 10
              i32.const 25639
              i32.add
              local.tee 5
              i32.load8_u
              local.set 10
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 5
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_482
              i32.const 5
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 5
            end
            global.get 1
            i32.const 1
            local.get 5
            select
            i32.eqz
            br_if 0 (;@4;)
            global.get 1
            i32.eqz
            local.get 8
            i32.const 6
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 11
              call $fn_482
              i32.const 6
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 5
            end
            global.get 1
            i32.const 1
            local.get 5
            select
            i32.eqz
            br_if 0 (;@4;)
            global.get 1
            i32.eqz
            local.get 8
            i32.const 7
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 11
              call $fn_92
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
              local.get 6
              i32.load offset=40
              local.get 3
              i32.sub
              local.tee 9
              i32.const 0
              i32.gt_s
              local.set 4
              local.get 7
              local.get 9
              i32.const 0
              local.get 4
              select
              local.tee 9
              i32.lt_u
              local.set 4
              local.get 7
              local.get 9
              local.get 4
              select
              local.set 7
              block  ;; label = @6
                local.get 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 6
                i32.load16_u offset=6
                local.get 5
                i32.load16_u offset=6
                i32.ne
                br_if 0 (;@6;)
                local.get 6
                i32.load offset=36
                local.get 3
                local.get 10
                i32.shl
                i32.add
                local.set 6
                local.get 6
                local.get 7
                local.get 10
                i32.shl
                local.tee 0
                local.get 5
                i32.load offset=36
                local.tee 3
                i32.add
                i32.ge_u
                local.get 0
                local.get 6
                i32.add
                local.get 3
                i32.le_u
                i32.or
                i32.eqz
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 0
                    i32.eqz
                    br_if 6 (;@2;)
                    local.get 3
                    local.get 6
                    i32.load8_u
                    i32.store8
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 3
                    local.get 6
                    i32.const 1
                    i32.add
                    local.set 6
                    local.get 0
                    i32.const 1
                    i32.sub
                    local.set 0
                    br 0 (;@8;)
                  end
                  unreachable
                end
                local.get 0
                i32.eqz
                br_if 4 (;@2;)
                local.get 3
                local.get 6
                local.get 0
                memory.copy
                br 4 (;@2;)
              end
              i64.const 0
              local.set 12
              local.get 7
              i64.extend_i32_u
              local.set 14
            end
            loop  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 12
                local.get 14
                i64.eq
                br_if 4 (;@2;)
                local.get 12
                i32.wrap_i64
                local.get 3
                i32.add
                local.tee 6
                i64.extend_i32_u
                local.set 13
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 8
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                local.get 13
                call $fn_81
                i32.const 8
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
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                local.tee 6
                br_if 2 (;@4;)
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 9
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 11
                local.get 12
                local.get 13
                i32.const 16384
                call $fn_249
                i32.const 9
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
                local.get 12
                i64.const 1
                i64.add
                local.set 12
                local.get 6
                i32.const 0
                i32.ge_s
                local.tee 6
                br_if 1 (;@5;)
              end
            end
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 10
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 11
            call $fn_20
            i32.const 10
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        local.get 11
        i64.const 25769803776
        global.get 1
        select
        local.set 11
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 32
        i32.add
        global.set 0
        local.get 11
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
    local.get 7
    i32.store offset=36
    local.get 4
    local.get 12
    i64.store offset=40 align=4
    local.get 4
    local.get 13
    i64.store offset=48 align=4
    local.get 4
    local.get 9
    i32.store offset=56
    local.get 4
    local.get 10
    i32.store offset=60
    local.get 4
    local.get 14
    i64.store offset=64 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 72
    i32.add
    i32.store
    i64.const 0)
  ;; Function 960
  ;; Initial table slot: 427
  (func $fn_960 (type 2) (param i32 i64 i32 i32) (result i64)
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
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_92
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
        i64.const 25769803776
        local.set 6
        local.get 2
        i32.load16_u offset=6
        local.set 3
        local.get 2
        i32.load offset=40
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
        i64.const 12884901888
        local.get 1
        local.get 3
        local.get 2
        call $via_QTS_bjson_decode_389
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.const 2
      i32.eq
      local.get 2
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.ne
      global.get 1
      select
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
          local.get 1
          local.get 0
          local.get 0
          call $fn_635
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 6
        end
        global.get 1
        i32.eqz
        local.get 5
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
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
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
  ;; Function 961
  ;; Initial table slot: 425
  (func $fn_961 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64)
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
      local.set 12
      local.get 5
      i32.load offset=32
      local.set 6
      local.get 5
      i32.load offset=36
      local.set 8
      local.get 5
      i64.load offset=40 align=4
      local.set 13
      local.get 5
      i32.load offset=48
      local.set 9
      local.get 5
      i64.load offset=52 align=4
      local.set 14
      local.get 5
      i64.load offset=60 align=4
      local.set 15
      local.get 5
      i64.load offset=68 align=4
      local.set 16
      local.get 5
      i32.load offset=76
      local.set 10
      local.get 5
      i32.load offset=80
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
        local.tee 6
        i32.const 32
        i32.sub
        local.tee 8
        global.set 0
        i64.const 12884901888
        local.set 12
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_273
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 9
      end
      local.get 6
      local.get 9
      i32.const 0
      i32.lt_s
      global.get 1
      select
      local.set 6
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            br_if 1 (;@3;)
            local.get 3
            i64.load
            local.set 14
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 14
            call $fn_80
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 6
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            br_if 1 (;@3;)
            i64.const 12884901888
            local.set 15
            local.get 2
            i32.const 2
            i32.ge_s
            if  ;; label = @5
              local.get 3
              i64.load offset=8
              local.set 15
            end
            local.get 9
            i32.const 1
            i32.sub
            i32.const 0
            local.get 4
            i32.const -2
            i32.and
            i32.const 2
            i32.eq
            local.tee 2
            select
            local.set 3
            i32.const -1
            i32.const 1
            local.get 2
            select
            local.set 11
            i32.const -1
            local.get 9
            local.get 2
            select
            local.set 2
          end
          loop  ;; label = @4
            local.get 6
            local.get 2
            local.get 3
            i32.ne
            global.get 1
            select
            local.tee 6
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 13
              local.get 3
              i64.extend_i32_u
              global.get 1
              select
              local.set 13
              global.get 1
              i32.eqz
              local.get 7
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                local.get 13
                call $fn_81
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 12
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 12
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                local.tee 6
                br_if 3 (;@3;)
                local.get 8
                local.get 1
                i64.store offset=16
                local.get 8
                local.get 13
                i64.store offset=8
                local.get 8
                local.get 12
                i64.store
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 14
                local.get 15
                i32.const 3
                local.get 8
                call $fn_29
                i32.const 3
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 16
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 16
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                local.tee 6
                br_if 3 (;@3;)
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 16
                call $fn_46
                i32.const 4
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 6
              end
              local.get 10
              local.get 6
              global.get 1
              select
              local.tee 10
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    i32.const 1
                    i32.sub
                    local.tee 2
                    br_table 0 (;@8;) 6 (;@2;) 0 (;@8;) 6 (;@2;)
                  end
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 5
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 12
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
                  local.set 12
                  br 5 (;@2;)
                end
              end
              local.get 10
              i32.eqz
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 7
                i32.const 6
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 12
                  call $fn_20
                  i32.const 6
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
                  local.get 11
                  i32.add
                  local.set 3
                  br 3 (;@4;)
                end
              end
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i64.const 12884901888
            i64.const 4294967295
            local.get 4
            i32.const 1
            i32.sub
            i32.const -3
            i32.and
            select
            local.set 12
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 7
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 12
          call $fn_20
          i32.const 7
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 12
        i64.const 25769803776
        global.get 1
        select
        local.set 12
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 8
        i32.const 32
        i32.add
        global.set 0
        local.get 12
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
    local.get 12
    i64.store offset=24 align=4
    local.get 5
    local.get 6
    i32.store offset=32
    local.get 5
    local.get 8
    i32.store offset=36
    local.get 5
    local.get 13
    i64.store offset=40 align=4
    local.get 5
    local.get 9
    i32.store offset=48
    local.get 5
    local.get 14
    i64.store offset=52 align=4
    local.get 5
    local.get 15
    i64.store offset=60 align=4
    local.get 5
    local.get 16
    i64.store offset=68 align=4
    local.get 5
    local.get 10
    i32.store offset=76
    local.get 5
    local.get 11
    i32.store offset=80
    global.get 2
    global.get 2
    i32.load
    i32.const 84
    i32.add
    i32.store
    i64.const 0)
  ;; Function 962
  ;; Initial table slot: 424
  (func $fn_962 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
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
      local.set 7
      local.get 5
      i64.load offset=32 align=4
      local.set 11
      local.get 5
      i32.load offset=40
      local.set 9
      local.get 5
      i64.load offset=44 align=4
      local.set 12
      local.get 5
      i32.load offset=52
      local.set 10
      local.get 5
      i64.load offset=56 align=4
      local.set 13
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
        i32.const 32
        i32.sub
        local.tee 6
        global.set 0
        i64.const 25769803776
        local.set 12
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_92
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 7
      end
      local.get 4
      local.get 7
      i32.eqz
      global.get 1
      select
      local.set 4
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          br_if 1 (;@2;)
          local.get 7
          call $via_QTS_bjson_decode_94
          local.set 4
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            br_if 1 (;@3;)
            local.get 7
            i32.load offset=40
            local.set 9
            local.get 7
            i32.load16_u offset=6
            local.tee 10
            i32.const 21
            i32.eq
            local.set 4
          end
          block  ;; label = @4
            local.get 4
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                i64.load
                local.tee 13
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 13
                  i32.wrap_i64
                  local.tee 10
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 4
                  local.get 10
                  local.get 4
                  i32.store
                end
                local.get 6
                i32.const 8
                i32.add
                local.set 4
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 4
                local.get 13
                call $fn_718
                i32.const 1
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
                br_if 4 (;@2;)
                local.get 6
                local.get 6
                i64.load32_s offset=8
                local.tee 11
                i64.store offset=16
                br 2 (;@4;)
              end
            end
            local.get 4
            local.get 10
            i32.const 27
            i32.le_u
            global.get 1
            select
            local.tee 4
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                i64.load
                local.set 11
                local.get 6
                i32.const 8
                i32.add
                local.set 4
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
                local.get 11
                call $fn_129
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
                br_if 4 (;@2;)
                local.get 6
                local.get 6
                i64.load32_u offset=8
                local.tee 11
                i64.store offset=16
                br 2 (;@4;)
              end
            end
            local.get 4
            local.get 10
            i32.const 29
            i32.le_u
            global.get 1
            select
            local.tee 4
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                i64.load
                local.set 11
                local.get 6
                i32.const 16
                i32.add
                local.set 4
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 4
                local.get 11
                call $fn_483
                i32.const 3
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
                br_if 4 (;@2;)
                br 2 (;@4;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i64.load
              local.set 11
              local.get 6
              i32.const 8
              i32.add
              local.set 4
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 4
              local.get 11
              call $fn_73
              i32.const 4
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
              br_if 3 (;@2;)
              local.get 6
              block (result i64)  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 7
                      i32.load16_u offset=6
                      i32.const 30
                      i32.sub
                      local.tee 4
                      br_table 0 (;@9;) 1 (;@8;) 2 (;@7;)
                    end
                    local.get 6
                    f64.load offset=8
                    call $fn_331
                    local.tee 4
                    i64.extend_i32_u
                    br 2 (;@6;)
                  end
                  local.get 6
                  f64.load offset=8
                  f32.demote_f64
                  i32.reinterpret_f32
                  local.tee 4
                  i64.extend_i32_u
                  br 1 (;@6;)
                end
                local.get 6
                i64.load offset=8
              end
              local.tee 11
              i64.store offset=16
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.const 0
            i32.store offset=8
            local.get 2
            i32.const 1
            i32.le_s
            local.set 4
          end
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 4
              if  ;; label = @6
                local.get 6
                local.get 9
                i32.store offset=28
                br 2 (;@4;)
              end
              local.get 3
              i64.load offset=8
              local.set 11
              local.get 6
              i32.const 8
              i32.add
              local.set 4
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 5
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 4
              local.get 11
              local.get 9
              local.get 9
              call $via_QTS_Dump_91
              i32.const 5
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
              br_if 3 (;@2;)
              local.get 6
              local.get 9
              i32.store offset=28
              local.get 2
              i32.const 2
              i32.eq
              br_if 1 (;@4;)
              local.get 3
              i64.load offset=16
              local.tee 13
              i64.const -4294967296
              i64.and
              i64.const 12884901888
              i64.eq
              br_if 1 (;@4;)
              local.get 6
              i32.const 28
              i32.add
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 6
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 2
              local.get 13
              local.get 9
              local.get 9
              call $via_QTS_Dump_91
              i32.const 6
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 2
            end
            global.get 1
            i32.const 1
            local.get 2
            select
            i32.eqz
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 7
            call $via_QTS_bjson_decode_94
            br_if 1 (;@3;)
            local.get 6
            i32.load offset=28
            local.tee 0
            local.get 7
            i32.load offset=40
            local.tee 2
            i32.lt_s
            local.set 3
            local.get 0
            local.get 2
            local.get 3
            select
            local.set 2
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 7
                        i32.load16_u offset=6
                        i32.const 25639
                        i32.add
                        i32.load8_u
                        br_table 0 (;@10;) 1 (;@9;) 2 (;@8;) 3 (;@7;) 4 (;@6;)
                      end
                      local.get 2
                      local.get 6
                      i32.load offset=8
                      local.tee 0
                      i32.le_s
                      br_if 4 (;@5;)
                      local.get 2
                      local.get 0
                      i32.sub
                      local.tee 2
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 7
                      i32.load offset=36
                      local.get 0
                      i32.add
                      local.get 6
                      i32.load8_u offset=16
                      local.get 2
                      memory.fill
                      br 4 (;@5;)
                    end
                    local.get 2
                    local.get 6
                    i32.load offset=8
                    local.tee 0
                    i32.lt_s
                    local.set 3
                    local.get 0
                    local.get 2
                    local.get 3
                    select
                    local.set 2
                    local.get 6
                    i32.load16_u offset=16
                    local.set 3
                    loop  ;; label = @9
                      local.get 0
                      local.get 2
                      i32.eq
                      br_if 4 (;@5;)
                      local.get 7
                      i32.load offset=36
                      local.get 0
                      i32.const 1
                      i32.shl
                      i32.add
                      local.get 3
                      i32.store16
                      local.get 0
                      i32.const 1
                      i32.add
                      local.set 0
                      br 0 (;@9;)
                    end
                    unreachable
                  end
                  local.get 2
                  local.get 6
                  i32.load offset=8
                  local.tee 0
                  i32.lt_s
                  local.set 3
                  local.get 0
                  local.get 2
                  local.get 3
                  select
                  local.set 2
                  local.get 6
                  i32.load offset=16
                  local.set 3
                  loop  ;; label = @8
                    local.get 0
                    local.get 2
                    i32.eq
                    br_if 3 (;@5;)
                    local.get 7
                    i32.load offset=36
                    local.get 0
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 3
                    i32.store
                    local.get 0
                    i32.const 1
                    i32.add
                    local.set 0
                    br 0 (;@8;)
                  end
                  unreachable
                end
                local.get 2
                local.get 6
                i32.load offset=8
                local.tee 0
                i32.lt_s
                local.set 3
                local.get 0
                local.get 2
                local.get 3
                select
                local.set 2
                local.get 6
                i64.load offset=16
                local.set 12
                loop  ;; label = @7
                  local.get 0
                  local.get 2
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 7
                  i32.load offset=36
                  local.get 0
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 12
                  i64.store
                  local.get 0
                  i32.const 1
                  i32.add
                  local.set 0
                  br 0 (;@7;)
                end
                unreachable
              end
              call $fn_47
              unreachable
            end
            local.get 1
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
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
            local.set 12
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 7
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          call $via_QTS_bjson_decode_148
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
        local.get 6
        i32.const 32
        i32.add
        global.set 0
        local.get 12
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
    local.get 11
    i64.store offset=32 align=4
    local.get 5
    local.get 9
    i32.store offset=40
    local.get 5
    local.get 12
    i64.store offset=44 align=4
    local.get 5
    local.get 10
    i32.store offset=52
    local.get 5
    local.get 13
    i64.store offset=56 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const -64
    i32.sub
    i32.store
    i64.const 0)
  ;; Function 963
  ;; Initial table slot: 423
  (func $fn_963 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64)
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
      i64.load offset=36 align=4
      local.set 10
      local.get 4
      i64.load offset=44 align=4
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
        local.set 9
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        local.tee 5
        i32.const 16
        i32.sub
        local.tee 8
        global.set 0
        i64.const 25769803776
        local.set 11
      end
      global.get 1
      i32.eqz
      local.get 9
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_92
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 7
      end
      local.get 5
      local.get 7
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
          local.get 7
          call $via_QTS_bjson_decode_94
          local.set 5
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            br_if 1 (;@3;)
            local.get 3
            i64.load
            local.set 10
            local.get 7
            i32.load offset=40
            local.set 5
            local.get 8
            i32.const 12
            i32.add
            local.set 6
          end
          global.get 1
          i32.eqz
          local.get 9
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 6
            local.get 10
            local.get 5
            local.get 5
            call $via_QTS_Dump_91
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 6
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            br_if 2 (;@2;)
            local.get 3
            i64.load offset=8
            local.set 10
            local.get 8
            i32.const 8
            i32.add
            local.set 6
          end
          global.get 1
          i32.eqz
          local.get 9
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 6
            local.get 10
            local.get 5
            local.get 5
            call $via_QTS_Dump_91
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 6
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            br_if 2 (;@2;)
            local.get 8
            local.get 5
            i32.store offset=4
            local.get 2
            i32.const 3
            i32.lt_s
            local.set 2
          end
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              br_if 1 (;@4;)
              local.get 3
              i64.load offset=16
              local.tee 10
              i64.const -4294967296
              i64.and
              i64.const 12884901888
              i64.eq
              br_if 1 (;@4;)
              local.get 8
              i32.const 4
              i32.add
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 9
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 2
              local.get 10
              local.get 5
              local.get 5
              call $via_QTS_Dump_91
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 2
            end
            global.get 1
            i32.const 1
            local.get 2
            select
            i32.eqz
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 7
            call $via_QTS_bjson_decode_94
            br_if 1 (;@3;)
            local.get 8
            i32.load offset=4
            local.get 8
            i32.load offset=8
            local.tee 0
            i32.sub
            local.tee 3
            local.get 5
            local.get 8
            i32.load offset=12
            local.tee 2
            i32.sub
            local.tee 5
            i32.lt_s
            local.set 6
            local.get 3
            local.get 5
            local.get 6
            select
            local.tee 3
            local.get 7
            i32.load offset=40
            local.get 2
            local.get 0
            local.get 0
            local.get 2
            i32.lt_s
            select
            i32.sub
            local.tee 5
            i32.lt_s
            local.set 6
            block  ;; label = @5
              local.get 3
              local.get 5
              local.get 6
              select
              local.tee 3
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 3
              local.get 7
              i32.load16_u offset=6
              i32.const 25639
              i32.add
              i32.load8_u
              local.tee 3
              i32.shl
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              i32.load offset=36
              local.tee 7
              local.get 2
              local.get 3
              i32.shl
              i32.add
              local.get 7
              local.get 0
              local.get 3
              i32.shl
              i32.add
              local.get 5
              memory.copy
            end
            local.get 1
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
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
            local.set 11
            br 2 (;@2;)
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
          call $via_QTS_bjson_decode_148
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
        local.get 8
        i32.const 16
        i32.add
        global.set 0
        local.get 11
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
    i64.store offset=36 align=4
    local.get 4
    local.get 11
    i64.store offset=44 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 52
    i32.add
    i32.store
    i64.const 0)
  ;; Function 964
  ;; Initial table slot: 422
  (func $fn_964 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i32 i64)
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
      local.set 2
      local.get 3
      i64.load offset=8 align=4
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
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i64.const -4294967296
        i64.lt_u
        local.set 2
        i64.const 12884901888
        local.set 5
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          br_if 1 (;@2;)
          local.get 1
          i32.wrap_i64
          i32.load16_u offset=6
          local.tee 2
          i32.const 21
          i32.sub
          i32.const 65535
          i32.and
          i32.const 11
          i32.gt_u
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=16
          i32.load offset=68
          local.get 2
          i32.const 24
          i32.mul
          i32.add
          i32.load offset=4
          local.set 2
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_52
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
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
    local.get 2
    i32.store offset=4
    local.get 3
    local.get 5
    i64.store offset=8 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i64.const 0)
  ;; Function 965
  ;; Initial table slot: 421
  (func $fn_965 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i64)
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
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
        i32.load offset=12
        local.set 2
        local.get 3
        i32.load offset=16
        local.set 4
        local.get 3
        i32.load offset=20
        local.set 5
        local.get 3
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
        call $fn_482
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
      local.get 5
      local.get 2
      global.get 1
      select
      local.tee 5
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      global.get 1
      select
      select
      local.set 1
      local.get 5
      i32.eqz
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 0
          local.get 0
          local.get 4
          call $fn_740
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 1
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
    i32.store offset=16
    local.get 3
    local.get 5
    i32.store offset=20
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i64.const 0)
  ;; Function 966
  ;; Initial table slot: 420
  (func $fn_966 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64)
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
      local.set 10
      local.get 4
      i32.load offset=28
      local.set 5
      local.get 4
      i64.load offset=32 align=4
      local.set 11
      local.get 4
      i64.load offset=40 align=4
      local.set 12
      local.get 4
      i32.load offset=48
      local.set 7
      local.get 4
      i64.load offset=52 align=4
      local.set 13
      local.get 4
      i64.load offset=60 align=4
      local.set 14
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
        local.tee 7
        global.set 0
        i64.const 12884901888
        local.set 12
        i64.const 12884901888
        local.set 10
        i64.const 25769803776
        local.set 14
        local.get 3
        i64.load
        local.set 13
        local.get 2
        i32.const 2
        i32.ge_s
        local.tee 2
        if (result i64)  ;; label = @3
          local.get 3
          i64.load offset=8
        else
          local.get 10
        end
        local.set 10
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_92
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
        i32.const 1
        local.get 3
        local.get 2
        i32.eqz
        global.get 1
        select
        local.tee 3
        select
        i32.eqz
        br_if 0 (;@2;)
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 7
          local.get 10
          call $via_QTS_bjson_decode_241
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
          local.get 3
          br_if 1 (;@2;)
          local.get 7
          i64.load
          local.tee 10
          i64.const 0
          i64.lt_s
          local.set 3
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    br_if 1 (;@7;)
                    local.get 2
                    call $via_QTS_bjson_decode_94
                    local.tee 3
                    br_if 5 (;@3;)
                    local.get 2
                    i64.load32_u offset=40
                    local.set 11
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 13
                    call $fn_39
                    i32.const 2
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 12
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 12
                    i64.const -4294967296
                    i64.and
                    i64.const 25769803776
                    i64.eq
                    br_if 4 (;@4;)
                    local.get 12
                    i32.wrap_i64
                    local.tee 3
                    i32.load16_u offset=6
                    i32.const 21
                    i32.sub
                    i32.const 65535
                    i32.and
                    i32.const 11
                    i32.le_u
                    local.tee 5
                    if  ;; label = @9
                      local.get 2
                      i32.load16_u offset=6
                      i32.const 25639
                      i32.add
                      i64.load8_u
                      local.set 13
                      local.get 3
                      i32.load offset=32
                      local.tee 5
                      i32.load offset=12
                      i32.load offset=32
                      local.set 4
                      local.get 2
                      i32.load offset=32
                      local.tee 8
                      i32.load offset=12
                      i32.load offset=32
                      local.set 9
                      local.get 3
                      call $via_QTS_bjson_decode_94
                      br_if 6 (;@3;)
                      local.get 10
                      local.get 11
                      local.get 3
                      i64.load32_u offset=40
                      local.tee 11
                      i64.sub
                      i64.gt_s
                      br_if 2 (;@7;)
                      local.get 3
                      i32.load16_u offset=6
                      local.tee 3
                      local.get 2
                      i32.load16_u offset=6
                      i32.ne
                      local.tee 2
                      br_if 3 (;@6;)
                      local.get 11
                      local.get 13
                      i64.shl
                      i32.wrap_i64
                      local.tee 2
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 10
                      local.get 13
                      i64.shl
                      i32.wrap_i64
                      local.get 8
                      i32.load offset=16
                      local.get 9
                      i32.load offset=12
                      i32.add
                      i32.add
                      local.get 5
                      i32.load offset=16
                      local.get 4
                      i32.load offset=12
                      i32.add
                      local.get 2
                      memory.copy
                      br 4 (;@5;)
                    end
                    local.get 7
                    i32.const 8
                    i32.add
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 3
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 2
                    local.get 12
                    call $fn_57
                    i32.const 3
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    br_if 4 (;@4;)
                    local.get 10
                    local.get 11
                    local.get 7
                    i64.load offset=8
                    local.tee 11
                    i64.sub
                    i64.le_s
                    local.tee 2
                    br_if 2 (;@6;)
                  end
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 4
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  i32.const 12831
                  i32.const 0
                  call $fn_51
                  i32.const 4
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
                i32.const 0
                local.set 3
                local.get 10
                i32.wrap_i64
                local.set 2
              end
              loop  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 11
                  local.get 3
                  i64.extend_i32_u
                  i64.le_s
                  local.tee 5
                  br_if 2 (;@5;)
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 5
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 12
                  local.get 3
                  call $fn_164
                  i32.const 5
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
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.eq
                  br_if 5 (;@2;)
                  local.get 2
                  local.get 3
                  i32.add
                  local.set 5
                  local.get 3
                  i32.const 1
                  i32.add
                  local.set 3
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 6
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  local.get 5
                  local.get 10
                  call $via_QTS_bjson_decode_274
                  i32.const 6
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
                  i32.const 0
                  i32.ge_s
                  local.tee 5
                  br_if 1 (;@6;)
                end
              end
              global.get 1
              i32.eqz
              br_if 3 (;@2;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              i64.const 12884901888
              local.set 14
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 7
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          call $via_QTS_bjson_decode_148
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
      local.get 6
      i32.const 8
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 12
        call $fn_20
        i32.const 8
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
    local.get 10
    i64.store offset=20 align=4
    local.get 4
    local.get 5
    i32.store offset=28
    local.get 4
    local.get 11
    i64.store offset=32 align=4
    local.get 4
    local.get 12
    i64.store offset=40 align=4
    local.get 4
    local.get 7
    i32.store offset=48
    local.get 4
    local.get 13
    i64.store offset=52 align=4
    local.get 4
    local.get 14
    i64.store offset=60 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 68
    i32.add
    i32.store
    i64.const 0)
  ;; Function 967
  ;; Initial table slot: 419
  (func $fn_967 (type 7) (param i32 i64) (result i64)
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
        local.get 1
        call $fn_92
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
        local.get 0
        call $via_QTS_bjson_decode_94
        if  ;; label = @3
          i64.const 0
          return
        end
        local.get 0
        i32.load offset=32
        i32.load offset=16
        local.tee 0
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 0
          i64.extend_i32_u
          return
        end
        local.get 0
        f64.convert_i32_u
        i64.reinterpret_f64
        local.tee 1
        i64.const 9218868437227405312
        i64.gt_u
        local.set 0
        i64.const -42949672960
        local.get 1
        i64.const 9221120279990763520
        i64.sub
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
  ;; Function 968
  ;; Initial table slot: 418
  (func $fn_968 (type 7) (param i32 i64) (result i64)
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
        local.get 1
        call $fn_92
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
        local.get 0
        call $via_QTS_bjson_decode_94
        if  ;; label = @3
          i64.const 0
          return
        end
        local.get 0
        i32.load offset=32
        local.tee 2
        i32.load offset=24
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.load offset=20
          local.tee 0
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 0
            i64.extend_i32_u
            return
          end
          i64.const -42949672960
          local.get 0
          f64.convert_i32_u
          i64.reinterpret_f64
          local.tee 1
          i64.const 9221120279990763520
          i64.sub
          local.get 1
          i64.const 9218868437227405312
          i64.gt_u
          select
          return
        end
        local.get 0
        i64.load32_u offset=40
        local.get 0
        i32.load16_u offset=6
        i32.const 25639
        i32.add
        i64.load8_u
        i64.shl
        local.tee 1
        i64.const 2147483648
        i64.add
        i64.const 4294967295
        i64.le_u
        if  ;; label = @3
          local.get 1
          i64.const 4294967295
          i64.and
          return
        end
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
  ;; Function 969
  ;; Initial table slot: 416
  (func $fn_969 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64 i64 i64)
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
      local.set 9
      local.get 4
      i32.load offset=28
      local.set 5
      local.get 4
      i64.load offset=32 align=4
      local.set 10
      local.get 4
      i32.load offset=40
      local.set 8
      local.get 4
      i64.load offset=44 align=4
      local.set 11
      local.get 4
      i32.load offset=52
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        local.tee 2
        i32.const 16
        i32.sub
        local.tee 8
        global.set 0
        i64.const 25769803776
        local.set 11
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_92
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
          call $via_QTS_bjson_decode_94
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
          local.get 6
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            call $fn_132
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
          i32.load offset=40
          local.set 5
          local.get 3
          i64.load
          local.set 9
          local.get 8
          i32.const 8
          i32.add
          local.set 7
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 7
          local.get 9
          call $via_QTS_bjson_decode_241
          i32.const 2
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
          br_if 1 (;@2;)
          local.get 8
          i64.load offset=8
          local.set 9
          local.get 3
          i64.load offset=8
          local.set 10
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 10
          i32.const 1
          call $fn_346
          i32.const 3
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 10
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 10
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 2
          call $via_QTS_bjson_decode_94
          local.set 3
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            block  ;; label = @5
              local.get 3
              br_if 0 (;@5;)
              local.get 9
              local.get 5
              i64.extend_i32_u
              local.get 9
              i64.const 63
              i64.shr_s
              i64.and
              i64.add
              local.tee 9
              i64.const 0
              i64.lt_s
              br_if 0 (;@5;)
              local.get 9
              local.get 2
              i64.load32_u offset=40
              i64.lt_u
              br_if 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 4226
            i32.const 0
            call $fn_51
            i32.const 4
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
          i32.load16_u offset=6
          local.set 2
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i64.const 12884901888
          local.get 1
          local.get 2
          local.get 5
          call $via_QTS_bjson_decode_389
          i32.const 5
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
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
        local.tee 2
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 6
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 10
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
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 7
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 9
          local.get 10
          call $via_QTS_Dump_155
          i32.const 7
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 2
        end
        global.get 1
        i32.eqz
        local.get 2
        i32.const 0
        i32.ge_s
        i32.and
        if  ;; label = @3
          local.get 1
          local.set 11
          br 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 8
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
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
        local.get 8
        i32.const 16
        i32.add
        global.set 0
        local.get 11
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
    local.get 9
    i64.store offset=20 align=4
    local.get 4
    local.get 5
    i32.store offset=28
    local.get 4
    local.get 10
    i64.store offset=32 align=4
    local.get 4
    local.get 8
    i32.store offset=40
    local.get 4
    local.get 11
    i64.store offset=44 align=4
    local.get 4
    local.get 7
    i32.store offset=52
    global.get 2
    global.get 2
    i32.load
    i32.const 56
    i32.add
    i32.store
    i64.const 0)
  ;; Function 970
  ;; Initial table slot: 415
  (func $fn_970 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64 i64)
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
      i32.load offset=32
      local.set 6
      local.get 4
      i64.load offset=36 align=4
      local.set 9
      local.get 4
      i64.load offset=44 align=4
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
        call $fn_92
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
          local.get 6
          call $via_QTS_bjson_decode_94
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
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            call $fn_132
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
          local.get 6
          i64.load32_u offset=40
          local.set 9
          local.get 3
          i64.load
          local.set 10
          local.get 2
          i32.const 8
          i32.add
          local.set 5
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
          local.get 10
          call $via_QTS_bjson_decode_241
          i32.const 2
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
          i64.load offset=8
          local.tee 8
          i64.const 0
          i64.lt_s
          local.set 3
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            if  ;; label = @5
              local.get 8
              local.get 9
              i64.add
              local.tee 8
              i64.const 0
              i64.lt_s
              br_if 2 (;@3;)
            end
            local.get 6
            i64.load32_u offset=40
            local.get 8
            i64.le_u
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 8
            call $via_QTS_Dump_115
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
          br_if 1 (;@2;)
        end
        local.get 8
        i64.const 12884901888
        global.get 1
        select
        local.set 8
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
    local.get 8
    i64.store offset=20 align=4
    local.get 4
    local.get 5
    i32.store offset=28
    local.get 4
    local.get 6
    i32.store offset=32
    local.get 4
    local.get 9
    i64.store offset=36 align=4
    local.get 4
    local.get 10
    i64.store offset=44 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 52
    i32.add
    i32.store
    i64.const 0)
  ;; Function 971
  ;; Initial table slot: 414
  (func $fn_971 (type 7) (param i32 i64) (result i64)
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
        local.get 1
        call $fn_92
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
        local.get 0
        i64.load32_u offset=40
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
  ;; Function 972
  ;; Initial table slot: 438
  (func $fn_972 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64)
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
      i64.load offset=52 align=4
      local.set 13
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
        i32.const 32
        i32.sub
        local.tee 7
        global.set 0
        i64.const 25769803776
        local.set 12
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 33
        call $via_QTS_Eval_45
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 9
      end
      local.get 11
      local.get 9
      i32.eqz
      global.get 1
      select
      local.set 11
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 11
          br_if 1 (;@2;)
          local.get 4
          i32.const 25639
          i32.add
          i32.load8_u
          local.set 11
          local.get 7
          i32.const 8
          i32.add
          local.set 6
          local.get 3
          i64.load
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          local.get 1
          call $via_QTS_bjson_decode_173
          i32.const 1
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
          br_if 1 (;@2;)
          local.get 3
          i64.load offset=8
          local.set 1
          local.get 7
          i64.const 0
          i64.store offset=24
          local.get 7
          i32.const 0
          i32.store offset=20
          local.get 4
          i32.const 27
          i32.le_s
          local.set 6
        end
        block  ;; label = @3
          local.get 6
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 6
            local.get 7
            i32.const 20
            i32.add
            global.get 1
            select
            local.set 6
            global.get 1
            i32.eqz
            local.get 8
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 6
              local.get 1
              call $fn_129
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
            if  ;; label = @5
              local.get 6
              i32.eqz
              br_if 2 (;@3;)
              br 3 (;@2;)
            end
          end
          local.get 6
          local.get 4
          i32.const 29
          i32.le_u
          global.get 1
          select
          local.tee 6
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 6
            local.get 7
            i32.const 24
            i32.add
            global.get 1
            select
            local.set 6
            global.get 1
            i32.eqz
            local.get 8
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 6
              local.get 1
              call $fn_483
              i32.const 3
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
              br_if 2 (;@3;)
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 7
            local.get 1
            call $fn_73
            i32.const 4
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 6
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            br_if 2 (;@2;)
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  i32.const 30
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;)
                end
                local.get 7
                local.get 7
                f64.load
                call $fn_331
                i32.store offset=20
                br 3 (;@3;)
              end
              local.get 7
              local.get 7
              f64.load
              f32.demote_f64
              f32.store offset=20
              br 2 (;@3;)
            end
            local.get 7
            local.get 7
            i64.load
            local.tee 1
            i64.store offset=24
          end
        end
        local.get 2
        local.get 2
        i32.const 3
        i32.ge_s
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
            i64.load offset=16
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_275
            i32.const 5
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          local.get 10
          local.get 2
          i32.const 0
          i32.ne
          global.get 1
          select
          local.set 10
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 9
          i32.load offset=12
          i32.load offset=32
          local.tee 2
          i32.load8_u offset=8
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
          local.get 8
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            call $fn_132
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
          local.get 9
          i64.load32_u offset=20
          local.tee 1
          local.get 7
          i64.load offset=8
          local.tee 13
          i32.const 1
          local.get 11
          i32.shl
          i64.extend_i32_s
          i64.add
          i64.lt_u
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
          local.get 8
          i32.const 7
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 16997
            i32.const 0
            call $fn_51
            i32.const 7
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
        if (result i32)  ;; label = @3
          local.get 9
        else
          local.get 2
          i64.load32_s
          local.get 9
          i32.load offset=16
          local.tee 3
          i64.extend_i32_u
          local.get 1
          i64.add
          i64.lt_s
        end
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 8
          i32.const 8
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 16997
            i32.const 0
            call $fn_23
            i32.const 8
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
          local.get 13
          i32.wrap_i64
          local.get 3
          local.get 2
          i32.load offset=12
          i32.add
          i32.add
          local.set 0
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    i32.const 22
                    i32.sub
                    br_table 0 (;@8;) 0 (;@8;) 1 (;@7;) 1 (;@7;) 2 (;@6;) 2 (;@6;) 3 (;@5;) 3 (;@5;) 1 (;@7;) 2 (;@6;) 3 (;@5;) 4 (;@4;)
                  end
                  local.get 0
                  local.get 7
                  i32.load offset=20
                  i32.store8
                  i64.const 12884901888
                  local.set 12
                  br 5 (;@2;)
                end
                local.get 7
                i32.load offset=20
                local.tee 4
                i32.const 8
                i32.shl
                local.set 2
                local.get 0
                local.get 4
                local.get 4
                i32.const 65280
                i32.and
                i32.const 8
                i32.shr_u
                local.get 2
                i32.or
                i32.const 65535
                i32.and
                local.get 10
                select
                i32.store16 align=1
                i64.const 12884901888
                local.set 12
                br 4 (;@2;)
              end
              local.get 0
              local.get 7
              i32.load offset=20
              local.tee 0
              i32.const 24
              i32.rotr
              i32.const 16711935
              i32.and
              local.set 3
              local.get 0
              local.get 0
              i32.const 16711935
              i32.and
              i32.const 8
              i32.rotr
              local.get 3
              i32.or
              local.get 10
              select
              i32.store align=1
              i64.const 12884901888
              local.set 12
              br 3 (;@2;)
            end
            local.get 7
            i64.load offset=24
            local.tee 1
            i64.const 56
            i64.shl
            local.set 12
            local.get 0
            local.get 1
            local.get 1
            i64.const 8
            i64.shr_u
            i64.const 4278190080
            i64.and
            local.get 1
            i64.const 24
            i64.shr_u
            i64.const 16711680
            i64.and
            i64.or
            local.get 1
            i64.const 40
            i64.shr_u
            i64.const 65280
            i64.and
            local.get 1
            i64.const 56
            i64.shr_u
            i64.or
            i64.or
            local.get 1
            i64.const 16711680
            i64.and
            i64.const 24
            i64.shl
            local.get 1
            i64.const 4278190080
            i64.and
            i64.const 8
            i64.shl
            i64.or
            local.get 12
            local.get 1
            i64.const 65280
            i64.and
            i64.const 40
            i64.shl
            i64.or
            i64.or
            i64.or
            local.get 10
            select
            i64.store align=1
            i64.const 12884901888
            local.set 12
            br 2 (;@2;)
          end
          call $fn_47
          unreachable
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const 32
        i32.add
        global.set 0
        local.get 12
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
    local.get 5
    local.get 13
    i64.store offset=52 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i64.const 0)
  ;; Function 973
  ;; Initial table slot: 437
  (func $fn_973 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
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
      local.set 12
      local.get 5
      i32.load offset=32
      local.set 6
      local.get 5
      i32.load offset=36
      local.set 8
      local.get 5
      i32.load offset=40
      local.set 9
      local.get 5
      i32.load offset=44
      local.set 11
      local.get 5
      i32.load offset=48
      local.set 10
      local.get 5
      i64.load offset=52 align=4
      local.set 13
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
        local.tee 11
        global.set 0
        i64.const 25769803776
        local.set 12
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 33
        call $via_QTS_Eval_45
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 8
      end
      local.get 9
      local.get 8
      i32.eqz
      global.get 1
      select
      local.set 9
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 9
          br_if 1 (;@2;)
          local.get 4
          i32.const 25639
          i32.add
          i32.load8_u
          local.set 9
          local.get 11
          i32.const 8
          i32.add
          local.set 10
          local.get 3
          i64.load
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 10
          local.get 1
          call $via_QTS_bjson_decode_173
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 10
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 10
          br_if 1 (;@2;)
          local.get 2
          i32.const 2
          i32.ge_s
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
          if  ;; label = @4
            local.get 3
            i64.load offset=8
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_275
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          local.get 6
          local.get 2
          i32.const 0
          i32.ne
          global.get 1
          select
          local.set 6
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 8
          i32.load offset=12
          i32.load offset=32
          local.tee 2
          i32.load8_u offset=8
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
          local.get 7
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            call $fn_132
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
          local.get 8
          i64.load32_u offset=20
          local.tee 1
          local.get 11
          i64.load offset=8
          local.tee 13
          i32.const 1
          local.get 9
          i32.shl
          i64.extend_i32_s
          i64.add
          i64.lt_u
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
          local.get 7
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 16997
            i32.const 0
            call $fn_51
            i32.const 4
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
        if (result i32)  ;; label = @3
          local.get 8
        else
          local.get 8
          i32.load offset=16
          local.tee 3
          i64.extend_i32_u
          local.get 1
          i64.add
          local.tee 1
          local.get 2
          i64.load32_s
          i64.gt_s
        end
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 7
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 16997
            i32.const 0
            call $fn_23
            i32.const 5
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
          local.get 13
          i32.wrap_i64
          local.get 3
          local.get 2
          i32.load offset=12
          i32.add
          i32.add
          local.set 2
          local.get 4
          i32.const 22
          i32.sub
          local.set 3
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 3
                                  br_table 12 (;@3;) 0 (;@15;) 1 (;@14;) 2 (;@13;) 3 (;@12;) 4 (;@11;) 5 (;@10;) 7 (;@8;) 8 (;@7;) 9 (;@6;) 10 (;@5;) 11 (;@4;)
                                end
                                local.get 2
                                i64.load8_u
                                local.set 12
                                br 12 (;@2;)
                              end
                              local.get 2
                              i32.load16_u align=1
                              local.tee 0
                              i32.const 8
                              i32.shl
                              local.set 2
                              local.get 0
                              local.get 0
                              i32.const 8
                              i32.shr_u
                              local.get 2
                              i32.or
                              local.get 6
                              select
                              i64.extend_i32_u
                              i64.extend16_s
                              i64.const 4294967295
                              i64.and
                              local.set 12
                              br 11 (;@2;)
                            end
                            local.get 2
                            i32.load16_u align=1
                            local.tee 0
                            i32.const 8
                            i32.shl
                            local.set 2
                            local.get 0
                            local.get 0
                            i32.const 8
                            i32.shr_u
                            local.get 2
                            i32.or
                            local.get 6
                            select
                            i64.extend_i32_u
                            i64.const 65535
                            i64.and
                            local.set 12
                            br 10 (;@2;)
                          end
                          local.get 2
                          i32.load align=1
                          local.tee 0
                          i32.const 24
                          i32.rotr
                          i32.const 16711935
                          i32.and
                          local.set 2
                          local.get 0
                          local.get 0
                          i32.const 16711935
                          i32.and
                          i32.const 8
                          i32.rotr
                          local.get 2
                          i32.or
                          local.get 6
                          select
                          i64.extend_i32_u
                          local.set 12
                          br 9 (;@2;)
                        end
                        local.get 2
                        i32.load align=1
                        local.tee 0
                        i32.const 24
                        i32.rotr
                        i32.const 16711935
                        i32.and
                        local.set 2
                        local.get 0
                        local.get 0
                        i32.const 16711935
                        i32.and
                        i32.const 8
                        i32.rotr
                        local.get 2
                        i32.or
                        local.get 6
                        select
                        local.tee 0
                        i32.const 0
                        i32.ge_s
                        if  ;; label = @11
                          local.get 0
                          i64.extend_i32_u
                          local.set 12
                          br 9 (;@2;)
                        end
                        i64.const -42949672960
                        local.get 0
                        f64.convert_i32_u
                        i64.reinterpret_f64
                        local.tee 1
                        i64.const 9221120279990763520
                        i64.sub
                        local.get 1
                        i64.const 9218868437227405312
                        i64.gt_u
                        select
                        local.set 12
                        br 8 (;@2;)
                      end
                      local.get 2
                      i64.load align=1
                      local.tee 1
                      i64.const 56
                      i64.shl
                      local.set 12
                      local.get 1
                      local.get 1
                      i64.const 8
                      i64.shr_u
                      i64.const 4278190080
                      i64.and
                      local.get 1
                      i64.const 24
                      i64.shr_u
                      i64.const 16711680
                      i64.and
                      i64.or
                      local.get 1
                      i64.const 40
                      i64.shr_u
                      i64.const 65280
                      i64.and
                      local.get 1
                      i64.const 56
                      i64.shr_u
                      i64.or
                      i64.or
                      local.get 1
                      i64.const 16711680
                      i64.and
                      i64.const 24
                      i64.shl
                      local.get 1
                      i64.const 4278190080
                      i64.and
                      i64.const 8
                      i64.shl
                      i64.or
                      local.get 12
                      local.get 1
                      i64.const 65280
                      i64.and
                      i64.const 40
                      i64.shl
                      i64.or
                      i64.or
                      i64.or
                      local.tee 12
                      local.get 6
                      select
                      local.set 1
                    end
                    global.get 1
                    i32.eqz
                    local.get 7
                    i32.const 6
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 1
                      call $fn_412
                      i32.const 6
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 12
                    end
                    global.get 1
                    i32.eqz
                    br_if 6 (;@2;)
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    i64.load align=1
                    local.tee 1
                    i64.const 56
                    i64.shl
                    local.set 12
                    local.get 1
                    local.get 1
                    i64.const 8
                    i64.shr_u
                    i64.const 4278190080
                    i64.and
                    local.get 1
                    i64.const 24
                    i64.shr_u
                    i64.const 16711680
                    i64.and
                    i64.or
                    local.get 1
                    i64.const 40
                    i64.shr_u
                    i64.const 65280
                    i64.and
                    local.get 1
                    i64.const 56
                    i64.shr_u
                    i64.or
                    i64.or
                    local.get 1
                    i64.const 16711680
                    i64.and
                    i64.const 24
                    i64.shl
                    local.get 1
                    i64.const 4278190080
                    i64.and
                    i64.const 8
                    i64.shl
                    i64.or
                    local.get 12
                    local.get 1
                    i64.const 65280
                    i64.and
                    i64.const 40
                    i64.shl
                    i64.or
                    i64.or
                    i64.or
                    local.tee 12
                    local.get 6
                    select
                    local.set 1
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 7
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    call $fn_521
                    i32.const 7
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 12
                  end
                  global.get 1
                  i32.eqz
                  br_if 5 (;@2;)
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i32.load16_u align=1
                  local.tee 0
                  i32.const 8
                  i32.shl
                  local.set 2
                  i64.const -42949672960
                  local.get 0
                  local.get 0
                  i32.const 8
                  i32.shr_u
                  local.get 2
                  i32.or
                  local.get 6
                  select
                  i32.const 65535
                  i32.and
                  call $fn_246
                  i64.reinterpret_f64
                  local.tee 1
                  i64.const 9221120279990763520
                  i64.sub
                  local.get 1
                  i64.const 9223372036854775807
                  i64.and
                  i64.const 9218868437227405312
                  i64.gt_u
                  select
                  local.set 12
                  br 5 (;@2;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.load align=1
                local.tee 0
                i32.const 24
                i32.rotr
                i32.const 16711935
                i32.and
                local.set 2
                i64.const -42949672960
                local.get 0
                local.get 0
                i32.const 16711935
                i32.and
                i32.const 8
                i32.rotr
                local.get 2
                i32.or
                local.get 6
                select
                f32.reinterpret_i32
                f64.promote_f32
                i64.reinterpret_f64
                local.tee 1
                i64.const 9221120279990763520
                i64.sub
                local.get 1
                i64.const 9223372036854775807
                i64.and
                i64.const 9218868437227405312
                i64.gt_u
                select
                local.set 12
                br 4 (;@2;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i64.load align=1
              local.tee 1
              i64.const 56
              i64.shl
              local.set 12
              i64.const -42949672960
              local.get 1
              local.get 1
              i64.const 8
              i64.shr_u
              i64.const 4278190080
              i64.and
              local.get 1
              i64.const 24
              i64.shr_u
              i64.const 16711680
              i64.and
              i64.or
              local.get 1
              i64.const 40
              i64.shr_u
              i64.const 65280
              i64.and
              local.get 1
              i64.const 56
              i64.shr_u
              i64.or
              i64.or
              local.get 1
              i64.const 16711680
              i64.and
              i64.const 24
              i64.shl
              local.get 1
              i64.const 4278190080
              i64.and
              i64.const 8
              i64.shl
              i64.or
              local.get 12
              local.get 1
              i64.const 65280
              i64.and
              i64.const 40
              i64.shl
              i64.or
              i64.or
              i64.or
              local.get 6
              select
              local.tee 1
              i64.const 9221120279990763520
              i64.sub
              local.get 1
              i64.const 9223372036854775807
              i64.and
              i64.const 9218868437227405312
              i64.gt_u
              select
              local.set 12
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            call $fn_47
            unreachable
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i64.load8_s
          i64.const 4294967295
          i64.and
          local.set 12
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 11
        i32.const 16
        i32.add
        global.set 0
        local.get 12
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
    local.get 12
    i64.store offset=24 align=4
    local.get 5
    local.get 6
    i32.store offset=32
    local.get 5
    local.get 8
    i32.store offset=36
    local.get 5
    local.get 9
    i32.store offset=40
    local.get 5
    local.get 11
    i32.store offset=44
    local.get 5
    local.get 10
    i32.store offset=48
    local.get 5
    local.get 13
    i64.store offset=52 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i64.const 0)
  ;; Function 974
  ;; Initial table slot: 436
  (func $fn_974 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i32 i32 i32)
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
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=12
      local.set 3
      local.get 2
      i32.load offset=16
      local.set 4
      local.get 2
      i32.load offset=20
      local.set 5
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
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_484
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 3
      end
      i64.const 25769803776
      local.get 4
      local.get 3
      global.get 1
      select
      local.tee 4
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if (result i64)  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          call $fn_639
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
          local.get 6
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            call $via_QTS_bjson_decode_148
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
        if (result i64)  ;; label = @3
          local.get 1
        else
          local.get 3
          i32.load offset=32
          i32.load offset=16
          local.tee 0
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 0
            i64.extend_i32_u
            return
          end
          local.get 0
          f64.convert_i32_u
          i64.reinterpret_f64
          local.tee 1
          i64.const 9218868437227405312
          i64.gt_u
          local.set 0
          i64.const -42949672960
          local.get 1
          i64.const 9221120279990763520
          i64.sub
          local.get 0
          select
        end
      else
        local.get 1
      end
      global.get 1
      i32.eqz
      local.get 4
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
    local.get 3
    i32.store offset=12
    local.get 2
    local.get 4
    i32.store offset=16
    local.get 2
    local.get 5
    i32.store offset=20
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i64.const 0)
  ;; Function 975
  ;; Initial table slot: 435
  (func $fn_975 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i32 i32 i32)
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
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=12
      local.set 3
      local.get 2
      i32.load offset=16
      local.set 4
      local.get 2
      i32.load offset=20
      local.set 5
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
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_484
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 3
      end
      i64.const 25769803776
      local.get 4
      local.get 3
      global.get 1
      select
      local.tee 4
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if (result i64)  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          call $fn_639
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
          local.get 6
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            call $via_QTS_bjson_decode_148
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
        if (result i64)  ;; label = @3
          local.get 1
        else
          local.get 3
          i32.load offset=32
          local.tee 0
          i32.load offset=24
          if  ;; label = @4
            local.get 0
            i32.load offset=12
            i32.load offset=32
            i32.load
            local.get 0
            i32.load offset=16
            i32.sub
            local.tee 0
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 0
              i64.extend_i32_u
              return
            end
            i64.const -42949672960
            local.get 0
            f64.convert_i32_u
            i64.reinterpret_f64
            local.tee 1
            i64.const 9221120279990763520
            i64.sub
            local.get 1
            i64.const 9218868437227405312
            i64.gt_u
            select
            return
          end
          local.get 0
          i32.load offset=20
          local.tee 0
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 0
            i64.extend_i32_u
            return
          end
          i64.const -42949672960
          local.get 0
          f64.convert_i32_u
          i64.reinterpret_f64
          local.tee 1
          i64.const 9221120279990763520
          i64.sub
          local.get 1
          i64.const 9218868437227405312
          i64.gt_u
          select
        end
      else
        local.get 1
      end
      global.get 1
      i32.eqz
      local.get 4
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
    local.get 3
    i32.store offset=12
    local.get 2
    local.get 4
    i32.store offset=16
    local.get 2
    local.get 5
    i32.store offset=20
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i64.const 0)
  ;; Function 976
  ;; Initial table slot: 434
  (func $fn_976 (type 7) (param i32 i64) (result i64)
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
        local.get 1
        call $fn_484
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
        local.get 0
        i32.load offset=32
        i32.load offset=12
        local.tee 0
        i32.load
        i32.const 1
        i32.add
        local.set 2
        local.get 0
        local.get 2
        i32.store
        local.get 0
        i64.extend_i32_u
        i64.const -4294967296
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
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i64.const 0)
  ;; Function 977
  ;; Initial table slot: 168
  (func $fn_977 (type 18) (param i32 i64 i32)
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
      local.tee 6
      i32.load
      local.set 0
      local.get 6
      i64.load offset=4 align=4
      local.set 1
      local.get 6
      i32.load offset=12
      local.set 2
      local.get 6
      i32.load offset=16
      local.set 3
      local.get 6
      i32.load offset=20
      local.set 5
      local.get 6
      i32.load offset=24
      local.set 7
      local.get 6
      i32.load offset=28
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
          local.tee 5
          i32.load16_u offset=6
          i32.const 59
          i32.ne
          br_if 1 (;@2;)
          local.get 5
          i32.load offset=32
          local.tee 7
          i32.eqz
          br_if 1 (;@2;)
          local.get 7
          i32.const 16
          i32.add
          local.set 5
          local.get 7
          i32.const 12
          i32.add
          local.set 6
        end
        loop  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            local.get 5
            i32.load
            local.tee 5
            i32.ne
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
              local.get 5
              i64.load offset=16
              local.tee 1
              i64.const -12884901888
              i64.ge_u
              local.set 3
            end
            local.get 3
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 3
              local.get 1
              i32.wrap_i64
              global.get 1
              select
              local.set 3
              global.get 1
              i32.eqz
              local.get 4
              i32.eqz
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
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
              i64.load offset=24
              local.tee 1
              i64.const -12884901888
              i64.ge_u
              local.set 3
            end
            local.get 3
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 3
              local.get 1
              i32.wrap_i64
              global.get 1
              select
              local.set 3
              global.get 1
              i32.eqz
              local.get 4
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
                local.get 2
                call_indirect (type 0)
                i32.const 1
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
              i64.load offset=32
              local.tee 1
              i64.const -12884901888
              i64.ge_u
              local.set 3
            end
            local.get 3
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 3
              local.get 1
              i32.wrap_i64
              global.get 1
              select
              local.set 3
              global.get 1
              i32.eqz
              local.get 4
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
                local.get 2
                call_indirect (type 0)
                i32.const 2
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
              i64.load offset=40
              local.tee 1
              i64.const -12884901888
              i64.ge_u
              local.set 3
            end
            local.get 3
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 3
              local.get 1
              i32.wrap_i64
              global.get 1
              select
              local.set 3
              global.get 1
              i32.eqz
              local.get 4
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
                local.get 2
                call_indirect (type 0)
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
          local.get 7
          i32.load offset=8
          local.tee 5
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
          local.get 2
          call_indirect (type 0)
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
    local.get 6
    i32.store offset=28
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store)
  ;; Function 978
  ;; Initial table slot: 167
  (func $fn_978 (type 10) (param i32 i64)
    (local i32 i32)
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
      local.tee 2
      i32.load
      local.set 0
      local.get 2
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
          local.tee 2
          i32.load16_u offset=6
          i32.const 59
          i32.ne
          br_if 1 (;@2;)
          local.get 2
          i32.load offset=32
          local.tee 2
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_648
          i32.const 0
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
    local.get 2
    i32.store offset=4
    global.get 2
    global.get 2
    i32.load
    i32.const 8
    i32.add
    i32.store)
  ;; Function 979
  ;; Initial table slot: 166
  (func $fn_979 (type 18) (param i32 i64 i32)
    (local i32)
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
      i64.load offset=4 align=4
      local.set 1
      local.get 2
      i32.load offset=12
      local.set 2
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
        local.get 1
        local.get 2
        i32.const 57
        call $fn_781
        i32.const 0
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
    i64.store offset=4 align=4
    local.get 3
    local.get 2
    i32.store offset=12
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store)
  ;; Function 980
  ;; Initial table slot: 165
  (func $fn_980 (type 10) (param i32 i64)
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
        local.get 1
        i32.const 57
        call $fn_782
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
    i64.store offset=4 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store)
  ;; Function 981
  ;; Initial table slot: 163
  (func $fn_981 (type 10) (param i32 i64)
    (local i32 i32)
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
      local.tee 2
      i32.load
      local.set 0
      local.get 2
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
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.wrap_i64
        i32.load offset=32
        local.set 2
      end
      local.get 2
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      i32.const 0
      global.get 1
      i32.eqz
      local.get 3
      i32.eqz
      i32.or
      select
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_253
        i32.const 0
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
    local.get 2
    i32.store offset=4
    global.get 2
    global.get 2
    i32.load
    i32.const 8
    i32.add
    i32.store)
  ;; Function 982
  ;; Initial table slot: 161
  (func $fn_982 (type 10) (param i32 i64)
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
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i64.load offset=4 align=4
      local.set 1
      local.get 2
      i32.load offset=12
      local.set 4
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
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.wrap_i64
        i32.load offset=32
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
        if  ;; label = @3
          local.get 4
          i32.load offset=8
          local.set 2
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_685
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
          local.get 4
          i64.load
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_35
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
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
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 2
          local.get 4
          local.get 0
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
    local.get 4
    i32.store offset=12
    local.get 3
    local.get 2
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store)
  ;; Function 983
  ;; Initial table slot: 160
  (func $fn_983 (type 18) (param i32 i64 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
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
      i64.load offset=4 align=4
      local.set 1
      local.get 5
      i32.load offset=12
      local.set 2
      local.get 5
      i32.load offset=16
      local.set 3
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
      i32.load offset=32
      local.set 9
      local.get 5
      i32.load offset=36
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
          local.tee 6
          i32.load16_u offset=6
          i32.const 51
          i32.ne
          br_if 1 (;@2;)
          local.get 6
          i32.load offset=32
          local.tee 9
          i32.eqz
          local.tee 7
          br_if 1 (;@2;)
          local.get 9
          i32.const 4
          i32.add
          local.set 5
        end
        loop  ;; label = @3
          local.get 7
          local.get 8
          i32.const 2
          i32.ne
          global.get 1
          select
          local.tee 7
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              local.get 8
              i32.const 3
              i32.shl
              i32.add
              local.tee 7
              local.set 6
            end
            loop  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                i32.load offset=4
                local.tee 6
                local.get 7
                i32.ne
                local.set 3
              end
              local.get 3
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i64.load offset=8
                  local.tee 1
                  i64.const -12884901888
                  i64.ge_u
                  local.set 3
                end
                local.get 3
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 3
                  local.get 1
                  i32.wrap_i64
                  global.get 1
                  select
                  local.set 3
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.eqz
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 2
                    call_indirect (type 0)
                    i32.const 0
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i64.load offset=16
                  local.tee 1
                  i64.const -12884901888
                  i64.ge_u
                  local.set 3
                end
                local.get 3
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 3
                  local.get 1
                  i32.wrap_i64
                  global.get 1
                  select
                  local.set 3
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 1
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 2
                    call_indirect (type 0)
                    i32.const 1
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i64.load offset=24
                  local.tee 1
                  i64.const -12884901888
                  i64.lt_u
                  local.tee 3
                  br_if 2 (;@5;)
                  local.get 1
                  i32.wrap_i64
                  local.set 3
                end
                global.get 1
                i32.eqz
                local.get 4
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 3
                  local.get 2
                  call_indirect (type 0)
                  i32.const 2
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
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 8
              i32.const 1
              i32.add
              local.set 8
              br 2 (;@3;)
            end
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 9
          i64.load offset=24
          local.tee 1
          i64.const -12884901888
          i64.lt_u
          br_if 1 (;@2;)
          local.get 1
          i32.wrap_i64
          local.set 7
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 7
          local.get 2
          call_indirect (type 0)
          i32.const 3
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
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    local.get 4
    local.get 6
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
    local.get 4
    local.get 5
    i32.store offset=36
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store)
  ;; Function 984
  ;; Initial table slot: 159
  (func $fn_984 (type 10) (param i32 i64)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i64.load offset=4 align=4
      local.set 1
      local.get 3
      i32.load offset=12
      local.set 4
      local.get 3
      i32.load offset=16
      local.set 5
      local.get 3
      i32.load offset=20
      local.set 6
      local.get 3
      i32.load offset=24
      local.set 7
      local.get 3
      i32.load offset=28
      local.set 8
      local.get 3
      i32.load offset=32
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
          local.tee 5
          i32.load16_u offset=6
          i32.const 51
          i32.ne
          br_if 1 (;@2;)
          local.get 5
          i32.load offset=32
          local.tee 6
          i32.eqz
          local.tee 4
          br_if 1 (;@2;)
          local.get 6
          i32.const 4
          i32.add
          local.set 8
        end
        loop  ;; label = @3
          local.get 4
          local.get 7
          i32.const 2
          i32.ne
          global.get 1
          select
          local.tee 4
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 8
              local.get 7
              i32.const 3
              i32.shl
              local.tee 4
              i32.add
              local.tee 3
              i32.load offset=4
              local.set 5
            end
            loop  ;; label = @5
              local.get 4
              local.get 3
              local.get 5
              i32.ne
              global.get 1
              select
              local.tee 4
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  i32.load offset=4
                  local.set 4
                end
                global.get 1
                i32.eqz
                local.get 2
                i32.eqz
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 5
                  call $via_QTS_Eval_324
                  i32.const 0
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  local.set 5
                  br 2 (;@5;)
                end
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 7
              i32.const 1
              i32.add
              local.set 7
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
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_35
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 16
          i32.add
          local.set 4
          local.get 0
          i32.load offset=4
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 2
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 4
          local.get 6
          local.get 0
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
    local.get 3
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store)
  ;; Function 985
  ;; Initial table slot: 214
  (func $fn_985 (type 2) (param i32 i64 i32 i32) (result i64)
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
      local.set 6
      local.get 4
      i64.load offset=28 align=4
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
        block  ;; label = @3
          local.get 3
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
          local.get 5
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 2
            local.get 1
            call $fn_247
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
          if  ;; label = @4
            local.get 1
            i64.const -4294967296
            i64.and
            local.tee 6
            i64.const 25769803776
            i64.eq
            local.tee 3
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
            call $fn_104
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 6
          end
          block  ;; label = @4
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
            if  ;; label = @5
              local.get 2
              i64.load
              local.set 7
              br 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 6
              i32.const 134
              local.get 1
              i32.const 7
              call $fn_31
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
              local.get 2
              i64.load
              local.set 7
              local.get 3
              i32.const 0
              i32.lt_s
              local.tee 3
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 6
              i32.const 132
              local.get 7
              i32.const 7
              call $fn_31
              i32.const 4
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
              local.tee 3
              if  ;; label = @6
                i64.const 12884901888
                local.set 1
                br 2 (;@4;)
              end
              local.get 2
              i64.load offset=8
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 5
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 6
              i32.const 133
              local.get 1
              i32.const 7
              call $fn_31
              i32.const 5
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
              i32.ge_s
              if  ;; label = @6
                local.get 6
                local.set 1
                br 4 (;@2;)
              end
              i64.const 12884901888
              local.set 7
              i64.const 12884901888
              local.set 1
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
            local.get 2
            i64.load offset=8
            local.set 7
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 7
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 7
            call $fn_20
            i32.const 7
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 5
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
          global.get 1
          i32.eqz
          local.get 5
          i32.const 9
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 6
            call $fn_20
            i32.const 9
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
        i32.const 16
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
    local.get 6
    i64.store offset=20 align=4
    local.get 4
    local.get 7
    i64.store offset=28 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i64.const 0)
  ;; Function 986
  ;; Initial table slot: 213
  (func $fn_986 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64 i64 i64 i64 i64 i64)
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
      local.set 9
      local.get 4
      i32.load offset=36
      local.set 6
      local.get 4
      i64.load offset=40 align=4
      local.set 10
      local.get 4
      i64.load offset=48 align=4
      local.set 11
      local.get 4
      i64.load offset=56 align=4
      local.set 12
      local.get 4
      i64.load offset=64 align=4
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 48
        i32.sub
        local.tee 2
        global.set 0
        local.get 1
        i64.const -4294967297
        i64.le_u
        local.set 6
      end
      block  ;; label = @2
        local.get 6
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
            local.set 10
            br 2 (;@2;)
          end
        end
        local.get 6
        local.get 2
        i32.const 32
        i32.add
        global.get 1
        select
        local.set 6
        global.get 1
        i32.eqz
        local.get 5
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          local.get 1
          call $fn_247
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 10
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 10
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          local.tee 6
          br_if 1 (;@2;)
          i64.const 12884901888
          local.set 9
          i64.const 12884901888
          local.set 11
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 132
          local.get 1
          i32.const 0
          call $fn_25
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 12
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 12
          i64.const -4294967296
          i64.and
          local.tee 7
          i64.const 25769803776
          i64.eq
          local.set 6
        end
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.const 1
            local.get 6
            select
            i32.eqz
            br_if 0 (;@4;)
            global.get 1
            i32.eqz
            local.get 5
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 12
              call $fn_80
              i32.const 3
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
              br_if 1 (;@4;)
              local.get 3
              i64.load
              local.set 9
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 9
              i32.const 0
              call $fn_198
              i32.const 4
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 9
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 9
              i64.const -4294967296
              i64.and
              local.tee 7
              i64.const 25769803776
              i64.eq
              local.tee 3
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 5
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 9
              i32.const 110
              local.get 9
              i32.const 0
              call $fn_25
              i32.const 5
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 11
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 11
              i64.const -4294967296
              i64.and
              local.tee 7
              i64.const 25769803776
              i64.eq
              local.tee 3
              br_if 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 3
              local.get 2
              i32.const 20
              i32.add
              global.get 1
              select
              local.set 3
              global.get 1
              i32.eqz
              local.get 5
              i32.const 6
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 9
                local.get 11
                local.get 3
                call $fn_58
                i32.const 6
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 7
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.get 7
                i64.store offset=24
                local.get 7
                i64.const -4294967296
                i64.and
                local.tee 7
                i64.const 25769803776
                i64.eq
                local.tee 3
                br_if 2 (;@4;)
                local.get 2
                i32.load offset=20
                br_if 3 (;@3;)
                local.get 2
                i32.const 24
                i32.add
                local.set 3
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 7
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 12
                local.get 1
                i32.const 1
                local.get 3
                call $fn_29
                i32.const 7
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 7
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i64.load offset=24
                local.set 13
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 8
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 13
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
              if  ;; label = @6
                local.get 7
                i64.const -4294967296
                i64.and
                local.tee 13
                i64.const 25769803776
                i64.ne
                local.set 3
              end
              local.get 3
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 3
                local.get 2
                i32.const 32
                i32.add
                global.get 1
                select
                local.set 3
                global.get 1
                i32.eqz
                local.get 5
                i32.const 9
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 7
                  i32.const 131
                  i32.const 2
                  local.get 3
                  call $fn_318
                  i32.const 9
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 7
                end
                global.get 1
                i32.eqz
                local.get 5
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 7
                  call $via_QTS_Dump_272
                  i32.const 10
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 3
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  i32.eqz
                  local.tee 3
                  br_if 2 (;@5;)
                end
              end
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 11
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 9
              i32.const 1
              call $fn_69
              i32.const 11
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 3
            end
          end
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
            i64.store offset=8
            local.get 2
            i32.const 8
            i32.add
            local.set 3
            local.get 2
            i64.load offset=40
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 12
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            i64.const 12884901888
            i32.const 1
            local.get 3
            call $fn_29
            i32.const 12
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
            local.get 2
            i64.load offset=8
            local.set 7
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 13
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 7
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
          if  ;; label = @4
            local.get 10
            local.get 1
            local.get 1
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            local.tee 3
            select
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 14
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_20
            i32.const 14
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          local.get 10
          i64.const 25769803776
          local.get 10
          local.get 3
          select
          global.get 1
          select
          local.set 10
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 15
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 12
          call $fn_20
          i32.const 15
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 16
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 11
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
        local.get 5
        i32.const 17
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 9
          call $fn_20
          i32.const 17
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
          i64.load offset=32
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 18
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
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
        if  ;; label = @3
          local.get 2
          i64.load offset=40
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 19
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 19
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
    local.get 7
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
    local.get 11
    i64.store offset=48 align=4
    local.get 4
    local.get 12
    i64.store offset=56 align=4
    local.get 4
    local.get 13
    i64.store offset=64 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 72
    i32.add
    i32.store
    i64.const 0)
  ;; Function 987
  ;; Initial table slot: 212
  (func $fn_987 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64)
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
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i64.load offset=4 align=4
      local.set 1
      local.get 5
      i32.load offset=12
      local.set 2
      local.get 5
      i32.load offset=16
      local.set 3
      local.get 5
      i32.load offset=20
      local.set 6
      local.get 5
      i64.load offset=24 align=4
      local.set 8
      local.get 5
      i32.load offset=32
      local.set 7
      local.get 5
      i64.load offset=36 align=4
      local.set 9
      local.get 5
      i32.load offset=44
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
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 6
        global.set 0
        local.get 1
        i64.const -4294967297
        i64.le_u
        local.set 7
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
          local.get 4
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
            local.set 1
            br 2 (;@2;)
          end
        end
        local.get 7
        local.get 6
        i32.const 16
        i32.add
        global.get 1
        select
        local.set 7
        global.get 1
        i32.eqz
        local.get 4
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 7
          local.get 1
          call $fn_247
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 9
        end
        global.get 1
        if (result i32)  ;; label = @3
          local.get 5
        else
          local.get 9
          i64.const -4294967296
          i64.and
          local.tee 1
          i64.const 25769803776
          i64.ne
        end
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            i64.load
            local.set 1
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
          local.get 4
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            i64.const 12884901888
            local.get 2
            local.get 3
            call $fn_29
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
            local.get 6
            local.get 1
            i64.store offset=8
            local.get 7
            local.set 3
            local.get 1
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            if (result i32)  ;; label = @5
              local.get 0
              i32.load offset=16
              local.tee 2
              i64.load offset=136
              local.set 1
              local.get 2
              i64.const 17179869184
              i64.store offset=136
              local.get 6
              local.get 1
              i64.store offset=8
              local.get 3
              i32.const 8
              i32.or
            else
              local.get 3
            end
            i64.load
            local.set 1
            local.get 6
            i32.const 8
            i32.add
            local.set 2
          end
          global.get 1
          i32.eqz
          local.get 4
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            i64.const 12884901888
            i32.const 1
            local.get 2
            call $fn_29
            i32.const 3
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
            local.get 6
            i64.load offset=16
            local.set 8
          end
          global.get 1
          i32.eqz
          local.get 4
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 8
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
            local.get 6
            i64.load offset=24
            local.set 8
          end
          global.get 1
          i32.eqz
          local.get 4
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 8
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
            local.get 6
            i64.load offset=8
            local.set 8
          end
          global.get 1
          i32.eqz
          local.get 4
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 8
            call $fn_20
            i32.const 6
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.const 2
          i32.eq
          local.get 2
          local.get 1
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          global.get 1
          select
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 4
            i32.const 7
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 9
              call $fn_20
              i32.const 7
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
          local.get 4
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
        end
        local.get 1
        local.get 9
        global.get 1
        select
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
    local.get 6
    i32.store offset=20
    local.get 4
    local.get 8
    i64.store offset=24 align=4
    local.get 4
    local.get 7
    i32.store offset=32
    local.get 4
    local.get 9
    i64.store offset=36 align=4
    local.get 4
    local.get 5
    i32.store offset=44
    global.get 2
    global.get 2
    i32.load
    i32.const 48
    i32.add
    i32.store
    i64.const 0)
  ;; Function 988
  ;; Initial table slot: 77
  (func $fn_988 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64 i64 i64 i64)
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
      local.set 12
      local.get 6
      i32.load offset=48
      local.set 9
      local.get 6
      i64.load offset=52 align=4
      local.set 13
      local.get 6
      i64.load offset=60 align=4
      local.set 14
      local.get 6
      i64.load offset=68 align=4
      local.set 15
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
        i32.const 32
        i32.sub
        local.tee 2
        global.set 0
        local.get 5
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_275
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.get 5
        i64.load offset=16
        local.tee 13
        i64.store offset=24
        local.get 5
        i64.load offset=32
        local.set 15
        local.get 5
        i64.load offset=24
        local.set 14
        local.get 2
        i32.const 20
        i32.add
        local.set 9
        local.get 5
        i64.load offset=8
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 9
        local.get 1
        call $fn_129
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 9
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.const 1
          local.get 9
          select
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 7
              br_if 1 (;@4;)
              local.get 5
              i64.const 4294967297
              i64.store
              local.get 4
              i32.const 3
              i32.and
              local.tee 5
              i32.const 1
              i32.eq
              local.set 7
            end
            block  ;; label = @5
              local.get 7
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 1
                i64.const 25769803776
                global.get 1
                select
                local.set 1
                global.get 1
                i32.eqz
                local.get 8
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  call $fn_104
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
                if  ;; label = @7
                  local.get 10
                  i64.const 25769803776
                  i64.eq
                  br_if 5 (;@2;)
                  i32.const 17851
                  i32.const 18294
                  local.get 4
                  i32.const 4
                  i32.and
                  local.tee 4
                  select
                  local.set 7
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 3
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 7
                  call $fn_201
                  i32.const 3
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 12
                end
                block  ;; label = @7
                  global.get 1
                  i32.const 1
                  local.get 7
                  local.get 12
                  i64.const 25769803776
                  i64.eq
                  global.get 1
                  select
                  local.tee 7
                  select
                  i32.eqz
                  br_if 0 (;@7;)
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 4
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 10
                    i32.const 141
                    local.get 12
                    i32.const 7
                    call $fn_31
                    i32.const 4
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 7
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 7
                    i32.const 0
                    i32.lt_s
                    br_if 1 (;@7;)
                    local.get 3
                    i64.load
                    local.tee 12
                    i64.const -38654705664
                    i64.ge_u
                    if  ;; label = @9
                      local.get 12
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
                    i32.const 142
                    i32.const 68
                    local.get 4
                    select
                    local.set 3
                  end
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 5
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 10
                    local.get 3
                    local.get 12
                    i32.const 7
                    call $fn_31
                    i32.const 5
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
                    i32.const 0
                    i32.ge_s
                    local.tee 3
                    br_if 3 (;@5;)
                  end
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 6
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 10
                  call $fn_20
                  i32.const 6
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
                local.get 3
                i64.load
                local.tee 10
                i64.const -38654705664
                i64.lt_u
                local.tee 3
                br_if 1 (;@5;)
                local.get 10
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
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.load offset=20
              local.set 3
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 7
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 13
              local.get 3
              local.get 10
              i32.const 7
              call $fn_197
              i32.const 7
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
              local.tee 3
              br_if 2 (;@3;)
              i64.const 25769803776
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 8
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 15
              i32.const -1
              call $fn_486
              i32.const 8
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
              i32.eqz
              br_if 1 (;@4;)
              local.get 5
              i32.const 2
              i32.eq
              local.set 3
            end
            block  ;; label = @5
              local.get 3
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 8
                i32.const 9
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 13
                  call $fn_643
                  i32.const 9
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
                  local.get 2
                  local.get 10
                  i64.store offset=8
                  local.get 10
                  i64.const 25769803776
                  i64.eq
                  br_if 5 (;@2;)
                  local.get 2
                  i32.const 8
                  i32.add
                  local.set 3
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 14
                  i64.const 12884901888
                  i32.const 1
                  local.get 3
                  call $fn_29
                  i32.const 10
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
                  local.get 2
                  i64.load offset=8
                  local.set 10
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 11
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 10
                  call $fn_20
                  i32.const 11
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
              local.get 3
              local.get 2
              i32.const 24
              i32.add
              global.get 1
              select
              local.set 3
              global.get 1
              i32.eqz
              local.get 8
              i32.const 12
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 14
                i64.const 12884901888
                i32.const 1
                local.get 3
                call $fn_29
                i32.const 12
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 1
              end
            end
            global.get 1
            i32.eqz
            local.get 1
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            i32.and
            br_if 2 (;@2;)
            global.get 1
            i32.eqz
            local.get 8
            i32.const 13
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_20
              i32.const 13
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
            i64.const 12884901888
            local.set 1
            br 2 (;@2;)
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
    local.get 12
    i64.store offset=40 align=4
    local.get 6
    local.get 9
    i32.store offset=48
    local.get 6
    local.get 13
    i64.store offset=52 align=4
    local.get 6
    local.get 14
    i64.store offset=60 align=4
    local.get 6
    local.get 15
    i64.store offset=68 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 76
    i32.add
    i32.store
    i64.const 0)
  ;; Function 989
  ;; Initial table slot: 211
  (func $fn_989 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 144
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
      local.set 9
      local.get 5
      i32.load offset=32
      local.set 7
      local.get 5
      i64.load offset=36 align=4
      local.set 11
      local.get 5
      i64.load offset=44 align=4
      local.set 12
      local.get 5
      i64.load offset=52 align=4
      local.set 13
      local.get 5
      i64.load offset=60 align=4
      local.set 14
      local.get 5
      i64.load offset=68 align=4
      local.set 15
      local.get 5
      i64.load offset=76 align=4
      local.set 16
      local.get 5
      i64.load offset=84 align=4
      local.set 17
      local.get 5
      i64.load offset=92 align=4
      local.set 18
      local.get 5
      i64.load offset=100 align=4
      local.set 19
      local.get 5
      i64.load offset=108 align=4
      local.set 20
      local.get 5
      i64.load offset=116 align=4
      local.set 21
      local.get 5
      i64.load offset=124 align=4
      local.set 22
      local.get 5
      i64.load offset=132 align=4
      local.set 23
      local.get 5
      i32.load offset=140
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
        i32.const 112
        i32.sub
        local.tee 2
        global.set 0
        local.get 2
        i64.const 12884901888
        i64.store offset=80
        local.get 1
        i64.const -4294967297
        i64.le_u
        local.set 7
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
          local.get 6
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
            local.set 14
            br 2 (;@2;)
          end
        end
        local.get 7
        local.get 2
        i32.const 96
        i32.add
        global.get 1
        select
        local.set 7
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 7
          local.get 1
          call $fn_247
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 14
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 14
          i64.const -4294967296
          i64.and
          local.tee 9
          i64.const 25769803776
          i64.eq
          local.tee 7
          br_if 1 (;@2;)
          i64.const 12884901888
          local.set 13
          i64.const 12884901888
          local.set 18
          i64.const 12884901888
          local.set 12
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
          i32.const 132
          local.get 1
          i32.const 0
          call $fn_25
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 20
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 20
          i64.const -4294967296
          i64.and
          local.tee 9
          i64.const 25769803776
          i64.eq
          local.set 7
        end
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.const 1
            local.get 7
            select
            i32.eqz
            br_if 0 (;@4;)
            global.get 1
            i32.eqz
            local.get 6
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 20
              call $fn_80
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 7
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 7
              br_if 1 (;@4;)
              local.get 3
              i64.load
              local.set 9
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 9
              i32.const 0
              call $fn_198
              i32.const 4
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 13
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 13
              i64.const -4294967296
              i64.and
              local.tee 9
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
              global.get 1
              i32.eqz
              local.get 6
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 13
                i32.const 110
                local.get 13
                i32.const 0
                call $fn_25
                i32.const 5
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 18
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 18
                i64.const -4294967296
                i64.and
                local.tee 9
                i64.const 25769803776
                i64.eq
                local.tee 3
                br_if 1 (;@5;)
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 6
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                call $fn_67
                i32.const 6
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 15
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.get 15
                i64.store offset=80
                local.get 15
                i64.const 25769803776
                i64.eq
                local.tee 3
                br_if 1 (;@5;)
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 7
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                call $fn_67
                i32.const 7
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 12
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 12
                i64.const 25769803776
                i64.eq
                local.tee 3
                if  ;; label = @7
                  i64.const 25769803776
                  local.set 12
                  br 3 (;@4;)
                end
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 8
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 12
                i64.const 0
                i64.const 1
                i32.const 7
                call $fn_161
                i32.const 8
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
                br_if 2 (;@4;)
                local.get 2
                i64.load offset=104
                local.tee 16
                local.get 2
                i64.load offset=96
                local.tee 19
                local.get 4
                i32.const 2
                i32.eq
                local.tee 3
                select
                local.set 23
              end
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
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
                      i32.const 9
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 13
                        local.get 18
                        local.get 3
                        call $fn_58
                        i32.const 9
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 9
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 2
                        local.get 9
                        i64.store offset=88
                        local.get 9
                        i64.const -4294967296
                        i64.and
                        local.tee 9
                        i64.const 25769803776
                        i64.eq
                        local.tee 3
                        br_if 6 (;@4;)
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
                      if  ;; label = @10
                        local.get 3
                        local.get 2
                        i32.const 88
                        i32.add
                        global.get 1
                        select
                        local.set 3
                        global.get 1
                        i32.eqz
                        local.get 6
                        i32.const 10
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 20
                          local.get 1
                          i32.const 1
                          local.get 3
                          call $fn_29
                          i32.const 10
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 21
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 2
                          i64.load offset=88
                          local.set 9
                        end
                        global.get 1
                        i32.eqz
                        local.get 6
                        i32.const 11
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 9
                          call $fn_20
                          i32.const 11
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 21
                          i64.const -4294967296
                          i64.and
                          local.tee 9
                          i64.const 25769803776
                          i64.eq
                          local.tee 3
                          br_if 5 (;@6;)
                          local.get 2
                          local.get 12
                          i64.store offset=48
                          local.get 2
                          local.get 23
                          i64.store offset=40
                          local.get 2
                          local.get 15
                          i64.store offset=32
                          local.get 2
                          local.get 22
                          i64.store offset=24
                          local.get 2
                          i64.const 4294967296
                          i64.store offset=16
                          local.get 2
                          i32.const 16
                          i32.add
                          local.set 3
                        end
                        global.get 1
                        i32.eqz
                        local.get 6
                        i32.const 12
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          i32.const 77
                          i32.const 1
                          local.get 4
                          i32.const 5
                          local.get 3
                          call $fn_112
                          i32.const 12
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 11
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 11
                          i64.const 25769803776
                          i64.eq
                          br_if 3 (;@8;)
                          local.get 4
                          i32.const 1
                          i32.eq
                          local.set 7
                        end
                        block  ;; label = @11
                          local.get 7
                          global.get 1
                          i32.const 2
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 17
                            local.get 11
                            global.get 1
                            select
                            local.set 17
                            global.get 1
                            i32.eqz
                            local.get 6
                            i32.const 13
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              i32.const 77
                              i32.const 1
                              i32.const 5
                              i32.const 5
                              local.get 3
                              call $fn_112
                              i32.const 13
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 11
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 11
                              i64.const 25769803776
                              i64.eq
                              local.tee 3
                              br_if 5 (;@8;)
                              br 2 (;@11;)
                            end
                          end
                          block  ;; label = @12
                            local.get 3
                            local.get 4
                            i32.const 2
                            i32.eq
                            global.get 1
                            select
                            local.tee 3
                            global.get 1
                            i32.const 2
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 3
                              local.get 22
                              i32.wrap_i64
                              global.get 1
                              select
                              local.set 3
                              global.get 1
                              i32.eqz
                              local.get 6
                              i32.const 14
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 15
                                local.get 3
                                i64.const 12884901888
                                i32.const 7
                                call $fn_197
                                i32.const 14
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 3
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 3
                                i32.const 0
                                i32.lt_s
                                local.tee 3
                                br_if 8 (;@6;)
                                local.get 19
                                local.tee 9
                                local.set 17
                                local.get 9
                                i64.const -38654705665
                                i64.gt_u
                                local.tee 3
                                br_if 2 (;@12;)
                                br 3 (;@11;)
                              end
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 11
                              local.set 17
                              local.get 16
                              local.tee 9
                              local.set 11
                              local.get 9
                              i64.const -38654705664
                              i64.lt_u
                              local.tee 3
                              br_if 2 (;@11;)
                            end
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 9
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
                        i32.const 15
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 12
                          i32.const 1
                          call $fn_486
                          i32.const 15
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 3
                        end
                        local.get 3
                        local.get 3
                        i32.const 0
                        i32.lt_s
                        global.get 1
                        select
                        local.tee 3
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          global.get 1
                          i32.eqz
                          local.get 6
                          i32.const 16
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 21
                            call $fn_20
                            i32.const 16
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                          end
                          global.get 1
                          i32.eqz
                          local.get 6
                          i32.const 17
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 17
                            call $fn_20
                            i32.const 17
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                          end
                          global.get 1
                          i32.eqz
                          br_if 4 (;@7;)
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 2
                          local.get 11
                          i64.store offset=72
                          local.get 2
                          local.get 17
                          i64.store offset=64
                          local.get 2
                          i32.const -64
                          i32.sub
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
                          local.get 21
                          i32.const 131
                          i32.const 2
                          local.get 3
                          call $fn_318
                          i32.const 18
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 9
                        end
                        global.get 1
                        i32.eqz
                        local.get 6
                        i32.const 19
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 17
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
                        local.get 22
                        local.get 22
                        i64.const 1
                        i64.add
                        global.get 1
                        select
                        local.set 22
                        global.get 1
                        i32.eqz
                        local.get 6
                        i32.const 21
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 9
                          call $via_QTS_Dump_272
                          i32.const 21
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
                          i32.eqz
                          local.tee 3
                          br_if 2 (;@9;)
                          br 5 (;@6;)
                        end
                      end
                    end
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 22
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 12
                      i32.const -1
                      call $fn_486
                      i32.const 22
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
                      i32.lt_s
                      br_if 5 (;@4;)
                      local.get 3
                      i32.eqz
                      br_if 6 (;@3;)
                      local.get 4
                      i32.const 2
                      i32.eq
                      local.set 3
                      local.get 19
                      local.set 1
                    end
                    global.get 1
                    i32.const 2
                    i32.eq
                    local.get 8
                    local.get 3
                    global.get 1
                    select
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      local.get 6
                      i32.const 23
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 15
                        call $fn_643
                        i32.const 23
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 1
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 1
                        i64.const 25769803776
                        i64.eq
                        local.tee 3
                        br_if 6 (;@4;)
                      end
                      global.get 1
                      i32.eqz
                      local.get 6
                      i32.const 24
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 15
                        call $fn_20
                        i32.const 24
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      if (result i64)  ;; label = @10
                        local.get 1
                      else
                        local.get 2
                        local.get 1
                        i64.store offset=80
                        local.get 16
                      end
                      local.set 1
                    end
                    local.get 3
                    local.get 2
                    i32.const 80
                    i32.add
                    global.get 1
                    select
                    local.set 3
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 25
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 1
                      i64.const 12884901888
                      i32.const 1
                      local.get 3
                      call $fn_29
                      i32.const 25
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 1
                    end
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 26
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 1
                      call $via_QTS_Dump_272
                      i32.const 26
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
                      br_if 5 (;@4;)
                      br 6 (;@3;)
                    end
                  end
                  local.get 11
                  local.get 21
                  global.get 1
                  select
                  local.set 11
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 27
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 11
                  call $fn_20
                  i32.const 27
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
              i32.const 28
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 13
                i32.const 1
                call $fn_69
                i32.const 28
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 3
              end
            end
          end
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
            local.get 2
            i64.load offset=104
            local.set 16
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 29
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 16
            i64.const 12884901888
            i32.const 1
            local.get 2
            call $fn_29
            i32.const 29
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
            local.get 2
            i64.load
            local.set 9
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 30
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 9
            call $fn_20
            i32.const 30
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 14
            local.get 1
            local.get 1
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            local.tee 3
            select
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 31
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_20
            i32.const 31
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
            local.get 14
            local.get 3
            select
            local.set 14
            local.get 2
            i64.load offset=96
            local.set 19
          end
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 32
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 20
          call $fn_20
          i32.const 32
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 33
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 12
          call $fn_20
          i32.const 33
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
          i64.load offset=80
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 34
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 34
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 35
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 18
          call $fn_20
          i32.const 35
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 36
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 13
          call $fn_20
          i32.const 36
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 37
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 19
          call $fn_20
          i32.const 37
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 38
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 16
          call $fn_20
          i32.const 38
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
        i32.const 112
        i32.add
        global.set 0
        local.get 14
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
    local.get 9
    i64.store offset=24 align=4
    local.get 5
    local.get 7
    i32.store offset=32
    local.get 5
    local.get 11
    i64.store offset=36 align=4
    local.get 5
    local.get 12
    i64.store offset=44 align=4
    local.get 5
    local.get 13
    i64.store offset=52 align=4
    local.get 5
    local.get 14
    i64.store offset=60 align=4
    local.get 5
    local.get 15
    i64.store offset=68 align=4
    local.get 5
    local.get 16
    i64.store offset=76 align=4
    local.get 5
    local.get 17
    i64.store offset=84 align=4
    local.get 5
    local.get 18
    i64.store offset=92 align=4
    local.get 5
    local.get 19
    i64.store offset=100 align=4
    local.get 5
    local.get 20
    i64.store offset=108 align=4
    local.get 5
    local.get 21
    i64.store offset=116 align=4
    local.get 5
    local.get 22
    i64.store offset=124 align=4
    local.get 5
    local.get 23
    i64.store offset=132 align=4
    local.get 5
    local.get 8
    i32.store offset=140
    global.get 2
    global.get 2
    i32.load
    i32.const 144
    i32.add
    i32.store
    i64.const 0)
  ;; Function 990
  ;; Initial table slot: 75
  (func $fn_990 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i32)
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
        i64.load
        local.tee 1
        i64.const -38654705664
        i64.ge_u
        if  ;; label = @3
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
        end
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_139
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
  ;; Function 991
  ;; Initial table slot: 74
  (func $fn_991 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i32 i32 i64 i64 i64)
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
      local.tee 7
      i32.load
      local.set 0
      local.get 7
      i64.load offset=4 align=4
      local.set 1
      local.get 7
      i32.load offset=12
      local.set 2
      local.get 7
      i32.load offset=16
      local.set 3
      local.get 7
      i32.load offset=20
      local.set 4
      local.get 7
      i32.load offset=24
      local.set 5
      local.get 7
      i64.load offset=28 align=4
      local.set 8
      local.get 7
      i64.load offset=36 align=4
      local.set 10
      local.get 7
      i32.load offset=44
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
        local.tee 2
        global.set 0
        local.get 5
        i64.load
        local.set 8
        local.get 5
        i64.load offset=8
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
        i64.const 12884901888
        i32.const 0
        i32.const 0
        call $fn_29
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
        local.tee 10
        i64.const 25769803776
        i64.eq
        local.set 5
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          br_if 1 (;@2;)
          local.get 2
          i32.const 8
          i32.add
          local.set 5
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 8
          local.get 2
          local.get 5
          i32.const 0
          call $via_QTS_Eval_242
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 8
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
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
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
          local.get 8
          i64.const -4294967296
          i64.and
          local.tee 1
          i64.const 25769803776
          i64.eq
          if  ;; label = @4
            local.get 8
            local.set 1
            br 2 (;@2;)
          end
          i32.const 75
          i32.const 76
          local.get 4
          select
          local.set 4
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 4
          i32.const 0
          i32.const 0
          i32.const 1
          local.get 3
          call $fn_112
          i32.const 3
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 10
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 10
          i64.store
          local.get 10
          i64.const 25769803776
          i64.ne
          local.set 3
          i64.const 25769803776
          local.set 1
        end
        global.get 1
        i32.const 2
        i32.eq
        local.get 7
        local.get 3
        global.get 1
        select
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 6
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 8
            i32.const 131
            i32.const 1
            local.get 2
            call $fn_318
            i32.const 4
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          global.get 1
          if (result i64)  ;; label = @4
            local.get 8
          else
            local.get 2
            i64.load
          end
          local.set 8
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 8
          call $fn_20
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
    local.get 6
    local.get 10
    i64.store offset=36 align=4
    local.get 6
    local.get 7
    i32.store offset=44
    global.get 2
    global.get 2
    i32.load
    i32.const 48
    i32.add
    i32.store
    i64.const 0)
  ;; Function 992
  ;; Initial table slot: 217
  (func $fn_992 (type 2) (param i32 i64 i32 i32) (result i64)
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
      i64.load offset=4 align=4
      local.set 1
      local.get 5
      i32.load offset=12
      local.set 2
      local.get 5
      i32.load offset=16
      local.set 3
      local.get 5
      i64.load offset=20 align=4
      local.set 7
      local.get 5
      i64.load offset=28 align=4
      local.set 8
      local.get 5
      i32.load offset=36
      local.set 6
      local.get 5
      i32.load offset=40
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
        local.set 4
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
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i64.const 12884901888
        call $via_QTS_Eval_276
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 8
      end
      local.get 3
      local.get 8
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      global.get 1
      select
      local.set 3
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          br_if 1 (;@2;)
          local.get 0
          local.get 7
          call $fn_49
          i32.eqz
          local.set 3
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            if  ;; label = @5
              local.get 7
              i64.const -38654705664
              i64.ge_u
              local.tee 3
              if  ;; label = @6
                local.get 7
                i32.wrap_i64
                local.tee 3
                i32.load
                i32.const 2
                i32.add
                local.set 6
                local.get 3
                local.get 6
                i32.store
              end
              local.get 2
              local.get 7
              i64.store offset=24
              local.get 2
              local.get 7
              i64.store offset=16
              br 2 (;@3;)
            end
            local.get 2
            local.get 7
            i64.store offset=8
            local.get 2
            local.get 8
            i64.store
            i32.const 0
            local.set 3
          end
          loop  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.const 2
              i32.eq
              br_if 2 (;@3;)
              local.get 2
              i32.const 16
              i32.add
              local.get 3
              i32.const 3
              i32.shl
              i32.add
              local.set 6
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 74
              i32.const 1
              local.get 3
              i32.const 2
              local.get 2
              call $fn_112
              i32.const 1
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 7
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 6
              local.get 7
              i64.store
              local.get 7
              i64.const 25769803776
              i64.eq
              local.set 6
            end
            local.get 5
            local.get 6
            global.get 1
            select
            local.tee 5
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 3
              local.get 3
              i32.const 1
              i32.eq
              global.get 1
              select
              local.tee 3
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i64.load offset=16
                  local.set 1
                end
                global.get 1
                i32.eqz
                local.get 4
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_20
                  i32.const 2
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
              end
              global.get 1
              i32.eqz
              local.get 4
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 8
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
                i64.const 25769803776
                local.set 8
                br 4 (;@2;)
              end
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.eqz
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            i32.and
            if  ;; label = @5
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              br 1 (;@4;)
            end
          end
        end
        global.get 1
        i32.eqz
        local.get 4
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
        local.get 3
        local.get 2
        i32.const 16
        i32.add
        global.get 1
        select
        local.set 3
        global.get 1
        i32.eqz
        local.get 4
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 131
          i32.const 2
          local.get 3
          call $via_QTS_Eval_289
          i32.const 5
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 8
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
        local.get 4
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
          i64.load offset=24
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.const 7
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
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
        local.get 2
        i32.const 32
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
    local.get 7
    i64.store offset=20 align=4
    local.get 4
    local.get 8
    i64.store offset=28 align=4
    local.get 4
    local.get 6
    i32.store offset=36
    local.get 4
    local.get 5
    i32.store offset=40
    global.get 2
    global.get 2
    i32.load
    i32.const 44
    i32.add
    i32.store
    i64.const 0)
  ;; Function 993
  ;; Initial table slot: 216
  (func $fn_993 (type 2) (param i32 i64 i32 i32) (result i64)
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
      i64.load offset=4 align=4
      local.set 1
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
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        local.get 2
        i64.const 12884901888
        i64.store
        local.get 2
        local.get 3
        i64.load
        i64.store offset=8
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 131
        i32.const 2
        local.get 2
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
        local.get 2
        i32.const 16
        i32.add
        global.set 0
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
    i32.store offset=12
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i64.const 0)
  ;; Function 994
  ;; Initial table slot: 9
  (func $fn_994 (type 46) (param i32 i64 i32 i32 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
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
      local.tee 7
      i32.load
      local.set 0
      local.get 7
      i32.load offset=12
      local.set 2
      local.get 7
      i32.load offset=16
      local.set 3
      local.get 7
      i32.load offset=20
      local.set 4
      local.get 7
      i32.load offset=24
      local.set 5
      local.get 7
      i32.load offset=28
      local.set 6
      local.get 7
      i32.load offset=32
      local.set 8
      local.get 7
      i32.load offset=36
      local.set 9
      local.get 7
      i32.load offset=40
      local.set 11
      local.get 7
      i64.load offset=44 align=4
      local.set 17
      local.get 7
      i32.load offset=52
      local.set 12
      local.get 7
      i32.load offset=56
      local.set 13
      local.get 7
      i32.load offset=60
      local.set 14
      local.get 7
      i32.load offset=64
      local.set 15
      local.get 7
      i32.load offset=68
      local.set 16
      local.get 7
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
        global.get 0
        i32.const 96
        i32.sub
        local.tee 9
        global.set 0
        local.get 9
        i32.const 24
        i32.add
        i32.const 0
        i32.const 72
        memory.fill
        local.get 9
        local.get 2
        i32.store offset=52
        local.get 9
        local.get 4
        i32.store offset=12
        local.get 9
        local.get 0
        i32.store offset=8
        local.get 9
        local.get 2
        local.get 3
        i32.add
        local.tee 3
        i32.store offset=56
        local.get 9
        local.get 2
        i32.store offset=48
        local.get 9
        local.get 2
        i32.store offset=88
        local.get 9
        local.get 2
        i32.store offset=76
        local.get 9
        local.get 2
        i32.store offset=20
        local.get 9
        i32.const 32
        i32.store offset=16
        local.get 9
        i32.const 52
        i32.add
        local.get 3
        call $via_QTS_Eval_778
        local.get 5
        i32.const 3
        i32.and
        local.tee 8
        i32.const 2
        i32.eq
        local.set 2
      end
      block  ;; label = @2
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
                                local.get 2
                                if  ;; label = @15
                                  local.get 0
                                  i32.load offset=16
                                  i32.load offset=148
                                  local.tee 14
                                  i32.eqz
                                  local.tee 2
                                  br_if 5 (;@10;)
                                  local.get 14
                                  i64.load offset=8
                                  local.tee 17
                                  i64.const -4294967297
                                  i64.le_u
                                  local.tee 2
                                  br_if 4 (;@11;)
                                  local.get 17
                                  i32.wrap_i64
                                  local.tee 2
                                  i32.load16_u offset=6
                                  call $fn_256
                                  i32.eqz
                                  local.tee 3
                                  br_if 3 (;@12;)
                                  local.get 2
                                  i32.load offset=36
                                  local.set 16
                                  local.get 2
                                  i32.load offset=32
                                  local.tee 2
                                  i32.load8_u offset=16
                                  local.set 3
                                  br 2 (;@13;)
                                end
                                local.get 8
                                i32.const 1
                                i32.ne
                                local.tee 2
                                if  ;; label = @15
                                  local.get 5
                                  i32.const 3
                                  i32.shr_u
                                  i32.const 1
                                  i32.and
                                  local.set 3
                                  i32.const 0
                                  local.set 2
                                  br 2 (;@13;)
                                end
                                i64.const 25769803776
                                local.set 17
                              end
                              global.get 1
                              i32.eqz
                              local.get 10
                              i32.eqz
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 4
                                call $fn_140
                                i32.const 0
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 11
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 11
                                i32.eqz
                                br_if 12 (;@2;)
                                i32.const 1
                                local.set 3
                                i32.const 0
                                local.set 2
                              end
                              global.get 1
                              i32.eqz
                              local.get 10
                              i32.const 1
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 11
                                call $via_QTS_bjson_decode_657
                                i32.const 1
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 11
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 11
                                i32.eqz
                                local.tee 12
                                br_if 12 (;@2;)
                              end
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 9
                              i32.const 76
                              i32.add
                              local.set 13
                              local.get 9
                              i32.load offset=48
                              local.set 12
                            end
                            global.get 1
                            i32.eqz
                            local.get 10
                            i32.const 2
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              i32.const 0
                              i32.const 1
                              i32.const 0
                              local.get 4
                              local.get 12
                              local.get 13
                              call $fn_387
                              i32.const 2
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 4
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 4
                              i32.eqz
                              br_if 8 (;@5;)
                              local.get 9
                              local.get 4
                              i32.store offset=60
                              local.get 4
                              local.get 8
                              i32.const 2
                              i32.ne
                              local.tee 12
                              i32.store offset=76
                              local.get 4
                              local.get 8
                              i32.store offset=36
                              block  ;; label = @14
                                local.get 12
                                i32.eqz
                                local.tee 8
                                if  ;; label = @15
                                  local.get 4
                                  local.get 2
                                  i32.load16_u offset=17 align=1
                                  i32.const 6
                                  i32.shr_u
                                  i32.const 1
                                  i32.and
                                  i32.store offset=80
                                  local.get 4
                                  local.get 2
                                  i32.load16_u offset=17 align=1
                                  i32.const 7
                                  i32.shr_u
                                  i32.const 1
                                  i32.and
                                  i32.store offset=84
                                  local.get 4
                                  local.get 2
                                  i32.load8_u offset=18
                                  i32.const 1
                                  i32.and
                                  i32.store offset=88
                                  local.get 2
                                  i32.load16_u offset=17 align=1
                                  local.set 8
                                  local.get 4
                                  i32.const 84
                                  i32.store offset=108
                                  local.get 4
                                  local.get 3
                                  i32.store8 offset=106
                                  local.get 4
                                  local.get 8
                                  i32.const 9
                                  i32.shr_u
                                  i32.const 1
                                  i32.and
                                  i32.store offset=92
                                  br 1 (;@14;)
                                end
                                local.get 4
                                i32.const 84
                                i32.store offset=108
                                local.get 4
                                local.get 3
                                i32.store8 offset=106
                                local.get 4
                                i64.const 4294967296
                                i64.store offset=88 align=4
                                local.get 4
                                i64.const 0
                                i64.store offset=80 align=4
                                local.get 2
                                i32.eqz
                                local.tee 3
                                br_if 6 (;@8;)
                              end
                              local.get 2
                              i32.load offset=64
                              local.set 3
                              local.get 2
                              i32.load16_u offset=42
                              local.set 8
                              local.get 2
                              i32.load16_u offset=40
                              local.set 12
                              local.get 4
                              i32.const 0
                              i32.store offset=320
                              local.get 4
                              i32.const 0
                              i32.store offset=328
                              local.get 4
                              local.get 8
                              local.get 12
                              i32.add
                              local.get 3
                              i32.add
                              local.tee 3
                              i32.store offset=324
                              local.get 3
                              i32.eqz
                              local.tee 8
                              br_if 5 (;@8;)
                              local.get 3
                              i32.const 3
                              i32.shl
                              local.set 3
                            end
                            global.get 1
                            i32.eqz
                            local.get 10
                            i32.const 3
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 3
                              call $fn_40
                              i32.const 3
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
                              local.get 4
                              local.get 3
                              i32.store offset=328
                              local.get 3
                              i32.eqz
                              local.tee 3
                              br_if 6 (;@7;)
                              loop  ;; label = @14
                                local.get 6
                                i32.const 0
                                i32.ge_s
                                if  ;; label = @15
                                  local.get 2
                                  i32.load offset=32
                                  local.get 6
                                  i32.const 12
                                  i32.mul
                                  i32.add
                                  local.get 2
                                  i32.load16_u offset=40
                                  i32.const 12
                                  i32.mul
                                  i32.add
                                  local.tee 3
                                  i32.load8_u offset=8
                                  i32.const 8
                                  i32.and
                                  local.tee 8
                                  if  ;; label = @16
                                    local.get 4
                                    local.get 4
                                    i32.load offset=320
                                    local.tee 8
                                    i32.const 1
                                    i32.add
                                    i32.store offset=320
                                    local.get 0
                                    local.get 4
                                    i32.load offset=328
                                    local.get 8
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    local.tee 8
                                    local.get 3
                                    local.get 6
                                    call $fn_489
                                  end
                                  local.get 3
                                  i32.load offset=4
                                  local.set 6
                                  br 1 (;@14;)
                                end
                              end
                              i32.const 0
                              local.set 3
                              local.get 6
                              i32.const -2
                              i32.eq
                              if  ;; label = @14
                                loop  ;; label = @15
                                  local.get 2
                                  i32.load16_u offset=42
                                  local.get 3
                                  i32.le_u
                                  local.tee 6
                                  br_if 6 (;@9;)
                                  block  ;; label = @16
                                    local.get 2
                                    i32.load offset=32
                                    local.get 3
                                    i32.const 12
                                    i32.mul
                                    i32.add
                                    local.get 2
                                    i32.load16_u offset=40
                                    i32.const 12
                                    i32.mul
                                    i32.add
                                    local.tee 6
                                    i32.load8_u offset=8
                                    local.tee 8
                                    i32.const 8
                                    i32.and
                                    br_if 0 (;@16;)
                                    local.get 6
                                    i32.load
                                    local.get 8
                                    i32.const 4
                                    i32.shr_u
                                    call $fn_655
                                    i32.eqz
                                    local.tee 8
                                    br_if 0 (;@16;)
                                    local.get 4
                                    local.get 4
                                    i32.load offset=320
                                    local.tee 8
                                    i32.const 1
                                    i32.add
                                    i32.store offset=320
                                    local.get 0
                                    local.get 4
                                    i32.load offset=328
                                    local.get 8
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    local.tee 8
                                    local.get 6
                                    local.get 3
                                    call $fn_489
                                  end
                                  local.get 3
                                  i32.const 1
                                  i32.add
                                  local.set 3
                                  br 0 (;@15;)
                                end
                                unreachable
                              end
                              loop  ;; label = @14
                                local.get 2
                                i32.load16_u offset=40
                                local.get 3
                                i32.le_u
                                if  ;; label = @15
                                  i32.const 0
                                  local.set 3
                                  loop  ;; label = @16
                                    local.get 2
                                    i32.load16_u offset=42
                                    local.get 3
                                    i32.le_u
                                    local.tee 6
                                    br_if 7 (;@9;)
                                    block  ;; label = @17
                                      local.get 2
                                      i32.load offset=32
                                      local.get 3
                                      i32.const 12
                                      i32.mul
                                      i32.add
                                      local.get 2
                                      i32.load16_u offset=40
                                      i32.const 12
                                      i32.mul
                                      i32.add
                                      local.tee 6
                                      i32.load8_u offset=8
                                      i32.const 8
                                      i32.and
                                      local.tee 8
                                      br_if 0 (;@17;)
                                      local.get 6
                                      i32.load
                                      i32.const 85
                                      i32.eq
                                      local.tee 8
                                      br_if 0 (;@17;)
                                      local.get 4
                                      local.get 4
                                      i32.load offset=320
                                      local.tee 8
                                      i32.const 1
                                      i32.add
                                      i32.store offset=320
                                      local.get 0
                                      local.get 4
                                      i32.load offset=328
                                      local.get 8
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      local.tee 8
                                      local.get 6
                                      local.get 3
                                      call $fn_489
                                    end
                                    local.get 3
                                    i32.const 1
                                    i32.add
                                    local.set 3
                                    br 0 (;@16;)
                                  end
                                  unreachable
                                else
                                  local.get 4
                                  local.get 4
                                  i32.load offset=320
                                  local.tee 6
                                  i32.const 1
                                  i32.add
                                  i32.store offset=320
                                  local.get 2
                                  i32.load offset=32
                                  local.set 8
                                  local.get 4
                                  i32.load offset=328
                                  local.get 6
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  local.tee 6
                                  local.get 3
                                  i32.store16 offset=2
                                  local.get 6
                                  local.get 6
                                  i32.load16_u
                                  i32.const 61664
                                  i32.and
                                  i32.const 1
                                  i32.or
                                  i32.store16
                                  local.get 6
                                  local.get 0
                                  local.get 3
                                  i32.const 12
                                  i32.mul
                                  local.get 8
                                  i32.add
                                  i32.load
                                  call $fn_33
                                  local.tee 8
                                  i32.store offset=4
                                  local.get 3
                                  i32.const 1
                                  i32.add
                                  local.set 3
                                  br 1 (;@14;)
                                end
                                unreachable
                              end
                              unreachable
                            end
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            i32.const 22781
                            i32.const 18527
                            i32.const 36613
                            i32.const 12610
                            call $host_b
                            unreachable
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          i32.const 19490
                          i32.const 18527
                          i32.const 36611
                          i32.const 12610
                          call $host_b
                          unreachable
                        end
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        i32.const 19943
                        i32.const 18527
                        i32.const 36610
                        i32.const 12610
                        call $host_b
                        unreachable
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      local.set 3
                      loop  ;; label = @10
                        local.get 2
                        i32.load offset=64
                        local.get 3
                        i32.le_s
                        local.tee 6
                        br_if 2 (;@8;)
                        local.get 2
                        i32.load offset=36
                        local.get 3
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 8
                        i32.load16_u
                        i32.const 7
                        i32.and
                        i32.const 3
                        i32.sub
                        i32.const 3
                        i32.ge_u
                        if  ;; label = @11
                          local.get 4
                          local.get 4
                          i32.load offset=320
                          local.tee 6
                          i32.const 1
                          i32.add
                          i32.store offset=320
                          local.get 4
                          i32.load offset=328
                          local.get 6
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 6
                          i32.load16_u
                          i32.const -8
                          i32.and
                          i32.const 2
                          i32.or
                          local.set 12
                          local.get 6
                          local.get 12
                          i32.store16
                          local.get 6
                          local.get 12
                          i32.const -22
                          i32.and
                          local.get 8
                          i32.load16_u
                          i32.const 16
                          i32.and
                          i32.or
                          local.tee 12
                          i32.store16
                          local.get 6
                          local.get 12
                          i32.const -14
                          i32.and
                          local.get 8
                          i32.load16_u
                          i32.const 8
                          i32.and
                          i32.or
                          local.tee 12
                          i32.store16
                          local.get 8
                          i32.load16_u
                          local.set 13
                          local.get 6
                          local.get 3
                          i32.store16 offset=2
                          local.get 6
                          local.get 12
                          i32.const 61690
                          i32.and
                          local.get 13
                          i32.const 3840
                          i32.and
                          i32.or
                          i32.store16
                          local.get 6
                          local.get 0
                          local.get 8
                          i32.load offset=4
                          call $fn_33
                          local.tee 8
                          i32.store offset=4
                        end
                        local.get 3
                        i32.const 1
                        i32.add
                        local.set 3
                        br 0 (;@10;)
                      end
                      unreachable
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 4
                    local.get 11
                    i32.store offset=412
                    local.get 11
                    i32.eqz
                    local.set 2
                    local.get 11
                    local.get 5
                    i32.const 128
                    i32.and
                    i32.or
                    if  ;; label = @9
                      local.get 4
                      i32.const 2
                      i32.store8 offset=104
                      local.get 4
                      i32.const 1
                      i32.store offset=100
                    end
                    local.get 9
                    local.get 2
                    i32.store offset=68
                    local.get 9
                    local.get 11
                    i32.const 0
                    i32.ne
                    local.tee 2
                    i32.store offset=64
                    local.get 9
                    i32.const 8
                    i32.add
                    local.set 3
                  end
                  global.get 1
                  i32.eqz
                  local.get 10
                  i32.const 4
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 3
                    call $fn_114
                    i32.const 4
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 4
                    local.get 4
                    i32.load offset=188
                    i32.store offset=240
                    local.get 9
                    i32.load offset=60
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  local.get 10
                  i32.const 5
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 3
                    call $fn_24
                    i32.const 5
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 6
                  end
                  global.get 1
                  i32.const 1
                  local.get 6
                  select
                  i32.eqz
                  br_if 0 (;@7;)
                  global.get 1
                  i32.eqz
                  local.get 10
                  i32.const 6
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 3
                    call $fn_654
                    i32.const 6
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
                    br_if 1 (;@7;)
                    local.get 2
                    local.get 2
                    i32.load offset=36
                    i32.const 2
                    i32.ge_u
                    if (result i32)  ;; label = @9
                      local.get 2
                      i32.load8_u offset=106
                      i32.const -1
                      i32.xor
                      i32.const 1
                      i32.and
                    else
                      i32.const 1
                    end
                    i32.store offset=40
                    local.get 9
                    i32.load offset=64
                    i32.eqz
                    local.set 3
                  end
                  local.get 3
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 9
                      i32.load offset=8
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    local.get 10
                    i32.const 7
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 3
                      local.get 2
                      i32.const 85
                      call $fn_84
                      i32.const 7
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
                      local.get 2
                      local.get 3
                      i32.store offset=164
                      local.get 3
                      i32.const 0
                      i32.lt_s
                      local.tee 3
                      br_if 2 (;@7;)
                    end
                  end
                  loop  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 9
                      i32.load offset=16
                      i32.const -86
                      i32.eq
                      local.tee 3
                      br_if 3 (;@6;)
                      local.get 9
                      i32.const 8
                      i32.add
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    local.get 10
                    i32.const 8
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 3
                      call $fn_653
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
                      i32.eqz
                      local.tee 3
                      br_if 1 (;@8;)
                    end
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 9
                  i32.const 16
                  i32.add
                  local.set 3
                  local.get 9
                  i32.const 8
                  i32.add
                  local.set 2
                end
                global.get 1
                i32.eqz
                local.get 10
                i32.const 9
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 2
                  local.get 3
                  call $via_QTS_Dump_270
                  i32.const 9
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                local.get 10
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 4
                  call $fn_386
                  i32.const 10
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
                local.get 9
                i32.const 8
                i32.add
                local.set 6
                local.get 9
                i32.load offset=64
                local.set 3
              end
              i32.const 0
              local.get 2
              i32.const 0
              local.get 15
              local.get 3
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
              local.set 2
              local.get 15
              i32.eqz
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i32.load8_u offset=104
                  i32.const 2
                  i32.eq
                  local.set 8
                  local.get 9
                  i32.load offset=60
                  local.set 3
                end
                block  ;; label = @7
                  local.get 8
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    local.get 10
                    i32.const 11
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 3
                      i32.const 11
                      call $fn_21
                      i32.const 11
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
                      i32.load offset=60
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    local.get 10
                    i32.const 12
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 3
                      i32.const 17
                      call $fn_21
                      i32.const 12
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
                      i32.load offset=60
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    local.get 10
                    i32.const 13
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 3
                      i32.const 85
                      call $fn_21
                      i32.const 13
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
                      i32.load offset=60
                      i32.const 256
                      i32.add
                      local.set 3
                      local.get 2
                      i32.load16_u offset=164
                      local.set 2
                    end
                    global.get 1
                    i32.eqz
                    local.get 10
                    i32.const 14
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 3
                      local.get 2
                      call $via_QTS_bjson_encode_27
                      i32.const 14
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
                      i32.load offset=60
                      local.set 2
                    end
                    global.get 1
                    i32.eqz
                    local.get 10
                    i32.const 15
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 2
                      i32.const 63
                      call $fn_21
                      i32.const 15
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    local.get 2
                    local.get 9
                    i32.const 8
                    i32.add
                    global.get 1
                    select
                    local.set 2
                    global.get 1
                    i32.eqz
                    local.get 10
                    i32.const 16
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 2
                      i32.const 68
                      call $fn_30
                      i32.const 16
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  global.get 1
                  i32.eqz
                  local.get 10
                  i32.const 17
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 3
                    i32.const 85
                    call $fn_21
                    i32.const 17
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 9
                    i32.load offset=60
                    i32.const 256
                    i32.add
                    local.set 3
                    local.get 2
                    i32.load16_u offset=164
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  local.get 10
                  i32.const 18
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 3
                    local.get 2
                    call $via_QTS_bjson_encode_27
                    i32.const 18
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                end
                local.get 2
                i32.const 1
                global.get 1
                select
                local.set 2
              end
              global.get 1
              i32.eqz
              local.get 10
              i32.const 19
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 6
                local.get 2
                call $fn_269
                i32.const 19
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.const 1
              local.get 11
              select
              i32.eqz
              if  ;; label = @6
                local.get 11
                local.get 4
                i32.load offset=416
                local.tee 2
                i32.store8 offset=100
              end
              global.get 1
              i32.eqz
              local.get 10
              i32.const 20
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 4
                call $fn_652
                i32.const 20
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 17
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 17
                i64.const 25769803776
                i64.eq
                local.tee 2
                br_if 1 (;@5;)
              end
              local.get 11
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 11
                  local.get 17
                  i64.store offset=88
                end
                global.get 1
                i32.eqz
                local.get 10
                i32.const 21
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 11
                  call $fn_528
                  i32.const 21
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 2
                end
                global.get 1
                if (result i64)  ;; label = @7
                  local.get 17
                else
                  local.get 2
                  i32.const 0
                  i32.lt_s
                  br_if 3 (;@4;)
                  local.get 11
                  local.get 11
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                  local.get 11
                  i64.extend_i32_u
                  i64.const -12884901888
                  i64.or
                end
                local.set 17
              end
              global.get 1
              i32.const 1
              local.get 5
              i32.const 32
              i32.and
              select
              i32.eqz
              br_if 3 (;@2;)
              global.get 1
              i32.eqz
              local.get 10
              i32.const 22
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 17
                local.get 1
                local.get 16
                local.get 14
                call $via_QTS_Eval_688
                i32.const 22
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 17
              end
              global.get 1
              i32.eqz
              br_if 3 (;@2;)
            end
            global.get 1
            local.get 11
            i32.or
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 1
          local.get 11
          i64.extend_i32_u
          i64.const -12884901888
          i64.or
          global.get 1
          select
          local.set 1
          global.get 1
          i32.eqz
          local.get 10
          i32.const 23
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_20
            i32.const 23
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        local.get 17
        i64.const 25769803776
        global.get 1
        select
        local.set 17
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 9
        i32.const 96
        i32.add
        global.set 0
        local.get 17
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
    local.get 0
    i32.store
    local.get 7
    local.get 1
    i64.store offset=4 align=4
    local.get 7
    local.get 2
    i32.store offset=12
    local.get 7
    local.get 3
    i32.store offset=16
    local.get 7
    local.get 4
    i32.store offset=20
    local.get 7
    local.get 5
    i32.store offset=24
    local.get 7
    local.get 6
    i32.store offset=28
    local.get 7
    local.get 8
    i32.store offset=32
    local.get 7
    local.get 9
    i32.store offset=36
    local.get 7
    local.get 11
    i32.store offset=40
    local.get 7
    local.get 17
    i64.store offset=44 align=4
    local.get 7
    local.get 12
    i32.store offset=52
    local.get 7
    local.get 13
    i32.store offset=56
    local.get 7
    local.get 14
    i32.store offset=60
    local.get 7
    local.get 15
    i32.store offset=64
    local.get 7
    local.get 16
    i32.store offset=68
    global.get 2
    global.get 2
    i32.load
    i32.const 72
    i32.add
    i32.store
    i64.const 0)
  ;; Function 995
  ;; Initial table slot: 218
  (func $fn_995 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 1
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 1
      i32.wrap_i64
      local.tee 0
      local.get 0
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 1)
  ;; Function 996
  ;; Initial table slot: 73
  (func $fn_996 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i32)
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
      local.set 5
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
        local.tee 1
        i64.const -38654705664
        i64.ge_u
        if  ;; label = @3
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
        end
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_139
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
        local.get 5
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 1
        call $fn_69
        drop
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
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i64.store offset=4 align=4
    local.get 2
    local.get 5
    i32.store offset=12
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i64.const 0)
  ;; Function 997
  ;; Initial table slot: 72
  (func $fn_997 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i64 i64 i32)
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
      i64.load offset=16 align=4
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
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i64.load
        local.tee 1
        i64.const -38654705664
        i64.ge_u
        local.tee 2
        if  ;; label = @3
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
        end
        local.get 5
        i64.load
        local.set 6
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 6
        call $fn_275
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
      local.get 8
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        call $fn_396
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
    local.get 6
    i64.store offset=16 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i64.const 0)
  ;; Function 998
  ;; Initial table slot: 219
  (func $fn_998 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64 i64 i64 i64)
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
      local.set 8
      local.get 6
      i32.load offset=40
      local.set 9
      local.get 6
      i64.load offset=44 align=4
      local.set 12
      local.get 6
      i64.load offset=52 align=4
      local.set 13
      local.get 6
      i64.load offset=60 align=4
      local.set 14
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
        i32.const -64
        i32.add
        local.tee 5
        global.set 0
        local.get 5
        i32.const 32
        i32.add
        local.set 8
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 8
        call $fn_288
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 13
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 13
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        local.set 8
        i64.const 25769803776
        local.set 10
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 8
          br_if 1 (;@2;)
          local.get 1
          i64.const -4294967296
          i64.lt_u
          local.set 8
        end
        block  ;; label = @3
          block  ;; label = @4
            block (result i32)  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    block  ;; label = @9
                      local.get 8
                      br_if 0 (;@9;)
                      local.get 1
                      i32.wrap_i64
                      local.tee 8
                      i32.load16_u offset=6
                      i32.const 57
                      i32.ne
                      local.tee 9
                      br_if 0 (;@9;)
                      local.get 8
                      i32.load offset=32
                      local.tee 8
                      br_if 2 (;@7;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 1
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    i32.const 8885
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
                local.get 9
                local.get 4
                i32.eqz
                global.get 1
                select
                local.set 9
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 9
                    if  ;; label = @9
                      local.get 8
                      i64.load offset=8
                      local.tee 10
                      i64.const -38654705664
                      i64.lt_u
                      local.tee 9
                      br_if 2 (;@7;)
                      local.get 10
                      i32.wrap_i64
                      local.tee 9
                      i32.load
                      i32.const 1
                      i32.add
                      local.set 6
                      local.get 9
                      local.get 6
                      i32.store
                      br 2 (;@7;)
                    end
                    i32.const 6
                    i32.const 23
                    local.get 4
                    i32.const 1
                    i32.eq
                    select
                    local.set 9
                    local.get 8
                    i64.load
                    local.set 1
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    local.get 9
                    local.get 1
                    i32.const 0
                    call $fn_25
                    i32.const 2
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 10
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 10
                    i64.const -4294967296
                    i64.and
                    local.tee 1
                    i64.const 8589934592
                    i64.ne
                    local.tee 9
                    if  ;; label = @9
                      local.get 1
                      i64.const 25769803776
                      i64.eq
                      br_if 3 (;@6;)
                      local.get 1
                      i64.const 12884901888
                      i64.ne
                      local.tee 9
                      br_if 2 (;@7;)
                    end
                    local.get 4
                    i32.const 1
                    i32.eq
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
                      local.get 3
                      i64.load
                      local.tee 1
                      i64.const -38654705664
                      i64.ge_u
                      local.tee 2
                      if  ;; label = @10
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
                      end
                    end
                    global.get 1
                    i32.eqz
                    local.get 7
                    i32.const 3
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 1
                      i32.const 1
                      call $fn_396
                      i32.const 3
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 10
                    end
                    local.get 5
                    i32.const 32
                    i32.add
                    global.get 1
                    i32.eqz
                    br_if 3 (;@5;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 8
                    i64.load
                    local.set 1
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 4
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    i32.const 0
                    call $fn_69
                    i32.const 4
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 2
                  end
                  global.get 1
                  i32.const 1
                  local.get 2
                  select
                  i32.eqz
                  br_if 1 (;@6;)
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 5
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    i32.const 16894
                    i32.const 0
                    call $fn_23
                    i32.const 5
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
                if  ;; label = @7
                  local.get 2
                  i32.const 0
                  i32.gt_s
                  local.set 9
                  local.get 5
                  i32.const 20
                  i32.add
                  local.set 2
                  local.get 8
                  i64.load
                  local.set 1
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 6
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  local.get 10
                  local.get 9
                  local.get 3
                  local.get 2
                  call $fn_416
                  i32.const 6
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
                  local.get 5
                  local.get 1
                  i64.store offset=24
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 7
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 10
                  call $fn_20
                  i32.const 7
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                if (result i32)  ;; label = @7
                  local.get 3
                else
                  local.get 1
                  i64.const -4294967296
                  i64.and
                  local.tee 10
                  i64.const 25769803776
                  i64.eq
                  br_if 1 (;@6;)
                  local.get 5
                  i32.load offset=20
                  i32.const 2
                  i32.eq
                end
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 8
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    local.get 2
                    call $fn_745
                    i32.const 8
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 10
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    local.get 10
                    i64.store offset=24
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 9
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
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
                    local.get 10
                    i64.const 25769803776
                    i64.eq
                    local.tee 2
                    br_if 2 (;@6;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  i32.const 24
                  i32.add
                  local.set 2
                  local.get 0
                  i64.load offset=96
                  local.set 1
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  local.get 5
                  local.get 2
                  i32.const 0
                  call $via_QTS_Eval_242
                  i32.const 10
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
                  i64.const -4294967296
                  i64.and
                  local.tee 10
                  i64.const 25769803776
                  i64.ne
                  local.tee 2
                  br_if 3 (;@4;)
                  local.get 5
                  i64.load offset=24
                  local.set 1
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 11
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_20
                  i32.const 11
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  i32.const 1
                  i32.eq
                  local.tee 2
                  br_if 1 (;@6;)
                  local.get 5
                  i32.load offset=20
                  local.tee 2
                  br_if 1 (;@6;)
                  local.get 8
                  i64.load
                  local.set 1
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 12
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  i32.const 1
                  call $fn_69
                  i32.const 12
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 2
                end
              end
              global.get 1
              if (result i32)  ;; label = @6
                local.get 4
              else
                local.get 0
                i32.load offset=16
                local.tee 2
                i64.load offset=136
                local.set 10
                local.get 2
                i64.const 17179869184
                i64.store offset=136
                local.get 5
                i32.const 32
                i32.add
                local.tee 2
                i32.const 8
                i32.or
              end
            end
            local.set 4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              local.get 10
              i64.store offset=56
              local.get 5
              i32.const 56
              i32.add
              local.set 2
              local.get 4
              i64.load
              local.set 1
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
              i64.const 12884901888
              i32.const 1
              local.get 2
              call $fn_29
              i32.const 13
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
              local.get 5
              i64.load offset=56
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
              local.get 10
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
              local.get 1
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
            if  ;; label = @5
              local.get 5
              i64.load offset=32
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 16
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_20
              i32.const 16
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
              i64.load offset=40
              local.set 1
              local.get 13
              local.set 12
              br 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            local.get 5
            i32.load offset=20
            i32.const 0
            i32.ne
            i64.extend_i32_u
            i64.const 4294967296
            i64.or
            local.tee 10
            i64.store offset=56
            local.get 5
            i32.const 56
            i32.add
            local.set 2
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 17
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 72
            i32.const 1
            i32.const 0
            i32.const 1
            local.get 2
            call $fn_112
            i32.const 17
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 10
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            local.get 10
            i64.store
            local.get 10
            i64.const 25769803776
            i64.eq
            local.set 2
          end
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                if  ;; label = @7
                  local.get 1
                  local.set 10
                  br 2 (;@5;)
                end
                block  ;; label = @7
                  local.get 4
                  i32.const 1
                  i32.ne
                  local.tee 2
                  if  ;; label = @8
                    local.get 5
                    i32.load offset=20
                    i32.eqz
                    local.tee 2
                    br_if 1 (;@7;)
                  end
                  i64.const 12884901888
                  local.set 12
                  local.get 5
                  i64.const 12884901888
                  i64.store offset=8
                  br 3 (;@4;)
                end
                local.get 5
                local.get 8
                i64.load
                local.tee 12
                i64.store offset=56
                local.get 5
                i32.const 56
                i32.add
                local.set 2
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 18
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 73
                i32.const 1
                i32.const 0
                i32.const 1
                local.get 2
                call $fn_112
                i32.const 18
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 12
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 5
                local.get 12
                i64.store offset=8
                local.get 12
                i64.const 25769803776
                i64.ne
                local.tee 2
                br_if 2 (;@4;)
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 19
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_20
                i32.const 19
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 20
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 10
              call $fn_20
              i32.const 20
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
              i64.load offset=24
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 21
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_20
              i32.const 21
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
              i64.load offset=32
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 22
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_20
              i32.const 22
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
              i64.load offset=40
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 23
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_20
              i32.const 23
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              i64.const 25769803776
              local.set 12
              local.get 13
              local.set 1
              br 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            i64.load offset=24
            local.set 14
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 24
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 14
            call $fn_20
            i32.const 24
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          local.get 2
          local.get 5
          i32.const 32
          i32.add
          global.get 1
          select
          local.set 2
          global.get 1
          i32.eqz
          local.get 7
          i32.const 25
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 5
            local.get 2
            call $via_QTS_Eval_325
            i32.const 25
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 26
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 10
            call $fn_20
            i32.const 26
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 27
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 12
            call $fn_20
            i32.const 27
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 28
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_20
            i32.const 28
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            i64.load offset=32
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 29
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_20
            i32.const 29
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            i64.load offset=40
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 30
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_20
            i32.const 30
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
            local.set 12
            local.get 13
            local.tee 1
            local.set 10
            local.get 2
            i32.eqz
            br_if 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 31
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 31
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 10
        local.get 12
        global.get 1
        select
        local.set 10
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const -64
        i32.sub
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
    local.get 8
    i32.store offset=36
    local.get 6
    local.get 9
    i32.store offset=40
    local.get 6
    local.get 12
    i64.store offset=44 align=4
    local.get 6
    local.get 13
    i64.store offset=52 align=4
    local.get 6
    local.get 14
    i64.store offset=60 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 68
    i32.add
    i32.store
    i64.const 0)
  ;; Function 999
  ;; Initial table slot: 71
  (func $fn_999 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i32 i32)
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
      local.tee 6
      i32.load
      local.set 0
      local.get 6
      i64.load offset=4 align=4
      local.set 1
      local.get 6
      i32.load offset=12
      local.set 2
      local.get 6
      i32.load offset=16
      local.set 3
      local.get 6
      i32.load offset=20
      local.set 5
      local.get 6
      i32.load offset=24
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
        i32.const 0
        local.set 2
        block  ;; label = @3
          local.get 5
          i64.load
          local.tee 1
          i64.const -4294967296
          i64.lt_u
          br_if 0 (;@3;)
          local.get 1
          i32.wrap_i64
          local.tee 5
          i32.load16_u offset=6
          i32.const 59
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          i32.load offset=32
          local.set 2
        end
        local.get 4
        i32.const 1
        i32.and
        local.set 5
        local.get 2
        i32.load offset=4
        local.set 6
        local.get 3
        i64.load
        local.set 1
        local.get 4
        i32.const 2
        i32.ge_s
        local.set 3
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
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
                i32.const -2
                i32.and
                i32.const 4
                i32.ne
                local.tee 3
                br_if 3 (;@3;)
                local.get 2
                i32.const 5
                i32.store offset=4
              end
              local.get 5
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i32.load offset=16
                  local.set 2
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.eqz
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  local.get 1
                  call $fn_487
                  i32.const 0
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                br_if 2 (;@4;)
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 2
                local.get 1
                i32.const 1
                call $fn_384
                i32.const 1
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
              local.get 6
              i32.const 3
              i32.ne
              br_if 3 (;@2;)
              local.get 2
              i32.load offset=8
              local.tee 3
              local.get 5
              i32.store offset=28
            end
            block  ;; label = @5
              local.get 5
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.const -38654705664
                  i64.ge_u
                  local.tee 3
                  if  ;; label = @8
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
                  call $fn_139
                  i32.const 2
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
                local.get 1
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 1
                  i32.wrap_i64
                  local.tee 4
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 5
                  local.get 4
                  local.get 5
                  i32.store
                end
                local.get 3
                i32.load offset=96
                i32.const 8
                i32.sub
                local.get 1
                i64.store
              end
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 2
              call $fn_647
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
            i64.const 12884901888
            return
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const 20573
          i32.const 18527
          i32.const 21096
          i32.const 10840
          call $host_b
          unreachable
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 20074
        i32.const 18527
        i32.const 21105
        i32.const 10840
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
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i64.const 0)
