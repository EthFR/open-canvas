  ;; Function 870
  ;; Initial table slot: 176
  (func $fn_870 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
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
      local.set 12
      local.get 4
      i32.load offset=28
      local.set 6
      local.get 4
      i32.load offset=32
      local.set 7
      local.get 4
      i64.load offset=36 align=4
      local.set 13
      local.get 4
      i32.load offset=44
      local.set 8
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
        local.set 13
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $via_QTS_Dump_86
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
        local.tee 12
        i64.const 25769803776
        i64.eq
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
          call $fn_41
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 12
        end
        local.get 3
        local.get 12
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
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 5
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_20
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
        if  ;; label = @3
          local.get 0
          local.get 3
          local.get 1
          i32.const 0
          call $fn_467
          i32.const 3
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
        local.get 3
        local.get 7
        i32.const 0
        i32.lt_s
        global.get 1
        select
        local.tee 3
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 5
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 12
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
          br_if 1 (;@2;)
        end
        local.get 3
        local.get 2
        i32.const 8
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
        if  ;; label = @3
          local.get 0
          local.get 3
          local.get 12
          i32.const 0
          call $fn_467
          i32.const 6
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 8
        end
        global.get 1
        i32.eqz
        local.get 5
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
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.load offset=12
          local.set 9
          local.get 8
          i32.const 0
          i32.lt_s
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
          local.get 5
          i32.const 8
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 3
            local.get 9
            local.get 0
            call_indirect (type 0)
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
          local.get 7
          local.get 8
          local.get 7
          local.get 8
          i32.lt_u
          local.tee 4
          select
          local.set 11
          i32.const 0
          local.set 3
          local.get 2
          i32.load offset=8
          local.set 10
          block  ;; label = @4
            loop  ;; label = @5
              local.get 3
              local.get 11
              i32.ne
              if  ;; label = @6
                local.get 3
                i32.const 2
                i32.shl
                local.set 6
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                local.get 6
                local.get 9
                i32.add
                i32.load
                local.get 6
                local.get 10
                i32.add
                i32.load
                i32.sub
                local.tee 6
                i32.eqz
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
            end
            local.get 7
            local.get 8
            i32.gt_u
            local.get 4
            i32.sub
            local.set 6
          end
          local.get 0
          i32.load offset=16
          local.tee 3
          i32.const 16
          i32.add
          local.set 7
          local.get 3
          i32.load offset=4
          local.set 3
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 9
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 7
          local.get 9
          local.get 3
          call_indirect (type 0)
          i32.const 9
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
        local.get 5
        i32.const 10
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 3
          local.get 10
          local.get 0
          call_indirect (type 0)
          i32.const 10
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 13
        local.get 6
        i64.extend_i32_u
        global.get 1
        select
        local.set 13
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        local.get 13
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
    local.get 12
    i64.store offset=20 align=4
    local.get 4
    local.get 6
    i32.store offset=28
    local.get 4
    local.get 7
    i32.store offset=32
    local.get 4
    local.get 13
    i64.store offset=36 align=4
    local.get 4
    local.get 8
    i32.store offset=44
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
  ;; Function 871
  ;; Initial table slot: 175
  (func $fn_871 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64)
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
      i64.load offset=36 align=4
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 7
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
        call $via_QTS_Dump_86
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      local.get 5
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      global.get 1
      select
      local.set 5
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          br_if 1 (;@2;)
          i32.const 0
          local.set 5
          local.get 2
          i32.eqz
          local.set 2
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                br_if 1 (;@5;)
                i32.const 0
                local.set 5
                local.get 3
                i64.load
                local.tee 10
                i64.const -4294967296
                i64.and
                i64.const 12884901888
                i64.eq
                local.tee 2
                br_if 1 (;@5;)
                local.get 7
                i32.const 4
                i32.add
                local.set 2
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 2
                local.get 10
                call $fn_226
                i32.const 1
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 2
              end
              block  ;; label = @6
                local.get 2
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.load8_u
                      i32.const 78
                      i32.ne
                      local.tee 3
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load8_u offset=1
                      i32.const 70
                      i32.ne
                      local.tee 3
                      br_if 0 (;@9;)
                      i32.const 3
                      i32.const 2
                      local.get 2
                      i32.load8_u offset=2
                      i32.const 75
                      i32.eq
                      local.tee 3
                      select
                      local.get 2
                      i32.add
                      i32.load8_u
                      local.tee 8
                      i32.const 67
                      i32.sub
                      i32.const 255
                      i32.and
                      i32.const 1
                      i32.gt_u
                      local.tee 5
                      br_if 0 (;@9;)
                      local.get 7
                      i32.load offset=4
                      local.get 2
                      i32.const 3
                      i32.add
                      local.tee 9
                      local.get 2
                      i32.const 2
                      i32.add
                      local.get 3
                      select
                      local.get 2
                      i32.sub
                      i32.const 1
                      i32.add
                      i32.eq
                      local.tee 5
                      br_if 3 (;@6;)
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
                    local.get 2
                    call $fn_82
                    i32.const 2
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 3
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    i32.const 11967
                    i32.const 0
                    call $fn_51
                    i32.const 3
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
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
                  local.get 1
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
                br_if 2 (;@4;)
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 2
                call $fn_82
                i32.const 5
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 8
                i32.const 2
                i32.const 0
                local.get 3
                select
                i32.add
                local.tee 2
                i32.const 67
                i32.sub
                local.set 5
              end
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 6
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 7
              local.get 1
              local.get 5
              call $fn_467
              i32.const 6
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 3
            end
            global.get 1
            i32.eqz
            local.get 6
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
              local.get 3
              i32.const 0
              i32.ge_s
              local.tee 2
              br_if 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i64.const 25769803776
            local.set 1
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 7
          i32.load
          local.set 8
          local.get 7
          i32.const 8
          i32.add
          local.set 2
          i64.const 25769803776
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 8
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          local.get 3
          call $fn_68
          i32.const 8
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 2
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            br_if 1 (;@3;)
            i32.const 0
            local.set 2
          end
          block  ;; label = @4
            loop  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.get 3
                i32.eq
                br_if 2 (;@4;)
                local.get 7
                i32.const 8
                i32.add
                local.set 9
                local.get 8
                local.get 2
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.set 5
                local.get 2
                i32.const 1
                i32.add
                local.set 2
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 9
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 9
                local.get 5
                call $via_QTS_Dump_172
                i32.const 9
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
                local.tee 5
                br_if 1 (;@5;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 7
              i32.load offset=8
              i32.load offset=16
              local.tee 2
              i32.const 16
              i32.add
              local.set 5
              local.get 7
              i32.load offset=12
              local.set 3
              local.get 2
              i32.load offset=4
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 10
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 5
              local.get 3
              local.get 2
              call_indirect (type 0)
              i32.const 10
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
          local.get 2
          local.get 7
          i32.const 8
          i32.add
          global.get 1
          select
          local.set 2
          global.get 1
          i32.eqz
          local.get 6
          i32.const 11
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 2
            call $fn_61
            i32.const 11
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
        local.get 6
        i32.const 12
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 2
          local.get 8
          local.get 0
          call_indirect (type 0)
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
        local.get 7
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
    local.get 7
    i32.store offset=24
    local.get 4
    local.get 8
    i32.store offset=28
    local.get 4
    local.get 9
    i32.store offset=32
    local.get 4
    local.get 10
    i64.store offset=36 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 44
    i32.add
    i32.store
    i64.const 0)
  ;; Function 872
  ;; Initial table slot: 177
  (func $fn_872 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64)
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
      local.set 7
      local.get 5
      i32.load offset=28
      local.set 8
      local.get 5
      i64.load offset=32 align=4
      local.set 10
      local.get 5
      i32.load offset=40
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
      block (result i64)  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          global.get 0
          i32.const 80
          i32.sub
          local.tee 2
          global.set 0
          local.get 3
          i64.load
          local.tee 1
          i64.const 32
          i64.shr_u
          i64.const 4294967291
          i64.sub
          local.tee 10
          i64.const -3
          i64.le_u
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
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 13321
            i32.const 0
            call $fn_23
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          i64.const 25769803776
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
          drop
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
          call $fn_41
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
          i64.const 25769803776
          local.tee 10
          local.get 1
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          drop
          local.get 1
          i32.wrap_i64
          local.tee 9
          i32.load offset=4
          i32.const 31
          i32.shr_u
          local.set 7
          local.get 2
          i32.const 56
          i32.add
          local.set 3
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
          i32.const 0
          local.get 7
          call $fn_284
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 3
        end
        local.get 7
        local.get 9
        i32.const 16
        i32.add
        global.get 1
        select
        local.set 7
        loop  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 9
            i32.load offset=4
            local.tee 3
            i32.const 2147483647
            i32.and
            local.get 8
            i32.gt_u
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
            if  ;; label = @5
              block (result i32)  ;; label = @6
                local.get 3
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 7
                  local.get 8
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.load16_u
                  br 1 (;@6;)
                end
                local.get 7
                local.get 8
                i32.add
                i32.load8_u
              end
              local.tee 3
              i32.const 32
              i32.le_u
              local.set 4
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      i32.const 9
                      i32.sub
                      i32.const 4
                      i32.gt_u
                      local.tee 4
                      br_if 2 (;@7;)
                      local.get 2
                      i32.const 56
                      i32.add
                      local.set 4
                    end
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 3
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 4
                      i32.const 92
                      call $fn_54
                      drop
                      i32.const 3
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      i32.const 9053
                      i32.add
                      i32.load8_s
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 4
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 4
                      local.get 3
                      call $fn_54
                      i32.const 4
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    br_if 3 (;@5;)
                  end
                  local.get 4
                  local.get 3
                  i32.const 127
                  i32.le_u
                  global.get 1
                  select
                  local.tee 4
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      i32.const 48
                      i32.sub
                      i32.const 10
                      i32.lt_u
                      local.get 3
                      i32.const 65
                      i32.sub
                      i32.const 26
                      i32.lt_u
                      i32.or
                      i32.eqz
                      local.get 3
                      i32.const 97
                      i32.sub
                      i32.const 25
                      i32.gt_u
                      i32.and
                      i32.eqz
                      local.set 4
                    end
                    block  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 4
                        if  ;; label = @11
                          local.get 8
                          br_if 2 (;@9;)
                          br 4 (;@7;)
                        end
                        i32.const 24023
                        local.get 3
                        i32.const 17
                        call $fn_239
                        local.tee 4
                        br_if 3 (;@7;)
                        local.get 3
                        i32.const 95
                        i32.eq
                        local.tee 4
                        br_if 1 (;@9;)
                        local.get 2
                        i32.const 56
                        i32.add
                        local.set 4
                      end
                      global.get 1
                      i32.eqz
                      local.get 6
                      i32.const 5
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 4
                        i32.const 92
                        call $fn_54
                        i32.const 5
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 4
                      end
                    end
                    local.get 4
                    local.get 2
                    i32.const 56
                    i32.add
                    global.get 1
                    select
                    local.set 4
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 6
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 4
                      local.get 3
                      call $fn_54
                      i32.const 6
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    br_if 3 (;@5;)
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.const 255
                    i32.gt_u
                    local.tee 4
                    br_if 2 (;@6;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  local.get 3
                  i32.store
                  local.get 2
                  i32.const 32
                  i32.add
                  local.set 3
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 7
                i32.eq
                i32.or
                if (result i32)  ;; label = @7
                  local.get 3
                  i32.const 16
                  i32.const 4349
                  local.get 2
                  call $fn_103
                  i32.const 7
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                else
                  local.get 4
                end
                local.get 2
                i32.const 56
                i32.add
                global.get 1
                select
                local.set 4
                global.get 1
                i32.eqz
                local.get 6
                i32.const 8
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 4
                  local.get 3
                  call $via_QTS_Dump_125
                  i32.const 8
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 3
                end
                global.get 1
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 4
              local.get 3
              i32.const 63488
              i32.and
              i32.const 55296
              i32.ne
              global.get 1
              select
              local.set 4
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  if  ;; label = @8
                    local.get 3
                    call $fn_215
                    i32.eqz
                    local.tee 4
                    br_if 2 (;@6;)
                  end
                  local.get 2
                  local.get 3
                  i32.store offset=16
                  local.get 2
                  i32.const 16
                  i32.add
                  local.set 4
                  local.get 2
                  i32.const 32
                  i32.add
                  local.set 3
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 9
                i32.eq
                i32.or
                if (result i32)  ;; label = @7
                  local.get 3
                  i32.const 16
                  i32.const 4342
                  local.get 4
                  call $fn_103
                  i32.const 9
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                else
                  local.get 4
                end
                local.get 2
                i32.const 56
                i32.add
                global.get 1
                select
                local.set 4
                global.get 1
                i32.eqz
                local.get 6
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 4
                  local.get 3
                  call $via_QTS_Dump_125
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
                br_if 1 (;@5;)
              end
              local.get 4
              local.get 2
              i32.const 56
              i32.add
              global.get 1
              select
              local.set 4
              global.get 1
              i32.eqz
              local.get 6
              i32.const 11
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 4
                local.get 3
                call $fn_133
                i32.const 11
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 3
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
        local.get 6
        i32.const 12
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 12
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 0
        local.get 2
        i32.const 56
        i32.add
        global.get 1
        select
        local.set 0
        global.get 1
        i32.eqz
        local.get 6
        i32.const 13
        i32.eq
        i32.or
        if (result i64)  ;; label = @3
          local.get 0
          call $fn_61
          i32.const 13
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        else
          local.get 10
        end
      end
      local.set 10
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 80
        i32.add
        global.set 0
        local.get 10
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
    local.get 7
    i32.store offset=24
    local.get 5
    local.get 8
    i32.store offset=28
    local.get 5
    local.get 10
    i64.store offset=32 align=4
    local.get 5
    local.get 9
    i32.store offset=40
    global.get 2
    global.get 2
    i32.load
    i32.const 44
    i32.add
    i32.store
    i64.const 0)
  ;; Function 873
  ;; Initial table slot: 187
  (func $fn_873 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 136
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
      i32.load offset=28
      local.set 6
      local.get 4
      i32.load offset=32
      local.set 7
      local.get 4
      i64.load offset=36 align=4
      local.set 13
      local.get 4
      i64.load offset=44 align=4
      local.set 15
      local.get 4
      i64.load offset=52 align=4
      local.set 14
      local.get 4
      i64.load offset=60 align=4
      local.set 16
      local.get 4
      i64.load offset=68 align=4
      local.set 17
      local.get 4
      i32.load offset=76
      local.set 8
      local.get 4
      i64.load offset=80 align=4
      local.set 18
      local.get 4
      i64.load offset=88 align=4
      local.set 19
      local.get 4
      i64.load offset=96 align=4
      local.set 20
      local.get 4
      i64.load offset=104 align=4
      local.set 21
      local.get 4
      i32.load offset=112
      local.set 9
      local.get 4
      i32.load offset=116
      local.set 10
      local.get 4
      i64.load offset=120 align=4
      local.set 22
      local.get 4
      i64.load offset=128 align=4
      local.set 23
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
        local.tee 7
        global.set 0
        local.get 1
        i64.const -4294967297
        i64.le_u
        local.set 2
      end
      block  ;; label = @2
        local.get 2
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
            local.set 1
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i64.const 12884901888
          local.set 16
          local.get 3
          i64.load
          local.set 11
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
          call $fn_41
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 18
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 18
          i64.const -4294967296
          i64.and
          local.tee 11
          i64.const 25769803776
          i64.eq
          local.set 2
        end
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              if  ;; label = @6
                i64.const 12884901888
                local.set 13
                i64.const 12884901888
                local.set 1
                i64.const 12884901888
                local.set 14
                i64.const 12884901888
                local.set 21
                br 2 (;@4;)
              end
              local.get 0
              i64.load offset=88
              local.set 11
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
              local.get 11
              call $via_QTS_Eval_276
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 21
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 21
              i64.const -4294967296
              i64.and
              local.tee 11
              i64.const 25769803776
              i64.eq
              local.tee 2
              if  ;; label = @6
                i64.const 12884901888
                local.set 13
                i64.const 12884901888
                local.set 1
                i64.const 12884901888
                local.set 14
                br 2 (;@4;)
              end
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 113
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
            local.get 5
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 11
              call $fn_65
              i32.const 4
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 14
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 14
              i64.const -4294967296
              i64.and
              local.tee 11
              i64.const 25769803776
              i64.eq
              local.set 2
            end
            block  ;; label = @5
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  if  ;; label = @8
                    i64.const 12884901888
                    local.set 13
                    br 2 (;@6;)
                  end
                  i32.const 1
                  local.set 10
                  local.get 14
                  i32.wrap_i64
                  local.tee 2
                  i32.const 117
                  i32.const 0
                  call $fn_110
                  i32.const 0
                  i32.lt_s
                  local.tee 6
                  if  ;; label = @8
                    local.get 2
                    i32.const 118
                    i32.const 0
                    call $fn_110
                    i32.const -1
                    i32.xor
                    local.tee 6
                    i32.const 31
                    i32.shr_u
                    local.set 10
                  end
                  local.get 2
                  i32.const 121
                  i32.const 0
                  call $fn_110
                  i32.const 0
                  i32.ge_s
                  local.set 2
                end
                block  ;; label = @7
                  global.get 1
                  i32.const 1
                  local.get 2
                  select
                  i32.eqz
                  br_if 0 (;@7;)
                  global.get 1
                  i32.eqz
                  local.get 5
                  i32.const 5
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    i32.const 24671
                    local.get 14
                    i32.const 4158
                    call $fn_199
                    i32.const 5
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
                    i64.const 25769803776
                    i64.ne
                    local.tee 2
                    br_if 1 (;@7;)
                    i64.const 12884901888
                    local.set 13
                    i64.const 12884901888
                    local.set 1
                    i64.const 25769803776
                    local.set 14
                    br 4 (;@4;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 7
                  local.get 14
                  i64.store offset=40
                  local.get 7
                  local.get 1
                  i64.store offset=32
                  local.get 7
                  i32.const 32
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
                  local.get 21
                  i32.const 2
                  local.get 2
                  call $fn_176
                  i32.const 6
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
                  local.get 13
                  i64.const -4294967296
                  i64.and
                  local.tee 1
                  i64.const 25769803776
                  i64.ne
                  local.tee 2
                  br_if 2 (;@5;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i64.const 12884901888
                local.set 1
                br 2 (;@4;)
              end
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 7
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              call $fn_67
              i32.const 7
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
              if  ;; label = @6
                i64.const 25769803776
                local.set 1
                br 2 (;@4;)
              end
              local.get 3
              i64.load offset=8
              local.tee 11
              i64.const -4294967296
              i64.and
              local.tee 19
              i64.const 12884901888
              i64.eq
              local.set 3
              i32.const -1
              local.set 2
            end
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                br_if 1 (;@5;)
                local.get 7
                i32.const 28
                i32.add
                local.set 2
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 8
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 2
                local.get 11
                call $fn_129
                i32.const 8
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
                br_if 2 (;@4;)
                local.get 7
                i32.load offset=28
                local.tee 2
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 18
              i32.wrap_i64
              local.tee 9
              i32.load offset=4
              local.tee 3
              i32.const 2147483647
              i32.and
              local.set 8
            end
            block  ;; label = @5
              local.get 8
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i64.extend_i32_u
                  local.set 22
                  local.get 8
                  i64.extend_i32_u
                  local.set 23
                  i32.const 0
                  local.set 2
                end
                loop  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    i64.extend_i32_u
                    local.set 11
                    local.get 2
                    local.set 3
                  end
                  block  ;; label = @8
                    loop  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 3
                        local.get 8
                        i32.ge_u
                        local.tee 6
                        br_if 2 (;@8;)
                        local.get 3
                        i64.extend_i32_u
                        local.set 17
                      end
                      global.get 1
                      i32.eqz
                      local.get 5
                      i32.const 9
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 13
                        i32.const 89
                        local.get 17
                        call $fn_60
                        i32.const 9
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 6
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 6
                        i32.const 0
                        i32.lt_s
                        local.tee 6
                        br_if 6 (;@4;)
                      end
                      global.get 1
                      i32.eqz
                      local.get 5
                      i32.const 10
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 16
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
                      local.get 5
                      i32.const 11
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 13
                        local.get 18
                        call $fn_212
                        i32.const 11
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 16
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 16
                        i64.const -4294967296
                        i64.and
                        local.tee 15
                        i64.const 8589934592
                        i64.ne
                        local.set 6
                      end
                      block  ;; label = @10
                        local.get 6
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 15
                            i64.const 25769803776
                            i64.eq
                            br_if 8 (;@4;)
                            local.get 7
                            i32.const 16
                            i32.add
                            local.set 6
                          end
                          global.get 1
                          i32.eqz
                          local.get 5
                          i32.const 12
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 13
                            i32.const 89
                            local.get 13
                            i32.const 0
                            call $fn_25
                            i32.const 12
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 19
                          end
                          global.get 1
                          i32.eqz
                          local.get 5
                          i32.const 13
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 6
                            local.get 19
                            call $fn_175
                            i32.const 13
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
                            br_if 8 (;@4;)
                            local.get 23
                            local.get 7
                            i64.load offset=16
                            local.tee 15
                            i64.gt_s
                            local.set 6
                            local.get 7
                            local.get 15
                            local.get 23
                            local.get 6
                            select
                            local.tee 15
                            i64.store offset=16
                            local.get 11
                            local.get 15
                            i64.ne
                            local.tee 6
                            br_if 2 (;@10;)
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 9
                          local.get 17
                          local.get 10
                          call $fn_310
                          local.tee 19
                          i32.wrap_i64
                          local.set 3
                          br 2 (;@9;)
                        end
                      end
                    end
                    global.get 1
                    i32.eqz
                    local.get 5
                    i32.const 14
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 9
                      local.get 2
                      local.get 3
                      call $via_QTS_Dump_146
                      i32.const 14
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 11
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 11
                      i64.const 25769803776
                      i64.eq
                      local.tee 2
                      br_if 5 (;@4;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 5
                    i32.const 15
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 1
                      local.get 20
                      local.get 11
                      call $fn_101
                      i32.const 15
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
                      i32.const 0
                      i32.lt_s
                      br_if 5 (;@4;)
                      local.get 22
                      local.get 20
                      i64.const 1
                      i64.add
                      local.tee 11
                      i64.eq
                      br_if 6 (;@3;)
                      local.get 7
                      i32.const 8
                      i32.add
                      local.set 2
                    end
                    global.get 1
                    i32.eqz
                    local.get 5
                    i32.const 16
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 2
                      local.get 16
                      call $fn_57
                      i32.const 16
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
                      local.get 15
                      i32.wrap_i64
                      local.set 2
                      local.get 7
                      i64.load offset=8
                      local.tee 17
                      i64.const 1
                      i64.le_s
                      local.set 3
                      local.get 20
                      i64.const 1
                      local.get 17
                      local.get 3
                      select
                      local.tee 19
                      i64.add
                      local.set 20
                      i64.const 1
                      local.set 15
                    end
                    loop  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 11
                        local.get 20
                        i64.eq
                        local.tee 3
                        br_if 3 (;@7;)
                      end
                      global.get 1
                      i32.eqz
                      local.get 5
                      i32.const 17
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 16
                        local.get 15
                        call $via_QTS_Dump_115
                        i32.const 17
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 17
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 17
                        i64.const -4294967296
                        i64.and
                        local.tee 19
                        i64.const 25769803776
                        i64.eq
                        local.tee 3
                        br_if 6 (;@4;)
                      end
                      global.get 1
                      i32.eqz
                      local.get 5
                      i32.const 18
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        local.get 11
                        local.get 17
                        call $fn_101
                        i32.const 18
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
                        i32.const 0
                        i32.lt_s
                        br_if 6 (;@4;)
                        local.get 15
                        i64.const 1
                        i64.add
                        local.set 15
                        local.get 22
                        local.get 11
                        i64.const 1
                        i64.add
                        local.tee 11
                        i64.ne
                        local.tee 3
                        br_if 1 (;@9;)
                      end
                    end
                    global.get 1
                    i32.eqz
                    br_if 5 (;@3;)
                  end
                end
                local.get 2
                local.get 2
                local.get 8
                local.get 2
                local.get 8
                i32.lt_u
                select
                global.get 1
                select
                local.set 2
                global.get 1
                i32.eqz
                local.get 5
                i32.const 19
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 9
                  local.get 2
                  local.get 8
                  call $via_QTS_Dump_146
                  i32.const 19
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 11
                end
                global.get 1
                i32.eqz
                br_if 1 (;@5;)
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 20
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 13
                local.get 18
                call $fn_212
                i32.const 20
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
                local.tee 11
                i64.const 25769803776
                i64.eq
                br_if 2 (;@4;)
                local.get 11
                i64.const 8589934592
                i64.ne
                local.tee 2
                br_if 3 (;@3;)
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 21
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 9
                i32.const 0
                i32.const 0
                call $via_QTS_Dump_146
                i32.const 21
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 11
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 11
              i64.const 25769803776
              i64.eq
              local.tee 2
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 22
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 20
              local.get 11
              call $fn_101
              i32.const 22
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
            i32.const 0
            i32.ge_s
            i32.and
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 5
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
          local.get 1
          i64.const 25769803776
          global.get 1
          select
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 24
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 18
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
        local.get 5
        i32.const 25
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 21
          call $fn_20
          i32.const 25
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 26
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 13
          call $fn_20
          i32.const 26
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 27
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 14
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
        local.get 5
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
        local.get 7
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
    local.get 6
    i32.store offset=28
    local.get 4
    local.get 7
    i32.store offset=32
    local.get 4
    local.get 13
    i64.store offset=36 align=4
    local.get 4
    local.get 15
    i64.store offset=44 align=4
    local.get 4
    local.get 14
    i64.store offset=52 align=4
    local.get 4
    local.get 16
    i64.store offset=60 align=4
    local.get 4
    local.get 17
    i64.store offset=68 align=4
    local.get 4
    local.get 8
    i32.store offset=76
    local.get 4
    local.get 18
    i64.store offset=80 align=4
    local.get 4
    local.get 19
    i64.store offset=88 align=4
    local.get 4
    local.get 20
    i64.store offset=96 align=4
    local.get 4
    local.get 21
    i64.store offset=104 align=4
    local.get 4
    local.get 9
    i32.store offset=112
    local.get 4
    local.get 10
    i32.store offset=116
    local.get 4
    local.get 22
    i64.store offset=120 align=4
    local.get 4
    local.get 23
    i64.store offset=128 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 136
    i32.add
    i32.store
    i64.const 0)
  ;; Function 874
  ;; Initial table slot: 186
  (func $fn_874 (type 2) (param i32 i64 i32 i32) (result i64)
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
      local.set 7
      local.get 4
      i64.load offset=36 align=4
      local.set 9
      local.get 4
      i64.load offset=44 align=4
      local.set 10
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
      local.get 2
      local.get 1
      i64.const -4294967297
      i64.le_u
      global.get 1
      select
      local.tee 2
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
        i64.const 25769803776
        local.set 11
        i64.const 12884901888
        local.set 9
        local.get 3
        i64.load
        local.set 6
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 6
        call $fn_41
        i32.const 1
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
        i64.const -4294967296
        i64.and
        local.tee 6
        i64.const 25769803776
        i64.eq
        local.set 2
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.const 1
            local.get 2
            select
            i32.eqz
            if  ;; label = @5
              i64.const 12884901888
              local.set 6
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
              i32.const 89
              local.get 1
              i32.const 0
              call $fn_25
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
              i64.const -4294967296
              i64.and
              local.tee 7
              i64.const 25769803776
              i64.eq
              local.tee 2
              br_if 1 (;@4;)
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
              i64.const 0
              call $fn_70
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 2
            end
            local.get 2
            local.get 2
            i32.eqz
            global.get 1
            select
            local.tee 2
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
                local.get 1
                i32.const 89
                i64.const 0
                call $fn_60
                i32.const 4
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
                local.tee 2
                br_if 2 (;@4;)
              end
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
              local.get 10
              call $fn_212
              i32.const 5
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
              i64.const -4294967296
              i64.and
              local.tee 12
              i64.const 25769803776
              i64.eq
              local.tee 2
              br_if 2 (;@3;)
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 6
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 89
              local.get 1
              i32.const 0
              call $fn_25
              i32.const 6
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
              i64.const 25769803776
              i64.eq
              local.tee 2
              br_if 2 (;@3;)
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 7
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 9
              local.get 6
              call $fn_70
              i32.const 7
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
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
                local.get 5
                i32.const 8
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 6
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
                br_if 1 (;@5;)
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 9
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                i32.const 89
                local.get 6
                call $fn_60
                i32.const 9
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
                i32.ge_s
                br_if 1 (;@5;)
                i64.const 12884901888
                local.set 6
                br 3 (;@3;)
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
              local.get 10
              call $fn_20
              i32.const 10
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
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
            if  ;; label = @5
              i64.const 4294967295
              local.set 11
              local.get 12
              i64.const 8589934592
              i64.eq
              br_if 3 (;@2;)
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 12
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 7
              i32.const 91
              local.get 7
              i32.const 0
              call $fn_25
              i32.const 12
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 13
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 7
              call $fn_20
              i32.const 13
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              return
            end
          end
          local.get 7
          i64.const 12884901888
          global.get 1
          select
          local.set 7
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 14
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 7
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
          local.get 10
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
          local.get 9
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
          local.get 6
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
    local.get 6
    i64.store offset=20 align=4
    local.get 4
    local.get 7
    i64.store offset=28 align=4
    local.get 4
    local.get 9
    i64.store offset=36 align=4
    local.get 4
    local.get 10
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
  ;; Function 875
  ;; Initial table slot: 185
  (func $fn_875 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64 i64 i64 i64 i64 i64)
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
      local.set 7
      local.get 4
      i64.load offset=28 align=4
      local.set 9
      local.get 4
      i64.load offset=36 align=4
      local.set 10
      local.get 4
      i64.load offset=44 align=4
      local.set 13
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
      block  ;; label = @2
        global.get 1
        if (result i32)  ;; label = @3
          local.get 6
        else
          global.get 0
          i32.const 32
          i32.sub
          local.tee 2
          global.set 0
          local.get 1
          i64.const -4294967297
          i64.le_u
        end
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
            local.set 13
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i64.const 12884901888
          local.set 11
          i64.const 25769803776
          local.set 13
          local.get 3
          i64.load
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
          call $fn_41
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
          local.get 12
          i64.const -4294967296
          i64.and
          local.tee 7
          i64.const 25769803776
          i64.eq
          local.set 3
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            if  ;; label = @5
              i64.const 12884901888
              local.set 9
              i64.const 12884901888
              local.set 7
              i64.const 12884901888
              local.set 10
              br 2 (;@3;)
            end
            local.get 0
            i64.load offset=88
            local.set 7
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
            local.get 7
            call $via_QTS_Eval_276
            i32.const 2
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
            local.get 10
            i64.const -4294967296
            i64.and
            local.tee 7
            i64.const 25769803776
            i64.eq
            local.set 3
          end
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.const 1
              local.get 3
              select
              i32.eqz
              if  ;; label = @6
                i64.const 12884901888
                local.set 9
                br 1 (;@5;)
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                i32.const 113
                local.get 1
                i32.const 0
                call $fn_25
                i32.const 3
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 7
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 7
                call $fn_65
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
                local.tee 7
                i64.const 25769803776
                i64.ne
                local.tee 3
                br_if 2 (;@4;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              i64.const 12884901888
              local.set 7
              br 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 9
            i64.store offset=24
            local.get 2
            local.get 1
            i64.store offset=16
            local.get 2
            i32.const 16
            i32.add
            local.set 3
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 10
            i32.const 2
            local.get 3
            call $fn_176
            i32.const 5
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 7
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 7
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 2
            i32.const 8
            i32.add
            local.set 3
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 89
            local.get 1
            i32.const 0
            call $fn_25
            i32.const 6
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 7
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 3
            local.get 1
            call $fn_175
            i32.const 7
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
            br_if 1 (;@3;)
            block (result i64)  ;; label = @5
              local.get 2
              i64.load offset=8
              local.tee 1
              i64.const 2147483648
              i64.add
              i64.const 4294967295
              i64.le_u
              local.tee 3
              if  ;; label = @6
                local.get 1
                i64.const 4294967295
                i64.and
                br 1 (;@5;)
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
              local.tee 3
              select
            end
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 8
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 7
            i32.const 89
            local.get 1
            call $fn_60
            i32.const 8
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
            i32.const 0
            i32.lt_s
            local.tee 3
            br_if 1 (;@3;)
            i64.const 25769803776
            local.set 11
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 9
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 47
            call $fn_137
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
          if  ;; label = @4
            local.get 1
            i64.const 25769803776
            i64.eq
            local.tee 3
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 10
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 32
            call $fn_40
            i32.const 10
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
            if  ;; label = @5
              local.get 1
              local.set 11
              br 2 (;@3;)
            end
            local.get 3
            local.get 12
            i64.store offset=8
            local.get 3
            local.get 7
            i64.store
            local.get 3
            local.get 9
            i32.wrap_i64
            local.tee 6
            i32.const 103
            i32.const 0
            call $fn_110
            i32.const -1
            i32.xor
            i32.const 31
            i32.shr_u
            i32.store offset=16
            i32.const 1
            local.set 4
            local.get 6
            i32.const 117
            i32.const 0
            call $fn_110
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 6
              i32.const 118
              i32.const 0
              call $fn_110
              i32.const -1
              i32.xor
              i32.const 31
              i32.shr_u
              local.set 4
            end
            local.get 3
            i32.const 0
            i32.store offset=24
            local.get 3
            local.get 4
            i32.store offset=20
            local.get 1
            i64.const -4294967296
            i64.ge_u
            if  ;; label = @5
              local.get 1
              i32.wrap_i64
              local.get 3
              i32.store offset=32
            end
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 11
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 10
            call $fn_20
            i32.const 11
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 12
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 9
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
            local.set 13
            br 2 (;@2;)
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
          local.get 12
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
          local.get 9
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
          local.get 7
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
          local.get 11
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
        local.get 2
        i32.const 32
        i32.add
        global.set 0
        local.get 13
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
    local.get 10
    i64.store offset=36 align=4
    local.get 4
    local.get 13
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
