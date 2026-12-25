  ;; Function 1124
  ;; Initial table slot: 56
  (func $fn_1124 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64 i64)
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
      local.set 9
      local.get 6
      i32.load offset=36
      local.set 7
      local.get 6
      i64.load offset=40 align=4
      local.set 10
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
        i32.const 32
        i32.sub
        local.tee 5
        global.set 0
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 45
        call $via_QTS_Eval_45
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 2
      end
      local.get 3
      local.get 2
      i32.eqz
      global.get 1
      select
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            br_if 1 (;@3;)
            local.get 2
            i64.load
            local.tee 9
            i64.const -4294967296
            i64.and
            local.tee 10
            i64.const 12884901888
            i64.ne
            local.set 3
            i64.const 12884901888
            local.set 1
          end
          block  ;; label = @4
            local.get 3
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              block (result i32)  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 9
                  i32.wrap_i64
                  local.tee 3
                  i32.load16_u offset=6
                  i32.const 21
                  i32.sub
                  i32.const 65535
                  i32.and
                  i32.const 11
                  i32.le_u
                  local.set 7
                end
                block  ;; label = @7
                  local.get 7
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      call $via_QTS_bjson_decode_94
                      i32.eqz
                      local.tee 7
                      br_if 2 (;@7;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 8
                    i32.const 1
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      call $via_QTS_bjson_decode_148
                      i32.const 1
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
                  local.get 3
                  local.get 5
                  i32.const 28
                  i32.add
                  global.get 1
                  select
                  local.set 3
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 9
                    call $fn_220
                    i32.const 2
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
                    br_if 5 (;@3;)
                    local.get 3
                    br 2 (;@6;)
                  end
                end
                local.get 7
                local.get 3
                i32.const 40
                i32.add
                global.get 1
                select
              end
              local.set 7
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.load offset=12
                local.tee 3
                local.get 7
                i32.load
                i32.lt_u
                br_if 2 (;@4;)
                local.get 2
                i64.load
                local.set 9
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 9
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
                local.get 2
                i64.const 12884901888
                i64.store
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 4
              i32.const 1
              i32.store
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 3
            i32.const 1
            i32.add
            i32.store offset=12
            local.get 4
            i32.const 0
            i32.store
            local.get 2
            i32.load offset=8
            i32.eqz
            local.tee 4
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 3
                i64.extend_i32_u
                local.set 1
                br 4 (;@2;)
              end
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
              select
              local.set 1
              br 3 (;@2;)
            end
            local.get 2
            i64.load
            local.set 9
            i64.const 25769803776
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 9
            local.get 3
            call $fn_164
            i32.const 4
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
            local.get 9
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            local.tee 4
            br_if 2 (;@2;)
            local.get 2
            i32.load offset=8
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 9
              local.set 1
              br 3 (;@2;)
            end
            local.get 5
            local.get 9
            i64.store offset=8
            local.get 5
            local.get 3
            i32.const 0
            i32.ge_s
            if (result i64)  ;; label = @5
              local.get 3
              i64.extend_i32_u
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
              select
            end
            local.tee 1
            i64.store
            local.get 1
            local.set 10
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 2
            local.get 5
            call $fn_340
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
          local.get 8
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 9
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
          local.get 8
          i32.const 7
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 10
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
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.const 0
          i32.store
          i64.const 25769803776
          local.set 1
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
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
    local.get 9
    i64.store offset=28 align=4
    local.get 6
    local.get 7
    i32.store offset=36
    local.get 6
    local.get 10
    i64.store offset=40 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 48
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1125
  ;; Initial table slot: 54
  (func $fn_1125 (type 22) (param i32 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i32 i32 i32 i32 i32 i32)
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
      local.tee 8
      i32.load
      local.set 0
      local.get 8
      i32.load offset=8
      local.set 2
      local.get 8
      i64.load offset=12 align=4
      local.set 3
      local.get 8
      i32.load offset=20
      local.set 10
      local.get 8
      i64.load offset=24 align=4
      local.set 4
      local.get 8
      i64.load offset=32 align=4
      local.set 6
      local.get 8
      i32.load offset=40
      local.set 11
      local.get 8
      i32.load offset=44
      local.set 12
      local.get 8
      i32.load offset=48
      local.set 13
      local.get 8
      i64.load offset=52 align=4
      local.set 7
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
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 48
        i32.sub
        local.tee 1
        global.set 0
        local.get 2
        i64.load offset=16
        local.tee 3
        i64.const 32
        i64.shr_u
        i64.const 4294967291
        i64.sub
        local.tee 4
        i64.const -3
        i64.le_u
        local.set 10
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 10
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 9
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 23205
              i32.const 0
              call $fn_23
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
            local.get 2
            i64.load offset=32
            local.set 6
            local.get 2
            i64.load offset=24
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
            local.get 3
            call $fn_207
            i32.const 1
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
            local.get 11
            i32.eqz
            local.tee 10
            if  ;; label = @5
              i32.const 0
              local.set 11
              br 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          local.get 9
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 4
            call $fn_207
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 13
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 13
            i32.eqz
            local.tee 10
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 9
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 11
            local.get 13
            local.get 6
            call $fn_728
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 10
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                global.get 1
                i32.const 1
                local.get 12
                local.get 10
                i32.eqz
                global.get 1
                select
                local.tee 12
                select
                i32.eqz
                br_if 0 (;@6;)
                global.get 1
                i32.eqz
                local.get 9
                i32.const 4
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 10
                  call $fn_528
                  i32.const 4
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 12
                end
                global.get 1
                i32.const 2
                i32.eq
                local.get 12
                local.get 12
                i32.const 0
                i32.lt_s
                global.get 1
                select
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  local.get 9
                  i32.const 5
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    i32.const 1
                    call $fn_762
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
                  local.get 10
                  local.get 10
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                  local.get 10
                  i64.extend_i32_u
                  i64.const -12884901888
                  i64.or
                  local.set 3
                end
                global.get 1
                i32.eqz
                local.get 9
                i32.const 6
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 3
                  call $via_QTS_Eval_777
                  i32.const 6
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
                  local.tee 4
                  i64.const 25769803776
                  i64.ne
                  br_if 2 (;@5;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.load offset=16
                local.tee 10
                i64.load offset=136
                local.set 3
                local.get 10
                i64.const 17179869184
                i64.store offset=136
                local.get 1
                local.get 3
                i64.store
                local.get 2
                i64.load offset=8
                local.set 3
              end
              global.get 1
              i32.eqz
              local.get 9
              i32.const 7
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
                i64.const 12884901888
                i32.const 1
                local.get 1
                call $fn_29
                i32.const 7
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 3
              end
              global.get 1
              i32.eqz
              local.get 9
              i32.const 8
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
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
                local.get 1
                i64.load
                local.set 3
              end
              global.get 1
              i32.eqz
              local.get 9
              i32.const 9
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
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
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 10
              local.get 10
              i32.load
              i32.const 1
              i32.add
              i32.store
              local.get 1
              local.get 2
              i64.load
              i64.store
              local.get 2
              i64.load offset=8
              local.set 4
              local.get 1
              local.get 3
              i64.store offset=16
              local.get 1
              local.get 4
              i64.store offset=8
            end
            global.get 1
            i32.eqz
            local.get 9
            i32.const 10
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 57
              i32.const 0
              i32.const 0
              i32.const 3
              local.get 1
              call $fn_112
              i32.const 10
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
              local.get 1
              local.get 4
              i64.store offset=32
            end
            global.get 1
            i32.eqz
            local.get 9
            i32.const 11
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 58
              i32.const 0
              i32.const 0
              i32.const 3
              local.get 1
              call $fn_112
              i32.const 11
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
              local.get 1
              local.get 7
              i64.store offset=40
            end
            global.get 1
            i32.eqz
            local.get 9
            i32.const 12
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 3
              call $fn_20
              i32.const 12
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            local.get 2
            local.get 1
            i32.const 32
            i32.add
            global.get 1
            select
            local.set 2
            global.get 1
            i32.eqz
            local.get 9
            i32.const 13
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 6
              local.get 0
              local.get 2
              call $via_QTS_Eval_527
              i32.const 13
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 3
            end
            global.get 1
            i32.eqz
            local.get 9
            i32.const 14
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 3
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
            local.get 9
            i32.const 15
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 4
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
            local.get 9
            i32.const 16
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 7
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
            local.get 9
            i32.const 17
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 6
              call $fn_20
              i32.const 17
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
          end
          global.get 1
          i32.eqz
          local.get 9
          i32.const 18
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 13
            call $fn_82
            i32.const 18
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
          local.get 0
          i32.load offset=16
          local.tee 10
          i64.load offset=136
          local.set 3
          local.get 10
          i64.const 17179869184
          i64.store offset=136
          local.get 1
          local.get 3
          i64.store
          local.get 2
          i64.load offset=8
          local.set 3
        end
        global.get 1
        i32.eqz
        local.get 9
        i32.const 19
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          i64.const 12884901888
          i32.const 1
          local.get 1
          call $fn_29
          i32.const 19
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 3
        end
        global.get 1
        i32.eqz
        local.get 9
        i32.const 20
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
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
          local.get 1
          i64.load
          local.set 3
        end
        global.get 1
        i32.eqz
        local.get 9
        i32.const 21
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          call $fn_20
          i32.const 21
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      global.get 1
      i32.eqz
      local.get 9
      i32.const 22
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 11
        call $fn_82
        i32.const 22
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 48
        i32.add
        global.set 0
        i64.const 12884901888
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
    i64.store offset=12 align=4
    local.get 8
    local.get 10
    i32.store offset=20
    local.get 8
    local.get 4
    i64.store offset=24 align=4
    local.get 8
    local.get 6
    i64.store offset=32 align=4
    local.get 8
    local.get 11
    i32.store offset=40
    local.get 8
    local.get 12
    i32.store offset=44
    local.get 8
    local.get 13
    i32.store offset=48
    local.get 8
    local.get 7
    i64.store offset=52 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i64.const 0)
