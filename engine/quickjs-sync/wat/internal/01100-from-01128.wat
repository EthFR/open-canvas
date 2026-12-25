  ;; Function 1128
  ;; Initial table slot: 377
  (func $fn_1128 (type 12) (param f64) (result f64)
    (local f64 f64 f64 f64 f64 i64 i64 i32 i32)
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 0
          i64.reinterpret_f64
          local.tee 6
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
            local.get 6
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
          local.get 6
          i64.const 9218868437227405311
          i64.gt_u
          br_if 2 (;@1;)
          i32.const -1023
          local.set 9
          local.get 6
          i64.const 32
          i64.shr_u
          local.tee 7
          i64.const 1072693248
          i64.ne
          if  ;; label = @4
            local.get 7
            i32.wrap_i64
            br 2 (;@2;)
          end
          i32.const 1072693248
          local.get 6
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
        local.tee 6
        i64.const 32
        i64.shr_u
        i32.wrap_i64
      end
      local.set 8
      local.get 6
      i64.const 4294967295
      i64.and
      local.get 8
      i32.const 614242
      i32.add
      local.tee 8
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
      f64.const 0x1.71547652p+0 (;=1.4427;)
      f64.mul
      local.tee 1
      local.get 9
      local.get 8
      i32.const 20
      i32.shr_u
      i32.add
      f64.convert_i32_s
      local.tee 2
      f64.add
      local.tee 5
      local.get 1
      local.get 2
      local.get 5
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
      local.get 4
      f64.add
      f64.const 0x1.705fc2eefa2p-33 (;=1.67517e-10;)
      f64.mul
      local.get 0
      f64.const 0x1.71547652p+0 (;=1.4427;)
      f64.mul
      f64.add
      f64.add
      f64.add
      local.set 0
    end
    local.get 0)
