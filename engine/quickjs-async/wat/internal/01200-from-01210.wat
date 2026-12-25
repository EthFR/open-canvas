  ;; Function 1210
  ;; Initial table slot: 369
  (func $fn_1210 (type 12) (param f64) (result f64)
    (local i64)
    block (result f64)  ;; label = @1
      local.get 0
      f64.abs
      local.tee 0
      i64.reinterpret_f64
      local.tee 1
      i64.const 4604418530035630079
      i64.le_u
      if  ;; label = @2
        f64.const 0x1p+0 (;=1;)
        local.get 1
        i64.const 4490088828488384512
        i64.lt_u
        br_if 1 (;@1;)
        drop
        local.get 0
        call $fn_291
        local.tee 0
        local.get 0
        f64.mul
        local.get 0
        f64.const 0x1p+0 (;=1;)
        f64.add
        local.tee 0
        local.get 0
        f64.add
        f64.div
        f64.const 0x1p+0 (;=1;)
        f64.add
        return
      end
      local.get 1
      i64.const 4649454526309335039
      i64.le_u
      if  ;; label = @2
        local.get 0
        call $fn_497
        local.tee 0
        f64.const 0x1p+0 (;=1;)
        local.get 0
        f64.div
        f64.add
        f64.const 0x1p-1 (;=0.5;)
        f64.mul
        return
      end
      local.get 0
      f64.const 0x1p+0 (;=1;)
      call $fn_794
    end)
  ;; Function 1211
  ;; Initial table slot: 353
  (func $fn_1211 (type 12) (param f64) (result f64)
    local.get 0
    f64.floor)
  ;; Function 1212
  ;; Initial table slot: 361
  (func $fn_1212 (type 12) (param f64) (result f64)
    (local f64 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block (result f64)  ;; label = @1
      local.get 0
      i64.reinterpret_f64
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 2147483647
      i32.and
      local.tee 3
      i32.const 1072243195
      i32.le_u
      if  ;; label = @2
        f64.const 0x1p+0 (;=1;)
        local.get 3
        i32.const 1044816030
        i32.lt_u
        br_if 1 (;@1;)
        drop
        local.get 0
        f64.const 0x0p+0 (;=0;)
        call $fn_354
        br 1 (;@1;)
      end
      local.get 0
      local.get 0
      f64.sub
      local.get 3
      i32.const 2146435072
      i32.ge_u
      br_if 0 (;@1;)
      drop
      local.get 0
      local.get 2
      call $fn_561
      local.set 3
      local.get 2
      f64.load offset=8
      local.set 0
      local.get 2
      f64.load
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.const 3
              i32.and
              i32.const 1
              i32.sub
              br_table 1 (;@4;) 2 (;@3;) 3 (;@2;) 0 (;@5;)
            end
            local.get 1
            local.get 0
            call $fn_354
            br 3 (;@1;)
          end
          local.get 1
          local.get 0
          i32.const 1
          call $fn_353
          f64.neg
          br 2 (;@1;)
        end
        local.get 1
        local.get 0
        call $fn_354
        f64.neg
        br 1 (;@1;)
      end
      local.get 1
      local.get 0
      i32.const 1
      call $fn_353
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1213
  ;; Initial table slot: 354
  (func $fn_1213 (type 12) (param f64) (result f64)
    local.get 0
    f64.ceil)
