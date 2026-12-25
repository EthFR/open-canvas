  ;; Function 1336
  ;; Initial table slot: 224
  (func $fn_1336 (type 2) (param i32 i64 i32 i32) (result i64)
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
      block  ;; label = @2
        local.get 2
        f64.load offset=8
        local.tee 4
        f64.const -0x1p+31 (;=-2.14748e+09;)
        f64.ge
        local.get 4
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        f64.le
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
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1337
  ;; Initial table slot: 43
  (func $fn_1337 (type 6) (param i32 i32 i32)
    local.get 2
    call $free)
  ;; Function 1338
  (func $fn_1338 (type 33)
    i32.const 88256
    i32.const 0
    i32.const 1948
    memory.fill)
