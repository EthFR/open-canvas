  ;; Function 437
  ;; Direct call path from QTS_RuntimeDumpMemoryUsage
  ;; Direct callers in the API: QTS_RuntimeDumpMemoryUsage
  (func $via_QTS_RuntimeDumpMemoryUsage_437 (type 4) (param i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      if  ;; label = @2
        i32.const 87224
        i32.load
        if  ;; label = @3
          i32.const 87224
          i32.load
          call $via_QTS_RuntimeDumpMemoryUsage_437
          local.set 1
        end
        i32.const 87072
        i32.load
        if  ;; label = @3
          i32.const 87072
          i32.load
          call $via_QTS_RuntimeDumpMemoryUsage_437
          local.get 1
          i32.or
          local.set 1
        end
        i32.const 88836
        i32.load
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 0
          i32.load offset=76
          drop
          local.get 0
          i32.load offset=20
          local.get 0
          i32.load offset=28
          i32.ne
          if  ;; label = @4
            local.get 0
            call $via_QTS_RuntimeDumpMemoryUsage_437
            local.get 1
            i32.or
            local.set 1
          end
          local.get 0
          i32.load offset=56
          local.tee 0
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=76
      i32.const 0
      i32.lt_s
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=20
          local.get 0
          i32.load offset=28
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.const 0
          i32.const 0
          local.get 0
          i32.load offset=36
          call_indirect (type 1)
          drop
          local.get 0
          i32.load offset=20
          br_if 0 (;@3;)
          i32.const -1
          local.set 1
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=4
        local.tee 1
        local.get 0
        i32.load offset=8
        local.tee 3
        i32.ne
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 3
          i32.sub
          i64.extend_i32_s
          i32.const 1
          local.get 0
          i32.load offset=40
          call_indirect (type 17)
          drop
        end
        i32.const 0
        local.set 1
        local.get 0
        i32.const 0
        i32.store offset=28
        local.get 0
        i64.const 0
        i64.store offset=16
        local.get 0
        i64.const 0
        i64.store offset=4 align=4
        local.get 2
        br_if 1 (;@1;)
      end
    end
    local.get 1)
  ;; Function 438
  ;; Initial table slot: 376
  (func $fn_438 (type 12) (param f64) (result f64)
    (local f64 f64 f64 i64 i32 i32)
    block  ;; label = @1
      block (result f64)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i64.reinterpret_f64
            local.tee 4
            i64.const 4601133429810003967
            i64.le_s
            if  ;; label = @5
              local.get 4
              i64.const -4616189618054758400
              i64.ge_u
              if  ;; label = @6
                f64.const -inf (;=-inf;)
                local.get 0
                f64.const -0x1p+0 (;=-1;)
                f64.eq
                br_if 4 (;@2;)
                drop
                local.get 0
                local.get 0
                f64.sub
                f64.const 0x0p+0 (;=0;)
                f64.div
                return
              end
              local.get 4
              i64.const 31
              i64.shr_u
              i32.wrap_i64
              i32.const 2034237440
              i32.lt_u
              br_if 4 (;@1;)
              local.get 4
              i64.const -4624424114038243328
              i64.ge_u
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 4
            i64.const 9218868437227405311
            i64.gt_u
            br_if 3 (;@1;)
          end
          local.get 0
          f64.const 0x1p+0 (;=1;)
          f64.add
          local.tee 1
          i64.reinterpret_f64
          local.tee 4
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          i32.const 614242
          i32.add
          local.tee 5
          i32.const 20
          i32.shr_u
          i32.const 1023
          i32.sub
          local.get 0
          local.get 1
          f64.sub
          f64.const 0x1p+0 (;=1;)
          f64.add
          local.get 0
          local.get 1
          f64.const -0x1p+0 (;=-1;)
          f64.add
          f64.sub
          local.get 5
          i32.const 1074790399
          i32.gt_u
          select
          local.get 1
          f64.div
          f64.const 0x0p+0 (;=0;)
          local.get 5
          i32.const 1129316351
          i32.le_u
          select
          local.set 2
          local.get 4
          i64.const 4294967295
          i64.and
          local.get 5
          i32.const 1048575
          i32.and
          i32.const 1072079006
          i32.add
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.or
          f64.reinterpret_i64
          f64.const -0x1p+0 (;=-1;)
          f64.add
          local.set 0
          f64.convert_i32_s
          local.tee 1
          f64.const 0x1.a39ef35793c76p-33 (;=1.90821e-10;)
          f64.mul
          local.get 2
          f64.add
          local.set 2
        end
        local.get 1
        f64.const 0x1.62e42feep-1 (;=0.693147;)
        f64.mul
        local.get 0
        local.get 0
        local.get 0
        f64.const 0x1p+1 (;=2;)
        f64.add
        f64.div
        local.tee 1
        local.get 0
        local.get 0
        f64.const 0x1p-1 (;=0.5;)
        f64.mul
        f64.mul
        local.tee 3
        local.get 1
        local.get 1
        f64.mul
        local.tee 1
        local.get 1
        f64.mul
        local.tee 0
        local.get 0
        local.get 0
        f64.const 0x1.39a09d078c69fp-3 (;=0.153138;)
        f64.mul
        f64.const 0x1.c71c51d8e78afp-3 (;=0.222222;)
        f64.add
        f64.mul
        f64.const 0x1.999999997fa04p-2 (;=0.4;)
        f64.add
        f64.mul
        local.get 1
        local.get 0
        local.get 0
        local.get 0
        f64.const 0x1.2f112df3e5244p-3 (;=0.147982;)
        f64.mul
        f64.const 0x1.7466496cb03dep-3 (;=0.181836;)
        f64.add
        f64.mul
        f64.const 0x1.2492494229359p-2 (;=0.285714;)
        f64.add
        f64.mul
        f64.const 0x1.5555555555593p-1 (;=0.666667;)
        f64.add
        f64.mul
        f64.add
        f64.add
        f64.mul
        local.get 2
        f64.add
        local.get 3
        f64.sub
        f64.add
        f64.add
      end
      return
    end
    local.get 0)
  ;; Function 439
  ;; Direct call path from QTS_Eval
  (func $via_QTS_Eval_439 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 4
      i32.const 12
      i32.add
      local.get 0
      local.get 2
      local.get 3
      call $via_QTS_Eval_797
      local.tee 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.set 3
      local.get 4
      i32.load offset=12
      local.set 1
      loop  ;; label = @2
        local.get 3
        i32.const 1
        i32.add
        local.set 2
        block  ;; label = @3
          local.get 3
          i32.load8_u
          local.tee 5
          i32.const 63
          i32.le_u
          if  ;; label = @4
            local.get 0
            local.get 5
            i32.const 3
            i32.shr_u
            local.get 1
            i32.add
            i32.const 1
            i32.add
            local.tee 1
            i32.lt_u
            br_if 3 (;@1;)
            local.get 4
            local.get 5
            i32.const 7
            i32.and
            local.get 1
            i32.add
            i32.const 1
            i32.add
            local.tee 1
            i32.store offset=12
            local.get 6
            i32.const 1
            i32.xor
            local.set 6
            br 1 (;@3;)
          end
          local.get 5
          i32.extend8_s
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 4
            local.get 1
            local.get 5
            i32.add
            i32.const 127
            i32.sub
            local.tee 1
            i32.store offset=12
            br 1 (;@3;)
          end
          local.get 2
          i32.load8_u
          local.set 2
          local.get 5
          i32.const 95
          i32.le_u
          if  ;; label = @4
            local.get 4
            local.get 5
            i32.const 8
            i32.shl
            local.get 2
            i32.or
            local.get 1
            i32.add
            i32.const 16383
            i32.sub
            local.tee 1
            i32.store offset=12
            local.get 3
            i32.const 2
            i32.add
            local.set 2
            br 1 (;@3;)
          end
          local.get 4
          local.get 3
          i32.load8_u offset=2
          local.get 5
          i32.const 16
          i32.shl
          local.get 2
          i32.const 8
          i32.shl
          i32.or
          i32.or
          local.get 1
          i32.add
          i32.const 6291455
          i32.sub
          local.tee 1
          i32.store offset=12
          local.get 3
          i32.const 3
          i32.add
          local.set 2
        end
        local.get 0
        local.get 1
        i32.lt_u
        br_if 1 (;@1;)
        local.get 6
        i32.const 1
        i32.xor
        local.set 6
        local.get 2
        local.set 3
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  ;; Function 440
  (func $fn_440 (type 4) (param i32) (result i32)
    (local i32)
    local.get 0
    local.get 0
    i32.load offset=20
    local.tee 1
    i32.const 1
    i32.sub
    i32.store offset=20
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 1
        i32.gt_s
        br_if 0 (;@2;)
        local.get 0
        i32.const 10000
        i32.store offset=20
        local.get 0
        i32.load offset=24
        i32.load offset=16
        local.tee 1
        i32.load offset=152
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        i32.const -2
        local.get 1
        local.get 1
        i32.load offset=156
        local.get 0
        call_indirect (type 3)
        br_if 1 (;@1;)
        drop
      end
      i32.const 0
    end)
  ;; Function 441
  (func $fn_441 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 1
    call $fn_65
    local.set 3
    loop  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u
        i32.eqz
        if  ;; label = @3
          i32.const -1
          local.set 2
          br 1 (;@2;)
        end
        loop  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 0
            i32.const 44
            call $via_QTS_RuntimeDumpMemoryUsage_444
            local.tee 4
            i32.eqz
            if  ;; label = @5
              local.get 0
              call $fn_65
              br 1 (;@4;)
            end
            local.get 4
            local.get 0
            i32.sub
          end
          local.tee 5
          local.get 3
          i32.eq
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 3
            call $fn_125
            i32.eqz
            br_if 2 (;@2;)
          end
          local.get 0
          local.get 5
          i32.add
          i32.const 1
          i32.add
          local.set 0
          local.get 4
          br_if 0 (;@3;)
        end
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        br 1 (;@1;)
      end
    end
    local.get 2)
  ;; Function 442
  (func $fn_442 (type 1) (param i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    i32.store offset=8
    local.get 3
    local.get 2
    i32.const 1
    i32.add
    i32.store offset=12
    local.get 0
    local.get 3
    i32.const 8
    i32.add
    i32.const 2
    i32.const 0
    call $fn_570
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 443
  (func $fn_443 (type 12) (param f64) (result f64)
    (local f64 i64 i32)
    local.get 0
    i64.reinterpret_f64
    local.tee 2
    i64.const 52
    i64.shr_u
    i32.wrap_i64
    i32.const 2047
    i32.and
    local.tee 3
    i32.const 1074
    i32.le_u
    if (result f64)  ;; label = @1
      local.get 3
      i32.const 1021
      i32.le_u
      if  ;; label = @2
        local.get 0
        f64.const 0x0p+0 (;=0;)
        f64.mul
        return
      end
      block (result f64)  ;; label = @2
        local.get 0
        f64.abs
        local.tee 0
        f64.const 0x1p+52 (;=4.5036e+15;)
        f64.add
        f64.const -0x1p+52 (;=-4.5036e+15;)
        f64.add
        local.get 0
        f64.sub
        local.tee 1
        f64.const 0x1p-1 (;=0.5;)
        f64.gt
        if  ;; label = @3
          local.get 0
          local.get 1
          f64.add
          f64.const -0x1p+0 (;=-1;)
          f64.add
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        f64.add
        local.tee 0
        local.get 1
        f64.const -0x1p-1 (;=-0.5;)
        f64.le
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 0
        f64.const 0x1p+0 (;=1;)
        f64.add
      end
      local.tee 0
      f64.neg
      local.get 0
      local.get 2
      i64.const 0
      i64.lt_s
      select
    else
      local.get 0
    end)
  ;; Function 444
  ;; Direct call path from QTS_RuntimeDumpMemoryUsage
  ;; Direct callers in the API: QTS_RuntimeDumpMemoryUsage
  (func $via_QTS_RuntimeDumpMemoryUsage_444 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            local.tee 3
            if  ;; label = @5
              local.get 0
              i32.const 3
              i32.and
              if  ;; label = @6
                local.get 1
                i32.const 255
                i32.and
                local.set 1
                loop  ;; label = @7
                  local.get 0
                  i32.load8_u
                  local.tee 2
                  i32.eqz
                  local.get 1
                  local.get 2
                  i32.eq
                  i32.or
                  br_if 5 (;@2;)
                  local.get 0
                  i32.const 1
                  i32.add
                  local.tee 0
                  i32.const 3
                  i32.and
                  br_if 0 (;@7;)
                end
              end
              i32.const 16843008
              local.get 0
              i32.load
              local.tee 2
              i32.sub
              local.get 2
              i32.or
              i32.const -2139062144
              i32.and
              i32.const -2139062144
              i32.ne
              br_if 1 (;@4;)
              local.get 3
              i32.const 16843009
              i32.mul
              local.set 4
              loop  ;; label = @6
                i32.const 16843008
                local.get 2
                local.get 4
                i32.xor
                local.tee 1
                i32.sub
                local.get 1
                i32.or
                i32.const -2139062144
                i32.and
                i32.const -2139062144
                i32.ne
                br_if 2 (;@4;)
                local.get 0
                i32.load offset=4
                local.set 2
                local.get 0
                i32.const 4
                i32.add
                local.tee 1
                local.set 0
                local.get 2
                i32.const 16843008
                local.get 2
                i32.sub
                i32.or
                i32.const -2139062144
                i32.and
                i32.const -2139062144
                i32.eq
                br_if 0 (;@6;)
              end
              br 2 (;@3;)
            end
            local.get 0
            call $fn_65
            local.get 0
            i32.add
            br 3 (;@1;)
          end
          local.get 0
          local.set 1
        end
        loop  ;; label = @3
          local.get 1
          local.tee 0
          i32.load8_u
          local.tee 2
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.const 1
          i32.add
          local.set 1
          local.get 2
          local.get 3
          i32.const 255
          i32.and
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
    end
    local.tee 0
    i32.const 0
    local.get 0
    i32.load8_u
    local.get 3
    i32.const 255
    i32.and
    i32.eq
    select)
  ;; Function 445
  (func $fn_445 (type 6) (param i32 i32 i32)
    (local i32 i32 i32)
    local.get 1
    i32.load
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      local.get 0
      call $fn_58
      i32.store
    end
    local.get 0
    i32.load offset=52
    i32.const 17
    call $fn_20
    local.get 0
    i32.load offset=52
    i32.const 174
    call $fn_20
    local.get 0
    i32.const 104
    i32.const -1
    call $fn_35
    local.set 5
    loop  ;; label = @1
      local.get 0
      i32.load offset=52
      local.set 4
      local.get 2
      local.get 3
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.const 14
        call $fn_20
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        br 1 (;@1;)
      end
    end
    local.get 4
    i32.const 6
    call $fn_20
    local.get 0
    i32.const 106
    local.get 1
    i32.load
    call $fn_35
    drop
    local.get 0
    local.get 5
    call $fn_36)
  ;; Function 446
  (func $fn_446 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.const 39
    call $fn_73
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load offset=32
    local.set 4
    local.get 0
    i32.load offset=12
    local.set 3
    block (result i32)  ;; label = @1
      i32.const -1
      local.get 0
      call $fn_23
      br_if 0 (;@1;)
      drop
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 2
        i32.const 47
        i32.add
        local.tee 5
        i32.const 7
        i32.le_u
        i32.const 0
        i32.const 1
        local.get 5
        i32.shl
        i32.const 193
        i32.and
        select
        local.get 2
        i32.const 123
        i32.eq
        i32.or
        br_if 0 (;@2;)
        i32.const 1
        local.get 2
        i32.const 91
        i32.eq
        br_if 1 (;@1;)
        drop
        local.get 2
        i32.const -125
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.load offset=24
          i32.eqz
          br_if 1 (;@2;)
        end
        i32.const 0
        br 1 (;@1;)
      end
      local.get 3
      local.get 0
      i32.load offset=12
      call $fn_859
      i32.eqz
      local.get 1
      i32.const 3
      i32.gt_u
      i32.or
    end
    local.set 2
    local.get 0
    local.get 4
    i32.store offset=32
    local.get 0
    local.get 3
    i32.store offset=44
    i32.const -1
    local.get 2
    local.get 0
    call $fn_23
    select)
  ;; Function 447
  (func $fn_447 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=52
    local.tee 4
    i32.load offset=132
    local.tee 3
    i32.const 0
    local.get 3
    i32.const 0
    i32.gt_s
    select
    local.set 3
    block  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.get 3
          i32.eq
          if  ;; label = @4
            i32.const 0
            local.set 3
            local.get 4
            i32.load offset=120
            local.tee 2
            i32.const 0
            local.get 2
            i32.const 0
            i32.gt_s
            select
            local.set 5
            i32.const 0
            local.set 2
            loop  ;; label = @5
              local.get 2
              local.get 5
              i32.eq
              br_if 4 (;@1;)
              local.get 2
              i32.const 20
              i32.mul
              local.get 2
              i32.const 1
              i32.add
              local.set 2
              local.get 4
              i32.load offset=112
              i32.add
              i32.load
              local.get 1
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 2
          i32.const 20
          i32.mul
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 4
          i32.load offset=124
          i32.add
          i32.load
          local.get 1
          i32.ne
          br_if 1 (;@2;)
        end
      end
      local.get 0
      i32.const 4795
      i32.const 0
      call $via_QTS_Dump_27
      i32.const -1
      local.set 3
    end
    local.get 3)
  ;; Function 448
  (func $fn_448 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 1
    i32.load offset=132
    local.tee 4
    i32.const 65534
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.const 7112
      i32.const 0
      call $fn_54
      i32.const -1
      return
    end
    i32.const -1
    local.set 3
    local.get 0
    local.get 1
    i32.const 124
    i32.add
    i32.const 20
    local.get 1
    i32.const 128
    i32.add
    local.get 4
    i32.const 1
    i32.add
    call $fn_84
    if (result i32)  ;; label = @1
      i32.const -1
    else
      local.get 1
      local.get 1
      i32.load offset=132
      local.tee 3
      i32.const 1
      i32.add
      i32.store offset=132
      local.get 1
      i32.load offset=124
      local.get 3
      i32.const 20
      i32.mul
      i32.add
      local.tee 3
      i32.const 0
      i32.store offset=16
      local.get 3
      i64.const 0
      i64.store offset=8 align=4
      local.get 3
      i64.const 0
      i64.store align=4
      local.get 0
      local.get 2
      call $fn_32
      local.set 0
      local.get 3
      i32.const -1
      i32.store offset=16
      local.get 3
      local.get 0
      i32.store
      local.get 1
      i32.load offset=132
      i32.const 1
      i32.sub
    end)
  ;; Function 449
  (func $fn_449 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      loop  ;; label = @2
        local.get 2
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=112
            local.get 2
            i32.const 20
            i32.mul
            i32.add
            local.tee 4
            i32.load
            local.get 1
            i32.ne
            br_if 0 (;@4;)
            local.get 4
            i32.load8_u offset=12
            local.tee 5
            i32.const 2
            i32.and
            br_if 3 (;@1;)
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.const 240
            i32.and
            i32.const 48
            i32.eq
            br_if 3 (;@1;)
          end
          local.get 4
          i32.load offset=8
          local.set 2
          br 1 (;@2;)
        end
      end
      i32.const -1
      local.set 2
      local.get 0
      i32.load offset=32
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=36
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      call $fn_304
      local.tee 0
      if  ;; label = @2
        i32.const 1073741824
        local.set 2
        local.get 0
        i32.load8_u offset=4
        i32.const 2
        i32.and
        br_if 1 (;@1;)
      end
      i32.const -1
      local.set 2
    end
    local.get 2)
  ;; Function 450
  (func $fn_450 (type 9) (param i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        call $fn_152
        local.tee 1
        i32.const 195
        i32.ne
        if  ;; label = @3
          local.get 1
          i32.const 74
          i32.ne
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=280
          local.set 1
          local.get 0
          i32.const -1
          i32.store offset=280
          local.get 0
          local.get 1
          i32.store offset=260
          local.get 0
          i32.const 75
          call $fn_20
          return
        end
        local.get 0
        i32.load offset=280
        local.tee 1
        local.get 1
        local.get 0
        i32.load offset=256
        local.tee 2
        i32.add
        i32.load offset=1 align=1
        i32.sub
        local.get 2
        i32.add
        local.tee 1
        i32.const 1
        i32.add
        i32.load8_u
        i32.const 83
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        i32.const 84
        i32.store8 offset=1
        local.get 0
        i32.const -1
        i32.store offset=280
      end
      return
    end
    i32.const 7299
    i32.const 18527
    i32.const 24374
    i32.const 17475
    call $host_b
    unreachable)
  ;; Function 451
  (func $fn_451 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=204
    local.get 2
    i32.const 3
    i32.shl
    i32.add
    i32.const 4
    i32.add
    local.set 3
    loop  ;; label = @1
      block  ;; label = @2
        i32.const -1
        local.set 4
        local.get 3
        i32.load
        local.tee 5
        i32.const -1
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=112
        local.get 5
        i32.const 20
        i32.mul
        i32.add
        local.tee 6
        i32.load offset=4
        local.get 2
        i32.ne
        br_if 0 (;@2;)
        local.get 6
        i32.const 8
        i32.add
        local.set 3
        local.get 5
        local.set 4
        local.get 6
        i32.load
        local.get 1
        i32.ne
        br_if 1 (;@1;)
      end
    end
    local.get 4)
  ;; Function 452
  (func $fn_452 (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.eqz
                      br_if 0 (;@9;)
                      block  ;; label = @10
                        local.get 0
                        i32.const 69
                        call $fn_73
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          i32.const 70
                          call $fn_73
                          i32.eqz
                          br_if 1 (;@10;)
                        end
                        local.get 4
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=44
                          i32.const 1
                          call $fn_99
                          i32.const 10
                          i32.eq
                          br_if 1 (;@10;)
                        end
                        local.get 0
                        i32.load
                        local.get 0
                        i32.load offset=16
                        call $fn_32
                        local.set 5
                        local.get 0
                        call $fn_23
                        br_if 4 (;@6;)
                        i32.const 1
                        local.set 8
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 0
                            i32.load offset=8
                            local.tee 7
                            i32.const 40
                            i32.sub
                            br_table 4 (;@8;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 4 (;@8;) 0 (;@12;)
                          end
                          block  ;; label = @12
                            local.get 7
                            i32.const 58
                            i32.sub
                            br_table 4 (;@8;) 1 (;@11;) 1 (;@11;) 4 (;@8;) 0 (;@12;)
                          end
                          local.get 7
                          i32.const 125
                          i32.eq
                          br_if 3 (;@8;)
                        end
                        local.get 4
                        i32.const 0
                        local.get 7
                        i32.const 59
                        i32.eq
                        select
                        br_if 2 (;@8;)
                        local.get 0
                        i32.load
                        local.get 5
                        call $fn_25
                        i32.const 3
                        i32.const 2
                        local.get 5
                        i32.const 70
                        i32.eq
                        select
                        local.set 6
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.load offset=8
                      i32.const 42
                      i32.eq
                      if  ;; label = @10
                        local.get 0
                        call $fn_23
                        br_if 8 (;@2;)
                        i32.const 4
                        local.set 6
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.const 137
                      call $fn_73
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=44
                      i32.const 1
                      call $fn_99
                      i32.const 10
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load
                      local.get 0
                      i32.load offset=16
                      call $fn_32
                      local.set 5
                      local.get 0
                      call $fn_23
                      br_if 3 (;@6;)
                      i32.const 1
                      local.set 8
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 0
                          i32.load offset=8
                          local.tee 7
                          i32.const 40
                          i32.sub
                          br_table 3 (;@8;) 1 (;@10;) 1 (;@10;) 1 (;@10;) 3 (;@8;) 0 (;@11;)
                        end
                        block  ;; label = @11
                          local.get 7
                          i32.const 58
                          i32.sub
                          br_table 3 (;@8;) 1 (;@10;) 1 (;@10;) 3 (;@8;) 0 (;@11;)
                        end
                        local.get 7
                        i32.const 125
                        i32.eq
                        br_if 2 (;@8;)
                      end
                      local.get 0
                      i32.load
                      local.get 5
                      call $fn_25
                      local.get 0
                      i32.load offset=8
                      i32.const 42
                      i32.ne
                      if  ;; label = @10
                        i32.const 5
                        local.set 6
                        br 1 (;@9;)
                      end
                      local.get 0
                      call $fn_23
                      br_if 7 (;@2;)
                      i32.const 6
                      local.set 6
                    end
                    local.get 0
                    i32.load offset=8
                    local.tee 5
                    i32.const -125
                    i32.ne
                    local.get 5
                    i32.const 39
                    i32.add
                    i32.const -46
                    i32.lt_u
                    i32.and
                    br_if 1 (;@7;)
                    i32.const 0
                    local.set 8
                    local.get 5
                    i32.const -125
                    i32.eq
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=24
                      i32.eqz
                      local.set 8
                    end
                    local.get 0
                    i32.load
                    local.get 0
                    i32.load offset=16
                    call $fn_32
                    local.set 5
                    local.get 0
                    call $fn_23
                    br_if 2 (;@6;)
                  end
                  i32.const 0
                  local.get 6
                  local.get 3
                  i32.eqz
                  local.get 8
                  i32.eqz
                  i32.or
                  i32.or
                  br_if 3 (;@4;)
                  drop
                  local.get 0
                  i32.load offset=8
                  local.tee 0
                  i32.const 58
                  i32.ne
                  local.get 2
                  i32.eqz
                  local.get 0
                  i32.const 40
                  i32.ne
                  i32.or
                  i32.and
                  local.set 6
                  i32.const 0
                  local.set 4
                  br 6 (;@1;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 5
                      i32.const 128
                      i32.add
                      br_table 1 (;@8;) 0 (;@9;) 2 (;@7;)
                    end
                    local.get 0
                    i32.load
                    local.get 0
                    i64.load offset=16
                    call $fn_49
                    local.tee 5
                    i32.eqz
                    br_if 6 (;@2;)
                    local.get 0
                    call $fn_23
                    br_if 2 (;@6;)
                    br 3 (;@5;)
                  end
                  local.get 0
                  i32.load
                  local.get 0
                  i64.load offset=16
                  call $fn_49
                  local.tee 5
                  i32.eqz
                  br_if 5 (;@2;)
                  local.get 0
                  call $fn_23
                  i32.eqz
                  br_if 2 (;@5;)
                  br 1 (;@6;)
                end
                local.get 5
                i32.const 91
                i32.ne
                if  ;; label = @7
                  local.get 4
                  i32.eqz
                  local.get 5
                  i32.const -87
                  i32.ne
                  i32.or
                  br_if 4 (;@3;)
                  local.get 0
                  i32.load
                  local.get 0
                  i32.load offset=16
                  call $fn_32
                  local.set 5
                  local.get 0
                  call $fn_23
                  br_if 1 (;@6;)
                  i32.const 16
                  br 3 (;@4;)
                end
                local.get 0
                call $fn_23
                br_if 4 (;@2;)
                local.get 0
                call $fn_82
                br_if 4 (;@2;)
                local.get 0
                i32.const 93
                call $fn_43
                br_if 4 (;@2;)
                i32.const 0
                local.set 5
                i32.const 0
                br 2 (;@4;)
              end
              local.get 0
              i32.load
              local.get 5
              call $fn_25
              br 3 (;@2;)
            end
            i32.const 0
          end
          local.set 4
          local.get 6
          i32.const 2
          i32.lt_u
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=8
          i32.const 40
          i32.eq
          br_if 2 (;@1;)
          local.get 0
          i32.load
          local.get 5
          call $fn_25
        end
        local.get 0
        i32.const 15024
        i32.const 0
        call $via_QTS_Dump_27
      end
      local.get 1
      i32.const 0
      i32.store
      i32.const -1
      return
    end
    local.get 1
    local.get 5
    i32.store
    local.get 4
    local.get 6
    i32.or)
  ;; Function 453
  (func $fn_453 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load
    local.get 0
    i32.load offset=52
    i32.const 0
    i32.const 0
    local.get 0
    i32.load offset=4
    local.get 0
    i32.load offset=40
    local.get 0
    i32.const 68
    i32.add
    call $fn_386
    local.tee 2
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.const 0
      i32.store
      i32.const -1
      return
    end
    local.get 2
    i32.const 0
    i32.store offset=108
    local.get 2
    i32.const 0
    i32.store offset=96
    local.get 2
    i64.const 4294967296
    i64.store offset=72 align=4
    local.get 2
    i64.const 1
    i64.store offset=48 align=4
    local.get 2
    i32.const 1536
    i32.store16 offset=104
    local.get 2
    i64.const 1
    i64.store offset=88 align=4
    local.get 2
    i64.const 1
    i64.store offset=80 align=4
    local.get 1
    local.get 2
    i32.store
    local.get 0
    local.get 2
    i32.store offset=52
    local.get 0
    local.get 1
    i32.load offset=16
    if (result i32)  ;; label = @1
      local.get 2
    else
      local.get 2
      i32.const 9
      call $fn_20
      local.get 1
      local.get 1
      i32.load
      i32.load offset=280
      i32.store offset=12
      local.get 0
      i32.const 104
      i32.const -1
      call $fn_35
      local.set 1
      local.get 0
      i32.load offset=52
      i32.const 182
      call $fn_20
      local.get 0
      i32.const 8
      call $fn_29
      local.get 0
      i32.load offset=52
      i32.const 256
      i32.add
      i32.const 0
      call $via_QTS_bjson_encode_26
      local.get 0
      i32.load offset=52
      i32.const 182
      call $fn_20
      local.get 0
      i32.const 119
      call $fn_29
      local.get 0
      i32.load offset=52
      i32.const 256
      i32.add
      i32.const 0
      call $via_QTS_bjson_encode_26
      local.get 0
      i32.load offset=52
      i32.const 46
      call $fn_20
      local.get 0
      local.get 1
      call $fn_36
      local.get 0
      i32.load offset=52
    end
    i32.load offset=4
    i32.store offset=52
    i32.const 0)
  ;; Function 454
  (func $fn_454 (type 26) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    local.get 1
    local.get 3
    i32.add
    i32.load8_u
    i32.const 59
    i32.eq
    if  ;; label = @1
      local.get 0
      local.get 4
      call $fn_21
      local.get 0
      local.get 5
      i32.const 65535
      i32.and
      call $via_QTS_bjson_encode_26
      local.get 3
      i32.const 1
      i32.add
      local.set 3
    end
    local.get 1
    local.get 2
    i32.load offset=4
    local.tee 0
    i32.const 5
    i32.sub
    local.tee 2
    i32.add
    local.tee 6
    i32.load8_u
    i32.const 180
    i32.eq
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.add
      i32.load8_u
      i32.const 22
      i32.eq
      if  ;; label = @2
        local.get 6
        i32.const 17
        i32.store8
        local.get 0
        i32.const 4
        i32.sub
        local.set 2
      end
      local.get 0
      i32.const 2
      i32.add
      local.set 0
      local.get 1
      local.get 2
      i32.add
      local.tee 6
      local.get 5
      i32.store16 offset=1 align=1
      local.get 6
      local.get 4
      i32.const 1
      i32.add
      i32.store8
      local.get 2
      i32.const 3
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.le_s
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.add
          i32.const 177
          i32.store8
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          br 1 (;@2;)
        end
      end
      local.get 3
      return
    end
    i32.const 12397
    i32.const 18527
    i32.const 32214
    i32.const 13762
    call $host_b
    unreachable)
  ;; Function 455
  ;; Direct call path from QTS_bjson_encode
  (func $via_QTS_bjson_encode_455 (type 0) (param i32 i32)
    local.get 0
    local.get 1
    i32.const 1
    i32.shl
    local.get 1
    i32.const 31
    i32.shr_s
    i32.xor
    call $via_QTS_bjson_encode_42)
  ;; Function 456
  (func $fn_456 (type 0) (param i32 i32)
    local.get 1
    i32.const 1
    i32.add
    i32.const 8
    i32.le_u
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 77
      i32.sub
      i32.const 255
      i32.and
      call $fn_21
      return
    end
    local.get 0
    i32.const 1
    call $fn_21
    local.get 0
    local.get 1
    call $via_QTS_bjson_encode_31)
  ;; Function 457
  (func $fn_457 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      loop  ;; label = @2
        local.get 1
        local.get 2
        i32.le_s
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            local.get 2
            i32.add
            local.tee 5
            i32.load8_u
            local.tee 6
            i32.const 180
            i32.ne
            if  ;; label = @5
              local.get 6
              i32.const 196
              i32.eq
              br_if 1 (;@4;)
              local.get 6
              i32.const 106
              i32.ne
              br_if 4 (;@1;)
              local.get 5
              i32.load offset=1 align=1
              local.get 3
              i32.ne
              br_if 4 (;@1;)
              br 2 (;@3;)
            end
            local.get 5
            i32.load offset=1 align=1
            local.get 3
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 2
          i32.const 5
          i32.add
          local.set 2
          br 1 (;@2;)
        end
      end
      i32.const 1
      local.set 4
    end
    local.get 4)
  ;; Function 458
  (func $fn_458 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.const -1
    call $fn_106
    drop
    i32.const 106
    local.set 5
    local.get 1
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        loop  ;; label = @3
          local.get 8
          i32.const 10
          i32.eq
          if  ;; label = @4
            local.get 1
            local.set 4
            br 2 (;@2;)
          end
          local.get 4
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 4
          local.get 0
          i32.load offset=300
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=292
          local.get 4
          i32.const 20
          i32.mul
          i32.add
          i32.load offset=8
          local.set 6
          local.get 0
          i32.load offset=256
          local.set 9
          block  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  local.get 9
                  i32.add
                  local.tee 10
                  i32.load8_u
                  local.tee 7
                  i32.const 180
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 7
                  i32.const 196
                  i32.ne
                  if  ;; label = @8
                    local.get 7
                    i32.const 106
                    i32.eq
                    br_if 2 (;@6;)
                    local.get 7
                    i32.const 14
                    i32.eq
                    br_if 4 (;@4;)
                    local.get 7
                    local.set 5
                    br 6 (;@2;)
                  end
                  local.get 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 10
                  i32.load offset=1 align=1
                  i32.store
                end
                local.get 6
                local.get 7
                i32.const 2
                i32.shl
                i32.load8_u offset=27968
                i32.add
                local.set 6
                br 1 (;@5;)
              end
            end
            local.get 8
            i32.const 1
            i32.add
            local.set 8
            local.get 10
            i32.load offset=1 align=1
            local.set 4
            br 1 (;@3;)
          end
        end
        loop  ;; label = @3
          local.get 9
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          i32.add
          i32.load8_u
          local.tee 5
          i32.const 14
          i32.eq
          br_if 0 (;@3;)
        end
        local.get 5
        i32.const 41
        i32.eq
        br_if 0 (;@2;)
        i32.const 14
        local.set 5
      end
      local.get 2
      local.get 5
      i32.store
      local.get 0
      local.get 4
      i32.const 1
      call $fn_106
      drop
      local.get 4
      return
    end
    i32.const 5494
    i32.const 18527
    i32.const 34067
    i32.const 6345
    call $host_b
    unreachable)
  ;; Function 459
  (func $fn_459 (type 4) (param i32) (result i32)
    (local i32)
    i32.const -1
    local.set 1
    local.get 0
    i32.load
    local.get 0
    i32.const 292
    i32.add
    i32.const 20
    local.get 0
    i32.const 296
    i32.add
    local.get 0
    i32.load offset=300
    i32.const 1
    i32.add
    call $fn_84
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load offset=300
      local.tee 1
      i32.const 1
      i32.add
      i32.store offset=300
      local.get 0
      i32.load offset=292
      local.get 1
      i32.const 20
      i32.mul
      i32.add
      local.tee 0
      i32.const 0
      i32.store offset=16
      local.get 0
      i64.const -1
      i64.store offset=8 align=4
      local.get 0
      i64.const -4294967296
      i64.store align=4
    end
    local.get 1)
  ;; Function 460
  (func $fn_460 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 8
      call $fn_83
      local.tee 0
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=96
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=112
      local.get 0
      i32.const 20
      i32.mul
      i32.add
      local.tee 1
      local.get 1
      i32.load8_u offset=12
      i32.const 2
      i32.or
      i32.store8 offset=12
    end
    local.get 0)
  ;; Function 461
  (func $fn_461 (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 81
          i32.eq
          local.get 2
          i32.const 62
          i32.eq
          i32.or
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load
            local.set 6
            local.get 2
            i32.const 22
            i32.ne
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=52
            local.set 7
            br 2 (;@2;)
          end
          local.get 0
          i32.const 13532
          i32.const 0
          call $via_QTS_Dump_27
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=52
        local.tee 7
        i32.load offset=320
        local.tee 8
        i32.const 0
        local.get 8
        i32.const 0
        i32.gt_s
        select
        local.set 8
        loop  ;; label = @3
          local.get 5
          local.get 8
          i32.eq
          br_if 1 (;@2;)
          local.get 5
          i32.const 3
          i32.shl
          local.get 5
          i32.const 1
          i32.add
          local.set 5
          local.get 7
          i32.load offset=328
          i32.add
          i32.load offset=4
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.const 13507
        i32.const 0
        call $via_QTS_Dump_27
        br 1 (;@1;)
      end
      local.get 6
      local.get 7
      i32.const 6
      i32.const 7
      local.get 4
      select
      local.get 1
      i32.load offset=68
      local.get 2
      i32.const 1
      i32.const 1
      i32.const 0
      call $fn_372
      local.tee 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 6
      local.get 1
      i32.const -64
      i32.sub
      i32.const 16
      local.get 1
      i32.const 72
      i32.add
      local.get 1
      i32.load offset=68
      i32.const 1
      i32.add
      call $fn_84
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=68
      local.tee 0
      i32.const 1
      i32.add
      i32.store offset=68
      local.get 1
      i32.load offset=64
      local.get 6
      local.get 3
      call $fn_32
      local.set 3
      local.get 0
      i32.const 4
      i32.shl
      i32.add
      local.tee 0
      local.get 4
      i32.store offset=4
      local.get 0
      local.get 2
      i32.store
      local.get 0
      local.get 3
      i32.store offset=8
      i32.const 0
      return
    end
    i32.const -1)
  ;; Function 462
  (func $fn_462 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=52
    local.set 7
    local.get 0
    i32.load
    local.set 6
    i32.const -69
    i32.const -69
    i32.const -73
    local.get 2
    i32.const -47
    i32.eq
    local.tee 8
    select
    local.get 2
    i32.const -55
    i32.eq
    select
    i32.const 255
    i32.and
    local.set 9
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=8
                local.tee 4
                i32.const -125
                i32.eq
                if  ;; label = @7
                  local.get 0
                  i32.load offset=24
                  if  ;; label = @8
                    local.get 0
                    call $fn_230
                    br 6 (;@2;)
                  end
                  local.get 8
                  i32.eqz
                  local.get 2
                  i32.const -55
                  i32.ne
                  i32.and
                  local.get 6
                  local.get 0
                  i32.load offset=16
                  call $fn_32
                  local.tee 4
                  i32.const 39
                  i32.ne
                  i32.or
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    i32.const 9563
                    i32.const 0
                    call $via_QTS_Dump_27
                    i32.const 39
                    local.set 4
                    br 5 (;@3;)
                  end
                  local.get 0
                  call $fn_23
                  br_if 4 (;@3;)
                  local.get 0
                  local.get 4
                  local.get 2
                  call $fn_303
                  br_if 4 (;@3;)
                  local.get 3
                  if  ;; label = @8
                    local.get 0
                    local.get 0
                    i32.load offset=52
                    i32.load offset=412
                    local.get 4
                    local.get 4
                    i32.const 0
                    call $fn_231
                    i32.eqz
                    br_if 5 (;@3;)
                  end
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=8
                    i32.const 61
                    i32.eq
                    if  ;; label = @9
                      local.get 0
                      call $fn_23
                      br_if 6 (;@3;)
                      local.get 0
                      local.get 2
                      call $fn_302
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=52
                        i32.const 182
                        call $fn_20
                        local.get 0
                        local.get 4
                        call $fn_29
                        local.get 0
                        i32.load offset=52
                        i32.const 256
                        i32.add
                        local.get 7
                        i32.load16_u offset=188
                        call $via_QTS_bjson_encode_26
                        local.get 0
                        local.get 5
                        i32.const 12
                        i32.add
                        local.get 5
                        i32.const 8
                        i32.add
                        local.get 5
                        local.get 5
                        i32.const 4
                        i32.add
                        i32.const 0
                        i32.const 0
                        i32.const 61
                        call $fn_185
                        i32.const 0
                        i32.lt_s
                        br_if 7 (;@3;)
                        local.get 0
                        local.get 1
                        call $fn_186
                        if  ;; label = @11
                          local.get 6
                          local.get 5
                          i32.load
                          call $fn_25
                          br 8 (;@3;)
                        end
                        local.get 0
                        local.get 4
                        call $fn_169
                        local.get 0
                        local.get 5
                        i32.load offset=12
                        local.get 5
                        i32.load offset=8
                        local.get 5
                        i32.load
                        local.get 5
                        i32.load offset=4
                        i32.const 0
                        i32.const 0
                        call $fn_208
                        br 2 (;@8;)
                      end
                      local.get 0
                      local.get 1
                      call $fn_186
                      br_if 6 (;@3;)
                      local.get 0
                      local.get 4
                      call $fn_169
                      local.get 0
                      i32.load offset=52
                      local.get 9
                      call $fn_20
                      local.get 0
                      local.get 4
                      call $fn_29
                      local.get 0
                      i32.load offset=52
                      i32.const 256
                      i32.add
                      local.get 7
                      i32.load16_u offset=188
                      call $via_QTS_bjson_encode_26
                      br 1 (;@8;)
                    end
                    local.get 8
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      i32.const -55
                      i32.ne
                      br_if 1 (;@8;)
                      local.get 0
                      i32.const 15738
                      i32.const 0
                      call $via_QTS_Dump_27
                      br 6 (;@3;)
                    end
                    local.get 0
                    i32.load offset=52
                    i32.const 6
                    call $fn_20
                    local.get 0
                    i32.load offset=52
                    i32.const 187
                    call $fn_20
                    local.get 0
                    local.get 4
                    call $fn_29
                    local.get 0
                    i32.load offset=52
                    i32.const 256
                    i32.add
                    local.get 7
                    i32.load16_u offset=188
                    call $via_QTS_bjson_encode_26
                  end
                  local.get 6
                  local.get 4
                  call $fn_25
                  br 1 (;@6;)
                end
                local.get 4
                i32.const 32
                i32.or
                i32.const 123
                i32.ne
                br_if 1 (;@5;)
                local.get 0
                local.get 5
                i32.const 12
                i32.add
                i32.const 0
                call $fn_167
                i32.const 61
                i32.ne
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=52
                i32.const 6
                call $fn_20
                i32.const -1
                local.get 0
                local.get 2
                i32.const 0
                i32.const 1
                local.get 5
                i32.load offset=12
                i32.const 2
                i32.and
                i32.const 1
                local.get 3
                call $fn_209
                i32.const 0
                i32.lt_s
                br_if 5 (;@1;)
                drop
              end
              i32.const 0
              local.get 0
              i32.load offset=8
              i32.const 44
              i32.ne
              br_if 4 (;@1;)
              drop
              local.get 0
              call $fn_23
              i32.eqz
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
          end
          local.get 0
          i32.const 17788
          i32.const 0
          call $via_QTS_Dump_27
          br 1 (;@2;)
        end
        local.get 6
        local.get 4
        call $fn_25
      end
      i32.const -1
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 463
  ;; Direct callers in the API: QTS_FreeValuePointerRuntime
  (func $fn_463 (type 10) (param i32 i64)
    (local i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i64.const 32
                    i64.shr_u
                    i32.wrap_i64
                    i32.const 9
                    i32.add
                    br_table 3 (;@5;) 4 (;@4;) 0 (;@8;) 1 (;@7;) 5 (;@3;) 5 (;@3;) 2 (;@6;) 2 (;@6;) 2 (;@6;) 5 (;@3;)
                  end
                  local.get 1
                  i32.wrap_i64
                  local.tee 2
                  i32.load offset=8
                  i32.const 1073741824
                  i32.lt_u
                  br_if 5 (;@2;)
                  local.get 0
                  local.get 2
                  call $fn_433
                  return
                end
                local.get 0
                local.get 1
                i32.wrap_i64
                local.tee 2
                i64.load offset=16
                call $fn_34
                local.get 0
                local.get 2
                i64.load offset=24
                call $fn_34
                local.get 0
                i32.const 16
                i32.add
                local.get 2
                local.get 0
                i32.load offset=4
                call_indirect (type 0)
                return
              end
              local.get 0
              i32.load8_u offset=104
              i32.const 2
              i32.eq
              br_if 4 (;@1;)
              local.get 1
              i32.wrap_i64
              local.tee 2
              i32.load offset=8
              local.tee 3
              local.get 2
              i32.load offset=12
              local.tee 4
              i32.store offset=4
              local.get 4
              local.get 3
              i32.store
              local.get 2
              i32.const 0
              i32.store offset=12
              local.get 0
              i32.load offset=92
              local.set 3
              local.get 0
              local.get 2
              i32.const 8
              i32.add
              local.tee 4
              i32.store offset=92
              local.get 2
              local.get 3
              i32.store offset=12
              local.get 2
              local.get 0
              i32.const 88
              i32.add
              i32.store offset=8
              local.get 3
              local.get 4
              i32.store
              local.get 2
              local.get 2
              i32.load8_u offset=4
              i32.const 16
              i32.or
              i32.store8 offset=4
              local.get 0
              i32.load8_u offset=104
              br_if 4 (;@1;)
              local.get 0
              call $fn_549
              return
            end
            local.get 0
            i32.const 16
            i32.add
            local.get 1
            i32.wrap_i64
            local.get 0
            i32.load offset=4
            call_indirect (type 0)
            return
          end
          local.get 0
          local.get 1
          i32.wrap_i64
          call $fn_433
          return
        end
        call $fn_46
        unreachable
      end
      local.get 0
      i32.const 16
      i32.add
      local.get 2
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
    end)
  ;; Function 464
  (func $fn_464 (type 26) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    local.get 3
    i32.store offset=28
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load
        local.get 7
        i32.const 4
        i32.add
        i32.const 32
        call $fn_67
        br_if 0 (;@2;)
        local.get 1
        i32.const 96
        i32.ne
        local.set 10
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                local.get 0
                i32.load offset=48
                local.tee 11
                i32.ge_u
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 3
                  i32.load8_u
                  local.tee 6
                  i32.const 31
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 10
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    i32.const 13
                    i32.ne
                    br_if 1 (;@7;)
                    i32.const 10
                    local.set 6
                    local.get 3
                    i32.const 1
                    i32.add
                    local.get 3
                    local.get 3
                    i32.load8_u offset=1
                    i32.const 10
                    i32.eq
                    select
                    local.set 3
                    br 1 (;@7;)
                  end
                  local.get 6
                  i32.const 10
                  i32.sub
                  br_table 1 (;@6;) 0 (;@7;) 0 (;@7;) 1 (;@6;) 0 (;@7;)
                end
                local.get 7
                local.get 3
                i32.const 1
                i32.add
                local.tee 8
                i32.store offset=28
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          local.get 6
                          i32.ne
                          if  ;; label = @12
                            local.get 6
                            i32.const 92
                            i32.eq
                            br_if 1 (;@11;)
                            local.get 6
                            i32.const 36
                            i32.ne
                            br_if 2 (;@10;)
                            i32.const 36
                            local.set 6
                            local.get 10
                            br_if 8 (;@4;)
                            local.get 8
                            i32.load8_u
                            i32.const 123
                            i32.ne
                            br_if 8 (;@4;)
                            local.get 3
                            i32.const 2
                            i32.add
                            local.set 8
                            i32.const 36
                            local.set 1
                          end
                          i32.const -1
                          local.get 7
                          i32.const 4
                          i32.add
                          call $fn_60
                          local.tee 12
                          i64.const 25769803776
                          i64.eq
                          br_if 10 (;@1;)
                          drop
                          local.get 4
                          local.get 1
                          i32.store offset=16
                          local.get 4
                          i32.const -127
                          i32.store
                          local.get 4
                          local.get 12
                          i64.store offset=8
                          local.get 5
                          local.get 8
                          i32.store
                          i32.const 0
                          br 10 (;@1;)
                        end
                        i32.const 1
                        local.set 6
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 8
                                i32.load8_u
                                local.tee 9
                                i32.const 10
                                i32.sub
                                br_table 2 (;@12;) 3 (;@11;) 3 (;@11;) 1 (;@13;) 0 (;@14;)
                              end
                              local.get 9
                              i32.const 92
                              i32.eq
                              local.get 9
                              i32.const 34
                              i32.eq
                              i32.or
                              local.get 9
                              i32.const 39
                              i32.eq
                              i32.or
                              br_if 4 (;@9;)
                              local.get 9
                              br_if 2 (;@11;)
                              local.get 8
                              local.get 11
                              i32.ge_u
                              br_if 7 (;@6;)
                              local.get 7
                              local.get 3
                              i32.const 2
                              i32.add
                              i32.store offset=28
                              i32.const 0
                              local.set 6
                              br 9 (;@4;)
                            end
                            i32.const 2
                            i32.const 1
                            local.get 3
                            i32.load8_u offset=2
                            i32.const 10
                            i32.eq
                            select
                            local.set 6
                          end
                          local.get 7
                          local.get 3
                          local.get 6
                          i32.add
                          i32.const 1
                          i32.add
                          local.tee 3
                          i32.store offset=28
                          br 8 (;@3;)
                        end
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 9
                              i32.extend8_s
                              local.tee 6
                              i32.const 48
                              i32.sub
                              i32.const 255
                              i32.and
                              i32.const 9
                              i32.le_u
                              if  ;; label = @14
                                local.get 1
                                i32.const 96
                                i32.ne
                                if  ;; label = @15
                                  local.get 0
                                  i32.load offset=52
                                  i32.load8_u offset=106
                                  i32.const 1
                                  i32.and
                                  i32.eqz
                                  br_if 2 (;@13;)
                                end
                                local.get 1
                                i32.const 96
                                i32.eq
                                local.get 6
                                i32.const 48
                                i32.eq
                                if (result i32)  ;; label = @15
                                  local.get 3
                                  i32.load8_u offset=2
                                  i32.const 48
                                  i32.sub
                                  i32.const 255
                                  i32.and
                                  i32.const 10
                                  i32.ge_u
                                  br_if 10 (;@5;)
                                  i32.const 48
                                else
                                  local.get 6
                                end
                                i32.const 55
                                i32.gt_u
                                i32.or
                                br_if 2 (;@12;)
                                local.get 2
                                i32.eqz
                                br_if 12 (;@2;)
                                local.get 0
                                local.get 3
                                i32.const 16049
                                i32.const 0
                                call $via_QTS_Dump_122
                                br 12 (;@2;)
                              end
                              local.get 6
                              i32.const 0
                              i32.ge_s
                              br_if 0 (;@13;)
                              local.get 8
                              i32.const 6
                              local.get 7
                              call $fn_77
                              local.tee 6
                              i32.const 1114112
                              i32.ge_u
                              br_if 6 (;@7;)
                              local.get 7
                              local.get 7
                              i32.load
                              local.tee 3
                              i32.store offset=28
                              local.get 6
                              i32.const 2097150
                              i32.and
                              i32.const 8232
                              i32.eq
                              br_if 10 (;@3;)
                              br 9 (;@4;)
                            end
                            local.get 7
                            i32.const 28
                            i32.add
                            i32.const 1
                            call $via_QTS_Eval_232
                            local.tee 6
                            i32.const -1
                            i32.ne
                            br_if 1 (;@11;)
                          end
                          local.get 2
                          i32.eqz
                          br_if 9 (;@2;)
                          local.get 0
                          local.get 3
                          i32.const 12512
                          i32.const 0
                          call $via_QTS_Dump_122
                          br 9 (;@2;)
                        end
                        local.get 6
                        i32.const 0
                        i32.ge_s
                        br_if 6 (;@4;)
                        local.get 7
                        local.get 7
                        i32.load offset=28
                        i32.const 1
                        i32.add
                        i32.store offset=28
                        br 2 (;@8;)
                      end
                      local.get 6
                      i32.extend8_s
                      i32.const 0
                      i32.ge_s
                      br_if 5 (;@4;)
                      local.get 3
                      i32.const 6
                      local.get 7
                      call $fn_77
                      local.tee 6
                      i32.const 1114111
                      i32.gt_u
                      br_if 2 (;@7;)
                      local.get 7
                      local.get 7
                      i32.load
                      i32.store offset=28
                      br 5 (;@4;)
                    end
                    local.get 7
                    local.get 3
                    i32.const 2
                    i32.add
                    i32.store offset=28
                  end
                  local.get 9
                  local.set 6
                  br 3 (;@4;)
                end
                local.get 2
                i32.eqz
                br_if 4 (;@2;)
                local.get 0
                i32.const 16622
                i32.const 0
                call $via_QTS_Dump_27
                br 4 (;@2;)
              end
              local.get 2
              i32.eqz
              br_if 3 (;@2;)
              local.get 0
              i32.const 13296
              i32.const 0
              call $via_QTS_Dump_27
              br 3 (;@2;)
            end
            local.get 7
            local.get 3
            i32.const 2
            i32.add
            i32.store offset=28
            i32.const 0
            local.set 6
          end
          local.get 7
          i32.const 4
          i32.add
          local.get 6
          call $via_QTS_Dump_171
          br_if 1 (;@2;)
          local.get 7
          i32.load offset=28
          local.set 3
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 7
      i32.load offset=4
      i32.load offset=16
      local.tee 0
      i32.const 16
      i32.add
      local.get 7
      i32.load offset=8
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
      i32.const -1
    end
    local.get 7
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 465
  (func $fn_465 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load
        local.get 2
        i32.const 8
        i32.add
        i32.const 32
        call $fn_67
        br_if 0 (;@2;)
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 1
              local.tee 3
              local.get 0
              i32.load offset=48
              i32.ge_u
              br_if 0 (;@5;)
              local.get 1
              i32.const 1
              i32.add
              local.set 1
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 3
                        i32.load8_u
                        local.tee 4
                        i32.const 92
                        i32.sub
                        br_table 2 (;@8;) 3 (;@7;) 3 (;@7;) 3 (;@7;) 1 (;@9;) 0 (;@10;)
                      end
                      local.get 4
                      i32.const 36
                      i32.ne
                      br_if 2 (;@7;)
                      i32.const 36
                      local.set 5
                      local.get 1
                      i32.load8_u
                      i32.const 123
                      i32.ne
                      br_if 3 (;@6;)
                      local.get 3
                      i32.const 2
                      i32.add
                      local.set 1
                    end
                    i32.const -1
                    local.get 2
                    i32.const 8
                    i32.add
                    call $fn_60
                    local.tee 6
                    i64.const 25769803776
                    i64.eq
                    br_if 7 (;@1;)
                    drop
                    local.get 0
                    local.get 4
                    i32.store offset=24
                    local.get 0
                    i32.const -126
                    i32.store offset=8
                    local.get 0
                    local.get 1
                    i32.store offset=44
                    local.get 0
                    local.get 6
                    i64.store offset=16
                    i32.const 0
                    br 7 (;@1;)
                  end
                  local.get 2
                  i32.const 8
                  i32.add
                  i32.const 92
                  call $fn_53
                  br_if 5 (;@2;)
                  local.get 1
                  local.get 0
                  i32.load offset=48
                  i32.ge_u
                  br_if 2 (;@5;)
                  local.get 3
                  i32.const 2
                  i32.add
                  local.set 1
                  local.get 3
                  i32.load8_u offset=1
                  local.set 4
                end
                local.get 4
                i32.const 13
                i32.eq
                if  ;; label = @7
                  i32.const 10
                  local.set 5
                  local.get 1
                  local.get 1
                  i32.load8_u
                  i32.const 10
                  i32.eq
                  i32.add
                  local.set 1
                  br 1 (;@6;)
                end
                local.get 4
                i32.const 128
                i32.lt_u
                if  ;; label = @7
                  local.get 4
                  local.set 5
                  br 1 (;@6;)
                end
                local.get 1
                i32.const 1
                i32.sub
                local.tee 1
                i32.const 6
                local.get 2
                i32.const 4
                i32.add
                call $fn_77
                local.tee 5
                i32.const 1114111
                i32.gt_u
                br_if 3 (;@3;)
                local.get 2
                i32.load offset=4
                local.set 1
              end
              local.get 2
              i32.const 8
              i32.add
              local.get 5
              call $via_QTS_Dump_171
              i32.eqz
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
          end
          local.get 0
          i32.const 13296
          i32.const 0
          call $via_QTS_Dump_27
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.const 16622
        i32.const 0
        call $via_QTS_Dump_122
      end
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
      i32.const -1
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 466
  (func $fn_466 (type 4) (param i32) (result i32)
    (local i32)
    local.get 0
    local.get 0
    i32.load offset=72
    local.tee 1
    i32.const 1
    i32.sub
    local.get 1
    i32.or
    i32.store offset=72
    local.get 0
    i32.load
    local.tee 1
    i32.const 8
    i32.and
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 32
      i32.or
      i32.store
      i32.const -1
      return
    end
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    local.get 0
    i32.load offset=44
    local.tee 1
    i32.store offset=28
    local.get 0
    local.get 1
    i32.store offset=20
    local.get 0
    local.get 1
    local.get 0
    i32.load offset=48
    i32.add
    i32.store offset=16
    i32.const 0)
  ;; Function 467
  (func $fn_467 (type 24) (param i32 i32 i64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 2
      call $fn_40
      local.tee 2
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        i32.const -1
        local.set 16
        br 1 (;@1;)
      end
      i32.const -1
      local.set 16
      i32.const -1
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.const 1
        local.get 2
        i32.wrap_i64
        local.tee 7
        i32.load offset=4
        i32.const 2147483647
        i32.and
        local.tee 8
        local.get 8
        i32.const 1
        i32.le_u
        select
        i32.const 2
        i32.shl
        call $fn_39
        local.tee 15
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.set 4
        local.get 6
        i32.const 0
        i32.store
        loop  ;; label = @3
          local.get 5
          local.get 8
          i32.ge_s
          br_if 1 (;@2;)
          local.get 15
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.get 7
          local.get 6
          call $via_QTS_Dump_236
          i32.store
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 6
          i32.load
          local.set 5
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 0
      local.get 2
      call $fn_19
      local.get 4
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.set 8
      local.get 6
      i64.const 0
      i64.store offset=8
      local.get 6
      i64.const 0
      i64.store
      local.get 6
      local.get 8
      i32.store offset=20
      local.get 6
      i32.const 52
      i32.store offset=16
      i32.const -1
      local.set 8
      block  ;; label = @2
        local.get 6
        local.get 4
        i32.const 2
        i32.shl
        local.tee 7
        call $fn_203
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 3
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 5
            loop  ;; label = @5
              local.get 4
              local.get 5
              i32.eq
              br_if 2 (;@3;)
              local.get 5
              i32.const 2
              i32.shl
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              local.get 15
              i32.add
              i32.load
              i32.const 255
              i32.le_u
              br_if 0 (;@5;)
            end
          end
          local.get 6
          local.get 15
          local.get 4
          local.get 3
          i32.const 1
          i32.shr_u
          call $fn_615
          i32.const -1
          local.set 8
          local.get 6
          i32.load offset=12
          br_if 1 (;@2;)
          local.get 6
          i32.load offset=4
          local.tee 10
          i32.const 2
          i32.shr_u
          local.tee 8
          i32.const 1
          i32.sub
          local.set 14
          i32.const 0
          local.set 5
          local.get 6
          i32.load
          local.set 9
          loop  ;; label = @4
            block  ;; label = @5
              local.get 5
              local.get 8
              i32.lt_s
              if  ;; label = @6
                local.get 9
                local.get 5
                local.tee 4
                i32.const 2
                i32.shl
                i32.add
                i32.load
                call $fn_308
                i32.eqz
                br_if 1 (;@5;)
                loop  ;; label = @7
                  local.get 4
                  local.get 14
                  i32.eq
                  if  ;; label = @8
                    local.get 8
                    local.set 5
                    br 3 (;@5;)
                  end
                  local.get 9
                  local.get 4
                  i32.const 1
                  i32.add
                  local.tee 7
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.tee 11
                  call $fn_308
                  local.tee 12
                  if  ;; label = @8
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 4
                        local.get 5
                        i32.lt_s
                        br_if 0 (;@10;)
                        local.get 9
                        local.get 4
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 17
                        i32.load
                        local.tee 13
                        call $fn_308
                        local.get 12
                        i32.le_s
                        br_if 0 (;@10;)
                        local.get 17
                        local.get 13
                        i32.store offset=4
                        local.get 4
                        i32.const 1
                        i32.sub
                        local.set 4
                        br 1 (;@9;)
                      end
                    end
                    local.get 9
                    local.get 4
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 11
                    i32.store offset=4
                    local.get 7
                    local.set 4
                    br 1 (;@7;)
                  else
                    local.get 7
                    local.set 5
                    br 3 (;@5;)
                  end
                  unreachable
                end
                unreachable
              end
              local.get 3
              i32.const 1
              i32.and
              local.get 10
              i32.const 8
              i32.lt_u
              i32.or
              br_if 3 (;@2;)
              i32.const 1
              local.set 14
              i32.const 1
              local.set 3
              loop  ;; label = @6
                local.get 8
                local.get 14
                i32.eq
                if  ;; label = @7
                  local.get 3
                  local.set 8
                  br 5 (;@2;)
                else
                  local.get 9
                  local.get 14
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.tee 10
                  call $fn_308
                  local.set 5
                  local.get 3
                  local.set 4
                  block  ;; label = @8
                    block  ;; label = @9
                      loop  ;; label = @10
                        local.get 4
                        i32.const 0
                        i32.le_s
                        br_if 1 (;@9;)
                        local.get 9
                        local.get 4
                        i32.const 1
                        i32.sub
                        local.tee 4
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 17
                        i32.load
                        local.tee 7
                        call $fn_308
                        local.tee 11
                        if  ;; label = @11
                          local.get 5
                          local.get 11
                          i32.gt_s
                          i32.const 256
                          local.set 5
                          br_if 1 (;@10;)
                          br 2 (;@9;)
                        end
                      end
                      block  ;; label = @10
                        local.get 10
                        i32.const 4449
                        i32.sub
                        i32.const 20
                        i32.gt_u
                        local.get 7
                        i32.const 4352
                        i32.sub
                        i32.const 18
                        i32.gt_u
                        i32.or
                        i32.eqz
                        if  ;; label = @11
                          local.get 10
                          i32.const 28
                          i32.mul
                          local.get 7
                          i32.const 588
                          i32.mul
                          i32.add
                          i32.const 2639516
                          i32.sub
                          local.set 5
                          br 1 (;@10;)
                        end
                        block  ;; label = @11
                          local.get 7
                          i32.const 44032
                          i32.sub
                          local.tee 4
                          i32.const 11171
                          i32.gt_u
                          br_if 0 (;@11;)
                          local.get 4
                          i32.const 65535
                          i32.and
                          i32.const 28
                          i32.rem_u
                          local.get 10
                          i32.const 4519
                          i32.sub
                          local.tee 4
                          i32.const 27
                          i32.gt_u
                          i32.or
                          br_if 0 (;@11;)
                          local.get 4
                          local.get 7
                          i32.add
                          local.set 5
                          br 1 (;@10;)
                        end
                        i32.const 964
                        local.set 4
                        i32.const 0
                        local.set 11
                        loop  ;; label = @11
                          local.get 4
                          local.get 11
                          i32.lt_s
                          br_if 2 (;@9;)
                          local.get 6
                          i32.const 24
                          i32.add
                          local.get 4
                          local.get 11
                          i32.add
                          local.tee 13
                          i32.const -2
                          i32.and
                          i32.load16_u offset=69104
                          local.tee 5
                          i32.const 6
                          i32.shr_u
                          local.tee 18
                          i32.const 2
                          i32.shl
                          i32.load offset=54336
                          local.tee 12
                          i32.const 14
                          i32.shr_u
                          local.tee 19
                          local.get 5
                          i32.const 63
                          i32.and
                          i32.add
                          local.tee 5
                          local.get 18
                          local.get 19
                          local.get 12
                          i32.const 7
                          i32.shr_u
                          i32.const 127
                          i32.and
                          local.get 12
                          i32.const 1
                          i32.shr_u
                          i32.const 63
                          i32.and
                          call $fn_614
                          drop
                          local.get 13
                          i32.const 1
                          i32.shr_u
                          local.set 12
                          local.get 10
                          local.get 6
                          i32.load offset=28
                          i32.sub
                          local.get 7
                          local.get 6
                          i32.load offset=24
                          local.tee 13
                          i32.sub
                          local.get 7
                          local.get 13
                          i32.eq
                          select
                          local.tee 13
                          i32.const 0
                          i32.lt_s
                          if  ;; label = @12
                            local.get 12
                            i32.const 1
                            i32.sub
                            local.set 4
                            br 1 (;@11;)
                          end
                          local.get 13
                          if  ;; label = @12
                            local.get 12
                            i32.const 1
                            i32.add
                            local.set 11
                            br 1 (;@11;)
                          end
                        end
                        local.get 5
                        i32.eqz
                        br_if 1 (;@9;)
                      end
                      local.get 17
                      local.get 5
                      i32.store
                      br 1 (;@8;)
                    end
                    local.get 9
                    local.get 3
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 10
                    i32.store
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 3
                  end
                  local.get 14
                  i32.const 1
                  i32.add
                  local.set 14
                  br 1 (;@6;)
                end
                unreachable
              end
              unreachable
            end
            local.get 5
            i32.const 1
            i32.add
            local.set 5
            br 0 (;@4;)
          end
          unreachable
        end
        local.get 6
        i32.load
        local.set 9
        local.get 7
        if  ;; label = @3
          local.get 9
          local.get 15
          local.get 7
          memory.copy
        end
        local.get 4
        local.set 8
      end
      local.get 0
      i32.load offset=16
      local.tee 0
      i32.const 16
      i32.add
      local.get 15
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
      local.get 8
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 9
      i32.store
      local.get 8
      local.set 16
    end
    local.get 6
    i32.const 32
    i32.add
    global.set 0
    local.get 16)
  ;; Function 468
  (func $fn_468 (type 87) (param i32 i32 i64 i32 i32 i64 i64 i64 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 14
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 7
        i64.const -4294967296
        i64.and
        i64.const -30064771072
        i64.ne
        if  ;; label = @3
          local.get 0
          i32.const 13321
          i32.const 0
          call $fn_22
          br 1 (;@2;)
        end
        local.get 3
        i32.load offset=4
        i32.const 31
        i32.shr_u
        local.set 17
        block (result i32)  ;; label = @3
          local.get 8
          if  ;; label = @4
            local.get 8
            i32.load offset=4
            local.get 8
            i32.load
            i32.sub
            local.get 17
            i32.shr_s
            br 1 (;@3;)
          end
          local.get 14
          i32.const 0
          i32.store offset=12
          local.get 5
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.ne
          if  ;; label = @4
            local.get 0
            local.get 14
            i32.const 12
            i32.add
            local.get 5
            call $fn_219
            br_if 2 (;@2;)
          end
          local.get 0
          local.get 14
          i32.const 8
          i32.add
          local.get 2
          call $fn_219
          br_if 1 (;@2;)
          local.get 14
          i32.load offset=12
          local.set 9
          local.get 14
          i32.load offset=8
        end
        local.set 10
        local.get 3
        i32.const 16
        i32.add
        local.set 19
        local.get 6
        i64.const -4294967296
        i64.and
        local.set 23
        local.get 4
        local.get 10
        i32.add
        local.set 20
        local.get 7
        i32.wrap_i64
        local.tee 13
        i32.const 16
        i32.add
        local.set 16
        local.get 13
        i32.load offset=4
        i32.const 2147483647
        i32.and
        local.set 21
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 13
              i32.const 36
              local.get 11
              call $fn_109
              local.tee 15
              i32.const 0
              i32.lt_s
              br_if 0 (;@5;)
              local.get 15
              i32.const 1
              i32.add
              local.tee 10
              local.get 21
              i32.ge_u
              br_if 0 (;@5;)
              local.get 1
              local.get 13
              local.get 11
              local.get 15
              call $fn_76
              drop
              local.get 15
              i32.const 2
              i32.add
              local.set 11
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block (result i32)  ;; label = @11
                          local.get 13
                          i32.load offset=4
                          i32.const 0
                          i32.ge_s
                          local.tee 18
                          i32.eqz
                          if  ;; label = @12
                            local.get 16
                            local.get 10
                            i32.const 1
                            i32.shl
                            i32.add
                            i32.load16_u
                            br 1 (;@11;)
                          end
                          local.get 10
                          local.get 16
                          i32.add
                          i32.load8_u
                        end
                        local.tee 10
                        i32.const 36
                        i32.sub
                        br_table 0 (;@10;) 4 (;@6;) 1 (;@9;) 2 (;@8;) 3 (;@7;)
                      end
                      local.get 1
                      i32.const 36
                      call $fn_53
                      drop
                      br 6 (;@3;)
                    end
                    local.get 8
                    if  ;; label = @9
                      local.get 1
                      local.get 3
                      local.get 4
                      local.get 20
                      call $fn_76
                      drop
                      br 6 (;@3;)
                    end
                    local.get 1
                    local.get 2
                    call $fn_140
                    br_if 6 (;@2;)
                    br 5 (;@3;)
                  end
                  local.get 1
                  local.get 3
                  local.get 20
                  local.get 3
                  i32.load offset=4
                  i32.const 2147483647
                  i32.and
                  call $fn_76
                  drop
                  br 4 (;@3;)
                end
                local.get 10
                i32.const 96
                i32.eq
                br_if 2 (;@4;)
              end
              block  ;; label = @6
                local.get 10
                i32.const 48
                i32.sub
                local.tee 12
                i32.const 9
                i32.le_u
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 11
                    local.get 21
                    i32.ge_u
                    br_if 0 (;@8;)
                    block (result i32)  ;; label = @9
                      local.get 18
                      i32.eqz
                      if  ;; label = @10
                        local.get 16
                        local.get 11
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.load16_u
                        br 1 (;@9;)
                      end
                      local.get 11
                      local.get 16
                      i32.add
                      i32.load8_u
                    end
                    local.tee 10
                    i32.const 48
                    i32.sub
                    i32.const 9
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 15
                    i32.const 3
                    i32.add
                    local.get 11
                    local.get 10
                    local.get 12
                    i32.const 10
                    i32.mul
                    i32.add
                    local.tee 11
                    i32.const 48
                    i32.gt_u
                    local.get 11
                    i32.const 48
                    i32.sub
                    local.tee 10
                    local.get 9
                    i32.lt_u
                    i32.and
                    local.tee 18
                    select
                    local.set 11
                    local.get 10
                    local.get 12
                    local.get 18
                    select
                    local.set 12
                  end
                  local.get 12
                  i32.eqz
                  local.get 9
                  local.get 12
                  i32.le_u
                  i32.or
                  br_if 1 (;@6;)
                  local.get 8
                  if  ;; label = @8
                    local.get 8
                    local.get 12
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 10
                    i32.load
                    local.tee 12
                    i32.eqz
                    br_if 5 (;@3;)
                    local.get 10
                    i32.load offset=4
                    local.tee 10
                    i32.eqz
                    br_if 5 (;@3;)
                    local.get 1
                    local.get 3
                    local.get 12
                    local.get 19
                    i32.sub
                    local.get 17
                    i32.shr_s
                    local.get 10
                    local.get 19
                    i32.sub
                    local.get 17
                    i32.shr_s
                    call $fn_76
                    drop
                    br 5 (;@3;)
                  end
                  i32.const -1
                  local.set 10
                  local.get 0
                  local.get 5
                  local.get 12
                  i64.extend_i32_u
                  call $via_QTS_Dump_114
                  local.tee 7
                  i64.const -4294967296
                  i64.and
                  local.tee 22
                  i64.const 12884901888
                  i64.eq
                  br_if 4 (;@3;)
                  local.get 22
                  i64.const 25769803776
                  i64.eq
                  br_if 6 (;@1;)
                  local.get 1
                  local.get 7
                  call $via_QTS_Dump_173
                  i32.eqz
                  br_if 4 (;@3;)
                  br 6 (;@1;)
                end
                local.get 10
                i32.const 60
                i32.ne
                local.get 23
                i64.const 12884901888
                i64.eq
                i32.or
                br_if 0 (;@6;)
                local.get 13
                i32.const 62
                local.get 11
                call $fn_109
                local.tee 12
                i32.const 0
                i32.lt_s
                br_if 0 (;@6;)
                i32.const -1
                local.set 10
                local.get 0
                local.get 13
                local.get 11
                local.get 12
                call $via_QTS_Dump_145
                local.tee 7
                i64.const 25769803776
                i64.eq
                br_if 5 (;@1;)
                local.get 0
                local.get 6
                local.get 7
                call $fn_80
                local.tee 7
                i64.const -4294967296
                i64.and
                local.tee 22
                i64.const 12884901888
                i64.ne
                if  ;; label = @7
                  local.get 22
                  i64.const 25769803776
                  i64.eq
                  br_if 6 (;@1;)
                  local.get 1
                  local.get 7
                  call $via_QTS_Dump_173
                  br_if 6 (;@1;)
                end
                local.get 12
                i32.const 1
                i32.add
                local.set 11
                br 3 (;@3;)
              end
              local.get 1
              local.get 13
              local.get 15
              local.get 11
              call $fn_76
              drop
              br 2 (;@3;)
            end
            local.get 1
            local.get 13
            local.get 11
            local.get 13
            i32.load offset=4
            i32.const 2147483647
            i32.and
            call $fn_76
            drop
            i32.const 0
            local.set 10
            br 3 (;@1;)
          end
          local.get 1
          local.get 3
          i32.const 0
          local.get 4
          call $fn_76
          drop
          br 0 (;@3;)
        end
        unreachable
      end
      i32.const -1
      local.set 10
    end
    local.get 14
    i32.const 16
    i32.add
    global.set 0
    local.get 10)
  ;; Function 469
  (func $fn_469 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 4
      i32.const 12
      i32.add
      local.get 0
      local.get 1
      call $fn_617
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      i32.const -1073741824
      i32.and
      i32.const 1073741824
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=12
      i64.load32_u
      i64.const -4294967296
      i64.or
      local.get 2
      local.get 3
      call $fn_422
      local.set 5
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 470
  (func $fn_470 (type 11) (param i32 i64) (result i32)
    (local i64 i64)
    local.get 1
    i64.const -4294967296
    i64.lt_u
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    local.get 1
    i32.const 227
    local.get 1
    i32.const 0
    call $fn_24
    local.tee 2
    i64.const -4294967296
    i64.and
    local.tee 3
    i64.const 12884901888
    i64.ne
    if  ;; label = @1
      local.get 3
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        i32.const -1
        return
      end
      local.get 0
      local.get 2
      call $fn_45
      return
    end
    local.get 1
    i32.wrap_i64
    i32.load16_u offset=6
    i32.const 18
    i32.eq)
  ;; Function 471
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_471 (type 3) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block (result i32)  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=8
      i32.ne
      if  ;; label = @2
        local.get 2
        local.get 1
        i32.store
        local.get 0
        i32.const 23856
        local.get 2
        call $via_QTS_Dump_27
        i32.const -1
        br 1 (;@1;)
      end
      local.get 0
      call $via_QTS_Dump_170
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 472
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_472 (type 34) (param i32) (result i64)
    (local i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load
    local.set 2
    block  ;; label = @1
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
                            local.get 0
                            i32.load offset=8
                            local.tee 1
                            i32.const 128
                            i32.add
                            br_table 2 (;@10;) 1 (;@11;) 5 (;@7;) 3 (;@9;) 0 (;@12;)
                          end
                          local.get 1
                          i32.const -86
                          i32.eq
                          br_if 3 (;@8;)
                          local.get 1
                          i32.const 91
                          i32.ne
                          if  ;; label = @12
                            local.get 1
                            i32.const 123
                            i32.ne
                            br_if 5 (;@7;)
                            local.get 0
                            call $via_QTS_Dump_170
                            br_if 6 (;@6;)
                            i64.const 25769803776
                            local.set 5
                            local.get 2
                            call $fn_103
                            local.tee 6
                            i64.const 25769803776
                            i64.eq
                            br_if 10 (;@2;)
                            block  ;; label = @13
                              local.get 0
                              i32.load offset=8
                              local.tee 1
                              i32.const 125
                              i32.eq
                              br_if 0 (;@13;)
                              loop  ;; label = @14
                                block  ;; label = @15
                                  local.get 1
                                  i32.const -127
                                  i32.eq
                                  if  ;; label = @16
                                    local.get 2
                                    local.get 0
                                    i64.load offset=16
                                    call $fn_49
                                    local.tee 1
                                    br_if 1 (;@15;)
                                    br 13 (;@3;)
                                  end
                                  local.get 1
                                  i32.const -125
                                  i32.ne
                                  br_if 10 (;@5;)
                                  local.get 0
                                  i32.load offset=64
                                  i32.eqz
                                  br_if 10 (;@5;)
                                  local.get 2
                                  local.get 0
                                  i32.load offset=16
                                  call $fn_32
                                  local.set 1
                                end
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 0
                                    call $via_QTS_Dump_170
                                    br_if 0 (;@16;)
                                    local.get 0
                                    i32.const 58
                                    call $via_QTS_Dump_471
                                    br_if 0 (;@16;)
                                    local.get 0
                                    call $via_QTS_Dump_472
                                    local.tee 5
                                    i64.const -4294967296
                                    i64.and
                                    i64.const 25769803776
                                    i64.ne
                                    br_if 1 (;@15;)
                                  end
                                  local.get 2
                                  local.get 1
                                  call $fn_25
                                  br 12 (;@3;)
                                end
                                local.get 2
                                local.get 6
                                local.get 1
                                local.get 5
                                i32.const 7
                                call $fn_30
                                local.get 2
                                local.get 1
                                call $fn_25
                                i32.const 0
                                i32.lt_s
                                br_if 11 (;@3;)
                                local.get 0
                                i32.load offset=8
                                i32.const 44
                                i32.ne
                                br_if 1 (;@13;)
                                local.get 0
                                call $via_QTS_Dump_170
                                br_if 11 (;@3;)
                                local.get 0
                                i32.load offset=64
                                i32.eqz
                                local.get 0
                                i32.load offset=8
                                local.tee 1
                                i32.const 125
                                i32.ne
                                i32.or
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 6
                            local.set 5
                            local.get 0
                            i32.const 125
                            call $via_QTS_Dump_471
                            br_if 10 (;@2;)
                            br 11 (;@1;)
                          end
                          local.get 0
                          call $via_QTS_Dump_170
                          br_if 5 (;@6;)
                          i64.const 25769803776
                          local.set 5
                          local.get 2
                          call $fn_66
                          local.tee 6
                          i64.const 25769803776
                          i64.eq
                          br_if 9 (;@2;)
                          block  ;; label = @12
                            local.get 0
                            i32.load offset=8
                            i32.const 93
                            i32.eq
                            br_if 0 (;@12;)
                            i32.const 0
                            local.set 1
                            loop  ;; label = @13
                              local.get 0
                              call $via_QTS_Dump_472
                              local.tee 5
                              i64.const -4294967296
                              i64.and
                              i64.const 25769803776
                              i64.eq
                              br_if 9 (;@4;)
                              local.get 2
                              local.get 6
                              local.get 1
                              local.get 5
                              i32.const 7
                              call $fn_196
                              i32.const 0
                              i32.lt_s
                              br_if 9 (;@4;)
                              local.get 0
                              i32.load offset=8
                              i32.const 44
                              i32.ne
                              br_if 1 (;@12;)
                              local.get 0
                              call $via_QTS_Dump_170
                              br_if 9 (;@4;)
                              local.get 1
                              i32.const 1
                              i32.add
                              local.set 1
                              local.get 0
                              i32.load offset=64
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 0
                              i32.load offset=8
                              i32.const 93
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 6
                          local.set 5
                          local.get 0
                          i32.const 93
                          call $via_QTS_Dump_471
                          br_if 9 (;@2;)
                          br 10 (;@1;)
                        end
                        local.get 0
                        i64.load offset=16
                        local.tee 5
                        i64.const -38654705664
                        i64.ge_u
                        if  ;; label = @11
                          local.get 5
                          i32.wrap_i64
                          local.tee 1
                          local.get 1
                          i32.load
                          i32.const 1
                          i32.add
                          i32.store
                        end
                        local.get 0
                        call $via_QTS_Dump_170
                        br_if 8 (;@2;)
                        br 9 (;@1;)
                      end
                      local.get 0
                      i64.load offset=16
                      local.set 5
                      local.get 0
                      call $via_QTS_Dump_170
                      br_if 7 (;@2;)
                      br 8 (;@1;)
                    end
                    i64.const 8589934592
                    local.set 5
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load offset=16
                              local.tee 1
                              i32.const 1
                              i32.sub
                              br_table 4 (;@9;) 1 (;@12;) 1 (;@12;) 0 (;@13;)
                            end
                            local.get 1
                            i32.const 146
                            i32.sub
                            br_table 2 (;@10;) 5 (;@7;) 1 (;@11;) 5 (;@7;)
                          end
                          local.get 1
                          i32.const 3
                          i32.eq
                          i64.extend_i32_u
                          i64.const 4294967296
                          i64.or
                          local.set 5
                          br 2 (;@9;)
                        end
                        local.get 0
                        i32.load offset=64
                        i32.eqz
                        br_if 3 (;@7;)
                        i64.const -42949672960
                        local.set 5
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.load offset=64
                      i32.eqz
                      br_if 2 (;@7;)
                      i64.const -2251842763358208
                      local.set 5
                    end
                    local.get 0
                    call $via_QTS_Dump_170
                    br_if 6 (;@2;)
                    br 7 (;@1;)
                  end
                  local.get 0
                  i32.const 5008
                  i32.const 0
                  call $via_QTS_Dump_27
                  br 1 (;@6;)
                end
                local.get 0
                i32.load offset=44
                local.set 1
                local.get 3
                local.get 0
                i32.load offset=12
                local.tee 4
                i32.store offset=4
                local.get 3
                local.get 1
                local.get 4
                i32.sub
                i32.store
                local.get 0
                i32.const 23425
                local.get 3
                call $via_QTS_Dump_27
              end
              i64.const 8589934592
              local.set 5
              br 3 (;@2;)
            end
            local.get 0
            i32.const 14970
            i32.const 0
            call $via_QTS_Dump_27
            br 1 (;@3;)
          end
          local.get 6
          local.set 5
          br 1 (;@2;)
        end
        local.get 6
        local.set 5
      end
      local.get 2
      local.get 5
      call $fn_19
      i64.const 25769803776
      local.set 5
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 473
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_473 (type 71) (param i32 i32 i64 i64) (result i32)
    (local i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 15
    global.set 0
    local.get 15
    local.get 2
    i64.store offset=8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 15
                  local.get 0
                  i32.load offset=16
                  i32.load offset=128
                  i32.lt_u
                  if  ;; label = @8
                    local.get 0
                    call $fn_116
                    br 1 (;@7;)
                  end
                  local.get 2
                  i64.const -4294967296
                  i64.lt_u
                  br_if 1 (;@6;)
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 2
                            i32.wrap_i64
                            local.tee 14
                            i32.load16_u offset=6
                            local.tee 16
                            i32.const 4
                            i32.sub
                            br_table 1 (;@11;) 0 (;@12;) 3 (;@9;) 2 (;@10;)
                          end
                          local.get 0
                          local.get 2
                          call $fn_64
                          local.tee 2
                          i64.const -4294967296
                          i64.and
                          i64.const 25769803776
                          i64.ne
                          br_if 5 (;@6;)
                          br 4 (;@7;)
                        end
                        local.get 0
                        local.get 2
                        call $fn_134
                        local.tee 2
                        i64.const -4294967296
                        i64.and
                        i64.const 25769803776
                        i64.ne
                        br_if 4 (;@6;)
                        br 3 (;@7;)
                      end
                      local.get 16
                      i32.const 34
                      i32.ne
                      br_if 1 (;@8;)
                    end
                    local.get 14
                    i64.load offset=32
                    local.tee 5
                    i64.const -38654705664
                    i64.ge_u
                    if  ;; label = @9
                      local.get 5
                      i32.wrap_i64
                      local.tee 14
                      local.get 14
                      i32.load
                      i32.const 1
                      i32.add
                      i32.store
                    end
                    local.get 0
                    local.get 2
                    call $fn_19
                    br 3 (;@5;)
                  end
                  i64.const 12884901888
                  local.set 8
                  block  ;; label = @8
                    local.get 0
                    local.get 1
                    i64.load offset=8
                    i32.const 1
                    local.get 15
                    i32.const 8
                    i32.add
                    call $via_QTS_Dump_496
                    local.tee 5
                    i64.const 30064771072
                    i64.and
                    i64.const 25769803776
                    i64.eq
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 5
                    call $fn_45
                    if  ;; label = @9
                      local.get 0
                      i32.const 16695
                      i32.const 0
                      call $fn_22
                      br 1 (;@8;)
                    end
                    local.get 3
                    i64.const -38654705664
                    i64.ge_u
                    if  ;; label = @9
                      local.get 3
                      i32.wrap_i64
                      local.tee 14
                      local.get 14
                      i32.load
                      i32.const 1
                      i32.add
                      i32.store
                    end
                    local.get 1
                    i64.load offset=24
                    local.tee 5
                    i64.const -38654705664
                    i64.ge_u
                    if  ;; label = @9
                      local.get 5
                      i32.wrap_i64
                      local.tee 14
                      local.get 14
                      i32.load
                      i32.const 1
                      i32.add
                      i32.store
                    end
                    local.get 0
                    local.get 3
                    local.get 5
                    call $fn_279
                    local.tee 5
                    i64.const -4294967296
                    i64.and
                    i64.const 25769803776
                    i64.eq
                    if  ;; label = @9
                      i64.const 12884901888
                      local.set 7
                      i64.const 12884901888
                      local.set 4
                      i64.const 12884901888
                      local.set 9
                      br 7 (;@2;)
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i64.load offset=24
                          local.tee 4
                          i64.const -4294967296
                          i64.and
                          i64.const -30064771072
                          i64.eq
                          if  ;; label = @12
                            local.get 4
                            i32.wrap_i64
                            i32.load offset=4
                            i32.const 2147483647
                            i32.and
                            i32.eqz
                            br_if 1 (;@11;)
                          end
                          local.get 5
                          i64.const -38654705664
                          i64.ge_u
                          if  ;; label = @12
                            local.get 5
                            i32.wrap_i64
                            local.tee 14
                            local.get 14
                            i32.load
                            i32.const 1
                            i32.add
                            i32.store
                          end
                          local.get 0
                          i32.const 24670
                          local.get 5
                          i32.const 24671
                          call $fn_198
                          local.tee 9
                          i64.const 25769803776
                          i64.eq
                          if  ;; label = @12
                            i64.const 12884901888
                            local.set 7
                            i64.const 12884901888
                            local.set 4
                            i64.const 25769803776
                            local.set 9
                            br 10 (;@2;)
                          end
                          local.get 0
                          i32.const 24126
                          call $fn_200
                          local.tee 7
                          i64.const 25769803776
                          i64.ne
                          br_if 1 (;@10;)
                          i64.const 25769803776
                          local.set 7
                          br 2 (;@9;)
                        end
                        local.get 1
                        i64.load offset=32
                        local.tee 7
                        i64.const -38654705664
                        i64.ge_u
                        if  ;; label = @11
                          local.get 7
                          i32.wrap_i64
                          local.tee 14
                          local.get 14
                          i32.load
                          i32.const 2
                          i32.add
                          i32.store
                        end
                        local.get 7
                        local.set 9
                      end
                      local.get 0
                      local.get 0
                      local.get 1
                      i64.load offset=8
                      i32.const 1
                      local.get 15
                      i32.const 8
                      i32.add
                      i32.const 0
                      call $via_QTS_Dump_495
                      call $via_QTS_Dump_271
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 2
                      call $via_QTS_Dump_213
                      local.tee 14
                      i32.const 0
                      i32.lt_s
                      br_if 0 (;@9;)
                      block  ;; label = @10
                        local.get 14
                        if  ;; label = @11
                          local.get 0
                          local.get 15
                          local.get 2
                          call $fn_56
                          br_if 2 (;@9;)
                          local.get 1
                          i32.load offset=40
                          i32.const 91
                          call $fn_53
                          drop
                          local.get 15
                          i64.load
                          local.tee 10
                          i64.const 0
                          local.get 10
                          i64.const 0
                          i64.gt_s
                          select
                          local.set 12
                          block  ;; label = @12
                            loop  ;; label = @13
                              local.get 6
                              local.get 12
                              i64.eq
                              br_if 1 (;@12;)
                              local.get 1
                              i32.load offset=40
                              local.set 14
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 6
                                  i64.eqz
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 14
                                    i32.const 44
                                    call $fn_53
                                    drop
                                    local.get 1
                                    i32.load offset=40
                                    local.get 9
                                    call $fn_140
                                    drop
                                    local.get 0
                                    local.get 2
                                    local.get 6
                                    call $via_QTS_Dump_114
                                    local.tee 11
                                    i64.const -4294967296
                                    i64.and
                                    i64.const 25769803776
                                    i64.eq
                                    br_if 7 (;@9;)
                                    local.get 6
                                    i64.const 2147483648
                                    i64.ge_u
                                    br_if 1 (;@15;)
                                    local.get 6
                                    local.set 4
                                    br 2 (;@14;)
                                  end
                                  local.get 14
                                  local.get 9
                                  call $fn_140
                                  drop
                                  i64.const 0
                                  local.set 4
                                  local.get 0
                                  local.get 2
                                  i64.const 0
                                  call $fn_80
                                  local.tee 11
                                  i64.const -4294967296
                                  i64.and
                                  i64.const 25769803776
                                  i64.eq
                                  br_if 6 (;@9;)
                                  br 1 (;@14;)
                                end
                                i64.const -42949672960
                                local.get 6
                                f64.convert_i64_u
                                i64.reinterpret_f64
                                local.tee 4
                                i64.const 9221120279990763520
                                i64.sub
                                local.get 4
                                i64.const 9218868437227405312
                                i64.gt_u
                                select
                                local.set 4
                              end
                              local.get 0
                              local.get 4
                              call $fn_64
                              local.tee 4
                              i64.const -4294967296
                              i64.and
                              i64.const 25769803776
                              i64.eq
                              br_if 11 (;@2;)
                              local.get 0
                              local.get 1
                              local.get 2
                              local.get 11
                              local.get 4
                              call $via_QTS_Dump_474
                              local.set 11
                              local.get 0
                              local.get 4
                              call $fn_19
                              local.get 11
                              i64.const -4294967296
                              i64.and
                              local.tee 13
                              i64.const 25769803776
                              i64.eq
                              br_if 4 (;@9;)
                              local.get 6
                              i64.const 1
                              i64.add
                              local.set 6
                              i64.const 12884901888
                              local.set 4
                              local.get 0
                              local.get 1
                              i64.const 8589934592
                              local.get 11
                              local.get 13
                              i64.const 12884901888
                              i64.eq
                              select
                              local.get 5
                              call $via_QTS_Dump_473
                              i32.eqz
                              br_if 0 (;@13;)
                            end
                            br 10 (;@2;)
                          end
                          block  ;; label = @12
                            local.get 10
                            i64.const 0
                            i64.le_s
                            br_if 0 (;@12;)
                            local.get 1
                            i64.load offset=24
                            local.tee 4
                            i64.const -4294967296
                            i64.and
                            i64.const -30064771072
                            i64.eq
                            if  ;; label = @13
                              local.get 4
                              i32.wrap_i64
                              i32.load offset=4
                              i32.const 2147483647
                              i32.and
                              i32.eqz
                              br_if 1 (;@12;)
                            end
                            local.get 1
                            i32.load offset=40
                            i32.const 10
                            call $fn_53
                            drop
                            local.get 1
                            i32.load offset=40
                            local.get 3
                            call $fn_140
                            drop
                          end
                          local.get 1
                          i32.load offset=40
                          i32.const 93
                          call $fn_53
                          drop
                          i64.const 12884901888
                          local.set 4
                          br 1 (;@10;)
                        end
                        block  ;; label = @11
                          local.get 1
                          i64.load offset=16
                          local.tee 8
                          i64.const -4294967296
                          i64.and
                          local.tee 6
                          i64.const 12884901888
                          i64.ne
                          if  ;; label = @12
                            local.get 8
                            i64.const -38654705664
                            i64.lt_u
                            br_if 1 (;@11;)
                            local.get 8
                            i32.wrap_i64
                            local.tee 14
                            local.get 14
                            i32.load
                            i32.const 1
                            i32.add
                            i32.store
                            br 1 (;@11;)
                          end
                          local.get 0
                          local.get 2
                          i32.const 17
                          i32.const 0
                          call $via_QTS_Dump_311
                          local.tee 8
                          i64.const -4294967296
                          i64.and
                          local.set 6
                        end
                        i64.const 12884901888
                        local.set 4
                        local.get 6
                        i64.const 25769803776
                        i64.eq
                        br_if 8 (;@2;)
                        local.get 0
                        local.get 15
                        local.get 8
                        call $fn_56
                        br_if 8 (;@2;)
                        local.get 1
                        i32.load offset=40
                        i32.const 123
                        call $fn_53
                        drop
                        i64.const 0
                        local.set 6
                        local.get 15
                        i64.load
                        local.tee 4
                        i64.const 0
                        local.get 4
                        i64.const 0
                        i64.gt_s
                        select
                        local.set 11
                        i32.const 0
                        local.set 14
                        i64.const 12884901888
                        local.set 4
                        loop  ;; label = @11
                          local.get 6
                          local.get 11
                          i64.ne
                          if  ;; label = @12
                            local.get 0
                            local.get 4
                            call $fn_19
                            local.get 0
                            local.get 8
                            local.get 6
                            call $via_QTS_Dump_114
                            local.tee 4
                            i64.const -4294967296
                            i64.and
                            i64.const 25769803776
                            i64.eq
                            br_if 10 (;@2;)
                            local.get 4
                            i64.const -38654705664
                            i64.ge_u
                            if  ;; label = @13
                              local.get 4
                              i32.wrap_i64
                              local.tee 16
                              local.get 16
                              i32.load
                              i32.const 1
                              i32.add
                              i32.store
                            end
                            local.get 0
                            local.get 2
                            local.get 4
                            call $fn_80
                            local.tee 10
                            i64.const -4294967296
                            i64.and
                            i64.const 25769803776
                            i64.eq
                            br_if 10 (;@2;)
                            local.get 0
                            local.get 1
                            local.get 2
                            local.get 10
                            local.get 4
                            call $via_QTS_Dump_474
                            local.tee 10
                            i64.const -4294967296
                            i64.and
                            local.tee 12
                            i64.const 12884901888
                            i64.ne
                            if  ;; label = @13
                              local.get 12
                              i64.const 25769803776
                              i64.eq
                              br_if 11 (;@2;)
                              local.get 14
                              if  ;; label = @14
                                local.get 1
                                i32.load offset=40
                                i32.const 44
                                call $fn_53
                                drop
                              end
                              local.get 1
                              i32.load offset=40
                              local.get 9
                              call $fn_140
                              drop
                              local.get 0
                              local.get 1
                              i32.load offset=40
                              local.get 4
                              call $via_QTS_Dump_623
                              if  ;; label = @14
                                local.get 0
                                local.get 10
                                call $fn_19
                                br 12 (;@2;)
                              end
                              local.get 1
                              i32.load offset=40
                              i32.const 58
                              call $fn_53
                              drop
                              local.get 1
                              i32.load offset=40
                              local.get 7
                              call $fn_140
                              drop
                              i32.const 1
                              local.set 14
                              local.get 0
                              local.get 1
                              local.get 10
                              local.get 5
                              call $via_QTS_Dump_473
                              br_if 11 (;@2;)
                            end
                            local.get 6
                            i64.const 1
                            i64.add
                            local.set 6
                            br 1 (;@11;)
                          end
                        end
                        block  ;; label = @11
                          local.get 14
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 1
                          i64.load offset=24
                          local.tee 6
                          i64.const -4294967296
                          i64.and
                          i64.const -30064771072
                          i64.eq
                          if  ;; label = @12
                            local.get 6
                            i32.wrap_i64
                            i32.load offset=4
                            i32.const 2147483647
                            i32.and
                            i32.eqz
                            br_if 1 (;@11;)
                          end
                          local.get 1
                          i32.load offset=40
                          i32.const 10
                          call $fn_53
                          drop
                          local.get 1
                          i32.load offset=40
                          local.get 3
                          call $fn_140
                          drop
                        end
                        local.get 1
                        i32.load offset=40
                        i32.const 125
                        call $fn_53
                        drop
                      end
                      i32.const 0
                      local.set 14
                      local.get 0
                      local.get 0
                      local.get 1
                      i64.load offset=8
                      local.get 0
                      local.get 0
                      i32.const 0
                      call $via_QTS_Dump_665
                      call $via_QTS_Dump_271
                      br_if 7 (;@2;)
                      local.get 0
                      local.get 2
                      call $fn_19
                      local.get 0
                      local.get 8
                      call $fn_19
                      local.get 0
                      local.get 9
                      call $fn_19
                      local.get 0
                      local.get 7
                      call $fn_19
                      local.get 0
                      local.get 5
                      call $fn_19
                      local.get 0
                      local.get 4
                      call $fn_19
                      br 8 (;@1;)
                    end
                    i64.const 12884901888
                    local.set 4
                    br 6 (;@2;)
                  end
                  i64.const 12884901888
                  local.set 7
                  br 4 (;@3;)
                end
                i64.const 12884901888
                local.set 7
                br 2 (;@4;)
              end
              local.get 2
              local.set 5
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      i32.const 8
                      local.get 5
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      local.tee 14
                      local.get 14
                      i32.const 8
                      i32.sub
                      i32.const -17
                      i32.lt_u
                      select
                      i32.const 9
                      i32.add
                      br_table 3 (;@6;) 4 (;@5;) 0 (;@9;) 0 (;@9;) 4 (;@5;) 4 (;@5;) 4 (;@5;) 4 (;@5;) 4 (;@5;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 4 (;@5;) 4 (;@5;) 4 (;@5;) 4 (;@5;) 3 (;@6;) 1 (;@8;) 4 (;@5;)
                    end
                    local.get 0
                    local.get 1
                    i32.load offset=40
                    local.get 5
                    call $via_QTS_Dump_623
                    local.set 14
                    local.get 0
                    local.get 5
                    call $fn_19
                    br 7 (;@1;)
                  end
                  i64.const 8589934592
                  local.get 5
                  i64.const 2251756864012287
                  local.get 5
                  i64.sub
                  i64.const 9218868437227405312
                  i64.and
                  i64.eqz
                  select
                  local.set 5
                end
                local.get 1
                i32.load offset=40
                local.get 5
                call $via_QTS_Dump_173
                local.set 14
                br 5 (;@1;)
              end
              local.get 0
              i32.const 6095
              i32.const 0
              call $fn_22
              i64.const 12884901888
              local.set 7
              local.get 5
              local.set 2
              br 1 (;@4;)
            end
            local.get 0
            local.get 5
            call $fn_19
            i32.const 0
            local.set 14
            br 3 (;@1;)
          end
          i64.const 12884901888
          local.set 8
        end
        i64.const 12884901888
        local.set 4
        i64.const 12884901888
        local.set 9
        i64.const 12884901888
        local.set 5
      end
      local.get 0
      local.get 2
      call $fn_19
      local.get 0
      local.get 8
      call $fn_19
      local.get 0
      local.get 9
      call $fn_19
      local.get 0
      local.get 7
      call $fn_19
      local.get 0
      local.get 5
      call $fn_19
      local.get 0
      local.get 4
      call $fn_19
      i32.const -1
      local.set 14
    end
    local.get 15
    i32.const 16
    i32.add
    global.set 0
    local.get 14)
  ;; Function 474
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_474 (type 88) (param i32 i32 i64 i64 i64) (result i64)
    (local i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 4
    i64.store offset=24
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i64.const -4294967297
              i64.gt_u
              br_if 0 (;@5;)
              local.get 3
              i64.const 32
              i64.shr_u
              local.tee 4
              i64.const 7
              i64.eq
              br_if 0 (;@5;)
              local.get 4
              i32.wrap_i64
              i32.const -9
              i32.ne
              br_if 1 (;@4;)
            end
            i64.const 25769803776
            local.set 6
            local.get 0
            local.get 3
            i32.const 158
            local.get 3
            i32.const 0
            call $fn_24
            local.tee 4
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            if  ;; label = @5
              local.get 3
              local.set 4
              br 3 (;@2;)
            end
            local.get 0
            local.get 4
            call $fn_48
            if  ;; label = @5
              local.get 0
              local.get 4
              local.get 3
              i32.const 1
              local.get 5
              i32.const 24
              i32.add
              call $fn_61
              local.set 4
              local.get 0
              local.get 3
              call $fn_19
              local.get 4
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.ne
              br_if 2 (;@3;)
              br 3 (;@2;)
            end
            local.get 0
            local.get 4
            call $fn_19
          end
          local.get 3
          local.set 4
        end
        block  ;; label = @3
          local.get 1
          i64.load
          local.tee 3
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.eq
          if  ;; label = @4
            local.get 4
            local.set 3
            br 1 (;@3;)
          end
          local.get 5
          local.get 4
          i64.store offset=8
          local.get 5
          local.get 5
          i64.load offset=24
          i64.store
          local.get 0
          local.get 3
          local.get 2
          i32.const 2
          local.get 5
          call $fn_28
          local.set 3
          local.get 0
          local.get 4
          call $fn_19
          i64.const 25769803776
          local.set 6
          local.get 3
          local.set 4
          local.get 3
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          i32.const 8
          local.get 3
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
          i32.const 9
          i32.add
          local.tee 1
          i32.const 17
          i32.gt_u
          br_if 0 (;@3;)
          i32.const 1
          local.get 1
          i32.shl
          i32.const 232973
          i32.and
          br_if 2 (;@1;)
          local.get 1
          i32.const 8
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          local.set 4
          i64.const 12884901888
          local.set 6
          local.get 0
          local.get 3
          call $fn_48
          i32.eqz
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 3
        local.set 4
        i64.const 12884901888
        local.set 6
      end
      local.get 0
      local.get 4
      call $fn_19
      local.get 6
      local.set 3
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 3)
  ;; Function 475
  ;; Initial table slot: 12
  (func $fn_475 (type 21) (param i32 i64 i64) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 320
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.eq
        br_if 0 (;@2;)
        i64.const 25769803776
        local.set 13
        local.get 0
        local.get 3
        i32.const 84
        i32.add
        local.get 2
        call $fn_225
        local.tee 7
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=84
        local.set 8
        block  ;; label = @3
          loop  ;; label = @4
            local.get 5
            local.get 8
            i32.ne
            if  ;; label = @5
              i32.const 64
              local.set 6
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 5
                                    local.get 7
                                    i32.add
                                    i32.load8_u
                                    local.tee 9
                                    i32.const 100
                                    i32.sub
                                    br_table 8 (;@8;) 9 (;@7;) 9 (;@7;) 1 (;@15;) 9 (;@7;) 2 (;@14;) 9 (;@7;) 9 (;@7;) 9 (;@7;) 3 (;@13;) 0 (;@16;)
                                  end
                                  local.get 9
                                  i32.const 115
                                  i32.sub
                                  br_table 3 (;@12;) 8 (;@7;) 4 (;@11;) 5 (;@10;) 8 (;@7;) 8 (;@7;) 6 (;@9;) 8 (;@7;)
                                end
                                i32.const 1
                                local.set 6
                                br 6 (;@8;)
                              end
                              i32.const 2
                              local.set 6
                              br 5 (;@8;)
                            end
                            i32.const 4
                            local.set 6
                            br 4 (;@8;)
                          end
                          i32.const 8
                          local.set 6
                          br 3 (;@8;)
                        end
                        i32.const 16
                        local.set 6
                        br 2 (;@8;)
                      end
                      i32.const 256
                      local.set 6
                      br 1 (;@8;)
                    end
                    i32.const 32
                    local.set 6
                  end
                  local.get 4
                  local.get 6
                  i32.and
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 0
                local.get 7
                call $fn_81
                br 3 (;@3;)
              end
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              local.get 4
              local.get 6
              i32.or
              local.set 4
              br 1 (;@4;)
            end
          end
          local.get 0
          local.get 7
          call $fn_81
          local.get 4
          i32.const 272
          i32.and
          local.tee 5
          i32.const 272
          i32.ne
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 7990
        i32.const 0
        call $fn_149
        br 1 (;@1;)
      end
      i64.const 25769803776
      local.set 13
      local.get 0
      local.get 3
      i32.const 84
      i32.add
      local.get 1
      local.get 5
      i32.eqz
      call $fn_582
      local.tee 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=84
      local.set 6
      local.get 3
      i32.const 148
      i32.add
      i32.const 0
      i32.const 172
      memory.fill
      local.get 3
      local.get 4
      i32.const 3
      i32.shr_u
      i32.const 1
      i32.and
      i32.store offset=144
      local.get 3
      local.get 4
      i32.const 2
      i32.shr_u
      i32.const 1
      i32.and
      i32.store offset=140
      local.get 3
      local.get 4
      i32.const 1
      i32.shr_u
      i32.const 1
      i32.and
      i32.store offset=136
      local.get 3
      local.get 4
      i32.const 272
      i32.and
      i32.const 0
      i32.ne
      i32.store offset=128
      local.get 3
      local.get 4
      i32.store offset=124
      local.get 3
      local.get 8
      i32.store offset=120
      local.get 3
      local.get 6
      local.get 8
      i32.add
      i32.store offset=116
      local.get 3
      local.get 8
      i32.store offset=112
      local.get 3
      local.get 0
      i32.store offset=164
      local.get 3
      i32.const -1
      i32.store offset=160
      local.get 3
      i64.const -4294967295
      i64.store offset=152
      local.get 3
      local.get 4
      i32.const 8
      i32.shr_u
      i32.store offset=132
      local.get 3
      i64.const 0
      i64.store offset=88
      local.get 3
      i64.const 0
      i64.store offset=96
      local.get 3
      local.get 0
      i32.store offset=108
      local.get 3
      i64.const 0
      i64.store offset=168
      local.get 3
      i32.const 41
      i32.store offset=104
      local.get 3
      i64.const 0
      i64.store offset=176
      local.get 3
      local.get 0
      i32.store offset=188
      local.get 3
      i32.const 42
      i32.store offset=184
      local.get 3
      i32.const 88
      i32.add
      local.tee 5
      local.get 4
      call $via_QTS_bjson_encode_26
      local.get 5
      i32.const 0
      call $fn_21
      local.get 5
      i32.const 0
      call $fn_21
      local.get 5
      i32.const 0
      call $fn_190
      drop
      local.get 4
      i32.const 32
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const 14
        i32.const 6
        call $fn_189
        drop
        local.get 5
        i32.const 6
        call $fn_21
        local.get 5
        i32.const 13
        i32.const -11
        call $fn_189
        drop
      end
      local.get 3
      i32.const 88
      i32.add
      local.tee 4
      i32.const 19
      i32.const 0
      call $fn_234
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.const 0
          call $fn_310
          br_if 0 (;@3;)
          local.get 4
          i32.const 20
          i32.const 0
          call $fn_234
          local.get 4
          i32.const 16
          call $fn_21
          local.get 3
          i32.load offset=112
          i32.load8_u
          if  ;; label = @4
            local.get 4
            i32.const 17045
            i32.const 0
            call $fn_52
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=100
          if  ;; label = @4
            local.get 3
            i32.const 88
            i32.add
            call $fn_233
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=92
          i32.const 8
          i32.sub
          local.set 11
          local.get 3
          i32.load offset=88
          i32.const 8
          i32.add
          local.set 12
          i32.const 0
          local.set 4
          i32.const 0
          local.set 9
          i32.const 0
          local.set 5
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      loop  ;; label = @10
                        local.get 5
                        local.get 11
                        i32.lt_s
                        if  ;; label = @11
                          local.get 5
                          local.get 12
                          i32.add
                          local.tee 6
                          i32.load8_u
                          local.tee 10
                          i32.const 45
                          i32.ge_u
                          br_if 4 (;@7;)
                          local.get 5
                          local.get 10
                          i32.load8_u offset=40096
                          local.tee 7
                          i32.add
                          local.get 11
                          i32.gt_s
                          br_if 5 (;@6;)
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 10
                                        i32.const 22
                                        i32.sub
                                        br_table 1 (;@17;) 1 (;@17;) 1 (;@17;) 2 (;@16;) 2 (;@16;) 0 (;@18;) 6 (;@12;) 6 (;@12;) 6 (;@12;) 6 (;@12;) 5 (;@13;) 5 (;@13;) 5 (;@13;) 5 (;@13;) 3 (;@15;) 3 (;@15;) 4 (;@14;) 4 (;@14;) 6 (;@12;) 6 (;@12;) 0 (;@18;) 1 (;@17;) 6 (;@12;)
                                      end
                                      local.get 6
                                      local.get 4
                                      i32.store8 offset=1
                                      local.get 4
                                      i32.const 1
                                      i32.add
                                      local.set 6
                                      local.get 4
                                      local.get 9
                                      i32.lt_s
                                      if  ;; label = @18
                                        local.get 6
                                        local.set 4
                                        br 6 (;@12;)
                                      end
                                      local.get 4
                                      i32.const 254
                                      i32.gt_s
                                      local.get 6
                                      local.tee 4
                                      local.set 9
                                      i32.eqz
                                      br_if 5 (;@12;)
                                      br 8 (;@9;)
                                    end
                                    local.get 4
                                    i32.const 0
                                    i32.le_s
                                    br_if 11 (;@5;)
                                    local.get 6
                                    local.get 4
                                    i32.const 1
                                    i32.sub
                                    local.tee 4
                                    i32.store8 offset=1
                                    br 4 (;@12;)
                                  end
                                  local.get 4
                                  i32.const 1
                                  i32.le_s
                                  br_if 11 (;@4;)
                                  local.get 6
                                  local.get 4
                                  i32.const 2
                                  i32.sub
                                  local.tee 4
                                  i32.store8 offset=1
                                  br 3 (;@12;)
                                end
                                local.get 6
                                i32.load16_u offset=1 align=1
                                i32.const 2
                                i32.shl
                                local.get 7
                                i32.add
                                local.set 7
                                br 2 (;@12;)
                              end
                              local.get 6
                              i32.load16_u offset=1 align=1
                              i32.const 3
                              i32.shl
                              local.get 7
                              i32.add
                              local.set 7
                              br 1 (;@12;)
                            end
                            local.get 6
                            i32.load8_u offset=1
                            local.get 7
                            i32.add
                            local.set 7
                          end
                          local.get 5
                          local.get 7
                          i32.add
                          local.set 5
                          br 1 (;@10;)
                        end
                      end
                      local.get 9
                      i32.const 0
                      i32.ge_s
                      br_if 1 (;@8;)
                    end
                    local.get 3
                    i32.const 88
                    i32.add
                    i32.const 7488
                    i32.const 0
                    call $fn_52
                    br 5 (;@3;)
                  end
                  local.get 3
                  i32.load offset=88
                  local.get 3
                  i32.load offset=152
                  i32.store8 offset=2
                  local.get 3
                  i32.load offset=88
                  local.get 9
                  i32.store8 offset=3
                  local.get 3
                  i32.load offset=88
                  local.tee 5
                  local.get 3
                  i32.load offset=92
                  i32.const 8
                  i32.sub
                  i32.store offset=4 align=1
                  local.get 3
                  i32.load offset=172
                  local.tee 4
                  local.get 3
                  i32.load offset=152
                  i32.const 1
                  i32.shl
                  i32.const 2
                  i32.sub
                  i32.gt_u
                  if  ;; label = @8
                    local.get 3
                    i32.const 88
                    i32.add
                    local.get 3
                    i32.load offset=168
                    local.get 4
                    call $fn_96
                    drop
                    local.get 3
                    i32.load offset=88
                    local.tee 5
                    local.get 5
                    i32.load16_u align=1
                    i32.const 128
                    i32.or
                    i32.store16 align=1
                  end
                  local.get 3
                  i32.load offset=168
                  local.tee 4
                  if  ;; label = @8
                    local.get 3
                    i32.load offset=188
                    local.get 4
                    i32.const 0
                    local.get 3
                    i32.load offset=184
                    call_indirect (type 1)
                    drop
                    local.get 3
                    i32.load offset=88
                    local.set 5
                  end
                  local.get 3
                  i32.const 0
                  i32.store8 offset=16
                  local.get 3
                  i32.load offset=92
                  br 5 (;@2;)
                end
                i32.const 19352
                i32.const 18558
                i32.const 2457
                i32.const 5436
                call $host_b
                unreachable
              end
              i32.const 11794
              i32.const 18558
              i32.const 2458
              i32.const 5436
              call $host_b
              unreachable
            end
            i32.const 22167
            i32.const 18558
            i32.const 2474
            i32.const 5436
            call $host_b
            unreachable
          end
          i32.const 21767
          i32.const 18558
          i32.const 2480
          i32.const 5436
          call $host_b
          unreachable
        end
        local.get 3
        i32.load offset=88
        local.tee 4
        if  ;; label = @3
          local.get 3
          i32.load offset=108
          local.get 4
          i32.const 0
          local.get 3
          i32.load offset=104
          call_indirect (type 1)
          drop
        end
        local.get 3
        i64.const 0
        i64.store offset=104
        local.get 3
        i64.const 0
        i64.store offset=96
        local.get 3
        i64.const 0
        i64.store offset=88
        local.get 3
        i32.load offset=168
        local.tee 4
        if  ;; label = @3
          local.get 3
          i32.load offset=188
          local.get 4
          i32.const 0
          local.get 3
          i32.load offset=184
          call_indirect (type 1)
          drop
        end
        local.get 3
        i64.const 0
        i64.store offset=184 align=4
        local.get 3
        i64.const 0
        i64.store offset=176 align=4
        local.get 3
        i64.const 0
        i64.store offset=168 align=4
        local.get 3
        i32.const 16
        i32.add
        i32.const 64
        local.get 3
        i32.const 192
        i32.add
        call $fn_620
        i32.const 0
        local.set 5
        i32.const 0
      end
      local.set 4
      local.get 0
      local.get 8
      call $fn_81
      local.get 5
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.get 3
        i32.const 16
        i32.add
        i32.store
        local.get 0
        i32.const 8594
        local.get 3
        call $fn_149
        br 1 (;@1;)
      end
      local.get 0
      local.get 5
      local.get 4
      call $fn_117
      local.set 13
      local.get 0
      i32.load offset=16
      local.tee 0
      i32.const 16
      i32.add
      local.get 5
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 3
    i32.const 320
    i32.add
    global.set 0
    local.get 13)
  ;; Function 476
  (func $fn_476 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.const 36
    call $via_QTS_Eval_44
    local.tee 2
    i32.eqz
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    local.get 0
    i64.const 12884901888
    i32.const 0
    i32.const 0
    i32.const 1
    call $fn_316
    local.tee 1
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.ne
    if  ;; label = @1
      block  ;; label = @2
        local.get 1
        i64.const -4294967296
        i64.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.wrap_i64
        local.tee 3
        i32.load16_u offset=6
        i32.const 36
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=32
        local.set 4
      end
      local.get 2
      i32.const 8
      i32.add
      local.set 3
      local.get 2
      i32.const 4
      i32.add
      local.set 5
      loop  ;; label = @2
        local.get 5
        local.get 3
        i32.load
        local.tee 2
        i32.eq
        if  ;; label = @3
          local.get 1
          return
        end
        block  ;; label = @3
          local.get 2
          i32.const 4
          i32.sub
          i32.load8_u
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 4
            local.get 2
            i64.load offset=16
            call $fn_382
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 2
          i32.const 4
          i32.add
          local.set 3
          br 1 (;@2;)
        end
      end
      local.get 0
      local.get 1
      call $fn_19
    end
    i64.const 25769803776)
  ;; Function 477
  (func $fn_477 (type 14) (param i32 i32 i64) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.const 40
      call $fn_39
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 0
      i32.store8 offset=4
      local.get 3
      i32.const 1
      i32.store
      block  ;; label = @2
        local.get 1
        i32.load
        if  ;; label = @3
          local.get 2
          call $fn_384
          drop
          br 1 (;@2;)
        end
        local.get 2
        i64.const -38654705664
        i64.lt_u
        br_if 0 (;@2;)
        local.get 2
        i32.wrap_i64
        local.tee 4
        local.get 4
        i32.load
        i32.const 1
        i32.add
        i32.store
      end
      local.get 3
      local.get 2
      i64.store offset=24
      local.get 3
      local.get 1
      i32.load offset=16
      local.tee 6
      local.get 2
      local.get 1
      i32.load offset=20
      local.tee 4
      call $fn_320
      i32.const 2
      i32.shl
      i32.add
      local.tee 5
      i32.load
      i32.store offset=16
      local.get 5
      local.get 3
      i32.store
      local.get 1
      i32.load offset=4
      local.tee 5
      local.get 3
      i32.const 8
      i32.add
      local.tee 7
      i32.store offset=4
      local.get 3
      local.get 1
      i32.const 4
      i32.add
      local.tee 8
      i32.store offset=12
      local.get 3
      local.get 5
      i32.store offset=8
      local.get 1
      local.get 7
      i32.store offset=4
      local.get 1
      local.get 1
      i32.load offset=12
      i32.const 1
      i32.add
      local.tee 5
      i32.store offset=12
      local.get 5
      local.get 1
      i32.load offset=28
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 6
      i32.const 4
      i32.const 30
      local.get 4
      local.get 4
      i32.const 30
      i32.ge_s
      select
      i32.const 1
      i32.add
      local.tee 4
      i32.shl
      local.tee 0
      call $fn_180
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      if  ;; label = @2
        local.get 6
        i32.const 0
        local.get 0
        memory.fill
      end
      i32.const 1
      local.get 4
      i32.shl
      local.set 5
      local.get 1
      i32.const 8
      i32.add
      local.set 0
      loop  ;; label = @2
        local.get 0
        i32.load
        local.tee 0
        local.get 8
        i32.eq
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.const 4
            i32.sub
            i32.load8_u
            br_if 0 (;@4;)
            local.get 1
            i32.load
            i32.eqz
            local.get 0
            i64.load offset=16
            local.tee 2
            i64.const -4294967296
            i64.and
            i64.const 12884901888
            i64.eq
            i32.or
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.wrap_i64
              i32.load
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 0
            local.get 6
            local.get 2
            local.get 4
            call $fn_320
            i32.const 2
            i32.shl
            i32.add
            local.tee 7
            i32.load
            i32.store offset=8
            local.get 7
            local.get 0
            i32.const 8
            i32.sub
            i32.store
          end
          local.get 0
          i32.const 4
          i32.add
          local.set 0
          br 1 (;@2;)
        end
      end
      local.get 1
      local.get 5
      i32.store offset=24
      local.get 1
      local.get 4
      i32.store offset=20
      local.get 1
      local.get 6
      i32.store offset=16
      local.get 1
      i32.const 2
      local.get 4
      i32.shl
      i32.store offset=28
    end
    local.get 3)
  ;; Function 478
  ;; Initial table slot: 193
  (func $fn_478 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i64 i64 i32)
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
      local.get 4
      i32.const 35
      i32.add
      call $via_QTS_Eval_44
      local.tee 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i64.load
      local.tee 5
      i64.const 0
      local.get 5
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 8
      i32.sub
      i32.const -17
      i32.ge_u
      select
      local.get 5
      local.get 5
      i64.const 9223372036854775807
      i64.and
      i64.const 2251756864012288
      i64.eq
      select
      local.set 6
      block  ;; label = @2
        local.get 8
        i32.load
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        call $fn_267
        br_if 0 (;@2;)
        local.get 2
        i32.const 6479
        i32.const 10604
        local.get 4
        i32.const 1
        i32.and
        select
        i32.store
        local.get 0
        i32.const 3839
        local.get 2
        call $fn_22
        br 1 (;@1;)
      end
      i64.const 12884901888
      local.set 5
      local.get 4
      i32.const 1
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 3
        i64.load offset=8
        local.set 5
      end
      block  ;; label = @2
        local.get 0
        local.get 8
        local.get 6
        call $fn_153
        local.tee 4
        if  ;; label = @3
          local.get 0
          local.get 4
          i64.load offset=32
          call $fn_19
          br 1 (;@2;)
        end
        local.get 0
        local.get 8
        local.get 6
        call $fn_477
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 5
      i64.const -38654705664
      i64.ge_u
      if  ;; label = @2
        local.get 5
        i32.wrap_i64
        local.tee 0
        local.get 0
        i32.load
        i32.const 1
        i32.add
        i32.store
      end
      local.get 4
      local.get 5
      i64.store offset=32
      local.get 1
      i64.const -38654705664
      i64.ge_u
      if  ;; label = @2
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
      local.set 7
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 7)
  ;; Function 479
  (func $fn_479 (type 9) (param i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64)
    local.get 0
    i32.const 20
    i32.add
    local.set 1
    local.get 0
    i32.const 16
    i32.add
    local.set 4
    local.get 0
    i32.load offset=12
    local.set 3
    local.get 0
    i32.load
    local.tee 5
    i64.extend_i32_s
    local.set 7
    loop  ;; label = @1
      local.get 1
      i32.load
      local.tee 0
      local.get 4
      i32.eq
      i32.eqz
      if  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=8
          local.tee 1
          i32.load16_u offset=6
          local.tee 2
          i32.const 33
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.load offset=24
            i32.eqz
            br_if 1 (;@3;)
            local.get 7
            local.get 0
            i32.load offset=16
            local.tee 1
            i64.extend_i32_u
            i64.gt_s
            if  ;; label = @5
              local.get 0
              local.get 5
              local.get 1
              i32.sub
              i32.store offset=20
              br 2 (;@3;)
            end
            local.get 0
            i32.const 0
            i32.store offset=20
            br 1 (;@3;)
          end
          local.get 1
          i64.const 0
          i64.store offset=36 align=4
          local.get 2
          i32.const 25639
          i32.add
          i32.load8_u
          local.set 2
          local.get 0
          i32.load offset=24
          if  ;; label = @4
            local.get 0
            i64.load32_u offset=16
            local.tee 8
            i32.const 1
            local.get 2
            i32.shl
            i64.extend_i32_u
            i64.add
            local.get 7
            i64.gt_s
            br_if 1 (;@3;)
            local.get 1
            local.get 7
            local.get 8
            i64.sub
            local.get 2
            i64.extend_i32_u
            i64.shr_s
            i64.store32 offset=40
            local.get 1
            local.get 3
            local.get 0
            i32.load offset=16
            i32.add
            i32.store offset=36
            br 1 (;@3;)
          end
          local.get 0
          i64.load32_u offset=16
          local.get 0
          i32.load offset=20
          local.tee 6
          i64.extend_i32_u
          i64.add
          local.get 7
          i64.gt_s
          br_if 0 (;@3;)
          local.get 1
          local.get 6
          local.get 2
          i32.shr_u
          i32.store offset=40
          local.get 1
          local.get 3
          local.get 0
          i32.load offset=16
          i32.add
          i32.store offset=36
        end
        local.get 0
        i32.const 4
        i32.add
        local.set 1
        br 1 (;@1;)
      end
    end)
  ;; Function 480
  (func $fn_480 (type 14) (param i32 i32 i64) (result i32)
    (local i64)
    local.get 1
    block (result i64)  ;; label = @1
      block (result i32)  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                i32.const 8
                local.get 2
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
                br_table 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 1 (;@5;) 2 (;@4;)
              end
              i32.const 0
              local.set 0
              local.get 2
              i64.extend32_s
              br 4 (;@1;)
            end
            local.get 2
            i64.const 9221120279990763520
            i64.add
            local.tee 2
            i64.const 52
            i64.shr_u
            i32.wrap_i64
            i32.const 2047
            i32.and
            local.tee 1
            i32.const 1085
            i32.le_u
            if  ;; label = @5
              i32.const 0
              local.set 0
              local.get 2
              f64.reinterpret_i64
              i64.trunc_sat_f64_s
              br 4 (;@1;)
            end
            i32.const 0
            local.tee 0
            local.get 1
            i32.const 1138
            i32.gt_u
            br_if 2 (;@2;)
            drop
            i64.const 0
            local.get 2
            i64.const 4503599627370495
            i64.and
            i64.const 4503599627370496
            i64.or
            local.get 1
            i32.const 1075
            i32.sub
            i64.extend_i32_u
            i64.shl
            local.tee 3
            i64.sub
            local.get 3
            local.get 2
            i64.const 0
            i64.lt_s
            select
            br 3 (;@1;)
          end
          local.get 0
          local.get 2
          call $fn_134
          local.tee 2
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.ne
          br_if 0 (;@3;)
        end
        i32.const -1
      end
      local.set 0
      i64.const 0
    end
    i64.store
    local.get 0)
  ;; Function 481
  (func $fn_481 (type 89) (param f64 f64) (result i32)
    (local i32 i64 i64)
    local.get 0
    i64.reinterpret_f64
    local.tee 4
    i64.const 9223372036854775807
    i64.and
    i64.const 9218868437227405313
    i64.ge_u
    if  ;; label = @1
      local.get 1
      i64.reinterpret_f64
      i64.const 9223372036854775807
      i64.and
      i64.const 9218868437227405313
      i64.lt_u
      return
    end
    i32.const -1
    local.set 2
    block  ;; label = @1
      local.get 0
      local.get 1
      f64.lt
      br_if 0 (;@1;)
      local.get 1
      i64.reinterpret_f64
      local.tee 3
      i64.const 9223372036854775807
      i64.and
      i64.const 9218868437227405312
      i64.gt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      f64.gt
      if  ;; label = @2
        i32.const 1
        return
      end
      local.get 0
      f64.const 0x0p+0 (;=0;)
      f64.ne
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 4
      i64.const 0
      i64.lt_s
      if  ;; label = @2
        local.get 3
        i64.const 63
        i64.shr_s
        i32.wrap_i64
        i32.const -1
        i32.xor
        return
      end
      local.get 3
      i64.const 63
      i64.shr_u
      i32.wrap_i64
      local.set 2
    end
    local.get 2)
  ;; Function 482
  (func $fn_482 (type 11) (param i32 i64) (result i32)
    (local i32)
    local.get 0
    local.get 1
    call $fn_91
    local.tee 2
    if  ;; label = @1
      local.get 2
      call $via_QTS_bjson_decode_93
      i32.eqz
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 0
      call $via_QTS_bjson_decode_147
    end
    i32.const -1)
  ;; Function 483
  (func $fn_483 (type 14) (param i32 i32 i64) (result i32)
    (local i32)
    local.get 2
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 2
      i32.wrap_i64
      local.tee 3
      local.get 3
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 0
    local.get 1
    local.get 2
    call $fn_523)
  ;; Function 484
  (func $fn_484 (type 11) (param i32 i64) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.ge_u
      if  ;; label = @2
        local.get 1
        i32.wrap_i64
        local.tee 2
        i32.load16_u offset=6
        i32.const 33
        i32.eq
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 2
      local.get 0
      i32.const 4535
      i32.const 0
      call $fn_22
    end
    local.get 2)
  ;; Function 485
  (func $fn_485 (type 11) (param i32 i64) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.ge_u
      if  ;; label = @2
        local.get 1
        i32.wrap_i64
        local.tee 2
        i32.load16_u offset=6
        i32.const 19
        i32.sub
        i32.const 65535
        i32.and
        i32.const 2
        i32.lt_u
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 19
      call $fn_406
      i32.const 0
      return
    end
    local.get 2
    i32.load offset=32)
  ;; Function 486
  (func $fn_486 (type 20) (param i32 i64 i32) (result i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    i32.const -1
    local.set 4
    block  ;; label = @1
      local.get 0
      local.get 1
      i64.const 0
      call $fn_80
      local.tee 5
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i32.const 12
      i32.add
      local.get 5
      call $fn_158
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 0
      local.get 3
      i32.load offset=12
      local.get 2
      i32.add
      local.tee 0
      i64.extend_i32_u
      call $via_QTS_bjson_decode_273
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.eqz
      local.set 4
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 487
  (func $fn_487 (type 52) (param i32 i32 i64)
    local.get 0
    local.get 1
    local.get 2
    i32.const 1
    call $fn_644)
  ;; Function 488
  (func $fn_488 (type 0) (param i32 i32)
    local.get 1
    i32.load offset=4
    i32.const 5
    i32.ne
    if  ;; label = @1
      local.get 1
      i32.const 5
      i32.store offset=4
      local.get 0
      i32.load offset=16
      local.get 1
      i32.load offset=8
      call $fn_252
      local.get 1
      i32.const 0
      i32.store offset=8
    end)
  ;; Function 489
  (func $fn_489 (type 19) (param i32 i32 i32 i32)
    (local i32 i32)
    local.get 1
    local.get 1
    i32.load16_u
    local.tee 4
    i32.const 65528
    i32.and
    i32.store16
    local.get 1
    local.get 4
    i32.const 65512
    i32.and
    local.get 2
    i32.load8_u offset=8
    i32.const 4
    i32.shl
    i32.const 16
    i32.and
    i32.or
    local.tee 4
    i32.store16
    local.get 1
    local.get 4
    i32.const 65520
    i32.and
    local.get 2
    i32.load8_u offset=8
    i32.const 2
    i32.shl
    i32.const 8
    i32.and
    i32.or
    local.tee 4
    i32.store16
    local.get 2
    i32.load8_u offset=8
    local.set 5
    local.get 1
    local.get 3
    i32.store16 offset=2
    local.get 1
    local.get 4
    i32.const 61688
    i32.and
    local.get 5
    i32.const 4
    i32.shl
    i32.const 3840
    i32.and
    i32.or
    i32.store16
    local.get 1
    local.get 0
    local.get 2
    i32.load
    call $fn_32
    i32.store offset=4)
  ;; Function 490
  ;; Direct call path from QTS_bjson_decode
  (func $via_QTS_bjson_decode_490 (type 70) (param i32 i64 i64 i64 i64 i32) (result i32)
    (local i32 i32 i32)
    local.get 1
    i32.wrap_i64
    local.tee 7
    i32.load16_u offset=6
    i32.const 25639
    i32.add
    i64.load8_u
    local.set 1
    local.get 0
    i32.const 28
    call $fn_39
    local.tee 6
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 2
      call $fn_19
      i32.const -1
      return
    end
    local.get 2
    i32.wrap_i64
    local.tee 8
    i32.load offset=32
    local.set 0
    local.get 6
    local.get 5
    i32.store offset=24
    local.get 6
    local.get 4
    local.get 1
    i64.shl
    i64.store32 offset=20
    local.get 6
    local.get 3
    i32.wrap_i64
    local.tee 5
    i32.store offset=16
    local.get 6
    local.get 8
    i32.store offset=12
    local.get 6
    local.get 7
    i32.store offset=8
    local.get 0
    i32.load offset=16
    local.tee 8
    local.get 6
    i32.store offset=4
    local.get 6
    local.get 0
    i32.const 16
    i32.add
    i32.store offset=4
    local.get 6
    local.get 8
    i32.store
    local.get 0
    local.get 6
    i32.store offset=16
    local.get 7
    local.get 4
    i64.store32 offset=40
    local.get 7
    local.get 6
    i32.store offset=32
    local.get 7
    local.get 0
    i32.load offset=12
    local.get 5
    i32.add
    i32.store offset=36
    i32.const 0)
  ;; Function 491
  ;; Direct call path from QTS_bjson_decode
  (func $via_QTS_bjson_decode_491 (type 7) (param i32 i64) (result i64)
    local.get 0
    i64.const 12884901888
    local.get 1
    i32.const 0
    i32.const 19
    call $via_QTS_bjson_decode_387)
  ;; Function 492
  (func $fn_492 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      call $fn_175
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        local.get 1
        call $fn_272
        local.tee 5
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 2
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 3
        i64.load
        local.tee 6
        i64.const -38654705664
        i64.ge_u
        if  ;; label = @3
          local.get 6
          i32.wrap_i64
          local.tee 2
          local.get 2
          i32.load
          i32.const 1
          i32.add
          i32.store
        end
        local.get 0
        local.get 4
        i32.const 8
        i32.add
        local.get 6
        call $fn_174
        br_if 0 (;@2;)
        local.get 4
        i64.load offset=8
        local.get 5
        i64.extend_i32_u
        i64.le_s
        br_if 1 (;@1;)
        local.get 0
        i32.const 12309
        i32.const 0
        call $fn_22
      end
      local.get 0
      local.get 1
      call $fn_19
      i64.const 25769803776
      local.set 1
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 493
  ;; Direct call path from QTS_bjson_decode
  ;; Initial table slot: 34
  (func $via_QTS_bjson_decode_493 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 4
    i32.const 25639
    i32.add
    i32.load8_u
    local.tee 11
    i64.extend_i32_u
    local.set 9
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i64.load
          local.tee 5
          i64.const -4294967297
          i64.le_u
          if  ;; label = @4
            i64.const 25769803776
            local.set 6
            local.get 0
            local.get 2
            i32.const 8
            i32.add
            local.get 5
            call $via_QTS_bjson_decode_172
            br_if 3 (;@1;)
            local.get 0
            local.get 2
            i64.load offset=8
            local.tee 8
            local.get 9
            i64.shl
            call $via_QTS_bjson_decode_491
            local.tee 5
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 3 (;@1;)
            i32.const 0
            local.set 11
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 5
            i32.wrap_i64
            local.tee 10
            i32.load16_u offset=6
            local.tee 12
            i32.const 19
            i32.sub
            i32.const 65535
            i32.and
            i32.const 1
            i32.le_u
            if  ;; label = @5
              local.get 10
              i32.load offset=32
              local.set 10
              i64.const 25769803776
              local.set 6
              local.get 0
              local.get 2
              local.get 3
              i64.load offset=8
              call $via_QTS_bjson_decode_172
              br_if 4 (;@1;)
              local.get 10
              i32.load8_u offset=8
              br_if 3 (;@2;)
              block  ;; label = @6
                local.get 2
                i64.load
                local.tee 7
                i32.const -1
                local.get 11
                i32.shl
                i32.const -1
                i32.xor
                local.tee 11
                i64.extend_i32_u
                i64.and
                i64.eqz
                if  ;; label = @7
                  local.get 10
                  i32.load
                  local.tee 12
                  i64.extend_i32_s
                  local.tee 5
                  local.get 7
                  i64.ge_u
                  br_if 1 (;@6;)
                end
                local.get 0
                i32.const 6238
                i32.const 0
                call $fn_50
                br 5 (;@1;)
              end
              block  ;; label = @6
                local.get 3
                i64.load offset=16
                local.tee 8
                i64.const -4294967296
                i64.and
                i64.const 12884901888
                i64.eq
                if  ;; label = @7
                  local.get 11
                  local.get 12
                  i32.and
                  i32.const 0
                  local.get 10
                  i32.load offset=4
                  local.tee 10
                  i32.const 0
                  i32.lt_s
                  select
                  br_if 1 (;@6;)
                  local.get 5
                  local.get 7
                  i64.sub
                  local.get 9
                  i64.shr_u
                  local.set 8
                  local.get 10
                  i32.const -1
                  i32.xor
                  i32.const 31
                  i32.shr_u
                  local.set 11
                  br 3 (;@4;)
                end
                local.get 0
                local.get 2
                i32.const 8
                i32.add
                local.get 8
                call $via_QTS_bjson_decode_172
                br_if 5 (;@1;)
                local.get 10
                i32.load8_u offset=8
                br_if 4 (;@2;)
                i32.const 0
                local.set 11
                local.get 10
                i64.load32_s
                local.get 2
                i64.load offset=8
                local.tee 8
                local.get 9
                i64.shl
                local.get 7
                i64.add
                i64.ge_u
                br_if 2 (;@4;)
              end
              local.get 0
              i32.const 12966
              i32.const 0
              call $fn_50
              br 4 (;@1;)
            end
            local.get 12
            i32.const 21
            i32.sub
            i32.const 65535
            i32.and
            i32.const 11
            i32.le_u
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 5
              local.get 4
              local.get 10
              i32.load offset=40
              call $via_QTS_bjson_decode_388
              local.set 6
              br 4 (;@1;)
            end
            i64.const 25769803776
            local.set 6
            local.get 0
            local.get 1
            local.get 4
            call $fn_86
            local.tee 1
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 3 (;@1;)
            i64.const 12884901888
            local.set 6
            block (result i64)  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  block (result i64)  ;; label = @8
                    local.get 0
                    local.get 5
                    i32.const 226
                    local.get 5
                    i32.const 0
                    call $fn_24
                    local.tee 7
                    i64.const -4294967296
                    i64.and
                    local.tee 8
                    i64.const 8589934592
                    i64.eq
                    local.get 8
                    i64.const 12884901888
                    i64.eq
                    i32.or
                    i32.eqz
                    if  ;; label = @9
                      local.get 8
                      i64.const 25769803776
                      i64.eq
                      br_if 3 (;@6;)
                      local.get 0
                      local.get 2
                      i32.const 8
                      i32.add
                      local.get 5
                      local.get 7
                      call $via_QTS_bjson_decode_661
                      local.set 5
                      local.get 0
                      local.get 7
                      call $fn_19
                      local.get 5
                      i64.const 25769803776
                      i64.ne
                      if  ;; label = @10
                        local.get 2
                        i64.load32_u offset=8
                        br 2 (;@8;)
                      end
                      i64.const 25769803776
                      local.set 6
                      br 3 (;@6;)
                    end
                    local.get 0
                    local.get 2
                    i32.const 8
                    i32.add
                    local.get 5
                    call $fn_56
                    br_if 2 (;@6;)
                    local.get 10
                    local.get 10
                    i32.load
                    i32.const 1
                    i32.add
                    i32.store
                    local.get 2
                    i64.load offset=8
                  end
                  local.tee 6
                  local.get 9
                  i64.shl
                  call $via_QTS_bjson_decode_491
                  local.tee 7
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.eq
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 4
                  local.get 0
                  local.get 1
                  local.get 7
                  i64.const 0
                  local.get 6
                  i32.const 0
                  call $via_QTS_bjson_decode_490
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 1
                    local.get 4
                    i64.extend_i32_u
                    local.get 6
                    i64.ge_s
                    br_if 3 (;@5;)
                    drop
                    local.get 0
                    local.get 5
                    local.get 4
                    call $fn_163
                    local.tee 7
                    i64.const -4294967296
                    i64.and
                    i64.const 25769803776
                    i64.eq
                    br_if 1 (;@7;)
                    local.get 0
                    local.get 1
                    local.get 4
                    local.get 7
                    call $via_QTS_bjson_decode_273
                    local.get 4
                    i32.const 1
                    i32.add
                    local.set 4
                    i32.const 0
                    i32.ge_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 5
                local.set 6
              end
              local.get 0
              local.get 6
              call $fn_19
              local.get 1
              local.set 5
              i64.const 25769803776
            end
            local.set 6
            local.get 0
            local.get 5
            call $fn_19
            br 3 (;@1;)
          end
          local.get 3
          i64.load
          local.tee 5
          i64.const -38654705664
          i64.lt_u
          br_if 0 (;@3;)
          local.get 5
          i32.wrap_i64
          local.tee 3
          local.get 3
          i32.load
          i32.const 1
          i32.add
          i32.store
        end
        local.get 0
        local.get 1
        local.get 4
        call $fn_86
        local.tee 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        if  ;; label = @3
          local.get 0
          local.get 5
          call $fn_19
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        local.get 5
        local.get 7
        local.get 8
        local.get 11
        call $via_QTS_bjson_decode_490
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.set 6
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        call $fn_19
        br 1 (;@1;)
      end
      local.get 0
      call $fn_131
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  ;; Function 494
  (func $fn_494 (type 11) (param i32 i64) (result i32)
    (local i64 i64 i32 i32)
    local.get 1
    i64.const 4294967295
    i64.le_u
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.wrap_i64
      call $fn_223
      return
    end
    local.get 1
    i64.const 1000000000
    i64.div_u
    local.tee 2
    i64.const 3294967296
    i64.mul
    local.get 1
    i64.add
    local.set 3
    block (result i32)  ;; label = @1
      local.get 1
      i64.const 4294967296000000000
      i64.ge_u
      if  ;; label = @2
        local.get 2
        i64.const 1000000000
        i64.rem_u
        local.set 2
        local.get 1
        i64.const 1000000000000000000
        i64.div_u
        i32.wrap_i64
        local.set 5
        local.get 1
        i64.const -8446744073709551616
        i64.lt_u
        if (result i32)  ;; label = @3
          local.get 0
        else
          local.get 0
          i32.const 49
          i32.store8
          local.get 5
          i32.const 10
          i32.sub
          local.set 5
          local.get 0
          i32.const 1
          i32.add
        end
        local.tee 4
        local.get 5
        i32.const 48
        i32.add
        i32.store8
        local.get 4
        i32.const 1
        i32.add
        local.get 2
        i32.wrap_i64
        i32.const 9
        call $fn_576
        local.get 4
        i32.const 10
        i32.add
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.wrap_i64
      call $fn_223
      local.get 0
      i32.add
    end
    local.tee 4
    local.get 3
    i32.wrap_i64
    i32.const 9
    call $fn_576
    local.get 4
    local.get 0
    i32.sub
    i32.const 9
    i32.add)
  ;; Function 495
  ;; Direct call path from QTS_Dump
  ;; Initial table slot: 251
  (func $via_QTS_Dump_495 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i64.const -4294967296
        i64.lt_u
        local.get 4
        i32.or
        br_if 0 (;@2;)
        local.get 1
        i32.wrap_i64
        local.tee 5
        i32.load16_u offset=6
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        i32.load16_u offset=4
        i32.const 2304
        i32.and
        i32.const 2304
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=20
        local.tee 6
        i32.load offset=44
        local.tee 7
        if  ;; label = @3
          local.get 7
          i32.load8_u offset=4
          i32.const 128
          i32.and
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 5
        i32.load offset=24
        i64.load
        local.tee 9
        i64.const 4294967295
        i64.gt_u
        br_if 0 (;@2;)
        local.get 9
        i32.wrap_i64
        local.tee 7
        local.get 5
        i32.load offset=40
        i32.ne
        br_if 0 (;@2;)
        local.get 6
        i32.load8_u offset=51
        i32.const 8
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 7
        i32.add
        local.tee 6
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=32
        local.get 6
        i32.lt_u
        if  ;; label = @3
          i64.const 25769803776
          local.set 1
          local.get 0
          local.get 5
          local.get 6
          call $fn_281
          br_if 2 (;@1;)
        end
        i32.const 0
        local.set 0
        local.get 2
        i32.const 0
        local.get 2
        i32.const 0
        i32.gt_s
        select
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.ne
          if  ;; label = @4
            local.get 3
            local.get 0
            i32.const 3
            i32.shl
            local.tee 4
            i32.add
            i64.load
            local.tee 1
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
              local.get 1
              i32.wrap_i64
              local.tee 7
              local.get 7
              i32.load
              i32.const 1
              i32.add
              i32.store
            end
            local.get 5
            i32.load offset=36
            local.get 5
            i32.load offset=40
            i32.const 3
            i32.shl
            i32.add
            local.get 4
            i32.add
            local.get 1
            i64.store
            local.get 0
            i32.const 1
            i32.add
            local.set 0
            br 1 (;@3;)
          end
        end
        local.get 5
        i32.load offset=24
        local.get 6
        i64.extend_i32_u
        local.tee 1
        i64.store
        local.get 5
        local.get 6
        i32.store offset=40
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        local.get 8
        i32.const 8
        i32.add
        local.get 0
        local.get 1
        call $fn_38
        local.tee 10
        call $fn_56
        br_if 0 (;@2;)
        local.get 8
        i64.load offset=8
        local.tee 1
        local.get 2
        i64.extend_i32_s
        local.tee 12
        i64.add
        local.tee 11
        i64.const 9007199254740992
        i64.ge_s
        if  ;; label = @3
          local.get 0
          i32.const 13217
          i32.const 0
          call $fn_22
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 4
          i32.eqz
          local.get 2
          i32.const 0
          i32.le_s
          i32.or
          i32.eqz
          if  ;; label = @4
            i64.const 0
            local.set 9
            local.get 0
            local.get 10
            local.get 12
            i64.const 0
            local.get 1
            i32.const -1
            call $via_QTS_Dump_390
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 1
          local.set 9
        end
        local.get 2
        i32.const 0
        local.get 2
        i32.const 0
        i32.gt_s
        select
        i64.extend_i32_u
        local.set 13
        i64.const 0
        local.set 1
        loop  ;; label = @3
          local.get 1
          local.get 13
          i64.ne
          if  ;; label = @4
            local.get 3
            local.get 1
            i32.wrap_i64
            i32.const 3
            i32.shl
            i32.add
            i64.load
            local.tee 12
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
              local.get 12
              i32.wrap_i64
              local.tee 2
              local.get 2
              i32.load
              i32.const 1
              i32.add
              i32.store
            end
            local.get 1
            local.get 9
            i64.add
            local.set 14
            local.get 1
            i64.const 1
            i64.add
            local.set 1
            local.get 0
            local.get 10
            local.get 14
            local.get 12
            call $via_QTS_Dump_154
            i32.const 0
            i32.ge_s
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        local.get 0
        local.get 10
        i32.const 50
        local.get 11
        i64.const 2147483648
        i64.add
        local.tee 9
        i64.const 4294967295
        i64.le_u
        if (result i64)  ;; label = @3
          local.get 11
          i64.const 4294967295
          i64.and
        else
          i64.const -42949672960
          local.get 11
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
        end
        call $fn_59
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 0
        local.get 10
        call $fn_19
        local.get 9
        i64.const 4294967295
        i64.le_u
        if  ;; label = @3
          local.get 11
          i64.const 4294967295
          i64.and
          local.set 1
          br 2 (;@1;)
        end
        i64.const -42949672960
        local.get 11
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
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      local.get 10
      call $fn_19
      i64.const 25769803776
      local.set 1
    end
    local.get 8
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 496
  ;; Direct call path from QTS_Dump
  ;; Initial table slot: 247
  (func $via_QTS_Dump_496 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 9
    global.set 0
    i64.const 25769803776
    local.set 4
    block  ;; label = @1
      local.get 0
      local.get 9
      i32.const 24
      i32.add
      local.get 0
      local.get 1
      call $fn_38
      local.tee 7
      call $fn_56
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 9
        i64.load offset=24
        local.tee 5
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        i64.const 0
        local.set 1
        local.get 9
        i64.const 0
        i64.store offset=16
        local.get 2
        i32.const 2
        i32.ge_s
        if  ;; label = @3
          local.get 0
          local.get 9
          i32.const 16
          i32.add
          local.get 3
          i64.load offset=8
          i64.const 0
          local.get 5
          local.get 5
          call $fn_101
          br_if 2 (;@1;)
          local.get 9
          i64.load offset=16
          local.set 1
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 7
            local.get 9
            i32.const 12
            i32.add
            local.get 9
            i32.const 8
            i32.add
            call $fn_159
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            local.get 9
            i64.load32_u offset=8
            local.tee 4
            local.get 1
            local.get 4
            i64.gt_s
            select
            local.set 4
            local.get 9
            i32.load offset=12
            local.set 2
            loop  ;; label = @5
              local.get 1
              local.get 4
              i64.eq
              if  ;; label = @6
                local.get 4
                local.set 1
                br 2 (;@4;)
              end
              local.get 3
              i64.load
              local.tee 6
              i64.const -38654705664
              i64.ge_u
              if  ;; label = @6
                local.get 6
                i32.wrap_i64
                local.tee 10
                local.get 10
                i32.load
                i32.const 1
                i32.add
                i32.store
              end
              local.get 2
              local.get 1
              i32.wrap_i64
              i32.const 3
              i32.shl
              i32.add
              i64.load
              local.tee 8
              i64.const -38654705664
              i64.ge_u
              if  ;; label = @6
                local.get 8
                i32.wrap_i64
                local.tee 10
                local.get 10
                i32.load
                i32.const 1
                i32.add
                i32.store
              end
              local.get 1
              i64.const 1
              i64.add
              local.set 1
              local.get 0
              local.get 6
              local.get 8
              i32.const 2
              call $fn_162
              i32.eqz
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 1
          local.get 5
          local.get 1
          local.get 5
          i64.gt_s
          select
          local.set 5
          loop  ;; label = @4
            local.get 1
            local.get 5
            i64.eq
            br_if 2 (;@2;)
            i64.const 25769803776
            local.set 4
            local.get 0
            local.get 7
            local.get 1
            call $via_QTS_Dump_114
            local.tee 6
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 3 (;@1;)
            local.get 3
            i64.load
            local.tee 4
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
              local.get 4
              i32.wrap_i64
              local.tee 2
              local.get 2
              i32.load
              i32.const 1
              i32.add
              i32.store
            end
            local.get 1
            i64.const 1
            i64.add
            local.set 1
            local.get 0
            local.get 4
            local.get 6
            i32.const 2
            call $fn_162
            i32.eqz
            br_if 0 (;@4;)
          end
        end
        i64.const 4294967297
        local.set 4
        br 1 (;@1;)
      end
      i64.const 4294967296
      local.set 4
    end
    local.get 0
    local.get 7
    call $fn_19
    local.get 9
    i32.const 32
    i32.add
    global.set 0
    local.get 4)
  ;; Function 497
  ;; Initial table slot: 362
  (func $fn_497 (type 12) (param f64) (result f64)
    (local f64 f64 f64 i32 i32 i32 i64 i64)
    block (result f64)  ;; label = @1
      block  ;; label = @2
        local.get 0
        call $fn_315
        i32.const 2047
        i32.and
        local.tee 5
        f64.const 0x1p-54 (;=5.55112e-17;)
        call $fn_315
        local.tee 4
        i32.sub
        f64.const 0x1p+9 (;=512;)
        call $fn_315
        local.get 4
        i32.sub
        i32.lt_u
        if  ;; label = @3
          local.get 5
          local.set 4
          br 1 (;@2;)
        end
        local.get 4
        local.get 5
        i32.gt_u
        if  ;; label = @3
          local.get 0
          f64.const 0x1p+0 (;=1;)
          f64.add
          return
        end
        i32.const 0
        local.set 4
        f64.const 0x1p+10 (;=1024;)
        call $fn_315
        local.get 5
        i32.gt_u
        br_if 0 (;@2;)
        f64.const 0x0p+0 (;=0;)
        local.get 0
        i64.reinterpret_f64
        local.tee 7
        i64.const -4503599627370496
        i64.eq
        br_if 1 (;@1;)
        drop
        f64.const inf (;=inf;)
        call $fn_315
        local.get 5
        i32.le_u
        if  ;; label = @3
          local.get 0
          f64.const 0x1p+0 (;=1;)
          f64.add
          return
        end
        local.get 7
        i64.const 0
        i64.lt_s
        if  ;; label = @3
          f64.const 0x1p-767 (;=1.28823e-231;)
          call $fn_793
          return
        end
        f64.const 0x1p+769 (;=3.10504e+231;)
        call $fn_793
        return
      end
      local.get 0
      i32.const 1024
      f64.load
      f64.mul
      i32.const 1032
      f64.load
      local.tee 1
      f64.add
      local.tee 2
      local.get 1
      f64.sub
      local.tee 1
      i32.const 1048
      f64.load
      f64.mul
      local.get 1
      i32.const 1040
      f64.load
      f64.mul
      local.get 0
      f64.add
      f64.add
      local.tee 1
      local.get 1
      f64.mul
      local.tee 0
      local.get 0
      f64.mul
      local.get 1
      i32.const 1080
      f64.load
      f64.mul
      i32.const 1072
      f64.load
      f64.add
      f64.mul
      local.get 0
      local.get 1
      i32.const 1064
      f64.load
      f64.mul
      i32.const 1056
      f64.load
      f64.add
      f64.mul
      local.get 2
      i64.reinterpret_f64
      local.tee 7
      i32.wrap_i64
      i32.const 4
      i32.shl
      i32.const 2032
      i32.and
      local.tee 5
      f64.load offset=1136
      local.get 1
      f64.add
      f64.add
      f64.add
      local.set 1
      local.get 5
      i64.load offset=1144
      local.get 7
      i64.const 45
      i64.shl
      i64.add
      local.set 8
      local.get 4
      i32.eqz
      if  ;; label = @2
        block (result f64)  ;; label = @3
          local.get 7
          i64.const 2147483648
          i64.and
          i64.eqz
          if  ;; label = @4
            local.get 8
            i64.const 4544132024016830464
            i64.sub
            f64.reinterpret_i64
            local.tee 0
            local.get 1
            f64.mul
            local.get 0
            f64.add
            f64.const 0x1p+1009 (;=5.48612e+303;)
            f64.mul
            br 1 (;@3;)
          end
          local.get 8
          i64.const 4602678819172646912
          i64.add
          f64.reinterpret_i64
          local.tee 2
          local.get 1
          f64.mul
          local.tee 1
          local.get 2
          f64.add
          local.tee 3
          f64.const 0x1p+0 (;=1;)
          f64.lt
          if (result f64)  ;; label = @4
            global.get 0
            i32.const 16
            i32.sub
            local.tee 4
            local.get 4
            i64.const 4503599627370496
            i64.store offset=8
            local.get 4
            f64.load offset=8
            f64.const 0x1p-1022 (;=2.22507e-308;)
            f64.mul
            f64.store offset=8
            f64.const 0x0p+0 (;=0;)
            local.get 3
            f64.const 0x1p+0 (;=1;)
            f64.add
            local.tee 0
            local.get 1
            local.get 2
            local.get 3
            f64.sub
            f64.add
            local.get 3
            f64.const 0x1p+0 (;=1;)
            local.get 0
            f64.sub
            f64.add
            f64.add
            f64.add
            f64.const -0x1p+0 (;=-1;)
            f64.add
            local.tee 0
            local.get 0
            f64.const 0x0p+0 (;=0;)
            f64.eq
            select
          else
            local.get 3
          end
          f64.const 0x1p-1022 (;=2.22507e-308;)
          f64.mul
        end
        return
      end
      local.get 8
      f64.reinterpret_i64
      local.tee 0
      local.get 1
      f64.mul
      local.get 0
      f64.add
    end)
  ;; Function 498
  ;; Direct call path from QTS_NewContext
  (func $via_QTS_NewContext_498 (type 72) (param i32 i64 i64 i32 i32) (result i32)
    (local i32)
    local.get 2
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 2
      i32.wrap_i64
      local.tee 5
      local.get 5
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 0
    local.get 1
    i32.const 63
    local.get 2
    local.get 3
    call $fn_30
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      i32.const -1
      return
    end
    local.get 1
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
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
    local.get 2
    i32.const 64
    local.get 1
    local.get 4
    call $fn_30
    i32.const 31
    i32.shr_s)
  ;; Function 499
  ;; Direct call path from QTS_NewRuntime
  ;; Initial table slot: 142
  ;; Direct callers in the API: QTS_NewRuntime
  (func $via_QTS_NewRuntime_499 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 1
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        local.get 0
        i32.load offset=4
        local.tee 3
        local.get 1
        i32.add
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        call $malloc
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i32.const 8
        i32.add
        i32.store offset=4
        local.get 0
        local.get 0
        i32.load
        i32.const 1
        i32.add
        i32.store
        local.get 1
        local.set 2
      end
      local.get 2
      return
    end
    i32.const 22410
    i32.const 18527
    i32.const 1739
    i32.const 18499
    call $host_b
    unreachable)
