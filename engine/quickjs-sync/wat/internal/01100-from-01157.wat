  ;; Function 1157
  ;; Initial table slot: 53
  (func $fn_1157 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=84
    local.tee 3
    i32.load
    local.set 5
    local.get 3
    i32.load offset=4
    local.tee 4
    local.get 0
    i32.load offset=20
    local.get 0
    i32.load offset=28
    local.tee 7
    i32.sub
    local.tee 6
    local.get 4
    local.get 6
    i32.lt_u
    select
    local.tee 6
    if  ;; label = @1
      local.get 5
      local.get 7
      local.get 6
      call $fn_212
      drop
      local.get 3
      local.get 3
      i32.load
      local.get 6
      i32.add
      local.tee 5
      i32.store
      local.get 3
      local.get 3
      i32.load offset=4
      local.get 6
      i32.sub
      local.tee 4
      i32.store offset=4
    end
    local.get 4
    local.get 2
    local.get 2
    local.get 4
    i32.gt_u
    select
    local.tee 4
    if  ;; label = @1
      local.get 5
      local.get 1
      local.get 4
      call $fn_212
      drop
      local.get 3
      local.get 3
      i32.load
      local.get 4
      i32.add
      local.tee 5
      i32.store
      local.get 3
      local.get 3
      i32.load offset=4
      local.get 4
      i32.sub
      i32.store offset=4
    end
    local.get 5
    i32.const 0
    i32.store8
    local.get 0
    local.get 0
    i32.load offset=44
    local.tee 1
    i32.store offset=28
    local.get 0
    local.get 1
    i32.store offset=20
    local.get 2)
  ;; Function 1158
  ;; Initial table slot: 97
  (func $fn_1158 (type 0) (param i32 i32)
    (local i64 i64 i64 i64 i64 i64 i32 i32 i32 i32)
    local.get 1
    local.get 1
    i32.load
    i32.const 7
    i32.add
    i32.const -8
    i32.and
    local.tee 1
    i32.const 16
    i32.add
    i32.store
    local.get 0
    local.get 1
    i64.load
    local.set 2
    local.get 1
    i64.load offset=8
    local.set 6
    global.get 0
    i32.const 32
    i32.sub
    local.tee 0
    global.set 0
    local.get 6
    i64.const 281474976710655
    i64.and
    local.set 3
    block (result i64)  ;; label = @1
      local.get 6
      i64.const 48
      i64.shr_u
      i64.const 32767
      i64.and
      local.tee 4
      i32.wrap_i64
      local.tee 8
      i32.const 15361
      i32.sub
      i32.const 2045
      i32.le_u
      if  ;; label = @2
        local.get 3
        i64.const 4
        i64.shl
        local.get 2
        i64.const 60
        i64.shr_u
        i64.or
        local.set 3
        local.get 8
        i32.const 15360
        i32.sub
        i64.extend_i32_u
        local.set 4
        block  ;; label = @3
          local.get 2
          i64.const 1152921504606846975
          i64.and
          local.tee 2
          i64.const 576460752303423489
          i64.ge_u
          if  ;; label = @4
            local.get 3
            i64.const 1
            i64.add
            local.set 3
            br 1 (;@3;)
          end
          local.get 2
          i64.const 576460752303423488
          i64.ne
          br_if 0 (;@3;)
          local.get 3
          i64.const 1
          i64.and
          local.get 3
          i64.add
          local.set 3
        end
        i64.const 0
        local.get 3
        local.get 3
        i64.const 4503599627370495
        i64.gt_u
        local.tee 1
        select
        local.set 2
        local.get 1
        i64.extend_i32_u
        local.get 4
        i64.add
        br 1 (;@1;)
      end
      local.get 2
      local.get 3
      i64.or
      i64.eqz
      local.get 4
      i64.const 32767
      i64.ne
      i32.or
      i32.eqz
      if  ;; label = @2
        local.get 3
        i64.const 4
        i64.shl
        local.get 2
        i64.const 60
        i64.shr_u
        i64.or
        i64.const 2251799813685248
        i64.or
        local.set 2
        i64.const 2047
        br 1 (;@1;)
      end
      local.get 8
      i32.const 17406
      i32.gt_u
      if  ;; label = @2
        i64.const 0
        local.set 2
        i64.const 2047
        br 1 (;@1;)
      end
      i32.const 15360
      i32.const 15361
      local.get 4
      i64.eqz
      local.tee 9
      select
      local.tee 10
      local.get 8
      i32.sub
      local.tee 1
      i32.const 112
      i32.gt_s
      if  ;; label = @2
        i64.const 0
        local.set 2
        i64.const 0
        br 1 (;@1;)
      end
      local.get 3
      local.get 3
      i64.const 281474976710656
      i64.or
      local.get 9
      select
      local.set 3
      i32.const 0
      local.set 9
      local.get 8
      local.get 10
      i32.ne
      if  ;; label = @2
        local.get 2
        local.set 4
        local.get 3
        local.set 5
        block  ;; label = @3
          i32.const 128
          local.get 1
          i32.sub
          local.tee 8
          i32.const 64
          i32.and
          if  ;; label = @4
            local.get 2
            local.get 8
            i32.const -64
            i32.add
            i64.extend_i32_u
            i64.shl
            local.set 5
            i64.const 0
            local.set 4
            br 1 (;@3;)
          end
          local.get 8
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          local.get 8
          i64.extend_i32_u
          local.tee 7
          i64.shl
          local.get 4
          i32.const 64
          local.get 8
          i32.sub
          i64.extend_i32_u
          i64.shr_u
          i64.or
          local.set 5
          local.get 4
          local.get 7
          i64.shl
          local.set 4
        end
        local.get 0
        local.get 4
        i64.store offset=16
        local.get 0
        local.get 5
        i64.store offset=24
        local.get 0
        i64.load offset=16
        local.get 0
        i64.load offset=24
        i64.or
        i64.const 0
        i64.ne
        local.set 9
      end
      block  ;; label = @2
        local.get 1
        i32.const 64
        i32.and
        if  ;; label = @3
          local.get 3
          local.get 1
          i32.const -64
          i32.add
          i64.extend_i32_u
          i64.shr_u
          local.set 2
          i64.const 0
          local.set 3
          br 1 (;@2;)
        end
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const 64
        local.get 1
        i32.sub
        i64.extend_i32_u
        i64.shl
        local.get 2
        local.get 1
        i64.extend_i32_u
        local.tee 4
        i64.shr_u
        i64.or
        local.set 2
        local.get 3
        local.get 4
        i64.shr_u
        local.set 3
      end
      local.get 0
      local.get 2
      i64.store
      local.get 0
      local.get 3
      i64.store offset=8
      local.get 0
      i64.load offset=8
      i64.const 4
      i64.shl
      local.get 0
      i64.load
      local.tee 3
      i64.const 60
      i64.shr_u
      i64.or
      local.set 2
      block  ;; label = @2
        local.get 9
        i64.extend_i32_u
        local.get 3
        i64.const 1152921504606846975
        i64.and
        i64.or
        local.tee 3
        i64.const 576460752303423489
        i64.ge_u
        if  ;; label = @3
          local.get 2
          i64.const 1
          i64.add
          local.set 2
          br 1 (;@2;)
        end
        local.get 3
        i64.const 576460752303423488
        i64.ne
        br_if 0 (;@2;)
        local.get 2
        i64.const 1
        i64.and
        local.get 2
        i64.add
        local.set 2
      end
      local.get 2
      i64.const 4503599627370496
      i64.xor
      local.get 2
      local.get 2
      i64.const 4503599627370495
      i64.gt_u
      local.tee 1
      select
      local.set 2
      local.get 1
      i64.extend_i32_u
    end
    local.set 3
    local.get 0
    i32.const 32
    i32.add
    global.set 0
    local.get 6
    i64.const -9223372036854775808
    i64.and
    local.get 3
    i64.const 52
    i64.shl
    i64.or
    local.get 2
    i64.or
    f64.reinterpret_i64
    f64.store)
  ;; Function 1159
  ;; Initial table slot: 96
  (func $fn_1159 (type 73) (param i32 f64 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 i64 i64 i64)
    global.get 0
    i32.const 560
    i32.sub
    local.tee 11
    global.set 0
    local.get 11
    i32.const 0
    i32.store offset=44
    block  ;; label = @1
      local.get 1
      i64.reinterpret_f64
      local.tee 25
      i64.const 0
      i64.lt_s
      if  ;; label = @2
        i32.const 1
        local.set 16
        i32.const 4402
        local.set 20
        local.get 1
        f64.neg
        local.tee 1
        i64.reinterpret_f64
        local.set 25
        br 1 (;@1;)
      end
      local.get 4
      i32.const 2048
      i32.and
      if  ;; label = @2
        i32.const 1
        local.set 16
        i32.const 4405
        local.set 20
        br 1 (;@1;)
      end
      i32.const 4408
      i32.const 4403
      local.get 4
      i32.const 1
      i32.and
      local.tee 16
      select
      local.set 20
      local.get 16
      i32.eqz
      local.set 23
    end
    block  ;; label = @1
      local.get 25
      i64.const 9218868437227405312
      i64.and
      i64.const 9218868437227405312
      i64.eq
      if  ;; label = @2
        local.get 0
        i32.const 32
        local.get 2
        local.get 16
        i32.const 3
        i32.add
        local.tee 6
        local.get 4
        i32.const -65537
        i32.and
        call $fn_97
        local.get 0
        local.get 20
        local.get 16
        call $fn_94
        local.get 0
        i32.const 11933
        i32.const 19788
        local.get 5
        i32.const 32
        i32.and
        local.tee 3
        select
        i32.const 13623
        i32.const 20202
        local.get 3
        select
        local.get 1
        local.get 1
        f64.ne
        select
        i32.const 3
        call $fn_94
        local.get 0
        i32.const 32
        local.get 2
        local.get 6
        local.get 4
        i32.const 8192
        i32.xor
        call $fn_97
        local.get 2
        local.get 6
        local.get 2
        local.get 6
        i32.gt_s
        select
        local.set 13
        br 1 (;@1;)
      end
      local.get 11
      i32.const 16
      i32.add
      local.set 17
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            local.get 11
            i32.const 44
            i32.add
            call $fn_786
            local.tee 1
            local.get 1
            f64.add
            local.tee 1
            f64.const 0x0p+0 (;=0;)
            f64.ne
            if  ;; label = @5
              local.get 11
              local.get 11
              i32.load offset=44
              local.tee 6
              i32.const 1
              i32.sub
              i32.store offset=44
              local.get 5
              i32.const 32
              i32.or
              local.tee 21
              i32.const 97
              i32.ne
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
            local.get 5
            i32.const 32
            i32.or
            local.tee 21
            i32.const 97
            i32.eq
            br_if 2 (;@2;)
            local.get 11
            i32.load offset=44
            local.set 12
            br 1 (;@3;)
          end
          local.get 11
          local.get 6
          i32.const 29
          i32.sub
          local.tee 12
          i32.store offset=44
          local.get 1
          f64.const 0x1p+28 (;=2.68435e+08;)
          f64.mul
          local.set 1
        end
        i32.const 6
        local.get 3
        local.get 3
        i32.const 0
        i32.lt_s
        select
        local.set 10
        local.get 11
        i32.const 48
        i32.add
        i32.const 288
        i32.const 0
        local.get 12
        i32.const 0
        i32.ge_s
        select
        i32.add
        local.tee 14
        local.set 7
        loop  ;; label = @3
          local.get 7
          local.get 1
          i32.trunc_sat_f64_u
          local.tee 3
          i32.store
          local.get 7
          i32.const 4
          i32.add
          local.set 7
          local.get 1
          local.get 3
          f64.convert_i32_u
          f64.sub
          f64.const 0x1.dcd65p+29 (;=1e+09;)
          f64.mul
          local.tee 1
          f64.const 0x0p+0 (;=0;)
          f64.ne
          br_if 0 (;@3;)
        end
        block  ;; label = @3
          local.get 12
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 12
            local.set 9
            local.get 7
            local.set 6
            local.get 14
            local.set 8
            br 1 (;@3;)
          end
          local.get 14
          local.set 8
          local.get 12
          local.set 9
          loop  ;; label = @4
            i32.const 29
            local.get 9
            local.get 9
            i32.const 29
            i32.ge_u
            select
            local.set 3
            block  ;; label = @5
              local.get 7
              i32.const 4
              i32.sub
              local.tee 6
              local.get 8
              i32.lt_u
              br_if 0 (;@5;)
              local.get 3
              i64.extend_i32_u
              local.set 27
              i64.const 0
              local.set 25
              loop  ;; label = @6
                local.get 6
                local.get 6
                i64.load32_u
                local.get 27
                i64.shl
                local.get 25
                i64.add
                local.tee 26
                local.get 26
                i64.const 1000000000
                i64.div_u
                local.tee 25
                i64.const 3294967296
                i64.mul
                i64.add
                i64.store32
                local.get 6
                i32.const 4
                i32.sub
                local.tee 6
                local.get 8
                i32.ge_u
                br_if 0 (;@6;)
              end
              local.get 26
              i64.const 1000000000
              i64.lt_u
              br_if 0 (;@5;)
              local.get 8
              i32.const 4
              i32.sub
              local.tee 8
              local.get 25
              i64.store32
            end
            loop  ;; label = @5
              local.get 8
              local.get 7
              local.tee 6
              i32.lt_u
              if  ;; label = @6
                local.get 6
                i32.const 4
                i32.sub
                local.tee 7
                i32.load
                i32.eqz
                br_if 1 (;@5;)
              end
            end
            local.get 11
            local.get 11
            i32.load offset=44
            local.get 3
            i32.sub
            local.tee 9
            i32.store offset=44
            local.get 6
            local.set 7
            local.get 9
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
          end
        end
        local.get 9
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 10
          i32.const 25
          i32.add
          i32.const 9
          i32.div_u
          i32.const 1
          i32.add
          local.set 18
          local.get 21
          i32.const 102
          i32.eq
          local.set 19
          loop  ;; label = @4
            i32.const 9
            i32.const 0
            local.get 9
            i32.sub
            local.tee 3
            local.get 3
            i32.const 9
            i32.ge_u
            select
            local.set 13
            block  ;; label = @5
              local.get 6
              local.get 8
              i32.le_u
              if  ;; label = @6
                i32.const 0
                i32.const 4
                local.get 8
                i32.load
                select
                local.set 7
                br 1 (;@5;)
              end
              i32.const 1000000000
              local.get 13
              i32.shr_u
              local.set 22
              i32.const -1
              local.get 13
              i32.shl
              i32.const -1
              i32.xor
              local.set 15
              i32.const 0
              local.set 9
              local.get 8
              local.set 7
              loop  ;; label = @6
                local.get 7
                local.get 7
                i32.load
                local.tee 3
                local.get 13
                i32.shr_u
                local.get 9
                i32.add
                i32.store
                local.get 3
                local.get 15
                i32.and
                local.get 22
                i32.mul
                local.set 9
                local.get 7
                i32.const 4
                i32.add
                local.tee 7
                local.get 6
                i32.lt_u
                br_if 0 (;@6;)
              end
              i32.const 0
              i32.const 4
              local.get 8
              i32.load
              select
              local.set 7
              local.get 9
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              local.get 9
              i32.store
              local.get 6
              i32.const 4
              i32.add
              local.set 6
            end
            local.get 11
            local.get 11
            i32.load offset=44
            local.get 13
            i32.add
            local.tee 9
            i32.store offset=44
            local.get 14
            local.get 7
            local.get 8
            i32.add
            local.tee 8
            local.get 19
            select
            local.tee 3
            local.get 18
            i32.const 2
            i32.shl
            i32.add
            local.get 6
            local.get 6
            local.get 3
            i32.sub
            i32.const 2
            i32.shr_s
            local.get 18
            i32.gt_s
            select
            local.set 6
            local.get 9
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        i32.const 0
        local.set 9
        block  ;; label = @3
          local.get 6
          local.get 8
          i32.le_u
          br_if 0 (;@3;)
          local.get 14
          local.get 8
          i32.sub
          i32.const 2
          i32.shr_s
          i32.const 9
          i32.mul
          local.set 9
          i32.const 10
          local.set 7
          local.get 8
          i32.load
          local.tee 3
          i32.const 10
          i32.lt_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 9
            i32.const 1
            i32.add
            local.set 9
            local.get 3
            local.get 7
            i32.const 10
            i32.mul
            local.tee 7
            i32.ge_u
            br_if 0 (;@4;)
          end
        end
        local.get 10
        local.get 9
        i32.const 0
        local.get 21
        i32.const 102
        i32.ne
        select
        i32.sub
        local.get 21
        i32.const 103
        i32.eq
        local.get 10
        i32.const 0
        i32.ne
        i32.and
        i32.sub
        local.tee 3
        local.get 6
        local.get 14
        i32.sub
        i32.const 2
        i32.shr_s
        i32.const 9
        i32.mul
        i32.const 9
        i32.sub
        i32.lt_s
        if  ;; label = @3
          local.get 11
          i32.const 48
          i32.add
          i32.const -4092
          i32.const -3804
          local.get 12
          i32.const 0
          i32.lt_s
          select
          i32.add
          local.get 3
          i32.const 9216
          i32.add
          local.tee 12
          i32.const 9
          i32.div_s
          local.tee 3
          i32.const 2
          i32.shl
          i32.add
          local.set 13
          i32.const 10
          local.set 7
          local.get 3
          i32.const -9
          i32.mul
          local.get 12
          i32.add
          local.tee 3
          i32.const 7
          i32.le_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 7
              i32.const 10
              i32.mul
              local.set 7
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              i32.const 8
              i32.ne
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            local.get 13
            i32.load
            local.tee 12
            local.get 12
            local.get 7
            i32.div_u
            local.tee 18
            local.get 7
            i32.mul
            local.tee 15
            i32.eq
            local.get 13
            i32.const 4
            i32.add
            local.tee 3
            local.get 6
            i32.eq
            i32.and
            br_if 0 (;@4;)
            local.get 12
            local.get 15
            i32.sub
            local.set 12
            block  ;; label = @5
              local.get 18
              i32.const 1
              i32.and
              i32.eqz
              if  ;; label = @6
                f64.const 0x1p+53 (;=9.0072e+15;)
                local.set 1
                local.get 7
                i32.const 1000000000
                i32.ne
                local.get 8
                local.get 13
                i32.ge_u
                i32.or
                br_if 1 (;@5;)
                local.get 13
                i32.const 4
                i32.sub
                i32.load8_u
                i32.const 1
                i32.and
                i32.eqz
                br_if 1 (;@5;)
              end
              f64.const 0x1.0000000000001p+53 (;=9.0072e+15;)
              local.set 1
            end
            f64.const 0x1p-1 (;=0.5;)
            f64.const 0x1p+0 (;=1;)
            f64.const 0x1.8p+0 (;=1.5;)
            local.get 3
            local.get 6
            i32.eq
            select
            f64.const 0x1.8p+0 (;=1.5;)
            local.get 12
            local.get 7
            i32.const 1
            i32.shr_u
            local.tee 3
            i32.eq
            select
            local.get 3
            local.get 12
            i32.gt_u
            select
            local.set 24
            block  ;; label = @5
              local.get 23
              br_if 0 (;@5;)
              local.get 20
              i32.load8_u
              i32.const 45
              i32.ne
              br_if 0 (;@5;)
              local.get 24
              f64.neg
              local.set 24
              local.get 1
              f64.neg
              local.set 1
            end
            local.get 13
            local.get 15
            i32.store
            local.get 1
            local.get 24
            f64.add
            local.get 1
            f64.eq
            br_if 0 (;@4;)
            local.get 13
            local.get 7
            local.get 15
            i32.add
            local.tee 3
            i32.store
            local.get 3
            i32.const 1000000000
            i32.ge_u
            if  ;; label = @5
              loop  ;; label = @6
                local.get 13
                i32.const 0
                i32.store
                local.get 8
                local.get 13
                i32.const 4
                i32.sub
                local.tee 13
                i32.gt_u
                if  ;; label = @7
                  local.get 8
                  i32.const 4
                  i32.sub
                  local.tee 8
                  i32.const 0
                  i32.store
                end
                local.get 13
                local.get 13
                i32.load
                i32.const 1
                i32.add
                local.tee 3
                i32.store
                local.get 3
                i32.const 999999999
                i32.gt_u
                br_if 0 (;@6;)
              end
            end
            local.get 14
            local.get 8
            i32.sub
            i32.const 2
            i32.shr_s
            i32.const 9
            i32.mul
            local.set 9
            i32.const 10
            local.set 7
            local.get 8
            i32.load
            local.tee 3
            i32.const 10
            i32.lt_u
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 9
              i32.const 1
              i32.add
              local.set 9
              local.get 3
              local.get 7
              i32.const 10
              i32.mul
              local.tee 7
              i32.ge_u
              br_if 0 (;@5;)
            end
          end
          local.get 13
          i32.const 4
          i32.add
          local.tee 3
          local.get 6
          local.get 3
          local.get 6
          i32.lt_u
          select
          local.set 6
        end
        loop  ;; label = @3
          local.get 6
          local.tee 12
          local.get 8
          i32.le_u
          local.tee 7
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.const 4
            i32.sub
            local.tee 6
            i32.load
            i32.eqz
            br_if 1 (;@3;)
          end
        end
        block  ;; label = @3
          local.get 21
          i32.const 103
          i32.ne
          if  ;; label = @4
            local.get 4
            i32.const 8
            i32.and
            local.set 19
            br 1 (;@3;)
          end
          local.get 9
          i32.const -1
          i32.xor
          i32.const -1
          local.get 10
          i32.const 1
          local.get 10
          select
          local.tee 6
          local.get 9
          i32.gt_s
          local.get 9
          i32.const -5
          i32.gt_s
          i32.and
          local.tee 3
          select
          local.get 6
          i32.add
          local.set 10
          i32.const -1
          i32.const -2
          local.get 3
          select
          local.get 5
          i32.add
          local.set 5
          local.get 4
          i32.const 8
          i32.and
          local.tee 19
          br_if 0 (;@3;)
          i32.const -9
          local.set 6
          block  ;; label = @4
            local.get 7
            br_if 0 (;@4;)
            local.get 12
            i32.const 4
            i32.sub
            i32.load
            local.tee 15
            i32.eqz
            br_if 0 (;@4;)
            i32.const 10
            local.set 3
            i32.const 0
            local.set 6
            local.get 15
            i32.const 10
            i32.rem_u
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 6
              local.tee 7
              i32.const 1
              i32.add
              local.set 6
              local.get 15
              local.get 3
              i32.const 10
              i32.mul
              local.tee 3
              i32.rem_u
              i32.eqz
              br_if 0 (;@5;)
            end
            local.get 7
            i32.const -1
            i32.xor
            local.set 6
          end
          local.get 12
          local.get 14
          i32.sub
          i32.const 2
          i32.shr_s
          i32.const 9
          i32.mul
          local.set 3
          local.get 5
          i32.const -33
          i32.and
          i32.const 70
          i32.eq
          if  ;; label = @4
            i32.const 0
            local.set 19
            local.get 10
            local.get 3
            local.get 6
            i32.add
            i32.const 9
            i32.sub
            local.tee 3
            i32.const 0
            local.get 3
            i32.const 0
            i32.gt_s
            select
            local.tee 3
            local.get 3
            local.get 10
            i32.gt_s
            select
            local.set 10
            br 1 (;@3;)
          end
          i32.const 0
          local.set 19
          local.get 10
          local.get 3
          local.get 9
          i32.add
          local.get 6
          i32.add
          i32.const 9
          i32.sub
          local.tee 3
          i32.const 0
          local.get 3
          i32.const 0
          i32.gt_s
          select
          local.tee 3
          local.get 3
          local.get 10
          i32.gt_s
          select
          local.set 10
        end
        i32.const -1
        local.set 13
        local.get 10
        i32.const 2147483645
        i32.const 2147483646
        local.get 10
        local.get 19
        i32.or
        local.tee 15
        select
        i32.gt_s
        br_if 1 (;@1;)
        local.get 10
        local.get 15
        i32.const 0
        i32.ne
        i32.add
        i32.const 1
        i32.add
        local.set 22
        block  ;; label = @3
          local.get 5
          i32.const -33
          i32.and
          local.tee 7
          i32.const 70
          i32.eq
          if  ;; label = @4
            local.get 9
            local.get 22
            i32.const 2147483647
            i32.xor
            i32.gt_s
            br_if 3 (;@1;)
            local.get 9
            i32.const 0
            local.get 9
            i32.const 0
            i32.gt_s
            select
            local.set 6
            br 1 (;@3;)
          end
          local.get 17
          local.get 9
          local.get 9
          i32.const 31
          i32.shr_s
          local.tee 3
          i32.xor
          local.get 3
          i32.sub
          i64.extend_i32_u
          local.get 17
          call $fn_289
          local.tee 6
          i32.sub
          i32.const 1
          i32.le_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 6
              i32.const 1
              i32.sub
              local.tee 6
              i32.const 48
              i32.store8
              local.get 17
              local.get 6
              i32.sub
              i32.const 2
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 6
          i32.const 2
          i32.sub
          local.tee 18
          local.get 5
          i32.store8
          local.get 6
          i32.const 1
          i32.sub
          i32.const 45
          i32.const 43
          local.get 9
          i32.const 0
          i32.lt_s
          select
          i32.store8
          local.get 17
          local.get 18
          i32.sub
          local.tee 6
          local.get 22
          i32.const 2147483647
          i32.xor
          i32.gt_s
          br_if 2 (;@1;)
        end
        local.get 6
        local.get 22
        i32.add
        local.tee 3
        local.get 16
        i32.const 2147483647
        i32.xor
        i32.gt_s
        br_if 1 (;@1;)
        local.get 0
        i32.const 32
        local.get 2
        local.get 3
        local.get 16
        i32.add
        local.tee 9
        local.get 4
        call $fn_97
        local.get 0
        local.get 20
        local.get 16
        call $fn_94
        local.get 0
        i32.const 48
        local.get 2
        local.get 9
        local.get 4
        i32.const 65536
        i32.xor
        call $fn_97
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              i32.const 70
              i32.eq
              if  ;; label = @6
                local.get 11
                i32.const 16
                i32.add
                i32.const 9
                i32.or
                local.set 5
                local.get 14
                local.get 8
                local.get 8
                local.get 14
                i32.gt_u
                select
                local.tee 3
                local.set 8
                loop  ;; label = @7
                  local.get 8
                  i64.load32_u
                  local.get 5
                  call $fn_289
                  local.set 6
                  block  ;; label = @8
                    local.get 3
                    local.get 8
                    i32.ne
                    if  ;; label = @9
                      local.get 6
                      local.get 11
                      i32.const 16
                      i32.add
                      i32.le_u
                      br_if 1 (;@8;)
                      loop  ;; label = @10
                        local.get 6
                        i32.const 1
                        i32.sub
                        local.tee 6
                        i32.const 48
                        i32.store8
                        local.get 6
                        local.get 11
                        i32.const 16
                        i32.add
                        i32.gt_u
                        br_if 0 (;@10;)
                      end
                      br 1 (;@8;)
                    end
                    local.get 5
                    local.get 6
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 6
                    i32.const 1
                    i32.sub
                    local.tee 6
                    i32.const 48
                    i32.store8
                  end
                  local.get 0
                  local.get 6
                  local.get 5
                  local.get 6
                  i32.sub
                  call $fn_94
                  local.get 8
                  i32.const 4
                  i32.add
                  local.tee 8
                  local.get 14
                  i32.le_u
                  br_if 0 (;@7;)
                end
                local.get 15
                if  ;; label = @7
                  local.get 0
                  i32.const 22448
                  i32.const 1
                  call $fn_94
                end
                local.get 10
                i32.const 0
                i32.le_s
                local.get 8
                local.get 12
                i32.ge_u
                i32.or
                br_if 1 (;@5;)
                loop  ;; label = @7
                  local.get 8
                  i64.load32_u
                  local.get 5
                  call $fn_289
                  local.tee 6
                  local.get 11
                  i32.const 16
                  i32.add
                  i32.gt_u
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 6
                      i32.const 1
                      i32.sub
                      local.tee 6
                      i32.const 48
                      i32.store8
                      local.get 6
                      local.get 11
                      i32.const 16
                      i32.add
                      i32.gt_u
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 0
                  local.get 6
                  i32.const 9
                  local.get 10
                  local.get 10
                  i32.const 9
                  i32.ge_s
                  select
                  call $fn_94
                  local.get 10
                  i32.const 9
                  i32.sub
                  local.set 6
                  local.get 8
                  i32.const 4
                  i32.add
                  local.tee 8
                  local.get 12
                  i32.ge_u
                  br_if 3 (;@4;)
                  local.get 10
                  i32.const 9
                  i32.gt_s
                  local.get 6
                  local.set 10
                  br_if 0 (;@7;)
                end
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 10
                i32.const 0
                i32.lt_s
                br_if 0 (;@6;)
                local.get 12
                local.get 8
                i32.const 4
                i32.add
                local.get 8
                local.get 12
                i32.lt_u
                select
                local.set 3
                local.get 11
                i32.const 16
                i32.add
                i32.const 9
                i32.or
                local.set 12
                local.get 8
                local.set 7
                loop  ;; label = @7
                  local.get 12
                  local.get 7
                  i64.load32_u
                  local.get 12
                  call $fn_289
                  local.tee 6
                  i32.eq
                  if  ;; label = @8
                    local.get 6
                    i32.const 1
                    i32.sub
                    local.tee 6
                    i32.const 48
                    i32.store8
                  end
                  block  ;; label = @8
                    local.get 7
                    local.get 8
                    i32.ne
                    if  ;; label = @9
                      local.get 6
                      local.get 11
                      i32.const 16
                      i32.add
                      i32.le_u
                      br_if 1 (;@8;)
                      loop  ;; label = @10
                        local.get 6
                        i32.const 1
                        i32.sub
                        local.tee 6
                        i32.const 48
                        i32.store8
                        local.get 6
                        local.get 11
                        i32.const 16
                        i32.add
                        i32.gt_u
                        br_if 0 (;@10;)
                      end
                      br 1 (;@8;)
                    end
                    local.get 0
                    local.get 6
                    i32.const 1
                    call $fn_94
                    local.get 6
                    i32.const 1
                    i32.add
                    local.set 6
                    local.get 10
                    local.get 19
                    i32.or
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 22448
                    i32.const 1
                    call $fn_94
                  end
                  local.get 0
                  local.get 6
                  local.get 12
                  local.get 6
                  i32.sub
                  local.tee 5
                  local.get 10
                  local.get 5
                  local.get 10
                  i32.lt_s
                  select
                  call $fn_94
                  local.get 10
                  local.get 5
                  i32.sub
                  local.set 10
                  local.get 7
                  i32.const 4
                  i32.add
                  local.tee 7
                  local.get 3
                  i32.ge_u
                  br_if 1 (;@6;)
                  local.get 10
                  i32.const 0
                  i32.ge_s
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              i32.const 48
              local.get 10
              i32.const 18
              i32.add
              i32.const 18
              i32.const 0
              call $fn_97
              local.get 0
              local.get 18
              local.get 17
              local.get 18
              i32.sub
              call $fn_94
              br 2 (;@3;)
            end
            local.get 10
            local.set 6
          end
          local.get 0
          i32.const 48
          local.get 6
          i32.const 9
          i32.add
          i32.const 9
          i32.const 0
          call $fn_97
        end
        local.get 0
        i32.const 32
        local.get 2
        local.get 9
        local.get 4
        i32.const 8192
        i32.xor
        call $fn_97
        local.get 2
        local.get 9
        local.get 2
        local.get 9
        i32.gt_s
        select
        local.set 13
        br 1 (;@1;)
      end
      local.get 20
      local.get 5
      i32.const 26
      i32.shl
      i32.const 31
      i32.shr_s
      i32.const 9
      i32.and
      i32.add
      local.set 9
      block  ;; label = @2
        local.get 3
        i32.const 11
        i32.gt_u
        br_if 0 (;@2;)
        i32.const 12
        local.get 3
        i32.sub
        local.set 6
        f64.const 0x1p+4 (;=16;)
        local.set 24
        loop  ;; label = @3
          local.get 24
          f64.const 0x1p+4 (;=16;)
          f64.mul
          local.set 24
          local.get 6
          i32.const 1
          i32.sub
          local.tee 6
          br_if 0 (;@3;)
        end
        local.get 9
        i32.load8_u
        i32.const 45
        i32.eq
        if  ;; label = @3
          local.get 24
          local.get 1
          f64.neg
          local.get 24
          f64.sub
          f64.add
          f64.neg
          local.set 1
          br 1 (;@2;)
        end
        local.get 1
        local.get 24
        f64.add
        local.get 24
        f64.sub
        local.set 1
      end
      local.get 17
      local.get 11
      i32.load offset=44
      local.tee 7
      local.get 7
      i32.const 31
      i32.shr_s
      local.tee 6
      i32.xor
      local.get 6
      i32.sub
      i64.extend_i32_u
      local.get 17
      call $fn_289
      local.tee 6
      i32.eq
      if  ;; label = @2
        local.get 6
        i32.const 1
        i32.sub
        local.tee 6
        i32.const 48
        i32.store8
        local.get 11
        i32.load offset=44
        local.set 7
      end
      local.get 16
      i32.const 2
      i32.or
      local.set 10
      local.get 5
      i32.const 32
      i32.and
      local.set 12
      local.get 6
      i32.const 2
      i32.sub
      local.tee 14
      local.get 5
      i32.const 15
      i32.add
      i32.store8
      local.get 6
      i32.const 1
      i32.sub
      i32.const 45
      i32.const 43
      local.get 7
      i32.const 0
      i32.lt_s
      select
      i32.store8
      local.get 4
      i32.const 8
      i32.and
      i32.eqz
      local.get 3
      i32.const 0
      i32.le_s
      i32.and
      local.set 8
      local.get 11
      i32.const 16
      i32.add
      local.set 7
      loop  ;; label = @2
        local.get 7
        local.tee 5
        local.get 1
        i32.trunc_sat_f64_s
        local.tee 6
        i32.const 86848
        i32.add
        i32.load8_u
        local.get 12
        i32.or
        i32.store8
        local.get 1
        local.get 6
        f64.convert_i32_s
        f64.sub
        f64.const 0x1p+4 (;=16;)
        f64.mul
        local.tee 1
        f64.const 0x0p+0 (;=0;)
        f64.eq
        local.get 8
        i32.and
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 11
        i32.const 16
        i32.add
        i32.sub
        i32.const 1
        i32.ne
        i32.or
        i32.eqz
        if  ;; label = @3
          local.get 5
          i32.const 46
          i32.store8 offset=1
          local.get 5
          i32.const 2
          i32.add
          local.set 7
        end
        local.get 1
        f64.const 0x0p+0 (;=0;)
        f64.ne
        br_if 0 (;@2;)
      end
      i32.const -1
      local.set 13
      local.get 3
      i32.const 2147483645
      local.get 10
      local.get 17
      local.get 14
      i32.sub
      local.tee 8
      i32.add
      local.tee 6
      i32.sub
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 32
      local.get 2
      local.get 6
      local.get 3
      i32.const 2
      i32.add
      local.get 7
      local.get 11
      i32.const 16
      i32.add
      local.tee 5
      i32.sub
      local.tee 7
      local.get 7
      i32.const 2
      i32.sub
      local.get 3
      i32.lt_s
      select
      local.get 7
      local.get 3
      select
      local.tee 3
      i32.add
      local.tee 6
      local.get 4
      call $fn_97
      local.get 0
      local.get 9
      local.get 10
      call $fn_94
      local.get 0
      i32.const 48
      local.get 2
      local.get 6
      local.get 4
      i32.const 65536
      i32.xor
      call $fn_97
      local.get 0
      local.get 5
      local.get 7
      call $fn_94
      local.get 0
      i32.const 48
      local.get 3
      local.get 7
      i32.sub
      i32.const 0
      i32.const 0
      call $fn_97
      local.get 0
      local.get 14
      local.get 8
      call $fn_94
      local.get 0
      i32.const 32
      local.get 2
      local.get 6
      local.get 4
      i32.const 8192
      i32.xor
      call $fn_97
      local.get 2
      local.get 6
      local.get 2
      local.get 6
      i32.gt_s
      select
      local.set 13
    end
    local.get 11
    i32.const 560
    i32.add
    global.set 0
    local.get 13)
