  ;; Function 1300
  ;; Initial table slot: 364
  (func $fn_1300 (type 29) (param f64 f64) (result f64)
    block (result f64)  ;; label = @1
      local.get 1
      i64.reinterpret_f64
      i64.const 9223372036854775807
      i64.and
      i64.const 9218868437227405312
      i64.ge_u
      if  ;; label = @2
        f64.const nan (;=nan;)
        local.get 0
        f64.abs
        f64.const 0x1p+0 (;=1;)
        f64.eq
        br_if 1 (;@1;)
        drop
      end
      local.get 0
      local.get 1
      call $fn_545
    end)
