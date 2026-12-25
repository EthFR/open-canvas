  ;; Function 1198
  ;; Initial table slot: 367
  (func $fn_1198 (type 12) (param f64) (result f64)
    local.get 0
    f64.trunc)
  ;; Function 1199
  ;; Initial table slot: 371
  (func $fn_1199 (type 12) (param f64) (result f64)
    (local f64 i64)
    block  ;; label = @1
      local.get 0
      f64.abs
      local.tee 1
      i64.reinterpret_f64
      local.tee 2
      i64.const 4603122931675955200
      i64.ge_u
      if  ;; label = @2
        local.get 2
        i64.const 4626322721511309312
        i64.ge_u
        if  ;; label = @3
          f64.const -0x0p+0 (;=-0;)
          local.get 1
          f64.div
          f64.const 0x1p+0 (;=1;)
          f64.add
          local.set 1
          br 2 (;@1;)
        end
        f64.const 0x1p+0 (;=1;)
        f64.const 0x1p+1 (;=2;)
        local.get 1
        local.get 1
        f64.add
        call $fn_291
        f64.const 0x1p+1 (;=2;)
        f64.add
        f64.div
        f64.sub
        local.set 1
        br 1 (;@1;)
      end
      local.get 2
      i64.const 4598272728187797504
      i64.ge_u
      if  ;; label = @2
        local.get 1
        local.get 1
        f64.add
        call $fn_291
        local.tee 1
        local.get 1
        f64.const 0x1p+1 (;=2;)
        f64.add
        f64.div
        local.set 1
        br 1 (;@1;)
      end
      local.get 2
      i64.const 4503599627370496
      i64.lt_u
      br_if 0 (;@1;)
      local.get 1
      f64.const -0x1p+1 (;=-2;)
      f64.mul
      call $fn_291
      local.tee 1
      f64.neg
      local.get 1
      f64.const 0x1p+1 (;=2;)
      f64.add
      f64.div
      local.set 1
    end
    local.get 1
    f64.neg
    local.get 1
    local.get 0
    i64.reinterpret_f64
    i64.const 0
    i64.lt_s
    select)
