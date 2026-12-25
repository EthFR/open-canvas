  ;; Function 1254
  ;; Initial table slot: 311
  (func $fn_1254 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 3
      i64.load
      call $fn_40
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 5
      i32.const 8
      i32.add
      i32.const 0
      call $fn_67
      drop
      local.get 1
      i32.wrap_i64
      local.tee 8
      i32.const 16
      i32.add
      local.set 9
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 8
        i32.load offset=4
        local.tee 3
        i32.const 2147483647
        i32.and
        local.get 2
        i32.gt_s
        if  ;; label = @3
          block (result i32)  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 3
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 9
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                br 1 (;@5;)
              end
              local.get 2
              local.get 9
              i32.add
              i32.load8_u
            end
            local.tee 3
            i32.const 37
            i32.eq
            if  ;; label = @5
              block  ;; label = @6
                local.get 0
                local.get 8
                local.get 2
                call $fn_828
                local.tee 3
                i32.const 0
                i32.lt_s
                br_if 0 (;@6;)
                local.get 2
                i32.const 3
                i32.add
                local.set 6
                local.get 3
                i32.const 127
                i32.le_u
                if  ;; label = @7
                  local.get 6
                  local.get 4
                  br_if 3 (;@4;)
                  drop
                  i32.const 37
                  local.get 3
                  local.get 3
                  call $fn_827
                  local.tee 7
                  select
                  local.set 3
                  local.get 2
                  i32.const 1
                  i32.add
                  local.get 6
                  local.get 7
                  select
                  br 3 (;@4;)
                end
                block (result i32)  ;; label = @7
                  local.get 3
                  i32.const 2147483616
                  i32.and
                  i32.const 192
                  i32.eq
                  if  ;; label = @8
                    local.get 3
                    i32.const 31
                    i32.and
                    local.set 3
                    i32.const 128
                    local.set 7
                    i32.const 1
                    br 1 (;@7;)
                  end
                  local.get 3
                  i32.const 2147483632
                  i32.and
                  i32.const 224
                  i32.eq
                  if  ;; label = @8
                    local.get 3
                    i32.const 15
                    i32.and
                    local.set 3
                    i32.const 2048
                    local.set 7
                    i32.const 2
                    br 1 (;@7;)
                  end
                  local.get 3
                  i32.const 2147483640
                  i32.and
                  i32.const 240
                  i32.ne
                  if  ;; label = @8
                    i32.const 1
                    local.set 7
                    i32.const 0
                    local.set 3
                    i32.const 0
                    br 1 (;@7;)
                  end
                  local.get 3
                  i32.const 7
                  i32.and
                  local.set 3
                  i32.const 65536
                  local.set 7
                  i32.const 3
                end
                local.set 2
                block  ;; label = @7
                  loop  ;; label = @8
                    local.get 2
                    i32.const 0
                    i32.gt_s
                    if  ;; label = @9
                      local.get 0
                      local.get 8
                      local.get 6
                      call $fn_828
                      local.tee 10
                      i32.const 0
                      i32.lt_s
                      br_if 3 (;@6;)
                      local.get 10
                      i32.const 192
                      i32.and
                      i32.const 128
                      i32.ne
                      br_if 2 (;@7;)
                      local.get 2
                      i32.const 1
                      i32.sub
                      local.set 2
                      local.get 10
                      i32.const 63
                      i32.and
                      local.get 3
                      i32.const 6
                      i32.shl
                      i32.or
                      local.set 3
                      local.get 6
                      i32.const 3
                      i32.add
                      local.set 6
                      br 1 (;@8;)
                    end
                  end
                  local.get 3
                  local.get 7
                  i32.lt_s
                  local.get 3
                  i32.const 1114111
                  i32.gt_s
                  i32.or
                  br_if 0 (;@7;)
                  local.get 6
                  local.get 3
                  i32.const -2048
                  i32.and
                  i32.const 55296
                  i32.ne
                  br_if 3 (;@4;)
                  drop
                end
                local.get 0
                i32.const 21458
                call $fn_581
              end
              local.get 0
              local.get 1
              call $fn_19
              local.get 5
              i32.load offset=8
              i32.load offset=16
              local.tee 0
              i32.const 16
              i32.add
              local.get 5
              i32.load offset=12
              local.get 0
              i32.load offset=4
              call_indirect (type 0)
              i64.const 25769803776
              local.set 1
              br 4 (;@1;)
            end
            local.get 2
            i32.const 1
            i32.add
          end
          local.set 2
          local.get 5
          i32.const 8
          i32.add
          local.get 3
          call $via_QTS_Dump_171
          drop
          br 1 (;@2;)
        end
      end
      local.get 0
      local.get 1
      call $fn_19
      local.get 5
      i32.const 8
      i32.add
      call $fn_60
      local.set 1
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1255
  ;; Initial table slot: 308
  (func $fn_1255 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 0
    local.get 3
    i64.load
    call $fn_206
    local.tee 2
    i32.eqz
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    local.get 0
    local.get 2
    call $fn_276
    local.get 2
    i32.add
    i32.const 0
    i32.const 10
    i32.const 0
    call $fn_327
    local.get 0
    local.get 2
    call $fn_81)
  ;; Function 1256
  ;; Initial table slot: 307
  (func $fn_1256 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 3
      i64.load
      call $fn_206
      local.tee 4
      i32.eqz
      if  ;; label = @2
        i64.const 25769803776
        local.set 1
        br 1 (;@1;)
      end
      block (result i64)  ;; label = @2
        i64.const 25769803776
        local.get 0
        local.get 2
        i32.const 12
        i32.add
        local.get 3
        i64.load offset=8
        call $fn_128
        br_if 0 (;@2;)
        drop
        i64.const -42949672960
        local.get 2
        i32.load offset=12
        local.tee 3
        i32.eqz
        local.get 3
        i32.const 37
        i32.sub
        i32.const -35
        i32.ge_u
        i32.or
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 0
        local.get 4
        call $fn_276
        local.get 4
        i32.add
        i32.const 0
        local.get 3
        i32.const 1025
        call $fn_327
      end
      local.set 1
      local.get 0
      local.get 4
      call $fn_81
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1257
  ;; Initial table slot: 319
  (func $fn_1257 (type 2) (param i32 i64 i32 i32) (result i64)
    (local f64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block (result i64)  ;; label = @1
      i64.const 4294967296
      local.get 3
      i64.load
      local.tee 1
      i64.const 32
      i64.shr_u
      local.tee 5
      i64.eqz
      local.get 5
      i32.wrap_i64
      i32.const 9
      i32.add
      i32.const 17
      i32.ge_u
      i32.or
      i32.eqz
      br_if 0 (;@1;)
      drop
      i64.const 25769803776
      local.get 0
      local.get 2
      i32.const 8
      i32.add
      local.get 1
      call $fn_72
      br_if 0 (;@1;)
      drop
      local.get 2
      f64.load offset=8
      local.tee 4
      f64.abs
      f64.const 0x1.fffffffffffffp+52 (;=9.0072e+15;)
      f64.le
      local.get 4
      i64.reinterpret_f64
      i64.const 9223372036854775807
      i64.and
      i64.const 9218868437227405312
      i64.lt_u
      local.get 4
      f64.floor
      local.get 4
      f64.eq
      i32.and
      i32.and
      i64.extend_i32_u
      i64.const 4294967296
      i64.or
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1258
  ;; Initial table slot: 318
  (func $fn_1258 (type 2) (param i32 i64 i32 i32) (result i64)
    i64.const 25769803776
    local.get 0
    local.get 3
    i64.load
    call $fn_720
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
  ;; Function 1259
  ;; Initial table slot: 317
  (func $fn_1259 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64)
    block (result i64)  ;; label = @1
      local.get 3
      i64.load
      i64.const 32
      i64.shr_u
      local.tee 1
      i64.eqz
      i32.eqz
      if  ;; label = @2
        i64.const 4294967296
        local.tee 4
        local.get 1
        i32.wrap_i64
        i32.const 9
        i32.add
        i32.const 17
        i32.lt_u
        br_if 1 (;@1;)
        drop
      end
      local.get 0
      local.get 4
      local.get 3
      local.get 3
      call $fn_829
    end)
  ;; Function 1260
  ;; Initial table slot: 316
  (func $fn_1260 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64)
    block (result i64)  ;; label = @1
      local.get 3
      i64.load
      i64.const 32
      i64.shr_u
      local.tee 1
      i64.eqz
      i32.eqz
      if  ;; label = @2
        i64.const 4294967296
        local.tee 4
        local.get 1
        i32.wrap_i64
        i32.const 9
        i32.add
        i32.const 17
        i32.lt_u
        br_if 1 (;@1;)
        drop
      end
      local.get 0
      local.get 4
      local.get 3
      local.get 3
      call $fn_830
    end)
  ;; Function 1261
  ;; Initial table slot: 324
  (func $fn_1261 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 0
    local.get 1
    call $fn_360)
  ;; Function 1262
  ;; Initial table slot: 323
  (func $fn_1262 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    block (result i64)  ;; label = @1
      local.get 0
      local.get 1
      call $fn_360
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        local.get 1
        br 1 (;@1;)
      end
      i32.const 10
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          br_if 0 (;@3;)
          local.get 3
          i64.load
          local.tee 6
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 6
          call $fn_842
          local.tee 5
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
        end
        local.get 1
        i64.const 4294967295
        i64.le_u
        if  ;; label = @3
          local.get 0
          local.get 2
          local.get 2
          local.get 1
          i64.extend32_s
          local.get 5
          call $fn_757
          call $fn_117
          br 2 (;@1;)
        end
        i64.const 25769803776
        local.get 0
        local.get 2
        local.get 1
        call $fn_104
        br_if 1 (;@1;)
        drop
        local.get 0
        local.get 2
        f64.load
        local.get 5
        i32.const 0
        i32.const 8
        i32.const 0
        local.get 5
        i32.const 10
        i32.ne
        select
        call $fn_282
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      call $fn_19
      i64.const 25769803776
    end
    local.get 2
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 1263
  ;; Initial table slot: 322
  (func $fn_1263 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 4
    block  ;; label = @1
      local.get 0
      local.get 1
      call $fn_360
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        local.get 1
        local.set 4
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      local.get 1
      call $fn_104
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i64.load
          local.tee 1
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.eq
          if  ;; label = @4
            local.get 2
            f64.load
            local.set 5
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          i32.const 12
          i32.add
          local.get 1
          call $fn_192
          br_if 2 (;@1;)
          local.get 2
          f64.load
          local.tee 5
          i64.reinterpret_f64
          i64.const 9223372036854775807
          i64.and
          i64.const 9218868437227405312
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 0
        i64.const -42949672960
        local.get 5
        i64.reinterpret_f64
        i64.const 9221120279990763520
        i64.sub
        local.get 5
        f64.abs
        i64.reinterpret_f64
        i64.const 9218868437227405312
        i64.gt_u
        select
        call $fn_64
        local.set 4
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=12
      local.tee 3
      i32.const 101
      i32.sub
      i32.const -101
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.const 7204
        i32.const 0
        call $fn_50
        br 1 (;@1;)
      end
      local.get 0
      local.get 5
      i32.const 10
      local.get 3
      i32.const 1
      call $fn_282
      local.set 4
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 1264
  ;; Initial table slot: 321
  (func $fn_1264 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 4
    block  ;; label = @1
      local.get 0
      local.get 1
      call $fn_360
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        local.get 1
        local.set 4
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      local.get 1
      call $fn_104
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 12
      i32.add
      local.get 3
      i64.load
      call $fn_192
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=12
      local.tee 3
      i32.const 101
      i32.ge_u
      if  ;; label = @2
        local.get 0
        i32.const 7204
        i32.const 0
        call $fn_50
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      f64.load
      local.tee 5
      i32.const 10
      local.get 3
      i32.const 0
      i32.const 2
      local.get 5
      f64.abs
      f64.const 0x1.b1ae4d6e2ef5p+69 (;=1e+21;)
      f64.ge
      select
      call $fn_282
      local.set 4
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 1265
  ;; Initial table slot: 320
  (func $fn_1265 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 4
    block  ;; label = @1
      local.get 0
      local.get 1
      call $fn_360
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        local.get 1
        local.set 4
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      local.get 1
      call $fn_104
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 12
      i32.add
      local.get 3
      i64.load
      call $fn_192
      br_if 0 (;@1;)
      local.get 2
      f64.load
      local.tee 5
      i64.reinterpret_f64
      local.tee 1
      i64.const 9218868437227405312
      i64.and
      i64.const 9218868437227405312
      i64.eq
      if  ;; label = @2
        local.get 0
        i64.const -42949672960
        local.get 1
        i64.const 9221120279990763520
        i64.sub
        local.get 1
        i64.const 9223372036854775807
        i64.and
        i64.const 9218868437227405312
        i64.gt_u
        select
        call $fn_64
        local.set 4
        br 1 (;@1;)
      end
      local.get 3
      i64.load32_u offset=4
      i64.const 32
      i64.shl
      i64.const 12884901888
      i64.eq
      if  ;; label = @2
        local.get 0
        local.get 5
        i32.const 10
        i32.const 0
        i32.const 4
        call $fn_282
        local.set 4
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=12
      local.tee 3
      i32.const 101
      i32.ge_u
      if  ;; label = @2
        local.get 0
        i32.const 7204
        i32.const 0
        call $fn_50
        br 1 (;@1;)
      end
      local.get 0
      local.get 5
      i32.const 10
      local.get 3
      i32.const 1
      i32.add
      i32.const 5
      call $fn_282
      local.set 4
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 1266
  ;; Initial table slot: 326
  (func $fn_1266 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 0
    local.get 1
    call $fn_831)
  ;; Function 1267
  ;; Initial table slot: 325
  (func $fn_1267 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 0
    local.get 1
    call $fn_831
    local.tee 1
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.ne
    if (result i64)  ;; label = @1
      local.get 0
      i32.const 3
      i32.const 2
      local.get 1
      i32.wrap_i64
      select
      call $fn_51
    else
      local.get 1
    end)
  ;; Function 1268
  ;; Initial table slot: 329
  (func $fn_1268 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i64 i64 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    local.get 4
    i32.const 8
    i32.add
    i32.const 0
    call $fn_67
    drop
    i64.const 25769803776
    local.set 9
    i64.const 12884901888
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 3
          i64.load
          call $fn_38
          local.tee 7
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          local.get 7
          i32.const 116
          local.get 7
          i32.const 0
          call $fn_24
          call $fn_747
          local.tee 6
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 4
          local.get 6
          call $fn_56
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          i64.const 0
          local.set 1
          local.get 4
          i64.load
          local.tee 8
          i64.const 0
          local.get 8
          i64.const 0
          i64.gt_s
          select
          local.set 10
          local.get 8
          i64.const 1
          i64.sub
          local.set 8
          local.get 2
          i64.extend_i32_s
          local.set 11
          loop  ;; label = @4
            local.get 1
            local.get 10
            i64.eq
            br_if 2 (;@2;)
            local.get 0
            local.get 0
            local.get 6
            local.get 1
            call $via_QTS_Dump_114
            call $fn_64
            local.tee 12
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 4
            i32.const 8
            i32.add
            local.tee 5
            local.get 12
            call $via_QTS_Dump_173
            drop
            local.get 1
            local.get 8
            i64.ge_s
            local.set 2
            local.get 1
            i64.const 1
            i64.add
            local.set 1
            local.get 1
            local.get 11
            i64.ge_s
            local.get 2
            i32.or
            br_if 0 (;@4;)
            local.get 5
            local.get 3
            local.get 1
            i32.wrap_i64
            i32.const 3
            i32.shl
            i32.add
            i64.load
            call $fn_140
            i32.eqz
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 7
        call $fn_19
        local.get 0
        local.get 6
        call $fn_19
        local.get 4
        i32.load offset=8
        i32.load offset=16
        local.tee 0
        i32.const 16
        i32.add
        local.get 4
        i32.load offset=12
        local.get 0
        i32.load offset=4
        call_indirect (type 0)
        br 1 (;@1;)
      end
      local.get 0
      local.get 7
      call $fn_19
      local.get 0
      local.get 6
      call $fn_19
      local.get 4
      i32.const 8
      i32.add
      call $fn_60
      local.set 9
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 9)
  ;; Function 1269
  ;; Initial table slot: 328
  (func $fn_1269 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 f64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    block (result i64)  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 4
        local.get 2
        call $fn_67
        br_if 0 (;@2;)
        local.get 2
        i32.const 0
        local.get 2
        i32.const 0
        i32.gt_s
        select
        local.set 6
        block  ;; label = @3
          loop  ;; label = @4
            local.get 5
            local.get 6
            i32.ne
            if  ;; label = @5
              block (result i32)  ;; label = @6
                local.get 3
                local.get 5
                i32.const 3
                i32.shl
                i32.add
                i64.load
                local.tee 1
                i64.const 4294967295
                i64.le_u
                if  ;; label = @7
                  local.get 1
                  i64.const 1114111
                  i64.gt_u
                  br_if 4 (;@3;)
                  local.get 1
                  i32.wrap_i64
                  br 1 (;@6;)
                end
                local.get 0
                local.get 4
                i32.const 24
                i32.add
                local.get 1
                call $fn_72
                br_if 4 (;@2;)
                local.get 4
                f64.load offset=24
                local.tee 7
                i64.reinterpret_f64
                i64.const 9223372036854775807
                i64.and
                i64.const 9218868437227405312
                i64.gt_u
                local.get 7
                f64.const 0x0p+0 (;=0;)
                f64.lt
                i32.or
                local.get 7
                local.get 7
                f64.trunc
                f64.ne
                local.get 7
                f64.const 0x1.0ffffp+20 (;=1.11411e+06;)
                f64.gt
                i32.or
                i32.or
                br_if 3 (;@3;)
                local.get 7
                i32.trunc_sat_f64_s
              end
              local.set 2
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              local.get 4
              local.get 2
              call $via_QTS_Dump_171
              i32.eqz
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
          end
          local.get 4
          call $fn_60
          br 2 (;@1;)
        end
        local.get 0
        i32.const 5797
        i32.const 0
        call $fn_50
      end
      local.get 4
      i32.load
      i32.load offset=16
      local.tee 0
      i32.const 16
      i32.add
      local.get 4
      i32.load offset=4
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
      i64.const 25769803776
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 1270
  ;; Initial table slot: 327
  (func $fn_1270 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    local.get 4
    i32.const 8
    i32.add
    local.get 2
    call $fn_67
    drop
    local.get 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.set 2
    block (result i64)  ;; label = @1
      loop  ;; label = @2
        local.get 2
        local.get 5
        i32.ne
        if  ;; label = @3
          block  ;; label = @4
            local.get 0
            local.get 4
            i32.const 4
            i32.add
            local.get 3
            local.get 5
            i32.const 3
            i32.shl
            i32.add
            i64.load
            call $fn_128
            i32.eqz
            if  ;; label = @5
              local.get 4
              i32.const 8
              i32.add
              local.get 4
              i32.load16_u offset=4
              call $fn_132
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 4
            i32.load offset=8
            i32.load offset=16
            local.tee 0
            i32.const 16
            i32.add
            local.get 4
            i32.load offset=12
            local.get 0
            i32.load offset=4
            call_indirect (type 0)
            i64.const 25769803776
            br 3 (;@1;)
          end
          local.get 5
          i32.const 1
          i32.add
          local.set 5
          br 1 (;@2;)
        end
      end
      local.get 4
      i32.const 8
      i32.add
      call $fn_60
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 1271
  ;; Initial table slot: 349
  (func $fn_1271 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 8
    block  ;; label = @1
      local.get 0
      local.get 1
      call $via_QTS_Dump_85
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 8
      i32.add
      local.tee 5
      i32.const 7
      call $fn_67
      drop
      local.get 5
      i32.const 60
      call $fn_53
      drop
      local.get 5
      local.get 4
      i32.const 3
      i32.shl
      i32.const 36000
      i32.add
      local.tee 6
      i32.load
      local.tee 7
      call $via_QTS_Dump_124
      drop
      i32.const 1
      local.get 4
      i32.shl
      i32.const 7838
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const 32
        call $fn_53
        drop
        local.get 5
        local.get 6
        i32.load offset=4
        call $via_QTS_Dump_124
        drop
        local.get 5
        i32.const 24040
        call $via_QTS_Dump_124
        drop
        local.get 0
        local.get 3
        i64.load
        call $via_QTS_Dump_85
        local.tee 9
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_19
          local.get 2
          i32.load offset=8
          i32.load offset=16
          local.tee 0
          i32.const 16
          i32.add
          local.get 2
          i32.load offset=12
          local.get 0
          i32.load offset=4
          call_indirect (type 0)
          br 2 (;@1;)
        end
        local.get 9
        i32.wrap_i64
        local.tee 5
        i32.const 16
        i32.add
        local.set 6
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 4
          local.get 5
          i32.load offset=4
          local.tee 3
          i32.const 2147483647
          i32.and
          i32.ge_u
          i32.eqz
          if  ;; label = @4
            block  ;; label = @5
              block (result i32)  ;; label = @6
                local.get 3
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 6
                  local.get 4
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.load16_u
                  br 1 (;@6;)
                end
                local.get 4
                local.get 6
                i32.add
                i32.load8_u
              end
              local.tee 3
              i32.const 34
              i32.eq
              if  ;; label = @6
                local.get 2
                i32.const 8
                i32.add
                i32.const 21417
                call $via_QTS_Dump_124
                drop
                br 1 (;@5;)
              end
              local.get 2
              i32.const 8
              i32.add
              local.get 3
              call $fn_132
              drop
            end
            local.get 4
            i32.const 1
            i32.add
            local.set 4
            br 1 (;@3;)
          end
        end
        local.get 0
        local.get 9
        call $fn_19
        local.get 2
        i32.const 8
        i32.add
        i32.const 34
        call $fn_53
        drop
      end
      local.get 2
      i32.const 8
      i32.add
      local.tee 0
      i32.const 62
      call $fn_53
      drop
      local.get 0
      local.get 1
      call $via_QTS_Dump_173
      drop
      local.get 0
      i32.const 22420
      call $via_QTS_Dump_124
      drop
      local.get 0
      local.get 7
      call $via_QTS_Dump_124
      drop
      local.get 0
      i32.const 62
      call $fn_53
      drop
      local.get 0
      call $fn_60
      local.set 8
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 8)
  ;; Function 1272
  ;; Initial table slot: 348
  (func $fn_1272 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      call $via_QTS_Dump_85
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 1
      i32.wrap_i64
      local.tee 7
      i32.load offset=4
      i32.const 2147483647
      i32.and
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        local.get 5
        i32.const 20
        i32.add
        local.get 2
        call $fn_67
        br_if 0 (;@2;)
        i32.const 0
        local.set 2
        local.get 5
        i32.const 0
        i32.store offset=16
        local.get 7
        i32.const 16
        i32.add
        local.set 8
        loop  ;; label = @3
          block  ;; label = @4
            local.get 7
            i32.load offset=4
            local.tee 9
            i32.const 2147483647
            i32.and
            local.tee 10
            local.get 2
            i32.gt_s
            if  ;; label = @5
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  i32.eqz
                  local.get 7
                  local.get 5
                  i32.const 16
                  i32.add
                  call $via_QTS_Dump_236
                  local.tee 11
                  i32.const 931
                  i32.ne
                  i32.or
                  br_if 0 (;@7;)
                  local.get 5
                  i32.load offset=16
                  local.tee 12
                  i32.const 1
                  i32.sub
                  local.set 2
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.const 0
                      i32.le_s
                      if  ;; label = @10
                        i32.const 0
                        local.set 6
                        br 1 (;@9;)
                      end
                      local.get 2
                      i32.const 1
                      i32.sub
                      local.set 3
                      block  ;; label = @10
                        local.get 9
                        i32.const 0
                        i32.lt_s
                        if  ;; label = @11
                          local.get 2
                          i32.const 1
                          i32.eq
                          local.get 8
                          local.get 3
                          i32.const 1
                          i32.shl
                          i32.add
                          i32.load16_u
                          local.tee 6
                          i32.const 64512
                          i32.and
                          i32.const 56320
                          i32.ne
                          i32.or
                          br_if 1 (;@10;)
                          local.get 8
                          local.get 2
                          i32.const 1
                          i32.shl
                          i32.add
                          i32.const 4
                          i32.sub
                          i32.load16_u
                          local.tee 13
                          i32.const 64512
                          i32.and
                          i32.const 55296
                          i32.ne
                          br_if 1 (;@10;)
                          local.get 2
                          i32.const 2
                          i32.sub
                          local.set 2
                          local.get 6
                          local.get 13
                          i32.const 10
                          i32.shl
                          i32.add
                          i32.const 56613888
                          i32.sub
                          local.set 6
                          br 2 (;@9;)
                        end
                        local.get 3
                        local.get 8
                        i32.add
                        i32.load8_u
                        local.set 6
                      end
                      local.get 3
                      local.set 2
                    end
                    local.get 6
                    call $fn_834
                    br_if 0 (;@8;)
                  end
                  local.get 6
                  call $fn_833
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 12
                  i32.store offset=44
                  block  ;; label = @8
                    loop  ;; label = @9
                      local.get 5
                      i32.load offset=44
                      local.get 10
                      i32.ge_s
                      br_if 1 (;@8;)
                      local.get 7
                      local.get 5
                      i32.const 44
                      i32.add
                      call $via_QTS_Dump_236
                      local.tee 2
                      call $fn_834
                      br_if 0 (;@9;)
                    end
                    local.get 2
                    call $fn_833
                    br_if 1 (;@7;)
                  end
                  local.get 5
                  i32.const 962
                  i32.store offset=4
                  i32.const 1
                  br 1 (;@6;)
                end
                local.get 5
                i32.const 4
                i32.add
                local.get 11
                local.get 4
                call $fn_832
              end
              local.set 3
              i32.const 0
              local.set 2
              loop  ;; label = @6
                local.get 2
                local.get 3
                i32.eq
                br_if 2 (;@4;)
                local.get 2
                i32.const 2
                i32.shl
                local.set 6
                local.get 2
                i32.const 1
                i32.add
                local.set 2
                local.get 5
                i32.const 20
                i32.add
                local.get 6
                local.get 5
                i32.const 4
                i32.add
                i32.add
                i32.load
                call $via_QTS_Dump_171
                i32.eqz
                br_if 0 (;@6;)
              end
              br 3 (;@2;)
            end
            local.get 0
            local.get 1
            call $fn_19
            local.get 5
            i32.const 20
            i32.add
            call $fn_60
            local.set 1
            br 3 (;@1;)
          end
          local.get 5
          i32.load offset=16
          local.set 2
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 0
      local.get 1
      call $fn_19
      local.get 5
      i32.load offset=20
      i32.load offset=16
      local.tee 0
      i32.const 16
      i32.add
      local.get 5
      i32.load offset=24
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
      i64.const 25769803776
      local.set 1
    end
    local.get 5
    i32.const 48
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1273
  ;; Initial table slot: 347
  (func $fn_1273 (type 2) (param i32 i64 i32 i32) (result i64)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              i32.const 7
              i32.add
              br_table 0 (;@5;) 0 (;@5;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 1 (;@4;) 2 (;@3;)
            end
            local.get 1
            i64.const -38654705664
            i64.lt_u
            br_if 2 (;@2;)
            br 3 (;@1;)
          end
          local.get 1
          i32.wrap_i64
          local.tee 2
          i32.load16_u offset=6
          i32.const 5
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i64.load offset=32
          local.tee 1
          i64.const -4294967296
          i64.and
          i64.const -30064771072
          i64.ne
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        local.get 0
        i32.const 13321
        i32.const 0
        call $fn_22
        i64.const 25769803776
        local.set 1
      end
      local.get 1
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
    local.get 1)
  ;; Function 1274
  ;; Initial table slot: 346
  (func $fn_1274 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64)
    local.get 0
    local.get 1
    call $via_QTS_Dump_85
    local.tee 1
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.eq
    if  ;; label = @1
      local.get 1
      return
    end
    local.get 1
    i32.wrap_i64
    local.tee 6
    i32.load offset=4
    local.tee 7
    i32.const 2147483647
    i32.and
    local.set 2
    block  ;; label = @1
      local.get 4
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 16
      i32.add
      local.set 3
      local.get 7
      i32.const 0
      i32.ge_s
      local.set 8
      loop  ;; label = @2
        local.get 2
        local.get 5
        i32.eq
        if  ;; label = @3
          local.get 2
          local.set 5
          br 2 (;@1;)
        end
        block (result i32)  ;; label = @3
          local.get 8
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.get 5
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            br 1 (;@3;)
          end
          local.get 3
          local.get 5
          i32.add
          i32.load8_u
        end
        call $fn_214
        i32.eqz
        br_if 1 (;@1;)
        local.get 5
        i32.const 1
        i32.add
        local.set 5
        br 0 (;@2;)
      end
      unreachable
    end
    block  ;; label = @1
      local.get 4
      i32.const 2
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.set 3
        br 1 (;@1;)
      end
      local.get 6
      i32.const 16
      i32.add
      local.set 4
      loop  ;; label = @2
        local.get 2
        local.tee 3
        local.get 5
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        i32.const 1
        i32.sub
        local.set 2
        block (result i32)  ;; label = @3
          local.get 7
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 4
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            br 1 (;@3;)
          end
          local.get 2
          local.get 4
          i32.add
          i32.load8_u
        end
        call $fn_214
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 6
    local.get 5
    local.get 3
    call $via_QTS_Dump_145
    local.get 0
    local.get 1
    call $fn_19)
  ;; Function 1275
  ;; Initial table slot: 345
  (func $fn_1275 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    i64.const 25769803776
    local.set 12
    block  ;; label = @1
      local.get 0
      local.get 1
      call $via_QTS_Dump_85
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 5
          i32.const 4
          i32.add
          local.get 3
          i64.load
          call $fn_192
          br_if 0 (;@3;)
          local.get 5
          i32.load offset=4
          local.tee 7
          local.get 1
          i32.wrap_i64
          local.tee 9
          i32.load offset=4
          i32.const 2147483647
          i32.and
          local.tee 8
          i32.le_s
          br_if 1 (;@2;)
          i32.const 32
          local.set 10
          i64.const 12884901888
          local.set 11
          block  ;; label = @4
            local.get 2
            i32.const 2
            i32.lt_s
            br_if 0 (;@4;)
            local.get 3
            i64.load offset=8
            local.tee 13
            i64.const -4294967296
            i64.and
            i64.const 12884901888
            i64.eq
            br_if 0 (;@4;)
            local.get 0
            local.get 13
            call $fn_40
            local.tee 11
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 11
                i32.wrap_i64
                local.tee 6
                i32.load offset=4
                local.tee 2
                i32.const 2147483647
                i32.and
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;)
              end
              local.get 0
              local.get 11
              call $fn_19
              br 3 (;@2;)
            end
            block (result i32)  ;; label = @5
              local.get 2
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 6
                i32.load16_u offset=16
                br 1 (;@5;)
              end
              local.get 6
              i32.load8_u offset=16
            end
            local.set 10
            i32.const 0
            local.set 6
          end
          block  ;; label = @4
            local.get 7
            i32.const 1073741824
            i32.ge_u
            if  ;; label = @5
              local.get 0
              i32.const 12944
              i32.const 0
              call $fn_50
              br 1 (;@4;)
            end
            local.get 0
            local.get 5
            i32.const 8
            i32.add
            local.tee 2
            local.get 7
            call $fn_67
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 4
              if  ;; label = @6
                local.get 2
                local.get 9
                i32.const 0
                local.get 8
                call $fn_76
                br_if 1 (;@5;)
              end
              local.get 7
              local.get 8
              i32.sub
              local.set 3
              block  ;; label = @6
                local.get 6
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 3
                    i32.const 0
                    i32.le_s
                    br_if 2 (;@6;)
                    local.get 3
                    local.get 3
                    local.get 6
                    i32.load offset=4
                    i32.const 2147483647
                    i32.and
                    local.tee 2
                    local.get 2
                    local.get 3
                    i32.gt_u
                    select
                    local.tee 2
                    i32.sub
                    local.set 3
                    local.get 5
                    i32.const 8
                    i32.add
                    local.get 6
                    i32.const 0
                    local.get 2
                    call $fn_76
                    i32.eqz
                    br_if 0 (;@8;)
                    br 3 (;@5;)
                  end
                  unreachable
                end
                local.get 5
                i32.const 8
                i32.add
                local.get 10
                local.get 3
                call $fn_836
                br_if 1 (;@5;)
              end
              local.get 4
              i32.eqz
              if  ;; label = @6
                local.get 5
                i32.const 8
                i32.add
                local.get 9
                i32.const 0
                local.get 8
                call $fn_76
                br_if 1 (;@5;)
              end
              local.get 0
              local.get 11
              call $fn_19
              local.get 0
              local.get 1
              call $fn_19
              local.get 5
              i32.const 8
              i32.add
              call $fn_60
              local.set 12
              br 4 (;@1;)
            end
            local.get 5
            i32.load offset=8
            i32.load offset=16
            local.tee 2
            i32.const 16
            i32.add
            local.get 5
            i32.load offset=12
            local.get 2
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 0
          local.get 11
          call $fn_19
        end
        local.get 0
        local.get 1
        call $fn_19
        br 1 (;@1;)
      end
      local.get 1
      local.set 12
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 12)
  ;; Function 1276
  ;; Initial table slot: 344
  (func $fn_1276 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i64.const 4294967296
            i64.or
            i64.const -4294967296
            i64.and
            i64.const 12884901888
            i64.eq
            if  ;; label = @5
              local.get 0
              i32.const 6605
              i32.const 0
              call $fn_22
              br 1 (;@4;)
            end
            local.get 3
            i64.load offset=8
            local.set 9
            local.get 3
            i64.load
            local.tee 6
            i64.const -4294967296
            i64.lt_u
            br_if 2 (;@2;)
            local.get 4
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            local.get 6
            call $fn_838
            i32.const 0
            i32.ge_s
            br_if 1 (;@3;)
          end
          i64.const 25769803776
          local.set 5
          br 2 (;@1;)
        end
        local.get 0
        local.get 6
        i32.const 229
        local.get 6
        i32.const 0
        call $fn_24
        local.tee 7
        i64.const -4294967296
        i64.and
        local.tee 5
        i64.const 8589934592
        i64.eq
        local.get 5
        i64.const 12884901888
        i64.eq
        i32.or
        br_if 0 (;@2;)
        local.get 5
        i64.const 25769803776
        i64.eq
        br_if 1 (;@1;)
        local.get 2
        local.get 9
        i64.store offset=40
        local.get 2
        local.get 1
        i64.store offset=32
        local.get 0
        local.get 7
        local.get 6
        i32.const 2
        local.get 2
        i32.const 32
        i32.add
        call $fn_61
        local.set 5
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.const 8
      i32.add
      i32.const 0
      call $fn_67
      drop
      i64.const 25769803776
      local.set 5
      i64.const 12884901888
      local.set 8
      block  ;; label = @2
        local.get 0
        local.get 1
        call $fn_40
        local.tee 7
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        if  ;; label = @3
          i64.const 12884901888
          local.set 1
          br 1 (;@2;)
        end
        local.get 0
        local.get 6
        call $fn_40
        local.tee 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 9
        call $fn_48
        local.tee 14
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 9
          call $fn_40
          local.tee 8
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
        end
        local.get 7
        i32.wrap_i64
        local.set 10
        local.get 1
        i32.wrap_i64
        local.tee 13
        i32.load offset=4
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.const 2147483647
              i32.and
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 3
                local.get 12
                i32.eqz
                br_if 1 (;@5;)
                local.get 11
                local.get 10
                i32.load offset=4
                i32.const 2147483647
                i32.and
                i32.ge_u
                br_if 2 (;@4;)
                local.get 11
                i32.const 1
                i32.add
                local.set 3
                br 1 (;@5;)
              end
              local.get 10
              local.get 13
              local.get 11
              call $fn_837
              local.tee 3
              i32.const 0
              i32.ge_s
              br_if 0 (;@5;)
              local.get 12
              br_if 1 (;@4;)
              local.get 2
              i32.load offset=8
              i32.load offset=16
              local.tee 3
              i32.const 16
              i32.add
              local.get 2
              i32.load offset=12
              local.get 3
              i32.load offset=4
              call_indirect (type 0)
              local.get 0
              local.get 1
              call $fn_19
              local.get 0
              local.get 8
              call $fn_19
              local.get 7
              local.set 5
              br 4 (;@1;)
            end
            local.get 2
            i32.const 8
            i32.add
            local.tee 12
            local.get 10
            local.get 11
            local.get 3
            call $fn_76
            drop
            block  ;; label = @5
              local.get 14
              if  ;; label = @6
                local.get 2
                local.get 7
                i64.store offset=48
                local.get 2
                local.get 1
                i64.store offset=32
                local.get 2
                local.get 3
                i64.extend_i32_u
                i64.store offset=40
                local.get 0
                local.get 0
                local.get 9
                i64.const 12884901888
                i32.const 3
                local.get 2
                i32.const 32
                i32.add
                call $fn_28
                call $fn_64
                local.tee 6
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                br_if 4 (;@2;)
                local.get 12
                local.get 6
                call $via_QTS_Dump_173
                drop
                br 1 (;@5;)
              end
              local.get 0
              local.get 2
              i32.const 8
              i32.add
              local.get 1
              local.get 10
              local.get 3
              i64.const 12884901888
              i64.const 12884901888
              local.get 8
              i32.const 0
              i32.const 0
              call $fn_468
              br_if 3 (;@2;)
            end
            local.get 3
            local.get 13
            i32.load offset=4
            local.tee 3
            i32.const 2147483647
            i32.and
            i32.add
            local.set 11
            i32.const 1
            local.set 12
            local.get 4
            br_if 1 (;@3;)
          end
        end
        local.get 2
        i32.const 8
        i32.add
        local.tee 3
        local.get 10
        local.get 11
        local.get 10
        i32.load offset=4
        i32.const 2147483647
        i32.and
        call $fn_76
        drop
        local.get 0
        local.get 1
        call $fn_19
        local.get 0
        local.get 8
        call $fn_19
        local.get 0
        local.get 7
        call $fn_19
        local.get 3
        call $fn_60
        local.set 5
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=8
      i32.load offset=16
      local.tee 3
      i32.const 16
      i32.add
      local.get 2
      i32.load offset=12
      local.get 3
      i32.load offset=4
      call_indirect (type 0)
      local.get 0
      local.get 1
      call $fn_19
      local.get 0
      local.get 8
      call $fn_19
      local.get 0
      local.get 7
      call $fn_19
    end
    local.get 2
    i32.const -64
    i32.sub
    global.set 0
    local.get 5)
  ;; Function 1277
  ;; Initial table slot: 343
  (func $fn_1277 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 1
          call $via_QTS_Dump_85
          local.tee 1
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          local.get 3
          i64.load
          call $via_QTS_bjson_decode_240
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 0
            local.get 2
            i64.load
            local.tee 8
            i64.const 2147483647
            i64.gt_u
            if (result i32)  ;; label = @5
              i32.const 5746
            else
              local.get 8
              i64.const 1
              i64.eq
              br_if 3 (;@2;)
              local.get 1
              i32.wrap_i64
              local.tee 4
              i32.load offset=4
              local.tee 6
              i32.const 2147483647
              i32.and
              local.tee 5
              i32.eqz
              br_if 3 (;@2;)
              local.get 8
              local.get 5
              i64.extend_i32_u
              i64.mul
              i64.const 1073741823
              i64.le_u
              br_if 1 (;@4;)
              i32.const 12944
            end
            i32.const 0
            call $fn_50
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          i32.const 8
          i32.add
          local.get 5
          local.get 8
          i32.wrap_i64
          local.tee 3
          i32.mul
          local.get 6
          i32.const 31
          i32.shr_u
          call $fn_283
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 5
            i32.const 1
            i32.ne
            if  ;; label = @5
              loop  ;; label = @6
                local.get 3
                i32.const 0
                i32.le_s
                br_if 2 (;@4;)
                local.get 2
                i32.const 8
                i32.add
                local.get 4
                i32.const 0
                local.get 5
                call $fn_76
                drop
                local.get 3
                i32.const 1
                i32.sub
                local.set 3
                br 0 (;@6;)
              end
              unreachable
            end
            local.get 2
            i32.const 8
            i32.add
            block (result i32)  ;; label = @5
              local.get 4
              i32.load offset=4
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 4
                i32.load16_u offset=16
                br 1 (;@5;)
              end
              local.get 4
              i32.load8_u offset=16
            end
            local.get 3
            call $fn_836
            drop
          end
          local.get 0
          local.get 1
          call $fn_19
          local.get 2
          i32.const 8
          i32.add
          call $fn_60
          local.set 7
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        call $fn_19
        br 1 (;@1;)
      end
      local.get 1
      local.set 7
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 7)
  ;; Function 1278
  ;; Initial table slot: 342
  (func $fn_1278 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    i64.const 25769803776
    local.set 6
    block  ;; label = @1
      local.get 0
      local.get 1
      call $via_QTS_Dump_85
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        local.get 1
        local.set 6
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        local.get 4
        i32.const 12
        i32.add
        local.get 3
        i64.load
        local.get 1
        i32.wrap_i64
        local.tee 5
        i32.load offset=4
        i32.const 2147483647
        i32.and
        local.tee 2
        local.get 2
        call $via_QTS_Dump_90
        br_if 0 (;@2;)
        local.get 4
        local.get 2
        i32.store offset=8
        local.get 3
        i64.load offset=8
        local.tee 7
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.ne
        if  ;; label = @3
          local.get 0
          local.get 4
          i32.const 8
          i32.add
          local.get 7
          local.get 2
          local.get 2
          call $via_QTS_Dump_90
          br_if 1 (;@2;)
          local.get 4
          i32.load offset=8
          local.set 2
        end
        local.get 0
        local.get 5
        local.get 4
        i32.load offset=12
        local.tee 3
        local.get 2
        local.get 3
        local.get 2
        local.get 3
        i32.gt_s
        select
        call $via_QTS_Dump_145
        local.set 6
      end
      local.get 0
      local.get 1
      call $fn_19
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  ;; Function 1279
  ;; Initial table slot: 341
  (func $fn_1279 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 7
    block  ;; label = @1
      local.get 0
      local.get 1
      call $via_QTS_Dump_85
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        local.get 1
        local.set 7
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        local.get 2
        i32.const 12
        i32.add
        local.get 3
        i64.load
        local.get 1
        i32.wrap_i64
        local.tee 6
        i32.load offset=4
        i32.const 2147483647
        i32.and
        local.tee 4
        local.get 4
        call $via_QTS_Dump_90
        br_if 0 (;@2;)
        local.get 2
        local.get 4
        local.get 2
        i32.load offset=12
        local.tee 5
        i32.sub
        local.tee 4
        i32.store offset=8
        local.get 0
        local.get 6
        local.get 5
        local.get 3
        i64.load offset=8
        local.tee 8
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.ne
        if (result i32)  ;; label = @3
          local.get 0
          local.get 2
          i32.const 8
          i32.add
          local.get 8
          local.get 4
          i32.const 0
          call $via_QTS_Dump_90
          br_if 1 (;@2;)
          local.get 2
          i32.load offset=8
        else
          local.get 4
        end
        local.get 5
        i32.add
        call $via_QTS_Dump_145
        local.set 7
      end
      local.get 0
      local.get 1
      call $fn_19
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 7)
  ;; Function 1280
  ;; Initial table slot: 340
  (func $fn_1280 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 6
    block  ;; label = @1
      local.get 0
      local.get 1
      call $via_QTS_Dump_85
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        local.get 1
        local.set 6
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        local.get 2
        i32.const 12
        i32.add
        local.get 3
        i64.load
        local.get 1
        i32.wrap_i64
        local.tee 5
        i32.load offset=4
        i32.const 2147483647
        i32.and
        i32.const 0
        call $via_QTS_Dump_90
        br_if 0 (;@2;)
        local.get 2
        local.get 5
        i32.load offset=4
        i32.const 2147483647
        i32.and
        local.tee 4
        i32.store offset=8
        local.get 3
        i64.load offset=8
        local.tee 7
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.ne
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.const 8
          i32.add
          local.get 7
          local.get 4
          i32.const 0
          call $via_QTS_Dump_90
          br_if 1 (;@2;)
          local.get 2
          i32.load offset=8
          local.set 4
        end
        local.get 0
        local.get 5
        local.get 2
        i32.load offset=12
        local.tee 3
        local.get 4
        local.get 3
        local.get 4
        i32.lt_s
        select
        local.get 3
        local.get 4
        local.get 3
        local.get 4
        i32.gt_s
        select
        call $via_QTS_Dump_145
        local.set 6
      end
      local.get 0
      local.get 1
      call $fn_19
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  ;; Function 1281
  ;; Initial table slot: 339
  (func $fn_1281 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i64.const 4294967296
      i64.or
      i64.const -4294967296
      i64.and
      i64.const 12884901888
      i64.eq
      if  ;; label = @2
        local.get 0
        i32.const 6605
        i32.const 0
        call $fn_22
        i64.const 25769803776
        local.set 6
        br 1 (;@1;)
      end
      local.get 3
      i64.load offset=8
      local.set 7
      block  ;; label = @2
        local.get 3
        i64.load
        local.tee 4
        i64.const -4294967296
        i64.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 4
        i32.const 231
        local.get 4
        i32.const 0
        call $fn_24
        local.tee 5
        i64.const -4294967296
        i64.and
        local.tee 6
        i64.const 8589934592
        i64.eq
        local.get 6
        i64.const 12884901888
        i64.eq
        i32.or
        br_if 0 (;@2;)
        local.get 6
        i64.const 25769803776
        i64.eq
        br_if 1 (;@1;)
        local.get 2
        local.get 7
        i64.store offset=8
        local.get 2
        local.get 1
        i64.store
        local.get 0
        local.get 5
        local.get 4
        i32.const 2
        local.get 2
        call $fn_61
        local.set 6
        br 1 (;@1;)
      end
      i64.const 25769803776
      local.set 6
      i64.const 12884901888
      local.set 8
      local.get 0
      block (result i64)  ;; label = @2
        i64.const 12884901888
        local.get 0
        local.get 1
        call $fn_40
        local.tee 9
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        drop
        i64.const 25769803776
        local.get 0
        call $fn_66
        local.tee 1
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        drop
        block  ;; label = @3
          block  ;; label = @4
            local.get 7
            i64.const -4294967296
            i64.and
            i64.const 12884901888
            i64.eq
            if  ;; label = @5
              local.get 2
              i32.const -1
              i32.store
              br 1 (;@4;)
            end
            local.get 0
            local.get 2
            local.get 7
            call $fn_128
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
          end
          local.get 9
          i32.wrap_i64
          local.tee 3
          i64.load32_u offset=4
          local.set 5
          local.get 0
          local.get 4
          call $fn_40
          local.tee 8
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 2
            i32.load
            local.tee 17
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i64.const 2147483647
            i64.and
            local.tee 10
            i32.wrap_i64
            local.set 15
            i64.const 0
            local.set 5
            block  ;; label = @5
              local.get 4
              i64.const -4294967296
              i64.and
              i64.const 12884901888
              i64.eq
              br_if 0 (;@5;)
              local.get 8
              i32.wrap_i64
              local.tee 18
              i64.load32_u offset=4
              i64.const 2147483647
              i64.and
              local.tee 7
              i32.wrap_i64
              local.set 16
              local.get 15
              if  ;; label = @6
                local.get 10
                local.get 7
                i64.sub
                local.get 16
                i32.eqz
                i64.extend_i32_u
                local.tee 10
                i64.sub
                local.set 11
                local.get 17
                i64.extend_i32_u
                local.set 12
                i64.const 0
                local.set 4
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    local.get 10
                    i64.add
                    local.tee 13
                    local.get 11
                    i64.gt_s
                    br_if 0 (;@8;)
                    local.get 3
                    local.get 18
                    local.get 13
                    i32.wrap_i64
                    call $fn_837
                    local.tee 14
                    i32.const 0
                    i32.lt_s
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 3
                    local.get 4
                    i32.wrap_i64
                    local.get 14
                    call $via_QTS_Dump_145
                    local.tee 4
                    i64.const 25769803776
                    i64.eq
                    br_if 5 (;@3;)
                    local.get 0
                    local.get 1
                    local.get 5
                    local.get 4
                    i32.const 0
                    call $fn_239
                    i32.const 0
                    i32.lt_s
                    br_if 5 (;@3;)
                    local.get 14
                    i64.extend_i32_s
                    local.get 7
                    i64.add
                    local.set 4
                    local.get 5
                    i64.const 1
                    i64.add
                    local.tee 5
                    local.get 12
                    i64.ne
                    br_if 1 (;@7;)
                    br 4 (;@4;)
                  end
                end
                local.get 5
                i64.const 4294967295
                i64.and
                local.set 5
                local.get 4
                i32.wrap_i64
                local.set 14
                br 1 (;@5;)
              end
              local.get 16
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 0
            local.get 3
            local.get 14
            local.get 15
            call $via_QTS_Dump_145
            local.tee 4
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 0
            local.get 1
            local.get 5
            local.get 4
            i32.const 0
            call $fn_239
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 9
          call $fn_19
          local.get 0
          local.get 8
          call $fn_19
          local.get 1
          local.set 6
          br 2 (;@1;)
        end
        local.get 1
      end
      call $fn_19
      local.get 0
      local.get 9
      call $fn_19
      local.get 0
      local.get 8
      call $fn_19
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  ;; Function 1282
  ;; Initial table slot: 338
  (func $fn_1282 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i64 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    i64.store offset=40
    block  ;; label = @1
      local.get 1
      i64.const 4294967296
      i64.or
      i64.const -4294967296
      i64.and
      i64.const 12884901888
      i64.eq
      if  ;; label = @2
        local.get 0
        i32.const 6605
        i32.const 0
        call $fn_22
        i64.const 25769803776
        local.set 6
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 3
        i64.load
        local.tee 5
        i64.const -4294967296
        i64.lt_u
        br_if 0 (;@2;)
        i64.const 25769803776
        local.set 6
        local.get 0
        local.get 5
        local.get 4
        local.get 5
        i32.const 0
        call $fn_24
        local.tee 7
        i64.const -4294967296
        i64.and
        local.tee 8
        i64.const 25769803776
        i64.eq
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 4
          i32.const 228
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 5
          call $fn_838
          i32.const 0
          i32.ge_s
          br_if 0 (;@3;)
          local.get 0
          local.get 7
          call $fn_19
          br 2 (;@1;)
        end
        local.get 8
        i64.const 4294967296
        i64.or
        i64.const 12884901888
        i64.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 7
        local.get 5
        i32.const 1
        local.get 2
        i32.const 40
        i32.add
        call $fn_61
        local.set 6
        br 1 (;@1;)
      end
      local.get 2
      local.get 0
      local.get 1
      call $fn_40
      local.tee 7
      i64.store offset=8
      i64.const 25769803776
      local.set 6
      local.get 7
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 2
      local.get 5
      i64.store offset=16
      block  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 4
            i32.const 228
            i32.ne
            if  ;; label = @5
              i64.const 12884901888
              local.set 1
              i32.const 1
              br 1 (;@4;)
            end
            local.get 0
            i32.const 13618
            call $fn_200
            local.tee 1
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 2
            local.get 1
            i64.store offset=24
            i32.const 2
          end
          local.set 3
          local.get 0
          local.get 0
          i64.load offset=88
          local.get 3
          local.get 2
          i32.const 16
          i32.add
          call $fn_175
          local.set 5
          local.get 0
          local.get 1
          call $fn_19
          local.get 5
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.ne
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 7
        call $fn_19
        br 1 (;@1;)
      end
      local.get 0
      local.get 5
      local.get 4
      i32.const 1
      local.get 2
      i32.const 8
      i32.add
      call $fn_317
      local.set 6
      local.get 0
      local.get 2
      i64.load offset=8
      call $fn_19
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0
    local.get 6)
  ;; Function 1283
  ;; Initial table slot: 337
  (func $fn_1283 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      call $via_QTS_Dump_85
      local.tee 11
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        local.get 11
        local.set 1
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        local.get 3
        i64.load
        call $fn_470
        local.tee 5
        if  ;; label = @3
          i64.const 25769803776
          local.set 1
          i64.const 12884901888
          local.set 12
          local.get 5
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 0
          i32.const 17542
          i32.const 0
          call $fn_22
          br 1 (;@2;)
        end
        i64.const 25769803776
        local.set 1
        local.get 0
        local.get 3
        i64.load
        call $fn_40
        local.tee 12
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        local.get 12
        i32.wrap_i64
        local.tee 8
        i32.load offset=4
        local.set 9
        local.get 6
        local.get 11
        i32.wrap_i64
        local.tee 10
        i32.load offset=4
        i32.const 2147483647
        i32.and
        local.tee 7
        i32.const 0
        local.get 4
        i32.const 2
        i32.eq
        select
        local.tee 5
        i32.store offset=12
        block  ;; label = @3
          local.get 2
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          local.get 3
          i64.load offset=8
          local.tee 13
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 6
          i32.const 12
          i32.add
          local.get 13
          local.get 7
          i32.const 0
          call $via_QTS_Dump_90
          br_if 1 (;@2;)
          local.get 6
          i32.load offset=12
          local.set 5
        end
        local.get 7
        local.get 9
        i32.const 2147483647
        i32.and
        local.tee 3
        i32.sub
        local.set 2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              br_table 2 (;@3;) 0 (;@5;) 1 (;@4;)
            end
            local.get 2
            local.get 5
            i32.lt_s
            local.get 5
            local.set 2
            i32.eqz
            br_if 1 (;@3;)
            i64.const 4294967296
            local.set 1
            br 2 (;@2;)
          end
          local.get 5
          local.get 3
          i32.sub
          local.tee 5
          local.set 2
        end
        i64.const 4294967296
        local.set 1
        local.get 5
        i32.const 0
        i32.lt_s
        local.get 2
        local.get 5
        i32.lt_s
        i32.or
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 10
          local.get 8
          local.get 5
          i32.const 0
          local.get 3
          call $fn_584
          i32.eqz
          if  ;; label = @4
            i64.const 4294967297
            local.set 1
            br 2 (;@2;)
          end
          local.get 2
          local.get 5
          i32.ne
          local.get 5
          i32.const 1
          i32.add
          local.set 5
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 11
      call $fn_19
      local.get 0
      local.get 12
      call $fn_19
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1284
  ;; Initial table slot: 336
  (func $fn_1284 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    i64.const 25769803776
    local.set 12
    block  ;; label = @1
      local.get 0
      local.get 1
      call $via_QTS_Dump_85
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        local.get 1
        local.set 12
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        local.get 3
        i64.load
        call $fn_40
        local.tee 13
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        local.get 13
        i32.wrap_i64
        local.tee 9
        i32.load offset=4
        i32.const 2147483647
        i32.and
        local.set 6
        local.get 1
        i32.wrap_i64
        local.tee 10
        i32.load offset=4
        i32.const 2147483647
        i32.and
        local.set 7
        block  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 5
            local.get 7
            local.get 6
            i32.sub
            local.tee 11
            i32.store offset=12
            i32.const -1
            local.set 8
            i32.const 0
            local.set 4
            local.get 2
            i32.const 2
            i32.lt_s
            br_if 1 (;@3;)
            local.get 0
            local.get 5
            local.get 3
            i64.load offset=8
            call $fn_72
            br_if 2 (;@2;)
            local.get 5
            f64.load
            local.tee 14
            i64.reinterpret_f64
            i64.const 9223372036854775807
            i64.and
            i64.const 9218868437227405312
            i64.gt_u
            br_if 1 (;@3;)
            i32.const 0
            local.set 3
            local.get 5
            local.get 14
            f64.const 0x0p+0 (;=0;)
            f64.le
            if (result i32)  ;; label = @5
              i32.const 0
            else
              local.get 14
              local.get 11
              f64.convert_i32_s
              f64.lt
              i32.eqz
              br_if 2 (;@3;)
              local.get 14
              i32.trunc_sat_f64_s
            end
            i32.store offset=12
            br 1 (;@3;)
          end
          local.get 5
          i32.const 0
          i32.store offset=12
          local.get 2
          i32.const 2
          i32.ge_s
          if  ;; label = @4
            local.get 0
            local.get 5
            i32.const 12
            i32.add
            local.get 3
            i64.load offset=8
            local.get 7
            i32.const 0
            call $via_QTS_Dump_90
            br_if 2 (;@2;)
          end
          local.get 7
          local.get 6
          i32.sub
          local.set 4
          i32.const 1
          local.set 8
        end
        i64.const 4294967295
        local.set 12
        local.get 6
        local.get 7
        i32.gt_u
        br_if 0 (;@2;)
        local.get 4
        local.get 5
        i32.load offset=12
        local.tee 3
        i32.sub
        local.get 8
        i32.mul
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        loop  ;; label = @3
          block  ;; label = @4
            local.get 10
            local.get 9
            local.get 3
            i32.const 0
            local.get 6
            call $fn_584
            if (result i32)  ;; label = @5
              local.get 3
              local.get 4
              i32.ne
              br_if 1 (;@4;)
              i32.const -1
            else
              local.get 3
            end
            i64.extend_i32_u
            local.set 12
            br 2 (;@2;)
          end
          local.get 3
          local.get 8
          i32.add
          local.set 3
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 0
      local.get 1
      call $fn_19
      local.get 0
      local.get 13
      call $fn_19
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 12)
  ;; Function 1285
  ;; Initial table slot: 335
  (func $fn_1285 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i32 i32)
    i64.const 25769803776
    local.set 4
    block  ;; label = @1
      local.get 0
      local.get 1
      call $via_QTS_Dump_85
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 1
      i32.wrap_i64
      local.tee 3
      call $fn_376
      local.tee 2
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 1
        local.set 4
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      i32.const 16
      i32.add
      local.get 3
      i32.load offset=4
      i32.const 2147483647
      i32.and
      call $fn_396
      local.set 5
      local.get 0
      local.get 1
      call $fn_19
      local.get 5
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 5
      i32.wrap_i64
      local.tee 0
      i32.const 16
      i32.add
      local.set 3
      local.get 0
      i32.load offset=4
      i32.const 2147483647
      i32.and
      local.set 6
      loop  ;; label = @2
        local.get 2
        local.get 6
        i32.ge_s
        if  ;; label = @3
          local.get 5
          return
        else
          block  ;; label = @4
            local.get 3
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            local.tee 7
            i32.load16_u
            local.tee 0
            i32.const 63488
            i32.and
            i32.const 55296
            i32.eq
            if  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.const 56320
                i32.and
                i32.const 55296
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                i32.const 1
                i32.add
                local.tee 0
                local.get 6
                i32.ge_s
                br_if 0 (;@6;)
                local.get 3
                local.get 0
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                i32.const 64512
                i32.and
                i32.const 56320
                i32.eq
                br_if 2 (;@4;)
              end
              local.get 7
              i32.const 65533
              i32.store16
            end
            local.get 2
            local.set 0
          end
          local.get 0
          i32.const 1
          i32.add
          local.set 2
          br 1 (;@2;)
        end
        unreachable
      end
      unreachable
    end
    local.get 4)
  ;; Function 1286
  ;; Initial table slot: 334
  (func $fn_1286 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64)
    i64.const 25769803776
    local.set 4
    local.get 0
    local.get 1
    call $via_QTS_Dump_85
    local.tee 1
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.ne
    if (result i64)  ;; label = @1
      local.get 1
      i32.wrap_i64
      call $fn_376
      local.get 0
      local.get 1
      call $fn_19
      i32.const 31
      i32.shr_u
      i64.extend_i32_u
      i64.const 4294967296
      i64.or
    else
      i64.const 25769803776
    end)
  ;; Function 1287
  ;; Initial table slot: 333
  (func $fn_1287 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 4
    block  ;; label = @1
      local.get 0
      local.get 1
      call $via_QTS_Dump_85
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        local.get 1
        local.set 4
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        local.get 2
        i32.const 12
        i32.add
        local.tee 5
        local.get 3
        i64.load
        call $fn_192
        br_if 0 (;@2;)
        i64.const 12884901888
        local.set 4
        local.get 2
        i32.load offset=12
        local.tee 3
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        i32.wrap_i64
        local.tee 6
        i32.load offset=4
        i32.const 2147483647
        i32.and
        i32.ge_u
        br_if 0 (;@2;)
        local.get 6
        local.get 5
        call $via_QTS_Dump_236
        i64.extend_i32_u
        local.set 4
      end
      local.get 0
      local.get 1
      call $fn_19
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 1288
  ;; Initial table slot: 332
  (func $fn_1288 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i64)
    local.get 0
    local.get 1
    call $via_QTS_Dump_85
    local.set 1
    loop  ;; label = @1
      local.get 2
      local.get 4
      i32.le_s
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      i32.or
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.get 4
        i32.const 3
        i32.shl
        i32.add
        i64.load
        local.tee 6
        i64.const -38654705664
        i64.ge_u
        if  ;; label = @3
          local.get 6
          i32.wrap_i64
          local.tee 5
          local.get 5
          i32.load
          i32.const 1
          i32.add
          i32.store
        end
        local.get 4
        i32.const 1
        i32.add
        local.set 4
        local.get 0
        local.get 1
        local.get 6
        call $fn_279
        local.set 1
        br 1 (;@1;)
      end
    end
    local.get 1)
  ;; Function 1289
  ;; Initial table slot: 331
  (func $fn_1289 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 4
    block  ;; label = @1
      local.get 0
      local.get 1
      call $via_QTS_Dump_85
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        local.get 1
        local.set 4
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        local.get 2
        i32.const 12
        i32.add
        local.get 3
        i64.load
        call $fn_192
        br_if 0 (;@2;)
        i64.const -42949672960
        local.set 4
        local.get 2
        i32.load offset=12
        local.tee 3
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        i32.wrap_i64
        local.tee 5
        i32.load offset=4
        local.tee 6
        i32.const 2147483647
        i32.and
        i32.ge_u
        br_if 0 (;@2;)
        local.get 5
        i32.const 16
        i32.add
        local.set 5
        local.get 6
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 5
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          i64.load16_u
          local.set 4
          br 1 (;@2;)
        end
        local.get 3
        local.get 5
        i32.add
        i64.load8_u
        local.set 4
      end
      local.get 0
      local.get 1
      call $fn_19
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 1290
  ;; Initial table slot: 330
  (func $fn_1290 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 5
    block  ;; label = @1
      local.get 0
      local.get 1
      call $via_QTS_Dump_85
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        local.get 1
        local.set 5
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        local.get 2
        i32.const 12
        i32.add
        local.get 3
        i64.load
        call $fn_192
        br_if 0 (;@2;)
        local.get 1
        i32.wrap_i64
        local.set 6
        local.get 4
        i32.eqz
        local.get 2
        i32.load offset=12
        local.tee 3
        i32.const 0
        i32.ge_s
        i32.or
        i32.eqz
        if  ;; label = @3
          local.get 6
          i32.load offset=4
          i32.const 2147483647
          i32.and
          local.get 3
          i32.add
          local.set 3
        end
        block  ;; label = @3
          local.get 3
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 3
            local.get 6
            i32.load offset=4
            local.tee 7
            i32.const 2147483647
            i32.and
            i32.lt_u
            br_if 1 (;@3;)
          end
          i64.const 12884901888
          local.set 5
          local.get 4
          br_if 1 (;@2;)
          local.get 0
          i32.const 47
          call $fn_51
          local.set 5
          br 1 (;@2;)
        end
        local.get 6
        i32.const 16
        i32.add
        local.set 4
        local.get 0
        block (result i32)  ;; label = @3
          local.get 7
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 4
            local.get 3
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            br 1 (;@3;)
          end
          local.get 3
          local.get 4
          i32.add
          i32.load8_u
        end
        i32.const 65535
        i32.and
        call $fn_341
        local.set 5
      end
      local.get 0
      local.get 1
      call $fn_19
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 1291
  ;; Initial table slot: 350
  (func $fn_1291 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i64 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 46
      call $via_QTS_Eval_44
      local.tee 3
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.const 0
        i32.store
        i64.const 25769803776
        local.set 1
        br 1 (;@1;)
      end
      i64.const 12884901888
      local.set 1
      block  ;; label = @2
        local.get 3
        i64.load
        local.tee 6
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.ne
        if  ;; label = @3
          local.get 2
          local.get 3
          i32.load offset=12
          local.tee 5
          i32.store offset=12
          local.get 5
          local.get 6
          i32.wrap_i64
          local.tee 7
          i32.load offset=4
          i32.const 2147483647
          i32.and
          i32.lt_u
          br_if 1 (;@2;)
          local.get 0
          local.get 6
          call $fn_19
          local.get 3
          i64.const 12884901888
          i64.store
        end
        local.get 4
        i32.const 1
        i32.store
        br 1 (;@1;)
      end
      local.get 7
      local.get 2
      i32.const 12
      i32.add
      call $via_QTS_Dump_236
      local.set 8
      local.get 3
      local.get 2
      i32.load offset=12
      i32.store offset=12
      local.get 4
      i32.const 0
      i32.store
      local.get 8
      i32.const 65535
      i32.le_u
      if  ;; label = @2
        local.get 0
        local.get 8
        call $fn_341
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      local.get 7
      local.get 5
      i32.const 1
      i32.shl
      i32.add
      i32.const 16
      i32.add
      i32.const 2
      call $fn_396
      local.set 1
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1292
  ;; Initial table slot: 386
  (func $fn_1292 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 f64)
    global.get 0
    i32.const 336
    i32.sub
    local.tee 4
    global.set 0
    i64.const 25769803776
    local.set 10
    local.get 0
    local.get 3
    i64.load
    i32.const 0
    call $fn_197
    local.tee 12
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.ne
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 12
        i32.const 110
        local.get 12
        i32.const 0
        call $fn_24
        local.tee 13
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        local.get 4
        i32.const 16
        i32.add
        local.tee 7
        i32.const 0
        i32.const 312
        memory.fill
        local.get 4
        i32.const 0
        i32.store offset=8
        local.get 4
        i64.const 1073741824000
        i64.store
        local.get 4
        i32.const 8
        i32.add
        local.set 8
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              loop  ;; label = @6
                i64.const 25769803776
                local.set 10
                local.get 0
                local.get 12
                local.get 13
                local.get 4
                i32.const 332
                i32.add
                call $fn_57
                local.tee 1
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                br_if 4 (;@2;)
                local.get 4
                i32.load offset=332
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.const 32
                  i64.shr_u
                  local.tee 11
                  i32.wrap_i64
                  i32.const 8
                  i32.sub
                  i32.const -18
                  i32.le_u
                  if (result i64)  ;; label = @8
                    local.get 1
                    i64.const 9221120279990763520
                    i64.add
                  else
                    local.get 11
                    i64.const 0
                    i64.ne
                    br_if 3 (;@5;)
                    local.get 1
                    i32.wrap_i64
                    f64.convert_i32_s
                    i64.reinterpret_f64
                  end
                  local.tee 1
                  i64.const 4503599627370495
                  i64.and
                  local.set 10
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      i64.const 52
                      i64.shr_u
                      i32.wrap_i64
                      i32.const 2047
                      i32.and
                      local.tee 2
                      if  ;; label = @10
                        local.get 2
                        i32.const 2047
                        i32.ne
                        br_if 1 (;@9;)
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 10
                            i64.const 0
                            i64.ne
                            br_if 0 (;@12;)
                            local.get 4
                            i32.load
                            local.tee 2
                            i32.const 3
                            i32.eq
                            br_if 0 (;@12;)
                            local.get 2
                            i32.const 1
                            i32.const 2
                            local.get 1
                            i64.const 0
                            i64.lt_s
                            select
                            i32.ne
                            br_if 1 (;@11;)
                          end
                          local.get 4
                          i32.const 3
                          i32.store
                          br 5 (;@6;)
                        end
                        local.get 4
                        local.get 1
                        i64.const 63
                        i64.shr_u
                        i32.wrap_i64
                        i32.const 1
                        i32.add
                        i32.store
                        br 4 (;@6;)
                      end
                      local.get 4
                      i32.load offset=8
                      local.set 3
                      local.get 10
                      i64.eqz
                      i32.eqz
                      if  ;; label = @10
                        i32.const 0
                        local.set 2
                        i32.const 0
                        local.set 5
                        br 2 (;@8;)
                      end
                      local.get 4
                      local.get 3
                      local.get 3
                      i32.const 1
                      local.get 3
                      select
                      local.get 1
                      i64.const 0
                      i64.lt_s
                      select
                      i32.store offset=8
                      br 3 (;@6;)
                    end
                    local.get 2
                    i32.const 1
                    i32.sub
                    local.tee 3
                    i32.const 65535
                    i32.and
                    i32.const 56
                    i32.div_u
                    local.tee 2
                    i32.const -56
                    i32.mul
                    local.get 3
                    i32.add
                    i32.const 65535
                    i32.and
                    local.set 5
                    local.get 10
                    i64.const 4503599627370496
                    i64.or
                    local.set 10
                    local.get 4
                    i32.load offset=8
                    local.set 3
                  end
                  local.get 7
                  local.get 2
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 6
                  local.get 6
                  i64.load offset=8
                  local.get 10
                  i32.const 56
                  local.get 5
                  i32.sub
                  i64.extend_i32_u
                  i64.shr_u
                  local.tee 11
                  i64.const 0
                  local.get 11
                  i64.sub
                  local.get 1
                  i64.const 0
                  i64.ge_s
                  local.tee 9
                  select
                  i64.add
                  i64.store offset=8
                  local.get 6
                  local.get 6
                  i64.load
                  local.get 10
                  local.get 5
                  i64.extend_i32_u
                  i64.shl
                  i64.const 72057594037927935
                  i64.and
                  local.tee 1
                  i64.const 0
                  local.get 1
                  i64.sub
                  local.get 9
                  select
                  i64.add
                  i64.store
                  local.get 4
                  local.get 3
                  local.get 2
                  i32.const 2
                  i32.add
                  local.tee 2
                  local.get 2
                  local.get 3
                  i32.lt_s
                  select
                  i32.store offset=8
                  local.get 4
                  local.get 4
                  i32.load offset=4
                  i32.const 1
                  i32.sub
                  local.tee 2
                  i32.store offset=4
                  local.get 2
                  br_if 1 (;@6;)
                  local.get 4
                  i32.const 250
                  i32.store offset=4
                  local.get 4
                  call $fn_839
                  br 1 (;@6;)
                end
              end
              f64.const inf (;=inf;)
              local.set 14
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    i32.load
                    br_table 2 (;@6;) 5 (;@3;) 0 (;@8;) 1 (;@7;) 5 (;@3;)
                  end
                  f64.const -inf (;=-inf;)
                  local.set 14
                  br 4 (;@3;)
                end
                f64.const nan (;=nan;)
                local.set 14
                br 3 (;@3;)
              end
              local.get 4
              call $fn_839
              local.get 4
              i32.load offset=8
              local.tee 3
              i32.eqz
              if  ;; label = @6
                f64.const -0x0p+0 (;=-0;)
                local.set 14
                br 3 (;@3;)
              end
              local.get 3
              i32.const 31
              i32.shr_s
              local.get 3
              i32.and
              local.set 2
              loop  ;; label = @6
                local.get 3
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  local.get 8
                  local.get 3
                  i32.const 3
                  i32.shl
                  i32.add
                  i64.load
                  i64.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.const 1
                    i32.sub
                    local.set 3
                    br 2 (;@6;)
                  else
                    local.get 3
                    local.set 2
                    br 4 (;@4;)
                  end
                  unreachable
                end
              end
              local.get 2
              br_if 1 (;@4;)
              f64.const 0x0p+0 (;=0;)
              local.set 14
              br 2 (;@3;)
            end
            local.get 0
            local.get 1
            call $fn_19
            local.get 0
            i32.const 10131
            i32.const 0
            call $fn_22
            local.get 0
            local.get 12
            i32.const 1
            call $fn_68
            drop
            br 2 (;@2;)
          end
          local.get 7
          local.get 2
          i32.const 1
          i32.sub
          local.tee 5
          i32.const 3
          i32.shl
          i32.add
          local.tee 6
          i64.load
          local.tee 1
          i64.const -9223372036854775808
          i64.and
          local.set 10
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i64.const 0
              i64.ge_s
              br_if 0 (;@5;)
              i32.const 0
              local.set 3
              local.get 5
              i32.const 0
              local.get 5
              i32.const 0
              i32.gt_s
              select
              local.set 5
              i64.const 1
              local.set 1
              loop  ;; label = @6
                local.get 3
                local.get 5
                i32.eq
                i32.eqz
                if  ;; label = @7
                  local.get 7
                  local.get 3
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 8
                  local.get 1
                  local.get 8
                  i64.load
                  i64.sub
                  i64.const 72057594037927935
                  i64.add
                  local.tee 1
                  i64.const 72057594037927935
                  i64.and
                  i64.store
                  local.get 3
                  i32.const 1
                  i32.add
                  local.set 3
                  local.get 1
                  i64.const 56
                  i64.shr_u
                  local.set 1
                  br 1 (;@6;)
                end
              end
              local.get 6
              local.get 1
              local.get 6
              i64.load
              i64.const -1
              i64.xor
              i64.add
              i64.store
              i32.const 1
              local.get 2
              local.get 2
              i32.const 0
              i32.gt_s
              select
              local.set 3
              loop  ;; label = @6
                local.get 2
                i32.const 2
                i32.lt_s
                if  ;; label = @7
                  local.get 3
                  local.set 2
                  br 2 (;@5;)
                end
                local.get 7
                local.get 2
                i32.const 3
                i32.shl
                i32.add
                i32.const 8
                i32.sub
                i64.load
                i64.const 0
                i64.ne
                br_if 2 (;@4;)
                local.get 2
                i32.const 1
                i32.sub
                local.set 2
                br 0 (;@6;)
              end
              unreachable
            end
            local.get 2
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            i32.const 1
            local.set 2
            local.get 4
            i64.load offset=16
            local.tee 1
            i64.const 4503599627370495
            i64.gt_u
            br_if 0 (;@4;)
            local.get 1
            local.get 10
            i64.or
            f64.reinterpret_i64
            local.set 14
            br 1 (;@3;)
          end
          local.get 2
          i32.const 56
          i32.mul
          block  ;; label = @4
            local.get 7
            local.get 2
            i32.const 1
            i32.sub
            local.tee 3
            i32.const 3
            i32.shl
            i32.add
            i64.load
            local.tee 1
            i64.clz
            local.tee 11
            i32.wrap_i64
            i32.const 8
            i32.sub
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            local.get 5
            i64.extend_i32_u
            i64.shl
            local.set 1
            local.get 2
            i32.const 2
            i32.lt_s
            br_if 0 (;@4;)
            local.get 1
            local.get 4
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            i64.load
            local.tee 1
            i64.const 64
            local.get 11
            i64.sub
            local.tee 11
            i64.shr_s
            local.get 1
            i64.const -1
            local.get 11
            i64.shl
            i64.const -1
            i64.xor
            i64.and
            i64.const 0
            i64.ne
            i64.extend_i32_u
            i64.or
            i64.or
            local.set 1
            local.get 2
            i32.const 2
            i32.sub
            local.set 3
          end
          local.get 5
          i32.sub
          local.set 5
          block  ;; label = @4
            local.get 3
            i32.const 0
            i32.le_s
            local.get 1
            i64.const 7
            i64.and
            i64.const 4
            i64.ne
            i32.or
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 7
              local.get 3
              i32.const 1
              i32.sub
              local.tee 2
              i32.const 3
              i32.shl
              i32.add
              i64.load
              i64.eqz
              if  ;; label = @6
                local.get 3
                i32.const 2
                i32.lt_u
                local.get 2
                local.set 3
                i32.eqz
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
            end
            local.get 1
            i64.const 1
            i64.or
            local.set 1
          end
          i32.const -51
          i32.const -52
          local.get 1
          local.get 1
          i64.const 3
          i64.shr_u
          i64.const 1
          i64.and
          i64.add
          i64.const 3
          i64.add
          i64.const 3
          i64.shr_u
          local.tee 1
          i64.const 9007199254740992
          i64.eq
          select
          local.get 5
          i32.add
          local.tee 2
          i32.const 2047
          i32.ge_s
          if  ;; label = @4
            local.get 10
            i64.const 9218868437227405312
            i64.or
            f64.reinterpret_i64
            local.set 14
            br 1 (;@3;)
          end
          local.get 1
          i64.const 4503599627370495
          i64.and
          local.get 2
          i64.extend_i32_u
          i64.const 52
          i64.shl
          i64.or
          local.get 10
          i64.or
          f64.reinterpret_i64
          local.set 14
        end
        i64.const -42949672960
        local.get 14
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
        local.set 10
      end
      local.get 0
      local.get 12
      call $fn_19
      local.get 0
      local.get 13
      call $fn_19
    end
    local.get 4
    i32.const 336
    i32.add
    global.set 0
    local.get 10)
  ;; Function 1293
  ;; Initial table slot: 385
  (func $fn_1293 (type 2) (param i32 i64 i32 i32) (result i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 2
    i32.const 12
    i32.add
    local.get 3
    i64.load
    call $fn_128
    local.set 0
    local.get 2
    i32.load offset=12
    local.set 3
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    i64.const 25769803776
    local.get 3
    i32.clz
    i64.extend_i32_u
    local.get 0
    select)
  ;; Function 1294
  ;; Initial table slot: 384
  (func $fn_1294 (type 2) (param i32 i64 i32 i32) (result i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 1
    block  ;; label = @1
      local.get 0
      local.get 2
      i32.const 12
      i32.add
      local.get 3
      i64.load
      call $fn_128
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 8
      i32.add
      local.get 3
      i64.load offset=8
      call $fn_128
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=8
      local.get 2
      i32.load offset=12
      i32.mul
      i64.extend_i32_u
      local.set 1
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1295
  ;; Initial table slot: 383
  (func $fn_1295 (type 12) (param f64) (result f64)
    local.get 0
    f32.demote_f64
    f64.promote_f32)
  ;; Function 1296
  ;; Initial table slot: 382
  (func $fn_1296 (type 12) (param f64) (result f64)
    local.get 0
    call $fn_330
    call $fn_245)
  ;; Function 1297
  ;; Initial table slot: 381
  (func $fn_1297 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 0
    local.get 0
    i64.load offset=224
    local.tee 1
    i64.const 12
    i64.shr_u
    local.get 1
    i64.xor
    local.tee 1
    i64.const 25
    i64.shl
    local.get 1
    i64.xor
    local.tee 1
    i64.const 27
    i64.shr_u
    local.get 1
    i64.xor
    local.tee 1
    i64.store offset=224
    i64.const -42949672960
    local.get 1
    i64.const 2685821657736338717
    i64.mul
    i64.const 12
    i64.shr_u
    i64.const 4607182418800017408
    i64.or
    f64.reinterpret_i64
    f64.const -0x1p+0 (;=-1;)
    f64.add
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
  ;; Function 1298
  ;; Initial table slot: 380
  (func $fn_1298 (type 2) (param i32 i64 i32 i32) (result i64)
    (local f64 f64 f64 f64 i32 i32 i32 i32 i64 i64 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    local.get 9
    i64.const 0
    i64.store offset=8
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i64.const 25769803776
        local.set 1
        local.get 0
        local.get 9
        i32.const 8
        i32.add
        local.get 3
        i64.load
        call $fn_72
        br_if 1 (;@1;)
        i32.const 1
        local.set 10
        local.get 9
        f64.load offset=8
        local.set 4
        local.get 2
        i32.const 1
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            local.get 2
            local.get 10
            i32.eq
            br_if 2 (;@2;)
            local.get 0
            local.get 9
            local.get 3
            local.get 10
            i32.const 3
            i32.shl
            i32.add
            i64.load
            call $fn_72
            br_if 3 (;@1;)
            local.get 10
            i32.const 1
            i32.add
            local.set 10
            local.get 9
            f64.load
            local.set 5
            global.get 0
            i32.const 32
            i32.sub
            local.tee 8
            global.set 0
            block  ;; label = @5
              local.get 4
              f64.abs
              local.tee 7
              local.get 5
              f64.abs
              local.tee 6
              local.get 7
              i64.reinterpret_f64
              local.get 6
              i64.reinterpret_f64
              i64.lt_u
              local.tee 11
              select
              local.tee 4
              i64.reinterpret_f64
              local.tee 12
              i64.const 52
              i64.shr_u
              local.tee 13
              i64.const 2047
              i64.eq
              br_if 0 (;@5;)
              local.get 6
              local.get 7
              local.get 11
              select
              local.set 5
              block  ;; label = @6
                local.get 12
                i64.eqz
                br_if 0 (;@6;)
                local.get 5
                i64.reinterpret_f64
                local.tee 14
                i64.const 52
                i64.shr_u
                local.tee 15
                i64.const 2047
                i64.eq
                br_if 0 (;@6;)
                local.get 15
                i32.wrap_i64
                local.get 13
                i32.wrap_i64
                i32.sub
                i32.const 65
                i32.ge_s
                if  ;; label = @7
                  local.get 7
                  local.get 6
                  f64.add
                  local.set 4
                  br 2 (;@5;)
                end
                block (result f64)  ;; label = @7
                  local.get 14
                  i64.const 6908521828386340864
                  i64.ge_u
                  if  ;; label = @8
                    local.get 4
                    f64.const 0x1p-700 (;=1.90109e-211;)
                    f64.mul
                    local.set 4
                    local.get 5
                    f64.const 0x1p-700 (;=1.90109e-211;)
                    f64.mul
                    local.set 5
                    f64.const 0x1p+700 (;=5.26014e+210;)
                    br 1 (;@7;)
                  end
                  f64.const 0x1p+0 (;=1;)
                  local.get 12
                  i64.const 2580562586483294207
                  i64.gt_u
                  br_if 0 (;@7;)
                  drop
                  local.get 4
                  f64.const 0x1p+700 (;=5.26014e+210;)
                  f64.mul
                  local.set 4
                  local.get 5
                  f64.const 0x1p+700 (;=5.26014e+210;)
                  f64.mul
                  local.set 5
                  f64.const 0x1p-700 (;=1.90109e-211;)
                end
                local.get 8
                i32.const 24
                i32.add
                local.get 8
                i32.const 16
                i32.add
                local.get 5
                call $fn_791
                local.get 8
                i32.const 8
                i32.add
                local.get 8
                local.get 4
                call $fn_791
                local.get 8
                f64.load
                local.get 8
                f64.load offset=16
                f64.add
                local.get 8
                f64.load offset=8
                f64.add
                local.get 8
                f64.load offset=24
                f64.add
                f64.sqrt
                f64.mul
                local.set 4
                br 1 (;@5;)
              end
              local.get 5
              local.set 4
            end
            local.get 8
            i32.const 32
            i32.add
            global.set 0
            br 0 (;@4;)
          end
          unreachable
        end
        local.get 4
        f64.abs
        local.set 4
      end
      block  ;; label = @2
        local.get 4
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        f64.le
        local.get 4
        f64.const -0x1p+31 (;=-2.14748e+09;)
        f64.ge
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 4
          i64.reinterpret_f64
          local.set 1
          br 1 (;@2;)
        end
        local.get 4
        i64.reinterpret_f64
        local.tee 1
        local.get 4
        i32.trunc_sat_f64_s
        local.tee 0
        f64.convert_i32_s
        i64.reinterpret_f64
        i64.ne
        br_if 0 (;@2;)
        local.get 0
        i64.extend_i32_u
        local.set 1
        br 1 (;@1;)
      end
      i64.const -42949672960
      local.get 1
      i64.const 9221120279990763520
      i64.sub
      local.get 4
      i64.reinterpret_f64
      i64.const 9223372036854775807
      i64.and
      i64.const 9218868437227405312
      i64.gt_u
      select
      local.set 1
    end
    local.get 9
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1299
  ;; Initial table slot: 368
  (func $fn_1299 (type 12) (param f64) (result f64)
    local.get 0
    local.get 0
    f64.const -0x1p+0 (;=-1;)
    f64.const 0x1p+0 (;=1;)
    local.get 0
    f64.const 0x0p+0 (;=0;)
    f64.lt
    select
    local.get 0
    i64.reinterpret_f64
    i64.const 9223372036854775807
    i64.and
    i64.const 9218868437227405312
    i64.gt_u
    select
    local.get 0
    f64.const 0x0p+0 (;=0;)
    f64.eq
    select)
