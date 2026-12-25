  ;; Function 1161
  ;; Initial table slot: 367
  (func $fn_1161 (type 12) (param f64) (result f64)
    local.get 0
    f64.trunc)
  ;; Function 1162
  ;; Initial table slot: 371
  (func $fn_1162 (type 12) (param f64) (result f64)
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
        call $fn_290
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
        call $fn_290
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
      call $fn_290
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
  ;; Function 1163
  ;; Initial table slot: 378
  (func $fn_1163 (type 12) (param f64) (result f64)
    (local f64 f64 f64 f64 f64 f64 i64 i64 i32 i32)
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 0
          i64.reinterpret_f64
          local.tee 7
          i64.const 4503599627370495
          i64.le_s
          if  ;; label = @4
            local.get 0
            f64.const 0x0p+0 (;=0;)
            f64.eq
            if  ;; label = @5
              f64.const -inf (;=-inf;)
              return
            end
            local.get 7
            i64.const 0
            i64.ge_s
            br_if 1 (;@3;)
            local.get 0
            local.get 0
            f64.sub
            f64.const 0x0p+0 (;=0;)
            f64.div
            return
          end
          local.get 7
          i64.const 9218868437227405311
          i64.gt_u
          br_if 2 (;@1;)
          i32.const -1023
          local.set 9
          local.get 7
          i64.const 32
          i64.shr_u
          local.tee 8
          i64.const 1072693248
          i64.ne
          if  ;; label = @4
            local.get 8
            i32.wrap_i64
            br 2 (;@2;)
          end
          i32.const 1072693248
          local.get 7
          i32.wrap_i64
          br_if 1 (;@2;)
          drop
          f64.const 0x0p+0 (;=0;)
          return
        end
        i32.const -1077
        local.set 9
        local.get 0
        f64.const 0x1p+54 (;=1.80144e+16;)
        f64.mul
        i64.reinterpret_f64
        local.tee 7
        i64.const 32
        i64.shr_u
        i32.wrap_i64
      end
      i32.const 614242
      i32.add
      local.tee 10
      i32.const 20
      i32.shr_u
      local.get 9
      i32.add
      f64.convert_i32_s
      local.tee 5
      f64.const 0x1.34413509f6p-2 (;=0.30103;)
      f64.mul
      local.tee 1
      local.get 7
      i64.const 4294967295
      i64.and
      local.get 10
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
      local.tee 0
      local.get 0
      local.get 0
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      f64.mul
      local.tee 3
      f64.sub
      i64.reinterpret_f64
      i64.const -4294967296
      i64.and
      f64.reinterpret_i64
      local.tee 4
      f64.const 0x1.bcb7b152p-2 (;=0.434294;)
      f64.mul
      local.tee 2
      f64.add
      local.tee 6
      local.get 2
      local.get 1
      local.get 6
      f64.sub
      f64.add
      local.get 0
      local.get 0
      f64.const 0x1p+1 (;=2;)
      f64.add
      f64.div
      local.tee 1
      local.get 3
      local.get 1
      local.get 1
      f64.mul
      local.tee 2
      local.get 2
      f64.mul
      local.tee 1
      local.get 1
      local.get 1
      f64.const 0x1.39a09d078c69fp-3 (;=0.153138;)
      f64.mul
      f64.const 0x1.c71c51d8e78afp-3 (;=0.222222;)
      f64.add
      f64.mul
      f64.const 0x1.999999997fa04p-2 (;=0.4;)
      f64.add
      f64.mul
      local.get 2
      local.get 1
      local.get 1
      local.get 1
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
      local.get 0
      local.get 4
      f64.sub
      local.get 3
      f64.sub
      f64.add
      local.tee 0
      f64.const 0x1.bcb7b152p-2 (;=0.434294;)
      f64.mul
      local.get 5
      f64.const 0x1.9fef311f12b36p-42 (;=3.69424e-13;)
      f64.mul
      local.get 0
      local.get 4
      f64.add
      f64.const 0x1.b9438ca9aadd5p-36 (;=2.50829e-11;)
      f64.mul
      f64.add
      f64.add
      f64.add
      f64.add
      local.set 0
    end
    local.get 0)
  ;; Function 1164
  ;; Initial table slot: 366
  (func $fn_1164 (type 12) (param f64) (result f64)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      local.get 0
      i64.reinterpret_f64
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 2147483647
      i32.and
      local.tee 2
      i32.const 1072243195
      i32.le_u
      if  ;; label = @2
        local.get 2
        i32.const 1044381696
        i32.lt_u
        br_if 1 (;@1;)
        local.get 0
        f64.const 0x0p+0 (;=0;)
        i32.const 0
        call $fn_790
        local.set 0
        br 1 (;@1;)
      end
      local.get 2
      i32.const 2146435072
      i32.ge_u
      if  ;; label = @2
        local.get 0
        local.get 0
        f64.sub
        local.set 0
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      call $fn_560
      local.set 2
      local.get 1
      f64.load
      local.get 1
      f64.load offset=8
      local.get 2
      i32.const 1
      i32.and
      call $fn_790
      local.set 0
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1165
  ;; Initial table slot: 470
  (func $fn_1165 (type 17) (param i32 i64 i32) (result i64)
    i64.const 0)
  ;; Function 1166
  ;; Initial table slot: 370
  (func $fn_1166 (type 12) (param f64) (result f64)
    (local f64 f64 i64)
    f64.const 0x1p-1 (;=0.5;)
    local.get 0
    f64.copysign
    local.set 2
    block  ;; label = @1
      local.get 0
      f64.abs
      local.tee 1
      i64.reinterpret_f64
      local.tee 3
      i64.const 4649454526309335039
      i64.le_u
      if  ;; label = @2
        local.get 1
        call $fn_290
        local.set 1
        local.get 3
        i64.const 4607182418800017407
        i64.le_u
        if  ;; label = @3
          local.get 3
          i64.const 4490088828488384512
          i64.lt_u
          br_if 2 (;@1;)
          local.get 2
          local.get 1
          local.get 1
          f64.add
          local.get 1
          local.get 1
          f64.mul
          local.get 1
          f64.const 0x1p+0 (;=1;)
          f64.add
          f64.div
          f64.sub
          f64.mul
          return
        end
        local.get 2
        local.get 1
        local.get 1
        local.get 1
        f64.const 0x1p+0 (;=1;)
        f64.add
        f64.div
        f64.add
        f64.mul
        return
      end
      local.get 1
      local.get 2
      local.get 2
      f64.add
      call $fn_794
      local.set 0
    end
    local.get 0)
  ;; Function 1167
  ;; Initial table slot: 365
  (func $fn_1167 (type 12) (param f64) (result f64)
    (local i32 i32 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      local.get 0
      i64.reinterpret_f64
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 2147483647
      i32.and
      local.tee 2
      i32.const 1072243195
      i32.le_u
      if  ;; label = @2
        local.get 2
        i32.const 1045430272
        i32.lt_u
        br_if 1 (;@1;)
        local.get 0
        f64.const 0x0p+0 (;=0;)
        i32.const 0
        call $fn_352
        local.set 0
        br 1 (;@1;)
      end
      local.get 2
      i32.const 2146435072
      i32.ge_u
      if  ;; label = @2
        local.get 0
        local.get 0
        f64.sub
        local.set 0
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      call $fn_560
      local.set 2
      local.get 1
      f64.load offset=8
      local.set 0
      local.get 1
      f64.load
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.const 3
              i32.and
              i32.const 1
              i32.sub
              br_table 1 (;@4;) 2 (;@3;) 3 (;@2;) 0 (;@5;)
            end
            local.get 3
            local.get 0
            i32.const 1
            call $fn_352
            local.set 0
            br 3 (;@1;)
          end
          local.get 3
          local.get 0
          call $fn_353
          local.set 0
          br 2 (;@1;)
        end
        local.get 3
        local.get 0
        i32.const 1
        call $fn_352
        f64.neg
        local.set 0
        br 1 (;@1;)
      end
      local.get 3
      local.get 0
      call $fn_353
      f64.neg
      local.set 0
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1168
  ;; Initial table slot: 464
  (func $fn_1168 (type 9) (param i32)
    call $host_l
    local.get 0
    i32.const 128
    i32.add
    call $host_r
    unreachable)
  ;; Function 1169
  ;; Initial table slot: 465
  (func $fn_1169 (type 9) (param i32)
    call $fn_46
    unreachable)
  ;; Function 1170
  ;; Initial table slot: 3
  (func $fn_1170 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=84
    local.tee 3
    i32.load offset=4
    local.tee 4
    local.get 3
    i32.load
    local.tee 5
    i32.sub
    local.tee 6
    i32.const 0
    local.get 4
    local.get 6
    i32.ge_u
    select
    local.tee 4
    local.get 2
    i32.lt_u
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.const 16
      i32.or
      i32.store
      local.get 4
      local.set 2
    end
    local.get 1
    local.get 3
    i32.load offset=12
    local.get 5
    i32.add
    local.get 2
    call $fn_212
    drop
    local.get 3
    local.get 3
    i32.load
    local.get 2
    i32.add
    local.tee 5
    i32.store
    local.get 0
    local.get 0
    i32.load offset=44
    local.tee 1
    i32.store offset=4
    local.get 0
    local.get 1
    local.get 4
    local.get 2
    i32.sub
    local.tee 4
    local.get 0
    i32.load offset=48
    local.tee 0
    local.get 0
    local.get 4
    i32.gt_u
    select
    local.tee 0
    i32.add
    i32.store offset=8
    local.get 1
    local.get 3
    i32.load offset=12
    local.get 5
    i32.add
    local.get 0
    call $fn_212
    drop
    local.get 3
    local.get 3
    i32.load
    local.get 0
    i32.add
    i32.store
    local.get 2)
  ;; Function 1171
  ;; Initial table slot: 1
  (func $fn_1171 (type 17) (param i32 i64 i32) (result i64)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block (result i64)  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 3
        i32.ge_u
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=84
        local.set 0
        local.get 3
        i32.const 0
        i32.store offset=4
        local.get 3
        local.get 0
        i32.load
        i32.store offset=8
        local.get 3
        local.get 0
        i32.load offset=4
        i32.store offset=12
        local.get 1
        i32.const 0
        local.get 3
        i32.const 4
        i32.add
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 2
        i32.sub
        i64.extend_i32_s
        i64.lt_s
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        i32.load offset=8
        local.get 2
        i32.sub
        i64.extend_i32_s
        i64.gt_s
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 1
        i32.wrap_i64
        i32.add
        local.tee 0
        i32.store
        local.get 0
        i64.extend_i32_u
        br 1 (;@1;)
      end
      i32.const 88256
      i32.const 28
      i32.store
      i64.const -1
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
