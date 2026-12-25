  ;; Function 1328
  ;; Initial table slot: 221
  (func $fn_1328 (type 2) (param i32 i64 i32 i32) (result i64)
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
  ;; Function 1329
  ;; Initial table slot: 232
  (func $fn_1329 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 5
    block  ;; label = @1
      local.get 0
      local.get 0
      local.get 1
      call $fn_38
      local.tee 1
      i32.const 1
      call $fn_345
      local.tee 6
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 6
      i64.const 32
      i64.shr_u
      local.tee 4
      i64.eqz
      i32.eqz
      local.get 4
      i32.wrap_i64
      i32.const 9
      i32.add
      i32.const 17
      i32.lt_u
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.const 8
        i32.add
        local.get 6
        call $fn_72
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        i64.const 8589934592
        local.set 5
        local.get 2
        i64.load offset=8
        i64.const 9218868437227405312
        i64.and
        i64.const 9218868437227405312
        i64.eq
        br_if 1 (;@1;)
      end
      i64.const 25769803776
      local.set 5
      local.get 0
      local.get 1
      i32.const 13443
      call $fn_295
      local.tee 4
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 4
      call $fn_48
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 16862
        i32.const 0
        call $fn_22
        local.get 0
        local.get 4
        call $fn_19
        br 1 (;@1;)
      end
      local.get 0
      local.get 4
      local.get 1
      i32.const 0
      i32.const 0
      call $fn_61
      local.set 5
    end
    local.get 0
    local.get 1
    call $fn_19
    local.get 0
    local.get 6
    call $fn_19
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 1330
  ;; Initial table slot: 231
  (func $fn_1330 (type 2) (param i32 i64 i32 i32) (result i64)
    (local f64 i64 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 5
    block  ;; label = @1
      local.get 0
      local.get 2
      i32.const 8
      i32.add
      local.tee 6
      local.get 1
      call $fn_362
      br_if 0 (;@1;)
      local.get 0
      local.get 6
      local.get 3
      i64.load
      call $fn_72
      br_if 0 (;@1;)
      local.get 2
      block (result i64)  ;; label = @2
        local.get 2
        f64.load offset=8
        local.tee 4
        i64.reinterpret_f64
        i64.const 9223372036854775807
        i64.and
        i64.const 9218868437227405311
        i64.le_u
        if  ;; label = @3
          local.get 4
          f64.trunc
          local.tee 4
          f64.const 0x1.dbp+10 (;=1900;)
          f64.add
          local.get 4
          local.get 4
          f64.const 0x1.9p+6 (;=100;)
          f64.lt
          select
          local.get 4
          local.get 4
          f64.const 0x0p+0 (;=0;)
          f64.ge
          select
          local.set 4
        end
        block  ;; label = @3
          local.get 4
          f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
          f64.le
          local.get 4
          f64.const -0x1p+31 (;=-2.14748e+09;)
          f64.ge
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 4
            i64.reinterpret_f64
            local.set 5
            br 1 (;@3;)
          end
          local.get 4
          i64.reinterpret_f64
          local.tee 5
          local.get 4
          i32.trunc_sat_f64_s
          local.tee 3
          f64.convert_i32_s
          i64.reinterpret_f64
          i64.ne
          br_if 0 (;@3;)
          local.get 3
          i64.extend_i32_u
          br 1 (;@2;)
        end
        i64.const -42949672960
        local.get 5
        i64.const 9221120279990763520
        i64.sub
        local.get 4
        i64.reinterpret_f64
        i64.const 9223372036854775807
        i64.and
        i64.const 9218868437227405312
        i64.gt_u
        select
      end
      i64.store
      local.get 0
      local.get 1
      i32.const 1
      local.get 2
      i32.const 17
      call $fn_848
      local.set 5
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 1331
  ;; Initial table slot: 229
  (func $fn_1331 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i32 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 4
    block  ;; label = @1
      local.get 0
      local.get 2
      i32.const 8
      i32.add
      local.tee 5
      local.get 1
      call $fn_362
      br_if 0 (;@1;)
      local.get 0
      local.get 5
      local.get 3
      i64.load
      call $fn_72
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      f64.load offset=8
      local.tee 6
      f64.trunc
      f64.const 0x0p+0 (;=0;)
      f64.add
      f64.const nan (;=nan;)
      local.get 6
      f64.abs
      f64.const 0x1.eb208c2dcp+52 (;=8.64e+15;)
      f64.le
      select
      call $fn_849
      local.set 4
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 1332
  ;; Initial table slot: 228
  (func $fn_1332 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local f64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    block (result i64)  ;; label = @1
      i64.const 25769803776
      local.get 0
      local.get 1
      local.get 2
      local.get 4
      i32.const 15
      i32.and
      i32.const 0
      call $fn_590
      local.tee 0
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      drop
      i64.const -42949672960
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 4
      i32.const 256
      i32.and
      if  ;; label = @2
        local.get 2
        local.get 2
        f64.load
        f64.const -0x1.dbp+10 (;=-1900;)
        f64.add
        f64.store
      end
      block  ;; label = @2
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
        local.tee 5
        f64.const -0x1p+31 (;=-2.14748e+09;)
        f64.ge
        local.get 5
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        f64.le
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 5
          i64.reinterpret_f64
          local.set 1
          br 1 (;@2;)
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
        br_if 0 (;@2;)
        local.get 0
        i64.extend_i32_u
        br 1 (;@1;)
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
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 1333
  ;; Initial table slot: 227
  (func $fn_1333 (type 2) (param i32 i64 i32 i32) (result i64)
    (local f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block (result i64)  ;; label = @1
      i64.const 25769803776
      local.get 0
      local.get 2
      i32.const 8
      i32.add
      local.get 1
      call $fn_362
      br_if 0 (;@1;)
      drop
      i64.const -42949672960
      local.get 2
      f64.load offset=8
      local.tee 4
      i64.reinterpret_f64
      i64.const 9223372036854775807
      i64.and
      i64.const 9218868437227405312
      i64.gt_u
      br_if 0 (;@1;)
      drop
      local.get 4
      f64.trunc
      i64.trunc_sat_f64_s
      call $fn_589
      i64.extend_i32_u
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1334
  ;; Initial table slot: 226
  (func $fn_1334 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64)
    block  ;; label = @1
      local.get 1
      i64.const -4294967297
      i64.le_u
      if  ;; label = @2
        local.get 0
        call $fn_37
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 3
        i64.load
        local.tee 4
        i64.const 32
        i64.shr_u
        i64.const 4294967291
        i64.sub
        i64.const -2
        i64.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 4
        call $fn_49
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        call $fn_25
        i32.const 17
        local.set 3
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.const 74
              i32.sub
              br_table 2 (;@3;) 3 (;@2;) 1 (;@4;) 3 (;@2;) 3 (;@2;) 2 (;@3;) 0 (;@5;)
            end
            local.get 2
            i32.const 22
            i32.ne
            br_if 2 (;@2;)
          end
          i32.const 16
          local.set 3
        end
        local.get 0
        local.get 1
        local.get 3
        call $fn_345
        return
      end
      local.get 0
      i32.const 5830
      i32.const 0
      call $fn_22
    end
    i64.const 25769803776)
