  ;; Function 875
  ;; Initial table slot: 185
  (func $fn_875 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i64 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i64.const -4294967297
      i64.le_u
      if  ;; label = @2
        local.get 0
        call $fn_37
        i64.const 25769803776
        local.set 7
        br 1 (;@1;)
      end
      i64.const 25769803776
      local.set 7
      i64.const 12884901888
      local.set 8
      block  ;; label = @2
        local.get 0
        local.get 3
        i64.load
        call $fn_40
        local.tee 9
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        if  ;; label = @3
          i64.const 12884901888
          local.set 4
          i64.const 12884901888
          local.set 5
          i64.const 12884901888
          local.set 6
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            local.get 1
            local.get 0
            i64.load offset=88
            call $via_QTS_Eval_275
            local.tee 6
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            if  ;; label = @5
              i64.const 12884901888
              local.set 4
              br 1 (;@4;)
            end
            local.get 0
            local.get 0
            local.get 1
            i32.const 113
            local.get 1
            i32.const 0
            call $fn_24
            call $fn_64
            local.tee 4
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.ne
            br_if 1 (;@3;)
          end
          i64.const 12884901888
          local.set 5
          br 1 (;@2;)
        end
        local.get 2
        local.get 4
        i64.store offset=24
        local.get 2
        local.get 1
        i64.store offset=16
        local.get 0
        local.get 6
        i32.const 2
        local.get 2
        i32.const 16
        i32.add
        call $fn_175
        local.tee 5
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i32.const 8
        i32.add
        local.get 0
        local.get 1
        i32.const 89
        local.get 1
        i32.const 0
        call $fn_24
        call $fn_174
        br_if 0 (;@2;)
        local.get 0
        local.get 5
        i32.const 89
        block (result i64)  ;; label = @3
          local.get 2
          i64.load offset=8
          local.tee 1
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 1
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
          end
          i64.const -42949672960
          local.get 1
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
        br_if 0 (;@2;)
        i64.const 25769803776
        local.set 8
        local.get 0
        i32.const 47
        call $fn_136
        local.tee 1
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        local.get 0
        i32.const 32
        call $fn_39
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.set 8
          br 1 (;@2;)
        end
        local.get 3
        local.get 9
        i64.store offset=8
        local.get 3
        local.get 5
        i64.store
        local.get 3
        local.get 4
        i32.wrap_i64
        local.tee 11
        i32.const 103
        i32.const 0
        call $fn_109
        i32.const -1
        i32.xor
        i32.const 31
        i32.shr_u
        i32.store offset=16
        i32.const 1
        local.set 10
        local.get 11
        i32.const 117
        i32.const 0
        call $fn_109
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 11
          i32.const 118
          i32.const 0
          call $fn_109
          i32.const -1
          i32.xor
          i32.const 31
          i32.shr_u
          local.set 10
        end
        local.get 3
        i32.const 0
        i32.store offset=24
        local.get 3
        local.get 10
        i32.store offset=20
        local.get 1
        i64.const -4294967296
        i64.ge_u
        if  ;; label = @3
          local.get 1
          i32.wrap_i64
          local.get 3
          i32.store offset=32
        end
        local.get 0
        local.get 6
        call $fn_19
        local.get 0
        local.get 4
        call $fn_19
        local.get 1
        local.set 7
        br 1 (;@1;)
      end
      local.get 0
      local.get 9
      call $fn_19
      local.get 0
      local.get 6
      call $fn_19
      local.get 0
      local.get 4
      call $fn_19
      local.get 0
      local.get 5
      call $fn_19
      local.get 0
      local.get 8
      call $fn_19
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 7)
  ;; Function 876
  ;; Initial table slot: 184
  (func $fn_876 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i64 i64 i64 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i64.const -4294967297
      i64.le_u
      if  ;; label = @2
        local.get 0
        call $fn_37
        i64.const 25769803776
        local.set 7
        br 1 (;@1;)
      end
      i64.const 25769803776
      local.set 7
      i64.const 12884901888
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            local.get 3
            i64.load
            call $fn_40
            local.tee 9
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            if  ;; label = @5
              i64.const 12884901888
              local.set 8
              br 1 (;@4;)
            end
            local.get 0
            local.get 1
            i32.const 113
            local.get 1
            i32.const 0
            call $fn_24
            local.tee 8
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 0 (;@4;)
            local.get 0
            local.get 8
            call $fn_64
            local.tee 8
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 0 (;@4;)
            local.get 8
            i32.wrap_i64
            local.tee 3
            i32.const 103
            i32.const 0
            call $fn_109
            i32.const -1
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 9
              call $fn_211
              local.set 7
              br 3 (;@2;)
            end
            i32.const 1
            local.set 12
            local.get 3
            i32.const 117
            i32.const 0
            call $fn_109
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 3
              i32.const 118
              i32.const 0
              call $fn_109
              i32.const -1
              i32.xor
              i32.const 31
              i32.shr_u
              local.set 12
            end
            local.get 0
            local.get 1
            i32.const 89
            i64.const 0
            call $fn_59
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            local.get 0
            call $fn_66
            local.tee 6
            i64.const 25769803776
            i64.eq
            if  ;; label = @5
              i64.const 25769803776
              local.set 6
              br 2 (;@3;)
            end
            local.get 9
            i32.wrap_i64
            local.set 13
            loop  ;; label = @5
              block  ;; label = @6
                local.get 0
                local.get 5
                call $fn_19
                local.get 0
                local.get 1
                local.get 9
                call $fn_211
                local.tee 5
                i64.const -4294967296
                i64.and
                local.tee 4
                i64.const 8589934592
                i64.eq
                br_if 0 (;@6;)
                local.get 4
                i64.const 25769803776
                i64.eq
                br_if 3 (;@3;)
                block  ;; label = @7
                  local.get 0
                  local.get 0
                  local.get 5
                  i64.const 0
                  call $fn_80
                  call $fn_64
                  local.tee 4
                  i64.const -4294967296
                  i64.and
                  local.tee 11
                  i64.const -30064771072
                  i64.ne
                  if  ;; label = @8
                    i32.const 1
                    local.set 3
                    local.get 11
                    i64.const 25769803776
                    i64.eq
                    br_if 5 (;@3;)
                    br 1 (;@7;)
                  end
                  local.get 4
                  i32.wrap_i64
                  i32.load offset=4
                  i32.const 2147483647
                  i32.and
                  i32.const 0
                  i32.ne
                  local.set 3
                end
                local.get 0
                local.get 6
                local.get 10
                local.get 4
                call $fn_100
                i32.const 0
                i32.lt_s
                br_if 3 (;@3;)
                local.get 10
                i64.const 1
                i64.add
                local.set 10
                local.get 3
                br_if 1 (;@5;)
                local.get 0
                local.get 2
                i32.const 8
                i32.add
                local.get 0
                local.get 1
                i32.const 89
                local.get 1
                i32.const 0
                call $fn_24
                call $fn_174
                i32.const 0
                i32.lt_s
                br_if 3 (;@3;)
                local.get 0
                local.get 1
                i32.const 89
                block (result i64)  ;; label = @7
                  local.get 13
                  local.get 2
                  i64.load offset=8
                  local.get 12
                  call $fn_309
                  local.tee 4
                  i64.const 2147483648
                  i64.add
                  i64.const 4294967295
                  i64.le_u
                  if  ;; label = @8
                    local.get 4
                    i64.const 4294967295
                    i64.and
                    br 1 (;@7;)
                  end
                  i64.const -42949672960
                  local.get 4
                  f64.convert_i64_s
                  i64.reinterpret_f64
                  local.tee 4
                  i64.const 9221120279990763520
                  i64.sub
                  local.get 4
                  i64.const 9223372036854775807
                  i64.and
                  i64.const 9218868437227405312
                  i64.gt_u
                  select
                end
                call $fn_59
                i32.const 0
                i32.ge_s
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
            end
            local.get 10
            i64.eqz
            i32.eqz
            if  ;; label = @5
              local.get 6
              local.set 7
              br 3 (;@2;)
            end
            local.get 0
            local.get 6
            call $fn_19
            i64.const 8589934592
            local.set 7
            br 2 (;@2;)
          end
          i64.const 12884901888
          local.set 6
        end
        local.get 0
        local.get 6
        call $fn_19
      end
      local.get 0
      local.get 5
      call $fn_19
      local.get 0
      local.get 8
      call $fn_19
      local.get 0
      local.get 9
      call $fn_19
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 7)
  ;; Function 877
  ;; Initial table slot: 183
  (func $fn_877 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i64.const -4294967297
      i64.le_u
      if  ;; label = @2
        local.get 0
        call $fn_37
        i64.const 25769803776
        local.set 22
        br 1 (;@1;)
      end
      local.get 3
      i64.load offset=8
      local.set 32
      local.get 0
      local.get 2
      i32.const 104
      i32.add
      i32.const 0
      call $fn_67
      drop
      local.get 2
      i32.const 0
      i32.store offset=96
      local.get 2
      i64.const 17179869184
      i64.store offset=88
      local.get 2
      local.get 0
      i32.store offset=48
      local.get 2
      local.get 2
      i32.const 56
      i32.add
      local.tee 8
      i32.store offset=52
      i64.const 25769803776
      local.set 22
      block  ;; label = @2
        block  ;; label = @3
          block (result i64)  ;; label = @4
            local.get 0
            local.get 3
            i64.load
            call $fn_40
            local.tee 27
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            if  ;; label = @5
              i64.const 12884901888
              local.set 24
              i64.const 12884901888
              local.set 25
              i64.const 12884901888
              local.set 23
              i64.const 12884901888
              local.set 28
              i64.const 12884901888
              br 1 (;@4;)
            end
            i64.const 12884901888
            local.set 28
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  local.get 32
                  call $fn_48
                  local.tee 13
                  br_if 0 (;@7;)
                  i64.const 12884901888
                  local.set 24
                  local.get 0
                  local.get 32
                  call $fn_40
                  local.tee 28
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.eq
                  br_if 2 (;@5;)
                  local.get 1
                  i32.wrap_i64
                  local.tee 3
                  i32.load16_u offset=6
                  i32.const 18
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load offset=20
                  local.tee 4
                  i32.const 48
                  i32.add
                  local.set 7
                  local.get 4
                  local.get 4
                  i32.load offset=24
                  i32.const -1
                  i32.xor
                  i32.const 2
                  i32.shl
                  i32.const -360
                  i32.or
                  i32.add
                  i32.load
                  local.set 4
                  loop  ;; label = @8
                    local.get 4
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 7
                    local.get 4
                    i32.const 1
                    i32.sub
                    local.tee 4
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 6
                    i32.load offset=4
                    i32.const 89
                    i32.ne
                    if  ;; label = @9
                      local.get 6
                      i32.load
                      i32.const 67108863
                      i32.and
                      local.set 4
                      br 1 (;@8;)
                    end
                  end
                  local.get 2
                  local.get 3
                  i32.load offset=24
                  local.get 4
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 4
                  i32.store offset=128
                  local.get 4
                  i64.load
                  i64.const 32
                  i64.shr_u
                  local.tee 20
                  i64.eqz
                  i32.eqz
                  local.get 20
                  i32.wrap_i64
                  i32.const 9
                  i32.add
                  i32.const 17
                  i32.lt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const 128
                  i32.add
                  local.tee 5
                  local.get 3
                  i32.const 138
                  call $fn_617
                  local.tee 4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load
                  i32.const 1073741823
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=128
                  i64.load
                  i32.const 80
                  i32.const 0
                  call $fn_422
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 113
                  i32.const 81
                  i32.const 0
                  call $fn_469
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 114
                  i32.const 82
                  i32.const 1
                  call $fn_469
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 115
                  i32.const 82
                  i32.const 16
                  call $fn_469
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 1
                  call $fn_379
                  local.tee 4
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 4
                  i32.load offset=4
                  local.tee 6
                  i32.load8_u offset=16
                  i32.const 128
                  i32.and
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 4
                  local.get 0
                  local.get 5
                  i32.const 0
                  call $fn_67
                  drop
                  local.get 0
                  local.get 27
                  call $fn_40
                  local.tee 29
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.eq
                  br_if 1 (;@6;)
                  block  ;; label = @8
                    local.get 6
                    i32.const 16
                    i32.add
                    local.tee 14
                    i32.load16_u align=1
                    local.tee 9
                    i32.const 1
                    i32.and
                    local.tee 15
                    i32.eqz
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      local.get 3
                      i32.load offset=24
                      local.tee 4
                      i64.load
                      i64.const 4294967295
                      i64.gt_u
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load offset=20
                      i32.load8_u offset=51
                      i32.const 8
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 4
                      i64.const 0
                      call $fn_33
                      br 1 (;@8;)
                    end
                    i32.const 0
                    local.set 4
                    local.get 0
                    local.get 1
                    i32.const 89
                    i64.const 0
                    call $fn_59
                    i32.const 0
                    i32.lt_s
                    br_if 2 (;@6;)
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      local.get 9
                      i32.const 33
                      i32.and
                      local.tee 16
                      if (result i64)  ;; label = @10
                        local.get 3
                        i32.load offset=24
                        i64.load
                        local.tee 20
                        i64.const 4294967295
                        i64.gt_u
                        br_if 1 (;@9;)
                        local.get 20
                        i32.wrap_i64
                        local.tee 4
                        i32.const 0
                        local.get 4
                        i32.const 0
                        i32.gt_s
                        select
                        i64.extend_i32_u
                      else
                        i64.const 0
                      end
                      i64.store offset=8
                      br 1 (;@8;)
                    end
                    local.get 20
                    i64.const -38654705664
                    i64.ge_u
                    if  ;; label = @9
                      local.get 20
                      i32.wrap_i64
                      local.tee 4
                      local.get 4
                      i32.load
                      i32.const 1
                      i32.add
                      i32.store
                    end
                    i32.const 0
                    local.set 4
                    local.get 0
                    local.get 2
                    i32.const 8
                    i32.add
                    local.get 20
                    call $fn_174
                    br_if 2 (;@6;)
                  end
                  i32.const 0
                  local.set 7
                  i32.const 0
                  local.set 4
                  local.get 6
                  i32.load8_u offset=19
                  local.get 6
                  i32.load8_u offset=18
                  local.tee 11
                  i32.const 1
                  i32.shl
                  i32.add
                  local.tee 5
                  if  ;; label = @8
                    local.get 0
                    local.get 5
                    i32.const 2
                    i32.shl
                    call $fn_39
                    local.tee 4
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      local.set 4
                      br 3 (;@6;)
                    end
                    local.get 6
                    i32.load8_u offset=18
                    local.set 11
                  end
                  local.get 28
                  i32.wrap_i64
                  local.set 17
                  local.get 29
                  i32.wrap_i64
                  local.tee 6
                  i32.const 16
                  i32.add
                  local.set 10
                  local.get 6
                  i32.load offset=4
                  local.tee 5
                  i32.const 31
                  i32.shr_u
                  local.set 12
                  local.get 9
                  i32.const 272
                  i32.and
                  i32.const 0
                  i32.ne
                  local.set 18
                  local.get 2
                  i64.load offset=8
                  local.set 21
                  loop  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 5
                          i32.const 2147483647
                          i32.and
                          local.tee 5
                          i64.extend_i32_u
                          local.get 21
                          i64.ge_s
                          if  ;; label = @12
                            local.get 4
                            local.get 14
                            local.get 10
                            local.get 21
                            i32.wrap_i64
                            local.get 5
                            local.get 12
                            local.get 0
                            call $fn_618
                            local.tee 5
                            i32.const 1
                            i32.eq
                            br_if 2 (;@10;)
                            local.get 5
                            i32.const 0
                            i32.lt_s
                            br_if 1 (;@11;)
                          end
                          local.get 16
                          i32.eqz
                          br_if 2 (;@9;)
                          block  ;; label = @12
                            local.get 3
                            i32.load offset=24
                            local.tee 5
                            i64.load
                            i64.const 4294967295
                            i64.gt_u
                            br_if 0 (;@12;)
                            local.get 3
                            i32.load offset=20
                            i32.load8_u offset=51
                            i32.const 8
                            i32.and
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            local.get 5
                            i64.const 0
                            call $fn_33
                            br 3 (;@9;)
                          end
                          local.get 0
                          local.get 1
                          i32.const 89
                          i64.const 0
                          call $fn_59
                          i32.const 0
                          i32.lt_s
                          br_if 5 (;@6;)
                          br 2 (;@9;)
                        end
                        local.get 5
                        i32.const -2
                        i32.eq
                        if  ;; label = @11
                          local.get 0
                          call $fn_502
                          br 5 (;@6;)
                        end
                        local.get 0
                        i32.const 10711
                        i32.const 0
                        call $fn_54
                        br 4 (;@6;)
                      end
                      local.get 4
                      i32.load offset=4
                      local.get 4
                      i32.load
                      local.get 10
                      i32.sub
                      local.get 12
                      i32.shr_s
                      local.tee 5
                      local.get 7
                      i32.gt_s
                      if  ;; label = @10
                        local.get 2
                        i32.const 128
                        i32.add
                        local.get 6
                        local.get 7
                        local.get 5
                        call $fn_76
                        br_if 4 (;@6;)
                      end
                      local.get 17
                      i32.load offset=4
                      i32.const 2147483647
                      i32.and
                      if  ;; label = @10
                        local.get 0
                        local.get 2
                        i32.const 128
                        i32.add
                        i64.const 12884901888
                        local.get 6
                        local.get 5
                        i64.const 12884901888
                        i64.const 12884901888
                        local.get 28
                        local.get 4
                        local.get 11
                        call $fn_468
                        br_if 4 (;@6;)
                      end
                      local.get 10
                      i32.sub
                      local.get 12
                      i32.shr_s
                      local.set 7
                      local.get 15
                      if  ;; label = @10
                        local.get 7
                        i64.extend_i32_s
                        local.set 21
                        local.get 5
                        local.get 7
                        i32.eq
                        if  ;; label = @11
                          local.get 6
                          local.get 21
                          local.get 18
                          call $fn_309
                          i64.extend32_s
                          local.set 21
                        end
                        local.get 6
                        i32.load offset=4
                        local.set 5
                        br 2 (;@8;)
                      else
                        local.get 9
                        i32.const 32
                        i32.and
                        i32.eqz
                        br_if 1 (;@9;)
                        block  ;; label = @11
                          local.get 3
                          i32.load offset=24
                          local.tee 5
                          i64.load
                          i64.const 4294967295
                          i64.gt_u
                          br_if 0 (;@11;)
                          local.get 3
                          i32.load offset=20
                          i32.load8_u offset=51
                          i32.const 8
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          local.get 5
                          local.get 7
                          i64.extend_i32_u
                          call $fn_33
                          br 2 (;@9;)
                        end
                        local.get 0
                        local.get 1
                        i32.const 89
                        local.get 7
                        i64.extend_i32_u
                        call $fn_59
                        i32.const 0
                        i32.lt_s
                        br_if 4 (;@6;)
                      end
                    end
                  end
                  local.get 2
                  i32.const 128
                  i32.add
                  local.tee 5
                  local.get 6
                  local.get 7
                  local.get 6
                  i32.load offset=4
                  i32.const 2147483647
                  i32.and
                  call $fn_76
                  br_if 1 (;@6;)
                  local.get 0
                  local.get 29
                  call $fn_19
                  local.get 0
                  i32.load offset=16
                  local.tee 3
                  i32.const 16
                  i32.add
                  local.get 4
                  local.get 3
                  i32.load offset=4
                  call_indirect (type 0)
                  i64.const 12884901888
                  local.set 25
                  i64.const 12884901888
                  local.set 23
                  i64.const 12884901888
                  local.set 21
                  i64.const 12884901888
                  local.set 30
                  local.get 5
                  call $fn_60
                  local.tee 22
                  i64.const -4294967296
                  i64.and
                  i64.const 12884901888
                  i64.ne
                  br_if 4 (;@3;)
                end
                i64.const 25769803776
                local.set 22
                block  ;; label = @7
                  local.get 0
                  local.get 1
                  i32.const 113
                  local.get 1
                  i32.const 0
                  call $fn_24
                  local.tee 30
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.eq
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 30
                  call $fn_64
                  local.tee 30
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.eq
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 5
                  local.get 30
                  i32.wrap_i64
                  local.tee 3
                  i32.const 103
                  i32.const 0
                  call $fn_109
                  i32.const -1
                  i32.eq
                  local.tee 6
                  i32.eqz
                  if  ;; label = @8
                    i32.const 1
                    local.set 5
                    local.get 3
                    i32.const 117
                    i32.const 0
                    call $fn_109
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 3
                      i32.const 118
                      i32.const 0
                      call $fn_109
                      i32.const -1
                      i32.xor
                      i32.const 31
                      i32.shr_u
                      local.set 5
                    end
                    local.get 0
                    local.get 1
                    i32.const 89
                    i64.const 0
                    call $fn_59
                    i32.const 0
                    i32.lt_s
                    br_if 1 (;@7;)
                  end
                  local.get 27
                  i32.wrap_i64
                  local.set 7
                  i64.const 12884901888
                  local.set 24
                  i64.const 12884901888
                  local.set 21
                  block  ;; label = @8
                    block  ;; label = @9
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 0
                          local.get 1
                          local.get 27
                          call $fn_211
                          local.tee 20
                          i64.const -4294967296
                          i64.and
                          local.tee 22
                          i64.const 8589934592
                          i64.ne
                          if  ;; label = @12
                            local.get 22
                            i64.const 25769803776
                            i64.eq
                            br_if 4 (;@8;)
                            i64.const 25769803776
                            local.set 22
                            local.get 2
                            i32.load offset=96
                            br_if 4 (;@8;)
                            block  ;; label = @13
                              local.get 2
                              i32.load offset=88
                              local.tee 3
                              local.get 2
                              i32.load offset=92
                              i32.lt_s
                              if  ;; label = @14
                                local.get 2
                                i32.load offset=52
                                local.set 4
                                br 1 (;@13;)
                              end
                              local.get 3
                              local.get 3
                              i32.const 1
                              i32.shr_s
                              i32.add
                              i32.const 31
                              i32.add
                              i32.const -17
                              i32.and
                              local.tee 9
                              i32.const 3
                              i32.shl
                              local.set 3
                              local.get 2
                              i32.load offset=48
                              local.set 4
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 8
                                  local.get 2
                                  i32.load offset=52
                                  local.tee 10
                                  i32.eq
                                  if  ;; label = @16
                                    local.get 4
                                    i32.const 0
                                    local.get 3
                                    local.get 2
                                    i32.const 128
                                    i32.add
                                    call $fn_195
                                    local.tee 4
                                    i32.eqz
                                    br_if 1 (;@15;)
                                    local.get 4
                                    local.get 8
                                    i64.load offset=24
                                    i64.store offset=24
                                    local.get 4
                                    local.get 8
                                    i64.load offset=16
                                    i64.store offset=16
                                    local.get 4
                                    local.get 8
                                    i64.load offset=8
                                    i64.store offset=8
                                    local.get 4
                                    local.get 8
                                    i64.load
                                    i64.store
                                    br 2 (;@14;)
                                  end
                                  local.get 4
                                  local.get 10
                                  local.get 3
                                  local.get 2
                                  i32.const 128
                                  i32.add
                                  call $fn_195
                                  local.tee 4
                                  br_if 1 (;@14;)
                                end
                                local.get 2
                                i32.const 48
                                i32.add
                                call $fn_616
                                local.get 2
                                i32.load offset=48
                                local.get 20
                                call $fn_19
                                local.get 2
                                i32.const -1
                                i32.store offset=96
                                br 6 (;@8;)
                              end
                              local.get 2
                              local.get 4
                              i32.store offset=52
                              local.get 2
                              local.get 2
                              i32.load offset=128
                              i32.const 3
                              i32.shr_u
                              local.get 9
                              i32.add
                              i32.store offset=92
                              local.get 2
                              i32.load offset=88
                              local.set 3
                            end
                            local.get 2
                            local.get 3
                            i32.const 1
                            i32.add
                            i32.store offset=88
                            local.get 4
                            local.get 3
                            i32.const 3
                            i32.shl
                            i32.add
                            local.get 20
                            i64.store
                            local.get 6
                            i32.eqz
                            br_if 1 (;@11;)
                            i64.const 12884901888
                            local.set 21
                          end
                          i32.const 0
                          local.set 4
                          i32.const 0
                          local.set 3
                          i64.const 12884901888
                          local.set 25
                          i64.const 12884901888
                          local.set 23
                          loop  ;; label = @12
                            local.get 2
                            i32.load offset=88
                            local.get 3
                            i32.gt_s
                            if  ;; label = @13
                              local.get 0
                              local.get 2
                              i32.const 44
                              i32.add
                              local.get 2
                              i32.load offset=52
                              local.get 3
                              i32.const 3
                              i32.shl
                              i32.add
                              i64.load
                              local.tee 31
                              call $fn_219
                              i32.const 0
                              i32.lt_s
                              br_if 4 (;@9;)
                              local.get 0
                              local.get 21
                              call $fn_19
                              i64.const 25769803776
                              local.set 22
                              local.get 0
                              local.get 0
                              local.get 31
                              i64.const 0
                              call $fn_80
                              call $fn_64
                              local.tee 21
                              i64.const -4294967296
                              i64.and
                              i64.const 25769803776
                              i64.eq
                              br_if 10 (;@3;)
                              local.get 0
                              local.get 2
                              i32.const 32
                              i32.add
                              local.get 0
                              local.get 31
                              i32.const 91
                              local.get 31
                              i32.const 0
                              call $fn_24
                              call $fn_174
                              br_if 10 (;@3;)
                              block  ;; label = @14
                                local.get 2
                                i64.load offset=32
                                local.tee 20
                                local.get 7
                                i64.load32_u offset=4
                                i64.const 2147483647
                                i64.and
                                local.tee 22
                                i64.le_s
                                if  ;; label = @15
                                  local.get 20
                                  i64.const 0
                                  i64.ge_s
                                  br_if 1 (;@14;)
                                  i64.const 0
                                  local.set 22
                                end
                                local.get 2
                                local.get 22
                                i64.store offset=32
                                local.get 22
                                local.set 20
                              end
                              local.get 0
                              local.get 23
                              call $fn_19
                              i64.const 25769803776
                              local.set 22
                              local.get 0
                              call $fn_66
                              local.tee 23
                              i64.const 25769803776
                              i64.eq
                              if  ;; label = @14
                                i64.const 25769803776
                                local.set 23
                                br 11 (;@3;)
                              end
                              local.get 21
                              i64.const -38654705664
                              i64.ge_u
                              if  ;; label = @14
                                local.get 21
                                i32.wrap_i64
                                local.tee 6
                                local.get 6
                                i32.load
                                i32.const 1
                                i32.add
                                i32.store
                              end
                              local.get 0
                              local.get 23
                              i64.const 0
                              local.get 21
                              i32.const 16391
                              call $fn_160
                              i32.const 0
                              i32.lt_s
                              br_if 10 (;@3;)
                              i32.const 1
                              local.get 2
                              i32.load offset=44
                              local.tee 6
                              local.get 6
                              i32.const 1
                              i32.le_u
                              select
                              local.tee 6
                              i64.extend_i32_u
                              local.set 33
                              i64.const 1
                              local.set 1
                              loop  ;; label = @14
                                local.get 1
                                local.get 33
                                i64.ne
                                if  ;; label = @15
                                  local.get 0
                                  local.get 31
                                  local.get 1
                                  call $via_QTS_Dump_114
                                  local.tee 26
                                  i64.const -4294967296
                                  i64.and
                                  local.tee 29
                                  i64.const 12884901888
                                  i64.ne
                                  if  ;; label = @16
                                    local.get 29
                                    i64.const 25769803776
                                    i64.eq
                                    if  ;; label = @17
                                      local.get 29
                                      local.set 22
                                      br 14 (;@3;)
                                    end
                                    local.get 0
                                    local.get 26
                                    call $fn_64
                                    local.tee 26
                                    i64.const -4294967296
                                    i64.and
                                    i64.const 25769803776
                                    i64.eq
                                    br_if 7 (;@9;)
                                  end
                                  local.get 0
                                  local.get 23
                                  local.get 1
                                  local.get 26
                                  call $fn_100
                                  local.get 1
                                  i64.const 1
                                  i64.add
                                  local.set 1
                                  i32.const 0
                                  i32.ge_s
                                  br_if 1 (;@14;)
                                  br 12 (;@3;)
                                end
                              end
                              local.get 0
                              local.get 24
                              call $fn_19
                              local.get 0
                              local.get 31
                              i32.const 139
                              local.get 31
                              i32.const 0
                              call $fn_24
                              local.tee 24
                              i64.const -4294967296
                              i64.and
                              local.tee 1
                              i64.const 25769803776
                              i64.eq
                              br_if 10 (;@3;)
                              block  ;; label = @14
                                local.get 13
                                if  ;; label = @15
                                  local.get 0
                                  local.get 23
                                  local.get 33
                                  local.get 20
                                  call $fn_100
                                  i32.const 0
                                  i32.lt_s
                                  br_if 12 (;@3;)
                                  local.get 27
                                  i64.const -38654705664
                                  i64.ge_u
                                  if  ;; label = @16
                                    local.get 7
                                    local.get 7
                                    i32.load
                                    i32.const 1
                                    i32.add
                                    i32.store
                                  end
                                  local.get 0
                                  local.get 23
                                  local.get 6
                                  i32.const 1
                                  i32.add
                                  i64.extend_i32_u
                                  local.get 27
                                  call $fn_100
                                  i32.const 0
                                  i32.lt_s
                                  br_if 12 (;@3;)
                                  local.get 1
                                  i64.const 12884901888
                                  i64.ne
                                  if  ;; label = @16
                                    local.get 24
                                    i64.const -38654705664
                                    i64.ge_u
                                    if  ;; label = @17
                                      local.get 24
                                      i32.wrap_i64
                                      local.tee 5
                                      local.get 5
                                      i32.load
                                      i32.const 1
                                      i32.add
                                      i32.store
                                    end
                                    local.get 0
                                    local.get 23
                                    local.get 6
                                    i32.const 2
                                    i32.add
                                    i64.extend_i32_u
                                    local.get 24
                                    call $fn_100
                                    i32.const 0
                                    i32.lt_s
                                    br_if 13 (;@3;)
                                  end
                                  local.get 2
                                  local.get 23
                                  i64.store offset=136
                                  local.get 2
                                  i64.const 12884901888
                                  i64.store offset=128
                                  local.get 0
                                  local.get 25
                                  call $fn_19
                                  local.get 0
                                  local.get 0
                                  local.get 32
                                  local.get 0
                                  local.get 2
                                  i32.const 128
                                  i32.add
                                  i32.const 0
                                  call $fn_425
                                  call $fn_64
                                  local.set 25
                                  br 1 (;@14;)
                                end
                                i64.const 12884901888
                                local.set 26
                                local.get 1
                                i64.const 12884901888
                                i64.ne
                                if  ;; label = @15
                                  local.get 0
                                  local.get 24
                                  call $fn_38
                                  local.tee 26
                                  i64.const -4294967296
                                  i64.and
                                  i64.const 25769803776
                                  i64.eq
                                  br_if 12 (;@3;)
                                end
                                local.get 0
                                local.get 25
                                call $fn_19
                                local.get 0
                                local.get 2
                                i32.const 8
                                i32.add
                                local.tee 5
                                i32.const 0
                                call $fn_67
                                drop
                                local.get 0
                                local.get 5
                                local.get 21
                                local.get 7
                                local.get 20
                                i32.wrap_i64
                                local.get 23
                                local.get 26
                                local.get 28
                                i32.const 0
                                i32.const 0
                                call $fn_468
                                local.get 5
                                call $fn_60
                                local.set 25
                                local.get 0
                                local.get 26
                                call $fn_19
                                br_if 11 (;@3;)
                              end
                              local.get 25
                              i64.const -4294967296
                              i64.and
                              i64.const 25769803776
                              i64.eq
                              br_if 10 (;@3;)
                              local.get 4
                              i64.extend_i32_s
                              local.get 20
                              i64.le_s
                              if  ;; label = @14
                                local.get 2
                                i32.const 104
                                i32.add
                                local.tee 5
                                local.get 7
                                local.get 4
                                local.get 20
                                i32.wrap_i64
                                local.tee 4
                                call $fn_76
                                drop
                                local.get 5
                                local.get 25
                                call $fn_140
                                drop
                                local.get 21
                                i32.wrap_i64
                                i32.load offset=4
                                i32.const 2147483647
                                i32.and
                                local.get 4
                                i32.add
                                local.set 4
                              end
                              local.get 3
                              i32.const 1
                              i32.add
                              local.set 3
                              br 1 (;@12;)
                            end
                          end
                          local.get 2
                          i32.const 104
                          i32.add
                          local.tee 3
                          local.get 7
                          local.get 4
                          local.get 7
                          i32.load offset=4
                          i32.const 2147483647
                          i32.and
                          call $fn_76
                          drop
                          local.get 3
                          call $fn_60
                          local.set 22
                          br 9 (;@2;)
                        end
                        local.get 0
                        local.get 21
                        call $fn_19
                        i64.const 12884901888
                        local.set 25
                        block  ;; label = @11
                          local.get 0
                          local.get 0
                          local.get 20
                          i64.const 0
                          call $fn_80
                          call $fn_64
                          local.tee 21
                          i64.const -4294967296
                          i64.and
                          local.tee 20
                          i64.const -30064771072
                          i64.ne
                          if  ;; label = @12
                            local.get 20
                            i64.const 25769803776
                            i64.ne
                            br_if 2 (;@10;)
                            local.get 20
                            local.set 22
                            br 1 (;@11;)
                          end
                          local.get 21
                          i32.wrap_i64
                          i32.load offset=4
                          i32.const 2147483647
                          i32.and
                          br_if 1 (;@10;)
                          local.get 0
                          local.get 2
                          i32.const 128
                          i32.add
                          local.get 0
                          local.get 1
                          i32.const 89
                          local.get 1
                          i32.const 0
                          call $fn_24
                          call $fn_174
                          i32.const 0
                          i32.lt_s
                          br_if 0 (;@11;)
                          local.get 0
                          local.get 1
                          i32.const 89
                          block (result i64)  ;; label = @12
                            local.get 7
                            local.get 2
                            i64.load offset=128
                            local.get 5
                            call $fn_309
                            local.tee 20
                            i64.const 2147483648
                            i64.add
                            i64.const 4294967295
                            i64.le_u
                            if  ;; label = @13
                              local.get 20
                              i64.const 4294967295
                              i64.and
                              br 1 (;@12;)
                            end
                            i64.const -42949672960
                            local.get 20
                            f64.convert_i64_s
                            i64.reinterpret_f64
                            local.tee 20
                            i64.const 9221120279990763520
                            i64.sub
                            local.get 20
                            i64.const 9223372036854775807
                            i64.and
                            i64.const 9218868437227405312
                            i64.gt_u
                            select
                          end
                          call $fn_59
                          i32.const 0
                          i32.ge_s
                          br_if 1 (;@10;)
                        end
                      end
                      i64.const 12884901888
                      local.set 23
                      br 6 (;@3;)
                    end
                    i64.const 25769803776
                    local.set 22
                    br 5 (;@3;)
                  end
                  i64.const 12884901888
                  local.set 25
                  i64.const 12884901888
                  local.set 23
                  br 4 (;@3;)
                end
                i64.const 12884901888
                local.set 24
                i64.const 12884901888
                local.set 25
                i64.const 12884901888
                local.set 23
                i64.const 12884901888
                local.set 21
                br 3 (;@3;)
              end
              local.get 0
              local.get 29
              call $fn_19
              local.get 0
              i32.load offset=16
              local.tee 3
              i32.const 16
              i32.add
              local.get 4
              local.get 3
              i32.load offset=4
              call_indirect (type 0)
              local.get 2
              i32.load offset=128
              i32.load offset=16
              local.tee 3
              i32.const 16
              i32.add
              local.get 2
              i32.load offset=132
              local.get 3
              i32.load offset=4
              call_indirect (type 0)
            end
            i64.const 12884901888
            local.set 25
            i64.const 12884901888
            local.set 23
            i64.const 12884901888
          end
          local.set 21
          i64.const 12884901888
          local.set 30
        end
        local.get 2
        i32.load offset=104
        i32.load offset=16
        local.tee 3
        i32.const 16
        i32.add
        local.get 2
        i32.load offset=108
        local.get 3
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 2
      i32.const 48
      i32.add
      call $fn_616
      local.get 0
      local.get 28
      call $fn_19
      local.get 0
      local.get 21
      call $fn_19
      local.get 0
      local.get 30
      call $fn_19
      local.get 0
      local.get 23
      call $fn_19
      local.get 0
      local.get 25
      call $fn_19
      local.get 0
      local.get 24
      call $fn_19
      local.get 0
      local.get 27
      call $fn_19
    end
    local.get 2
    i32.const 176
    i32.add
    global.set 0
    local.get 22)
  ;; Function 878
  ;; Initial table slot: 182
  (func $fn_878 (type 2) (param i32 i64 i32 i32) (result i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    block (result i64)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i64.const -4294967297
        i64.le_u
        if  ;; label = @3
          local.get 0
          call $fn_37
          br 1 (;@2;)
        end
        local.get 0
        local.get 2
        i32.const 8
        i32.add
        local.tee 3
        i32.const 0
        call $fn_67
        drop
        local.get 3
        i32.const 47
        call $fn_53
        drop
        block  ;; label = @3
          local.get 3
          local.get 0
          local.get 1
          i32.const 112
          local.get 1
          i32.const 0
          call $fn_24
          call $via_QTS_Dump_173
          br_if 0 (;@3;)
          local.get 3
          i32.const 47
          call $fn_53
          drop
          local.get 3
          local.get 0
          local.get 1
          i32.const 113
          local.get 1
          i32.const 0
          call $fn_24
          call $via_QTS_Dump_173
          br_if 0 (;@3;)
          local.get 3
          call $fn_60
          br 2 (;@1;)
        end
        local.get 2
        i32.load offset=8
        i32.load offset=16
        local.tee 0
        i32.const 16
        i32.add
        local.get 2
        i32.load offset=12
        local.get 0
        i32.load offset=4
        call_indirect (type 0)
      end
      i64.const 25769803776
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 879
  ;; Initial table slot: 181
  (func $fn_879 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64)
    i64.const 25769803776
    local.set 4
    local.get 0
    local.get 1
    local.get 3
    i64.load
    call $fn_211
    local.tee 1
    i64.const -4294967296
    i64.and
    local.tee 5
    i64.const 25769803776
    i64.ne
    if (result i64)  ;; label = @1
      local.get 0
      local.get 1
      call $fn_19
      local.get 5
      i64.const 8589934592
      i64.ne
      i64.extend_i32_u
      i64.const 4294967296
      i64.or
    else
      i64.const 25769803776
    end)
