  ;; Function 1365
  ;; Initial table slot: 221
  (func $fn_1365 (type 2) (param i32 i64 i32 i32) (result i64)
    call $fn_853
    local.tee 1
    i64.const 2147483648
    i64.add
    i64.const 4294967295
    i64.le_u
    if  ;; label = @1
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
    select)
  ;; Function 1366
  ;; Initial table slot: 232
  (func $fn_1366 (type 2) (param i32 i64 i32 i32) (result i64)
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
        local.set 7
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
      local.get 5
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 1
        call $fn_346
        i32.const 1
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
        local.tee 6
        i64.const 25769803776
        i64.eq
        local.set 3
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          br_if 1 (;@2;)
          local.get 8
          i64.const 32
          i64.shr_u
          local.tee 6
          i64.const 0
          i64.ne
          local.get 6
          i32.wrap_i64
          i32.const 9
          i32.add
          i32.const 17
          i32.lt_u
          i32.and
          i32.eqz
          local.set 3
        end
        local.get 3
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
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
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 3
            local.get 8
            call $fn_73
            i32.const 2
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
            br_if 2 (;@2;)
            i64.const 8589934592
            local.set 7
            local.get 2
            i64.load offset=8
            i64.const 9218868437227405312
            i64.and
            local.tee 6
            i64.const 9218868437227405312
            i64.eq
            local.tee 3
            br_if 2 (;@2;)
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
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 13443
          call $fn_296
          i32.const 3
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
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 0
          local.get 6
          call $fn_49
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
          local.get 5
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 16862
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
          local.get 5
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 6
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
        global.get 1
        i32.eqz
        local.get 5
        i32.const 6
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          local.get 1
          i32.const 0
          i32.const 0
          call $fn_62
          i32.const 6
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 7
        end
      end
      global.get 1
      i32.eqz
      local.get 5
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
      local.get 5
      i32.const 8
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 8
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
    local.get 6
    i64.store offset=20 align=4
    local.get 4
    local.get 7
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
  ;; Function 1367
  ;; Initial table slot: 231
  (func $fn_1367 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 f64 i64 i64 i64)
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
        local.get 2
        i32.const 8
        i32.add
        local.set 5
        i64.const 25769803776
        local.set 9
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 5
        local.get 1
        call $fn_363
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
          local.set 10
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
          local.get 10
          call $fn_73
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
          block (result i64)  ;; label = @4
            local.get 2
            f64.load offset=8
            local.tee 8
            i64.reinterpret_f64
            i64.const 9223372036854775807
            i64.and
            i64.const 9218868437227405311
            i64.le_u
            if  ;; label = @5
              local.get 8
              f64.trunc
              local.tee 8
              f64.const 0x1.dbp+10 (;=1900;)
              f64.add
              local.get 8
              local.get 8
              f64.const 0x1.9p+6 (;=100;)
              f64.lt
              select
              local.get 8
              local.get 8
              f64.const 0x0p+0 (;=0;)
              f64.ge
              select
              local.set 8
            end
            block  ;; label = @5
              local.get 8
              f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
              f64.le
              local.get 8
              f64.const -0x1p+31 (;=-2.14748e+09;)
              f64.ge
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 8
                i64.reinterpret_f64
                local.set 9
                br 1 (;@5;)
              end
              local.get 8
              i64.reinterpret_f64
              local.tee 9
              local.get 8
              i32.trunc_sat_f64_s
              local.tee 3
              f64.convert_i32_s
              i64.reinterpret_f64
              i64.ne
              br_if 0 (;@5;)
              local.get 3
              i64.extend_i32_u
              br 1 (;@4;)
            end
            i64.const -42949672960
            local.get 9
            i64.const 9221120279990763520
            i64.sub
            local.get 8
            i64.reinterpret_f64
            i64.const 9223372036854775807
            i64.and
            i64.const 9218868437227405312
            i64.gt_u
            select
          end
          local.tee 9
          i64.store
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 1
          local.get 2
          i32.const 17
          call $fn_848
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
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
    local.get 6
    i32.store offset=40
    global.get 2
    global.get 2
    i32.load
    i32.const 44
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1368
  ;; Initial table slot: 229
  (func $fn_1368 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 f64 i64 i64 i64)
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
      f64.load offset=20 align=4
      local.set 8
      local.get 4
      i64.load offset=28 align=4
      local.set 9
      local.get 4
      i32.load offset=36
      local.set 5
      local.get 4
      i64.load offset=40 align=4
      local.set 10
      local.get 4
      i32.load offset=48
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
        local.get 2
        i32.const 8
        i32.add
        local.set 5
        i64.const 25769803776
        local.set 9
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 5
        local.get 1
        call $fn_363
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
          local.set 10
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
          local.get 10
          call $fn_73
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
          f64.load offset=8
          local.tee 8
          f64.trunc
          f64.const 0x0p+0 (;=0;)
          f64.add
          f64.const nan (;=nan;)
          local.get 8
          f64.abs
          f64.const 0x1.eb208c2dcp+52 (;=8.64e+15;)
          f64.le
          select
          local.set 8
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 8
          call $fn_849
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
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
    f64.store offset=20 align=4
    local.get 4
    local.get 9
    i64.store offset=28 align=4
    local.get 4
    local.get 5
    i32.store offset=36
    local.get 4
    local.get 10
    i64.store offset=40 align=4
    local.get 4
    local.get 6
    i32.store offset=48
    global.get 2
    global.get 2
    i32.load
    i32.const 52
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1369
  ;; Initial table slot: 228
  (func $fn_1369 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 f64)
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
        i32.const 80
        i32.sub
        local.tee 2
        global.set 0
        local.get 4
        i32.const 15
        i32.and
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        i32.const 0
        call $fn_591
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
        block (result i64)  ;; label = @3
          i64.const 25769803776
          local.get 0
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          drop
          i64.const -42949672960
          local.get 0
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 4
          i32.const 256
          i32.and
          if  ;; label = @4
            local.get 2
            local.get 2
            f64.load
            f64.const -0x1.dbp+10 (;=-1900;)
            f64.add
            f64.store
          end
          block  ;; label = @4
            local.get 2
            local.get 4
            i32.const 4
            i32.shr_u
            i32.const 15
            i32.and
            i32.const 3
            i32.shl
            i32.add
            f64.load
            local.tee 6
            f64.const -0x1p+31 (;=-2.14748e+09;)
            f64.ge
            local.get 6
            f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
            f64.le
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 6
              i64.reinterpret_f64
              local.set 1
              br 1 (;@4;)
            end
            local.get 6
            i64.reinterpret_f64
            local.tee 1
            local.get 6
            i32.trunc_sat_f64_s
            local.tee 0
            f64.convert_i32_s
            i64.reinterpret_f64
            i64.ne
            br_if 0 (;@4;)
            local.get 0
            i64.extend_i32_u
            br 1 (;@3;)
          end
          i64.const -42949672960
          local.get 1
          i64.const 9221120279990763520
          i64.sub
          local.get 6
          i64.reinterpret_f64
          i64.const 9223372036854775807
          i64.and
          i64.const 9218868437227405312
          i64.gt_u
          select
        end
        local.get 2
        i32.const 80
        i32.add
        global.set 0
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
  ;; Function 1370
  ;; Initial table slot: 227
  (func $fn_1370 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 f64)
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
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        local.get 2
        i32.const 8
        i32.add
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 3
        local.get 1
        call $fn_363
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
        block (result i64)  ;; label = @3
          i64.const 25769803776
          local.get 0
          br_if 0 (;@3;)
          drop
          i64.const -42949672960
          local.get 2
          f64.load offset=8
          local.tee 5
          i64.reinterpret_f64
          i64.const 9223372036854775807
          i64.and
          i64.const 9218868437227405312
          i64.gt_u
          br_if 0 (;@3;)
          drop
          local.get 5
          f64.trunc
          i64.trunc_sat_f64_s
          call $fn_590
          i64.extend_i32_u
        end
        local.get 2
        i32.const 16
        i32.add
        global.set 0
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
  ;; Function 1371
  ;; Initial table slot: 226
  (func $fn_1371 (type 2) (param i32 i64 i32 i32) (result i64)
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
      block  ;; label = @2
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
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          i64.load
          local.tee 6
          i64.const 32
          i64.shr_u
          i64.const 4294967291
          i64.sub
          i64.const -2
          i64.lt_u
          local.set 2
        end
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
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 6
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
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.eqz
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
            local.get 2
            call $fn_26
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
            i32.const 17
            local.set 3
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.const 74
                  i32.sub
                  br_table 2 (;@5;) 4 (;@3;) 1 (;@6;) 4 (;@3;) 4 (;@3;) 2 (;@5;) 0 (;@7;)
                end
                local.get 2
                i32.const 22
                i32.ne
                br_if 3 (;@3;)
              end
              i32.const 16
              local.set 3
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
            local.get 1
            local.get 3
            call $fn_346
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
            local.get 1
            return
          end
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 5830
          i32.const 0
          call $fn_23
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
    local.get 6
    i64.store offset=20 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1372
  ;; Initial table slot: 224
  (func $fn_1372 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 f64)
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
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        local.get 2
        i32.const 8
        i32.add
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 3
        local.get 1
        call $fn_363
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
        block (result i64)  ;; label = @3
          i64.const 25769803776
          local.get 0
          br_if 0 (;@3;)
          drop
          block  ;; label = @4
            local.get 2
            f64.load offset=8
            local.tee 5
            f64.const -0x1p+31 (;=-2.14748e+09;)
            f64.ge
            local.get 5
            f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
            f64.le
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 5
              i64.reinterpret_f64
              local.set 1
              br 1 (;@4;)
            end
            local.get 5
            i64.reinterpret_f64
            local.tee 1
            local.get 5
            i32.trunc_sat_f64_s
            local.tee 0
            f64.convert_i32_s
            i64.reinterpret_f64
            i64.ne
            br_if 0 (;@4;)
            local.get 0
            i64.extend_i32_u
            br 1 (;@3;)
          end
          i64.const -42949672960
          local.get 1
          i64.const 9221120279990763520
          i64.sub
          local.get 5
          i64.reinterpret_f64
          i64.const 9223372036854775807
          i64.and
          i64.const 9218868437227405312
          i64.gt_u
          select
        end
        local.get 2
        i32.const 16
        i32.add
        global.set 0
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
