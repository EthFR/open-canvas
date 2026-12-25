  ;; Function 1302
  ;; Initial table slot: 355
  (func $fn_1302 (type 12) (param f64) (result f64)
    (local i64 i32)
    local.get 0
    i64.reinterpret_f64
    local.tee 1
    i64.const 52
    i64.shr_u
    i32.wrap_i64
    i32.const 2047
    i32.and
    local.tee 2
    i32.const 1022
    i32.le_u
    if  ;; label = @1
      local.get 2
      i32.const 1022
      i32.ne
      local.get 1
      i64.const -4620693217682128896
      i64.eq
      i32.or
      i32.eqz
      if  ;; label = @2
        f64.const 0x1p+0 (;=1;)
        local.get 0
        f64.copysign
        return
      end
      local.get 1
      i64.const -9223372036854775808
      i64.and
      f64.reinterpret_i64
      return
    end
    local.get 2
    i32.const 1074
    i32.le_u
    if (result f64)  ;; label = @1
      local.get 1
      i64.const 63
      i64.shr_s
      local.get 1
      i64.add
      i64.const 1
      i32.const 1075
      local.get 2
      i32.sub
      i64.extend_i32_u
      i64.shl
      local.tee 1
      i64.const 1
      i64.shr_u
      i64.add
      i64.const 0
      local.get 1
      i64.sub
      i64.and
      f64.reinterpret_i64
    else
      local.get 0
    end)
  ;; Function 1303
  ;; Initial table slot: 351
  (func $fn_1303 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local f64 f64 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    block (result i64)  ;; label = @1
      i64.const 9221120194091417600
      i64.const -2251842763358208
      local.get 4
      select
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      drop
      block  ;; label = @2
        block (result f64)  ;; label = @3
          local.get 3
          i64.load
          local.tee 1
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            i32.const 1
            local.get 2
            local.get 2
            i32.const 1
            i32.le_s
            select
            local.set 10
            local.get 1
            i32.wrap_i64
            local.set 8
            i32.const 1
            local.set 7
            loop  ;; label = @5
              local.get 7
              local.get 10
              i32.ne
              if  ;; label = @6
                local.get 8
                f64.convert_i32_s
                local.get 3
                local.get 7
                i32.const 3
                i32.shl
                i32.add
                i64.load
                local.tee 1
                i64.const 4294967296
                i64.ge_u
                br_if 3 (;@3;)
                drop
                local.get 8
                local.get 1
                i32.wrap_i64
                local.tee 11
                local.get 8
                local.get 11
                i32.gt_s
                select
                local.get 8
                local.get 11
                local.get 8
                local.get 11
                i32.lt_s
                select
                local.get 4
                select
                local.set 8
                local.get 7
                i32.const 1
                i32.add
                local.set 7
                br 1 (;@5;)
              end
            end
            local.get 8
            i64.extend_i32_u
            br 3 (;@1;)
          end
          local.get 0
          local.get 9
          i32.const 8
          i32.add
          local.get 1
          call $fn_72
          br_if 1 (;@2;)
          i32.const 1
          local.set 7
          local.get 9
          f64.load offset=8
        end
        local.set 5
        local.get 7
        local.get 2
        local.get 2
        local.get 7
        i32.lt_s
        select
        local.set 2
        loop  ;; label = @3
          local.get 2
          local.get 7
          i32.ne
          if  ;; label = @4
            local.get 0
            local.get 9
            local.get 3
            local.get 7
            i32.const 3
            i32.shl
            i32.add
            i64.load
            call $fn_72
            br_if 2 (;@2;)
            block  ;; label = @5
              local.get 5
              i64.reinterpret_f64
              local.tee 12
              i64.const 9223372036854775807
              i64.and
              i64.const 9218868437227405312
              i64.gt_u
              br_if 0 (;@5;)
              local.get 9
              f64.load
              local.tee 6
              i64.reinterpret_f64
              local.tee 1
              i64.const 9223372036854775807
              i64.and
              i64.const 9218868437227405312
              i64.gt_u
              if  ;; label = @6
                local.get 6
                local.set 5
                br 1 (;@5;)
              end
              local.get 5
              f64.const 0x0p+0 (;=0;)
              f64.eq
              local.get 6
              f64.const 0x0p+0 (;=0;)
              f64.eq
              i32.and
              local.set 10
              local.get 4
              if  ;; label = @6
                local.get 10
                if  ;; label = @7
                  local.get 1
                  local.get 12
                  i64.and
                  f64.reinterpret_i64
                  local.set 5
                  br 2 (;@5;)
                end
                local.get 5
                local.get 5
                local.get 6
                f64.max
                local.get 6
                i64.reinterpret_f64
                i64.const 9223372036854775807
                i64.and
                i64.const 9218868437227405312
                i64.gt_u
                select
                local.get 6
                local.get 5
                i64.reinterpret_f64
                i64.const 9223372036854775807
                i64.and
                i64.const 9218868437227405312
                i64.le_u
                select
                local.set 5
                br 1 (;@5;)
              end
              local.get 10
              if  ;; label = @6
                local.get 1
                local.get 12
                i64.or
                f64.reinterpret_i64
                local.set 5
                br 1 (;@5;)
              end
              local.get 5
              local.get 5
              local.get 6
              f64.min
              local.get 6
              i64.reinterpret_f64
              i64.const 9223372036854775807
              i64.and
              i64.const 9218868437227405312
              i64.gt_u
              select
              local.get 6
              local.get 5
              i64.reinterpret_f64
              i64.const 9223372036854775807
              i64.and
              i64.const 9218868437227405312
              i64.le_u
              select
              local.set 5
            end
            local.get 7
            i32.const 1
            i32.add
            local.set 7
            br 1 (;@3;)
          end
        end
        block  ;; label = @3
          local.get 5
          f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
          f64.le
          local.get 5
          f64.const -0x1p+31 (;=-2.14748e+09;)
          f64.ge
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 5
            i64.reinterpret_f64
            local.set 1
            br 1 (;@3;)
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
          br_if 0 (;@3;)
          local.get 0
          i64.extend_i32_u
          br 2 (;@1;)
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
        br 1 (;@1;)
      end
      i64.const 25769803776
    end
    local.get 9
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1304
  ;; Initial table slot: 394
  (func $fn_1304 (type 2) (param i32 i64 i32 i32) (result i64)
    i64.const 25769803776
    local.get 0
    local.get 3
    i64.load
    local.get 3
    i64.load offset=8
    i32.const 0
    call $fn_280
    local.tee 0
    i32.const 0
    i32.ne
    i64.extend_i32_u
    i64.const 4294967296
    i64.or
    local.get 0
    i32.const 0
    i32.lt_s
    select)
  ;; Function 1305
  ;; Initial table slot: 393
  (func $fn_1305 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64)
    local.get 3
    i64.load
    local.tee 5
    local.set 4
    local.get 2
    i32.const 4
    i32.ge_s
    if  ;; label = @1
      local.get 3
      i64.load offset=24
      local.set 4
    end
    local.get 5
    i64.const -4294967297
    i64.le_u
    if  ;; label = @1
      local.get 0
      call $fn_37
      i64.const 25769803776
      return
    end
    local.get 3
    i64.load offset=16
    local.set 1
    i64.const 25769803776
    local.set 6
    block  ;; label = @1
      local.get 0
      local.get 3
      i64.load offset=8
      call $fn_49
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i64.const -38654705664
      i64.ge_u
      if  ;; label = @2
        local.get 1
        i32.wrap_i64
        local.tee 3
        local.get 3
        i32.load
        i32.const 1
        i32.add
        i32.store
      end
      local.get 0
      local.get 5
      local.get 2
      local.get 1
      local.get 4
      i32.const 0
      call $fn_161
      local.set 3
      local.get 0
      local.get 2
      call $fn_25
      local.get 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      i32.const 0
      i32.ne
      i64.extend_i32_u
      i64.const 4294967296
      i64.or
      local.set 6
    end
    local.get 6)
  ;; Function 1306
  ;; Initial table slot: 269
  (func $fn_1306 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i64.load
        local.tee 1
        i64.const -4294967297
        i64.le_u
        if  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 0
            call $fn_37
            br 3 (;@1;)
          end
          local.get 1
          i64.const -38654705664
          i64.lt_u
          br_if 1 (;@2;)
          local.get 1
          i32.wrap_i64
          local.tee 0
          local.get 0
          i32.load
          i32.const 1
          i32.add
          i32.store
          local.get 1
          return
        end
        local.get 0
        local.get 1
        call $fn_381
        local.tee 2
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 4
        if  ;; label = @3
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
        if  ;; label = @3
          local.get 0
          i32.const 14493
          i32.const 0
          call $fn_22
          br 2 (;@1;)
        end
        local.get 1
        i32.wrap_i64
        local.tee 0
        local.get 0
        i32.load
        i32.const 1
        i32.add
        i32.store
      end
      local.get 1
      return
    end
    i64.const 25769803776)
  ;; Function 1307
  ;; Initial table slot: 392
  (func $fn_1307 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 3
    i64.load
    local.tee 1
    i64.const -4294967297
    i64.le_u
    if  ;; label = @1
      local.get 0
      call $fn_37
      i64.const 25769803776
      return
    end
    local.get 0
    local.get 1
    i32.const 3
    i32.const 0
    call $via_QTS_Dump_311)
  ;; Function 1308
  ;; Initial table slot: 268
  (func $fn_1308 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i64.load
        local.tee 1
        i64.const -4294967297
        i64.le_u
        if  ;; label = @3
          local.get 4
          i32.eqz
          if  ;; label = @4
            i64.const 4294967296
            return
          end
          local.get 0
          call $fn_37
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        call $fn_156
        local.tee 0
        i32.const 0
        i32.ge_s
        br_if 1 (;@1;)
      end
      i64.const 25769803776
      return
    end
    local.get 0
    i32.const 0
    i32.ne
    i64.extend_i32_u
    i64.const 4294967296
    i64.or)
  ;; Function 1309
  ;; Initial table slot: 391
  (func $fn_1309 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64)
    local.get 3
    i64.load
    local.tee 4
    i64.const -4294967297
    i64.le_u
    if  ;; label = @1
      local.get 0
      call $fn_37
      i64.const 25769803776
      return
    end
    i64.const 25769803776
    local.set 1
    block  ;; label = @1
      local.get 0
      local.get 3
      i64.load offset=8
      call $fn_49
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 4
      local.get 2
      call $fn_75
      local.set 3
      local.get 0
      local.get 2
      call $fn_25
      local.get 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      i32.const 0
      i32.ne
      i64.extend_i32_u
      i64.const 4294967296
      i64.or
      local.set 1
    end
    local.get 1)
  ;; Function 1310
  ;; Initial table slot: 261
  (func $fn_1310 (type 5) (param i32 i64 i32 i32 i32) (result i64)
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
    if  ;; label = @1
      local.get 0
      call $fn_37
      i64.const 25769803776
      return
    end
    local.get 0
    local.get 1
    call $fn_220)
  ;; Function 1311
  ;; Initial table slot: 390
  (func $fn_1311 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64)
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i64.load
        local.tee 1
        i64.const -4294967297
        i64.le_u
        if  ;; label = @3
          local.get 0
          call $fn_37
          br 1 (;@2;)
        end
        local.get 3
        i64.load offset=8
        local.set 5
        local.get 1
        local.set 4
        local.get 2
        i32.const 3
        i32.ge_s
        if  ;; label = @3
          local.get 3
          i64.load offset=16
          local.set 4
        end
        local.get 0
        local.get 5
        call $fn_49
        local.tee 2
        br_if 1 (;@1;)
      end
      i64.const 25769803776
      return
    end
    local.get 0
    local.get 1
    local.get 2
    local.get 4
    i32.const 0
    call $fn_24
    local.get 0
    local.get 2
    call $fn_25)
  ;; Function 1312
  ;; Initial table slot: 389
  (func $fn_1312 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64)
    local.get 3
    i64.load
    local.tee 4
    i64.const -4294967297
    i64.le_u
    if  ;; label = @1
      local.get 0
      call $fn_37
      i64.const 25769803776
      return
    end
    i64.const 25769803776
    local.set 1
    block  ;; label = @1
      local.get 0
      local.get 3
      i64.load offset=8
      call $fn_49
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 4
      local.get 2
      i32.const 0
      call $fn_218
      local.set 3
      local.get 0
      local.get 2
      call $fn_25
      local.get 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      i32.const 0
      i32.ne
      i64.extend_i32_u
      i64.const 4294967296
      i64.or
      local.set 1
    end
    local.get 1)
  ;; Function 1313
  ;; Initial table slot: 263
  (func $fn_1313 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i64)
    local.get 3
    i64.load
    local.tee 1
    i64.const -4294967297
    i64.le_u
    if  ;; label = @1
      local.get 0
      call $fn_37
      i64.const 25769803776
      return
    end
    local.get 3
    i64.load offset=16
    local.set 6
    i64.const 25769803776
    local.set 5
    block  ;; label = @1
      local.get 0
      local.get 3
      i64.load offset=8
      call $fn_49
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      local.get 6
      i32.const 0
      i32.const 16384
      local.get 4
      select
      call $fn_841
      local.set 3
      local.get 0
      local.get 2
      call $fn_25
      local.get 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 4
      if  ;; label = @2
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
      local.get 0
      i32.load
      i32.const 1
      i32.add
      i32.store
      local.get 1
      local.set 5
    end
    local.get 5)
  ;; Function 1314
  ;; Initial table slot: 388
  (func $fn_1314 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 3
    i64.load offset=8
    local.set 5
    local.get 3
    i64.load
    local.tee 6
    local.set 1
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 3
            i32.lt_s
            br_if 0 (;@4;)
            local.get 3
            i64.load offset=16
            local.tee 1
            i64.const -4294967296
            i64.ge_u
            if  ;; label = @5
              local.get 1
              i32.wrap_i64
              i32.load8_u offset=5
              i32.const 16
              i32.and
              br_if 1 (;@4;)
            end
            local.get 0
            local.get 1
            call $fn_278
            br 1 (;@3;)
          end
          local.get 0
          local.get 4
          i32.const 12
          i32.add
          local.get 5
          call $fn_535
          local.tee 2
          br_if 1 (;@2;)
        end
        i64.const 25769803776
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      local.get 6
      local.get 1
      local.get 4
      i32.load offset=12
      local.tee 3
      local.get 2
      call $fn_338
      local.set 1
      local.get 0
      local.get 2
      local.get 3
      call $fn_423
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1315
  ;; Initial table slot: 387
  (func $fn_1315 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 0
    local.get 3
    i64.load
    local.get 3
    local.get 3
    i32.const 8
    i32.add
    i32.const 2
    call $fn_425)
  ;; Function 1316
  ;; Initial table slot: 396
  (func $fn_1316 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64)
    local.get 3
    i64.load
    local.tee 1
    i64.const -4294967296
    i64.and
    i64.const -34359738368
    i64.ne
    if  ;; label = @1
      local.get 0
      i32.const 12067
      i32.const 0
      call $fn_22
      i64.const 25769803776
      return
    end
    i64.const 12884901888
    local.set 4
    local.get 1
    i32.wrap_i64
    local.tee 0
    i32.load offset=8
    i32.const -1073741825
    i32.le_s
    if (result i64)  ;; label = @1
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
    end)
  ;; Function 1317
  ;; Initial table slot: 395
  (func $fn_1317 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64)
    i64.const 25769803776
    local.set 1
    local.get 0
    local.get 3
    i64.load
    call $fn_40
    local.tee 4
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.ne
    if (result i64)  ;; label = @1
      local.get 0
      local.get 4
      i32.wrap_i64
      i32.const 2
      call $fn_529
    else
      i64.const 25769803776
    end)
  ;; Function 1318
  ;; Initial table slot: 399
  (func $fn_1318 (type 7) (param i32 i64) (result i64)
    (local i64 i32)
    local.get 0
    local.get 1
    call $fn_585
    local.tee 1
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.eq
    if  ;; label = @1
      local.get 1
      return
    end
    i64.const 12884901888
    local.set 2
    local.get 1
    i32.wrap_i64
    local.tee 3
    i32.load offset=4
    i32.const -2147483648
    i32.ne
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load offset=16
      local.get 3
      call $fn_179
      call $fn_51
      local.set 2
    end
    local.get 0
    local.get 1
    call $fn_19
    local.get 2)
  ;; Function 1319
  ;; Initial table slot: 398
  (func $fn_1319 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 0
    local.get 1
    call $fn_585)
