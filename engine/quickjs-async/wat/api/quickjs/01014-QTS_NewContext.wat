  ;; Function 1014
  ;; Exports: O = QTS_NewContext
  (func $QTS_NewContext (type 3) (param $runtime i32) (param $intrinsics i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64)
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
      local.tee 3
      i32.load
      local.set $runtime
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=12
      local.set 5
      local.get 3
      i64.load offset=16 align=4
      local.set 11
      local.get 3
      i32.load offset=24
      local.set 6
      local.get 3
      i32.load offset=28
      local.set 7
      local.get 3
      i32.load offset=32
      local.set 8
      local.get 3
      i32.load offset=36
      local.set 9
      local.get 3
      i32.load offset=40
      local.set 10
      local.get 3
      i64.load offset=44 align=4
      local.set 13
      local.get 3
      i64.load offset=52 align=4
      local.set 14
      local.get 3
      i32.load offset=4
      local.set $intrinsics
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
        i32.const -64
        i32.add
        local.tee 10
        global.set 0
        local.get $runtime
        i32.const 16
        i32.add
        local.set 7
        local.get $runtime
        i32.load
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 7
        i32.const 256
        local.get 2
        call_indirect (type 3)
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
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            br_if 1 (;@3;)
            local.get 2
            i32.const 5
            i32.add
            i32.const 0
            i32.const 251
            memory.fill
            local.get 2
            i32.const 5
            i32.store8 offset=4
            local.get 2
            i32.const 1
            i32.store
            local.get $runtime
            i32.load offset=80
            local.tee 9
            local.get 2
            i32.const 8
            i32.add
            local.tee 8
            i32.store offset=4
            local.get 2
            local.get $runtime
            i32.const 80
            i32.add
            i32.store offset=12
            local.get 2
            local.get 9
            i32.store offset=8
            local.get $runtime
            local.get 8
            i32.store offset=80
            local.get $runtime
            i32.load offset=64
            i32.const 3
            i32.shl
            local.set 8
            local.get $runtime
            i32.load
            local.set 5
          end
          global.get 1
          i32.eqz
          local.get 4
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 7
            local.get 8
            local.get 5
            call_indirect (type 3)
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
          if  ;; label = @4
            local.get 2
            local.get 9
            i32.store offset=56
            local.get 9
            i32.eqz
            local.set 5
          end
          local.get 5
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get $runtime
              i32.load offset=4
              local.set $runtime
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 7
              local.get 2
              local.get $runtime
              call_indirect (type 0)
              i32.const 2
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
            local.get $runtime
            i32.store offset=16
            local.get $runtime
            i32.load offset=72
            local.tee 7
            local.get 2
            i32.const 20
            i32.add
            local.tee 8
            i32.store offset=4
            local.get 2
            local.get $runtime
            i32.const 72
            i32.add
            i32.store offset=24
            local.get 2
            local.get 7
            i32.store offset=20
            local.get $runtime
            local.get 8
            i32.store offset=72
            local.get $runtime
            i32.load offset=64
            local.tee $runtime
            i32.const 0
            i32.gt_s
            local.set 5
            local.get $runtime
            i32.const 0
            local.get 5
            select
            local.set $runtime
            loop  ;; label = @5
              local.get $runtime
              local.get 6
              i32.ne
              local.tee 5
              if  ;; label = @6
                local.get 9
                local.get 6
                i32.const 3
                i32.shl
                i32.add
                i64.const 8589934592
                i64.store
                local.get 6
                i32.const 1
                i32.add
                local.set 6
                br 1 (;@5;)
              end
            end
            local.get 2
            i64.const 8589934592
            i64.store offset=168
            local.get 2
            i64.const 8589934592
            i64.store offset=80
            local.get 2
            i64.const 8589934592
            i64.store offset=96
            local.get 2
            i64.const 8589934592
            i64.store offset=88
            local.get 2
            local.get 2
            i32.const 236
            i32.add
            local.tee $runtime
            i32.store offset=240
            local.get 2
            local.get $runtime
            i32.store offset=236
          end
          global.get 1
          i32.eqz
          local.get 4
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 2
            i64.const 8589934592
            i32.const 1
            i32.const 12
            call $via_QTS_NewContext_243
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 11
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.load offset=56
            local.get 11
            i64.store offset=8
            local.get 11
            i64.const 25769803776
            i64.eq
            local.set $runtime
          end
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get $runtime
              br_if 1 (;@4;)
              local.get 11
              i64.const -4294967296
              i64.ge_u
              local.tee $runtime
              if (result i64)  ;; label = @6
                local.get 11
                i32.wrap_i64
                local.tee $runtime
                i32.load16_u offset=4
                i32.const 8192
                i32.or
                local.set 5
                local.get $runtime
                local.get 5
                i32.store16 offset=4
                local.get 2
                i32.load offset=56
                local.tee $runtime
                i64.load offset=8
              else
                local.get 11
              end
              local.set 11
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 2
              i32.const 13
              i32.const 24671
              i32.const 0
              i32.const 0
              i32.const 0
              local.get 11
              i32.const 13
              call $via_QTS_NewContext_402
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
              local.get 2
              local.get 11
              i64.store offset=64
              local.get 11
              i64.const 25769803776
              i64.eq
              local.tee $runtime
              br_if 1 (;@4;)
              local.get 11
              i64.const -38654705664
              i64.ge_u
              if  ;; label = @6
                local.get 11
                i32.wrap_i64
                local.tee $runtime
                i32.load
                i32.const 1
                i32.add
                local.set 5
                local.get $runtime
                local.get 5
                i32.store
              end
              local.get 2
              i32.load offset=56
              local.tee $runtime
              local.get 11
              i64.store offset=104
              local.get $runtime
              i64.load offset=8
              local.set 11
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 5
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 2
              local.get 11
              i32.const 49
              i32.const 64
              call $via_QTS_NewContext_243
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
              local.get 2
              local.get 11
              i64.store offset=208
              local.get 11
              i64.const 25769803776
              i64.eq
              local.tee $runtime
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 6
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 2
              i64.const 8589934592
              i32.const 1
              i32.const 4
              call $via_QTS_NewContext_243
              i32.const 6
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
              local.get 2
              i32.load offset=208
              local.tee $runtime
              local.get 11
              i64.store offset=32
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 7
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 2
              i64.const 8589934592
              i32.const 1
              i32.const 16
              call $via_QTS_NewContext_243
              i32.const 7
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
              local.get 2
              local.get 11
              i64.store offset=216
              local.get 11
              i64.const 25769803776
              i64.eq
              local.tee $runtime
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 8
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 2
              i32.const 3
              i32.const 8997
              i32.const 14
              i32.const 1
              i32.const 5
              i32.const -1
              i64.const 12884901888
              i32.const 32128
              i32.const 1
              i32.const 32144
              i32.const 3
              i32.const 0
              call $via_QTS_NewContext_71
              i32.const 8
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
              i64.const 25769803776
              i64.eq
              local.tee $runtime
              br_if 1 (;@4;)
              i32.const 0
              local.set 6
              local.get 2
              i32.const 104
              i32.add
              local.set $runtime
            end
            block  ;; label = @5
              loop  ;; label = @6
                local.get 5
                local.get 6
                i32.const 8
                i32.ne
                global.get 1
                select
                local.tee 5
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    i32.load offset=16
                    local.set 8
                    local.get 6
                    i32.const 216
                    i32.or
                    local.set 5
                  end
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 9
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 8
                    local.get 10
                    local.get 5
                    call $fn_134
                    i32.const 9
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 9
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    i32.const 2
                    i32.const 1
                    local.get 6
                    i32.const 7
                    i32.eq
                    select
                    local.set 8
                    local.get 6
                    i32.const 5
                    i32.shl
                    i32.const 32192
                    i32.add
                    local.set 5
                  end
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 10
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 2
                    i32.const -1
                    local.get 9
                    i32.const 14
                    local.get 8
                    i32.const 5
                    local.get 6
                    local.get 11
                    i32.const 0
                    i32.const 0
                    local.get 5
                    i32.const 2
                    i32.const 0
                    call $via_QTS_NewContext_71
                    i32.const 10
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
                    local.get 13
                    i64.const 25769803776
                    i64.eq
                    local.tee 5
                    br_if 3 (;@5;)
                    local.get 6
                    i32.const 3
                    i32.shl
                    local.tee 5
                    local.get $runtime
                    i32.add
                    local.set 7
                  end
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 11
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 2
                    local.get 13
                    i32.const 63
                    local.get 13
                    i32.const 0
                    call $fn_25
                    i32.const 11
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
                    local.get 7
                    local.get 14
                    i64.store
                  end
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 12
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 2
                    local.get 13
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
                  if  ;; label = @8
                    local.get 7
                    i64.load32_u offset=4
                    i64.const 32
                    i64.shl
                    local.tee 14
                    i64.const 25769803776
                    i64.eq
                    local.tee 5
                    br_if 3 (;@5;)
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
              local.get 4
              i32.const 13
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 2
                local.get 11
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
              local.get 4
              i32.const 14
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 2
                i32.const 2
                i32.const 4129
                i32.const 15
                i32.const 1
                i32.const 4
                i32.const 0
                i64.const 12884901888
                i32.const 32448
                i32.const 4
                i32.const 32512
                i32.const 40
                i32.const 2
                call $via_QTS_NewContext_71
                i32.const 14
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
                i64.const 25769803776
                i64.eq
                local.tee $runtime
                br_if 2 (;@4;)
                local.get 2
                local.get 11
                i64.store offset=80
                local.get 2
                i32.load offset=56
                i32.load offset=16
                local.tee $runtime
                i32.load16_u offset=4
                i32.const 128
                i32.or
                local.set 5
                local.get $runtime
                local.get 5
                i32.store16 offset=4
                local.get 2
                i32.load offset=56
                i64.load offset=16
                local.tee 11
                i32.wrap_i64
                local.tee 5
                i32.const 0
                local.get 11
                i64.const -4294967297
                i64.gt_u
                select
                local.set $runtime
              end
              global.get 1
              i32.eqz
              local.get 4
              i32.const 15
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 2
                local.get $runtime
                i32.const 1
                call $fn_286
                i32.const 15
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set $runtime
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.get $runtime
                i32.store offset=36
                local.get $runtime
                i32.eqz
                local.tee $runtime
                br_if 2 (;@4;)
                local.get 2
                i32.const 36
                i32.add
                local.set $runtime
              end
              global.get 1
              i32.eqz
              local.get 4
              i32.const 16
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 2
                local.get $runtime
                i32.const 0
                i32.const 50
                i32.const 10
                call $fn_138
                i32.const 16
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set $runtime
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get $runtime
                br_if 2 (;@4;)
                local.get 2
                i32.load offset=56
                i64.load offset=8
                local.tee 11
                i32.wrap_i64
                local.tee 5
                i32.const 0
                local.get 11
                i64.const -4294967297
                i64.gt_u
                select
                local.set $runtime
              end
              global.get 1
              i32.eqz
              local.get 4
              i32.const 17
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 2
                local.get $runtime
                i32.const 3
                call $fn_286
                i32.const 17
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set $runtime
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.get $runtime
                i32.store offset=40
                local.get $runtime
                i32.eqz
                local.tee $runtime
                br_if 2 (;@4;)
                local.get 2
                i32.const 40
                i32.add
                local.set $runtime
              end
              global.get 1
              i32.eqz
              local.get 4
              i32.const 18
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 2
                local.get $runtime
                i32.const 0
                i32.const 50
                i32.const 3
                call $fn_138
                i32.const 18
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 5
              end
              global.get 1
              i32.const 1
              local.get 5
              select
              i32.eqz
              br_if 1 (;@4;)
              global.get 1
              i32.eqz
              local.get 4
              i32.const 19
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 2
                local.get $runtime
                i32.const 0
                i32.const 226
                i32.const 3
                call $fn_138
                i32.const 19
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 5
              end
              global.get 1
              i32.const 1
              local.get 5
              select
              i32.eqz
              br_if 1 (;@4;)
              global.get 1
              i32.eqz
              local.get 4
              i32.const 20
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 2
                local.get $runtime
                i32.const 0
                i32.const 82
                i32.const 16
                call $fn_138
                i32.const 20
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set $runtime
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get $runtime
                br_if 2 (;@4;)
                local.get 2
                i32.load offset=56
                i64.load offset=8
                local.tee 11
                i32.wrap_i64
                local.tee 5
                i32.const 0
                local.get 11
                i64.const -4294967297
                i64.gt_u
                select
                local.set $runtime
              end
              global.get 1
              i32.eqz
              local.get 4
              i32.const 21
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 2
                local.get $runtime
                i32.const 3
                call $fn_286
                i32.const 21
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set $runtime
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.get $runtime
                i32.store offset=44
                local.get $runtime
                i32.eqz
                local.tee $runtime
                br_if 2 (;@4;)
                local.get 2
                i32.const 44
                i32.add
                local.set $runtime
              end
              global.get 1
              i32.eqz
              local.get 4
              i32.const 22
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 2
                local.get $runtime
                i32.const 0
                i32.const 50
                i32.const 3
                call $fn_138
                i32.const 22
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 5
              end
              global.get 1
              i32.const 1
              local.get 5
              select
              i32.eqz
              br_if 1 (;@4;)
              global.get 1
              i32.eqz
              local.get 4
              i32.const 23
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 2
                local.get $runtime
                i32.const 0
                i32.const 226
                i32.const 3
                call $fn_138
                i32.const 23
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 5
              end
              global.get 1
              i32.const 1
              local.get 5
              select
              i32.eqz
              br_if 1 (;@4;)
              global.get 1
              i32.eqz
              local.get 4
              i32.const 24
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 2
                local.get $runtime
                i32.const 0
                i32.const 82
                i32.const 3
                call $fn_138
                i32.const 24
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set $runtime
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get $runtime
                br_if 2 (;@4;)
                br 4 (;@2;)
              end
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 25
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 2
              local.get 11
              call $fn_20
              i32.const 25
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
          end
          global.get 1
          i32.eqz
          local.get 4
          i32.const 26
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 2
            call $fn_192
            i32.const 26
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        local.get 2
        i32.const 0
        global.get 1
        select
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 10
        i32.const -64
        i32.sub
        global.set 0
        local.get $intrinsics
        i32.eqz
        local.set 5
        local.get 2
        local.set $runtime
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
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
                  local.get 2
                  i32.eqz
                  local.tee $intrinsics
                  br_if 4 (;@3;)
                end
                global.get 1
                i32.eqz
                local.get 4
                i32.const 27
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 2
                  call $via_QTS_NewContext_650
                  i32.const 27
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set $intrinsics
                end
                global.get 1
                i32.const 1
                local.get $intrinsics
                select
                i32.eqz
                br_if 2 (;@4;)
                global.get 1
                i32.eqz
                local.get 4
                i32.const 28
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 2
                  call $via_QTS_NewContext_646
                  i32.const 28
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set $intrinsics
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get $intrinsics
                  br_if 3 (;@4;)
                  local.get 2
                  i32.const 9
                  i32.store offset=248
                end
                global.get 1
                i32.eqz
                local.get 4
                i32.const 29
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 2
                  call $via_QTS_NewContext_642
                  i32.const 29
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set $intrinsics
                end
                global.get 1
                i32.const 1
                local.get $intrinsics
                select
                i32.eqz
                br_if 2 (;@4;)
                global.get 1
                i32.eqz
                local.get 4
                i32.const 30
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 2
                  call $via_QTS_NewContext_640
                  i32.const 30
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set $intrinsics
                end
                global.get 1
                i32.const 1
                local.get $intrinsics
                select
                i32.eqz
                br_if 2 (;@4;)
                global.get 1
                i32.eqz
                local.get 4
                i32.const 31
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 2
                  call $via_QTS_NewContext_638
                  i32.const 31
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set $intrinsics
                end
                global.get 1
                i32.const 1
                local.get $intrinsics
                select
                i32.eqz
                br_if 2 (;@4;)
                global.get 1
                i32.eqz
                local.get 4
                i32.const 32
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 2
                  call $via_QTS_NewContext_636
                  i32.const 32
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set $intrinsics
                end
                global.get 1
                i32.const 1
                local.get $intrinsics
                select
                i32.eqz
                br_if 2 (;@4;)
                global.get 1
                i32.eqz
                local.get 4
                i32.const 33
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 2
                  call $via_QTS_NewContext_633
                  i32.const 33
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set $intrinsics
                end
                global.get 1
                i32.const 1
                local.get $intrinsics
                select
                i32.eqz
                br_if 2 (;@4;)
                global.get 1
                i32.eqz
                local.get 4
                i32.const 34
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 2
                  call $via_QTS_NewContext_631
                  i32.const 34
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set $intrinsics
                end
                global.get 1
                i32.const 1
                local.get $intrinsics
                select
                i32.eqz
                br_if 2 (;@4;)
                global.get 1
                i32.eqz
                local.get 4
                i32.const 35
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 2
                  call $via_QTS_NewContext_630
                  i32.const 35
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set $intrinsics
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get $intrinsics
                  br_if 3 (;@4;)
                  local.get 2
                  i32.load offset=16
                  local.tee $intrinsics
                  i32.load offset=64
                  i32.const 61
                  i32.ge_u
                  local.set 2
                end
                block  ;; label = @7
                  global.get 1
                  i32.const 1
                  local.get 2
                  select
                  i32.eqz
                  if  ;; label = @8
                    local.get $intrinsics
                    i32.load offset=68
                    i32.load offset=1440
                    local.tee 2
                    br_if 1 (;@7;)
                  end
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 36
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get $intrinsics
                    i32.const 25672
                    i32.const 60
                    i32.const 1
                    call $fn_319
                    i32.const 36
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
                  br_if 3 (;@4;)
                end
                global.get 1
                i32.eqz
                local.get 4
                i32.const 37
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get $runtime
                  i32.const 60
                  i32.const 13794
                  i32.const 10
                  i32.const 1
                  i32.const 4
                  i32.const 0
                  i64.const 12884901888
                  i32.const 0
                  i32.const 0
                  i32.const 39008
                  i32.const 2
                  i32.const 0
                  call $via_QTS_NewContext_71
                  i32.const 37
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 11
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 11
                  i64.const 25769803776
                  i64.eq
                  local.tee 2
                  br_if 3 (;@4;)
                end
                global.get 1
                i32.eqz
                local.get 4
                i32.const 38
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get $runtime
                  local.get 11
                  call $fn_20
                  i32.const 38
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get $intrinsics
                  i32.load offset=64
                  i32.const 62
                  i32.ge_u
                  local.set 2
                end
                block  ;; label = @7
                  global.get 1
                  i32.const 1
                  local.get 2
                  select
                  i32.eqz
                  if  ;; label = @8
                    local.get $intrinsics
                    i32.load offset=68
                    i32.load offset=1464
                    local.tee 2
                    br_if 1 (;@7;)
                  end
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 39
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get $intrinsics
                    i32.const 25684
                    i32.const 61
                    i32.const 1
                    call $fn_319
                    i32.const 39
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set $intrinsics
                  end
                  global.get 1
                  i32.const 1
                  local.get $intrinsics
                  select
                  i32.eqz
                  br_if 3 (;@4;)
                end
                global.get 1
                i32.eqz
                local.get 4
                i32.const 40
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get $runtime
                  i32.const 61
                  i32.const 3676
                  i32.const 11
                  i32.const 1
                  i32.const 4
                  i32.const 0
                  i64.const 12884901888
                  i32.const 0
                  i32.const 0
                  i32.const 39040
                  i32.const 3
                  i32.const 0
                  call $via_QTS_NewContext_71
                  i32.const 40
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 11
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 11
                  i64.const 25769803776
                  i64.eq
                  local.tee $intrinsics
                  br_if 3 (;@4;)
                end
                global.get 1
                i32.eqz
                local.get 4
                i32.const 41
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get $runtime
                  local.get 11
                  call $fn_20
                  i32.const 41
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
                local.get $runtime
                i32.eqz
                br_if 3 (;@3;)
                local.get $intrinsics
                i32.const 1
                i32.and
                local.set 2
              end
              local.get 2
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if (result i32)  ;; label = @6
                global.get 1
                i32.eqz
                local.get 4
                i32.const 42
                i32.eq
                i32.or
                if (result i32)  ;; label = @7
                  local.get $runtime
                  call $via_QTS_NewContext_650
                  i32.const 42
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                else
                  local.get 2
                end
              else
                local.get 2
              end
              local.get $intrinsics
              i32.const 2
              i32.and
              global.get 1
              select
              local.tee 2
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 4
                i32.const 43
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get $runtime
                  call $via_QTS_NewContext_646
                  i32.const 43
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 2
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get $intrinsics
                i32.const 4
                i32.and
                if  ;; label = @7
                  local.get $runtime
                  i32.const 9
                  i32.store offset=248
                end
                local.get $intrinsics
                i32.const 8
                i32.and
                local.set 2
              end
              local.get 2
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if (result i32)  ;; label = @6
                global.get 1
                i32.eqz
                local.get 4
                i32.const 44
                i32.eq
                i32.or
                if (result i32)  ;; label = @7
                  local.get $runtime
                  call $via_QTS_NewContext_642
                  i32.const 44
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                else
                  local.get 2
                end
              else
                local.get 2
              end
              local.get $intrinsics
              i32.const 16
              i32.and
              global.get 1
              select
              local.tee 2
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 4
                i32.const 45
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get $runtime
                  call $via_QTS_NewContext_640
                  i32.const 45
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 2
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get $intrinsics
                i32.const 32
                i32.and
                if  ;; label = @7
                  local.get $runtime
                  i32.const 12
                  i32.store offset=244
                end
                local.get $intrinsics
                i32.const 64
                i32.and
                local.set 2
              end
              local.get 2
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if (result i32)  ;; label = @6
                global.get 1
                i32.eqz
                local.get 4
                i32.const 46
                i32.eq
                i32.or
                if (result i32)  ;; label = @7
                  local.get $runtime
                  call $via_QTS_NewContext_638
                  i32.const 46
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                else
                  local.get 2
                end
              else
                local.get 2
              end
              local.get $intrinsics
              i32.const 128
              i32.and
              global.get 1
              select
              local.tee 2
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if (result i32)  ;; label = @6
                global.get 1
                i32.eqz
                local.get 4
                i32.const 47
                i32.eq
                i32.or
                if (result i32)  ;; label = @7
                  local.get $runtime
                  call $via_QTS_NewContext_636
                  i32.const 47
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                else
                  local.get 2
                end
              else
                local.get 2
              end
              local.get $intrinsics
              i32.const 256
              i32.and
              global.get 1
              select
              local.tee 2
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if (result i32)  ;; label = @6
                global.get 1
                i32.eqz
                local.get 4
                i32.const 48
                i32.eq
                i32.or
                if (result i32)  ;; label = @7
                  local.get $runtime
                  call $via_QTS_NewContext_633
                  i32.const 48
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                else
                  local.get 2
                end
              else
                local.get 2
              end
              local.get $intrinsics
              i32.const 512
              i32.and
              global.get 1
              select
              local.tee 2
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 4
                i32.const 49
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get $runtime
                  call $via_QTS_NewContext_631
                  i32.const 49
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 2
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get $intrinsics
                i32.const 1024
                i32.and
                i32.eqz
                local.tee $intrinsics
                br_if 1 (;@5;)
              end
              global.get 1
              i32.eqz
              local.get 4
              i32.const 50
              i32.eq
              i32.or
              if  ;; label = @6
                local.get $runtime
                call $via_QTS_NewContext_630
                i32.const 50
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set $intrinsics
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get $runtime
              i32.load offset=16
              local.set $intrinsics
              i32.const 88932
              i32.load
              local.tee 2
              i32.eqz
              if  ;; label = @6
                i32.const 88932
                i32.const 86924
                i32.load
                local.tee 2
                i32.store
                i32.const 86924
                local.get 2
                i32.const 1
                i32.add
                i32.store
              end
              local.get $intrinsics
              i32.load offset=64
              local.get 2
              i32.gt_u
              if  ;; label = @6
                local.get $intrinsics
                i32.load offset=68
                local.get 2
                i32.const 24
                i32.mul
                i32.add
                i32.load
                br_if 4 (;@2;)
              end
              i32.const 86904
              i32.load
              local.tee 6
              call $fn_66
              local.set 10
              local.get $intrinsics
              local.get 6
              local.get 10
              call $fn_626
              local.tee 6
              i32.eqz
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
              if  ;; label = @6
                i32.const 86904
                i32.load
                local.set 5
              end
              global.get 1
              i32.eqz
              local.get 4
              i32.const 51
              i32.eq
              i32.or
              if  ;; label = @6
                local.get $intrinsics
                local.get 5
                local.get 10
                i32.const 1
                call $fn_668
                i32.const 51
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 6
              end
              global.get 1
              local.get 6
              i32.or
              i32.eqz
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 52
            i32.eq
            i32.or
            if  ;; label = @5
              local.get $intrinsics
              local.get 2
              i32.const 86904
              local.get 6
              call $fn_625
              i32.const 52
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 53
            i32.eq
            i32.or
            if  ;; label = @5
              local.get $intrinsics
              local.get 6
              call $fn_124
              i32.const 53
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            local.get 2
            i32.or
            i32.eqz
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          local.get 4
          i32.const 54
          i32.eq
          i32.or
          if  ;; label = @4
            local.get $runtime
            call $fn_192
            i32.const 54
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        local.get $runtime
        i32.const 0
        global.get 1
        select
        local.set $runtime
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get $runtime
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
    local.get $runtime
    i32.store
    local.get 3
    local.get $intrinsics
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 5
    i32.store offset=12
    local.get 3
    local.get 11
    i64.store offset=16 align=4
    local.get 3
    local.get 6
    i32.store offset=24
    local.get 3
    local.get 7
    i32.store offset=28
    local.get 3
    local.get 8
    i32.store offset=32
    local.get 3
    local.get 9
    i32.store offset=36
    local.get 3
    local.get 10
    i32.store offset=40
    local.get 3
    local.get 13
    i64.store offset=44 align=4
    local.get 3
    local.get 14
    i64.store offset=52 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i32.const 0)
