  ;; Function 1215
  ;; Initial table slot: 379
  (func $fn_1215 (type 12) (param f64) (result f64)
    (local f64 i32)
    local.get 0
    i64.reinterpret_f64
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.const 2147483647
    i32.and
    local.tee 2
    i32.const 2146435072
    i32.ge_u
    if  ;; label = @1
      local.get 0
      local.get 0
      f64.add
      return
    end
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 2
        i32.const 1048575
        i32.gt_u
        if  ;; label = @3
          local.get 0
          local.set 1
          i32.const 715094163
          br 1 (;@2;)
        end
        local.get 0
        f64.const 0x1p+54 (;=1.80144e+16;)
        f64.mul
        local.tee 1
        i64.reinterpret_f64
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.const 2147483647
        i32.and
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        i32.const 696219795
      end
      local.get 2
      i32.const 3
      i32.div_u
      i32.add
      i64.extend_i32_u
      i64.const 32
      i64.shl
      f64.reinterpret_i64
      local.get 1
      f64.copysign
      local.tee 1
      local.get 1
      local.get 1
      f64.mul
      local.get 1
      local.get 0
      f64.div
      f64.mul
      local.tee 1
      local.get 1
      local.get 1
      f64.mul
      f64.mul
      local.get 1
      f64.const 0x1.2b000d4e4edd7p-3 (;=0.145996;)
      f64.mul
      f64.const -0x1.844cbbee751d9p-1 (;=-0.758398;)
      f64.add
      f64.mul
      local.get 1
      local.get 1
      f64.const 0x1.9f1604a49d6c2p+0 (;=1.62143;)
      f64.mul
      f64.const -0x1.e28e092f0242p+0 (;=-1.88498;)
      f64.add
      f64.mul
      f64.const 0x1.e03e60f61e692p+0 (;=1.87595;)
      f64.add
      f64.add
      f64.mul
      i64.reinterpret_f64
      i64.const -1073741824
      i64.and
      i64.const 2147483648
      i64.add
      f64.reinterpret_i64
      local.tee 1
      local.get 0
      local.get 1
      local.get 1
      f64.mul
      f64.div
      local.tee 0
      local.get 1
      f64.sub
      local.get 1
      local.get 1
      f64.add
      local.get 0
      f64.add
      f64.div
      f64.mul
      local.get 1
      f64.add
      local.set 0
    end
    local.get 0)
  ;; Function 1216
  ;; Initial table slot: 374
  (func $fn_1216 (type 12) (param f64) (result f64)
    (local f64 i64 i32)
    local.get 0
    f64.abs
    local.set 1
    block  ;; label = @1
      block (result f64)  ;; label = @2
        local.get 0
        i64.reinterpret_f64
        local.tee 2
        i64.const 52
        i64.shr_u
        i32.wrap_i64
        i32.const 2047
        i32.and
        local.tee 3
        i32.const 1021
        i32.le_u
        if  ;; label = @3
          local.get 3
          i32.const 991
          i32.lt_u
          br_if 2 (;@1;)
          local.get 1
          local.get 1
          f64.add
          local.tee 0
          local.get 1
          local.get 0
          f64.mul
          f64.const 0x1p+0 (;=1;)
          local.get 1
          f64.sub
          f64.div
          f64.add
          br 1 (;@2;)
        end
        local.get 1
        f64.const 0x1p+0 (;=1;)
        local.get 1
        f64.sub
        f64.div
        local.tee 0
        local.get 0
        f64.add
      end
      call $fn_438
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      local.set 1
    end
    local.get 1
    f64.neg
    local.get 1
    local.get 2
    i64.const 0
    i64.lt_s
    select)
  ;; Function 1217
  ;; Initial table slot: 360
  (func $fn_1217 (type 28) (param f64 f64) (result f64)
    (local i32 i32 i32 i32 i32 i64)
    local.get 0
    i64.reinterpret_f64
    i64.const 9223372036854775807
    i64.and
    i64.const 9218868437227405313
    i64.lt_u
    local.get 1
    i64.reinterpret_f64
    i64.const 9223372036854775807
    i64.and
    i64.const 9218868437227405312
    i64.le_u
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      f64.add
      return
    end
    local.get 1
    i64.reinterpret_f64
    local.tee 7
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    local.tee 2
    i32.const 1072693248
    i32.sub
    local.get 7
    i32.wrap_i64
    local.tee 5
    i32.or
    i32.eqz
    if  ;; label = @1
      local.get 0
      call $fn_562
      return
    end
    local.get 2
    i32.const 30
    i32.shr_u
    i32.const 2
    i32.and
    local.tee 6
    local.get 0
    i64.reinterpret_f64
    local.tee 7
    i64.const 63
    i64.shr_u
    i32.wrap_i64
    i32.or
    local.set 3
    block  ;; label = @1
      local.get 7
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 2147483647
      i32.and
      local.tee 4
      local.get 7
      i32.wrap_i64
      i32.or
      i32.eqz
      if  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 2
            i32.sub
            br_table 0 (;@4;) 1 (;@3;) 3 (;@1;)
          end
          f64.const 0x1.921fb54442d18p+1 (;=3.14159;)
          return
        end
        f64.const -0x1.921fb54442d18p+1 (;=-3.14159;)
        return
      end
      local.get 2
      i32.const 2147483647
      i32.and
      local.tee 2
      local.get 5
      i32.or
      i32.eqz
      if  ;; label = @2
        f64.const 0x1.921fb54442d18p+0 (;=1.5708;)
        local.get 0
        f64.copysign
        return
      end
      block  ;; label = @2
        local.get 2
        i32.const 2146435072
        i32.eq
        if  ;; label = @3
          local.get 4
          i32.const 2146435072
          i32.ne
          br_if 1 (;@2;)
          local.get 3
          i32.const 3
          i32.shl
          f64.load offset=83200
          return
        end
        local.get 4
        i32.const 2146435072
        i32.ne
        local.get 2
        i32.const 67108864
        i32.add
        local.get 4
        i32.ge_u
        i32.and
        i32.eqz
        if  ;; label = @3
          f64.const 0x1.921fb54442d18p+0 (;=1.5708;)
          local.get 0
          f64.copysign
          return
        end
        block (result f64)  ;; label = @3
          local.get 6
          if  ;; label = @4
            f64.const 0x0p+0 (;=0;)
            local.get 4
            i32.const 67108864
            i32.add
            local.get 2
            i32.lt_u
            br_if 1 (;@3;)
            drop
          end
          local.get 0
          local.get 1
          f64.div
          f64.abs
          call $fn_562
        end
        local.set 0
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.const 1
              i32.sub
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;) 4 (;@1;)
            end
            local.get 0
            f64.neg
            return
          end
          f64.const 0x1.921fb54442d18p+1 (;=3.14159;)
          local.get 0
          f64.const -0x1.1a62633145c07p-53 (;=-1.22465e-16;)
          f64.add
          f64.sub
          return
        end
        local.get 0
        f64.const -0x1.1a62633145c07p-53 (;=-1.22465e-16;)
        f64.add
        f64.const -0x1.921fb54442d18p+1 (;=-3.14159;)
        f64.add
        return
      end
      local.get 3
      i32.const 3
      i32.shl
      f64.load offset=83232
      local.set 0
    end
    local.get 0)
  ;; Function 1218
  ;; Initial table slot: 373
  (func $fn_1218 (type 12) (param f64) (result f64)
    (local f64 i32 i64)
    local.get 0
    f64.abs
    local.set 1
    block  ;; label = @1
      local.get 0
      i64.reinterpret_f64
      local.tee 3
      i64.const 52
      i64.shr_u
      i32.wrap_i64
      i32.const 2047
      i32.and
      local.tee 2
      i32.const 1049
      i32.ge_u
      if  ;; label = @2
        local.get 1
        call $fn_337
        f64.const 0x1.62e42fefa39efp-1 (;=0.693147;)
        f64.add
        local.set 1
        br 1 (;@1;)
      end
      local.get 2
      i32.const 1024
      i32.ge_u
      if  ;; label = @2
        local.get 1
        local.get 1
        f64.add
        f64.const 0x1p+0 (;=1;)
        local.get 1
        local.get 0
        local.get 0
        f64.mul
        f64.const 0x1p+0 (;=1;)
        f64.add
        f64.sqrt
        f64.add
        f64.div
        f64.add
        call $fn_337
        local.set 1
        br 1 (;@1;)
      end
      local.get 2
      i32.const 997
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      local.get 0
      f64.mul
      local.tee 0
      local.get 0
      f64.const 0x1p+0 (;=1;)
      f64.add
      f64.sqrt
      f64.const 0x1p+0 (;=1;)
      f64.add
      f64.div
      f64.add
      call $fn_438
      local.set 1
    end
    local.get 1
    f64.neg
    local.get 1
    local.get 3
    i64.const 0
    i64.lt_s
    select)
  ;; Function 1219
  ;; Initial table slot: 352
  (func $fn_1219 (type 12) (param f64) (result f64)
    local.get 0
    f64.abs)
  ;; Function 1220
  ;; Initial table slot: 358
  (func $fn_1220 (type 12) (param f64) (result f64)
    (local i32 f64 f64 f64 i64)
    local.get 0
    i64.reinterpret_f64
    local.tee 5
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.const 2147483647
    i32.and
    local.tee 1
    i32.const 1072693248
    i32.ge_u
    if  ;; label = @1
      local.get 5
      i32.wrap_i64
      local.get 1
      i32.const 1072693248
      i32.sub
      i32.or
      i32.eqz
      if  ;; label = @2
        local.get 0
        f64.const 0x1.921fb54442d18p+0 (;=1.5708;)
        f64.mul
        f64.const 0x1p-120 (;=7.52316e-37;)
        f64.add
        return
      end
      f64.const 0x0p+0 (;=0;)
      local.get 0
      local.get 0
      f64.sub
      f64.div
      return
    end
    block  ;; label = @1
      local.get 1
      i32.const 1071644671
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const -1048576
        i32.add
        i32.const 1044381696
        i32.lt_u
        br_if 1 (;@1;)
        local.get 0
        local.get 0
        local.get 0
        f64.mul
        call $fn_355
        f64.mul
        local.get 0
        f64.add
        return
      end
      f64.const 0x1p+0 (;=1;)
      local.get 0
      f64.abs
      f64.sub
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      local.tee 3
      f64.sqrt
      local.set 0
      local.get 3
      call $fn_355
      local.set 4
      block (result f64)  ;; label = @2
        local.get 1
        i32.const 1072640819
        i32.ge_u
        if  ;; label = @3
          f64.const 0x1.921fb54442d18p+0 (;=1.5708;)
          local.get 0
          local.get 4
          f64.mul
          local.get 0
          f64.add
          local.tee 0
          local.get 0
          f64.add
          f64.const -0x1.1a62633145c07p-54 (;=-6.12323e-17;)
          f64.add
          f64.sub
          br 1 (;@2;)
        end
        f64.const 0x1.921fb54442d18p-1 (;=0.785398;)
        local.get 0
        i64.reinterpret_f64
        i64.const -4294967296
        i64.and
        f64.reinterpret_i64
        local.tee 2
        local.get 2
        f64.add
        f64.sub
        local.get 0
        local.get 0
        f64.add
        local.get 4
        f64.mul
        f64.const 0x1.1a62633145c07p-54 (;=6.12323e-17;)
        local.get 3
        local.get 2
        local.get 2
        f64.mul
        f64.sub
        local.get 0
        local.get 2
        f64.add
        f64.div
        local.tee 0
        local.get 0
        f64.add
        f64.sub
        f64.sub
        f64.sub
        f64.const 0x1.921fb54442d18p-1 (;=0.785398;)
        f64.add
      end
      local.tee 0
      f64.neg
      local.get 0
      local.get 5
      i64.const 0
      i64.lt_s
      select
      local.set 0
    end
    local.get 0)
  ;; Function 1221
  ;; Initial table slot: 372
  (func $fn_1221 (type 12) (param f64) (result f64)
    (local i32)
    local.get 0
    i64.reinterpret_f64
    i64.const 52
    i64.shr_u
    i32.wrap_i64
    i32.const 2047
    i32.and
    local.tee 1
    i32.const 1023
    i32.le_u
    if  ;; label = @1
      local.get 0
      f64.const -0x1p+0 (;=-1;)
      f64.add
      local.tee 0
      local.get 0
      local.get 0
      f64.mul
      local.get 0
      local.get 0
      f64.add
      f64.add
      f64.sqrt
      f64.add
      call $fn_438
      return
    end
    local.get 1
    i32.const 1048
    i32.le_u
    if  ;; label = @1
      local.get 0
      local.get 0
      f64.add
      f64.const -0x1p+0 (;=-1;)
      local.get 0
      local.get 0
      local.get 0
      f64.mul
      f64.const -0x1p+0 (;=-1;)
      f64.add
      f64.sqrt
      f64.add
      f64.div
      f64.add
      call $fn_337
      return
    end
    local.get 0
    call $fn_337
    f64.const 0x1.62e42fefa39efp-1 (;=0.693147;)
    f64.add)
  ;; Function 1222
  ;; Initial table slot: 356
  (func $fn_1222 (type 12) (param f64) (result f64)
    local.get 0
    f64.sqrt)
  ;; Function 1223
  ;; Initial table slot: 357
  (func $fn_1223 (type 12) (param f64) (result f64)
    (local f64 i64 i32)
    local.get 0
    i64.reinterpret_f64
    local.tee 2
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.const 2147483647
    i32.and
    local.tee 3
    i32.const 1072693248
    i32.ge_u
    if  ;; label = @1
      local.get 2
      i32.wrap_i64
      local.get 3
      i32.const 1072693248
      i32.sub
      i32.or
      i32.eqz
      if  ;; label = @2
        f64.const 0x0p+0 (;=0;)
        f64.const 0x1.921fb54442d18p+1 (;=3.14159;)
        local.get 2
        i64.const 0
        i64.ge_s
        select
        return
      end
      f64.const 0x0p+0 (;=0;)
      local.get 0
      local.get 0
      f64.sub
      f64.div
      return
    end
    block (result f64)  ;; label = @1
      local.get 3
      i32.const 1071644671
      i32.le_u
      if  ;; label = @2
        f64.const 0x1.921fb54442d18p+0 (;=1.5708;)
        local.get 3
        i32.const 1012924417
        i32.lt_u
        br_if 1 (;@1;)
        drop
        f64.const 0x1.1a62633145c07p-54 (;=6.12323e-17;)
        local.get 0
        local.get 0
        local.get 0
        f64.mul
        call $fn_355
        f64.mul
        f64.sub
        local.get 0
        f64.sub
        f64.const 0x1.921fb54442d18p+0 (;=1.5708;)
        f64.add
        return
      end
      local.get 2
      i64.const 0
      i64.lt_s
      if  ;; label = @2
        f64.const 0x1.921fb54442d18p+0 (;=1.5708;)
        local.get 0
        f64.const 0x1p+0 (;=1;)
        f64.add
        f64.const 0x1p-1 (;=0.5;)
        f64.mul
        local.tee 0
        f64.sqrt
        local.tee 1
        local.get 1
        local.get 0
        call $fn_355
        f64.mul
        f64.const -0x1.1a62633145c07p-54 (;=-6.12323e-17;)
        f64.add
        f64.add
        f64.sub
        local.tee 0
        local.get 0
        f64.add
        return
      end
      f64.const 0x1p+0 (;=1;)
      local.get 0
      f64.sub
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      local.tee 0
      f64.sqrt
      local.tee 1
      local.get 0
      call $fn_355
      f64.mul
      local.get 0
      local.get 1
      i64.reinterpret_f64
      i64.const -4294967296
      i64.and
      f64.reinterpret_i64
      local.tee 0
      local.get 0
      f64.mul
      f64.sub
      local.get 1
      local.get 0
      f64.add
      f64.div
      f64.add
      local.get 0
      f64.add
      local.tee 0
      local.get 0
      f64.add
    end)
  ;; Function 1224
  ;; Initial table slot: 467
  (func $fn_1224 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 0
    i32.load offset=28
    local.tee 4
    i32.store offset=16
    local.get 0
    i32.load offset=20
    local.set 5
    local.get 3
    local.get 2
    i32.store offset=28
    local.get 3
    local.get 1
    i32.store offset=24
    local.get 3
    local.get 5
    local.get 4
    i32.sub
    local.tee 1
    i32.store offset=20
    local.get 1
    local.get 2
    i32.add
    local.set 5
    i32.const 2
    local.set 6
    local.get 3
    i32.const 16
    i32.add
    local.set 1
    block (result i32)  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=60
              local.get 1
              local.get 6
              local.get 3
              i32.const 12
              i32.add
              call $host_s
              call $fn_563
              i32.eqz
              if  ;; label = @6
                local.get 5
                local.get 3
                i32.load offset=12
                local.tee 7
                i32.eq
                br_if 1 (;@5;)
                local.get 7
                i32.const 0
                i32.ge_s
                br_if 2 (;@4;)
                br 3 (;@3;)
              end
              local.get 5
              i32.const -1
              i32.ne
              br_if 2 (;@3;)
            end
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
            local.get 2
            br 3 (;@1;)
          end
          local.get 1
          i32.const 8
          i32.const 0
          local.get 7
          local.get 1
          i32.load offset=4
          local.tee 8
          i32.gt_u
          local.tee 9
          select
          i32.add
          local.tee 4
          local.get 7
          local.get 8
          i32.const 0
          local.get 9
          select
          i32.sub
          local.tee 8
          local.get 4
          i32.load
          i32.add
          i32.store
          local.get 1
          i32.const 12
          i32.const 4
          local.get 9
          select
          i32.add
          local.tee 1
          local.get 1
          i32.load
          local.get 8
          i32.sub
          i32.store
          local.get 5
          local.get 7
          i32.sub
          local.set 5
          local.get 6
          local.get 9
          i32.sub
          local.set 6
          local.get 4
          local.set 1
          br 1 (;@2;)
        end
      end
      local.get 0
      i32.const 0
      i32.store offset=28
      local.get 0
      i64.const 0
      i64.store offset=16
      local.get 0
      local.get 0
      i32.load
      i32.const 32
      i32.or
      i32.store
      i32.const 0
      local.get 6
      i32.const 2
      i32.eq
      br_if 0 (;@1;)
      drop
      local.get 2
      local.get 1
      i32.load offset=4
      i32.sub
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 1225
  ;; Initial table slot: 468
  (func $fn_1225 (type 17) (param i32 i64 i32) (result i64)
    (local i32)
    local.get 0
    i32.load offset=60
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 1
    local.get 2
    i32.const 255
    i32.and
    local.get 0
    i32.const 8
    i32.add
    call $host_o
    call $fn_563
    local.set 2
    local.get 0
    i64.load offset=8
    local.set 1
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    i64.const -1
    local.get 1
    local.get 2
    select)
  ;; Function 1226
  ;; Initial table slot: 466
  (func $fn_1226 (type 4) (param i32) (result i32)
    local.get 0
    i32.load offset=60
    call $host_c
    call $fn_563)
  ;; Function 1227
  ;; Initial table slot: 95
  (func $fn_1227 (type 6) (param i32 i32 i32)
    (local i32)
    loop  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 0
        i32.load8_u
        local.set 3
        local.get 0
        local.get 1
        i32.load8_u
        i32.store8
        local.get 1
        local.get 3
        i32.store8
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        local.get 0
        i32.const 1
        i32.add
        local.set 0
        local.get 2
        i32.const 1
        i32.sub
        local.set 2
        br 1 (;@1;)
      end
    end)
  ;; Function 1228
  ;; Initial table slot: 94
  (func $fn_1228 (type 6) (param i32 i32 i32)
    local.get 0
    i32.load8_u
    local.set 2
    local.get 0
    local.get 1
    i32.load8_u
    i32.store8
    local.get 1
    local.get 2
    i32.store8)
  ;; Function 1229
  ;; Initial table slot: 93
  (func $fn_1229 (type 6) (param i32 i32 i32)
    (local i32)
    local.get 2
    i32.const 1
    i32.shr_u
    local.set 2
    loop  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 0
        i32.load16_u
        local.set 3
        local.get 0
        local.get 1
        i32.load16_u
        i32.store16
        local.get 1
        local.get 3
        i32.store16
        local.get 1
        i32.const 2
        i32.add
        local.set 1
        local.get 0
        i32.const 2
        i32.add
        local.set 0
        local.get 2
        i32.const 1
        i32.sub
        local.set 2
        br 1 (;@1;)
      end
    end)
  ;; Function 1230
  ;; Initial table slot: 92
  (func $fn_1230 (type 6) (param i32 i32 i32)
    local.get 0
    i32.load16_u
    local.set 2
    local.get 0
    local.get 1
    i32.load16_u
    i32.store16
    local.get 1
    local.get 2
    i32.store16)
