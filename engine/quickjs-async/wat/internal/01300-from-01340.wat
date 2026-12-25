  ;; Function 1340
  ;; Initial table slot: 351
  (func $fn_1340 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 f64 f64 i64)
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
      f64.load offset=28 align=4
      local.set 12
      local.get 5
      i32.load offset=36
      local.set 7
      local.get 5
      i32.load offset=40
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
        local.set 10
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 8
        global.set 0
        local.get 2
        i32.eqz
        local.set 6
        i64.const 9221120194091417600
        i64.const -2251842763358208
        local.get 4
        select
        local.set 1
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          br_if 1 (;@2;)
          local.get 3
          i64.load
          local.tee 1
          i64.const 4294967295
          i64.le_u
          local.set 6
        end
        block  ;; label = @3
          block (result f64)  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 6
              if  ;; label = @6
                i32.const 1
                local.get 2
                local.get 2
                i32.const 1
                i32.le_s
                select
                local.set 9
                local.get 1
                i32.wrap_i64
                local.set 7
                i32.const 1
                local.set 6
                loop  ;; label = @7
                  local.get 6
                  local.get 9
                  i32.ne
                  if  ;; label = @8
                    local.get 7
                    f64.convert_i32_s
                    local.get 6
                    i32.const 3
                    i32.shl
                    local.get 3
                    i32.add
                    i64.load
                    local.tee 1
                    i64.const 4294967296
                    i64.ge_u
                    br_if 4 (;@4;)
                    drop
                    local.get 1
                    i32.wrap_i64
                    local.tee 11
                    local.get 7
                    i32.lt_s
                    local.set 5
                    local.get 7
                    local.get 11
                    local.get 5
                    select
                    local.get 7
                    local.get 11
                    local.get 7
                    local.get 11
                    i32.lt_s
                    select
                    local.get 4
                    select
                    local.set 7
                    local.get 6
                    i32.const 1
                    i32.add
                    local.set 6
                    br 1 (;@7;)
                  end
                end
                local.get 7
                i64.extend_i32_u
                local.set 1
                br 4 (;@2;)
              end
              local.get 8
              i32.const 8
              i32.add
              local.set 6
            end
            global.get 1
            i32.eqz
            local.get 10
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 6
              local.get 1
              call $fn_73
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 6
            end
            global.get 1
            if (result f64)  ;; label = @5
              local.get 12
            else
              local.get 6
              br_if 2 (;@3;)
              i32.const 1
              local.set 6
              local.get 8
              f64.load offset=8
            end
          end
          local.set 12
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            local.get 2
            local.get 2
            local.get 6
            i32.lt_s
            local.tee 7
            select
            local.set 2
          end
          loop  ;; label = @4
            local.get 7
            local.get 2
            local.get 6
            i32.ne
            global.get 1
            select
            local.tee 7
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                i32.const 3
                i32.shl
                local.get 3
                i32.add
                local.tee 7
                i64.load
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 10
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 8
                local.get 1
                call $fn_73
                i32.const 1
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
                local.get 7
                br_if 3 (;@3;)
                block  ;; label = @7
                  local.get 12
                  i64.reinterpret_f64
                  local.tee 14
                  i64.const 9223372036854775807
                  i64.and
                  local.tee 1
                  i64.const 9218868437227405312
                  i64.gt_u
                  local.tee 7
                  br_if 0 (;@7;)
                  local.get 8
                  f64.load
                  local.tee 13
                  i64.reinterpret_f64
                  local.tee 1
                  i64.const 9223372036854775807
                  i64.and
                  i64.const 9218868437227405312
                  i64.gt_u
                  local.tee 7
                  if  ;; label = @8
                    local.get 13
                    local.set 12
                    br 1 (;@7;)
                  end
                  local.get 12
                  f64.const 0x0p+0 (;=0;)
                  f64.eq
                  local.tee 7
                  local.get 13
                  f64.const 0x0p+0 (;=0;)
                  f64.eq
                  i32.and
                  local.set 9
                  local.get 4
                  if  ;; label = @8
                    local.get 9
                    if  ;; label = @9
                      local.get 1
                      local.get 14
                      i64.and
                      local.tee 1
                      f64.reinterpret_i64
                      local.set 12
                      br 2 (;@7;)
                    end
                    local.get 12
                    local.get 12
                    local.get 13
                    f64.max
                    local.get 13
                    i64.reinterpret_f64
                    i64.const 9223372036854775807
                    i64.and
                    i64.const 9218868437227405312
                    i64.gt_u
                    select
                    local.get 13
                    local.get 12
                    i64.reinterpret_f64
                    i64.const 9223372036854775807
                    i64.and
                    local.tee 1
                    i64.const 9218868437227405312
                    i64.le_u
                    local.tee 7
                    select
                    local.set 12
                    br 1 (;@7;)
                  end
                  local.get 9
                  if  ;; label = @8
                    local.get 1
                    local.get 14
                    i64.or
                    local.tee 1
                    f64.reinterpret_i64
                    local.set 12
                    br 1 (;@7;)
                  end
                  local.get 12
                  local.get 12
                  local.get 13
                  f64.min
                  local.get 13
                  i64.reinterpret_f64
                  i64.const 9223372036854775807
                  i64.and
                  i64.const 9218868437227405312
                  i64.gt_u
                  select
                  local.get 13
                  local.get 12
                  i64.reinterpret_f64
                  i64.const 9223372036854775807
                  i64.and
                  local.tee 1
                  i64.const 9218868437227405312
                  i64.le_u
                  local.tee 7
                  select
                  local.set 12
                end
                local.get 6
                i32.const 1
                i32.add
                local.set 6
                br 2 (;@4;)
              end
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            block  ;; label = @5
              local.get 12
              f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
              f64.le
              local.get 12
              f64.const -0x1p+31 (;=-2.14748e+09;)
              f64.ge
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 12
                i64.reinterpret_f64
                local.set 1
                br 1 (;@5;)
              end
              local.get 12
              i64.reinterpret_f64
              local.tee 1
              local.get 12
              i32.trunc_sat_f64_s
              local.tee 0
              f64.convert_i32_s
              i64.reinterpret_f64
              i64.ne
              br_if 0 (;@5;)
              local.get 0
              i64.extend_i32_u
              local.set 1
              br 3 (;@2;)
            end
            i64.const -42949672960
            local.get 1
            i64.const 9221120279990763520
            i64.sub
            local.get 12
            i64.reinterpret_f64
            i64.const 9223372036854775807
            i64.and
            i64.const 9218868437227405312
            i64.gt_u
            select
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
        local.get 8
        i32.const 16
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
    local.get 12
    f64.store offset=28 align=4
    local.get 5
    local.get 7
    i32.store offset=36
    local.get 5
    local.get 8
    i32.store offset=40
    global.get 2
    global.get 2
    i32.load
    i32.const 44
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1341
  ;; Initial table slot: 394
  (func $fn_1341 (type 2) (param i32 i64 i32 i32) (result i64)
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
        i32.const 0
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
  ;; Function 1342
  ;; Initial table slot: 393
  (func $fn_1342 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i64 i64 i64 i64)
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
      local.set 6
      local.get 4
      i64.load offset=28 align=4
      local.set 7
      local.get 4
      i64.load offset=36 align=4
      local.set 8
      local.get 4
      i64.load offset=44 align=4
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
        local.get 3
        i64.load
        local.tee 8
        local.set 6
        local.get 2
        i32.const 4
        i32.ge_s
        if  ;; label = @3
          local.get 3
          i64.load offset=24
          local.set 6
        end
        local.get 8
        i64.const -4294967297
        i64.le_u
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
        local.set 7
        local.get 3
        i64.load offset=8
        local.set 9
        local.get 3
        i64.load offset=16
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 9
        call $fn_50
        i32.const 1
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
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          br_if 1 (;@2;)
          local.get 1
          i64.const -38654705664
          i64.ge_u
          local.tee 3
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
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 8
          local.get 2
          local.get 1
          local.get 6
          i32.const 0
          call $fn_162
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
        local.get 5
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_26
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
          local.get 3
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          local.get 3
          i32.const 0
          i32.ne
          i64.extend_i32_u
          i64.const 4294967296
          i64.or
          local.set 7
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
    local.get 6
    i64.store offset=20 align=4
    local.get 4
    local.get 7
    i64.store offset=28 align=4
    local.get 4
    local.get 8
    i64.store offset=36 align=4
    local.get 4
    local.get 9
    i64.store offset=44 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 52
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1343
  ;; Initial table slot: 269
  (func $fn_1343 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32)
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
      i64.load offset=4 align=4
      local.set 1
      local.get 4
      i32.load offset=12
      local.set 2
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i64.load
        local.tee 1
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
            local.get 4
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              local.get 5
              i32.eqz
              i32.or
              if  ;; label = @6
                local.get 0
                call $fn_38
                i32.const 0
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
              local.get 1
              i64.const -38654705664
              i64.lt_u
              br_if 2 (;@3;)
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
              local.get 1
              return
            end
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
            call $fn_382
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          global.get 1
          if (result i32)  ;; label = @4
            local.get 2
          else
            local.get 2
            i32.const 0
            i32.lt_s
            br_if 2 (;@2;)
            local.get 4
            if  ;; label = @5
              local.get 2
              i32.const 0
              i32.ne
              i64.extend_i32_u
              i64.const 4294967296
              i64.or
              return
            end
            local.get 2
            i32.eqz
          end
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 5
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 14493
              i32.const 0
              call $fn_23
              i32.const 2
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
        i64.const 25769803776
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
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1344
  ;; Initial table slot: 392
  (func $fn_1344 (type 2) (param i32 i64 i32 i32) (result i64)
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
      local.tee 5
      i32.load
      local.set 0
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
      if (result i32)  ;; label = @2
        local.get 2
      else
        local.get 3
        i64.load
        local.tee 1
        i64.const -4294967297
        i64.le_u
      end
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 4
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
      local.get 4
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 3
        i32.const 0
        call $via_QTS_Dump_312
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
  ;; Function 1345
  ;; Initial table slot: 268
  (func $fn_1345 (type 5) (param i32 i64 i32 i32 i32) (result i64)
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
      local.tee 6
      i32.load
      local.set 0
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
        local.set 5
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          if (result i32)  ;; label = @4
            local.get 2
          else
            local.get 3
            i64.load
            local.tee 1
            i64.const -4294967297
            i64.le_u
          end
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            local.get 4
            i32.or
            i32.eqz
            if  ;; label = @5
              i64.const 4294967296
              return
            end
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
            local.get 1
            call $fn_157
            i32.const 1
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
          i32.ge_s
          i32.and
          br_if 1 (;@2;)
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
        i32.const 0
        i32.ne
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
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1346
  ;; Initial table slot: 391
  (func $fn_1346 (type 2) (param i32 i64 i32 i32) (result i64)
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
        local.get 3
        i64.load
        local.tee 6
        i64.const -4294967297
        i64.le_u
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
        local.get 3
        i64.load offset=8
        local.set 7
        i64.const 25769803776
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 7
        call $fn_50
        i32.const 1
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
        local.get 5
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          local.get 2
          call $fn_76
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
        local.get 5
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_26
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
          local.get 3
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          local.get 3
          i32.const 0
          i32.ne
          i64.extend_i32_u
          i64.const 4294967296
          i64.or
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
  ;; Function 1347
  ;; Initial table slot: 261
  (func $fn_1347 (type 5) (param i32 i64 i32 i32 i32) (result i64)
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
      local.tee 6
      i32.load
      local.set 0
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
        local.set 5
      end
      global.get 1
      if (result i32)  ;; label = @2
        local.get 2
      else
        local.get 3
        i64.load
        local.tee 1
        i64.const -4294967297
        i64.gt_u
        local.get 4
        i32.eqz
        local.get 1
        i64.const -8589934592
        i64.and
        i64.const 8589934592
        i64.ne
        i32.and
        i32.or
        i32.eqz
      end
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
      local.get 5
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
  ;; Function 1348
  ;; Initial table slot: 390
  (func $fn_1348 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64 i64)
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
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          if (result i32)  ;; label = @4
            local.get 6
          else
            local.get 3
            i64.load
            local.tee 1
            i64.const -4294967297
            i64.le_u
          end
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
            local.get 3
            i64.load offset=8
            local.set 8
            local.get 1
            local.set 7
            local.get 2
            i32.const 3
            i32.ge_s
            local.tee 2
            if (result i64)  ;; label = @5
              local.get 3
              i64.load offset=16
            else
              local.get 7
            end
            local.set 7
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 8
            call $fn_50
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
        local.get 2
        local.get 7
        i32.const 0
        call $fn_25
        i32.const 2
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 3
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_26
        i32.const 3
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
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1349
  ;; Initial table slot: 389
  (func $fn_1349 (type 2) (param i32 i64 i32 i32) (result i64)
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
        local.get 3
        i64.load
        local.tee 6
        i64.const -4294967297
        i64.le_u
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
        local.get 3
        i64.load offset=8
        local.set 7
        i64.const 25769803776
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 7
        call $fn_50
        i32.const 1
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
        local.get 5
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          local.get 2
          i32.const 0
          call $fn_219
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
        local.get 5
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_26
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
          local.get 3
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          local.get 3
          i32.const 0
          i32.ne
          i64.extend_i32_u
          i64.const 4294967296
          i64.or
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
  ;; Function 1350
  ;; Initial table slot: 263
  (func $fn_1350 (type 5) (param i32 i64 i32 i32 i32) (result i64)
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
      local.set 7
      local.get 5
      i64.load offset=32 align=4
      local.set 8
      local.get 5
      i64.load offset=40 align=4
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
        local.get 3
        i64.load
        local.tee 1
        i64.const -4294967297
        i64.le_u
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
        local.get 6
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
        local.get 3
        i64.load offset=16
        local.set 8
        local.get 3
        i64.load offset=8
        local.set 9
        i64.const 25769803776
        local.set 7
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 9
        call $fn_50
        i32.const 1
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
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          br_if 1 (;@2;)
          i32.const 0
          i32.const 16384
          local.get 4
          select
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
          local.get 1
          local.get 2
          local.get 8
          local.get 3
          call $fn_841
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
        local.get 6
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_26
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
          local.get 3
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          local.get 4
          if  ;; label = @4
            local.get 3
            i32.const 0
            i32.ne
            i64.extend_i32_u
            i64.const 4294967296
            i64.or
            return
          end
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
          local.get 1
          local.set 7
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
    i64.store offset=24 align=4
    local.get 5
    local.get 8
    i64.store offset=32 align=4
    local.get 5
    local.get 9
    i64.store offset=40 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 48
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1351
  ;; Initial table slot: 388
  (func $fn_1351 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64 i64)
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
      local.set 7
      local.get 4
      i64.load offset=32 align=4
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 5
        global.set 0
        local.get 3
        i64.load offset=8
        local.set 7
        local.get 2
        i32.const 3
        i32.lt_s
        local.set 2
        local.get 3
        i64.load
        local.tee 8
        local.set 1
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                br_if 1 (;@5;)
                local.get 3
                i64.load offset=16
                local.tee 1
                i64.const -4294967296
                i64.ge_u
                local.tee 2
                if  ;; label = @7
                  local.get 1
                  i32.wrap_i64
                  i32.load8_u offset=5
                  i32.const 16
                  i32.and
                  local.tee 2
                  br_if 2 (;@5;)
                end
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.eqz
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_279
                i32.const 0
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
            local.get 2
            local.get 5
            i32.const 12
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
            if  ;; label = @5
              local.get 0
              local.get 2
              local.get 7
              call $fn_536
              i32.const 1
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
            br_if 1 (;@3;)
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
          local.get 5
          i32.load offset=12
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
          local.get 8
          local.get 1
          local.get 3
          local.get 2
          call $fn_339
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 1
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
          local.get 3
          call $fn_423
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
        local.get 5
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
    local.get 7
    i64.store offset=24 align=4
    local.get 4
    local.get 8
    i64.store offset=32 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1352
  ;; Initial table slot: 387
  (func $fn_1352 (type 2) (param i32 i64 i32 i32) (result i64)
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
        i32.const 8
        i32.add
        local.set 2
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
        local.get 3
        local.get 2
        i32.const 2
        call $fn_425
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
  ;; Function 1353
  ;; Initial table slot: 396
  (func $fn_1353 (type 2) (param i32 i64 i32 i32) (result i64)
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
      local.tee 5
      i32.load
      local.set 0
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
      if (result i32)  ;; label = @2
        local.get 2
      else
        local.get 3
        i64.load
        local.tee 1
        i64.const -4294967296
        i64.and
        i64.const -34359738368
        i64.ne
      end
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 4
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 12067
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
        local.get 1
        i32.wrap_i64
        local.tee 0
        i32.load offset=8
        i32.const -1073741825
        i32.le_s
        if (result i64)  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.const 1
          i32.add
          i32.store
          local.get 1
          i64.const -30064771072
          i64.or
        else
          i64.const 12884901888
        end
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
  ;; Function 1354
  ;; Initial table slot: 395
  (func $fn_1354 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i64)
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
      i64.load offset=4 align=4
      local.set 1
      local.get 4
      i32.load offset=12
      local.set 2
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
        call $fn_41
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      i64.const 25769803776
      local.get 4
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
      local.tee 4
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if (result i64)  ;; label = @2
        local.get 2
        local.get 1
        i32.wrap_i64
        global.get 1
        select
        local.set 2
        global.get 1
        i32.eqz
        local.get 5
        i32.const 1
        i32.eq
        i32.or
        if (result i64)  ;; label = @3
          local.get 0
          local.get 2
          i32.const 2
          call $fn_530
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        else
          local.get 1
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
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1355
  ;; Initial table slot: 399
  (func $fn_1355 (type 7) (param i32 i64) (result i64)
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
      i64.load offset=16 align=4
      local.set 5
      local.get 3
      i32.load offset=24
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
      local.get 2
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_586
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
        i64.const 25769803776
        i64.eq
        if  ;; label = @3
          local.get 1
          return
        end
        local.get 1
        i32.wrap_i64
        local.tee 4
        i32.load offset=4
        i32.const -2147483648
        i32.ne
        local.set 3
        i64.const 12884901888
        local.set 5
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
          local.get 0
          i32.load offset=16
          local.get 4
          call $fn_180
          local.set 4
        end
        global.get 1
        i32.eqz
        local.get 2
        i32.const 1
        i32.eq
        i32.or
        if (result i64)  ;; label = @3
          local.get 0
          local.get 4
          call $fn_52
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        else
          local.get 5
        end
        local.set 5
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
        local.get 5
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
    local.get 2
    local.get 5
    i64.store offset=16 align=4
    local.get 2
    local.get 3
    i32.store offset=24
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1356
  ;; Initial table slot: 398
  (func $fn_1356 (type 2) (param i32 i64 i32 i32) (result i64)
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
        call $fn_586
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
