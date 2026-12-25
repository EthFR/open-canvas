  ;; Function 1194
  ;; Initial table slot: 53
  (func $fn_1194 (type 1) (param i32 i32 i32) (result i32)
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
      call $fn_213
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
      call $fn_213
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
  ;; Function 1195
  ;; Initial table slot: 97
  (func $fn_1195 (type 0) (param i32 i32)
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
  ;; Function 1196
  ;; Initial table slot: 96
  (func $fn_1196 (type 55) (param i32 f64 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 92
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 8
      i32.load
      local.set 0
      local.get 8
      i32.load offset=12
      local.set 2
      local.get 8
      i32.load offset=16
      local.set 3
      local.get 8
      i32.load offset=20
      local.set 4
      local.get 8
      i32.load offset=24
      local.set 5
      local.get 8
      i32.load offset=28
      local.set 6
      local.get 8
      i32.load offset=32
      local.set 7
      local.get 8
      i32.load offset=36
      local.set 9
      local.get 8
      i32.load offset=40
      local.set 10
      local.get 8
      i32.load offset=44
      local.set 11
      local.get 8
      i32.load offset=48
      local.set 12
      local.get 8
      i32.load offset=52
      local.set 13
      local.get 8
      i32.load offset=56
      local.set 14
      local.get 8
      i32.load offset=60
      local.set 16
      local.get 8
      i32.load offset=64
      local.set 17
      local.get 8
      i32.load offset=68
      local.set 18
      local.get 8
      i32.load offset=72
      local.set 19
      local.get 8
      i32.load offset=76
      local.set 20
      local.get 8
      i32.load offset=80
      local.set 21
      local.get 8
      i32.load offset=84
      local.set 22
      local.get 8
      i32.load offset=88
      local.set 24
      local.get 8
      f64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 15
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 560
        i32.sub
        local.tee 13
        global.set 0
        local.get 13
        i32.const 0
        i32.store offset=44
        block  ;; label = @3
          local.get 1
          i64.reinterpret_f64
          local.tee 26
          i64.const 0
          i64.lt_s
          if  ;; label = @4
            i32.const 1
            local.set 18
            i32.const 4402
            local.set 22
            local.get 1
            f64.neg
            local.tee 1
            i64.reinterpret_f64
            local.set 26
            br 1 (;@3;)
          end
          local.get 4
          i32.const 2048
          i32.and
          if  ;; label = @4
            i32.const 1
            local.set 18
            i32.const 4405
            local.set 22
            br 1 (;@3;)
          end
          i32.const 4408
          i32.const 4403
          local.get 4
          i32.const 1
          i32.and
          local.tee 18
          select
          local.set 22
          local.get 18
          i32.eqz
          local.set 24
        end
        local.get 26
        i64.const 9218868437227405312
        i64.and
        i64.const 9218868437227405312
        i64.eq
        local.set 7
      end
      block  ;; label = @2
        local.get 7
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 18
            i32.const 3
            i32.add
            local.set 6
            local.get 4
            i32.const -65537
            i32.and
            local.set 3
          end
          global.get 1
          i32.eqz
          local.get 15
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 32
            local.get 2
            local.get 6
            local.get 3
            call $fn_98
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 15
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 22
            local.get 18
            call $fn_95
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const 11933
            i32.const 19788
            local.get 5
            i32.const 32
            i32.and
            local.tee 3
            select
            local.tee 5
            i32.const 13623
            i32.const 20202
            local.get 3
            select
            local.get 1
            local.get 1
            f64.ne
            local.tee 7
            select
            local.set 3
          end
          global.get 1
          i32.eqz
          local.get 15
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 3
            i32.const 3
            call $fn_95
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          local.get 3
          local.get 4
          i32.const 8192
          i32.xor
          global.get 1
          select
          local.set 3
          global.get 1
          i32.eqz
          local.get 15
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 32
            local.get 2
            local.get 6
            local.get 3
            call $fn_98
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 6
            local.get 2
            local.get 6
            i32.gt_s
            select
            local.set 14
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 13
          i32.const 16
          i32.add
          local.set 19
          local.get 1
          local.get 13
          i32.const 44
          i32.add
          call $fn_786
          local.tee 1
          local.get 1
          f64.add
          local.tee 1
          f64.const 0x0p+0 (;=0;)
          f64.ne
          local.set 7
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 7
                if  ;; label = @7
                  local.get 13
                  local.get 13
                  i32.load offset=44
                  local.tee 6
                  i32.const 1
                  i32.sub
                  i32.store offset=44
                  local.get 5
                  i32.const 32
                  i32.or
                  local.tee 23
                  i32.const 97
                  i32.ne
                  local.tee 7
                  br_if 1 (;@6;)
                  br 4 (;@3;)
                end
                local.get 5
                i32.const 32
                i32.or
                local.tee 23
                i32.const 97
                i32.eq
                local.tee 7
                br_if 3 (;@3;)
                local.get 13
                i32.load offset=44
                local.set 12
                br 1 (;@5;)
              end
              local.get 13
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
            local.set 11
            local.get 13
            i32.const 48
            i32.add
            i32.const 288
            i32.const 0
            local.get 12
            i32.const 0
            i32.ge_s
            select
            i32.add
            local.tee 16
            local.set 7
            loop  ;; label = @5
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
              br_if 0 (;@5;)
            end
            block  ;; label = @5
              local.get 12
              i32.const 0
              i32.le_s
              if  ;; label = @6
                local.get 12
                local.set 9
                local.get 7
                local.set 6
                local.get 16
                local.set 10
                br 1 (;@5;)
              end
              local.get 16
              local.set 10
              local.get 12
              local.set 9
              loop  ;; label = @6
                i32.const 29
                local.get 9
                local.get 9
                i32.const 29
                i32.ge_u
                select
                local.set 3
                block  ;; label = @7
                  local.get 10
                  local.get 7
                  i32.const 4
                  i32.sub
                  local.tee 6
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 3
                  i64.extend_i32_u
                  local.set 28
                  i64.const 0
                  local.set 26
                  loop  ;; label = @8
                    local.get 6
                    i64.load32_u
                    local.get 28
                    i64.shl
                    local.get 26
                    i64.add
                    local.tee 27
                    i64.const 1000000000
                    i64.div_u
                    local.tee 26
                    i64.const 3294967296
                    i64.mul
                    local.set 29
                    local.get 6
                    local.get 27
                    local.get 29
                    i64.add
                    i64.store32
                    local.get 10
                    local.get 6
                    i32.const 4
                    i32.sub
                    local.tee 6
                    i32.le_u
                    br_if 0 (;@8;)
                  end
                  local.get 27
                  i64.const 1000000000
                  i64.lt_u
                  br_if 0 (;@7;)
                  local.get 10
                  i32.const 4
                  i32.sub
                  local.tee 10
                  local.get 26
                  i64.store32
                end
                loop  ;; label = @7
                  local.get 10
                  local.get 7
                  local.tee 6
                  i32.lt_u
                  if  ;; label = @8
                    local.get 6
                    i32.const 4
                    i32.sub
                    local.tee 7
                    i32.load
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                end
                local.get 13
                local.get 13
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
                br_if 0 (;@6;)
              end
            end
            local.get 9
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 11
              i32.const 25
              i32.add
              i32.const 9
              i32.div_u
              i32.const 1
              i32.add
              local.set 20
              local.get 23
              i32.const 102
              i32.eq
              local.set 21
              loop  ;; label = @6
                i32.const 0
                local.get 9
                i32.sub
                local.tee 3
                i32.const 9
                i32.ge_u
                local.set 7
                i32.const 9
                local.get 3
                local.get 7
                select
                local.set 14
                block  ;; label = @7
                  local.get 6
                  local.get 10
                  i32.le_u
                  if  ;; label = @8
                    i32.const 0
                    i32.const 4
                    local.get 10
                    i32.load
                    select
                    local.set 7
                    br 1 (;@7;)
                  end
                  i32.const 1000000000
                  local.get 14
                  i32.shr_u
                  local.set 8
                  i32.const -1
                  local.get 14
                  i32.shl
                  i32.const -1
                  i32.xor
                  local.set 17
                  i32.const 0
                  local.set 9
                  local.get 10
                  local.set 7
                  loop  ;; label = @8
                    local.get 7
                    local.get 7
                    i32.load
                    local.tee 3
                    local.get 14
                    i32.shr_u
                    local.get 9
                    i32.add
                    i32.store
                    local.get 8
                    local.get 3
                    local.get 17
                    i32.and
                    i32.mul
                    local.set 9
                    local.get 6
                    local.get 7
                    i32.const 4
                    i32.add
                    local.tee 7
                    i32.gt_u
                    br_if 0 (;@8;)
                  end
                  i32.const 0
                  i32.const 4
                  local.get 10
                  i32.load
                  select
                  local.set 7
                  local.get 9
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 6
                  local.get 9
                  i32.store
                  local.get 6
                  i32.const 4
                  i32.add
                  local.set 6
                end
                local.get 13
                local.get 14
                local.get 13
                i32.load offset=44
                i32.add
                local.tee 9
                i32.store offset=44
                local.get 16
                local.get 7
                local.get 10
                i32.add
                local.tee 10
                local.get 21
                select
                local.tee 3
                local.get 20
                i32.const 2
                i32.shl
                i32.add
                local.get 6
                local.get 20
                local.get 6
                local.get 3
                i32.sub
                i32.const 2
                i32.shr_s
                i32.lt_s
                select
                local.set 6
                local.get 9
                i32.const 0
                i32.lt_s
                br_if 0 (;@6;)
              end
            end
            i32.const 0
            local.set 9
            block  ;; label = @5
              local.get 6
              local.get 10
              i32.le_u
              br_if 0 (;@5;)
              local.get 16
              local.get 10
              i32.sub
              i32.const 2
              i32.shr_s
              i32.const 9
              i32.mul
              local.set 9
              i32.const 10
              local.set 7
              local.get 10
              i32.load
              local.tee 3
              i32.const 10
              i32.lt_u
              br_if 0 (;@5;)
              loop  ;; label = @6
                local.get 9
                i32.const 1
                i32.add
                local.set 9
                local.get 7
                i32.const 10
                i32.mul
                local.tee 7
                local.get 3
                i32.le_u
                br_if 0 (;@6;)
              end
            end
            local.get 11
            local.get 9
            i32.const 0
            local.get 23
            i32.const 102
            i32.ne
            select
            i32.sub
            local.get 23
            i32.const 103
            i32.eq
            local.get 11
            i32.const 0
            i32.ne
            i32.and
            i32.sub
            local.tee 3
            local.get 6
            local.get 16
            i32.sub
            i32.const 2
            i32.shr_s
            i32.const 9
            i32.mul
            i32.const 9
            i32.sub
            i32.lt_s
            if  ;; label = @5
              local.get 13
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
              local.set 14
              i32.const 10
              local.set 7
              local.get 12
              local.get 3
              i32.const -9
              i32.mul
              i32.add
              local.tee 3
              i32.const 7
              i32.le_s
              if  ;; label = @6
                loop  ;; label = @7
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
                  br_if 0 (;@7;)
                end
              end
              local.get 14
              i32.load
              local.tee 12
              local.get 7
              i32.div_u
              local.tee 20
              local.get 7
              i32.mul
              local.set 17
              block  ;; label = @6
                local.get 12
                local.get 17
                i32.eq
                local.get 6
                local.get 14
                i32.const 4
                i32.add
                local.tee 3
                i32.eq
                i32.and
                br_if 0 (;@6;)
                local.get 12
                local.get 17
                i32.sub
                local.set 12
                block  ;; label = @7
                  local.get 20
                  i32.const 1
                  i32.and
                  i32.eqz
                  if  ;; label = @8
                    f64.const 0x1p+53 (;=9.0072e+15;)
                    local.set 1
                    local.get 7
                    i32.const 1000000000
                    i32.ne
                    local.get 10
                    local.get 14
                    i32.ge_u
                    i32.or
                    br_if 1 (;@7;)
                    local.get 14
                    i32.const 4
                    i32.sub
                    i32.load8_u
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 1 (;@7;)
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
                local.set 25
                block  ;; label = @7
                  local.get 24
                  br_if 0 (;@7;)
                  local.get 22
                  i32.load8_u
                  i32.const 45
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 25
                  f64.neg
                  local.set 25
                  local.get 1
                  f64.neg
                  local.set 1
                end
                local.get 14
                local.get 17
                i32.store
                local.get 1
                local.get 25
                f64.add
                local.get 1
                f64.eq
                br_if 0 (;@6;)
                local.get 14
                local.get 7
                local.get 17
                i32.add
                local.tee 3
                i32.store
                local.get 3
                i32.const 1000000000
                i32.ge_u
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 14
                    i32.const 0
                    i32.store
                    local.get 10
                    local.get 14
                    i32.const 4
                    i32.sub
                    local.tee 14
                    i32.gt_u
                    if  ;; label = @9
                      local.get 10
                      i32.const 4
                      i32.sub
                      local.tee 10
                      i32.const 0
                      i32.store
                    end
                    local.get 14
                    local.get 14
                    i32.load
                    i32.const 1
                    i32.add
                    local.tee 3
                    i32.store
                    local.get 3
                    i32.const 999999999
                    i32.gt_u
                    br_if 0 (;@8;)
                  end
                end
                local.get 16
                local.get 10
                i32.sub
                i32.const 2
                i32.shr_s
                i32.const 9
                i32.mul
                local.set 9
                i32.const 10
                local.set 7
                local.get 10
                i32.load
                local.tee 3
                i32.const 10
                i32.lt_u
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 9
                  i32.const 1
                  i32.add
                  local.set 9
                  local.get 7
                  i32.const 10
                  i32.mul
                  local.tee 7
                  local.get 3
                  i32.le_u
                  br_if 0 (;@7;)
                end
              end
              local.get 6
              local.get 14
              i32.const 4
              i32.add
              local.tee 3
              i32.gt_u
              local.set 7
              local.get 3
              local.get 6
              local.get 7
              select
              local.set 6
            end
            loop  ;; label = @5
              local.get 6
              local.set 12
              local.get 6
              local.get 10
              i32.le_u
              local.tee 7
              i32.eqz
              if  ;; label = @6
                local.get 6
                i32.const 4
                i32.sub
                local.tee 6
                i32.load
                i32.eqz
                br_if 1 (;@5;)
              end
            end
            block  ;; label = @5
              local.get 23
              i32.const 103
              i32.ne
              if  ;; label = @6
                local.get 4
                i32.const 8
                i32.and
                local.set 21
                br 1 (;@5;)
              end
              local.get 9
              local.get 11
              i32.const 1
              local.get 11
              select
              local.tee 6
              i32.lt_s
              local.set 3
              local.get 9
              i32.const -1
              i32.xor
              i32.const -1
              local.get 9
              i32.const -5
              i32.gt_s
              local.get 3
              i32.and
              local.tee 3
              select
              local.get 6
              i32.add
              local.set 11
              local.get 5
              i32.const -1
              i32.const -2
              local.get 3
              select
              i32.add
              local.set 5
              local.get 4
              i32.const 8
              i32.and
              local.tee 21
              br_if 0 (;@5;)
              i32.const -9
              local.set 6
              block  ;; label = @6
                local.get 7
                br_if 0 (;@6;)
                local.get 12
                i32.const 4
                i32.sub
                i32.load
                local.tee 17
                i32.eqz
                br_if 0 (;@6;)
                i32.const 10
                local.set 3
                i32.const 0
                local.set 6
                local.get 17
                i32.const 10
                i32.rem_u
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 6
                  local.tee 7
                  i32.const 1
                  i32.add
                  local.set 6
                  local.get 17
                  local.get 3
                  i32.const 10
                  i32.mul
                  local.tee 3
                  i32.rem_u
                  i32.eqz
                  br_if 0 (;@7;)
                end
                local.get 7
                i32.const -1
                i32.xor
                local.set 6
              end
              local.get 12
              local.get 16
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
              if  ;; label = @6
                i32.const 0
                local.set 21
                local.get 3
                local.get 6
                i32.add
                i32.const 9
                i32.sub
                local.tee 3
                i32.const 0
                i32.gt_s
                local.set 7
                local.get 11
                local.get 3
                i32.const 0
                local.get 7
                select
                local.tee 3
                i32.lt_s
                local.set 7
                local.get 11
                local.get 3
                local.get 7
                select
                local.set 11
                br 1 (;@5;)
              end
              i32.const 0
              local.set 21
              local.get 6
              local.get 3
              local.get 9
              i32.add
              i32.add
              i32.const 9
              i32.sub
              local.tee 3
              i32.const 0
              i32.gt_s
              local.set 7
              local.get 11
              local.get 3
              i32.const 0
              local.get 7
              select
              local.tee 3
              i32.lt_s
              local.set 7
              local.get 11
              local.get 3
              local.get 7
              select
              local.set 11
            end
            i32.const -1
            local.set 14
            local.get 11
            i32.const 2147483645
            i32.const 2147483646
            local.get 11
            local.get 21
            i32.or
            local.tee 17
            select
            i32.gt_s
            br_if 2 (;@2;)
            local.get 11
            local.get 17
            i32.const 0
            i32.ne
            i32.add
            i32.const 1
            i32.add
            local.set 8
            block  ;; label = @5
              local.get 5
              i32.const -33
              i32.and
              local.tee 7
              i32.const 70
              i32.eq
              if  ;; label = @6
                local.get 9
                local.get 8
                i32.const 2147483647
                i32.xor
                i32.gt_s
                br_if 4 (;@2;)
                local.get 9
                i32.const 0
                local.get 9
                i32.const 0
                i32.gt_s
                select
                local.set 6
                br 1 (;@5;)
              end
              local.get 19
              local.get 9
              local.get 9
              i32.const 31
              i32.shr_s
              local.tee 3
              i32.xor
              local.get 3
              i32.sub
              i64.extend_i32_u
              local.get 19
              call $fn_290
              local.tee 6
              i32.sub
              i32.const 1
              i32.le_s
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 6
                  i32.const 1
                  i32.sub
                  local.tee 6
                  i32.const 48
                  i32.store8
                  local.get 19
                  local.get 6
                  i32.sub
                  i32.const 2
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 6
              i32.const 2
              i32.sub
              local.tee 20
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
              local.get 19
              local.get 20
              i32.sub
              local.tee 6
              local.get 8
              i32.const 2147483647
              i32.xor
              i32.gt_s
              br_if 3 (;@2;)
            end
            local.get 6
            local.get 8
            i32.add
            local.tee 3
            local.get 18
            i32.const 2147483647
            i32.xor
            i32.gt_s
            local.tee 5
            br_if 2 (;@2;)
            local.get 3
            local.get 18
            i32.add
            local.set 9
          end
          global.get 1
          i32.eqz
          local.get 15
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 32
            local.get 2
            local.get 9
            local.get 4
            call $fn_98
            i32.const 4
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 15
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 22
            local.get 18
            call $fn_95
            i32.const 5
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          local.get 3
          local.get 4
          i32.const 65536
          i32.xor
          global.get 1
          select
          local.set 3
          global.get 1
          i32.eqz
          local.get 15
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 48
            local.get 2
            local.get 9
            local.get 3
            call $fn_98
            i32.const 6
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                local.get 7
                i32.const 70
                i32.eq
                global.get 1
                select
                local.tee 3
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 16
                    local.get 10
                    local.get 10
                    local.get 16
                    i32.gt_u
                    select
                    local.tee 3
                    local.set 10
                    local.get 13
                    i32.const 16
                    i32.add
                    i32.const 9
                    i32.or
                    local.set 5
                  end
                  loop  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 10
                      i64.load32_u
                      local.get 5
                      call $fn_290
                      local.set 6
                      block  ;; label = @10
                        local.get 3
                        local.get 10
                        i32.ne
                        if  ;; label = @11
                          local.get 6
                          local.get 13
                          i32.const 16
                          i32.add
                          i32.le_u
                          br_if 1 (;@10;)
                          loop  ;; label = @12
                            local.get 6
                            i32.const 1
                            i32.sub
                            local.tee 6
                            i32.const 48
                            i32.store8
                            local.get 6
                            local.get 13
                            i32.const 16
                            i32.add
                            i32.gt_u
                            br_if 0 (;@12;)
                          end
                          br 1 (;@10;)
                        end
                        local.get 5
                        local.get 6
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 6
                        i32.const 1
                        i32.sub
                        local.tee 6
                        i32.const 48
                        i32.store8
                      end
                      local.get 5
                      local.get 6
                      i32.sub
                      local.set 7
                    end
                    global.get 1
                    i32.eqz
                    local.get 15
                    i32.const 7
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 6
                      local.get 7
                      call $fn_95
                      i32.const 7
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 16
                      local.get 10
                      i32.const 4
                      i32.add
                      local.tee 10
                      i32.ge_u
                      local.tee 7
                      br_if 1 (;@8;)
                    end
                  end
                  local.get 17
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    local.get 15
                    i32.const 8
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 22448
                      i32.const 1
                      call $fn_95
                      i32.const 8
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 10
                    local.get 12
                    i32.ge_u
                    local.tee 7
                    local.get 11
                    i32.const 0
                    i32.le_s
                    i32.or
                    local.tee 3
                    br_if 2 (;@6;)
                  end
                  loop  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 10
                      i64.load32_u
                      local.get 5
                      call $fn_290
                      local.tee 6
                      local.get 13
                      i32.const 16
                      i32.add
                      i32.gt_u
                      if  ;; label = @10
                        loop  ;; label = @11
                          local.get 6
                          i32.const 1
                          i32.sub
                          local.tee 6
                          i32.const 48
                          i32.store8
                          local.get 6
                          local.get 13
                          i32.const 16
                          i32.add
                          i32.gt_u
                          br_if 0 (;@11;)
                        end
                      end
                      i32.const 9
                      local.get 11
                      local.get 11
                      i32.const 9
                      i32.ge_s
                      select
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    local.get 15
                    i32.const 9
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 6
                      local.get 3
                      call $fn_95
                      i32.const 9
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 11
                      i32.const 9
                      i32.sub
                      local.set 6
                      local.get 12
                      local.get 10
                      i32.const 4
                      i32.add
                      local.tee 10
                      i32.le_u
                      local.tee 3
                      br_if 4 (;@5;)
                      local.get 11
                      i32.const 9
                      i32.gt_s
                      local.set 3
                      local.get 6
                      local.set 11
                      local.get 3
                      br_if 1 (;@8;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  br_if 2 (;@5;)
                end
                local.get 3
                local.get 11
                i32.const 0
                i32.lt_s
                global.get 1
                select
                local.set 3
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    br_if 1 (;@7;)
                    local.get 12
                    local.get 10
                    i32.const 4
                    i32.add
                    local.get 10
                    local.get 12
                    i32.lt_u
                    select
                    local.set 3
                    local.get 13
                    i32.const 16
                    i32.add
                    local.tee 5
                    i32.const 9
                    i32.or
                    local.set 12
                    local.get 10
                    local.set 7
                  end
                  loop  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 12
                      local.get 7
                      i64.load32_u
                      local.get 12
                      call $fn_290
                      local.tee 6
                      i32.eq
                      if  ;; label = @10
                        local.get 6
                        i32.const 1
                        i32.sub
                        local.tee 6
                        i32.const 48
                        i32.store8
                      end
                      local.get 7
                      local.get 10
                      i32.ne
                      local.set 5
                    end
                    block  ;; label = @9
                      global.get 1
                      i32.const 1
                      local.get 5
                      select
                      i32.eqz
                      if  ;; label = @10
                        local.get 6
                        local.get 13
                        i32.const 16
                        i32.add
                        i32.le_u
                        local.tee 5
                        br_if 1 (;@9;)
                        loop  ;; label = @11
                          local.get 6
                          i32.const 1
                          i32.sub
                          local.tee 6
                          i32.const 48
                          i32.store8
                          local.get 6
                          local.get 13
                          i32.const 16
                          i32.add
                          i32.gt_u
                          local.tee 5
                          br_if 0 (;@11;)
                        end
                        br 1 (;@9;)
                      end
                      global.get 1
                      i32.eqz
                      local.get 15
                      i32.const 10
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 6
                        i32.const 1
                        call $fn_95
                        i32.const 10
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 6
                        i32.const 1
                        i32.add
                        local.set 6
                        local.get 11
                        local.get 21
                        i32.or
                        i32.eqz
                        local.tee 5
                        br_if 1 (;@9;)
                      end
                      global.get 1
                      i32.eqz
                      local.get 15
                      i32.const 11
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        i32.const 22448
                        i32.const 1
                        call $fn_95
                        i32.const 11
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 11
                      local.get 12
                      local.get 6
                      i32.sub
                      local.tee 5
                      i32.gt_s
                      local.set 16
                      local.get 5
                      local.get 11
                      local.get 16
                      select
                      local.set 16
                    end
                    global.get 1
                    i32.eqz
                    local.get 15
                    i32.const 12
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 6
                      local.get 16
                      call $fn_95
                      i32.const 12
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 11
                      local.get 5
                      i32.sub
                      local.set 11
                      local.get 7
                      i32.const 4
                      i32.add
                      local.tee 7
                      local.get 3
                      i32.ge_u
                      local.tee 5
                      br_if 2 (;@7;)
                      local.get 11
                      i32.const 0
                      i32.ge_s
                      local.tee 5
                      br_if 1 (;@8;)
                    end
                  end
                end
                local.get 3
                local.get 11
                i32.const 18
                i32.add
                global.get 1
                select
                local.set 3
                global.get 1
                i32.eqz
                local.get 15
                i32.const 13
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  i32.const 48
                  local.get 3
                  i32.const 18
                  i32.const 0
                  call $fn_98
                  i32.const 13
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                local.get 3
                local.get 19
                local.get 20
                i32.sub
                global.get 1
                select
                local.set 3
                global.get 1
                i32.eqz
                local.get 15
                i32.const 14
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 20
                  local.get 3
                  call $fn_95
                  i32.const 14
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                br_if 2 (;@4;)
              end
              local.get 6
              local.get 11
              global.get 1
              select
              local.set 6
            end
            local.get 3
            local.get 6
            i32.const 9
            i32.add
            global.get 1
            select
            local.set 3
            global.get 1
            i32.eqz
            local.get 15
            i32.const 15
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 48
              local.get 3
              i32.const 9
              i32.const 0
              call $fn_98
              i32.const 15
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
          end
          local.get 3
          local.get 4
          i32.const 8192
          i32.xor
          global.get 1
          select
          local.set 3
          global.get 1
          i32.eqz
          local.get 15
          i32.const 16
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 32
            local.get 2
            local.get 9
            local.get 3
            call $fn_98
            i32.const 16
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 9
            local.get 2
            local.get 9
            i32.gt_s
            select
            local.set 14
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 22
          local.get 5
          i32.const 26
          i32.shl
          i32.const 31
          i32.shr_s
          i32.const 9
          i32.and
          i32.add
          local.set 9
          block  ;; label = @4
            local.get 3
            i32.const 11
            i32.gt_u
            br_if 0 (;@4;)
            i32.const 12
            local.get 3
            i32.sub
            local.set 6
            f64.const 0x1p+4 (;=16;)
            local.set 25
            loop  ;; label = @5
              local.get 25
              f64.const 0x1p+4 (;=16;)
              f64.mul
              local.set 25
              local.get 6
              i32.const 1
              i32.sub
              local.tee 6
              br_if 0 (;@5;)
            end
            local.get 9
            i32.load8_u
            i32.const 45
            i32.eq
            if  ;; label = @5
              local.get 25
              local.get 1
              f64.neg
              local.get 25
              f64.sub
              f64.add
              f64.neg
              local.set 1
              br 1 (;@4;)
            end
            local.get 1
            local.get 25
            f64.add
            local.get 25
            f64.sub
            local.set 1
          end
          local.get 19
          local.get 13
          i32.load offset=44
          local.tee 7
          i32.const 31
          i32.shr_s
          local.tee 6
          local.get 7
          i32.xor
          local.get 6
          i32.sub
          i64.extend_i32_u
          local.get 19
          call $fn_290
          local.tee 6
          i32.eq
          if  ;; label = @4
            local.get 6
            i32.const 1
            i32.sub
            local.tee 6
            i32.const 48
            i32.store8
            local.get 13
            i32.load offset=44
            local.set 7
          end
          local.get 18
          i32.const 2
          i32.or
          local.set 11
          local.get 5
          i32.const 32
          i32.and
          local.set 12
          local.get 6
          i32.const 2
          i32.sub
          local.tee 16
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
          local.set 10
          local.get 13
          i32.const 16
          i32.add
          local.set 7
          loop  ;; label = @4
            local.get 7
            local.set 5
            local.get 7
            local.get 12
            local.get 1
            i32.trunc_sat_f64_s
            local.tee 6
            i32.const 86848
            i32.add
            i32.load8_u
            i32.or
            i32.store8
            local.get 10
            local.get 1
            local.get 6
            f64.convert_i32_s
            f64.sub
            f64.const 0x1p+4 (;=16;)
            f64.mul
            local.tee 1
            f64.const 0x0p+0 (;=0;)
            f64.eq
            i32.and
            local.get 7
            i32.const 1
            i32.add
            local.tee 7
            local.get 13
            i32.const 16
            i32.add
            i32.sub
            i32.const 1
            i32.ne
            i32.or
            i32.eqz
            if  ;; label = @5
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
            br_if 0 (;@4;)
          end
          i32.const -1
          local.set 14
          i32.const 2147483645
          local.get 11
          local.get 19
          local.get 16
          i32.sub
          local.tee 10
          i32.add
          local.tee 6
          i32.sub
          local.get 3
          i32.lt_s
          br_if 1 (;@2;)
          local.get 7
          local.get 13
          i32.const 16
          i32.add
          local.tee 5
          i32.sub
          local.tee 7
          i32.const 2
          i32.sub
          local.get 3
          i32.lt_s
          local.set 14
          local.get 6
          local.get 3
          i32.const 2
          i32.add
          local.get 7
          local.get 14
          select
          local.tee 12
          local.get 7
          local.get 3
          select
          local.tee 3
          i32.add
          local.set 6
        end
        global.get 1
        i32.eqz
        local.get 15
        i32.const 17
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 32
          local.get 2
          local.get 6
          local.get 4
          call $fn_98
          i32.const 17
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 15
        i32.const 18
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 9
          local.get 11
          call $fn_95
          i32.const 18
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 12
        local.get 4
        i32.const 65536
        i32.xor
        global.get 1
        select
        local.set 12
        global.get 1
        i32.eqz
        local.get 15
        i32.const 19
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 48
          local.get 2
          local.get 6
          local.get 12
          call $fn_98
          i32.const 19
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 15
        i32.const 20
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
          local.get 7
          call $fn_95
          i32.const 20
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 3
        local.get 3
        local.get 7
        i32.sub
        global.get 1
        select
        local.set 3
        global.get 1
        i32.eqz
        local.get 15
        i32.const 21
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 48
          local.get 3
          i32.const 0
          i32.const 0
          call $fn_98
          i32.const 21
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 15
        i32.const 22
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 16
          local.get 10
          call $fn_95
          i32.const 22
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 3
        local.get 4
        i32.const 8192
        i32.xor
        global.get 1
        select
        local.set 3
        global.get 1
        i32.eqz
        local.get 15
        i32.const 23
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 32
          local.get 2
          local.get 6
          local.get 3
          call $fn_98
          i32.const 23
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 14
        local.get 2
        local.get 6
        local.get 2
        local.get 6
        i32.gt_s
        select
        global.get 1
        select
        local.set 14
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 13
        i32.const 560
        i32.add
        global.set 0
        local.get 14
        return
      end
      unreachable
    end
    local.set 8
    global.get 2
    i32.load
    local.get 8
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 8
    local.get 0
    i32.store
    local.get 8
    local.get 1
    f64.store offset=4 align=4
    local.get 8
    local.get 2
    i32.store offset=12
    local.get 8
    local.get 3
    i32.store offset=16
    local.get 8
    local.get 4
    i32.store offset=20
    local.get 8
    local.get 5
    i32.store offset=24
    local.get 8
    local.get 6
    i32.store offset=28
    local.get 8
    local.get 7
    i32.store offset=32
    local.get 8
    local.get 9
    i32.store offset=36
    local.get 8
    local.get 10
    i32.store offset=40
    local.get 8
    local.get 11
    i32.store offset=44
    local.get 8
    local.get 12
    i32.store offset=48
    local.get 8
    local.get 13
    i32.store offset=52
    local.get 8
    local.get 14
    i32.store offset=56
    local.get 8
    local.get 16
    i32.store offset=60
    local.get 8
    local.get 17
    i32.store offset=64
    local.get 8
    local.get 18
    i32.store offset=68
    local.get 8
    local.get 19
    i32.store offset=72
    local.get 8
    local.get 20
    i32.store offset=76
    local.get 8
    local.get 21
    i32.store offset=80
    local.get 8
    local.get 22
    i32.store offset=84
    local.get 8
    local.get 24
    i32.store offset=88
    global.get 2
    global.get 2
    i32.load
    i32.const 92
    i32.add
    i32.store
    i32.const 0)
