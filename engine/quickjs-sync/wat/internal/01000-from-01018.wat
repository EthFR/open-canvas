  ;; Function 1018
  ;; Initial table slot: 26
  (func $fn_1018 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64 i64 i64 f64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    block  ;; label = @1
      block (result f64)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.const 0
                  local.get 1
                  i64.const -4294967296
                  i64.and
                  local.tee 9
                  i64.const 12884901888
                  i64.ne
                  select
                  local.tee 2
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;)
                end
                call $fn_853
                f64.convert_i64_s
                br 4 (;@2;)
              end
              block  ;; label = @6
                local.get 3
                i64.load
                local.tee 7
                i64.const -4294967296
                i64.lt_u
                br_if 0 (;@6;)
                local.get 7
                i32.wrap_i64
                local.tee 5
                i32.load16_u offset=6
                i32.const 10
                i32.ne
                br_if 0 (;@6;)
                local.get 5
                i64.load offset=32
                local.tee 8
                i64.const 32
                i64.shr_u
                local.tee 10
                i64.eqz
                i32.eqz
                local.get 10
                i32.wrap_i64
                i32.const 9
                i32.add
                i32.const 17
                i32.lt_u
                i32.and
                br_if 0 (;@6;)
                local.get 0
                local.get 4
                local.get 8
                call $fn_72
                br_if 2 (;@4;)
                br 3 (;@3;)
              end
              local.get 4
              local.get 0
              local.get 7
              i32.const 2
              call $fn_345
              local.tee 7
              i64.store offset=56
              local.get 7
              i64.const 32
              i64.shr_u
              i64.const 4294967291
              i64.sub
              i64.const -2
              i64.ge_u
              if  ;; label = @6
                local.get 0
                local.get 1
                local.get 5
                local.get 4
                i32.const 56
                i32.add
                call $fn_852
                local.set 8
                local.get 0
                local.get 7
                call $fn_19
                local.get 8
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                br_if 2 (;@4;)
                local.get 0
                local.get 4
                local.get 8
                call $fn_104
                i32.eqz
                br_if 3 (;@3;)
                br 2 (;@4;)
              end
              local.get 0
              local.get 4
              local.get 7
              call $fn_104
              i32.eqz
              br_if 2 (;@3;)
              br 1 (;@4;)
            end
            local.get 4
            i32.const 0
            i32.const 56
            memory.fill
            local.get 4
            i64.const 4607182418800017408
            i64.store offset=16
            i32.const 7
            local.get 2
            i32.const 0
            local.get 2
            i32.const 0
            i32.gt_s
            select
            local.tee 2
            local.get 2
            i32.const 7
            i32.ge_s
            select
            local.set 6
            loop  ;; label = @5
              local.get 5
              local.get 6
              i32.ne
              if  ;; label = @6
                local.get 5
                i32.const 3
                i32.shl
                local.set 2
                local.get 5
                i32.const 1
                i32.add
                local.set 5
                local.get 0
                local.get 2
                local.get 4
                i32.add
                local.get 2
                local.get 3
                i32.add
                i64.load
                call $fn_72
                i32.eqz
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
            end
            local.get 4
            i32.const 1
            call $fn_851
            br 2 (;@2;)
          end
          i64.const 25769803776
          local.set 1
          br 2 (;@1;)
        end
        local.get 4
        f64.load
        local.tee 11
        f64.trunc
        f64.const 0x0p+0 (;=0;)
        f64.add
        f64.const nan (;=nan;)
        local.get 11
        f64.abs
        f64.const 0x1.eb208c2dcp+52 (;=8.64e+15;)
        f64.le
        select
      end
      local.set 11
      block  ;; label = @2
        local.get 0
        local.get 1
        i32.const 10
        call $fn_86
        local.tee 7
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 7
        block (result i64)  ;; label = @3
          block  ;; label = @4
            local.get 11
            f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
            f64.le
            local.get 11
            f64.const -0x1p+31 (;=-2.14748e+09;)
            f64.ge
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 11
              i64.reinterpret_f64
              local.set 1
              br 1 (;@4;)
            end
            local.get 11
            i64.reinterpret_f64
            local.tee 1
            local.get 11
            i32.trunc_sat_f64_s
            local.tee 5
            f64.convert_i32_s
            i64.reinterpret_f64
            i64.ne
            br_if 0 (;@4;)
            local.get 5
            i64.extend_i32_u
            br 1 (;@3;)
          end
          i64.const -42949672960
          local.get 1
          i64.const 9221120279990763520
          i64.sub
          local.get 11
          i64.reinterpret_f64
          i64.const 9223372036854775807
          i64.and
          i64.const 9218868437227405312
          i64.gt_u
          select
        end
        call $fn_178
        drop
        local.get 9
        i64.const 12884901888
        i64.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 7
        local.get 5
        local.get 5
        i32.const 19
        call $fn_850
        local.set 1
        local.get 0
        local.get 7
        call $fn_19
        br 1 (;@1;)
      end
      local.get 7
      local.set 1
    end
    local.get 4
    i32.const -64
    i32.sub
    global.set 0
    local.get 1)
  ;; Function 1019
  ;; Initial table slot: 25
  (func $fn_1019 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.ne
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_278
          br 1 (;@2;)
        end
        local.get 3
        i64.load
        local.tee 1
        i64.const -38654705664
        i64.ge_u
        if  ;; label = @3
          local.get 1
          i32.wrap_i64
          local.tee 3
          local.get 3
          i32.load
          i32.const 1
          i32.add
          i32.store
        end
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    i32.const 8
                    local.get 1
                    i64.const 32
                    i64.shr_u
                    i32.wrap_i64
                    local.tee 3
                    local.get 3
                    i32.const 8
                    i32.sub
                    i32.const -17
                    i32.lt_u
                    select
                    i32.const 9
                    i32.add
                    br_table 7 (;@1;) 4 (;@4;) 2 (;@6;) 2 (;@6;) 4 (;@4;) 4 (;@4;) 4 (;@4;) 4 (;@4;) 3 (;@5;) 0 (;@8;) 0 (;@8;) 4 (;@4;) 4 (;@4;) 4 (;@4;) 4 (;@4;) 4 (;@4;) 7 (;@1;) 1 (;@7;) 4 (;@4;)
                  end
                  local.get 0
                  local.get 1
                  i64.extend32_s
                  call $fn_412
                  local.set 1
                  br 6 (;@1;)
                end
                local.get 1
                i64.const 9221120279990763520
                i64.add
                local.tee 4
                i64.const 52
                i64.shr_u
                i32.wrap_i64
                i32.const 2047
                i32.and
                local.tee 3
                i32.const 2047
                i32.ne
                if  ;; label = @7
                  block  ;; label = @8
                    block (result i32)  ;; label = @9
                      local.get 4
                      i64.const 4503599627370495
                      i64.and
                      local.tee 1
                      i64.const 0
                      i64.ne
                      local.get 3
                      i32.or
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.const 0
                        call $fn_215
                        br 1 (;@9;)
                      end
                      local.get 3
                      i32.const 1023
                      i32.lt_u
                      br_if 1 (;@8;)
                      local.get 1
                      i64.const 4503599627370496
                      i64.or
                      local.set 1
                      block (result i32)  ;; label = @10
                        local.get 3
                        i32.const 1074
                        i32.le_u
                        if  ;; label = @11
                          local.get 1
                          i64.const -1
                          i32.const 1075
                          local.get 3
                          i32.sub
                          i64.extend_i32_u
                          local.tee 5
                          i64.shl
                          i64.const -1
                          i64.xor
                          i64.and
                          i64.const 0
                          i64.ne
                          br_if 3 (;@8;)
                          local.get 1
                          local.get 5
                          i64.shr_u
                          local.set 1
                          i32.const 0
                          br 1 (;@10;)
                        end
                        local.get 3
                        i32.const 1075
                        i32.sub
                      end
                      local.set 3
                      local.get 2
                      i32.const 0
                      i32.store
                      local.get 2
                      block (result i32)  ;; label = @10
                        i64.const 0
                        local.get 1
                        i64.sub
                        local.get 1
                        local.get 4
                        i64.const 0
                        i64.lt_s
                        select
                        local.tee 1
                        i64.const 2147483648
                        i64.add
                        i64.const 4294967295
                        i64.le_u
                        if  ;; label = @11
                          local.get 2
                          local.get 1
                          i64.store32 offset=8
                          i32.const 1
                          br 1 (;@10;)
                        end
                        local.get 2
                        local.get 1
                        i64.store offset=8 align=4
                        i32.const 2
                      end
                      i32.store offset=4
                      local.get 0
                      local.get 2
                      local.get 3
                      call $fn_716
                    end
                    local.tee 3
                    i32.eqz
                    br_if 6 (;@2;)
                    local.get 0
                    local.get 3
                    call $fn_194
                    local.set 1
                    br 7 (;@1;)
                  end
                  local.get 0
                  i32.const 9749
                  i32.const 0
                  call $fn_50
                  br 5 (;@2;)
                end
                local.get 0
                i32.const 6016
                i32.const 0
                call $fn_50
                br 4 (;@2;)
              end
              local.get 0
              local.get 1
              call $fn_700
              local.set 1
              br 4 (;@1;)
            end
            local.get 0
            local.get 1
            i32.const 1
            call $fn_181
            local.tee 1
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.ne
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
        end
        local.get 0
        local.get 1
        call $fn_19
        local.get 0
        i32.const 6057
        i32.const 0
        call $fn_22
      end
      i64.const 25769803776
      local.set 1
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1020
  ;; Initial table slot: 24
  (func $fn_1020 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32)
    local.get 1
    i64.const -4294967296
    i64.and
    i64.const 12884901888
    i64.ne
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_278
      i64.const 25769803776
      return
    end
    block (result i64)  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i64.load
        local.tee 1
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.eq
        br_if 0 (;@2;)
        i64.const 25769803776
        local.get 0
        local.get 1
        call $fn_40
        local.tee 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 1 (;@1;)
        drop
        local.get 1
        i32.wrap_i64
        local.set 4
      end
      local.get 0
      local.get 4
      i32.const 3
      call $fn_529
    end)
  ;; Function 1021
  ;; Initial table slot: 22
  (func $fn_1021 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64)
    local.get 0
    local.get 3
    i64.load
    call $fn_274
    i32.const 0
    i32.ne
    i64.extend_i32_u
    i64.const 4294967296
    i64.or
    local.set 4
    local.get 1
    i64.const -4294967296
    i64.and
    i64.const 12884901888
    i64.eq
    if  ;; label = @1
      local.get 4
      return
    end
    local.get 0
    local.get 1
    i32.const 6
    call $fn_86
    local.tee 1
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.ne
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 4
      call $fn_178
      drop
    end
    local.get 1)
  ;; Function 1022
  ;; Initial table slot: 21
  (func $fn_1022 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 f64 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.eqz
          if  ;; label = @4
            br 1 (;@3;)
          end
          local.get 3
          i64.load
          local.tee 4
          i64.const -38654705664
          i64.ge_u
          if  ;; label = @4
            local.get 4
            i32.wrap_i64
            local.tee 2
            local.get 2
            i32.load
            i32.const 1
            i32.add
            i32.store
          end
          local.get 0
          local.get 4
          call $fn_110
          local.tee 4
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 4
          i64.const 32
          i64.shr_u
          local.tee 5
          i64.const 4294967287
          i64.ne
          if  ;; label = @4
            local.get 5
            i32.wrap_i64
            i32.const 7
            i32.ne
            br_if 1 (;@3;)
            local.get 4
            i64.const 4294967295
            i64.and
            local.set 4
            br 1 (;@3;)
          end
          block (result f64)  ;; label = @4
            local.get 4
            i32.wrap_i64
            local.tee 2
            i32.load offset=4
            local.tee 3
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 2
              i32.load offset=8
              f64.convert_i32_s
              br 1 (;@4;)
            end
            local.get 2
            i32.const 4
            i32.add
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.const 31
            i32.shr_u
            local.set 3
            local.get 8
            i32.const 12
            i32.add
            local.get 2
            call $fn_705
            local.set 5
            block (result i64)  ;; label = @5
              local.get 8
              i32.load offset=12
              local.tee 2
              i32.const 1023
              i32.gt_s
              if  ;; label = @6
                i64.const 0
                local.set 5
                i64.const 9218868437227405312
                br 1 (;@5;)
              end
              local.get 5
              i64.const 11
              i64.shr_u
              i64.const 1
              i64.and
              local.get 5
              i64.const 1
              i64.and
              local.get 5
              i64.const 1
              i64.shr_u
              i64.or
              i64.add
              i64.const 511
              i64.add
              local.tee 6
              i64.const 0
              local.get 6
              i64.const 0
              i64.gt_s
              select
              i64.const 10
              i64.shr_u
              i64.const 4503599627370495
              i64.and
              local.set 5
              local.get 2
              local.get 6
              i64.const 63
              i64.shr_u
              i32.wrap_i64
              i32.add
              i32.const 1023
              i32.add
              i64.extend_i32_u
              i64.const 52
              i64.shl
            end
            local.get 5
            local.get 3
            i64.extend_i32_u
            i64.const 63
            i64.shl
            i64.or
            i64.or
            f64.reinterpret_i64
          end
          local.set 7
          local.get 0
          local.get 4
          call $fn_19
          block  ;; label = @4
            local.get 7
            f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
            f64.le
            local.get 7
            f64.const -0x1p+31 (;=-2.14748e+09;)
            f64.ge
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 7
              i64.reinterpret_f64
              local.set 4
              br 1 (;@4;)
            end
            local.get 7
            i64.reinterpret_f64
            local.tee 4
            local.get 7
            i32.trunc_sat_f64_s
            local.tee 2
            f64.convert_i32_s
            i64.reinterpret_f64
            i64.ne
            br_if 0 (;@4;)
            local.get 2
            i64.extend_i32_u
            local.set 4
            br 1 (;@3;)
          end
          i64.const -42949672960
          local.get 4
          i64.const 9221120279990763520
          i64.sub
          local.get 7
          i64.reinterpret_f64
          i64.const 9223372036854775807
          i64.and
          i64.const 9218868437227405312
          i64.gt_u
          select
          local.set 4
        end
        local.get 1
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.const 4
        call $fn_86
        local.tee 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        local.get 4
        call $fn_178
        drop
        br 1 (;@1;)
      end
      local.get 4
      local.set 1
    end
    local.get 8
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1023
  ;; Initial table slot: 20
  (func $fn_1023 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i64)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 3
      i64.load
      local.tee 6
      i64.const -4294967297
      i64.le_u
      if  ;; label = @2
        local.get 0
        call $fn_37
        i64.const 25769803776
        return
      end
      local.get 6
      i32.wrap_i64
      local.tee 2
      local.get 2
      i32.load
      i32.const 1
      i32.add
      i32.store
      i64.const 25769803776
      i64.const 12884901888
      local.get 0
      local.get 1
      i32.const 64
      local.get 6
      i32.const 3
      call $fn_30
      i32.const 0
      i32.lt_s
      select
      return
    end
    local.get 5
    i64.load
    local.tee 1
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 1
      i32.wrap_i64
      local.tee 0
      local.get 0
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 1)
  ;; Function 1024
  ;; Initial table slot: 8
  (func $fn_1024 (type 23) (param i32 i64 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block (result i64)  ;; label = @1
      local.get 0
      i32.load offset=16
      i32.load offset=128
      global.get 0
      local.tee 7
      local.tee 12
      local.get 1
      i32.wrap_i64
      i32.load offset=32
      local.tee 10
      i32.load offset=16
      local.tee 8
      local.get 3
      i32.add
      local.tee 11
      i32.const 3
      i32.shl
      local.tee 9
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 0
        call $fn_116
        i64.const 25769803776
        br 1 (;@1;)
      end
      local.get 8
      i32.const 0
      local.get 8
      i32.const 0
      i32.gt_s
      select
      local.set 13
      local.get 10
      i32.const 24
      i32.add
      local.set 14
      local.get 7
      local.get 9
      i32.const 15
      i32.add
      i32.const -16
      i32.and
      i32.sub
      local.tee 7
      global.set 0
      loop (result i64)  ;; label = @2
        local.get 6
        local.get 13
        i32.eq
        if (result i64)  ;; label = @3
          i32.const 0
          local.set 6
          local.get 3
          i32.const 0
          local.get 3
          i32.const 0
          i32.gt_s
          select
          local.set 3
          local.get 7
          local.get 8
          i32.const 3
          i32.shl
          i32.add
          local.set 8
          loop  ;; label = @4
            local.get 3
            local.get 6
            i32.eq
            i32.eqz
            if  ;; label = @5
              local.get 8
              local.get 6
              i32.const 3
              i32.shl
              local.tee 9
              i32.add
              local.get 4
              local.get 9
              i32.add
              i64.load
              i64.store
              local.get 6
              i32.const 1
              i32.add
              local.set 6
              br 1 (;@4;)
            end
          end
          local.get 5
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 2
            call $fn_69
            local.set 3
            local.get 0
            local.get 10
            i64.load
            local.tee 1
            local.get 1
            local.get 2
            local.get 3
            select
            local.get 11
            local.get 7
            call $fn_338
            br 3 (;@1;)
          end
          local.get 0
          local.get 10
          i64.load
          local.get 10
          i64.load offset=8
          local.get 11
          local.get 7
          call $fn_28
        else
          local.get 7
          local.get 6
          i32.const 3
          i32.shl
          local.tee 9
          i32.add
          local.get 9
          local.get 14
          i32.add
          i64.load
          i64.store
          local.get 6
          i32.const 1
          i32.add
          local.set 6
          br 1 (;@2;)
        end
      end
    end
    local.get 12
    global.set 0)
  ;; Function 1025
  ;; Initial table slot: 19
  (func $fn_1025 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 1
    i64.const -4294967297
    i64.le_u
    if  ;; label = @1
      local.get 0
      i32.const 23298
      i32.const 0
      call $fn_22
      i64.const 25769803776
      return
    end
    block  ;; label = @1
      local.get 1
      i32.wrap_i64
      local.tee 2
      i32.load16_u offset=6
      i32.const 12
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=36
      i32.const 19
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 15633
      i32.const 0
      call $fn_22
      i64.const 25769803776
      return
    end
    local.get 0
    local.get 1
    i32.const 39
    call $fn_86)
  ;; Function 1026
  ;; Initial table slot: 18
  (func $fn_1026 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    local.get 6
    i32.const 8
    i32.add
    local.tee 5
    i32.const 0
    call $fn_67
    drop
    local.get 5
    i32.const 40
    call $fn_53
    drop
    local.get 4
    i32.const -2
    i32.and
    i32.const 2
    i32.eq
    if  ;; label = @1
      local.get 5
      i32.const 24107
      call $via_QTS_Dump_124
      drop
    end
    local.get 6
    i32.const 8
    i32.add
    local.tee 5
    i32.const 11012
    call $via_QTS_Dump_124
    drop
    local.get 4
    i32.const -3
    i32.and
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 5
      i32.const 42
      call $fn_53
      drop
    end
    local.get 6
    i32.const 8
    i32.add
    i32.const 23249
    call $via_QTS_Dump_124
    drop
    i32.const 0
    local.set 5
    local.get 2
    i32.const 1
    i32.sub
    local.tee 7
    i32.const 0
    local.get 7
    i32.const 0
    i32.gt_s
    select
    local.set 8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          loop  ;; label = @4
            local.get 5
            local.get 8
            i32.ne
            if  ;; label = @5
              local.get 5
              if  ;; label = @6
                local.get 6
                i32.const 8
                i32.add
                i32.const 44
                call $fn_53
                drop
              end
              local.get 5
              i32.const 3
              i32.shl
              local.set 9
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              local.get 6
              i32.const 8
              i32.add
              local.get 3
              local.get 9
              i32.add
              i64.load
              call $fn_140
              i32.eqz
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          local.get 6
          i32.const 8
          i32.add
          local.tee 5
          i32.const 24128
          call $via_QTS_Dump_124
          drop
          local.get 2
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 5
            local.get 3
            local.get 7
            i32.const 3
            i32.shl
            i32.add
            i64.load
            call $fn_140
            br_if 1 (;@3;)
          end
          local.get 6
          i32.const 8
          i32.add
          local.tee 2
          i32.const 22496
          call $via_QTS_Dump_124
          drop
          i64.const 12884901888
          local.set 11
          local.get 2
          call $fn_60
          local.tee 10
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 0
          local.get 0
          i64.load offset=208
          local.get 10
          i32.const 3
          i32.const -1
          call $fn_424
          local.set 11
          local.get 0
          local.get 10
          call $fn_19
          local.get 11
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 1
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.eq
          br_if 2 (;@1;)
          local.get 0
          local.get 1
          i32.const 63
          local.get 1
          i32.const 0
          call $fn_24
          local.tee 10
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          block  ;; label = @4
            local.get 10
            i64.const -4294967297
            i64.gt_u
            br_if 0 (;@4;)
            local.get 0
            local.get 10
            call $fn_19
            local.get 0
            local.get 1
            call $fn_398
            local.tee 2
            i32.eqz
            br_if 2 (;@2;)
            local.get 2
            i32.load offset=56
            local.get 4
            i32.const 1
            i32.shl
            i32.load16_u offset=29264
            i32.const 3
            i32.shl
            i32.add
            i64.load
            local.tee 10
            i64.const -38654705664
            i64.lt_u
            br_if 0 (;@4;)
            local.get 10
            i32.wrap_i64
            local.tee 2
            local.get 2
            i32.load
            i32.const 1
            i32.add
            i32.store
          end
          local.get 0
          local.get 11
          local.get 10
          i32.const 1
          call $fn_280
          local.get 0
          local.get 10
          call $fn_19
          i32.const 0
          i32.ge_s
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 6
        i32.load offset=8
        i32.load offset=16
        local.tee 2
        i32.const 16
        i32.add
        local.get 6
        i32.load offset=12
        local.get 2
        i32.load offset=4
        call_indirect (type 0)
        i64.const 12884901888
        local.set 11
      end
      local.get 0
      local.get 11
      call $fn_19
      i64.const 25769803776
      local.set 11
    end
    local.get 6
    i32.const 32
    i32.add
    global.set 0
    local.get 11)
  ;; Function 1027
  ;; Initial table slot: 17
  (func $fn_1027 (type 2) (param i32 i64 i32 i32) (result i64)
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const 12884901888
      i64.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      i32.load offset=148
      i32.load offset=8
      local.get 1
      i32.wrap_i64
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 1
      call $fn_86
      return
    end
    local.get 3
    i64.load
    local.tee 1
    i64.const -8589934592
    i64.and
    i64.const 8589934592
    i64.eq
    if  ;; label = @1
      local.get 0
      call $fn_103
      return
    end
    local.get 0
    local.get 1
    call $fn_38)
  ;; Function 1028
  ;; Initial table slot: 16
  (func $fn_1028 (type 2) (param i32 i64 i32 i32) (result i64)
    block (result i64)  ;; label = @1
      block  ;; label = @2
        local.get 1
        call $fn_434
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.load8_u offset=16
        i32.const 1
        i32.and
        local.get 2
        i32.const 0
        i32.gt_s
        i32.or
        br_if 0 (;@2;)
        i64.const 12884901888
        local.get 3
        i32.load16_u offset=17 align=1
        i32.const 1
        i32.and
        br_if 1 (;@1;)
        drop
      end
      local.get 0
      i32.const 7256
      i32.const 0
      call $fn_22
      i64.const 25769803776
    end)
  ;; Function 1029
  ;; Initial table slot: 233
  (func $fn_1029 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64)
    i64.const 4294967296
    local.set 1
    local.get 3
    i64.load
    local.tee 4
    i64.const -4294967296
    i64.ge_u
    if (result i64)  ;; label = @1
      local.get 4
      i32.wrap_i64
      i32.load16_u offset=6
      i32.const 3
      i32.eq
      i64.extend_i32_u
      i64.const 4294967296
      i64.or
    else
      i64.const 4294967296
    end)
  ;; Function 1030
  ;; Initial table slot: 234
  (func $fn_1030 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64)
    local.get 1
    i64.const -4294967297
    i64.le_u
    if  ;; label = @1
      local.get 0
      call $fn_37
      i64.const 25769803776
      return
    end
    i64.const 25769803776
    local.set 5
    block (result i64)  ;; label = @1
      local.get 0
      local.get 1
      i32.const 58
      local.get 1
      i32.const 0
      call $fn_24
      local.tee 4
      i64.const -4294967296
      i64.and
      i64.const 12884901888
      i64.eq
      if  ;; label = @2
        local.get 0
        i32.const 162
        call $fn_51
        br 1 (;@1;)
      end
      local.get 0
      local.get 4
      call $fn_64
    end
    local.tee 4
    i64.const -4294967296
    i64.and
    local.tee 6
    i64.const 25769803776
    i64.ne
    if (result i64)  ;; label = @1
      block (result i64)  ;; label = @2
        local.get 0
        local.get 1
        i32.const 54
        local.get 1
        i32.const 0
        call $fn_24
        local.tee 1
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.eq
        if  ;; label = @3
          local.get 0
          i32.const 47
          call $fn_51
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        call $fn_64
      end
      local.tee 1
      i64.const -4294967296
      i64.and
      local.tee 5
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        local.get 0
        local.get 4
        call $fn_19
        i64.const 25769803776
        return
      end
      block  ;; label = @2
        local.get 6
        i64.const -30064771072
        i64.eq
        if  ;; label = @3
          local.get 4
          i32.wrap_i64
          i32.load offset=4
          i32.const 2147483647
          i32.and
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 5
        i64.const -30064771072
        i64.eq
        if  ;; label = @3
          local.get 1
          i32.wrap_i64
          i32.load offset=4
          i32.const 2147483647
          i32.and
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 24671
        local.get 4
        i32.const 24114
        call $fn_198
        local.set 4
      end
      local.get 0
      local.get 4
      local.get 1
      call $fn_279
    else
      i64.const 25769803776
    end)
  ;; Function 1031
  ;; Initial table slot: 178
  (func $fn_1031 (type 7) (param i32 i64) (result i64)
    local.get 1
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 1
      i32.wrap_i64
      local.tee 0
      local.get 0
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 1)
  ;; Function 1032
  ;; Initial table slot: 237
  (func $fn_1032 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    i64.const 25769803776
    local.set 5
    block  ;; label = @1
      block (result i64)  ;; label = @2
        block  ;; label = @3
          local.get 1
          i64.const -4294967296
          i64.lt_u
          br_if 0 (;@3;)
          local.get 1
          i32.wrap_i64
          i32.load8_u offset=5
          i32.const 16
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          local.get 2
          i64.extend_i32_u
          i64.store offset=8
          local.get 0
          local.get 1
          i32.const 1
          local.get 8
          i32.const 8
          i32.add
          call $fn_175
          br 1 (;@2;)
        end
        local.get 0
        call $fn_66
      end
      local.tee 4
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      local.get 2
      i32.const 0
      i32.gt_s
      select
      i64.extend_i32_u
      local.set 7
      i64.const 0
      local.set 1
      block  ;; label = @2
        loop  ;; label = @3
          local.get 1
          local.get 7
          i64.ne
          if  ;; label = @4
            local.get 3
            local.get 1
            i32.wrap_i64
            i32.const 3
            i32.shl
            i32.add
            i64.load
            local.tee 6
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
              local.get 6
              i32.wrap_i64
              local.tee 9
              local.get 9
              i32.load
              i32.const 1
              i32.add
              i32.store
            end
            local.get 0
            local.get 4
            local.get 1
            local.get 6
            i32.const 16384
            call $fn_239
            local.get 1
            i64.const 1
            i64.add
            local.set 1
            i32.const 0
            i32.ge_s
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        local.get 0
        local.get 4
        i32.const 50
        local.get 2
        i32.const 0
        i32.ge_s
        if (result i64)  ;; label = @3
          local.get 2
          i64.extend_i32_u
        else
          i64.const -42949672960
          local.get 2
          f64.convert_i32_u
          i64.reinterpret_f64
          local.tee 1
          i64.const 9221120279990763520
          i64.sub
          local.get 1
          i64.const 9218868437227405312
          i64.gt_u
          select
        end
        call $fn_59
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 4
        local.set 5
        br 1 (;@1;)
      end
      local.get 0
      local.get 4
      call $fn_19
    end
    local.get 8
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 1033
  ;; Initial table slot: 236
  (func $fn_1033 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i64 i64 i64 i64 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 13
    global.set 0
    local.get 3
    i64.load
    local.set 4
    i32.const 1
    local.set 14
    block  ;; label = @1
      block  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 2
          i32.const 2
          i32.lt_s
          if  ;; label = @4
            i64.const 12884901888
            local.set 10
            i64.const 12884901888
            br 1 (;@3;)
          end
          i64.const 12884901888
          local.get 3
          i64.load offset=8
          local.tee 10
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.eq
          br_if 0 (;@3;)
          drop
          i64.const 12884901888
          local.set 11
          i64.const 12884901888
          local.set 6
          i64.const 12884901888
          local.set 7
          i64.const 12884901888
          local.set 9
          i64.const 12884901888
          local.set 5
          local.get 0
          local.get 10
          call $fn_79
          br_if 1 (;@2;)
          i32.const 0
          local.set 14
          i64.const 12884901888
          local.get 2
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          drop
          local.get 3
          i64.load offset=16
        end
        local.set 12
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    local.get 4
                    i32.const 226
                    local.get 4
                    i32.const 0
                    call $fn_24
                    local.tee 11
                    i64.const -4294967296
                    i64.and
                    local.tee 6
                    i64.const 8589934592
                    i64.eq
                    local.get 6
                    i64.const 12884901888
                    i64.eq
                    i32.or
                    i32.eqz
                    if  ;; label = @9
                      local.get 6
                      i64.const 25769803776
                      i64.eq
                      br_if 4 (;@5;)
                      local.get 0
                      local.get 11
                      call $fn_48
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.const 15695
                        i32.const 0
                        call $fn_22
                        br 5 (;@5;)
                      end
                      i64.const 12884901888
                      local.set 7
                      block (result i64)  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i64.const -4294967296
                          i64.lt_u
                          br_if 0 (;@11;)
                          local.get 1
                          i32.wrap_i64
                          i32.load8_u offset=5
                          i32.const 16
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          local.get 1
                          i32.const 0
                          i32.const 0
                          call $fn_175
                          br 1 (;@10;)
                        end
                        local.get 0
                        call $fn_66
                      end
                      local.tee 6
                      i64.const -4294967296
                      i64.and
                      i64.const 25769803776
                      i64.eq
                      br_if 5 (;@4;)
                      local.get 0
                      local.get 4
                      local.get 11
                      call $fn_244
                      local.tee 5
                      i64.const -4294967296
                      i64.and
                      i64.const 25769803776
                      i64.eq
                      if  ;; label = @10
                        i64.const 12884901888
                        local.set 9
                        br 8 (;@2;)
                      end
                      local.get 0
                      local.get 5
                      i32.const 110
                      local.get 5
                      i32.const 0
                      call $fn_24
                      local.tee 9
                      i64.const -4294967296
                      i64.and
                      i64.const 25769803776
                      i64.eq
                      br_if 7 (;@2;)
                      loop  ;; label = @10
                        local.get 0
                        local.get 5
                        local.get 9
                        local.get 13
                        i32.const 8
                        i32.add
                        call $fn_57
                        local.tee 4
                        i64.const -4294967296
                        i64.and
                        i64.const 25769803776
                        i64.eq
                        br_if 8 (;@2;)
                        local.get 13
                        i32.load offset=8
                        if  ;; label = @11
                          br 5 (;@6;)
                        end
                        block  ;; label = @11
                          local.get 14
                          if  ;; label = @12
                            local.get 4
                            local.set 1
                            br 1 (;@11;)
                          end
                          local.get 13
                          local.get 4
                          i64.store offset=16
                          local.get 13
                          local.get 8
                          i64.const 4294967295
                          i64.and
                          i64.store offset=24
                          local.get 0
                          local.get 10
                          local.get 12
                          i32.const 2
                          local.get 13
                          i32.const 16
                          i32.add
                          call $fn_28
                          local.set 1
                          local.get 0
                          local.get 4
                          call $fn_19
                          local.get 1
                          i64.const -4294967296
                          i64.and
                          i64.const 25769803776
                          i64.eq
                          br_if 3 (;@8;)
                        end
                        local.get 0
                        local.get 6
                        local.get 8
                        local.get 1
                        call $fn_100
                        i32.const 0
                        i32.lt_s
                        br_if 2 (;@8;)
                        local.get 8
                        i64.const 1
                        i64.add
                        local.set 8
                        br 0 (;@10;)
                      end
                      unreachable
                    end
                    local.get 0
                    local.get 4
                    call $fn_38
                    local.tee 7
                    i64.const -4294967296
                    i64.and
                    i64.const 25769803776
                    i64.eq
                    br_if 1 (;@7;)
                    local.get 0
                    local.get 13
                    i32.const 8
                    i32.add
                    local.get 7
                    call $fn_56
                    i32.const 0
                    i32.lt_s
                    br_if 1 (;@7;)
                    local.get 13
                    block (result i64)  ;; label = @9
                      local.get 13
                      i64.load offset=8
                      local.tee 4
                      i64.const 2147483648
                      i64.add
                      i64.const 4294967295
                      i64.le_u
                      if  ;; label = @10
                        local.get 4
                        i64.const 4294967295
                        i64.and
                        br 1 (;@9;)
                      end
                      i64.const -42949672960
                      local.get 4
                      f64.convert_i64_s
                      i64.reinterpret_f64
                      local.tee 6
                      i64.const 9221120279990763520
                      i64.sub
                      local.get 6
                      i64.const 9223372036854775807
                      i64.and
                      i64.const 9218868437227405312
                      i64.gt_u
                      select
                    end
                    local.tee 5
                    i64.store offset=16
                    block (result i64)  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        i64.const -4294967296
                        i64.lt_u
                        br_if 0 (;@10;)
                        local.get 1
                        i32.wrap_i64
                        i32.load8_u offset=5
                        i32.const 16
                        i32.and
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        local.get 1
                        i32.const 1
                        local.get 13
                        i32.const 16
                        i32.add
                        call $fn_175
                        br 1 (;@9;)
                      end
                      local.get 0
                      i64.const 12884901888
                      i32.const 1
                      local.get 13
                      i32.const 16
                      i32.add
                      call $fn_393
                    end
                    local.set 6
                    local.get 0
                    local.get 5
                    call $fn_19
                    local.get 6
                    i64.const -4294967296
                    i64.and
                    i64.const 25769803776
                    i64.eq
                    br_if 4 (;@4;)
                    i64.const 0
                    local.set 5
                    local.get 4
                    i64.const 0
                    local.get 4
                    i64.const 0
                    i64.gt_s
                    select
                    local.set 8
                    loop  ;; label = @9
                      local.get 5
                      local.get 8
                      i64.eq
                      if  ;; label = @10
                        i64.const 12884901888
                        local.set 9
                        i64.const 12884901888
                        local.set 5
                        br 4 (;@6;)
                      end
                      i64.const 12884901888
                      local.set 9
                      local.get 0
                      local.get 7
                      local.get 5
                      call $via_QTS_Dump_114
                      local.tee 4
                      i64.const -4294967296
                      i64.and
                      i64.const 25769803776
                      i64.eq
                      br_if 6 (;@3;)
                      block  ;; label = @10
                        local.get 14
                        if  ;; label = @11
                          local.get 4
                          local.set 1
                          br 1 (;@10;)
                        end
                        local.get 13
                        local.get 4
                        i64.store offset=16
                        local.get 13
                        local.get 5
                        i64.const 4294967295
                        i64.and
                        i64.store offset=24
                        local.get 0
                        local.get 10
                        local.get 12
                        i32.const 2
                        local.get 13
                        i32.const 16
                        i32.add
                        call $fn_28
                        local.set 1
                        local.get 0
                        local.get 4
                        call $fn_19
                        local.get 1
                        i64.const -4294967296
                        i64.and
                        i64.const 25769803776
                        i64.eq
                        br_if 7 (;@3;)
                      end
                      local.get 0
                      local.get 6
                      local.get 5
                      local.get 1
                      call $fn_100
                      local.get 5
                      i64.const 1
                      i64.add
                      local.set 5
                      i32.const 0
                      i32.ge_s
                      br_if 0 (;@9;)
                    end
                    br 5 (;@3;)
                  end
                  local.get 0
                  local.get 5
                  i32.const 1
                  call $fn_68
                  drop
                  br 5 (;@2;)
                end
                i64.const 12884901888
                local.set 6
                br 2 (;@4;)
              end
              local.get 0
              local.get 6
              i32.const 50
              local.get 8
              i32.wrap_i64
              local.tee 2
              i32.const 0
              i32.ge_s
              if (result i64)  ;; label = @6
                local.get 8
                i64.const 2147483647
                i64.and
              else
                i64.const -42949672960
                local.get 2
                f64.convert_i32_u
                i64.reinterpret_f64
                local.tee 1
                i64.const 9221120279990763520
                i64.sub
                local.get 1
                i64.const 9218868437227405312
                i64.gt_u
                select
              end
              call $fn_59
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
              br 4 (;@1;)
            end
            i64.const 12884901888
            local.set 6
            i64.const 12884901888
            local.set 7
          end
          i64.const 12884901888
          local.set 9
        end
        i64.const 12884901888
        local.set 5
      end
      local.get 0
      local.get 6
      call $fn_19
      i64.const 25769803776
      local.set 6
    end
    local.get 0
    local.get 7
    call $fn_19
    local.get 0
    local.get 11
    call $fn_19
    local.get 0
    local.get 5
    call $fn_19
    local.get 0
    local.get 9
    call $fn_19
    local.get 13
    i32.const 32
    i32.add
    global.set 0
    local.get 6)
  ;; Function 1034
  ;; Initial table slot: 7
  (func $fn_1034 (type 23) (param i32 i64 i64 i32 i32 i32) (result i64)
    local.get 0
    i32.const 8
    call $fn_63
    local.tee 5
    if  ;; label = @1
      local.get 5
      i32.const 0
      i32.store
      local.get 5
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      call $via_QTS_Eval_505
      local.tee 3
      i32.store offset=4
      block  ;; label = @2
        local.get 3
        i32.eqz
        if  ;; label = @3
          local.get 5
          i32.const 4
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        local.get 3
        call $via_QTS_Eval_321
        local.tee 2
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        call $fn_19
        local.get 0
        local.get 1
        i32.const 48
        call $fn_86
        local.tee 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        local.get 1
        i64.const -4294967296
        i64.ge_u
        if  ;; label = @3
          local.get 1
          i32.wrap_i64
          local.get 5
          i32.store offset=32
        end
        local.get 1
        return
      end
      local.get 0
      i32.load offset=16
      local.get 5
      call $fn_394
      local.get 0
      i32.load offset=16
      local.tee 0
      i32.const 16
      i32.add
      local.get 5
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
    end
    i64.const 25769803776)
  ;; Function 1035
  ;; Initial table slot: 235
  (func $fn_1035 (type 2) (param i32 i64 i32 i32) (result i64)
    i64.const 25769803776
    local.get 0
    local.get 3
    i64.load
    call $via_QTS_Dump_213
    local.tee 0
    i32.const 0
    i32.ne
    i64.extend_i32_u
    i64.const 4294967296
    i64.or
    local.get 0
    i32.const 0
    i32.lt_s
    select)
  ;; Function 1036
  ;; Initial table slot: 6
  (func $fn_1036 (type 23) (param i32 i64 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 f64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 10
      i32.load offset=128
      local.get 6
      local.get 1
      i32.wrap_i64
      local.tee 8
      i32.load8_u offset=40
      local.tee 11
      i32.const 3
      i32.shl
      local.tee 12
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 0
        call $fn_116
        i64.const 25769803776
        local.set 1
        br 1 (;@1;)
      end
      local.get 8
      i32.load8_u offset=41
      local.set 13
      local.get 6
      local.get 10
      i32.load offset=148
      i32.store offset=16
      local.get 10
      local.get 6
      i32.const 16
      i32.add
      i32.store offset=148
      local.get 8
      i32.load offset=32
      local.set 7
      local.get 6
      local.get 1
      i64.store offset=24
      local.get 6
      i32.const 0
      i32.store offset=52
      local.get 6
      local.get 3
      i32.store offset=48
      block  ;; label = @2
        local.get 3
        local.get 11
        i32.ge_s
        if  ;; label = @3
          local.get 4
          local.set 0
          br 1 (;@2;)
        end
        local.get 3
        i32.const 0
        local.get 3
        i32.const 0
        i32.gt_s
        select
        local.set 14
        local.get 6
        local.get 12
        i32.const 15
        i32.add
        i32.const 4080
        i32.and
        i32.sub
        local.tee 0
        global.set 0
        loop  ;; label = @3
          local.get 9
          local.get 14
          i32.eq
          if  ;; label = @4
            local.get 3
            local.set 4
            loop  ;; label = @5
              local.get 4
              local.get 11
              i32.eq
              i32.eqz
              if  ;; label = @6
                local.get 0
                local.get 4
                i32.const 3
                i32.shl
                i32.add
                i64.const 12884901888
                i64.store
                local.get 4
                i32.const 1
                i32.add
                local.set 4
                br 1 (;@5;)
              end
            end
            local.get 6
            local.get 11
            i32.store offset=48
          else
            local.get 0
            local.get 9
            i32.const 3
            i32.shl
            local.tee 12
            i32.add
            local.get 4
            local.get 12
            i32.add
            i64.load
            i64.store
            local.get 9
            i32.const 1
            i32.add
            local.set 9
            br 1 (;@3;)
          end
        end
      end
      local.get 6
      local.get 0
      i32.store offset=32
      local.get 8
      i32.load offset=36
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 13
                                        br_table 11 (;@7;) 2 (;@16;) 0 (;@18;) 1 (;@17;) 0 (;@18;) 1 (;@17;) 7 (;@11;) 8 (;@10;) 3 (;@15;) 4 (;@14;) 5 (;@13;) 6 (;@12;) 9 (;@9;) 10 (;@8;)
                                      end
                                      local.get 5
                                      i32.const 1
                                      i32.and
                                      br_if 10 (;@7;)
                                      i64.const 12884901888
                                      local.set 2
                                      local.get 13
                                      i32.const 2
                                      i32.ne
                                      br_if 10 (;@7;)
                                      br 13 (;@4;)
                                    end
                                    local.get 5
                                    i32.const 1
                                    i32.and
                                    br_if 0 (;@16;)
                                    i64.const 12884901888
                                    local.set 2
                                    local.get 13
                                    i32.const 3
                                    i32.eq
                                    br_if 12 (;@4;)
                                  end
                                  local.get 7
                                  local.get 2
                                  local.get 3
                                  local.get 0
                                  local.get 8
                                  i32.load16_s offset=42
                                  local.get 4
                                  call_indirect (type 5)
                                  local.set 1
                                  br 13 (;@2;)
                                end
                                local.get 7
                                local.get 2
                                local.get 4
                                call_indirect (type 7)
                                local.set 1
                                br 12 (;@2;)
                              end
                              local.get 7
                              local.get 2
                              local.get 0
                              i64.load
                              local.get 4
                              call_indirect (type 21)
                              local.set 1
                              br 11 (;@2;)
                            end
                            local.get 7
                            local.get 2
                            local.get 8
                            i32.load16_s offset=42
                            local.get 4
                            call_indirect (type 17)
                            local.set 1
                            br 10 (;@2;)
                          end
                          local.get 7
                          local.get 2
                          local.get 0
                          i64.load
                          local.get 8
                          i32.load16_s offset=42
                          local.get 4
                          call_indirect (type 53)
                          local.set 1
                          br 9 (;@2;)
                        end
                        local.get 7
                        local.get 6
                        i32.const 8
                        i32.add
                        local.get 0
                        i64.load
                        call $fn_72
                        br_if 7 (;@3;)
                        local.get 6
                        f64.load offset=8
                        local.get 4
                        call_indirect (type 12)
                        local.tee 15
                        f64.const -0x1p+31 (;=-2.14748e+09;)
                        f64.ge
                        local.get 15
                        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                        f64.le
                        i32.and
                        i32.eqz
                        if  ;; label = @11
                          local.get 15
                          i64.reinterpret_f64
                          local.set 1
                          br 6 (;@5;)
                        end
                        local.get 15
                        i64.reinterpret_f64
                        local.tee 1
                        local.get 15
                        i32.trunc_sat_f64_s
                        local.tee 0
                        f64.convert_i32_s
                        i64.reinterpret_f64
                        i64.ne
                        br_if 5 (;@5;)
                        local.get 0
                        i64.extend_i32_u
                        local.set 1
                        br 8 (;@2;)
                      end
                      i64.const 25769803776
                      local.set 1
                      local.get 7
                      local.get 6
                      i32.const 8
                      i32.add
                      local.get 0
                      i64.load
                      call $fn_72
                      br_if 7 (;@2;)
                      local.get 7
                      local.get 6
                      local.get 0
                      i64.load offset=8
                      call $fn_72
                      br_if 7 (;@2;)
                      local.get 6
                      f64.load offset=8
                      local.get 6
                      f64.load
                      local.get 4
                      call_indirect (type 29)
                      local.tee 15
                      f64.const -0x1p+31 (;=-2.14748e+09;)
                      f64.ge
                      local.get 15
                      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                      f64.le
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        local.get 15
                        i64.reinterpret_f64
                        local.set 1
                        br 4 (;@6;)
                      end
                      local.get 15
                      i64.reinterpret_f64
                      local.tee 1
                      local.get 15
                      i32.trunc_sat_f64_s
                      local.tee 0
                      f64.convert_i32_s
                      i64.reinterpret_f64
                      i64.ne
                      br_if 3 (;@6;)
                      local.get 0
                      i64.extend_i32_u
                      local.set 1
                      br 7 (;@2;)
                    end
                    local.get 7
                    local.get 2
                    local.get 3
                    local.get 0
                    local.get 6
                    i32.const 8
                    i32.add
                    local.get 8
                    i32.load16_s offset=42
                    local.get 4
                    call_indirect (type 15)
                    local.tee 1
                    i64.const -4294967296
                    i64.and
                    i64.const 25769803776
                    i64.eq
                    br_if 6 (;@2;)
                    local.get 6
                    i32.load offset=8
                    local.tee 0
                    i32.const 2
                    i32.eq
                    br_if 6 (;@2;)
                    local.get 7
                    local.get 1
                    local.get 0
                    call $fn_395
                    local.set 1
                    br 6 (;@2;)
                  end
                  call $fn_46
                  unreachable
                end
                local.get 7
                local.get 2
                local.get 3
                local.get 0
                local.get 4
                call_indirect (type 2)
                local.set 1
                br 4 (;@2;)
              end
              i64.const -42949672960
              local.get 1
              i64.const 9221120279990763520
              i64.sub
              local.get 15
              i64.reinterpret_f64
              i64.const 9223372036854775807
              i64.and
              i64.const 9218868437227405312
              i64.gt_u
              select
              local.set 1
              br 3 (;@2;)
            end
            i64.const -42949672960
            local.get 1
            i64.const 9221120279990763520
            i64.sub
            local.get 15
            i64.reinterpret_f64
            i64.const 9223372036854775807
            i64.and
            i64.const 9218868437227405312
            i64.gt_u
            select
            local.set 1
            br 2 (;@2;)
          end
          local.get 7
          i32.const 4504
          i32.const 0
          call $fn_22
        end
        i64.const 25769803776
        local.set 1
      end
      local.get 10
      local.get 6
      i32.load offset=16
      i32.store offset=148
    end
    local.get 6
    i32.const -64
    i32.sub
    global.set 0
    local.get 1)
  ;; Function 1037
  ;; Initial table slot: 259
  (func $fn_1037 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i64 i64 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    i64.const 12884901888
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 5
        i32.const 8
        i32.add
        local.get 0
        local.get 1
        call $fn_38
        local.tee 9
        call $fn_56
        br_if 0 (;@2;)
        local.get 5
        i32.const 1
        i32.store offset=4
        block  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 3
            i64.load
            local.set 8
            i64.const 12884901888
            local.set 7
            local.get 2
            i32.const 2
            i32.ge_s
            if  ;; label = @5
              local.get 3
              i64.load offset=8
              local.set 7
            end
            local.get 0
            local.get 8
            call $fn_79
            i32.eqz
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 2
          i32.const 0
          i32.le_s
          if  ;; label = @4
            i64.const 12884901888
            local.set 8
            i64.const 12884901888
            local.set 7
            br 1 (;@3;)
          end
          i64.const 12884901888
          local.set 8
          i64.const 12884901888
          local.set 7
          local.get 3
          i64.load
          local.tee 1
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 5
          i32.const 4
          i32.add
          local.get 1
          call $fn_192
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 9
        i64.const 0
        call $fn_319
        local.tee 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        if  ;; label = @3
          local.get 1
          local.set 6
          br 1 (;@2;)
        end
        local.get 1
        local.set 6
        local.get 0
        local.get 1
        local.get 9
        local.get 5
        i64.load offset=8
        i64.const 0
        local.get 5
        i32.load offset=4
        local.get 8
        local.get 7
        call $fn_663
        i64.const 0
        i64.lt_s
        br_if 0 (;@2;)
        local.get 9
        local.set 6
        br 1 (;@1;)
      end
      local.get 0
      local.get 9
      call $fn_19
      i64.const 25769803776
      local.set 1
    end
    local.get 0
    local.get 6
    call $fn_19
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1038
  ;; Initial table slot: 258
  (func $fn_1038 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 8
        i32.const 24
        i32.add
        local.get 0
        local.get 1
        call $fn_38
        local.tee 1
        call $fn_56
        br_if 0 (;@2;)
        local.get 0
        local.get 8
        i32.const 8
        i32.add
        local.get 3
        i64.load
        i64.const 0
        local.get 8
        i64.load offset=24
        local.tee 4
        local.get 4
        call $fn_101
        br_if 0 (;@2;)
        local.get 0
        local.get 8
        i32.const 16
        i32.add
        local.get 3
        i64.load offset=8
        i64.const 0
        local.get 4
        local.get 4
        call $fn_101
        br_if 0 (;@2;)
        local.get 8
        local.get 4
        i64.store
        block (result i64)  ;; label = @3
          local.get 4
          local.get 2
          i32.const 3
          i32.lt_s
          br_if 0 (;@3;)
          drop
          local.get 4
          local.get 3
          i64.load offset=16
          local.tee 5
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.eq
          br_if 0 (;@3;)
          drop
          local.get 0
          local.get 8
          local.get 5
          i64.const 0
          local.get 4
          local.get 4
          call $fn_101
          br_if 1 (;@2;)
          local.get 8
          i64.load
        end
        local.set 6
        local.get 0
        local.get 1
        local.get 8
        i64.load offset=8
        local.tee 5
        local.get 8
        i64.load offset=16
        local.tee 7
        local.get 6
        local.get 7
        i64.sub
        local.tee 6
        local.get 4
        local.get 5
        i64.sub
        local.tee 4
        local.get 4
        local.get 6
        i64.gt_s
        select
        local.tee 4
        i32.const 1
        i32.const -1
        i32.const 1
        local.get 5
        local.get 4
        local.get 7
        i64.add
        i64.lt_s
        select
        local.get 5
        local.get 7
        i64.le_s
        select
        call $via_QTS_Dump_390
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 1
      call $fn_19
      i64.const 25769803776
      local.set 1
    end
    local.get 8
    i32.const 32
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1039
  ;; Initial table slot: 257
  (func $fn_1039 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i64 i64 i64 i64 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 14
    global.set 0
    i64.const 25769803776
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 14
        i32.const 32
        i32.add
        local.get 0
        local.get 1
        call $fn_38
        local.tee 11
        call $fn_56
        br_if 0 (;@2;)
        local.get 14
        i64.const 0
        i64.store offset=24
        block  ;; label = @3
          local.get 2
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 0
            local.get 14
            i32.const 24
            i32.add
            local.get 3
            i64.load
            i64.const 0
            local.get 14
            i64.load offset=32
            local.tee 7
            local.get 7
            call $fn_101
            br_if 2 (;@2;)
            local.get 14
            local.get 7
            local.get 14
            i64.load offset=24
            local.tee 5
            i64.sub
            local.tee 8
            i64.store offset=16
            local.get 2
            i32.const 1
            i32.eq
            br_if 1 (;@3;)
            local.get 0
            local.get 14
            i32.const 16
            i32.add
            local.get 3
            i64.load offset=8
            i64.const 0
            local.get 8
            i64.const 0
            call $fn_101
            br_if 2 (;@2;)
            local.get 14
            i64.load offset=16
            local.set 8
            br 1 (;@3;)
          end
          local.get 14
          i64.load offset=32
          local.set 7
        end
        local.get 7
        i32.const 2
        local.get 2
        local.get 2
        i32.const 2
        i32.le_s
        select
        i32.const 2
        i32.sub
        i64.extend_i32_u
        local.tee 12
        i64.add
        local.get 8
        i64.sub
        local.tee 9
        i64.const 9007199254740992
        i64.ge_s
        if  ;; label = @3
          local.get 0
          i32.const 12831
          i32.const 0
          call $fn_22
          br 1 (;@2;)
        end
        local.get 0
        local.get 9
        call $fn_392
        local.tee 1
        i64.const 25769803776
        i64.eq
        if  ;; label = @3
          i32.const 0
          local.set 2
          i64.const 25769803776
          local.set 4
          br 2 (;@1;)
        end
        local.get 9
        i64.const 0
        i64.le_s
        if  ;; label = @3
          i32.const 0
          local.set 2
          local.get 1
          local.set 6
          i64.const 12884901888
          local.set 4
          br 2 (;@1;)
        end
        local.get 1
        i32.wrap_i64
        i32.load offset=36
        local.tee 13
        local.get 9
        i32.wrap_i64
        i32.const 3
        i32.shl
        i32.add
        local.set 2
        block  ;; label = @3
          block  ;; label = @4
            local.get 11
            local.get 14
            i32.const 44
            i32.add
            local.get 14
            i32.const 12
            i32.add
            call $fn_159
            if  ;; label = @5
              local.get 7
              local.get 14
              i64.load32_u offset=12
              i64.eq
              br_if 1 (;@4;)
            end
            local.get 5
            i64.const 0
            local.get 5
            i64.const 0
            i64.gt_s
            select
            local.set 10
            i64.const 0
            local.set 5
            block  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  local.get 10
                  i64.eq
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 4
                      local.get 12
                      i64.eq
                      br_if 2 (;@7;)
                      local.get 3
                      local.get 4
                      i32.wrap_i64
                      i32.const 3
                      i32.shl
                      i32.add
                      i64.load offset=16
                      local.tee 5
                      i64.const -38654705664
                      i64.ge_u
                      if  ;; label = @10
                        local.get 5
                        i32.wrap_i64
                        local.tee 15
                        local.get 15
                        i32.load
                        i32.const 1
                        i32.add
                        i32.store
                      end
                      local.get 13
                      local.get 5
                      i64.store
                      local.get 13
                      i32.const 8
                      i32.add
                      local.set 13
                      local.get 4
                      i64.const 1
                      i64.add
                      local.set 4
                      br 0 (;@9;)
                    end
                    unreachable
                  end
                  local.get 0
                  local.get 11
                  local.get 5
                  local.get 13
                  call $via_QTS_Dump_92
                  i32.const -1
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 13
                  i32.const 8
                  i32.add
                  local.set 13
                  local.get 5
                  i64.const 1
                  i64.add
                  local.set 5
                  br 1 (;@6;)
                end
              end
              local.get 7
              local.get 8
              local.get 10
              i64.add
              local.tee 4
              local.get 4
              local.get 7
              i64.lt_s
              select
              local.set 5
              loop  ;; label = @6
                local.get 4
                local.get 5
                i64.eq
                br_if 3 (;@3;)
                local.get 0
                local.get 11
                local.get 4
                local.get 13
                call $via_QTS_Dump_92
                i32.const -1
                i32.eq
                br_if 1 (;@5;)
                local.get 13
                i32.const 8
                i32.add
                local.set 13
                local.get 4
                i64.const 1
                i64.add
                local.set 4
                br 0 (;@6;)
              end
              unreachable
            end
            local.get 1
            local.set 4
            br 3 (;@1;)
          end
          i64.const 0
          local.set 6
          local.get 5
          i64.const 0
          local.get 5
          i64.const 0
          i64.gt_s
          select
          local.set 5
          local.get 14
          i32.load offset=44
          local.set 15
          loop  ;; label = @4
            block  ;; label = @5
              local.get 4
              local.get 5
              i64.eq
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 6
                  local.get 12
                  i64.eq
                  br_if 2 (;@5;)
                  local.get 3
                  local.get 6
                  i32.wrap_i64
                  i32.const 3
                  i32.shl
                  i32.add
                  i64.load offset=16
                  local.tee 4
                  i64.const -38654705664
                  i64.ge_u
                  if  ;; label = @8
                    local.get 4
                    i32.wrap_i64
                    local.tee 16
                    local.get 16
                    i32.load
                    i32.const 1
                    i32.add
                    i32.store
                  end
                  local.get 13
                  local.get 4
                  i64.store
                  local.get 13
                  i32.const 8
                  i32.add
                  local.set 13
                  local.get 6
                  i64.const 1
                  i64.add
                  local.set 6
                  br 0 (;@7;)
                end
                unreachable
              end
              local.get 15
              local.get 4
              i32.wrap_i64
              i32.const 3
              i32.shl
              i32.add
              i64.load
              local.tee 10
              i64.const -38654705664
              i64.ge_u
              if  ;; label = @6
                local.get 10
                i32.wrap_i64
                local.tee 16
                local.get 16
                i32.load
                i32.const 1
                i32.add
                i32.store
              end
              local.get 13
              local.get 10
              i64.store
              local.get 13
              i32.const 8
              i32.add
              local.set 13
              local.get 4
              i64.const 1
              i64.add
              local.set 4
              br 1 (;@4;)
            end
          end
          local.get 7
          local.get 5
          local.get 8
          i64.add
          local.tee 6
          local.get 6
          local.get 7
          i64.lt_s
          select
          local.set 5
          loop  ;; label = @4
            local.get 5
            local.get 6
            i64.eq
            br_if 1 (;@3;)
            local.get 15
            local.get 6
            i32.wrap_i64
            i32.const 3
            i32.shl
            i32.add
            i64.load
            local.tee 4
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
              local.get 4
              i32.wrap_i64
              local.tee 3
              local.get 3
              i32.load
              i32.const 1
              i32.add
              i32.store
            end
            local.get 13
            local.get 4
            i64.store
            local.get 13
            i32.const 8
            i32.add
            local.set 13
            local.get 6
            i64.const 1
            i64.add
            local.set 6
            br 0 (;@4;)
          end
          unreachable
        end
        local.get 2
        local.get 13
        i32.eq
        if  ;; label = @3
          local.get 1
          i64.const 12884901888
          local.get 0
          local.get 1
          i32.const 50
          local.get 9
          i64.const 2147483648
          i64.ge_u
          if (result i64)  ;; label = @4
            i64.const -42949672960
            local.get 9
            f64.convert_i64_u
            i64.reinterpret_f64
            local.tee 4
            i64.const 9221120279990763520
            i64.sub
            local.get 4
            i64.const 9218868437227405312
            i64.gt_u
            select
          else
            local.get 9
          end
          call $fn_59
          i32.const 0
          i32.lt_s
          local.tee 3
          select
          local.set 4
          i64.const 25769803776
          local.get 1
          local.get 3
          select
          local.set 6
          br 2 (;@1;)
        end
        i32.const 5181
        i32.const 18527
        i32.const 42495
        i32.const 18385
        call $host_b
        unreachable
      end
      i32.const 0
      local.set 2
      i64.const 12884901888
      local.set 4
    end
    loop  ;; label = @1
      local.get 2
      local.get 13
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 13
        i64.const 12884901888
        i64.store
        local.get 13
        i32.const 8
        i32.add
        local.set 13
        br 1 (;@1;)
      end
    end
    local.get 0
    local.get 4
    call $fn_19
    local.get 0
    local.get 11
    call $fn_19
    local.get 14
    i32.const 48
    i32.add
    global.set 0
    local.get 6)
  ;; Function 1040
  ;; Initial table slot: 5
  (func $fn_1040 (type 23) (param i32 i64 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32)
    global.get 0
    local.tee 5
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.wrap_i64
      local.tee 6
      i32.load16_u offset=6
      i32.const 15
      i32.ne
      br_if 0 (;@1;)
      local.get 6
      i32.load offset=32
      local.set 7
    end
    local.get 0
    local.get 2
    local.get 3
    local.get 7
    i32.load8_u offset=4
    local.tee 0
    local.get 3
    i32.gt_s
    if (result i32)  ;; label = @1
      i32.const 0
      local.set 6
      local.get 3
      i32.const 0
      local.get 3
      i32.const 0
      i32.gt_s
      select
      local.set 9
      local.get 5
      local.get 0
      i32.const 3
      i32.shl
      i32.const 15
      i32.add
      i32.const 4080
      i32.and
      i32.sub
      local.tee 5
      global.set 0
      loop (result i32)  ;; label = @2
        local.get 6
        local.get 9
        i32.eq
        if (result i32)  ;; label = @3
          local.get 3
          local.set 4
          loop (result i32)  ;; label = @4
            local.get 0
            local.get 4
            i32.eq
            if (result i32)  ;; label = @5
              local.get 5
            else
              local.get 5
              local.get 4
              i32.const 3
              i32.shl
              i32.add
              i64.const 12884901888
              i64.store
              local.get 4
              i32.const 1
              i32.add
              local.set 4
              br 1 (;@4;)
            end
          end
        else
          local.get 5
          local.get 6
          i32.const 3
          i32.shl
          local.tee 10
          i32.add
          local.get 4
          local.get 10
          i32.add
          i64.load
          i64.store
          local.get 6
          i32.const 1
          i32.add
          local.set 6
          br 1 (;@2;)
        end
      end
    else
      local.get 4
    end
    local.get 7
    i32.load16_u offset=6
    local.get 7
    i32.const 8
    i32.add
    local.get 7
    i32.load
    call_indirect (type 15)
    local.set 1
    global.set 0
    local.get 1)
  ;; Function 1041
  ;; Initial table slot: 256
  (func $fn_1041 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i64 i64 i64 i64 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 14
    global.set 0
    i64.const 12884901888
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 14
        i32.const 32
        i32.add
        local.get 0
        local.get 1
        call $fn_38
        local.tee 10
        call $fn_56
        br_if 0 (;@2;)
        local.get 0
        local.get 14
        i32.const 24
        i32.add
        local.get 3
        i64.load
        i64.const 0
        local.get 14
        i64.load offset=32
        local.tee 6
        local.get 6
        call $fn_101
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 4
          if  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  br_table 2 (;@5;) 0 (;@7;) 1 (;@6;)
                end
                local.get 6
                local.get 14
                i64.load offset=24
                i64.sub
                local.set 7
                i32.const 0
                local.set 2
                br 1 (;@5;)
              end
              local.get 0
              local.get 14
              i32.const 16
              i32.add
              local.get 3
              i64.load offset=8
              i64.const 0
              local.get 6
              local.get 14
              i64.load offset=24
              i64.sub
              i64.const 0
              call $fn_101
              br_if 3 (;@2;)
              local.get 2
              i32.const 2
              i32.sub
              local.set 2
              local.get 14
              i64.load offset=16
              local.set 7
            end
            local.get 6
            local.get 2
            i64.extend_i32_u
            i64.add
            local.get 7
            i64.sub
            i64.const 9007199254740992
            i64.lt_s
            br_if 1 (;@3;)
            local.get 0
            i32.const 13217
            i32.const 0
            call $fn_22
            br 2 (;@2;)
          end
          local.get 14
          local.get 6
          i64.store offset=16
          local.get 6
          local.set 1
          local.get 3
          i64.load offset=8
          local.tee 13
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.ne
          if (result i64)  ;; label = @4
            local.get 0
            local.get 14
            i32.const 16
            i32.add
            local.get 13
            i64.const 0
            local.get 1
            local.get 1
            call $fn_101
            br_if 2 (;@2;)
            local.get 14
            i64.load offset=16
          else
            local.get 1
          end
          local.get 14
          i64.load offset=24
          i64.sub
          local.tee 1
          i64.const 0
          local.get 1
          i64.const 0
          i64.gt_s
          select
          local.set 7
          i32.const 0
          local.set 2
        end
        local.get 0
        local.get 10
        local.get 7
        i64.const 2147483648
        i64.add
        i64.const 4294967295
        i64.le_u
        if (result i64)  ;; label = @3
          local.get 7
          i64.const 4294967295
          i64.and
        else
          i64.const -42949672960
          local.get 7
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
          select
        end
        local.tee 5
        call $fn_319
        local.set 1
        local.get 0
        local.get 5
        call $fn_19
        block  ;; label = @3
          local.get 1
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          local.get 14
          i64.load offset=24
          local.tee 13
          local.get 7
          i64.add
          local.set 11
          block  ;; label = @4
            block  ;; label = @5
              local.get 10
              local.get 14
              i32.const 12
              i32.add
              local.get 14
              i32.const 8
              i32.add
              call $fn_159
              i32.eqz
              local.get 1
              i64.const -4294967296
              i64.lt_u
              i32.or
              br_if 0 (;@5;)
              local.get 1
              i32.wrap_i64
              local.tee 15
              i32.load16_u offset=6
              i32.const 2
              i32.ne
              br_if 0 (;@5;)
              local.get 13
              local.set 5
              local.get 15
              i32.load8_u offset=5
              i32.const 8
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              local.get 5
              local.get 11
              local.get 14
              i64.load32_u offset=8
              local.tee 8
              local.get 8
              local.get 11
              i64.gt_s
              select
              local.tee 8
              local.get 5
              local.get 8
              i64.gt_s
              select
              local.get 5
              i64.sub
              local.set 9
              local.get 14
              i32.load offset=12
              local.set 16
              loop  ;; label = @6
                local.get 9
                local.get 12
                i64.eq
                br_if 2 (;@4;)
                local.get 16
                local.get 5
                i32.wrap_i64
                i32.const 3
                i32.shl
                i32.add
                i64.load
                local.tee 8
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 8
                  i32.wrap_i64
                  local.tee 15
                  local.get 15
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                end
                local.get 0
                local.get 1
                local.get 12
                local.get 8
                i32.const 16384
                call $fn_239
                i32.const 0
                i32.lt_s
                br_if 3 (;@3;)
                local.get 12
                i64.const 1
                i64.add
                local.set 12
                local.get 5
                i64.const 1
                i64.add
                local.set 5
                br 0 (;@6;)
              end
              unreachable
            end
            local.get 13
            local.set 5
          end
          local.get 5
          local.get 11
          local.get 5
          local.get 11
          i64.gt_s
          select
          local.set 8
          loop  ;; label = @4
            local.get 5
            local.get 8
            i64.ne
            if  ;; label = @5
              local.get 0
              local.get 10
              local.get 5
              local.get 14
              i32.const 40
              i32.add
              call $via_QTS_Dump_92
              local.tee 15
              i32.const 0
              i32.lt_s
              br_if 2 (;@3;)
              local.get 15
              if  ;; label = @6
                local.get 0
                local.get 1
                local.get 9
                local.get 14
                i64.load offset=40
                i32.const 16384
                call $fn_239
                i32.const 0
                i32.lt_s
                br_if 3 (;@3;)
              end
              local.get 9
              i64.const 1
              i64.add
              local.set 9
              local.get 5
              i64.const 1
              i64.add
              local.set 5
              br 1 (;@4;)
            end
          end
          local.get 0
          local.get 1
          i32.const 50
          local.get 9
          i64.const 2147483648
          i64.ge_u
          if (result i64)  ;; label = @4
            i64.const -42949672960
            local.get 9
            f64.convert_i64_u
            i64.reinterpret_f64
            local.tee 5
            i64.const 9221120279990763520
            i64.sub
            local.get 5
            i64.const 9218868437227405312
            i64.gt_u
            select
          else
            local.get 9
          end
          call $fn_59
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 4
          if  ;; label = @4
            local.get 6
            local.get 2
            i64.extend_i32_u
            local.tee 11
            i64.add
            local.get 7
            i64.sub
            local.set 12
            block  ;; label = @5
              local.get 7
              local.get 11
              i64.eq
              br_if 0 (;@5;)
              local.get 0
              local.get 10
              local.get 11
              local.get 13
              i64.add
              local.get 7
              local.get 13
              i64.add
              local.tee 5
              local.get 6
              local.get 5
              i64.sub
              i32.const -1
              i32.const 1
              local.get 7
              local.get 11
              i64.lt_s
              select
              call $via_QTS_Dump_390
              i32.const 0
              i32.lt_s
              br_if 2 (;@3;)
              loop  ;; label = @6
                local.get 6
                local.get 12
                i64.le_s
                br_if 1 (;@5;)
                local.get 0
                local.get 10
                local.get 6
                i64.const 1
                i64.sub
                local.tee 6
                call $via_QTS_Dump_270
                i32.const 0
                i32.ge_s
                br_if 0 (;@6;)
              end
              br 2 (;@3;)
            end
            i64.const 0
            local.set 5
            loop  ;; label = @5
              local.get 5
              local.get 11
              i64.ne
              if  ;; label = @6
                local.get 3
                local.get 5
                i32.wrap_i64
                i32.const 3
                i32.shl
                i32.add
                i64.load offset=16
                local.tee 8
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 8
                  i32.wrap_i64
                  local.tee 2
                  local.get 2
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                end
                local.get 5
                local.get 13
                i64.add
                local.set 6
                local.get 5
                i64.const 1
                i64.add
                local.set 5
                local.get 0
                local.get 10
                local.get 6
                local.get 8
                call $via_QTS_Dump_154
                i32.const 0
                i32.ge_s
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
            end
            local.get 12
            i64.const 2147483648
            i64.add
            i64.const 4294967295
            i64.le_u
            if (result i64)  ;; label = @5
              local.get 12
              i64.const 4294967295
              i64.and
            else
              i64.const -42949672960
              local.get 12
              f64.convert_i64_s
              i64.reinterpret_f64
              local.tee 5
              i64.const 9221120279990763520
              i64.sub
              local.get 5
              i64.const 9223372036854775807
              i64.and
              i64.const 9218868437227405312
              i64.gt_u
              select
            end
            local.set 9
            local.get 1
            local.set 5
            local.get 0
            local.get 10
            i32.const 50
            local.get 9
            call $fn_59
            i32.const 0
            i32.lt_s
            br_if 2 (;@2;)
          end
          local.get 10
          local.set 5
          br 2 (;@1;)
        end
        local.get 1
        local.set 5
      end
      local.get 0
      local.get 10
      call $fn_19
      i64.const 25769803776
      local.set 1
    end
    local.get 0
    local.get 5
    call $fn_19
    local.get 14
    i32.const 48
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1042
  ;; Initial table slot: 255
  (func $fn_1042 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    i64.const 12884901888
    local.set 10
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i64.load
        local.tee 8
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 8
        call $fn_48
        br_if 0 (;@2;)
        local.get 0
        i32.const 10953
        i32.const 0
        call $fn_22
        i64.const 25769803776
        local.set 9
        br 1 (;@1;)
      end
      i64.const 25769803776
      local.set 9
      block  ;; label = @2
        local.get 0
        local.get 2
        i32.const 16
        i32.add
        local.get 0
        local.get 1
        call $fn_38
        local.tee 11
        call $fn_56
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i64.load offset=16
        local.tee 7
        call $fn_392
        local.tee 8
        i64.const 25769803776
        i64.eq
        if  ;; label = @3
          i64.const 25769803776
          local.set 10
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 7
          i64.const 0
          i64.gt_s
          if  ;; label = @4
            local.get 8
            i32.wrap_i64
            i32.load offset=36
            local.set 4
            i64.const 0
            local.set 1
            block  ;; label = @5
              block  ;; label = @6
                local.get 11
                local.get 2
                i32.const 28
                i32.add
                local.get 2
                i32.const 12
                i32.add
                call $fn_159
                i32.eqz
                br_if 0 (;@6;)
                local.get 7
                local.get 2
                i64.load32_u offset=12
                i64.ne
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=28
                local.set 5
                loop  ;; label = @7
                  local.get 1
                  local.get 7
                  i64.eq
                  br_if 2 (;@5;)
                  local.get 5
                  local.get 1
                  i32.wrap_i64
                  i32.const 3
                  i32.shl
                  i32.add
                  i64.load
                  local.tee 12
                  i64.const -38654705664
                  i64.ge_u
                  if  ;; label = @8
                    local.get 12
                    i32.wrap_i64
                    local.tee 6
                    local.get 6
                    i32.load
                    i32.const 1
                    i32.add
                    i32.store
                  end
                  local.get 4
                  local.get 12
                  i64.store
                  local.get 4
                  i32.const 8
                  i32.add
                  local.set 4
                  local.get 1
                  i64.const 1
                  i64.add
                  local.set 1
                  br 0 (;@7;)
                end
                unreachable
              end
              loop  ;; label = @6
                local.get 1
                local.get 7
                i64.eq
                br_if 1 (;@5;)
                local.get 0
                local.get 11
                local.get 1
                local.get 4
                call $via_QTS_Dump_92
                i32.const -1
                i32.ne
                if  ;; label = @7
                  local.get 4
                  i32.const 8
                  i32.add
                  local.set 4
                  local.get 1
                  i64.const 1
                  i64.add
                  local.set 1
                  br 1 (;@6;)
                end
              end
              loop  ;; label = @6
                local.get 1
                local.get 7
                i64.ge_s
                br_if 3 (;@3;)
                local.get 4
                i64.const 12884901888
                i64.store
                local.get 4
                i32.const 8
                i32.add
                local.set 4
                local.get 1
                i64.const 1
                i64.add
                local.set 1
                br 0 (;@6;)
              end
              unreachable
            end
            local.get 0
            local.get 8
            i32.const 50
            local.get 7
            i64.const 2147483648
            i64.ge_u
            if (result i64)  ;; label = @5
              i64.const -42949672960
              local.get 7
              f64.convert_i64_u
              i64.reinterpret_f64
              local.tee 1
              i64.const 9221120279990763520
              i64.sub
              local.get 1
              i64.const 9218868437227405312
              i64.gt_u
              select
            else
              local.get 7
            end
            call $fn_59
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 8
          local.get 4
          local.get 3
          call $fn_664
          local.tee 9
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 9
          call $fn_19
          local.get 8
          local.set 9
          br 1 (;@2;)
        end
        local.get 8
        local.set 10
      end
      local.get 0
      local.get 10
      call $fn_19
      local.get 0
      local.get 11
      call $fn_19
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 9)
  ;; Function 1043
  ;; Initial table slot: 68
  (func $fn_1043 (type 1) (param i32 i32 i32) (result i32)
    (local i64 i64 i32 i32 i32 i32 i32 f64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.load offset=4
      br_if 0 (;@1;)
      local.get 2
      i32.load
      local.set 6
      block  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 2
            i32.load offset=8
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 8
              call $fn_125
              i32.eqz
              br_if 2 (;@3;)
              local.get 5
              local.get 0
              i64.load
              i64.store offset=16
              local.get 5
              local.get 1
              i64.load
              i64.store offset=24
              local.get 6
              local.get 2
              i64.load offset=16
              i64.const 12884901888
              i32.const 2
              local.get 5
              i32.const 16
              i32.add
              call $fn_28
              local.tee 3
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 3 (;@2;)
              local.get 3
              i32.wrap_i64
              i32.const 31
              i32.shr_s
              local.get 3
              i64.const 0
              i64.ne
              i32.or
              local.get 3
              i64.const 4294967295
              i64.le_u
              br_if 1 (;@4;)
              drop
              local.get 6
              local.get 5
              i32.const 8
              i32.add
              local.get 3
              call $fn_104
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
              local.get 5
              f64.load offset=8
              local.tee 10
              f64.const 0x0p+0 (;=0;)
              f64.gt
              local.get 10
              f64.const 0x0p+0 (;=0;)
              f64.lt
              i32.sub
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=8
            local.tee 8
            i32.eqz
            if  ;; label = @5
              local.get 6
              local.get 0
              i64.load
              call $fn_40
              local.tee 3
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 3 (;@2;)
              local.get 0
              local.get 3
              i32.wrap_i64
              local.tee 8
              i32.store offset=8
            end
            local.get 1
            i32.load offset=8
            local.tee 9
            if (result i32)  ;; label = @5
              local.get 8
            else
              local.get 6
              local.get 1
              i64.load
              call $fn_40
              local.tee 3
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 3 (;@2;)
              local.get 1
              local.get 3
              i32.wrap_i64
              local.tee 9
              i32.store offset=8
              local.get 0
              i32.load offset=8
            end
            local.get 9
            call $fn_516
          end
          local.tee 7
          br_if 2 (;@1;)
        end
        local.get 0
        i64.load offset=16
        local.tee 3
        local.get 1
        i64.load offset=16
        local.tee 4
        i64.gt_s
        local.get 3
        local.get 4
        i64.lt_s
        i32.sub
        local.set 7
        br 1 (;@1;)
      end
      local.get 2
      i32.const 1
      i32.store offset=4
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 7)
  ;; Function 1044
  ;; Initial table slot: 253
  (func $fn_1044 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i64 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    i64.const 12884901888
    local.set 6
    i64.const 25769803776
    local.set 7
    block  ;; label = @1
      local.get 0
      local.get 3
      i32.const 16
      i32.add
      local.get 0
      local.get 1
      call $fn_38
      local.tee 8
      call $fn_56
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i64.load offset=16
      local.tee 4
      call $fn_392
      local.tee 5
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        i64.const 25769803776
        local.set 6
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 4
        i64.const 0
        i64.gt_s
        if  ;; label = @3
          local.get 4
          i64.const 1
          i64.sub
          local.set 1
          local.get 5
          i32.wrap_i64
          i32.load offset=36
          local.set 2
          block  ;; label = @4
            block  ;; label = @5
              local.get 8
              local.get 3
              i32.const 28
              i32.add
              local.get 3
              i32.const 12
              i32.add
              call $fn_159
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              local.get 3
              i64.load32_u offset=12
              i64.ne
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=28
              local.set 10
              loop  ;; label = @6
                local.get 1
                i64.const 0
                i64.lt_s
                br_if 2 (;@4;)
                local.get 10
                local.get 1
                i32.wrap_i64
                i32.const 3
                i32.shl
                i32.add
                i64.load
                local.tee 9
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 9
                  i32.wrap_i64
                  local.tee 11
                  local.get 11
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                end
                local.get 2
                local.get 9
                i64.store
                local.get 2
                i32.const 8
                i32.add
                local.set 2
                local.get 1
                i64.const 1
                i64.sub
                local.set 1
                br 0 (;@6;)
              end
              unreachable
            end
            loop  ;; label = @5
              local.get 1
              i64.const 0
              i64.lt_s
              br_if 1 (;@4;)
              local.get 0
              local.get 8
              local.get 1
              local.get 2
              call $via_QTS_Dump_92
              i32.const -1
              i32.ne
              if  ;; label = @6
                local.get 2
                i32.const 8
                i32.add
                local.set 2
                local.get 1
                i64.const 1
                i64.sub
                local.set 1
                br 1 (;@5;)
              end
            end
            loop  ;; label = @5
              local.get 1
              i64.const 0
              i64.lt_s
              br_if 3 (;@2;)
              local.get 2
              i64.const 12884901888
              i64.store
              local.get 2
              i32.const 8
              i32.add
              local.set 2
              local.get 1
              i64.const 1
              i64.sub
              local.set 1
              br 0 (;@5;)
            end
            unreachable
          end
          local.get 0
          local.get 5
          i32.const 50
          local.get 4
          i64.const 2147483648
          i64.ge_u
          if (result i64)  ;; label = @4
            i64.const -42949672960
            local.get 4
            f64.convert_i64_u
            i64.reinterpret_f64
            local.tee 1
            i64.const 9221120279990763520
            i64.sub
            local.get 1
            i64.const 9218868437227405312
            i64.gt_u
            select
          else
            local.get 4
          end
          call $fn_59
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
        end
        local.get 5
        local.set 7
        br 1 (;@1;)
      end
      local.get 5
      local.set 6
    end
    local.get 0
    local.get 6
    call $fn_19
    local.get 0
    local.get 8
    call $fn_19
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    local.get 7)
  ;; Function 1045
  ;; Initial table slot: 252
  (func $fn_1045 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block (result i64)  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 2
          i32.const 16
          i32.add
          local.get 0
          local.get 1
          call $fn_38
          local.tee 1
          call $fn_56
          br_if 0 (;@3;)
          local.get 1
          local.get 2
          i32.const 28
          i32.add
          local.get 2
          i32.const 12
          i32.add
          call $fn_159
          local.set 3
          local.get 2
          i64.load offset=16
          local.set 5
          block  ;; label = @4
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 2
            i32.load offset=12
            local.tee 3
            i64.extend_i32_u
            i64.ne
            br_if 0 (;@4;)
            local.get 3
            i32.const 2
            i32.lt_u
            br_if 3 (;@1;)
            i32.const 0
            local.set 0
            local.get 2
            i32.load offset=28
            local.set 6
            loop  ;; label = @5
              local.get 0
              local.get 3
              i32.const 1
              i32.sub
              local.tee 3
              i32.ge_u
              br_if 4 (;@1;)
              local.get 6
              local.get 0
              i32.const 3
              i32.shl
              i32.add
              local.tee 7
              i64.load
              local.set 4
              local.get 7
              local.get 6
              local.get 3
              i32.const 3
              i32.shl
              i32.add
              local.tee 7
              i64.load
              i64.store
              local.get 7
              local.get 4
              i64.store
              local.get 0
              i32.const 1
              i32.add
              local.set 0
              br 0 (;@5;)
            end
            unreachable
          end
          loop  ;; label = @4
            local.get 4
            local.get 5
            i64.const 1
            i64.sub
            local.tee 5
            i64.ge_s
            br_if 3 (;@1;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                local.get 1
                local.get 4
                local.get 2
                i32.const 40
                i32.add
                call $via_QTS_Dump_92
                local.tee 3
                i32.const 0
                i32.lt_s
                br_if 0 (;@6;)
                local.get 0
                local.get 1
                local.get 5
                local.get 2
                i32.const 32
                i32.add
                call $via_QTS_Dump_92
                local.tee 6
                i32.const 0
                i32.lt_s
                br_if 0 (;@6;)
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    if  ;; label = @9
                      local.get 0
                      local.get 1
                      local.get 4
                      local.get 2
                      i64.load offset=32
                      call $via_QTS_Dump_154
                      i32.const 0
                      i32.lt_s
                      br_if 3 (;@6;)
                      local.get 3
                      i32.eqz
                      br_if 2 (;@7;)
                      br 1 (;@8;)
                    end
                    local.get 3
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 0
                    local.get 1
                    local.get 4
                    call $via_QTS_Dump_270
                    i32.const 0
                    i32.lt_s
                    br_if 2 (;@6;)
                  end
                  local.get 0
                  local.get 1
                  local.get 5
                  local.get 2
                  i64.load offset=40
                  call $via_QTS_Dump_154
                  i32.const 0
                  i32.lt_s
                  br_if 4 (;@3;)
                  local.get 2
                  i64.const 12884901888
                  i64.store offset=40
                  br 2 (;@5;)
                end
                local.get 0
                local.get 1
                local.get 5
                call $via_QTS_Dump_270
                i32.const 0
                i32.ge_s
                br_if 1 (;@5;)
              end
              local.get 2
              i64.load offset=40
              br 3 (;@2;)
            end
            local.get 4
            i64.const 1
            i64.add
            local.set 4
            br 0 (;@4;)
          end
          unreachable
        end
        i64.const 12884901888
      end
      local.set 4
      local.get 0
      local.get 4
      call $fn_19
      local.get 0
      local.get 1
      call $fn_19
      i64.const 25769803776
      local.set 1
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1046
  ;; Initial table slot: 249
  (func $fn_1046 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64)
    i64.const 25769803776
    local.set 4
    local.get 0
    local.get 1
    call $fn_38
    local.tee 1
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.ne
    if  ;; label = @1
      block (result i64)  ;; label = @2
        i64.const 25769803776
        local.get 0
        local.get 1
        i32.const 95
        local.get 1
        i32.const 0
        call $fn_24
        local.tee 4
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        drop
        local.get 0
        local.get 4
        call $fn_48
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 4
          call $fn_19
          local.get 0
          local.get 1
          local.get 0
          local.get 0
          call $fn_666
          br 1 (;@2;)
        end
        local.get 0
        local.get 4
        local.get 1
        i32.const 0
        i32.const 0
        call $fn_61
      end
      local.set 4
      local.get 0
      local.get 1
      call $fn_19
    end
    local.get 4)
  ;; Function 1047
  ;; Initial table slot: 248
  (func $fn_1047 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block (result i64)  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 5
        local.get 0
        local.get 1
        call $fn_38
        local.tee 9
        call $fn_56
        br_if 0 (;@2;)
        i32.const 44
        local.set 6
        block  ;; label = @3
          local.get 2
          i32.const 0
          i32.le_s
          local.get 4
          i32.or
          i32.eqz
          if  ;; label = @4
            i64.const 12884901888
            local.set 7
            i32.const 0
            local.set 2
            local.get 3
            i64.load
            local.tee 1
            i64.const -4294967296
            i64.and
            i64.const 12884901888
            i64.eq
            br_if 1 (;@3;)
            local.get 0
            local.get 1
            call $fn_40
            local.tee 7
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 2 (;@2;)
            i32.const -1
            local.set 6
            local.get 7
            i32.wrap_i64
            local.tee 2
            i32.load offset=4
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
            local.get 2
            i32.load8_u offset=16
            local.set 6
            br 1 (;@3;)
          end
          i64.const 12884901888
          local.set 7
          i32.const 0
          local.set 2
        end
        local.get 0
        local.get 5
        i32.const 8
        i32.add
        i32.const 0
        call $fn_67
        drop
        i64.const 0
        local.set 1
        local.get 5
        i64.load
        local.tee 8
        i64.const 0
        local.get 8
        i64.const 0
        i64.gt_s
        select
        local.set 11
        block  ;; label = @3
          loop  ;; label = @4
            local.get 1
            local.get 11
            i64.ne
            if  ;; label = @5
              block  ;; label = @6
                local.get 1
                i64.eqz
                br_if 0 (;@6;)
                local.get 6
                i32.const 0
                i32.ge_s
                if  ;; label = @7
                  local.get 5
                  i32.const 8
                  i32.add
                  local.get 6
                  call $fn_53
                  drop
                  br 1 (;@6;)
                end
                local.get 5
                i32.const 8
                i32.add
                local.get 2
                i32.const 0
                local.get 2
                i32.load offset=4
                i32.const 2147483647
                i32.and
                call $fn_76
                drop
              end
              local.get 0
              local.get 9
              local.get 1
              i32.wrap_i64
              call $fn_163
              local.tee 8
              i64.const -4294967296
              i64.and
              local.tee 10
              i64.const 8589934592
              i64.eq
              local.get 10
              i64.const 12884901888
              i64.eq
              i32.or
              i32.eqz
              if  ;; label = @6
                local.get 10
                i64.const 25769803776
                i64.eq
                br_if 3 (;@3;)
                local.get 5
                i32.const 8
                i32.add
                local.get 4
                if (result i64)  ;; label = @7
                  local.get 0
                  local.get 8
                  call $fn_667
                else
                  local.get 8
                end
                call $via_QTS_Dump_173
                br_if 3 (;@3;)
              end
              local.get 1
              i64.const 1
              i64.add
              local.set 1
              br 1 (;@4;)
            end
          end
          local.get 0
          local.get 7
          call $fn_19
          local.get 0
          local.get 9
          call $fn_19
          local.get 5
          i32.const 8
          i32.add
          call $fn_60
          br 2 (;@1;)
        end
        local.get 5
        i32.load offset=8
        i32.load offset=16
        local.tee 2
        i32.const 16
        i32.add
        local.get 5
        i32.load offset=12
        local.get 2
        i32.load offset=4
        call_indirect (type 0)
        local.get 0
        local.get 7
        call $fn_19
      end
      local.get 0
      local.get 9
      call $fn_19
      i64.const 25769803776
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 1048
  ;; Initial table slot: 246
  (func $fn_1048 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    block (result i64)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            local.get 4
            i32.const 16
            i32.add
            local.get 0
            local.get 1
            call $fn_38
            local.tee 6
            call $fn_56
            br_if 0 (;@4;)
            local.get 4
            i64.load offset=16
            local.tee 5
            i64.const 0
            i64.le_s
            br_if 1 (;@3;)
            local.get 4
            local.get 5
            i64.const 1
            i64.sub
            local.tee 1
            i64.store offset=8
            local.get 2
            i32.const 2
            i32.ge_s
            if  ;; label = @5
              local.get 0
              local.get 4
              i32.const 8
              i32.add
              local.get 3
              i64.load offset=8
              i64.const -1
              local.get 1
              local.get 5
              call $fn_101
              br_if 1 (;@4;)
              local.get 4
              i64.load offset=8
              local.set 1
            end
            loop  ;; label = @5
              local.get 1
              i64.const 0
              i64.lt_s
              br_if 2 (;@3;)
              local.get 0
              local.get 6
              local.get 1
              local.get 4
              i32.const 24
              i32.add
              call $via_QTS_Dump_92
              local.tee 2
              i32.const 0
              i32.lt_s
              br_if 1 (;@4;)
              local.get 2
              if  ;; label = @6
                local.get 3
                i64.load
                local.tee 5
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 5
                  i32.wrap_i64
                  local.tee 2
                  local.get 2
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                end
                local.get 0
                local.get 5
                local.get 4
                i64.load offset=24
                i32.const 0
                call $fn_162
                br_if 4 (;@2;)
              end
              local.get 1
              i64.const 1
              i64.sub
              local.set 1
              br 0 (;@5;)
            end
            unreachable
          end
          local.get 0
          local.get 6
          call $fn_19
          i64.const 25769803776
          br 2 (;@1;)
        end
        i64.const -1
        local.set 1
      end
      local.get 0
      local.get 6
      call $fn_19
      local.get 1
      i64.const 4294967295
      i64.and
      local.get 1
      i64.const 2147483647
      i64.le_s
      br_if 0 (;@1;)
      drop
      i64.const -42949672960
      local.get 1
      f64.convert_i64_u
      i64.reinterpret_f64
      local.tee 1
      i64.const 9221120279990763520
      i64.sub
      local.get 1
      i64.const 9218868437227405312
      i64.gt_u
      select
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 1049
  ;; Initial table slot: 245
  (func $fn_1049 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i64 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    block (result i64)  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 4
        i32.const 16
        i32.add
        local.get 0
        local.get 1
        call $fn_38
        local.tee 8
        call $fn_56
        br_if 0 (;@2;)
        i64.const -1
        local.set 9
        block  ;; label = @3
          local.get 4
          i64.load offset=16
          local.tee 7
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          i64.const 0
          local.set 1
          local.get 4
          i64.const 0
          i64.store offset=8
          local.get 2
          i32.const 2
          i32.ge_s
          if  ;; label = @4
            local.get 0
            local.get 4
            i32.const 8
            i32.add
            local.get 3
            i64.load offset=8
            i64.const 0
            local.get 7
            local.get 7
            call $fn_101
            br_if 2 (;@2;)
            local.get 4
            i64.load offset=8
            local.set 1
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 8
              local.get 4
              i32.const 4
              i32.add
              local.get 4
              call $fn_159
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              local.get 4
              i64.load32_u
              local.tee 6
              local.get 1
              local.get 6
              i64.gt_s
              select
              local.set 6
              local.get 4
              i32.load offset=4
              local.set 2
              loop  ;; label = @6
                local.get 1
                local.get 6
                i64.eq
                if  ;; label = @7
                  local.get 6
                  local.set 1
                  br 2 (;@5;)
                end
                local.get 3
                i64.load
                local.tee 10
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 10
                  i32.wrap_i64
                  local.tee 5
                  local.get 5
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                end
                local.get 2
                local.get 1
                i32.wrap_i64
                i32.const 3
                i32.shl
                i32.add
                i64.load
                local.tee 11
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 11
                  i32.wrap_i64
                  local.tee 5
                  local.get 5
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                end
                local.get 0
                local.get 10
                local.get 11
                i32.const 0
                call $fn_162
                br_if 2 (;@4;)
                local.get 1
                i64.const 1
                i64.add
                local.set 1
                br 0 (;@6;)
              end
              unreachable
            end
            local.get 1
            local.get 7
            local.get 1
            local.get 7
            i64.gt_s
            select
            local.set 7
            loop  ;; label = @5
              local.get 1
              local.get 7
              i64.eq
              br_if 2 (;@3;)
              local.get 0
              local.get 8
              local.get 1
              local.get 4
              i32.const 24
              i32.add
              call $via_QTS_Dump_92
              local.tee 2
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
              local.get 2
              if  ;; label = @6
                local.get 3
                i64.load
                local.tee 6
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 6
                  i32.wrap_i64
                  local.tee 2
                  local.get 2
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                end
                local.get 0
                local.get 6
                local.get 4
                i64.load offset=24
                i32.const 0
                call $fn_162
                br_if 2 (;@4;)
              end
              local.get 1
              i64.const 1
              i64.add
              local.set 1
              br 0 (;@5;)
            end
            unreachable
          end
          local.get 1
          local.set 9
        end
        local.get 0
        local.get 8
        call $fn_19
        local.get 9
        i64.const 4294967295
        i64.and
        local.get 9
        i64.const 2147483648
        i64.add
        i64.const 4294967295
        i64.le_u
        br_if 1 (;@1;)
        drop
        i64.const -42949672960
        local.get 9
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
        select
        br 1 (;@1;)
      end
      local.get 0
      local.get 8
      call $fn_19
      i64.const 25769803776
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 1050
  ;; Initial table slot: 244
  (func $fn_1050 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i64 i64 i64 i64 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 14
    global.set 0
    i64.const 12884901888
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 14
        i32.const 8
        i32.add
        local.get 0
        local.get 1
        call $fn_38
        local.tee 8
        call $fn_56
        if  ;; label = @3
          i64.const 12884901888
          local.set 5
          br 1 (;@2;)
        end
        i64.const 12884901888
        local.set 5
        local.get 0
        local.get 3
        i64.load
        local.tee 10
        call $fn_79
        br_if 0 (;@2;)
        i64.const 12884901888
        local.set 9
        local.get 2
        i32.const 2
        i32.ge_s
        if  ;; label = @3
          local.get 3
          i64.load offset=8
          local.set 9
        end
        local.get 14
        i64.load offset=8
        local.tee 5
        i64.const 1
        i64.sub
        i64.const 0
        local.get 4
        i32.const -2
        i32.and
        i32.const 2
        i32.eq
        local.tee 2
        select
        local.set 7
        i64.const -1
        i64.const 1
        local.get 2
        select
        local.set 11
        i64.const -1
        local.get 5
        local.get 2
        select
        local.set 12
        loop  ;; label = @3
          local.get 7
          local.get 12
          i64.ne
          if  ;; label = @4
            local.get 7
            i64.const 2147483648
            i64.add
            i64.const 4294967295
            i64.le_u
            if (result i64)  ;; label = @5
              local.get 7
              i64.const 4294967295
              i64.and
            else
              i64.const -42949672960
              local.get 7
              f64.convert_i64_s
              i64.reinterpret_f64
              local.tee 5
              i64.const 9221120279990763520
              i64.sub
              local.get 5
              i64.const 9223372036854775807
              i64.and
              i64.const 9218868437227405312
              i64.gt_u
              select
            end
            local.tee 5
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 2 (;@2;)
            local.get 0
            local.get 8
            local.get 5
            call $fn_80
            local.tee 6
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 2 (;@2;)
            local.get 14
            local.get 1
            i64.store offset=32
            local.get 14
            local.get 5
            i64.store offset=24
            local.get 14
            local.get 6
            i64.store offset=16
            local.get 0
            local.get 10
            local.get 9
            i32.const 3
            local.get 14
            i32.const 16
            i32.add
            call $fn_28
            local.tee 13
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 2 (;@2;)
            local.get 0
            local.get 13
            call $fn_45
            if  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  i32.const 1
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 0 (;@7;) 1 (;@6;)
                end
                local.get 0
                local.get 6
                call $fn_19
                local.get 0
                local.get 8
                call $fn_19
                br 5 (;@1;)
              end
              local.get 0
              local.get 5
              call $fn_19
              local.get 0
              local.get 8
              call $fn_19
              local.get 6
              local.set 5
              br 4 (;@1;)
            else
              local.get 0
              local.get 6
              call $fn_19
              local.get 0
              local.get 5
              call $fn_19
              local.get 7
              local.get 11
              i64.add
              local.set 7
              br 2 (;@3;)
            end
            unreachable
          end
        end
        local.get 0
        local.get 8
        call $fn_19
        i64.const 12884901888
        i64.const 4294967295
        local.get 4
        i32.const 1
        i32.sub
        i32.const -3
        i32.and
        select
        local.set 5
        br 1 (;@1;)
      end
      local.get 0
      local.get 5
      call $fn_19
      local.get 0
      local.get 6
      call $fn_19
      local.get 0
      local.get 8
      call $fn_19
      i64.const 25769803776
      local.set 5
    end
    local.get 14
    i32.const 48
    i32.add
    global.set 0
    local.get 5)
  ;; Function 1051
  ;; Initial table slot: 243
  (func $fn_1051 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 7
        i32.const 24
        i32.add
        local.get 0
        local.get 1
        call $fn_38
        local.tee 5
        call $fn_56
        br_if 0 (;@2;)
        local.get 7
        i64.const 0
        i64.store offset=16
        block  ;; label = @3
          local.get 2
          i32.const 1
          i32.le_s
          if  ;; label = @4
            local.get 7
            i64.load offset=24
            local.set 4
            br 1 (;@3;)
          end
          local.get 7
          i64.load offset=24
          local.set 4
          local.get 3
          i64.load offset=8
          local.tee 1
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.ne
          if  ;; label = @4
            local.get 0
            local.get 7
            i32.const 16
            i32.add
            local.get 1
            i64.const 0
            local.get 4
            local.get 4
            call $fn_101
            br_if 2 (;@2;)
          end
          local.get 7
          local.get 4
          i64.store offset=8
          local.get 2
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          local.get 3
          i64.load offset=16
          local.tee 1
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 7
          i32.const 8
          i32.add
          local.get 1
          i64.const 0
          local.get 4
          local.get 4
          call $fn_101
          br_if 1 (;@2;)
          local.get 7
          i64.load offset=8
          local.set 4
        end
        local.get 7
        i64.load offset=16
        local.tee 1
        local.get 4
        local.get 1
        local.get 4
        i64.gt_s
        select
        local.set 6
        loop  ;; label = @3
          local.get 1
          local.get 6
          i64.eq
          br_if 2 (;@1;)
          local.get 3
          i64.load
          local.tee 4
          i64.const -38654705664
          i64.ge_u
          if  ;; label = @4
            local.get 4
            i32.wrap_i64
            local.tee 2
            local.get 2
            i32.load
            i32.const 1
            i32.add
            i32.store
          end
          local.get 0
          local.get 5
          local.get 1
          local.get 4
          call $via_QTS_Dump_154
          local.get 1
          i64.const 1
          i64.add
          local.set 1
          i32.const 0
          i32.ge_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 5
      call $fn_19
      i64.const 25769803776
      local.set 5
    end
    local.get 7
    i32.const 32
    i32.add
    global.set 0
    local.get 5)
  ;; Function 1052
  ;; Initial table slot: 242
  (func $fn_1052 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    i64.const 12884901888
    local.set 11
    local.get 5
    i64.const 12884901888
    i64.store offset=48
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.const 8
          i32.and
          local.tee 7
          if  ;; label = @4
            local.get 1
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
              local.get 1
              i32.wrap_i64
              local.tee 6
              local.get 6
              i32.load
              i32.const 1
              i32.add
              i32.store
            end
            local.get 5
            local.get 0
            local.get 1
            call $fn_272
            local.tee 6
            i64.extend_i32_s
            i64.store offset=8
            local.get 6
            i32.const 0
            i32.ge_s
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 0
          local.get 5
          i32.const 8
          i32.add
          local.get 0
          local.get 1
          call $fn_38
          local.tee 1
          call $fn_56
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 3
        i64.load
        local.tee 15
        call $fn_79
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 2
          i32.const 1
          i32.le_s
          if  ;; label = @4
            local.get 5
            i64.load offset=8
            local.tee 12
            i64.const 0
            local.get 12
            i64.const 0
            i64.gt_s
            select
            local.set 10
            local.get 4
            i32.const 1
            i32.and
            local.set 4
            loop  ;; label = @5
              local.get 8
              local.get 10
              i64.eq
              if  ;; label = @6
                local.get 0
                i32.const 3930
                i32.const 0
                call $fn_22
                br 4 (;@2;)
              end
              local.get 12
              local.get 8
              i64.const -1
              i64.xor
              i64.add
              local.get 8
              local.get 4
              select
              local.set 9
              local.get 8
              i64.const 1
              i64.add
              local.set 8
              local.get 7
              if  ;; label = @6
                local.get 5
                local.get 0
                local.get 1
                local.get 9
                call $via_QTS_Dump_114
                local.tee 9
                i64.store offset=48
                local.get 9
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                br_if 4 (;@2;)
                br 3 (;@3;)
              end
              local.get 0
              local.get 1
              local.get 9
              local.get 5
              i32.const 48
              i32.add
              call $via_QTS_Dump_92
              local.tee 2
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
            end
            local.get 5
            i64.load offset=48
            local.set 9
            br 1 (;@3;)
          end
          local.get 3
          i64.load offset=8
          local.tee 9
          i64.const -38654705664
          i64.ge_u
          if  ;; label = @4
            local.get 9
            i32.wrap_i64
            local.tee 2
            local.get 2
            i32.load
            i32.const 1
            i32.add
            i32.store
          end
          local.get 4
          i32.const 1
          i32.and
          local.set 4
          local.get 5
          i64.load offset=8
          local.set 12
        end
        local.get 8
        local.get 12
        local.get 8
        local.get 12
        i64.gt_s
        select
        local.set 16
        loop  ;; label = @3
          local.get 8
          local.get 16
          i64.eq
          br_if 2 (;@1;)
          local.get 12
          local.get 8
          i64.const -1
          i64.xor
          i64.add
          local.get 8
          local.get 4
          select
          local.set 10
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 7
                if  ;; label = @7
                  local.get 5
                  local.get 0
                  local.get 1
                  local.get 10
                  call $via_QTS_Dump_114
                  local.tee 11
                  i64.store offset=56
                  local.get 11
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.ne
                  br_if 1 (;@6;)
                  br 3 (;@4;)
                end
                local.get 0
                local.get 1
                local.get 10
                local.get 5
                i32.const 56
                i32.add
                call $via_QTS_Dump_92
                local.tee 2
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 5
                  i64.load offset=56
                  local.set 11
                  br 3 (;@4;)
                end
                local.get 2
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 10
              i64.const 2147483648
              i64.add
              i64.const 4294967295
              i64.le_u
              if (result i64)  ;; label = @6
                local.get 10
                i64.const 4294967295
                i64.and
              else
                i64.const -42949672960
                local.get 10
                f64.convert_i64_s
                i64.reinterpret_f64
                local.tee 11
                i64.const 9221120279990763520
                i64.sub
                local.get 11
                i64.const 9223372036854775807
                i64.and
                i64.const 9218868437227405312
                i64.gt_u
                select
              end
              local.set 13
              local.get 5
              i64.load offset=56
              local.set 10
              local.get 13
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              if  ;; label = @6
                local.get 10
                local.set 11
                br 2 (;@4;)
              end
              local.get 5
              local.get 1
              i64.store offset=40
              local.get 5
              local.get 13
              i64.store offset=32
              local.get 5
              local.get 10
              i64.store offset=24
              local.get 5
              local.get 9
              i64.store offset=16
              i64.const 12884901888
              local.set 11
              local.get 0
              local.get 15
              i64.const 12884901888
              i32.const 4
              local.get 5
              i32.const 16
              i32.add
              call $fn_28
              local.set 14
              local.get 0
              local.get 13
              call $fn_19
              local.get 0
              local.get 10
              call $fn_19
              local.get 5
              i64.const 12884901888
              i64.store offset=56
              local.get 14
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 1 (;@4;)
              local.get 0
              local.get 9
              call $fn_19
              local.get 14
              local.set 9
            end
            local.get 8
            i64.const 1
            i64.add
            local.set 8
            br 1 (;@3;)
          end
        end
        local.get 5
        local.get 9
        i64.store offset=48
      end
      local.get 0
      local.get 5
      i64.load offset=48
      call $fn_19
      local.get 0
      local.get 11
      call $fn_19
      i64.const 25769803776
      local.set 9
    end
    local.get 0
    local.get 1
    call $fn_19
    local.get 5
    i32.const -64
    i32.sub
    global.set 0
    local.get 9)
  ;; Function 1053
  ;; Initial table slot: 241
  (func $fn_1053 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 15
    global.set 0
    i64.const 12884901888
    local.set 6
    local.get 15
    i64.const 12884901888
    i64.store offset=40
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.const 8
            i32.and
            local.tee 17
            if  ;; label = @5
              local.get 1
              i64.const -38654705664
              i64.ge_u
              if  ;; label = @6
                local.get 1
                i32.wrap_i64
                local.tee 16
                local.get 16
                i32.load
                i32.const 1
                i32.add
                i32.store
              end
              local.get 15
              local.get 0
              local.get 1
              call $fn_272
              local.tee 16
              i64.extend_i32_s
              i64.store offset=8
              local.get 16
              i32.const 0
              i32.ge_s
              br_if 1 (;@4;)
              i64.const 25769803776
              local.set 5
              br 3 (;@2;)
            end
            local.get 0
            local.get 15
            i32.const 8
            i32.add
            local.get 0
            local.get 1
            call $fn_38
            local.tee 1
            call $fn_56
            br_if 1 (;@3;)
          end
          local.get 3
          i64.load
          local.set 13
          i64.const 12884901888
          local.set 12
          local.get 2
          i32.const 2
          i32.ge_s
          if  ;; label = @4
            local.get 3
            i64.load offset=8
            local.set 12
          end
          i64.const 25769803776
          local.set 5
          local.get 0
          local.get 13
          call $fn_79
          br_if 1 (;@2;)
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 4
                        br_table 5 (;@5;) 0 (;@10;) 6 (;@4;) 1 (;@9;) 2 (;@8;) 6 (;@4;) 6 (;@4;) 6 (;@4;) 5 (;@5;) 0 (;@10;) 6 (;@4;) 3 (;@7;) 4 (;@6;) 6 (;@4;)
                      end
                      i64.const 4294967296
                      local.set 6
                      br 5 (;@4;)
                    end
                    block (result i64)  ;; label = @9
                      local.get 15
                      i64.load offset=8
                      local.tee 5
                      i64.const 2147483648
                      i64.add
                      i64.const 4294967295
                      i64.le_u
                      if  ;; label = @10
                        local.get 5
                        i64.const 4294967295
                        i64.and
                        br 1 (;@9;)
                      end
                      i64.const -42949672960
                      local.get 5
                      f64.convert_i64_s
                      i64.reinterpret_f64
                      local.tee 5
                      i64.const 9221120279990763520
                      i64.sub
                      local.get 5
                      i64.const 9223372036854775807
                      i64.and
                      i64.const 9218868437227405312
                      i64.gt_u
                      select
                    end
                    local.set 7
                    i64.const 25769803776
                    local.set 5
                    local.get 0
                    local.get 1
                    local.get 7
                    call $fn_319
                    local.tee 6
                    i64.const -4294967296
                    i64.and
                    i64.const 25769803776
                    i64.ne
                    br_if 4 (;@4;)
                    br 6 (;@2;)
                  end
                  local.get 0
                  local.get 1
                  i64.const 0
                  call $fn_319
                  local.tee 6
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.ne
                  br_if 3 (;@4;)
                  br 5 (;@2;)
                end
                local.get 15
                local.get 1
                i64.store offset=16
                local.get 15
                local.get 15
                i64.load32_u offset=8
                i64.store offset=24
                local.get 0
                i32.const 2
                local.get 15
                i32.const 16
                i32.add
                call $fn_391
                local.tee 6
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.ne
                br_if 2 (;@4;)
                br 4 (;@2;)
              end
              local.get 0
              call $fn_66
              local.tee 6
              i64.const 25769803776
              i64.ne
              br_if 1 (;@4;)
              i64.const 25769803776
              local.set 6
              br 3 (;@2;)
            end
            i64.const 4294967297
            local.set 6
          end
          i64.const 0
          local.set 7
          local.get 15
          i64.load offset=8
          local.tee 5
          i64.const 0
          local.get 5
          i64.const 0
          i64.gt_s
          select
          local.set 14
          loop  ;; label = @4
            local.get 7
            local.get 14
            i64.ne
            if  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 17
                  if  ;; label = @8
                    local.get 15
                    local.get 0
                    local.get 1
                    local.get 7
                    call $via_QTS_Dump_114
                    local.tee 8
                    i64.store offset=40
                    i64.const 25769803776
                    local.set 5
                    local.get 8
                    i64.const -4294967296
                    i64.and
                    i64.const 25769803776
                    i64.ne
                    br_if 1 (;@7;)
                    br 6 (;@2;)
                  end
                  local.get 0
                  local.get 1
                  local.get 7
                  local.get 15
                  i32.const 40
                  i32.add
                  call $via_QTS_Dump_92
                  local.tee 2
                  i32.const 0
                  i32.lt_s
                  br_if 4 (;@3;)
                  local.get 2
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 7
                local.set 8
                local.get 7
                i64.const 2147483648
                i64.ge_u
                if  ;; label = @7
                  i64.const -42949672960
                  local.get 7
                  f64.convert_i64_u
                  i64.reinterpret_f64
                  local.tee 5
                  i64.const 9221120279990763520
                  i64.sub
                  local.get 5
                  i64.const 9218868437227405312
                  i64.gt_u
                  select
                  local.set 8
                end
                i64.const 25769803776
                local.set 5
                local.get 8
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                br_if 4 (;@2;)
                local.get 15
                local.get 1
                i64.store offset=32
                local.get 15
                local.get 8
                i64.store offset=24
                local.get 15
                local.get 15
                i64.load offset=40
                local.tee 11
                i64.store offset=16
                local.get 0
                local.get 13
                local.get 12
                i32.const 3
                local.get 15
                i32.const 16
                i32.add
                call $fn_28
                local.set 9
                local.get 0
                local.get 8
                call $fn_19
                local.get 9
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                br_if 4 (;@2;)
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 4
                              br_table 0 (;@13;) 1 (;@12;) 5 (;@8;) 2 (;@11;) 4 (;@9;) 5 (;@8;) 5 (;@8;) 5 (;@8;) 0 (;@13;) 1 (;@12;) 5 (;@8;) 3 (;@10;) 4 (;@9;) 5 (;@8;)
                            end
                            local.get 0
                            local.get 9
                            call $fn_45
                            br_if 5 (;@7;)
                            i64.const 4294967296
                            local.set 5
                            br 11 (;@1;)
                          end
                          local.get 0
                          local.get 9
                          call $fn_45
                          i32.eqz
                          br_if 4 (;@7;)
                          i64.const 4294967297
                          local.set 5
                          br 10 (;@1;)
                        end
                        local.get 0
                        local.get 6
                        local.get 7
                        local.get 9
                        call $fn_100
                        i32.const 0
                        i32.ge_s
                        br_if 3 (;@7;)
                        br 8 (;@2;)
                      end
                      local.get 0
                      local.get 6
                      local.get 7
                      i64.const 4294967295
                      i64.and
                      local.get 9
                      i32.const 16384
                      call $fn_248
                      i32.const 0
                      i32.ge_s
                      br_if 2 (;@7;)
                      br 7 (;@2;)
                    end
                    local.get 0
                    local.get 9
                    call $fn_45
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 11
                    i64.const -38654705664
                    i64.ge_u
                    if  ;; label = @9
                      local.get 11
                      i32.wrap_i64
                      local.tee 2
                      local.get 2
                      i32.load
                      i32.const 1
                      i32.add
                      i32.store
                    end
                    local.get 0
                    local.get 6
                    local.get 10
                    local.get 11
                    call $fn_100
                    i32.const 0
                    i32.lt_s
                    br_if 6 (;@2;)
                    local.get 10
                    i64.const 1
                    i64.add
                    local.set 10
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.get 9
                  call $fn_19
                end
                local.get 0
                local.get 11
                call $fn_19
                local.get 15
                i64.const 12884901888
                i64.store offset=40
              end
              local.get 7
              i64.const 1
              i64.add
              local.set 7
              br 1 (;@4;)
            end
          end
          local.get 4
          i32.const 12
          i32.ne
          if  ;; label = @4
            local.get 6
            local.set 5
            br 3 (;@1;)
          end
          local.get 15
          local.get 1
          i64.store offset=16
          local.get 15
          local.get 10
          i64.const 4294967295
          i64.and
          i64.store offset=24
          i64.const 25769803776
          local.set 5
          local.get 0
          i32.const 2
          local.get 15
          i32.const 16
          i32.add
          local.tee 2
          call $fn_391
          local.tee 7
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 15
          local.get 6
          i64.store offset=16
          local.get 0
          local.get 0
          local.get 7
          i32.const 70
          i32.const 1
          local.get 2
          call $via_QTS_Eval_288
          call $via_QTS_Dump_271
          i32.eqz
          if  ;; label = @4
            local.get 7
            local.set 5
            br 2 (;@2;)
          end
          local.get 0
          local.get 7
          call $fn_19
          br 1 (;@2;)
        end
        i64.const 25769803776
        local.set 5
      end
      local.get 0
      local.get 6
      call $fn_19
    end
    local.get 0
    local.get 15
    i64.load offset=40
    call $fn_19
    local.get 0
    local.get 1
    call $fn_19
    local.get 15
    i32.const 48
    i32.add
    global.set 0
    local.get 5)
  ;; Function 1054
  ;; Initial table slot: 240
  (func $fn_1054 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    i64.const 12884901888
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 1
        call $fn_38
        local.tee 8
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 8
        i64.const 0
        call $fn_319
        local.tee 6
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        i32.const -1
        local.set 10
        i32.const -1
        local.get 2
        local.get 2
        i32.const 0
        i32.lt_s
        select
        local.set 11
        block  ;; label = @3
          loop  ;; label = @4
            local.get 10
            local.get 11
            i32.ne
            if  ;; label = @5
              local.get 8
              local.set 5
              local.get 10
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 3
                local.get 10
                i32.const 3
                i32.shl
                i32.add
                i64.load
                local.set 5
              end
              block  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  i64.const -4294967296
                  i64.lt_u
                  br_if 0 (;@7;)
                  block (result i32)  ;; label = @8
                    local.get 0
                    local.get 5
                    i32.const 233
                    local.get 5
                    i32.const 0
                    call $fn_24
                    local.tee 1
                    i64.const -4294967296
                    i64.and
                    local.tee 7
                    i64.const 12884901888
                    i64.ne
                    if  ;; label = @9
                      local.get 7
                      i64.const 25769803776
                      i64.eq
                      br_if 7 (;@2;)
                      local.get 0
                      local.get 1
                      call $fn_45
                      br 1 (;@8;)
                    end
                    local.get 0
                    local.get 5
                    call $via_QTS_Dump_213
                  end
                  local.tee 2
                  i32.const 0
                  i32.lt_s
                  br_if 5 (;@2;)
                  local.get 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 9
                  local.get 5
                  call $fn_56
                  br_if 5 (;@2;)
                  local.get 9
                  i64.load
                  local.tee 7
                  local.get 4
                  i64.add
                  i64.const 9007199254740991
                  i64.gt_s
                  br_if 4 (;@3;)
                  i64.const 0
                  local.set 1
                  local.get 7
                  i64.const 0
                  local.get 7
                  i64.const 0
                  i64.gt_s
                  select
                  local.set 7
                  loop  ;; label = @8
                    local.get 1
                    local.get 7
                    i64.eq
                    br_if 2 (;@6;)
                    local.get 0
                    local.get 5
                    local.get 1
                    local.get 9
                    i32.const 8
                    i32.add
                    call $via_QTS_Dump_92
                    local.tee 2
                    i32.const 0
                    i32.lt_s
                    br_if 6 (;@2;)
                    local.get 2
                    if  ;; label = @9
                      local.get 0
                      local.get 6
                      local.get 4
                      local.get 9
                      i64.load offset=8
                      call $fn_100
                      i32.const 0
                      i32.lt_s
                      br_if 7 (;@2;)
                    end
                    local.get 4
                    i64.const 1
                    i64.add
                    local.set 4
                    local.get 1
                    i64.const 1
                    i64.add
                    local.set 1
                    br 0 (;@8;)
                  end
                  unreachable
                end
                local.get 4
                i64.const 9007199254740990
                i64.gt_s
                br_if 3 (;@3;)
                local.get 5
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 5
                  i32.wrap_i64
                  local.tee 2
                  local.get 2
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                end
                local.get 0
                local.get 6
                local.get 4
                local.get 5
                call $fn_100
                i32.const 0
                i32.lt_s
                br_if 4 (;@2;)
                local.get 4
                i64.const 1
                i64.add
                local.set 4
              end
              local.get 10
              i32.const 1
              i32.add
              local.set 10
              br 1 (;@4;)
            end
          end
          local.get 0
          local.get 6
          i32.const 50
          local.get 4
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if (result i64)  ;; label = @4
            local.get 4
            i64.const 4294967295
            i64.and
          else
            i64.const -42949672960
            local.get 4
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
            select
          end
          call $fn_59
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 0
        i32.const 13217
        i32.const 0
        call $fn_22
      end
      local.get 0
      local.get 6
      call $fn_19
      i64.const 25769803776
      local.set 6
    end
    local.get 0
    local.get 8
    call $fn_19
    local.get 9
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  ;; Function 1055
  ;; Initial table slot: 239
  (func $fn_1055 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 9
    global.set 0
    i64.const 12884901888
    local.set 4
    i64.const 25769803776
    local.set 6
    block  ;; label = @1
      local.get 0
      local.get 9
      i32.const 32
      i32.add
      local.get 0
      local.get 1
      call $fn_38
      local.tee 8
      call $fn_56
      br_if 0 (;@1;)
      local.get 0
      local.get 9
      i32.const 24
      i32.add
      local.get 3
      i64.load
      call $via_QTS_bjson_decode_240
      br_if 0 (;@1;)
      local.get 9
      i64.load offset=32
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          local.get 9
          i64.load offset=24
          local.tee 1
          i64.const 0
          i64.lt_s
          if  ;; label = @4
            local.get 1
            local.get 5
            i64.add
            local.tee 1
            i64.const 0
            i64.lt_s
            br_if 1 (;@3;)
          end
          local.get 1
          local.get 5
          i64.lt_s
          br_if 1 (;@2;)
        end
        local.get 9
        local.get 1
        i64.store
        local.get 0
        i32.const 17232
        local.get 9
        call $fn_50
        br 1 (;@1;)
      end
      local.get 0
      local.get 5
      call $fn_392
      local.tee 7
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        i64.const 25769803776
        local.set 4
        br 1 (;@1;)
      end
      local.get 7
      i32.wrap_i64
      i32.load offset=36
      local.set 2
      i64.const 0
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          local.get 8
          local.get 9
          i32.const 44
          i32.add
          local.get 9
          i32.const 20
          i32.add
          call $fn_159
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          local.get 9
          i64.load32_u offset=20
          i64.ne
          br_if 0 (;@3;)
          i64.const 0
          local.set 6
          local.get 9
          i32.load offset=44
          local.set 10
          loop  ;; label = @4
            local.get 1
            local.get 6
            i64.ne
            if  ;; label = @5
              local.get 10
              local.get 6
              i32.wrap_i64
              i32.const 3
              i32.shl
              i32.add
              i64.load
              local.tee 4
              i64.const -38654705664
              i64.ge_u
              if  ;; label = @6
                local.get 4
                i32.wrap_i64
                local.tee 11
                local.get 11
                i32.load
                i32.const 1
                i32.add
                i32.store
              end
              local.get 2
              local.get 4
              i64.store
              local.get 2
              i32.const 8
              i32.add
              local.set 2
              local.get 6
              i64.const 1
              i64.add
              local.set 6
              br 1 (;@4;)
            end
          end
          local.get 3
          i64.load offset=8
          local.tee 4
          i64.const -38654705664
          i64.ge_u
          if  ;; label = @4
            local.get 4
            i32.wrap_i64
            local.tee 3
            local.get 3
            i32.load
            i32.const 1
            i32.add
            i32.store
          end
          local.get 2
          local.get 4
          i64.store
          loop  ;; label = @4
            local.get 1
            i64.const 1
            i64.add
            local.tee 1
            local.get 5
            i64.ge_s
            br_if 2 (;@2;)
            local.get 10
            local.get 1
            i32.wrap_i64
            i32.const 3
            i32.shl
            i32.add
            i64.load
            local.tee 4
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
              local.get 4
              i32.wrap_i64
              local.tee 3
              local.get 3
              i32.load
              i32.const 1
              i32.add
              i32.store
            end
            local.get 2
            i32.const 8
            i32.add
            local.tee 2
            local.get 4
            i64.store
            br 0 (;@4;)
          end
          unreachable
        end
        block  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              local.get 1
              local.get 4
              i64.eq
              br_if 1 (;@4;)
              local.get 0
              local.get 8
              local.get 4
              local.get 2
              call $via_QTS_Dump_92
              i32.const -1
              i32.ne
              if  ;; label = @6
                local.get 2
                i32.const 8
                i32.add
                local.set 2
                local.get 4
                i64.const 1
                i64.add
                local.set 4
                br 1 (;@5;)
              end
            end
            local.get 4
            local.set 1
            br 1 (;@3;)
          end
          local.get 3
          i64.load offset=8
          local.tee 4
          i64.const -38654705664
          i64.ge_u
          if  ;; label = @4
            local.get 4
            i32.wrap_i64
            local.tee 3
            local.get 3
            i32.load
            i32.const 1
            i32.add
            i32.store
          end
          local.get 2
          local.get 4
          i64.store
          loop  ;; label = @4
            local.get 1
            i64.const 1
            i64.add
            local.tee 1
            local.get 5
            i64.ge_s
            br_if 2 (;@2;)
            local.get 0
            local.get 8
            local.get 1
            local.get 2
            i32.const 8
            i32.add
            local.tee 2
            call $via_QTS_Dump_92
            i32.const -1
            i32.ne
            br_if 0 (;@4;)
          end
        end
        loop  ;; label = @3
          local.get 1
          local.get 5
          i64.ge_s
          if  ;; label = @4
            local.get 7
            local.set 4
            br 3 (;@1;)
          else
            local.get 2
            i64.const 12884901888
            i64.store
            local.get 2
            i32.const 8
            i32.add
            local.set 2
            local.get 1
            i64.const 1
            i64.add
            local.set 1
            local.get 9
            i64.load offset=32
            local.set 5
            br 1 (;@3;)
          end
          unreachable
        end
        unreachable
      end
      local.get 7
      i64.const 12884901888
      local.get 0
      local.get 7
      i32.const 50
      local.get 5
      i64.const 2147483648
      i64.ge_s
      if (result i64)  ;; label = @2
        i64.const -42949672960
        local.get 5
        f64.convert_i64_u
        i64.reinterpret_f64
        local.tee 1
        i64.const 9221120279990763520
        i64.sub
        local.get 1
        i64.const 9218868437227405312
        i64.gt_u
        select
      else
        local.get 5
      end
      call $fn_59
      i32.const 0
      i32.lt_s
      local.tee 2
      select
      local.set 4
      i64.const 25769803776
      local.get 7
      local.get 2
      select
      local.set 6
    end
    local.get 0
    local.get 4
    call $fn_19
    local.get 0
    local.get 8
    call $fn_19
    local.get 9
    i32.const 48
    i32.add
    global.set 0
    local.get 6)
  ;; Function 1056
  ;; Initial table slot: 238
  (func $fn_1056 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 4
    block  ;; label = @1
      local.get 0
      local.get 2
      i32.const 16
      i32.add
      local.get 0
      local.get 1
      call $fn_38
      local.tee 5
      call $fn_56
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 8
      i32.add
      local.get 3
      i64.load
      call $via_QTS_bjson_decode_240
      br_if 0 (;@1;)
      i64.const 12884901888
      local.set 4
      local.get 2
      i64.load offset=8
      local.tee 1
      local.get 2
      i64.load offset=16
      local.tee 6
      local.get 1
      i64.const 63
      i64.shr_s
      i64.and
      i64.add
      local.tee 1
      i64.const 0
      i64.lt_s
      local.get 1
      local.get 6
      i64.ge_s
      i32.or
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 5
        local.get 2
        i32.const 4
        i32.add
        local.get 2
        call $fn_159
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        i64.load32_u
        i64.ge_u
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=4
        local.get 1
        i32.wrap_i64
        i32.const 3
        i32.shl
        i32.add
        i64.load
        local.tee 4
        i64.const -38654705664
        i64.lt_u
        br_if 1 (;@1;)
        local.get 4
        i32.wrap_i64
        local.tee 3
        local.get 3
        i32.load
        i32.const 1
        i32.add
        i32.store
        br 1 (;@1;)
      end
      i64.const 25769803776
      local.set 4
      local.get 0
      local.get 5
      local.get 1
      local.get 2
      i32.const 24
      i32.add
      call $via_QTS_Dump_92
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      i64.load offset=24
      i64.const 12884901888
      local.get 3
      select
      local.set 4
    end
    local.get 0
    local.get 5
    call $fn_19
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 4)
  ;; Function 1057
  ;; Initial table slot: 14
  (func $fn_1057 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i64 i64 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 13
    global.set 0
    local.get 1
    i64.const -4294967296
    i64.and
    i64.const 12884901888
    i64.eq
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      i32.load offset=148
      i64.load offset=8
      local.set 1
    end
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 63
      local.get 1
      i32.const 0
      call $fn_24
      local.tee 6
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 6
        i64.const -4294967297
        i64.gt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 6
        call $fn_19
        local.get 0
        local.get 1
        call $fn_398
        local.tee 12
        i32.eqz
        if  ;; label = @3
          i64.const 25769803776
          local.set 6
          br 2 (;@1;)
        end
        block (result i32)  ;; label = @3
          local.get 4
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 12
            i32.load offset=56
            i32.const 24
            i32.add
            br 1 (;@3;)
          end
          local.get 12
          local.get 4
          i32.const 3
          i32.shl
          i32.add
          i32.const 104
          i32.add
        end
        i64.load
        local.tee 6
        i64.const -38654705664
        i64.lt_u
        br_if 0 (;@2;)
        local.get 6
        i32.wrap_i64
        local.tee 12
        local.get 12
        i32.load
        i32.const 1
        i32.add
        i32.store
      end
      local.get 0
      local.get 6
      i32.const 3
      call $fn_105
      local.set 1
      local.get 0
      local.get 6
      call $fn_19
      i64.const 25769803776
      local.set 6
      local.get 1
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        local.get 4
        i32.const 7
        i32.eq
        local.tee 12
        i32.const 3
        i32.shl
        i32.add
        i64.load
        local.tee 5
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.ne
        if  ;; label = @3
          local.get 0
          local.get 5
          call $fn_40
          local.tee 5
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 0
          local.get 1
          i32.const 54
          local.get 5
          i32.const 3
          call $fn_30
          drop
        end
        block  ;; label = @3
          local.get 2
          i32.const 2
          i32.const 1
          local.get 12
          select
          local.tee 2
          i32.le_s
          br_if 0 (;@3;)
          local.get 3
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          i64.load
          local.tee 5
          i64.const -4294967296
          i64.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 5
          i32.const 55
          call $fn_75
          local.tee 2
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 5
          i32.const 55
          local.get 5
          i32.const 0
          call $fn_24
          local.tee 5
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 0
          local.get 1
          i32.const 55
          local.get 5
          i32.const 3
          call $fn_30
          drop
        end
        local.get 4
        i32.const 7
        i32.eq
        if  ;; label = @3
          i64.const 25769803776
          local.set 8
          i64.const 12884901888
          local.set 5
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.get 3
              i64.load
              i32.const 0
              call $fn_197
              local.tee 7
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              if  ;; label = @6
                i64.const 12884901888
                local.set 9
                br 1 (;@5;)
              end
              local.get 0
              local.get 7
              i32.const 110
              local.get 7
              i32.const 0
              call $fn_24
              local.tee 9
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 0 (;@5;)
              local.get 0
              call $fn_66
              local.tee 5
              i64.const 25769803776
              i64.eq
              if  ;; label = @6
                i64.const 25769803776
                local.set 5
                br 1 (;@5;)
              end
              loop  ;; label = @6
                local.get 0
                local.get 7
                local.get 9
                local.get 13
                i32.const 12
                i32.add
                call $fn_57
                local.tee 11
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.ne
                if  ;; label = @7
                  local.get 13
                  i32.load offset=12
                  if  ;; label = @8
                    local.get 5
                    local.set 8
                    br 4 (;@4;)
                  end
                  local.get 0
                  local.get 5
                  local.get 10
                  local.get 11
                  call $fn_100
                  local.get 10
                  i64.const 1
                  i64.add
                  local.set 10
                  i32.const 0
                  i32.ge_s
                  br_if 1 (;@6;)
                end
              end
              local.get 0
              local.get 7
              i32.const 1
              call $fn_68
              drop
            end
            local.get 0
            local.get 5
            call $fn_19
          end
          local.get 0
          local.get 9
          call $fn_19
          local.get 0
          local.get 7
          call $fn_19
          local.get 8
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 0
          local.get 1
          i32.const 56
          local.get 8
          i32.const 3
          call $fn_30
          drop
        end
        local.get 0
        local.get 1
        i32.const 0
        i32.const 0
        i32.const 0
        i32.const 1
        call $fn_348
        local.get 1
        local.set 6
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      call $fn_19
    end
    local.get 13
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  ;; Function 1058
  ;; Initial table slot: 13
  (func $fn_1058 (type 2) (param i32 i64 i32 i32) (result i64)
    i64.const 12884901888)
  ;; Function 1059
  ;; Initial table slot: 144
  (func $fn_1059 (type 1) (param i32 i32 i32) (result i32)
    block  ;; label = @1
      local.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        call $via_QTS_NewRuntime_499
        return
      end
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.const 1
        i32.sub
        i32.store
        local.get 0
        local.get 0
        i32.load offset=4
        i32.const 8
        i32.sub
        i32.store offset=4
        local.get 1
        call $free
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=8
      local.get 0
      i32.load offset=4
      local.get 2
      i32.add
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      call $fn_775
      return
    end
    i32.const 0)
  ;; Function 1060
  ;; Initial table slot: 143
  (func $fn_1060 (type 0) (param i32 i32)
    local.get 1
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.const 1
      i32.sub
      i32.store
      local.get 0
      local.get 0
      i32.load offset=4
      i32.const 8
      i32.sub
      i32.store offset=4
      local.get 1
      call $free
    end)
  ;; Function 1061
  ;; Initial table slot: 135
  (func $fn_1061 (type 10) (param i32 i64)
    local.get 0
    local.get 1
    i32.wrap_i64
    i64.load offset=32
    call $fn_34)
  ;; Function 1062
  ;; Initial table slot: 134
  (func $fn_1062 (type 18) (param i32 i64 i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i32.wrap_i64
      i32.load offset=32
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=4
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      local.get 2
      call_indirect (type 0)
    end)
  ;; Function 1063
  ;; Initial table slot: 133
  (func $fn_1063 (type 10) (param i32 i64)
    (local i32)
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.wrap_i64
      local.tee 2
      i32.load16_u offset=6
      i32.const 48
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=32
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      call $fn_394
      local.get 0
      i32.const 16
      i32.add
      local.get 2
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
    end)
  ;; Function 1064
  ;; Initial table slot: 129
  (func $fn_1064 (type 10) (param i32 i64)
    (local i32)
    local.get 1
    i32.wrap_i64
    i32.load offset=32
    local.tee 2
    if  ;; label = @1
      local.get 0
      local.get 2
      i64.load
      call $fn_34
      local.get 0
      i32.const 16
      i32.add
      local.get 2
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
    end)
