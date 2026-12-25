  ;; Function 1327
  ;; Exports: Y = QTS_NewFloat64
  (func $QTS_NewFloat64 (type 43) (param $context i32) (param $value f64) (result i32)
    (local i64)
    block (result i64)  ;; label = @1
      block  ;; label = @2
        local.get $value
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        f64.le
        local.get $value
        f64.const -0x1p+31 (;=-2.14748e+09;)
        f64.ge
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get $value
          i64.reinterpret_f64
          local.set 2
          br 1 (;@2;)
        end
        local.get $value
        i64.reinterpret_f64
        local.tee 2
        local.get $value
        i32.trunc_sat_f64_s
        local.tee $context
        f64.convert_i32_s
        i64.reinterpret_f64
        i64.ne
        br_if 0 (;@2;)
        local.get $context
        i64.extend_i32_u
        br 1 (;@1;)
      end
      i64.const -42949672960
      local.get 2
      i64.const 9221120279990763520
      i64.sub
      local.get $value
      i64.reinterpret_f64
      i64.const 9223372036854775807
      i64.and
      i64.const 9218868437227405312
      i64.gt_u
      select
    end
    call $fn_47)
