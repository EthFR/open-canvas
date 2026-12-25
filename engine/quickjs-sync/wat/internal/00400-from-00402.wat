  ;; Function 402
  ;; Direct call path from QTS_NewContext
  ;; Direct callers in the API: QTS_NewContext
  (func $via_QTS_NewContext_402 (type 85) (param i32 i32 i32 i32 i32 i32 i64 i32) (result i64)
    (local i64)
    i64.const 25769803776
    local.set 8
    block (result i64)  ;; label = @1
      local.get 7
      if  ;; label = @2
        local.get 0
        local.get 6
        i32.const 12
        local.get 7
        call $via_QTS_NewContext_242
        br 1 (;@1;)
      end
      local.get 0
      local.get 6
      i32.const 12
      call $fn_105
    end
    local.tee 6
    i64.const 25769803776
    i64.ne
    if (result i64)  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.const 1
      i32.add
      i32.store
      local.get 6
      i32.wrap_i64
      local.tee 7
      local.get 5
      i32.store16 offset=42
      local.get 7
      local.get 4
      i32.store8 offset=41
      local.get 7
      local.get 3
      i32.store8 offset=40
      local.get 7
      local.get 1
      i32.store offset=36
      local.get 7
      local.get 0
      i32.store offset=32
      local.get 7
      local.get 7
      i32.load16_u offset=4
      i32.const 61439
      i32.and
      i32.const 4096
      i32.const 0
      local.get 4
      i32.const 2
      i32.sub
      i32.const 4
      i32.lt_u
      select
      i32.or
      i32.store16 offset=4
      local.get 0
      local.get 2
      i32.const 24671
      local.get 2
      select
      call $fn_139
      local.tee 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 6
        call $fn_19
        i64.const 25769803776
        return
      end
      local.get 0
      local.get 6
      local.get 1
      local.get 3
      call $fn_420
      local.get 0
      local.get 1
      call $fn_25
      local.get 6
    else
      i64.const 25769803776
    end)
  ;; Function 403
  ;; Direct call path from QTS_NewContext
  (func $via_QTS_NewContext_403 (type 58) (param i32 i32 i32 i32 i32 i32) (result i64)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 0
    i64.load offset=64
    i32.const 0
    call $via_QTS_NewContext_402)
  ;; Function 404
  (func $fn_404 (type 19) (param i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 4
    global.set 0
    i32.const 23564
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.const 1
            i32.add
            br_table 3 (;@1;) 2 (;@2;) 2 (;@2;) 0 (;@4;) 1 (;@3;) 2 (;@2;)
          end
          i32.const 23501
          local.set 5
          br 1 (;@2;)
        end
        i32.const 7032
        local.set 5
      end
      local.get 0
      i32.load offset=16
      local.get 4
      i32.const 80
      i32.add
      local.get 3
      call $fn_133
      local.set 1
      local.get 4
      local.get 0
      i32.load offset=16
      local.get 4
      i32.const 16
      i32.add
      local.get 2
      i32.load offset=16
      call $fn_133
      i32.store offset=4
      local.get 4
      local.get 1
      i32.store
      local.get 0
      local.get 5
      local.get 4
      call $fn_149
    end
    local.get 4
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 405
  (func $fn_405 (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 0
    i32.store offset=12
    local.get 5
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    i32.const 4
    i32.add
    call $fn_694
    local.get 5
    i32.load offset=12
    local.tee 1
    i32.const 0
    local.get 1
    i32.const 0
    i32.gt_s
    select
    local.set 3
    local.get 5
    i32.load offset=4
    local.set 1
    loop  ;; label = @1
      local.get 3
      local.get 6
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 6
        i32.const 3
        i32.shl
        i32.add
        i32.load offset=4
        call $fn_25
        local.get 6
        i32.const 1
        i32.add
        local.set 6
        br 1 (;@1;)
      end
    end
    local.get 0
    i32.load offset=16
    local.tee 0
    i32.const 16
    i32.add
    local.get 1
    local.get 0
    i32.load offset=4
    call_indirect (type 0)
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 406
  (func $fn_406 (type 0) (param i32 i32)
    local.get 0
    local.get 0
    i32.load offset=16
    i32.load offset=68
    local.get 1
    i32.const 24
    i32.mul
    i32.add
    i32.load offset=4
    i32.const 17662
    call $fn_148)
  ;; Function 407
  (func $fn_407 (type 6) (param i32 i32 i32)
    (local i32 i32 i32)
    local.get 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.set 5
    i32.const 1
    local.set 2
    loop  ;; label = @1
      local.get 3
      local.get 5
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        local.tee 4
        i32.add
        local.get 2
        local.get 1
        local.get 4
        i32.add
        i32.load
        i32.const -1
        i32.xor
        i32.add
        local.tee 4
        i32.store
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 2
        local.get 4
        i32.gt_u
        local.set 2
        br 1 (;@1;)
      end
    end)
  ;; Function 408
  (func $fn_408 (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i64 i64 i32)
    local.get 3
    i64.extend_i32_u
    local.set 5
    i32.const 0
    local.set 3
    loop  ;; label = @1
      local.get 2
      local.get 3
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        local.tee 7
        i32.add
        local.get 4
        i64.extend_i32_u
        local.get 1
        local.get 7
        i32.add
        i64.load32_u
        local.get 5
        i64.mul
        i64.add
        local.tee 6
        i64.store32
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 6
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.set 4
        br 1 (;@1;)
      end
    end
    local.get 4)
  ;; Function 409
  (func $fn_409 (type 1) (param i32 i32 i32) (result i32)
    (local i32)
    loop  ;; label = @1
      local.get 1
      i32.load8_u
      local.tee 3
      if  ;; label = @2
        local.get 3
        local.get 0
        i32.load8_u
        i32.ne
        if  ;; label = @3
          i32.const 0
          return
        else
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          br 2 (;@1;)
        end
        unreachable
      end
    end
    local.get 2
    local.get 0
    i32.store
    i32.const 1)
  ;; Function 410
  (func $fn_410 (type 11) (param i32 i64) (result i32)
    (local i64 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i64.const 32
        i64.shr_u
        local.tee 2
        i64.const 4294967287
        i64.ne
        if  ;; label = @3
          local.get 2
          i32.wrap_i64
          local.tee 3
          i32.const 7
          i32.eq
          br_if 2 (;@1;)
          local.get 3
          br_if 1 (;@2;)
          local.get 0
          local.get 1
          i64.store32 offset=8
          local.get 0
          i64.const 4294967296
          i64.store align=4
          local.get 0
          return
        end
        local.get 1
        i32.wrap_i64
        return
      end
      call $fn_46
      unreachable
    end
    local.get 0
    local.get 1
    i64.store32 offset=8
    local.get 0
    i64.const 4294967296
    i64.store align=4
    local.get 0)
  ;; Function 411
  (func $fn_411 (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32)
    local.get 2
    i32.load offset=4
    local.set 5
    local.get 0
    i32.load offset=4
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 5
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.add
        i32.const 16
        i32.add
        local.get 2
        local.get 3
        i32.add
        i32.const 16
        i32.add
        local.get 4
        call $fn_125
        return
      end
      i32.const 0
      local.get 2
      local.get 3
      i32.const 1
      i32.shl
      i32.add
      i32.const 16
      i32.add
      local.get 0
      local.get 1
      i32.add
      i32.const 16
      i32.add
      local.get 4
      call $fn_708
      i32.sub
      return
    end
    local.get 2
    i32.const 16
    i32.add
    local.set 2
    local.get 0
    local.get 1
    i32.const 1
    i32.shl
    i32.add
    i32.const 16
    i32.add
    local.set 1
    local.get 5
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 1
      local.get 2
      local.get 3
      i32.add
      local.get 4
      call $fn_708
      return
    end
    local.get 4
    i32.const 0
    local.get 4
    i32.const 0
    i32.gt_s
    select
    local.set 4
    local.get 2
    local.get 3
    i32.const 1
    i32.shl
    i32.add
    local.set 3
    i32.const 0
    local.set 0
    loop  ;; label = @1
      local.get 0
      local.get 4
      i32.eq
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 0
      i32.const 1
      i32.shl
      local.set 2
      local.get 0
      i32.const 1
      i32.add
      local.set 0
      local.get 1
      local.get 2
      i32.add
      i32.load16_u
      local.get 2
      local.get 3
      i32.add
      i32.load16_u
      i32.sub
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
    end
    local.get 2)
  ;; Function 412
  (func $fn_412 (type 7) (param i32 i64) (result i64)
    local.get 1
    i64.const 2147483648
    i64.add
    i64.const 4294967295
    i64.le_u
    if  ;; label = @1
      local.get 1
      i64.const 4294967295
      i64.and
      i64.const 30064771072
      i64.or
      return
    end
    local.get 0
    local.get 1
    call $fn_699
    local.tee 0
    i64.extend_i32_u
    i64.const -38654705664
    i64.or
    i64.const 25769803776
    local.get 0
    select)
  ;; Function 413
  (func $fn_413 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    i32.const -1
    local.set 2
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 0
      call $fn_216
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=40
      local.tee 4
      local.get 1
      i32.load offset=20
      local.tee 3
      i32.load offset=32
      i32.add
      local.tee 5
      local.get 3
      i32.load offset=28
      i32.gt_u
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 20
        i32.add
        local.get 1
        local.get 5
        call $fn_711
        br_if 1 (;@1;)
      end
      local.get 1
      i32.load offset=36
      local.set 3
      i32.const 0
      local.set 2
      block  ;; label = @2
        local.get 1
        i32.load16_u offset=6
        i32.const 9
        i32.eq
        if  ;; label = @3
          loop  ;; label = @4
            local.get 2
            local.get 4
            i32.eq
            br_if 2 (;@2;)
            local.get 0
            local.get 1
            local.get 2
            i32.const -2147483648
            i32.or
            i32.const 39
            call $fn_126
            local.get 3
            i32.load
            i32.store
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            local.get 3
            i32.const 4
            i32.add
            local.set 3
            br 0 (;@4;)
          end
          unreachable
        end
        loop  ;; label = @3
          local.get 2
          local.get 4
          i32.eq
          br_if 1 (;@2;)
          local.get 0
          local.get 1
          local.get 2
          i32.const -2147483648
          i32.or
          i32.const 7
          call $fn_126
          local.get 3
          i64.load
          i64.store
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 3
          i32.const 8
          i32.add
          local.set 3
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 0
      i32.load offset=16
      local.tee 0
      i32.const 16
      i32.add
      local.get 1
      i32.load offset=36
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
      i32.const 0
      local.set 2
      local.get 1
      i32.const 0
      i32.store offset=40
      local.get 1
      i64.const 0
      i64.store offset=32
      local.get 1
      local.get 1
      i32.load16_u offset=4
      i32.const 63359
      i32.and
      i32.store16 offset=4
    end
    local.get 2)
  ;; Function 414
  (func $fn_414 (type 8) (param i32 i32 i32 i32) (result i32)
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 3
      local.get 2
      i32.load
      i32.load
      i32.const 26
      i32.shr_u
      i32.eq
      br_if 0 (;@1;)
      drop
      i32.const -1
      local.get 0
      local.get 1
      local.get 2
      call $fn_216
      br_if 0 (;@1;)
      drop
      local.get 2
      i32.load
      local.tee 0
      local.get 0
      i32.load
      i32.const 67108863
      i32.and
      local.get 3
      i32.const 26
      i32.shl
      i32.or
      i32.store
      i32.const 0
    end)
  ;; Function 415
  (func $fn_415 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 1
        i32.const 257
        i32.and
        i32.const 257
        i32.eq
        local.get 1
        i32.const 1024
        i32.and
        i32.const 0
        local.get 0
        local.get 1
        i32.xor
        i32.const 4
        i32.and
        select
        i32.or
        br_if 1 (;@1;)
        local.get 1
        i32.const 14848
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 6144
        i32.and
        i32.eqz
        local.get 0
        i32.const 48
        i32.and
        local.tee 3
        i32.const 16
        i32.eq
        i32.eq
        br_if 1 (;@1;)
        local.get 0
        i32.const 2
        i32.and
        local.get 3
        i32.const 16
        i32.eq
        i32.or
        br_if 0 (;@2;)
        local.get 1
        i32.const 514
        i32.and
        i32.const 514
        i32.eq
        br_if 1 (;@1;)
      end
      i32.const 1
      local.set 2
    end
    local.get 2)
  ;; Function 416
  (func $fn_416 (type 23) (param i32 i64 i64 i32 i32 i32) (result i64)
    (local i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i64.const -4294967296
        i64.lt_u
        br_if 0 (;@2;)
        local.get 2
        i32.wrap_i64
        local.tee 7
        i32.load16_u offset=6
        i32.const 12
        i32.ne
        br_if 0 (;@2;)
        local.get 7
        i32.load8_u offset=41
        i32.const 12
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        local.get 3
        local.get 3
        if (result i32)  ;; label = @3
          local.get 4
        else
          local.get 6
          i64.const 12884901888
          i64.store offset=8
          local.get 6
          i32.const 8
          i32.add
        end
        local.get 5
        local.get 7
        i32.load16_s offset=42
        local.get 7
        i32.load offset=36
        call_indirect (type 15)
        local.set 8
        br 1 (;@1;)
      end
      i64.const 25769803776
      local.set 8
      block  ;; label = @2
        local.get 0
        local.get 2
        local.get 1
        local.get 3
        local.get 4
        call $fn_28
        local.tee 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.ne
        if  ;; label = @3
          local.get 1
          i64.const -4294967297
          i64.gt_u
          br_if 1 (;@2;)
          local.get 0
          local.get 1
          call $fn_19
          local.get 0
          i32.const 6700
          i32.const 0
          call $fn_22
        end
        local.get 5
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 5
      i32.const 2
      i32.store
      local.get 1
      local.set 8
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 8)
  ;; Function 417
  (func $fn_417 (type 1) (param i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i32.const 16384
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 32768
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=16
        i32.load offset=148
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load8_u offset=36
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.const 3777
      call $fn_148
      i32.const -1
      local.set 3
    end
    local.get 3)
  ;; Function 418
  (func $fn_418 (type 0) (param i32 i32)
    (local i32)
    local.get 1
    local.get 0
    i32.load offset=244
    local.get 1
    i32.load offset=20
    i32.const 32
    local.get 0
    i32.load offset=232
    i32.sub
    i32.shr_u
    i32.const 2
    i32.shl
    i32.add
    local.tee 2
    i32.load
    i32.store offset=40
    local.get 2
    local.get 1
    i32.store
    local.get 0
    local.get 0
    i32.load offset=240
    i32.const 1
    i32.add
    i32.store offset=240)
  ;; Function 419
  (func $fn_419 (type 86) (param i32 i64 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 1
    i64.const -4294967296
    i64.lt_u
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 1
    i32.wrap_i64
    local.tee 7
    i32.load offset=20
    local.tee 6
    i32.const 40
    i32.add
    local.set 8
    local.get 6
    local.get 6
    i32.load offset=24
    local.get 2
    i32.and
    i32.const -1
    i32.xor
    i32.const 2
    i32.shl
    i32.add
    i32.load
    local.set 6
    block  ;; label = @1
      loop  ;; label = @2
        local.get 6
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        local.get 8
        local.get 6
        i32.const 3
        i32.shl
        i32.add
        local.tee 6
        i32.load offset=4
        i32.ne
        if  ;; label = @3
          local.get 6
          i32.load
          i32.const 67108863
          i32.and
          local.set 6
          br 1 (;@2;)
        end
      end
      call $fn_46
      unreachable
    end
    local.get 0
    local.get 7
    local.get 2
    local.get 5
    i32.const 7
    i32.and
    i32.const 48
    i32.or
    call $fn_126
    local.tee 2
    i32.eqz
    if  ;; label = @1
      i32.const -1
      return
    end
    local.get 0
    local.get 0
    i32.load
    i32.const 1
    i32.add
    i32.store
    local.get 2
    local.get 4
    i32.store offset=4
    local.get 2
    local.get 0
    local.get 3
    i32.or
    i32.store
    i32.const 1)
  ;; Function 420
  (func $fn_420 (type 48) (param i32 i64 i32 i32)
    local.get 0
    local.get 1
    i32.const 50
    local.get 3
    i64.extend_i32_u
    i32.const 1
    call $fn_30
    drop
    local.get 0
    local.get 1
    i32.const 58
    local.get 0
    local.get 2
    call $fn_51
    i32.const 1
    call $fn_30
    drop)
  ;; Function 421
  (func $fn_421 (type 1) (param i32 i32 i32) (result i32)
    (local i64 i64 i64 i32 i32 i32 i32 i32 i32 f64 f64)
    local.get 1
    i32.const 8
    i32.sub
    local.tee 11
    i64.load
    local.set 3
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 16
      i32.sub
      local.tee 10
      i64.load
      i32.const 1
      call $fn_181
      local.tee 4
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        local.get 3
        i32.const 1
        call $fn_181
        local.tee 3
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        local.get 10
        block (result i32)  ;; label = @3
          i32.const 8
          local.get 4
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.tee 1
          local.get 1
          i32.const 8
          i32.sub
          i32.const -17
          i32.lt_u
          select
          local.tee 7
          i32.const 5
          i32.add
          local.tee 1
          i32.const -2
          i32.lt_u
          i32.const 8
          local.get 3
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.tee 8
          local.get 8
          i32.const 8
          i32.sub
          i32.const -17
          i32.lt_u
          select
          local.tee 6
          i32.const 5
          i32.add
          local.tee 9
          i32.const -2
          i32.lt_u
          i32.or
          i32.eqz
          if  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 7
              i32.const -7
              i32.ne
              local.get 6
              i32.const -7
              i32.ne
              i32.or
              i32.eqz
              if  ;; label = @6
                local.get 4
                i32.wrap_i64
                local.get 3
                i32.wrap_i64
                call $fn_516
                br 1 (;@5;)
              end
              local.get 4
              local.get 3
              i32.const 0
              call $fn_714
            end
            local.set 1
            local.get 0
            local.get 4
            call $fn_19
            local.get 0
            local.get 3
            call $fn_19
            block (result i32)  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.const 161
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 2 (;@7;) 3 (;@6;)
                    end
                    local.get 1
                    i32.const 31
                    i32.shr_u
                    br 3 (;@5;)
                  end
                  local.get 1
                  i32.const 0
                  i32.le_s
                  br 2 (;@5;)
                end
                local.get 1
                i32.const 0
                i32.gt_s
                br 1 (;@5;)
              end
              local.get 1
              i32.const -1
              i32.xor
              i32.const 31
              i32.shr_u
            end
            br 1 (;@3;)
          end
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
                              local.get 7
                              br_table 0 (;@13;) 0 (;@13;) 0 (;@13;) 3 (;@10;) 3 (;@10;) 3 (;@10;) 3 (;@10;) 2 (;@11;) 0 (;@13;) 1 (;@12;)
                            end
                            local.get 6
                            i32.const 8
                            i32.le_u
                            i32.const 0
                            i32.const 1
                            local.get 6
                            i32.shl
                            i32.const 263
                            i32.and
                            select
                            br_if 8 (;@4;)
                            local.get 7
                            i32.const 7
                            i32.ne
                            local.get 9
                            i32.const -2
                            i32.lt_u
                            i32.or
                            br_if 2 (;@10;)
                            br 5 (;@7;)
                          end
                          local.get 7
                          i32.const -9
                          i32.ne
                          br_if 1 (;@10;)
                        end
                        local.get 9
                        i32.const -3
                        i32.gt_u
                        br_if 1 (;@9;)
                      end
                      local.get 6
                      i32.const 7
                      i32.ne
                      local.get 6
                      i32.const -9
                      i32.ne
                      i32.and
                      i32.eqz
                      local.get 1
                      i32.const -2
                      i32.ge_u
                      i32.and
                      br_if 1 (;@8;)
                      local.get 0
                      local.get 4
                      call $fn_110
                      local.tee 4
                      i64.const -4294967296
                      i64.and
                      i64.const 25769803776
                      i64.eq
                      br_if 8 (;@1;)
                      local.get 0
                      local.get 3
                      call $fn_110
                      local.tee 3
                      i64.const -4294967296
                      i64.and
                      i64.const 25769803776
                      i64.eq
                      br_if 7 (;@2;)
                      local.get 3
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      local.set 8
                      br 4 (;@5;)
                    end
                    local.get 1
                    i32.const -2
                    i32.lt_u
                    br_if 1 (;@7;)
                  end
                  local.get 0
                  local.get 4
                  call $fn_329
                  local.tee 4
                  i64.const 32
                  i64.shr_u
                  local.tee 5
                  i64.const 7
                  i64.ne
                  local.get 5
                  i32.wrap_i64
                  i32.const -9
                  i32.ne
                  i32.and
                  br_if 1 (;@6;)
                  local.get 9
                  i32.const -2
                  i32.lt_u
                  br_if 2 (;@5;)
                end
                local.get 0
                local.get 3
                call $fn_329
                local.tee 3
                i64.const 32
                i64.shr_u
                local.tee 5
                i32.wrap_i64
                local.tee 8
                i32.const 7
                i32.eq
                local.get 5
                i64.const 4294967287
                i64.eq
                i32.or
                br_if 1 (;@5;)
              end
              local.get 0
              local.get 4
              call $fn_19
              local.get 0
              local.get 3
              call $fn_19
              i32.const 0
              br 2 (;@3;)
            end
            block  ;; label = @5
              i32.const 8
              local.get 4
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              local.tee 1
              local.get 1
              i32.const 8
              i32.sub
              i32.const -17
              i32.lt_u
              select
              local.tee 7
              i32.const -9
              i32.eq
              local.get 7
              i32.const 7
              i32.eq
              i32.or
              br_if 0 (;@5;)
              i32.const 8
              local.get 8
              local.get 8
              i32.const 8
              i32.sub
              i32.const -17
              i32.lt_u
              select
              local.tee 6
              i32.const -9
              i32.eq
              br_if 0 (;@5;)
              local.get 6
              i32.const 7
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 0
            local.get 2
            local.get 4
            local.get 3
            call $fn_713
            br 1 (;@3;)
          end
          local.get 3
          i64.const 9221120279990763520
          i64.add
          f64.reinterpret_i64
          local.get 3
          i32.wrap_i64
          f64.convert_i32_s
          local.get 6
          i32.const 8
          i32.eq
          select
          local.set 12
          local.get 4
          i64.const 9221120279990763520
          i64.add
          f64.reinterpret_i64
          local.get 4
          i32.wrap_i64
          f64.convert_i32_s
          local.get 7
          i32.const 8
          i32.eq
          select
          local.set 13
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.const 161
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;) 3 (;@4;)
                end
                local.get 12
                local.get 13
                f64.gt
                br 3 (;@3;)
              end
              local.get 12
              local.get 13
              f64.ge
              br 2 (;@3;)
            end
            local.get 12
            local.get 13
            f64.lt
            br 1 (;@3;)
          end
          local.get 12
          local.get 13
          f64.le
        end
        i64.extend_i32_u
        i64.const 4294967296
        i64.or
        i64.store
        i32.const 0
        return
      end
      local.get 4
      local.set 3
    end
    local.get 0
    local.get 3
    call $fn_19
    local.get 10
    i64.const 12884901888
    i64.store
    local.get 11
    i64.const 12884901888
    i64.store
    i32.const -1)
  ;; Function 422
  (func $fn_422 (type 59) (param i64 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.wrap_i64
      local.tee 4
      i32.load16_u offset=6
      i32.const 12
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=36
      local.get 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      local.get 4
      i32.load16_s offset=42
      i32.eq
      local.set 3
    end
    local.get 3)
  ;; Function 423
  (func $fn_423 (type 6) (param i32 i32 i32)
    (local i32)
    loop  ;; label = @1
      local.get 2
      local.get 3
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        i64.load
        call $fn_19
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        br 1 (;@1;)
      end
    end
    local.get 0
    i32.load offset=16
    local.tee 0
    i32.const 16
    i32.add
    local.get 1
    local.get 0
    i32.load offset=4
    call_indirect (type 0))
  ;; Function 424
  (func $fn_424 (type 27) (param i32 i64 i64 i32 i32) (result i64)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 2
      i64.const 32
      i64.shr_u
      i64.const 4294967291
      i64.sub
      i64.const -3
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const -38654705664
        i64.lt_u
        br_if 1 (;@1;)
        local.get 2
        i32.wrap_i64
        local.tee 0
        local.get 0
        i32.load
        i32.const 1
        i32.add
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      local.get 5
      i32.const 12
      i32.add
      local.get 2
      call $fn_225
      local.tee 6
      i32.eqz
      if  ;; label = @2
        i64.const 25769803776
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 6
      local.get 5
      i32.load offset=12
      i32.const 21339
      local.get 3
      local.get 4
      call $fn_729
      local.set 2
      local.get 0
      local.get 6
      call $fn_81
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 425
  ;; Initial table slot: 289
  (func $fn_425 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i64 i64 i64 i32)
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
      call $fn_79
      br_if 0 (;@1;)
      local.get 3
      i64.load
      local.set 6
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i64.load offset=8
          local.tee 7
          i64.const 32
          i64.shr_u
          local.tee 8
          i64.const 3
          i64.ne
          if  ;; label = @4
            local.get 4
            i32.const 2
            i32.eq
            br_if 2 (;@2;)
            local.get 8
            i64.const 2
            i64.eq
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 4
          i32.const 2
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 1
        local.get 6
        i32.const 0
        i32.const 0
        call $fn_28
        local.set 5
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.const 12
      i32.add
      local.get 7
      call $fn_535
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=12
      local.set 9
      block (result i64)  ;; label = @2
        local.get 4
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 6
          local.get 9
          local.get 3
          call $fn_338
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        local.get 6
        local.get 9
        local.get 3
        call $fn_28
      end
      local.set 5
      local.get 0
      local.get 3
      local.get 9
      call $fn_423
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 426
  (func $fn_426 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 1
    i32.load offset=8
    i32.load offset=32
    local.tee 5
    i32.load offset=32
    local.set 4
    block (result i32)  ;; label = @1
      local.get 3
      if  ;; label = @2
        local.get 4
        local.get 2
        i32.const 12
        i32.mul
        i32.add
        local.set 3
        i32.const 16
        br 1 (;@1;)
      end
      local.get 4
      local.get 2
      i32.const 12
      i32.mul
      i32.add
      local.get 5
      i32.load16_u offset=40
      i32.const 12
      i32.mul
      i32.add
      local.set 3
      i32.const 20
    end
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load8_u offset=8
        i32.const 4
        i32.and
        if  ;; label = @3
          local.get 3
          i32.load16_u offset=10
          local.tee 3
          local.get 5
          i32.load16_u offset=48
          i32.ge_u
          br_if 1 (;@2;)
          local.get 1
          local.get 4
          i32.add
          i32.load
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          local.set 5
          local.get 1
          i32.load offset=24
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 2
          if  ;; label = @4
            local.get 2
            i32.load offset=16
            local.get 5
            i32.ne
            br_if 3 (;@1;)
            local.get 2
            local.get 2
            i32.load
            i32.const 1
            i32.add
            i32.store
            local.get 2
            return
          end
          local.get 0
          i32.const 32
          call $fn_39
          local.tee 2
          i32.eqz
          if  ;; label = @4
            i32.const 0
            return
          end
          local.get 2
          i32.const 1
          i32.store
          local.get 0
          i32.load offset=16
          local.set 0
          local.get 2
          local.get 2
          i32.load8_u offset=4
          i32.const 224
          i32.and
          i32.const 3
          i32.or
          i32.store8 offset=4
          local.get 0
          i32.load offset=80
          local.tee 4
          local.get 2
          i32.const 8
          i32.add
          local.tee 6
          i32.store offset=4
          local.get 2
          local.get 0
          i32.const 80
          i32.add
          i32.store offset=12
          local.get 2
          local.get 4
          i32.store offset=8
          local.get 0
          local.get 6
          i32.store offset=80
          local.get 2
          local.get 1
          i32.store offset=28
          local.get 2
          local.get 3
          i32.store16 offset=24
          local.get 2
          i32.const 0
          i32.store8 offset=7
          local.get 2
          i32.const 0
          i32.store16 offset=5 align=1
          local.get 1
          i32.load offset=24
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.get 2
          i32.store
          local.get 1
          i32.load8_u offset=36
          i32.const 4
          i32.and
          if  ;; label = @4
            local.get 1
            i32.const 56
            i32.sub
            local.tee 0
            local.get 0
            i32.load
            i32.const 1
            i32.add
            i32.store
          end
          local.get 2
          local.get 5
          i32.store offset=16
          local.get 2
          return
        end
        i32.const 17924
        i32.const 18527
        i32.const 16632
        i32.const 13691
        call $host_b
        unreachable
      end
      i32.const 5576
      i32.const 18527
      i32.const 16634
      i32.const 13691
      call $host_b
      unreachable
    end
    i32.const 14183
    i32.const 18527
    i32.const 16638
    i32.const 13691
    call $host_b
    unreachable)
  ;; Function 427
  (func $fn_427 (type 3) (param i32 i32) (result i32)
    (local i32 i64 i64)
    local.get 0
    local.get 1
    call $fn_721
    local.tee 3
    i64.const -4294967296
    i64.and
    local.tee 4
    i64.const 12884901888
    i64.ne
    if (result i32)  ;; label = @1
      local.get 4
      i64.const 25769803776
      i64.ne
      if  ;; label = @2
        local.get 0
        local.get 3
        call $fn_19
        i32.const 1
        return
      end
      i32.const -1
    else
      i32.const 0
    end)
  ;; Function 428
  (func $fn_428 (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 2
    i32.const 39406
    i32.add
    i32.load8_u
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        local.get 2
        i32.const 1
        i32.sub
        i32.and
        br_if 0 (;@2;)
        local.get 2
        i32.clz
        local.tee 5
        i32.const 31
        i32.eq
        br_if 0 (;@2;)
        i32.const 31
        local.get 5
        i32.sub
        local.tee 6
        local.get 7
        i32.mul
        local.set 8
        local.get 3
        local.set 5
        loop  ;; label = @3
          local.get 0
          local.get 5
          local.get 5
          local.get 7
          local.get 5
          local.get 7
          i32.lt_s
          select
          local.tee 2
          i32.sub
          local.tee 5
          i32.add
          local.get 1
          i64.load32_u offset=4
          local.get 6
          local.get 2
          call $fn_575
          local.get 5
          i32.eqz
          br_if 2 (;@1;)
          local.get 1
          local.get 8
          i32.const 2
          call $fn_344
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 2
      i32.const 2
      i32.shl
      i32.const 39448
      i32.add
      local.set 11
      local.get 2
      i32.const 10
      i32.ne
      local.set 12
      local.get 3
      local.set 9
      loop  ;; label = @2
        local.get 9
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load
        local.set 6
        local.get 11
        i32.load
        local.tee 10
        i64.extend_i32_u
        local.set 13
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 6
          i32.const 1
          i32.sub
          local.tee 8
          i32.const 0
          i32.lt_s
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 6
            i32.const 2
            i32.shl
            i32.add
            local.tee 6
            local.get 6
            i32.load
            local.tee 6
            i64.extend_i32_u
            local.get 5
            i64.extend_i32_u
            i64.const 32
            i64.shl
            i64.or
            local.get 13
            i64.div_u
            i32.wrap_i64
            local.tee 5
            i32.store
            local.get 6
            local.get 5
            local.get 10
            i32.mul
            i32.sub
            local.set 5
            local.get 8
            local.set 6
            br 1 (;@3;)
          end
        end
        local.get 1
        call $fn_359
        local.get 0
        local.get 9
        local.get 9
        local.get 7
        local.get 7
        local.get 9
        i32.gt_s
        select
        local.tee 6
        i32.sub
        local.tee 9
        i32.add
        local.set 10
        local.get 12
        i32.eqz
        if  ;; label = @3
          local.get 10
          local.get 5
          local.get 6
          call $fn_576
          br 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 6
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 10
          local.get 6
          i32.const 1
          i32.sub
          local.tee 6
          i32.add
          i32.const 48
          i32.const 87
          local.get 5
          local.get 5
          local.get 2
          i32.div_u
          local.tee 5
          local.get 2
          i32.mul
          i32.sub
          local.tee 8
          i32.const 10
          i32.lt_s
          select
          local.get 8
          i32.add
          i32.store8
          br 0 (;@3;)
        end
        unreachable
      end
      unreachable
    end
    local.get 3
    local.get 4
    i32.ne
    if (result i32)  ;; label = @1
      local.get 0
      local.get 4
      i32.add
      local.set 1
      local.get 3
      local.get 4
      i32.sub
      local.tee 0
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.add
        local.get 1
        local.get 0
        memory.copy
      end
      local.get 1
      i32.const 46
      i32.store8
      local.get 3
      i32.const 1
      i32.add
    else
      local.get 4
    end)
  ;; Function 429
  (func $fn_429 (type 13) (param i32 i32) (result i64)
    (local i64 i64 i32)
    i64.const 1
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          br_table 2 (;@1;) 1 (;@2;) 0 (;@3;)
        end
        local.get 0
        i32.const 5
        i32.ne
        local.get 0
        i32.const 10
        i32.ne
        i32.and
        local.get 1
        i32.const 17
        i32.gt_u
        i32.or
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 2
          i32.shl
          i32.const 39900
          i32.add
          i64.load32_u
          local.set 2
          local.get 1
          i32.const 14
          i32.ge_u
          if (result i64)  ;; label = @4
            local.get 1
            i32.const 39958
            i32.add
            i64.load8_u
            i64.const 32
            i64.shl
            local.get 2
            i64.or
          else
            local.get 2
          end
          local.get 1
          i32.const 0
          local.get 0
          i32.const 10
          i32.eq
          select
          i64.extend_i32_u
          i64.shl
          return
        end
        i32.const 30
        local.get 1
        i32.clz
        i32.sub
        local.set 4
        local.get 0
        i64.extend_i32_u
        local.tee 3
        local.set 2
        loop  ;; label = @3
          local.get 4
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 2
          local.get 2
          i64.mul
          local.get 3
          i64.const 1
          local.get 1
          local.get 4
          i32.shr_u
          i32.const 1
          i32.and
          select
          i64.mul
          local.set 2
          local.get 4
          i32.const 1
          i32.sub
          local.set 4
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 0
      i64.extend_i32_u
      local.set 2
    end
    local.get 2)
  ;; Function 430
  (func $fn_430 (type 9) (param i32)
    (local i32)
    local.get 0
    i32.load
    i32.load offset=16
    local.tee 1
    i32.const 16
    i32.add
    local.get 0
    i32.load offset=4
    local.get 1
    i32.load offset=4
    call_indirect (type 0)
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    i32.const -1
    i32.store offset=20)
  ;; Function 431
  (func $fn_431 (type 3) (param i32 i32) (result i32)
    (local i32)
    block (result i32)  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 1
        i32.const 127
        i32.le_u
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.store8
          local.get 0
          i32.const 1
          i32.add
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 1
          i32.const 2047
          i32.le_u
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 6
            i32.shr_u
            i32.const 192
            i32.or
            i32.store8
            local.get 0
            local.set 2
            br 1 (;@3;)
          end
          block (result i32)  ;; label = @4
            local.get 1
            i32.const 65535
            i32.le_u
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 12
              i32.shr_u
              i32.const 224
              i32.or
              i32.store8
              local.get 0
              i32.const 1
              i32.add
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 1
              i32.const 2097151
              i32.le_u
              if  ;; label = @6
                local.get 0
                local.get 1
                i32.const 18
                i32.shr_u
                i32.const 240
                i32.or
                i32.store8
                local.get 0
                local.set 2
                br 1 (;@5;)
              end
              block (result i32)  ;; label = @6
                local.get 1
                i32.const 67108863
                i32.le_u
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  i32.const 24
                  i32.shr_u
                  i32.const 248
                  i32.or
                  i32.store8
                  local.get 0
                  i32.const 1
                  i32.add
                  br 1 (;@6;)
                end
                i32.const 0
                local.get 1
                i32.const 0
                i32.lt_s
                br_if 5 (;@1;)
                drop
                local.get 0
                local.get 1
                i32.const 30
                i32.shr_u
                i32.const 252
                i32.or
                i32.store8
                local.get 0
                local.get 1
                i32.const 24
                i32.shr_u
                i32.const 63
                i32.and
                i32.const 128
                i32.or
                i32.store8 offset=1
                local.get 0
                i32.const 2
                i32.add
              end
              local.tee 2
              local.get 1
              i32.const 18
              i32.shr_u
              i32.const 63
              i32.and
              i32.const 128
              i32.or
              i32.store8
            end
            local.get 2
            local.get 1
            i32.const 12
            i32.shr_u
            i32.const 63
            i32.and
            i32.const 128
            i32.or
            i32.store8 offset=1
            local.get 2
            i32.const 2
            i32.add
          end
          local.tee 2
          local.get 1
          i32.const 6
          i32.shr_u
          i32.const 63
          i32.and
          i32.const 128
          i32.or
          i32.store8
        end
        local.get 2
        local.get 1
        i32.const 63
        i32.and
        i32.const 128
        i32.or
        i32.store8 offset=1
        local.get 2
        i32.const 2
        i32.add
      end
      local.get 0
      i32.sub
    end)
  ;; Function 432
  (func $fn_432 (type 6) (param i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.const 4
              i32.shr_u
              i32.const 1
              i32.sub
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;) 3 (;@2;)
            end
            local.get 1
            i32.load
            local.tee 2
            if  ;; label = @5
              local.get 0
              local.get 2
              i64.extend_i32_u
              i64.const -4294967296
              i64.or
              call $fn_34
            end
            local.get 1
            i32.load offset=4
            local.tee 1
            i32.eqz
            br_if 3 (;@1;)
            local.get 0
            local.get 1
            i64.extend_i32_u
            i64.const -4294967296
            i64.or
            call $fn_34
            return
          end
          local.get 0
          local.get 1
          i32.load
          call $fn_141
          return
        end
        local.get 1
        i32.load
        call $fn_764
        return
      end
      local.get 0
      local.get 1
      i64.load
      call $fn_34
    end)
  ;; Function 433
  (func $fn_433 (type 0) (param i32 i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=8
          local.tee 2
          i32.const -1073741824
          i32.ge_u
          if  ;; label = @4
            local.get 0
            i32.load offset=56
            local.set 4
            local.get 1
            i32.load offset=12
            local.set 3
            br 1 (;@3;)
          end
          local.get 1
          local.get 0
          i32.load offset=56
          local.tee 4
          local.get 0
          i32.load offset=52
          local.get 2
          local.get 0
          i32.load offset=36
          i32.const 1
          i32.sub
          i32.and
          i32.const 2
          i32.shl
          i32.add
          local.tee 5
          i32.load
          local.tee 3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 2
          i32.eq
          if  ;; label = @4
            local.get 5
            local.get 2
            i32.load offset=12
            i32.store
            br 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 2
            local.set 5
            local.get 3
            i32.eqz
            br_if 2 (;@2;)
            local.get 4
            local.get 2
            i32.load offset=12
            local.tee 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 2
            local.get 1
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 2
          i32.load offset=12
          i32.store offset=12
        end
        local.get 4
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.get 0
        i32.load offset=60
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store
        local.get 0
        local.get 3
        i32.store offset=60
        local.get 1
        i32.load offset=8
        local.tee 2
        i32.const -1073741824
        i32.ge_u
        local.get 2
        i32.const 1073741823
        i32.and
        i32.const 1
        i32.sub
        i32.const 1073741822
        i32.lt_u
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 16
          i32.add
          local.get 1
          local.get 0
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 0
        local.get 0
        i32.load offset=40
        local.tee 0
        i32.const 1
        i32.sub
        i32.store offset=40
        local.get 0
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        return
      end
      i32.const 22403
      i32.const 18527
      i32.const 2966
      i32.const 6497
      call $host_b
      unreachable
    end
    i32.const 22197
    i32.const 18527
    i32.const 2992
    i32.const 6497
    call $host_b
    unreachable)
  ;; Function 434
  (func $fn_434 (type 32) (param i64) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.wrap_i64
      local.tee 2
      i32.load16_u offset=6
      call $fn_255
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=32
      local.set 1
    end
    local.get 1)
  ;; Function 435
  ;; Direct callers in the API: QTS_bjson_decode
  (func $fn_435 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 12
        i32.add
        local.get 1
        call $fn_712
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=12
        local.tee 3
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        call $fn_399
        local.get 3
        i32.const -2147483648
        i32.or
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.const 1
      call $fn_326
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
