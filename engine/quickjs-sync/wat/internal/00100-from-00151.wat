  ;; Function 151
  (func $fn_151 (type 51) (param i64 i32)
    local.get 0
    i64.const -4294967296
    i64.and
    i64.const -30064771072
    i64.eq
    if  ;; label = @1
      local.get 0
      i32.wrap_i64
      local.get 1
      call $fn_578
    end)
  ;; Function 152
  (func $fn_152 (type 4) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=280
      local.tee 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=268
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=256
      local.get 2
      i32.add
      i32.load8_u
      local.set 1
    end
    local.get 1)
  ;; Function 153
  (func $fn_153 (type 14) (param i32 i32 i64) (result i32)
    (local i32 i64)
    local.get 1
    i32.load offset=16
    local.get 2
    local.get 1
    i32.load offset=20
    call $fn_320
    i32.const 2
    i32.shl
    i32.add
    local.set 3
    loop  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load
        local.tee 3
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 3
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 3
          i32.load8_u offset=4
          br_if 0 (;@3;)
          local.get 1
          i32.load
          i32.eqz
          local.get 3
          i64.load offset=24
          local.tee 4
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.eq
          i32.or
          i32.eqz
          if  ;; label = @4
            local.get 4
            i32.wrap_i64
            i32.load
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 4
          local.get 2
          call $via_QTS_IsEqual_553
          br_if 1 (;@2;)
        end
        local.get 3
        i32.const 16
        i32.add
        local.set 3
        br 1 (;@1;)
      end
    end
    local.get 3)
  ;; Function 154
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_154 (type 56) (param i32 i64 i64 i64) (result i32)
    (local i32 i32)
    local.get 2
    i64.const 2147483647
    i64.le_u
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      i32.const 16384
      call $fn_248
      return
    end
    local.get 0
    local.get 2
    call $via_QTS_Dump_389
    local.tee 4
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 3
      call $fn_19
      i32.const -1
      return
    end
    local.get 0
    local.get 1
    local.get 4
    local.get 3
    call $fn_59
    local.get 0
    local.get 4
    call $fn_25)
  ;; Function 155
  (func $fn_155 (type 10) (param i32 i64)
    (local i32 i32 i32 i64)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i64.const 32
            i64.shr_u
            local.tee 5
            i64.const 4294967288
            i64.ne
            if  ;; label = @5
              local.get 5
              i32.wrap_i64
              i32.const -1
              i32.ne
              br_if 2 (;@3;)
              local.get 1
              i32.wrap_i64
              local.tee 2
              i32.load offset=16
              local.tee 3
              i32.eqz
              br_if 3 (;@2;)
              local.get 2
              local.get 3
              i32.const 1
              i32.sub
              local.tee 3
              i32.store offset=16
              local.get 3
              br_if 2 (;@3;)
              local.get 2
              i32.load
              br_if 2 (;@3;)
              local.get 2
              i32.load8_u offset=4
              i32.const 16
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 1
            i32.wrap_i64
            local.tee 2
            i32.load offset=8
            local.tee 3
            i32.const 1073741823
            i32.and
            local.tee 4
            i32.eqz
            br_if 3 (;@1;)
            local.get 2
            local.get 4
            i32.const 1
            i32.sub
            local.tee 4
            local.get 3
            i32.const -1073741824
            i32.and
            i32.or
            i32.store offset=8
            local.get 4
            br_if 1 (;@3;)
            local.get 2
            i32.load
            br_if 1 (;@3;)
          end
          local.get 0
          i32.const 16
          i32.add
          local.get 2
          local.get 0
          i32.load offset=4
          call_indirect (type 0)
        end
        return
      end
      i32.const 21938
      i32.const 18527
      i32.const 50696
      i32.const 15918
      call $host_b
      unreachable
    end
    i32.const 21975
    i32.const 18527
    i32.const 50707
    i32.const 15918
    call $host_b
    unreachable)
  ;; Function 156
  (func $fn_156 (type 11) (param i32 i64) (result i32)
    (local i32 i32)
    local.get 1
    i64.const -4294967296
    i64.lt_u
    if  ;; label = @1
      i32.const 0
      return
    end
    block  ;; label = @1
      local.get 1
      i32.wrap_i64
      local.tee 2
      i32.load16_u offset=4
      local.tee 3
      i32.const 1024
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      i32.load offset=68
      local.get 2
      i32.load16_u offset=6
      i32.const 24
      i32.mul
      i32.add
      i32.load offset=20
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=36
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      call_indirect (type 11)
      return
    end
    local.get 3
    i32.const 8
    i32.shr_u
    i32.const 1
    i32.and)
  ;; Function 157
  ;; Direct call path from QTS_RuntimeDumpMemoryUsage
  ;; Direct callers in the API: QTS_RuntimeDumpMemoryUsage
  (func $via_QTS_RuntimeDumpMemoryUsage_157 (type 6) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 2
    i32.store offset=12
    local.get 0
    local.get 1
    local.get 2
    i32.const 0
    i32.const 0
    call $fn_559
    drop
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 158
  (func $fn_158 (type 14) (param i32 i32 i64) (result i32)
    (local i32)
    block (result i32)  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              i32.const 8
              local.get 2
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
              br_table 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 1 (;@4;) 2 (;@3;)
            end
            local.get 2
            i32.wrap_i64
            local.set 3
            i32.const 0
            br 3 (;@1;)
          end
          local.get 2
          i64.const 9221120279990763520
          i64.add
          local.tee 2
          i64.const 52
          i64.shr_u
          i32.wrap_i64
          i32.const 2047
          i32.and
          local.tee 3
          i32.const 1053
          i32.le_u
          if  ;; label = @4
            local.get 2
            f64.reinterpret_i64
            i32.trunc_sat_f64_s
            local.set 3
            i32.const 0
            br 3 (;@1;)
          end
          local.get 3
          i32.const 1106
          i32.gt_u
          if  ;; label = @4
            i32.const 0
            local.set 3
            i32.const 0
            br 3 (;@1;)
          end
          i32.const 0
          local.get 2
          i64.const 4503599627370495
          i64.and
          i64.const 4503599627370496
          i64.or
          local.get 3
          i32.const 1043
          i32.sub
          i64.extend_i32_u
          i64.shl
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.tee 3
          i32.sub
          local.get 3
          local.get 2
          i64.const 0
          i64.lt_s
          select
          local.set 3
          i32.const 0
          br 2 (;@1;)
        end
        local.get 0
        local.get 2
        call $fn_134
        local.tee 2
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.ne
        br_if 0 (;@2;)
      end
      i32.const 0
      local.set 3
      i32.const -1
    end
    local.get 1
    local.get 3
    i32.store)
  ;; Function 159
  (func $fn_159 (type 59) (param i64 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.wrap_i64
      local.tee 3
      i32.load16_u offset=6
      i32.const 2
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=5
      i32.const 8
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.load offset=40
      i32.store
      local.get 1
      local.get 3
      i32.load offset=36
      i32.store
      i32.const 1
      local.set 4
    end
    local.get 4)
  ;; Function 160
  (func $fn_160 (type 40) (param i32 i64 i64 i64 i32) (result i32)
    (local i32)
    local.get 0
    local.get 2
    call $fn_49
    local.set 5
    local.get 0
    local.get 2
    call $fn_19
    local.get 5
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 3
      call $fn_19
      i32.const -1
      return
    end
    local.get 0
    local.get 1
    local.get 5
    local.get 3
    local.get 4
    call $fn_30
    local.get 0
    local.get 5
    call $fn_25)
  ;; Function 161
  (func $fn_161 (type 45) (param i32 i64 i32 i64 i64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      i64.const 32
                      i64.shr_u
                      local.tee 13
                      i64.const 4294967295
                      i64.ne
                      if  ;; label = @10
                        local.get 1
                        i64.const -4294967296
                        i64.ge_u
                        if  ;; label = @11
                          local.get 1
                          i32.wrap_i64
                          local.set 7
                          br 2 (;@9;)
                        end
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 13
                              i32.wrap_i64
                              i32.const 2
                              i32.sub
                              br_table 0 (;@13;) 1 (;@12;) 2 (;@11;)
                            end
                            local.get 0
                            local.get 3
                            call $fn_19
                            local.get 0
                            local.get 2
                            i32.const 12203
                            call $fn_148
                            br 10 (;@2;)
                          end
                          local.get 0
                          local.get 3
                          call $fn_19
                          local.get 0
                          local.get 2
                          i32.const 18038
                          call $fn_148
                          br 9 (;@2;)
                        end
                        local.get 0
                        local.get 1
                        call $fn_538
                        i32.wrap_i64
                        local.set 7
                        br 1 (;@9;)
                      end
                      local.get 4
                      i32.wrap_i64
                      local.tee 8
                      local.get 1
                      i32.wrap_i64
                      local.tee 7
                      i32.ne
                      br_if 1 (;@8;)
                      block  ;; label = @10
                        block  ;; label = @11
                          loop  ;; label = @12
                            local.get 7
                            i32.load offset=20
                            local.tee 6
                            i32.const 48
                            i32.add
                            local.set 11
                            local.get 6
                            local.get 6
                            i32.load offset=24
                            local.get 2
                            i32.and
                            i32.const -1
                            i32.xor
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.load
                            local.set 6
                            loop  ;; label = @13
                              local.get 6
                              i32.eqz
                              br_if 3 (;@10;)
                              local.get 2
                              local.get 11
                              local.get 6
                              i32.const 1
                              i32.sub
                              i32.const 3
                              i32.shl
                              local.tee 6
                              i32.add
                              local.tee 10
                              i32.load offset=4
                              i32.ne
                              if  ;; label = @14
                                local.get 10
                                i32.load
                                i32.const 67108863
                                i32.and
                                local.set 6
                                br 1 (;@13;)
                              end
                            end
                            local.get 7
                            i32.load offset=24
                            local.get 6
                            i32.add
                            local.set 6
                            local.get 10
                            i32.load
                            local.tee 11
                            i32.const -402653184
                            i32.and
                            i32.const 134217728
                            i32.eq
                            if  ;; label = @13
                              local.get 0
                              local.get 6
                              local.get 3
                              call $fn_33
                              br 9 (;@4;)
                            end
                            block  ;; label = @13
                              local.get 11
                              i32.const 536870912
                              i32.and
                              if  ;; label = @14
                                local.get 8
                                i32.load16_u offset=6
                                i32.const 2
                                i32.ne
                                br_if 1 (;@13;)
                                local.get 2
                                i32.const 50
                                i32.ne
                                br_if 3 (;@11;)
                                local.get 0
                                local.get 8
                                local.get 3
                                local.get 5
                                call $fn_726
                                local.set 6
                                br 13 (;@1;)
                              end
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 11
                                    i32.const 30
                                    i32.shr_u
                                    i32.const 1
                                    i32.sub
                                    br_table 0 (;@16;) 1 (;@15;) 2 (;@14;) 10 (;@6;)
                                  end
                                  local.get 0
                                  local.get 6
                                  i32.load offset=4
                                  local.get 4
                                  local.get 3
                                  local.get 5
                                  call $fn_525
                                  local.set 6
                                  br 14 (;@1;)
                                end
                                local.get 8
                                i32.load16_u offset=6
                                i32.const 11
                                i32.eq
                                br_if 8 (;@6;)
                                local.get 6
                                i32.load
                                local.tee 6
                                i32.load8_u offset=7
                                br_if 8 (;@6;)
                                local.get 0
                                local.get 6
                                i32.load offset=16
                                local.get 3
                                call $fn_33
                                br 10 (;@4;)
                              end
                              local.get 0
                              local.get 8
                              local.get 2
                              local.get 6
                              local.get 10
                              call $fn_250
                              i32.eqz
                              br_if 1 (;@12;)
                              br 10 (;@3;)
                            end
                          end
                          i32.const 19156
                          i32.const 18527
                          i32.const 9294
                          i32.const 12556
                          call $host_b
                          unreachable
                        end
                        i32.const 12808
                        i32.const 18527
                        i32.const 9295
                        i32.const 12556
                        call $host_b
                        unreachable
                      end
                      i32.const 0
                      br 2 (;@7;)
                    end
                    i32.const 1
                    br 1 (;@7;)
                  end
                  i32.const 2
                end
                local.set 6
                loop  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 6
                              br_table 0 (;@13;) 1 (;@12;) 2 (;@11;)
                            end
                            block  ;; label = @13
                              local.get 7
                              i32.load16_u offset=4
                              local.tee 6
                              i32.const 1024
                              i32.and
                              i32.eqz
                              br_if 0 (;@13;)
                              block  ;; label = @14
                                local.get 6
                                i32.const 2048
                                i32.and
                                if  ;; label = @15
                                  local.get 2
                                  i32.const 0
                                  i32.lt_s
                                  if  ;; label = @16
                                    local.get 2
                                    i32.const 2147483647
                                    i32.and
                                    local.tee 6
                                    local.get 7
                                    i32.load offset=40
                                    i32.ge_u
                                    br_if 2 (;@14;)
                                    local.get 7
                                    local.get 8
                                    i32.ne
                                    br_if 6 (;@10;)
                                    local.get 0
                                    local.get 4
                                    local.get 6
                                    i64.extend_i32_u
                                    local.get 3
                                    local.get 5
                                    call $fn_248
                                    local.set 6
                                    br 15 (;@1;)
                                  end
                                  local.get 7
                                  i32.load16_u offset=6
                                  i32.const 21
                                  i32.sub
                                  i32.const 65535
                                  i32.and
                                  i32.const 11
                                  i32.gt_u
                                  br_if 2 (;@13;)
                                  local.get 0
                                  local.get 2
                                  call $fn_427
                                  local.tee 10
                                  i32.eqz
                                  br_if 2 (;@13;)
                                  i32.const -1
                                  local.set 6
                                  local.get 10
                                  i32.const 0
                                  i32.lt_s
                                  br_if 6 (;@9;)
                                  br 10 (;@5;)
                                end
                                local.get 0
                                i32.load offset=16
                                i32.load offset=68
                                local.get 7
                                i32.load16_u offset=6
                                i32.const 24
                                i32.mul
                                i32.add
                                i32.load offset=20
                                local.tee 6
                                i32.eqz
                                br_if 1 (;@13;)
                                local.get 6
                                i32.load offset=24
                                local.tee 10
                                if  ;; label = @15
                                  local.get 7
                                  local.get 7
                                  i32.load
                                  i32.const 1
                                  i32.add
                                  i32.store
                                  local.get 0
                                  local.get 7
                                  i64.extend_i32_u
                                  i64.const -4294967296
                                  i64.or
                                  local.tee 1
                                  local.get 2
                                  local.get 3
                                  local.get 4
                                  local.get 5
                                  local.get 10
                                  call_indirect (type 45)
                                  local.set 6
                                  local.get 0
                                  local.get 1
                                  call $fn_19
                                  br 6 (;@9;)
                                end
                                local.get 6
                                i32.load
                                local.tee 6
                                i32.eqz
                                br_if 1 (;@13;)
                                local.get 7
                                local.get 7
                                i32.load
                                i32.const 1
                                i32.add
                                i32.store
                                local.get 0
                                local.get 9
                                i32.const 16
                                i32.add
                                local.get 7
                                i64.extend_i32_u
                                i64.const -4294967296
                                i64.or
                                local.tee 13
                                local.get 2
                                local.get 6
                                call_indirect (type 24)
                                local.set 6
                                local.get 0
                                local.get 13
                                call $fn_19
                                local.get 6
                                i32.const 0
                                i32.lt_s
                                br_if 5 (;@9;)
                                local.get 6
                                i32.eqz
                                br_if 1 (;@13;)
                                local.get 9
                                i32.load8_u offset=16
                                i32.const 16
                                i32.and
                                if  ;; label = @15
                                  local.get 0
                                  local.get 9
                                  i64.load offset=40
                                  local.tee 1
                                  i32.wrap_i64
                                  i32.const 0
                                  local.get 1
                                  i64.const -4294967296
                                  i64.and
                                  i64.const 12884901888
                                  i64.ne
                                  select
                                  local.get 4
                                  local.get 3
                                  local.get 5
                                  call $fn_525
                                  local.set 6
                                  local.get 0
                                  local.get 9
                                  i64.load offset=32
                                  call $fn_19
                                  local.get 0
                                  local.get 9
                                  i64.load offset=40
                                  call $fn_19
                                  br 14 (;@1;)
                                end
                                local.get 0
                                local.get 9
                                i64.load offset=24
                                call $fn_19
                                local.get 9
                                i32.load8_u offset=16
                                i32.const 2
                                i32.and
                                i32.eqz
                                br_if 8 (;@6;)
                                local.get 7
                                local.get 8
                                i32.ne
                                br_if 4 (;@10;)
                                local.get 0
                                local.get 4
                                local.get 2
                                local.get 3
                                i64.const 12884901888
                                i64.const 12884901888
                                i32.const 8192
                                call $fn_120
                                local.set 6
                                br 5 (;@9;)
                              end
                              local.get 7
                              i32.load16_u offset=6
                              i32.const 21
                              i32.sub
                              i32.const 65535
                              i32.and
                              i32.const 12
                              i32.lt_u
                              br_if 8 (;@5;)
                            end
                            local.get 7
                            i32.load offset=20
                            i32.load offset=44
                            local.set 7
                            i32.const 1
                            local.set 6
                            br 5 (;@7;)
                          end
                          local.get 7
                          i32.eqz
                          br_if 1 (;@10;)
                          i32.const 2
                          local.set 6
                          br 4 (;@7;)
                        end
                        loop  ;; label = @11
                          local.get 7
                          i32.load offset=20
                          local.tee 6
                          i32.const 48
                          i32.add
                          local.set 10
                          local.get 6
                          local.get 6
                          i32.load offset=24
                          local.get 2
                          i32.and
                          i32.const -1
                          i32.xor
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.set 6
                          loop  ;; label = @12
                            local.get 6
                            i32.eqz
                            br_if 4 (;@8;)
                            local.get 2
                            local.get 10
                            local.get 6
                            i32.const 1
                            i32.sub
                            i32.const 3
                            i32.shl
                            local.tee 11
                            i32.add
                            local.tee 6
                            i32.load offset=4
                            i32.ne
                            if  ;; label = @13
                              local.get 6
                              i32.load
                              i32.const 67108863
                              i32.and
                              local.set 6
                              br 1 (;@12;)
                            end
                          end
                          local.get 7
                          i32.load offset=24
                          local.get 11
                          i32.add
                          local.set 10
                          block  ;; label = @12
                            local.get 6
                            i32.load
                            local.tee 11
                            i32.const 26
                            i32.shr_u
                            i32.const 48
                            i32.and
                            local.tee 12
                            i32.const 48
                            i32.ne
                            if  ;; label = @13
                              local.get 12
                              i32.const 16
                              i32.ne
                              br_if 1 (;@12;)
                              local.get 0
                              local.get 10
                              i32.load offset=4
                              local.get 4
                              local.get 3
                              local.get 5
                              call $fn_525
                              local.set 6
                              br 12 (;@1;)
                            end
                            local.get 0
                            local.get 7
                            local.get 2
                            local.get 10
                            local.get 6
                            call $fn_250
                            br_if 10 (;@2;)
                            br 1 (;@11;)
                          end
                        end
                        local.get 11
                        i32.const 134217728
                        i32.and
                        i32.eqz
                        br_if 4 (;@6;)
                      end
                      local.get 8
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        local.get 3
                        call $fn_19
                        local.get 0
                        local.get 5
                        i32.const 6686
                        call $fn_135
                        local.set 6
                        br 9 (;@1;)
                      end
                      local.get 8
                      i32.load16_u offset=4
                      local.tee 6
                      i32.const 256
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        local.get 3
                        call $fn_19
                        local.get 0
                        local.get 5
                        i32.const 15456
                        call $fn_135
                        local.set 6
                        br 9 (;@1;)
                      end
                      block  ;; label = @10
                        local.get 1
                        i32.wrap_i64
                        local.get 8
                        i32.eq
                        if  ;; label = @11
                          local.get 8
                          i32.load16_u offset=6
                          local.set 7
                          local.get 6
                          i32.const 1024
                          i32.and
                          if  ;; label = @12
                            local.get 6
                            i32.const 2048
                            i32.and
                            i32.eqz
                            local.get 2
                            i32.const 0
                            i32.ge_s
                            i32.or
                            local.get 7
                            i32.const 2
                            i32.ne
                            i32.or
                            br_if 2 (;@10;)
                            local.get 8
                            i32.load offset=40
                            local.get 2
                            i32.const 2147483647
                            i32.and
                            i32.ne
                            br_if 2 (;@10;)
                            local.get 0
                            local.get 8
                            local.get 3
                            local.get 5
                            call $fn_524
                            local.set 6
                            br 11 (;@1;)
                          end
                          local.get 7
                          i32.const 49
                          i32.eq
                          br_if 1 (;@10;)
                          local.get 0
                          local.get 8
                          local.get 2
                          i32.const 7
                          call $fn_126
                          local.tee 2
                          i32.eqz
                          br_if 8 (;@3;)
                          local.get 2
                          local.get 3
                          i64.store
                          br 7 (;@4;)
                        end
                        local.get 0
                        local.get 9
                        i32.const 16
                        i32.add
                        local.get 8
                        local.get 2
                        call $fn_74
                        local.tee 6
                        i32.const 0
                        i32.lt_s
                        br_if 1 (;@9;)
                        local.get 6
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 9
                        i32.load8_u offset=16
                        i32.const 16
                        i32.and
                        if  ;; label = @11
                          local.get 0
                          local.get 9
                          i64.load offset=32
                          call $fn_19
                          local.get 0
                          local.get 9
                          i64.load offset=40
                          call $fn_19
                          local.get 0
                          local.get 3
                          call $fn_19
                          local.get 0
                          local.get 5
                          i32.const 11876
                          call $fn_135
                          local.set 6
                          br 10 (;@1;)
                        end
                        local.get 0
                        local.get 9
                        i64.load offset=24
                        call $fn_19
                        local.get 9
                        i32.load8_u offset=16
                        i32.const 2
                        i32.and
                        i32.eqz
                        br_if 4 (;@6;)
                        local.get 8
                        i32.load16_u offset=6
                        i32.const 11
                        i32.eq
                        br_if 4 (;@6;)
                        local.get 0
                        local.get 4
                        local.get 2
                        local.get 3
                        i64.const 12884901888
                        i64.const 12884901888
                        i32.const 8192
                        call $fn_120
                        local.set 6
                        br 1 (;@9;)
                      end
                      local.get 0
                      local.get 8
                      local.get 2
                      local.get 3
                      i64.const 12884901888
                      i64.const 12884901888
                      local.get 5
                      i32.const 9991
                      i32.or
                      call $fn_725
                      local.set 6
                    end
                    local.get 0
                    local.get 3
                    call $fn_19
                    br 7 (;@1;)
                  end
                  i32.const 0
                  local.set 6
                  br 0 (;@7;)
                end
                unreachable
              end
              local.get 0
              local.get 3
              call $fn_19
              local.get 0
              local.get 5
              local.get 2
              call $fn_417
              local.set 6
              br 4 (;@1;)
            end
            local.get 7
            local.get 8
            i32.eq
            if  ;; label = @5
              local.get 7
              i32.load16_u offset=6
              i32.const 65534
              i32.and
              i32.const 28
              i32.eq
              if  ;; label = @6
                local.get 0
                local.get 9
                i32.const 8
                i32.add
                local.get 3
                call $fn_523
                i32.eqz
                br_if 2 (;@4;)
                br 4 (;@2;)
              end
              local.get 0
              local.get 0
              local.get 3
              call $fn_134
              local.tee 1
              call $fn_19
              local.get 1
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 3 (;@2;)
              br 1 (;@4;)
            end
            local.get 0
            local.get 3
            call $fn_19
          end
          i32.const 1
          local.set 6
          br 2 (;@1;)
        end
        local.get 0
        local.get 3
        call $fn_19
      end
      i32.const -1
      local.set 6
    end
    local.get 9
    i32.const 48
    i32.add
    global.set 0
    local.get 6)
  ;; Function 162
  ;; Direct callers in the API: QTS_IsEqual
  (func $fn_162 (type 37) (param i32 i64 i64 i32) (result i32)
    (local i32 i32 i32 i32 f64 f64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    i32.const 8
    local.get 2
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    local.tee 4
    local.get 4
    i32.const 8
    i32.sub
    i32.const -17
    i32.lt_u
    select
    local.set 5
    i32.const 0
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block (result f64)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          i32.const 8
                          local.get 1
                          i64.const 32
                          i64.shr_u
                          i32.wrap_i64
                          local.tee 7
                          local.get 7
                          i32.const 8
                          i32.sub
                          i32.const -17
                          i32.lt_u
                          select
                          local.tee 7
                          i32.const 9
                          i32.add
                          br_table 8 (;@3;) 3 (;@8;) 2 (;@9;) 2 (;@9;) 9 (;@2;) 9 (;@2;) 9 (;@2;) 9 (;@2;) 4 (;@7;) 5 (;@6;) 0 (;@11;) 1 (;@10;) 1 (;@10;) 9 (;@2;) 9 (;@2;) 9 (;@2;) 8 (;@3;) 6 (;@5;) 9 (;@2;)
                        end
                        local.get 5
                        i32.const 1
                        i32.ne
                        br_if 8 (;@2;)
                        local.get 1
                        i32.wrap_i64
                        local.get 2
                        i32.wrap_i64
                        i32.eq
                        local.set 4
                        br 9 (;@1;)
                      end
                      local.get 5
                      local.get 7
                      i32.eq
                      local.set 4
                      br 7 (;@2;)
                    end
                    local.get 5
                    i32.const 5
                    i32.add
                    i32.const -2
                    i32.lt_u
                    br_if 6 (;@2;)
                    local.get 7
                    i32.const -7
                    i32.ne
                    local.get 5
                    i32.const -7
                    i32.ne
                    i32.or
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i32.wrap_i64
                      local.get 2
                      i32.wrap_i64
                      call $fn_710
                      local.set 4
                      br 7 (;@2;)
                    end
                    local.get 1
                    local.get 2
                    i32.const 1
                    call $fn_714
                    i32.eqz
                    local.set 4
                    br 6 (;@2;)
                  end
                  local.get 1
                  i32.wrap_i64
                  local.get 2
                  i32.wrap_i64
                  i32.eq
                  local.get 5
                  i32.const -8
                  i32.eq
                  i32.and
                  local.set 4
                  br 5 (;@2;)
                end
                local.get 5
                i32.const -1
                i32.ne
                br_if 4 (;@2;)
                local.get 1
                i32.wrap_i64
                local.get 2
                i32.wrap_i64
                i32.eq
                local.set 4
                br 4 (;@2;)
              end
              local.get 1
              i32.wrap_i64
              f64.convert_i32_s
              local.set 8
              local.get 5
              i32.const 8
              i32.ne
              if  ;; label = @6
                local.get 5
                br_if 4 (;@2;)
                local.get 2
                i32.wrap_i64
                f64.convert_i32_s
                br 2 (;@4;)
              end
              local.get 2
              i64.const 9221120279990763520
              i64.add
              f64.reinterpret_i64
              br 1 (;@4;)
            end
            local.get 1
            i64.const 9221120279990763520
            i64.add
            f64.reinterpret_i64
            local.set 8
            local.get 5
            if  ;; label = @5
              local.get 5
              i32.const 8
              i32.ne
              br_if 3 (;@2;)
              local.get 2
              i64.const 9221120279990763520
              i64.add
              f64.reinterpret_i64
              br 1 (;@4;)
            end
            local.get 2
            i32.wrap_i64
            f64.convert_i32_s
          end
          local.set 9
          block  ;; label = @4
            local.get 3
            if  ;; label = @5
              local.get 8
              i64.reinterpret_f64
              local.tee 1
              i64.const 9223372036854775807
              i64.and
              i64.const 9218868437227405313
              i64.ge_u
              if  ;; label = @6
                local.get 9
                i64.reinterpret_f64
                i64.const 9223372036854775807
                i64.and
                i64.const 9218868437227405312
                i64.gt_u
                local.set 4
                br 5 (;@1;)
              end
              local.get 9
              i64.reinterpret_f64
              local.tee 2
              i64.const 9223372036854775807
              i64.and
              i64.const 9218868437227405312
              i64.gt_u
              br_if 4 (;@1;)
              local.get 3
              i32.const 2
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 8
            local.get 9
            f64.eq
            local.set 4
            br 3 (;@1;)
          end
          local.get 1
          local.get 2
          i64.eq
          local.set 4
          br 2 (;@1;)
        end
        local.get 5
        i32.const 7
        i32.ne
        if  ;; label = @3
          local.get 5
          i32.const -9
          i32.ne
          br_if 1 (;@2;)
        end
        local.get 1
        i32.wrap_i64
        local.set 4
        local.get 2
        i32.wrap_i64
        local.set 3
        local.get 1
        i64.const -4294967296
        i64.and
        i64.const 30064771072
        i64.eq
        if (result i32)  ;; label = @3
          local.get 6
          local.get 4
          i32.store offset=24
          local.get 6
          i64.const 4294967296
          i64.store offset=16 align=4
          local.get 6
          i32.const 16
          i32.add
        else
          local.get 4
        end
        local.get 2
        i64.const -4294967296
        i64.and
        i64.const 30064771072
        i64.eq
        if (result i32)  ;; label = @3
          local.get 6
          local.get 3
          i32.store offset=8
          local.get 6
          i64.const 4294967296
          i64.store align=4
          local.get 6
        else
          local.get 3
        end
        call $fn_709
        i32.eqz
        local.set 4
      end
      local.get 0
      local.get 1
      call $fn_19
      local.get 0
      local.get 2
      call $fn_19
    end
    local.get 6
    i32.const 32
    i32.add
    global.set 0
    local.get 4)
  ;; Function 163
  ;; Direct callers in the API: QTS_GetPropNumber
  (func $fn_163 (type 17) (param i32 i64 i32) (result i64)
    local.get 0
    local.get 1
    local.get 2
    i32.const 0
    i32.ge_s
    if (result i64)  ;; label = @1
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
    call $fn_80)
  ;; Function 164
  (func $fn_164 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=32
    i32.const 3
    i32.mul
    i32.const 1
    i32.shr_u
    local.tee 2
    local.get 1
    local.get 1
    local.get 2
    i32.lt_u
    select
    local.tee 4
    i32.const 2
    i32.shl
    local.set 1
    local.get 0
    i32.load offset=24
    i32.load offset=16
    local.tee 3
    i32.const 16
    i32.add
    local.set 2
    local.get 3
    i32.load offset=8
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=28
        local.tee 5
        local.get 0
        i32.const 36
        i32.add
        i32.eq
        if  ;; label = @3
          local.get 2
          i32.const 0
          local.get 1
          local.get 3
          call_indirect (type 1)
          local.tee 1
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=32
          i32.const 2
          i32.shl
          local.tee 2
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          local.get 0
          i32.load offset=28
          local.get 2
          memory.copy
          br 1 (;@2;)
        end
        local.get 2
        local.get 5
        local.get 1
        local.get 3
        call_indirect (type 1)
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.store offset=28
      local.get 0
      local.get 4
      i32.store offset=32
      i32.const 0
      return
    end
    i32.const -1)
  ;; Function 165
  (func $fn_165 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.const 127
    i32.gt_u
    if  ;; label = @1
      i32.const 377
      local.set 2
      block  ;; label = @2
        loop  ;; label = @3
          local.get 2
          local.get 3
          i32.lt_s
          br_if 1 (;@2;)
          local.get 2
          local.get 3
          i32.add
          i32.const 1
          i32.shr_u
          local.tee 4
          i32.const 2
          i32.shl
          i32.load offset=40144
          local.tee 5
          i32.const 15
          i32.shr_u
          local.tee 6
          local.get 0
          i32.gt_u
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.sub
            local.set 2
            br 1 (;@3;)
          end
          local.get 5
          i32.const 8
          i32.shr_u
          i32.const 127
          i32.and
          local.get 6
          i32.add
          local.get 0
          i32.le_u
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.add
            local.set 3
            br 1 (;@3;)
          end
        end
        local.get 0
        local.get 4
        local.get 5
        local.get 1
        call $fn_798
        local.set 0
      end
      local.get 0
      return
    end
    local.get 1
    if  ;; label = @1
      local.get 0
      i32.const 32
      i32.or
      local.get 0
      local.get 0
      i32.const 65
      i32.sub
      i32.const 26
      i32.lt_u
      select
      return
    end
    local.get 0
    i32.const 32
    i32.sub
    local.get 0
    local.get 0
    i32.const 97
    i32.sub
    i32.const 26
    i32.lt_u
    select)
  ;; Function 166
  (func $fn_166 (type 4) (param i32) (result i32)
    local.get 0
    i32.const 1
    call $fn_596)
  ;; Function 167
  (func $fn_167 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 256
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    i32.const 0
    i32.store8
    local.get 0
    i32.const 8
    i32.add
    local.set 9
    local.get 0
    i32.load offset=32
    local.set 10
    local.get 0
    i32.load offset=12
    local.set 11
    i32.const 1
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        loop  ;; label = @3
          i32.const -2
          local.set 8
          block (result i32)  ;; label = @4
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
                                local.get 9
                                i32.load
                                local.tee 3
                                i32.const 126
                                i32.add
                                br_table 1 (;@13;) 9 (;@5;) 9 (;@5;) 9 (;@5;) 7 (;@7;) 0 (;@14;)
                              end
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 3
                                        i32.const 40
                                        i32.sub
                                        br_table 1 (;@17;) 2 (;@16;) 0 (;@18;)
                                      end
                                      block  ;; label = @18
                                        local.get 3
                                        i32.const 59
                                        i32.sub
                                        br_table 7 (;@11;) 13 (;@5;) 9 (;@9;) 0 (;@18;)
                                      end
                                      block  ;; label = @18
                                        local.get 3
                                        i32.const 91
                                        i32.sub
                                        br_table 1 (;@17;) 13 (;@5;) 3 (;@15;) 0 (;@18;)
                                      end
                                      block  ;; label = @18
                                        local.get 3
                                        i32.const 123
                                        i32.sub
                                        br_table 1 (;@17;) 13 (;@5;) 4 (;@14;) 0 (;@18;)
                                      end
                                      local.get 3
                                      i32.const -91
                                      i32.eq
                                      br_if 7 (;@10;)
                                      local.get 3
                                      i32.const 47
                                      i32.eq
                                      br_if 9 (;@8;)
                                      local.get 3
                                      i32.const -86
                                      i32.ne
                                      br_if 12 (;@5;)
                                      br 16 (;@1;)
                                    end
                                    local.get 4
                                    i32.const 255
                                    i32.le_u
                                    br_if 4 (;@12;)
                                    br 14 (;@2;)
                                  end
                                  local.get 7
                                  local.get 4
                                  i32.const 1
                                  i32.sub
                                  local.tee 4
                                  i32.add
                                  i32.load8_u
                                  i32.const 40
                                  i32.ne
                                  br_if 13 (;@2;)
                                  br 9 (;@6;)
                                end
                                local.get 7
                                local.get 4
                                i32.const 1
                                i32.sub
                                local.tee 4
                                i32.add
                                i32.load8_u
                                i32.const 91
                                i32.ne
                                br_if 12 (;@2;)
                                br 8 (;@6;)
                              end
                              i32.const 125
                              local.get 7
                              local.get 4
                              i32.const 1
                              i32.sub
                              local.tee 4
                              i32.add
                              i32.load8_u
                              local.tee 5
                              i32.const 123
                              i32.eq
                              br_if 9 (;@4;)
                              drop
                              i32.const -86
                              local.set 3
                              local.get 5
                              i32.const 96
                              i32.ne
                              br_if 12 (;@1;)
                              local.get 0
                              local.get 9
                              call $via_QTS_Dump_269
                              local.get 0
                              i32.const 0
                              i32.store offset=32
                              local.get 0
                              local.get 0
                              i32.load offset=44
                              call $fn_465
                              br_if 12 (;@1;)
                            end
                            local.get 0
                            i32.load offset=24
                            i32.const 96
                            i32.eq
                            br_if 6 (;@6;)
                            i32.const 96
                            local.set 3
                            local.get 4
                            i32.const 255
                            i32.gt_u
                            br_if 10 (;@2;)
                          end
                          local.get 4
                          local.get 7
                          i32.add
                          local.get 3
                          i32.store8
                          local.get 4
                          i32.const 1
                          i32.add
                          local.set 4
                          br 5 (;@6;)
                        end
                        local.get 6
                        local.get 4
                        i32.const 2
                        i32.eq
                        i32.or
                        local.set 6
                        i32.const 59
                        br 6 (;@4;)
                      end
                      local.get 6
                      i32.const 2
                      i32.or
                      local.get 6
                      local.get 4
                      i32.const 2
                      i32.eq
                      select
                      local.set 6
                      i32.const -91
                      br 5 (;@4;)
                    end
                    local.get 6
                    i32.const 4
                    i32.or
                    local.set 6
                    i32.const 61
                    br 4 (;@4;)
                  end
                  i32.const -1
                  local.set 8
                end
                local.get 5
                i32.const 128
                i32.add
                local.tee 3
                i32.const 21
                i32.le_u
                i32.const 0
                i32.const 1
                local.get 3
                i32.shl
                i32.const 3145755
                i32.and
                select
                br_if 0 (;@6;)
                local.get 5
                i32.const 41
                i32.eq
                local.get 5
                i32.const 93
                i32.eq
                i32.or
                local.get 5
                i32.const 85
                i32.add
                local.tee 3
                i32.const 7
                i32.le_u
                i32.const 0
                i32.const 1
                local.get 3
                i32.shl
                i32.const 135
                i32.and
                select
                i32.or
                local.get 5
                i32.const 125
                i32.eq
                i32.or
                br_if 0 (;@6;)
                local.get 0
                local.get 0
                i32.load offset=44
                local.get 8
                i32.add
                i32.store offset=44
                local.get 0
                call $fn_595
                br_if 4 (;@2;)
              end
              local.get 9
              i32.load
              local.set 3
            end
            local.get 3
            local.get 3
            i32.const -125
            i32.ne
            br_if 0 (;@4;)
            drop
            i32.const -39
            local.get 0
            i32.const 71
            call $fn_73
            br_if 0 (;@4;)
            drop
            i32.const -39
            i32.const -125
            local.get 0
            i32.const 45
            call $fn_73
            select
          end
          local.set 5
          local.get 0
          i32.load offset=12
          local.set 8
          local.get 0
          call $fn_23
          br_if 1 (;@2;)
          local.get 4
          i32.const 1
          i32.gt_u
          br_if 0 (;@3;)
        end
        i32.const -39
        local.get 0
        i32.load offset=8
        local.get 0
        i32.const 71
        call $fn_73
        select
        local.set 3
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        i32.const 10
        local.get 3
        local.get 8
        local.get 0
        i32.load offset=12
        call $fn_859
        select
        local.set 3
        br 1 (;@1;)
      end
      i32.const -86
      local.set 3
    end
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 6
      i32.store
    end
    local.get 0
    local.get 10
    i32.store offset=32
    local.get 0
    local.get 11
    i32.store offset=44
    local.get 0
    call $fn_23
    local.set 0
    local.get 7
    i32.const 256
    i32.add
    global.set 0
    i32.const -1
    local.get 3
    local.get 0
    select)
  ;; Function 168
  (func $fn_168 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 3
                        i32.const 1
                        i32.sub
                        br_table 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 2 (;@8;) 3 (;@7;) 0 (;@10;)
                      end
                      local.get 6
                      local.get 1
                      local.get 2
                      i32.const 0
                      call $fn_365
                      return
                    end
                    local.get 1
                    local.get 2
                    local.get 1
                    i32.load offset=192
                    i32.const 1
                    call $fn_449
                    local.tee 5
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 1
                      i32.load offset=188
                      local.set 4
                      br 3 (;@6;)
                    end
                    block  ;; label = @9
                      local.get 5
                      i32.const 1073741823
                      i32.le_u
                      if  ;; label = @10
                        local.get 1
                        i32.load offset=112
                        local.get 5
                        i32.const 20
                        i32.mul
                        i32.add
                        local.tee 7
                        i32.load offset=4
                        local.tee 5
                        local.get 1
                        i32.load offset=188
                        local.tee 4
                        i32.eq
                        if  ;; label = @11
                          local.get 3
                          i32.const 3
                          i32.ne
                          br_if 2 (;@9;)
                          local.get 1
                          i32.load8_u offset=106
                          i32.const 1
                          i32.and
                          br_if 2 (;@9;)
                          local.get 7
                          i32.load8_u offset=12
                          i32.const 240
                          i32.and
                          i32.const 16
                          i32.ne
                          br_if 2 (;@9;)
                          br 6 (;@5;)
                        end
                        local.get 7
                        i32.load8_u offset=12
                        i32.const 240
                        i32.and
                        i32.const 48
                        i32.ne
                        local.get 5
                        i32.const 2
                        i32.add
                        local.get 4
                        i32.ne
                        i32.or
                        br_if 4 (;@6;)
                        br 1 (;@9;)
                      end
                      local.get 1
                      i32.load offset=188
                      local.tee 4
                      local.get 1
                      i32.load offset=240
                      i32.ne
                      br_if 3 (;@6;)
                    end
                    local.get 0
                    i32.const 9520
                    i32.const 0
                    call $via_QTS_Dump_27
                    br 4 (;@4;)
                  end
                  local.get 6
                  local.get 1
                  local.get 2
                  i32.const 3
                  call $fn_365
                  return
                end
                block  ;; label = @7
                  local.get 1
                  local.get 2
                  local.get 1
                  i32.load offset=192
                  i32.const 0
                  call $fn_449
                  i32.const 0
                  i32.ge_s
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=40
                  if  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      local.get 2
                      call $fn_304
                      local.tee 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load8_u offset=4
                      i32.const 2
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load offset=8
                      local.get 1
                      i32.load offset=188
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load offset=36
                      i32.const 1
                      i32.eq
                      br_if 2 (;@7;)
                    end
                    i32.const 1073741824
                    i32.const -1
                    local.get 6
                    local.get 1
                    local.get 2
                    call $fn_366
                    select
                    return
                  end
                  local.get 1
                  local.get 2
                  call $fn_263
                  local.tee 4
                  i32.const 0
                  i32.ge_s
                  br_if 6 (;@1;)
                  local.get 6
                  local.get 1
                  local.get 2
                  call $fn_83
                  local.tee 4
                  i32.const 0
                  i32.lt_s
                  br_if 6 (;@1;)
                  block  ;; label = @8
                    local.get 2
                    i32.const 81
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=72
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    local.get 4
                    i32.store offset=152
                  end
                  local.get 1
                  i32.load offset=112
                  local.get 4
                  i32.const 20
                  i32.mul
                  i32.add
                  local.get 1
                  i32.load offset=188
                  i32.store offset=8
                  br 6 (;@1;)
                end
                local.get 0
                i32.const 9520
                i32.const 0
                call $via_QTS_Dump_27
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 3
                i32.const 2
                i32.gt_u
                br_if 0 (;@6;)
                local.get 4
                local.get 1
                i32.load offset=240
                i32.ne
                br_if 0 (;@6;)
                local.get 4
                local.set 5
                local.get 1
                local.get 2
                call $fn_600
                i32.const 0
                i32.lt_s
                br_if 1 (;@5;)
                local.get 0
                i32.const 15080
                i32.const 0
                call $via_QTS_Dump_27
                br 2 (;@4;)
              end
              local.get 4
              local.set 5
            end
            i32.const 0
            local.set 4
            local.get 1
            i32.load offset=120
            local.tee 7
            i32.const 0
            local.get 7
            i32.const 0
            i32.gt_s
            select
            local.set 7
            block  ;; label = @5
              loop  ;; label = @6
                local.get 4
                local.get 7
                i32.eq
                br_if 1 (;@5;)
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=112
                    local.get 4
                    i32.const 20
                    i32.mul
                    i32.add
                    local.tee 8
                    i32.load
                    local.get 2
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 8
                    i32.load offset=4
                    br_if 0 (;@8;)
                    local.get 1
                    local.get 8
                    i32.load offset=8
                    local.get 5
                    call $fn_597
                    br_if 1 (;@7;)
                  end
                  local.get 4
                  i32.const 1
                  i32.add
                  local.set 4
                  br 1 (;@6;)
                end
              end
              local.get 0
              i32.const 15794
              i32.const 0
              call $via_QTS_Dump_27
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 1
              i32.load offset=40
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              local.get 2
              call $fn_304
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              local.get 4
              i32.load offset=8
              local.get 5
              call $fn_597
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.const 9603
              i32.const 0
              call $via_QTS_Dump_27
              br 1 (;@4;)
            end
            local.get 1
            i32.load offset=32
            i32.eqz
            br_if 2 (;@2;)
            local.get 1
            i32.load offset=36
            i32.const 1
            i32.gt_u
            br_if 2 (;@2;)
            local.get 5
            local.get 1
            i32.load offset=240
            i32.ne
            br_if 2 (;@2;)
            local.get 6
            local.get 1
            local.get 2
            call $fn_366
            local.tee 0
            br_if 1 (;@3;)
          end
          i32.const -1
          return
        end
        local.get 0
        local.get 0
        i32.load8_u offset=4
        i32.const 249
        i32.and
        i32.const 6
        i32.const 2
        local.get 3
        i32.const 2
        i32.eq
        select
        i32.or
        i32.store8 offset=4
        i32.const 1073741824
        return
      end
      local.get 6
      local.get 1
      local.get 2
      i32.const 1
      i32.const 2
      i32.const 0
      local.get 3
      i32.const 4
      i32.eq
      select
      local.get 3
      i32.const 3
      i32.eq
      select
      call $fn_365
      local.tee 4
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=112
      local.get 4
      i32.const 20
      i32.mul
      i32.add
      local.tee 0
      local.get 0
      i32.load8_u offset=12
      i32.const 252
      i32.and
      local.get 3
      i32.const 2
      i32.eq
      i32.or
      i32.const 2
      i32.or
      i32.store8 offset=12
      local.get 4
      return
    end
    local.get 4)
  ;; Function 169
  (func $fn_169 (type 0) (param i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=52
        local.tee 2
        call $fn_152
        local.tee 3
        i32.const 195
        i32.ne
        if  ;; label = @3
          local.get 3
          i32.const 74
          i32.ne
          br_if 1 (;@2;)
          local.get 2
          i32.load offset=280
          local.set 3
          local.get 2
          i32.const -1
          i32.store offset=280
          local.get 2
          local.get 3
          i32.store offset=260
          local.get 2
          i32.const 74
          call $fn_20
          local.get 0
          local.get 1
          call $fn_29
          return
        end
        local.get 2
        i32.load offset=256
        local.tee 3
        local.get 2
        i32.load offset=280
        local.tee 4
        local.get 3
        local.get 4
        i32.add
        i32.load offset=1 align=1
        i32.sub
        i32.const 1
        i32.add
        local.tee 3
        i32.add
        local.tee 4
        i32.load8_u
        i32.const 83
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        i32.load
        local.get 4
        i32.load offset=1 align=1
        call $fn_25
        local.get 2
        i32.load offset=256
        local.get 3
        i32.add
        local.get 0
        i32.load
        local.get 1
        call $fn_32
        i32.store offset=1 align=1
        local.get 2
        i32.const -1
        i32.store offset=280
      end
      return
    end
    i32.const 7299
    i32.const 18527
    i32.const 24348
    i32.const 14954
    call $host_b
    unreachable)
  ;; Function 170
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_170 (type 4) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f64 i64)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 4
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load
        i32.load offset=16
        i32.load offset=128
        local.get 4
        i32.gt_u
        if  ;; label = @3
          local.get 0
          i32.const 4474
          i32.const 0
          call $via_QTS_Dump_27
          br 1 (;@2;)
        end
        local.get 0
        local.get 0
        i32.const 8
        i32.add
        call $via_QTS_Dump_269
        local.get 0
        local.get 0
        i32.load offset=44
        local.tee 2
        i32.store offset=36
        local.get 4
        local.get 2
        i32.store offset=8
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.store offset=12
          local.get 2
          i32.load8_u
          local.tee 5
          i32.extend8_s
          local.set 1
          local.get 4
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  block (result i64)  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block (result f64)  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      local.get 5
                                                      br_table 0 (;@25;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 20 (;@5;) 20 (;@5;) 4 (;@21;) 4 (;@21;) 3 (;@22;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 20 (;@5;) 10 (;@15;) 2 (;@23;) 10 (;@15;) 6 (;@19;) 10 (;@15;) 10 (;@15;) 1 (;@24;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 7 (;@18;) 10 (;@15;) 9 (;@16;) 8 (;@17;) 5 (;@20;) 9 (;@16;) 9 (;@16;) 9 (;@16;) 9 (;@16;) 9 (;@16;) 9 (;@16;) 9 (;@16;) 9 (;@16;) 9 (;@16;) 9 (;@16;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 10 (;@15;) 6 (;@19;) 10 (;@15;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 10 (;@15;)
                                                    end
                                                    local.get 0
                                                    i32.load offset=48
                                                    local.get 2
                                                    i32.gt_u
                                                    if  ;; label = @25
                                                      i32.const 0
                                                      local.set 1
                                                      br 18 (;@7;)
                                                    end
                                                    local.get 0
                                                    i32.const -86
                                                    i32.store offset=8
                                                    br 18 (;@6;)
                                                  end
                                                  i32.const 39
                                                  local.set 5
                                                  local.get 0
                                                  i32.load offset=64
                                                  br_if 0 (;@23;)
                                                  i32.const 39
                                                  local.set 1
                                                  br 16 (;@7;)
                                                end
                                                local.get 4
                                                local.get 2
                                                i32.const 1
                                                i32.add
                                                local.tee 3
                                                i32.store offset=8
                                                block  ;; label = @23
                                                  local.get 0
                                                  i32.load
                                                  local.get 4
                                                  i32.const 16
                                                  i32.add
                                                  i32.const 32
                                                  call $fn_67
                                                  br_if 0 (;@23;)
                                                  local.get 1
                                                  i32.const 255
                                                  i32.and
                                                  local.set 8
                                                  block  ;; label = @24
                                                    loop  ;; label = @25
                                                      local.get 3
                                                      local.tee 6
                                                      local.get 0
                                                      i32.load offset=48
                                                      local.tee 7
                                                      i32.ge_u
                                                      br_if 1 (;@24;)
                                                      local.get 3
                                                      i32.const 1
                                                      i32.add
                                                      local.set 2
                                                      local.get 3
                                                      i32.load8_u
                                                      local.tee 1
                                                      local.get 8
                                                      i32.ne
                                                      if  ;; label = @26
                                                        local.get 1
                                                        i32.const 31
                                                        i32.le_u
                                                        if  ;; label = @27
                                                          local.get 0
                                                          local.get 3
                                                          i32.const 12472
                                                          i32.const 0
                                                          call $via_QTS_Dump_122
                                                          br 4 (;@23;)
                                                        end
                                                        block  ;; label = @27
                                                          local.get 1
                                                          i32.const 92
                                                          i32.eq
                                                          if  ;; label = @28
                                                            local.get 6
                                                            i32.const 2
                                                            i32.add
                                                            local.set 3
                                                            block  ;; label = @29
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  block  ;; label = @32
                                                                    block  ;; label = @33
                                                                      block  ;; label = @34
                                                                        block  ;; label = @35
                                                                          block  ;; label = @36
                                                                            block  ;; label = @37
                                                                              block  ;; label = @38
                                                                                block  ;; label = @39
                                                                                  block  ;; label = @40
                                                                                    local.get 6
                                                                                    i32.load8_u offset=1
                                                                                    local.tee 1
                                                                                    i32.const 110
                                                                                    i32.sub
                                                                                    br_table 4 (;@36;) 1 (;@39;) 1 (;@39;) 1 (;@39;) 5 (;@35;) 1 (;@39;) 6 (;@34;) 7 (;@33;) 9 (;@31;) 0 (;@40;)
                                                                                  end
                                                                                  block  ;; label = @40
                                                                                    local.get 1
                                                                                    i32.const 98
                                                                                    i32.sub
                                                                                    br_table 2 (;@38;) 1 (;@39;) 1 (;@39;) 1 (;@39;) 3 (;@37;) 0 (;@40;)
                                                                                  end
                                                                                  local.get 1
                                                                                  i32.const 10
                                                                                  i32.eq
                                                                                  br_if 7 (;@32;)
                                                                                  local.get 1
                                                                                  i32.const 47
                                                                                  i32.eq
                                                                                  local.get 1
                                                                                  i32.const 92
                                                                                  i32.eq
                                                                                  i32.or
                                                                                  br_if 12 (;@27;)
                                                                                end
                                                                                local.get 1
                                                                                local.get 8
                                                                                i32.ne
                                                                                br_if 8 (;@30;)
                                                                                local.get 5
                                                                                local.set 1
                                                                                br 11 (;@27;)
                                                                              end
                                                                              i32.const 8
                                                                              local.set 1
                                                                              br 10 (;@27;)
                                                                            end
                                                                            i32.const 12
                                                                            local.set 1
                                                                            br 9 (;@27;)
                                                                          end
                                                                          i32.const 10
                                                                          local.set 1
                                                                          br 8 (;@27;)
                                                                        end
                                                                        i32.const 13
                                                                        local.set 1
                                                                        br 7 (;@27;)
                                                                      end
                                                                      i32.const 9
                                                                      local.set 1
                                                                      br 6 (;@27;)
                                                                    end
                                                                    local.get 6
                                                                    i32.const 6
                                                                    i32.add
                                                                    local.set 6
                                                                    i32.const 0
                                                                    local.set 1
                                                                    i32.const 0
                                                                    local.set 2
                                                                    loop  ;; label = @33
                                                                      local.get 2
                                                                      i32.const 4
                                                                      i32.eq
                                                                      if  ;; label = @34
                                                                        local.get 6
                                                                        local.set 3
                                                                        br 7 (;@27;)
                                                                      end
                                                                      local.get 3
                                                                      i32.load8_u
                                                                      call $fn_235
                                                                      local.tee 7
                                                                      i32.const 0
                                                                      i32.lt_s
                                                                      if  ;; label = @34
                                                                        local.get 0
                                                                        local.get 3
                                                                        i32.const 14790
                                                                        i32.const 0
                                                                        call $via_QTS_Dump_122
                                                                        br 11 (;@23;)
                                                                      else
                                                                        local.get 2
                                                                        i32.const 1
                                                                        i32.add
                                                                        local.set 2
                                                                        local.get 3
                                                                        i32.const 1
                                                                        i32.add
                                                                        local.set 3
                                                                        local.get 7
                                                                        local.get 1
                                                                        i32.const 4
                                                                        i32.shl
                                                                        i32.or
                                                                        local.set 1
                                                                        br 1 (;@33;)
                                                                      end
                                                                      unreachable
                                                                    end
                                                                    unreachable
                                                                  end
                                                                  local.get 0
                                                                  i32.load offset=64
                                                                  br_if 6 (;@25;)
                                                                  br 2 (;@29;)
                                                                end
                                                                i32.const 11
                                                                local.set 1
                                                                local.get 0
                                                                i32.load offset=64
                                                                i32.eqz
                                                                br_if 1 (;@29;)
                                                                br 3 (;@27;)
                                                              end
                                                              local.get 3
                                                              local.get 7
                                                              i32.gt_u
                                                              br_if 5 (;@24;)
                                                            end
                                                            local.get 0
                                                            local.get 2
                                                            i32.const 9440
                                                            i32.const 0
                                                            call $via_QTS_Dump_122
                                                            br 5 (;@23;)
                                                          end
                                                          local.get 2
                                                          local.set 3
                                                          local.get 1
                                                          i32.extend8_s
                                                          i32.const 0
                                                          i32.ge_s
                                                          br_if 0 (;@27;)
                                                          local.get 6
                                                          i32.const 6
                                                          local.get 4
                                                          i32.const 236
                                                          i32.add
                                                          call $fn_77
                                                          local.tee 1
                                                          i32.const 1114112
                                                          i32.ge_u
                                                          if  ;; label = @28
                                                            local.get 0
                                                            local.get 6
                                                            i32.const 16645
                                                            i32.const 0
                                                            call $via_QTS_Dump_122
                                                            br 5 (;@23;)
                                                          end
                                                          local.get 4
                                                          i32.load offset=236
                                                          local.set 3
                                                        end
                                                        local.get 4
                                                        i32.const 16
                                                        i32.add
                                                        local.get 1
                                                        call $via_QTS_Dump_171
                                                        i32.eqz
                                                        br_if 1 (;@25;)
                                                        br 3 (;@23;)
                                                      end
                                                    end
                                                    local.get 0
                                                    local.get 5
                                                    i32.store offset=24
                                                    local.get 0
                                                    i32.const -127
                                                    i32.store offset=8
                                                    local.get 0
                                                    local.get 4
                                                    i32.const 16
                                                    i32.add
                                                    call $fn_60
                                                    i64.store offset=16
                                                    br 18 (;@6;)
                                                  end
                                                  local.get 0
                                                  i32.const 5008
                                                  i32.const 0
                                                  call $via_QTS_Dump_27
                                                end
                                                local.get 4
                                                i32.load offset=16
                                                i32.load offset=16
                                                local.tee 3
                                                i32.const 16
                                                i32.add
                                                local.get 4
                                                i32.load offset=20
                                                local.get 3
                                                i32.load offset=4
                                                call_indirect (type 0)
                                                br 12 (;@10;)
                                              end
                                              local.get 2
                                              i32.const 1
                                              i32.add
                                              local.get 2
                                              local.get 2
                                              i32.load8_u offset=1
                                              i32.const 10
                                              i32.eq
                                              select
                                              local.set 2
                                              br 16 (;@5;)
                                            end
                                            local.get 0
                                            i32.load offset=64
                                            br_if 15 (;@5;)
                                            br 13 (;@7;)
                                          end
                                          local.get 0
                                          i32.load offset=64
                                          i32.eqz
                                          if  ;; label = @20
                                            i32.const 47
                                            local.set 1
                                            br 13 (;@7;)
                                          end
                                          i32.const 47
                                          local.set 1
                                          local.get 2
                                          i32.load8_u offset=1
                                          local.tee 3
                                          i32.const 47
                                          i32.ne
                                          if  ;; label = @20
                                            local.get 3
                                            i32.const 42
                                            i32.ne
                                            br_if 13 (;@7;)
                                            local.get 2
                                            i32.const 2
                                            i32.add
                                            local.set 2
                                            loop  ;; label = @21
                                              local.get 4
                                              local.get 2
                                              i32.store offset=8
                                              loop  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    local.get 2
                                                    i32.load8_u
                                                    local.tee 3
                                                    i32.const 42
                                                    i32.ne
                                                    if  ;; label = @25
                                                      local.get 3
                                                      br_if 1 (;@24;)
                                                      local.get 2
                                                      local.get 0
                                                      i32.load offset=48
                                                      i32.lt_u
                                                      br_if 2 (;@23;)
                                                      local.get 0
                                                      i32.const 5965
                                                      i32.const 0
                                                      call $via_QTS_Dump_27
                                                      br 15 (;@10;)
                                                    end
                                                    local.get 2
                                                    i32.load8_u offset=1
                                                    i32.const 47
                                                    i32.ne
                                                    br_if 1 (;@23;)
                                                    local.get 2
                                                    i32.const 2
                                                    i32.add
                                                    br 20 (;@4;)
                                                  end
                                                  local.get 3
                                                  i32.extend8_s
                                                  i32.const 0
                                                  i32.ge_s
                                                  br_if 0 (;@23;)
                                                  local.get 2
                                                  i32.const 6
                                                  local.get 4
                                                  i32.const 8
                                                  i32.add
                                                  call $fn_77
                                                  local.get 4
                                                  i32.load offset=8
                                                  local.set 2
                                                  i32.const -1
                                                  i32.ne
                                                  br_if 1 (;@22;)
                                                end
                                              end
                                              local.get 2
                                              i32.const 1
                                              i32.add
                                              local.set 2
                                              br 0 (;@21;)
                                            end
                                            unreachable
                                          end
                                          local.get 2
                                          i32.const 2
                                          i32.add
                                          local.set 2
                                          loop  ;; label = @20
                                            local.get 4
                                            local.get 2
                                            i32.store offset=8
                                            loop  ;; label = @21
                                              block  ;; label = @22
                                                local.get 2
                                                i32.load8_u
                                                local.tee 3
                                                i32.extend8_s
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    local.get 3
                                                    i32.const 10
                                                    i32.sub
                                                    br_table 21 (;@3;) 1 (;@23;) 1 (;@23;) 21 (;@3;) 0 (;@24;)
                                                  end
                                                  local.get 3
                                                  br_if 0 (;@23;)
                                                  local.get 2
                                                  local.get 0
                                                  i32.load offset=48
                                                  i32.ge_u
                                                  br_if 20 (;@3;)
                                                  br 1 (;@22;)
                                                end
                                                i32.const 0
                                                i32.ge_s
                                                br_if 0 (;@22;)
                                                local.get 2
                                                i32.const 6
                                                local.get 4
                                                i32.const 8
                                                i32.add
                                                call $fn_77
                                                local.set 3
                                                local.get 4
                                                i32.load offset=8
                                                local.set 2
                                                local.get 3
                                                i32.const -2
                                                i32.and
                                                i32.const 8232
                                                i32.eq
                                                br_if 19 (;@3;)
                                                local.get 3
                                                i32.const -1
                                                i32.ne
                                                br_if 1 (;@21;)
                                              end
                                            end
                                            local.get 2
                                            i32.const 1
                                            i32.add
                                            local.set 2
                                            br 0 (;@20;)
                                          end
                                          unreachable
                                        end
                                        local.get 4
                                        local.get 2
                                        i32.const 1
                                        i32.add
                                        local.tee 2
                                        i32.store offset=8
                                        i32.const 128
                                        local.set 6
                                        local.get 4
                                        i32.const 128
                                        i32.store offset=12
                                        local.get 4
                                        local.get 4
                                        i32.const 16
                                        i32.add
                                        local.tee 3
                                        i32.store offset=236
                                        i32.const 0
                                        local.set 5
                                        block (result i32)  ;; label = @19
                                          loop  ;; label = @20
                                            local.get 6
                                            i32.const 6
                                            i32.sub
                                            local.set 6
                                            block  ;; label = @21
                                              loop  ;; label = @22
                                                local.get 3
                                                local.get 5
                                                i32.add
                                                local.get 1
                                                i32.store8
                                                local.get 5
                                                i32.const 1
                                                i32.add
                                                local.set 5
                                                local.get 2
                                                i32.load8_s
                                                local.tee 1
                                                i32.const 0
                                                i32.lt_s
                                                br_if 1 (;@21;)
                                                local.get 1
                                                i32.load8_u offset=53376
                                                i32.const 62
                                                i32.and
                                                i32.eqz
                                                br_if 1 (;@21;)
                                                local.get 2
                                                i32.const 1
                                                i32.add
                                                local.set 2
                                                local.get 5
                                                local.get 6
                                                i32.lt_u
                                                br_if 0 (;@22;)
                                              end
                                              local.get 0
                                              i32.load
                                              local.get 4
                                              i32.const 236
                                              i32.add
                                              local.get 4
                                              i32.const 12
                                              i32.add
                                              local.get 4
                                              i32.const 16
                                              i32.add
                                              call $via_QTS_Dump_622
                                              local.set 6
                                              local.get 4
                                              i32.load offset=236
                                              local.set 3
                                              i32.const 0
                                              local.get 6
                                              br_if 2 (;@19;)
                                              drop
                                              local.get 4
                                              i32.load offset=12
                                              local.set 6
                                              br 1 (;@20;)
                                            end
                                          end
                                          local.get 0
                                          i32.load
                                          local.get 3
                                          local.get 5
                                          call $fn_400
                                        end
                                        local.set 5
                                        local.get 4
                                        i32.const 16
                                        i32.add
                                        local.get 3
                                        i32.ne
                                        if  ;; label = @19
                                          local.get 0
                                          i32.load
                                          i32.load offset=16
                                          local.tee 1
                                          i32.const 16
                                          i32.add
                                          local.get 3
                                          local.get 1
                                          i32.load offset=4
                                          call_indirect (type 0)
                                        end
                                        local.get 5
                                        i32.eqz
                                        br_if 8 (;@10;)
                                        local.get 0
                                        i64.const 0
                                        i64.store offset=20 align=4
                                        local.get 0
                                        local.get 5
                                        i32.store offset=16
                                        local.get 0
                                        i32.const -125
                                        i32.store offset=8
                                        br 12 (;@6;)
                                      end
                                      local.get 0
                                      i32.load offset=64
                                      br_if 1 (;@16;)
                                      i32.const 43
                                      local.set 1
                                      br 10 (;@7;)
                                    end
                                    i32.const 46
                                    local.set 1
                                    local.get 0
                                    i32.load offset=64
                                    i32.eqz
                                    br_if 9 (;@7;)
                                    local.get 2
                                    i32.load8_u offset=1
                                    i32.const 58
                                    i32.sub
                                    i32.const 255
                                    i32.and
                                    i32.const 246
                                    i32.lt_u
                                    br_if 9 (;@7;)
                                  end
                                  local.get 4
                                  local.get 2
                                  i32.store offset=236
                                  local.get 2
                                  local.set 3
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 2
                                      i32.load8_u
                                      local.tee 1
                                      i32.const 43
                                      i32.sub
                                      br_table 0 (;@17;) 1 (;@16;) 0 (;@17;) 1 (;@16;)
                                    end
                                    local.get 4
                                    local.get 2
                                    i32.const 1
                                    i32.add
                                    local.tee 3
                                    i32.store offset=236
                                    local.get 2
                                    i32.load8_u offset=1
                                    local.set 1
                                  end
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 1
                                        i32.const 58
                                        i32.sub
                                        i32.const 255
                                        i32.and
                                        i32.const 245
                                        i32.le_u
                                        if  ;; label = @19
                                          local.get 0
                                          i32.load offset=64
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 1
                                            local.set 6
                                            local.get 3
                                            local.set 5
                                            br 2 (;@18;)
                                          end
                                          local.get 3
                                          i32.const 3667
                                          local.get 4
                                          i32.const 236
                                          i32.add
                                          call $fn_409
                                          if  ;; label = @20
                                            f64.const -inf (;=-inf;)
                                            f64.const inf (;=inf;)
                                            local.get 2
                                            i32.load8_u
                                            i32.const 45
                                            i32.eq
                                            select
                                            br 8 (;@12;)
                                          end
                                          f64.const nan (;=nan;)
                                          local.get 4
                                          i32.load offset=236
                                          i32.const 19769
                                          local.get 4
                                          i32.const 236
                                          i32.add
                                          call $fn_409
                                          br_if 7 (;@12;)
                                          drop
                                          i32.const 46
                                          local.set 1
                                          local.get 4
                                          i32.load offset=236
                                          local.tee 5
                                          i32.load8_u
                                          local.tee 6
                                          i32.const 46
                                          i32.ne
                                          br_if 1 (;@18;)
                                          br 6 (;@13;)
                                        end
                                        local.get 1
                                        i32.const 255
                                        i32.and
                                        i32.const 48
                                        i32.ne
                                        br_if 4 (;@14;)
                                        local.get 3
                                        i32.load8_u offset=1
                                        local.set 5
                                        local.get 0
                                        i32.load offset=64
                                        i32.eqz
                                        br_if 2 (;@16;)
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            local.get 5
                                            i32.const 66
                                            i32.eq
                                            br_if 0 (;@20;)
                                            local.get 5
                                            i32.const 79
                                            i32.ne
                                            if  ;; label = @21
                                              i32.const 16
                                              local.set 1
                                              local.get 5
                                              i32.const 88
                                              i32.eq
                                              br_if 2 (;@19;)
                                              local.get 5
                                              i32.const 98
                                              i32.eq
                                              br_if 1 (;@20;)
                                              local.get 5
                                              i32.const 120
                                              i32.eq
                                              br_if 2 (;@19;)
                                              local.get 5
                                              i32.const 111
                                              i32.ne
                                              br_if 5 (;@16;)
                                            end
                                            i32.const 8
                                            local.set 1
                                            br 1 (;@19;)
                                          end
                                          i32.const 2
                                          local.set 1
                                        end
                                        local.get 4
                                        local.get 3
                                        i32.const 2
                                        i32.add
                                        local.tee 5
                                        i32.store offset=236
                                        local.get 3
                                        i32.load8_u offset=2
                                        local.tee 6
                                        call $fn_115
                                        local.get 1
                                        i32.lt_u
                                        br_if 1 (;@17;)
                                      end
                                      local.get 4
                                      local.get 6
                                      i32.const 255
                                      i32.and
                                      i32.store
                                      local.get 0
                                      local.get 5
                                      i32.const 23834
                                      local.get 4
                                      call $via_QTS_Dump_122
                                      br 7 (;@10;)
                                    end
                                    local.get 2
                                    local.get 4
                                    i32.const 236
                                    i32.add
                                    i32.const 0
                                    i32.const 3
                                    local.get 4
                                    i32.const 16
                                    i32.add
                                    call $fn_513
                                    br 4 (;@12;)
                                  end
                                  i32.const 48
                                  local.set 1
                                  local.get 5
                                  i32.const 58
                                  i32.sub
                                  i32.const 255
                                  i32.and
                                  i32.const 246
                                  i32.lt_u
                                  br_if 1 (;@14;)
                                  local.get 0
                                  local.get 3
                                  i32.const 10104
                                  i32.const 0
                                  call $via_QTS_Dump_122
                                  br 5 (;@10;)
                                end
                                local.get 1
                                i32.const 0
                                i32.ge_s
                                br_if 7 (;@7;)
                                local.get 0
                                i32.const 9419
                                i32.const 0
                                call $via_QTS_Dump_27
                                br 4 (;@10;)
                              end
                              local.get 3
                              local.set 5
                            end
                            loop  ;; label = @13
                              local.get 1
                              i32.const 58
                              i32.sub
                              i32.const 255
                              i32.and
                              i32.const 246
                              i32.lt_u
                              i32.eqz
                              if  ;; label = @14
                                local.get 4
                                local.get 5
                                i32.const 1
                                i32.add
                                local.tee 3
                                i32.store offset=236
                                local.get 5
                                i32.load8_u offset=1
                                local.set 1
                                local.get 3
                                local.set 5
                                br 1 (;@13;)
                              end
                            end
                            block  ;; label = @13
                              local.get 1
                              i32.const 255
                              i32.and
                              i32.const 46
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 4
                              local.get 5
                              i32.const 1
                              i32.add
                              local.tee 3
                              i32.store offset=236
                              local.get 5
                              i32.load8_u offset=1
                              local.tee 1
                              i32.const 58
                              i32.sub
                              i32.const 255
                              i32.and
                              i32.const 245
                              i32.gt_u
                              if  ;; label = @14
                                loop  ;; label = @15
                                  local.get 1
                                  i32.const 58
                                  i32.sub
                                  i32.const 255
                                  i32.and
                                  i32.const 246
                                  i32.lt_u
                                  if  ;; label = @16
                                    local.get 3
                                    local.set 5
                                    br 3 (;@13;)
                                  else
                                    local.get 4
                                    local.get 3
                                    i32.const 1
                                    i32.add
                                    local.tee 5
                                    i32.store offset=236
                                    local.get 3
                                    i32.load8_u offset=1
                                    local.set 1
                                    local.get 5
                                    local.set 3
                                    br 1 (;@15;)
                                  end
                                  unreachable
                                end
                                unreachable
                              end
                              local.get 0
                              local.get 3
                              i32.const 10073
                              i32.const 0
                              call $via_QTS_Dump_122
                              br 3 (;@10;)
                            end
                            block  ;; label = @13
                              local.get 1
                              i32.const 32
                              i32.or
                              i32.const 255
                              i32.and
                              i32.const 101
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 4
                              local.get 5
                              i32.const 1
                              i32.add
                              local.tee 1
                              i32.store offset=236
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 5
                                  i32.load8_u offset=1
                                  local.tee 3
                                  i32.const 43
                                  i32.sub
                                  br_table 0 (;@15;) 1 (;@14;) 0 (;@15;) 1 (;@14;)
                                end
                                local.get 4
                                local.get 5
                                i32.const 2
                                i32.add
                                local.tee 1
                                i32.store offset=236
                                local.get 5
                                i32.load8_u offset=2
                                local.set 3
                              end
                              local.get 3
                              i32.const 58
                              i32.sub
                              i32.const 255
                              i32.and
                              i32.const 245
                              i32.le_u
                              br_if 2 (;@11;)
                              loop  ;; label = @14
                                local.get 3
                                i32.const 58
                                i32.sub
                                i32.const 255
                                i32.and
                                i32.const 246
                                i32.lt_u
                                br_if 1 (;@13;)
                                local.get 4
                                local.get 1
                                i32.const 1
                                i32.add
                                local.tee 5
                                i32.store offset=236
                                local.get 1
                                i32.load8_u offset=1
                                local.set 3
                                local.get 5
                                local.set 1
                                br 0 (;@14;)
                              end
                              unreachable
                            end
                            local.get 2
                            i32.const 0
                            i32.const 10
                            i32.const 0
                            local.get 4
                            i32.const 16
                            i32.add
                            call $fn_513
                          end
                          local.set 9
                          local.get 0
                          i32.const -128
                          i32.store offset=8
                          local.get 9
                          f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                          f64.le
                          local.get 9
                          f64.const -0x1p+31 (;=-2.14748e+09;)
                          f64.ge
                          i32.and
                          i32.eqz
                          if  ;; label = @12
                            local.get 9
                            i64.reinterpret_f64
                            local.set 10
                            br 3 (;@9;)
                          end
                          local.get 9
                          i64.reinterpret_f64
                          local.tee 10
                          local.get 9
                          i32.trunc_sat_f64_s
                          local.tee 3
                          f64.convert_i32_s
                          i64.reinterpret_f64
                          i64.ne
                          br_if 2 (;@9;)
                          local.get 3
                          i64.extend_i32_u
                          br 3 (;@8;)
                        end
                        local.get 0
                        local.get 1
                        i32.const 10144
                        i32.const 0
                        call $via_QTS_Dump_122
                      end
                      local.get 0
                      i32.const -88
                      i32.store offset=8
                      br 7 (;@2;)
                    end
                    i64.const -42949672960
                    local.get 10
                    i64.const 9221120279990763520
                    i64.sub
                    local.get 9
                    i64.reinterpret_f64
                    i64.const 9223372036854775807
                    i64.and
                    i64.const 9218868437227405312
                    i64.gt_u
                    select
                  end
                  i64.store offset=16
                  local.get 4
                  i32.load offset=236
                  local.set 2
                  br 1 (;@6;)
                end
                local.get 0
                local.get 1
                i32.store offset=8
                local.get 2
                i32.const 1
                i32.add
                local.set 2
              end
              local.get 0
              local.get 2
              i32.store offset=44
              i32.const 0
              br 4 (;@1;)
            end
            local.get 2
            i32.const 1
            i32.add
          end
          local.tee 2
          i32.store offset=8
          br 0 (;@3;)
        end
        unreachable
      end
      i32.const -1
    end
    local.get 4
    i32.const 240
    i32.add
    global.set 0)
  ;; Function 171
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_171 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=8
            local.tee 2
            local.get 0
            i32.load offset=12
            local.tee 3
            i32.ge_s
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=16
            if  ;; label = @5
              local.get 1
              i32.const 65535
              i32.le_u
              if  ;; label = @6
                local.get 0
                local.get 2
                i32.const 1
                i32.add
                i32.store offset=8
                local.get 0
                i32.load offset=4
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                local.get 1
                i32.store16 offset=16
                i32.const 0
                return
              end
              local.get 3
              local.get 2
              i32.const 1
              i32.add
              local.tee 3
              i32.le_s
              br_if 2 (;@3;)
              local.get 0
              local.get 3
              i32.store offset=8
              local.get 0
              i32.load offset=4
              local.get 2
              i32.const 1
              i32.shl
              i32.add
              local.get 1
              i32.const 10
              i32.shr_u
              i32.const 10304
              i32.sub
              i32.store16 offset=16
              local.get 0
              local.get 0
              i32.load offset=8
              local.tee 2
              i32.const 1
              i32.add
              i32.store offset=8
              local.get 0
              i32.load offset=4
              local.get 2
              i32.const 1
              i32.shl
              i32.add
              local.get 1
              i32.const 1023
              i32.and
              i32.const 56320
              i32.or
              i32.store16 offset=16
              i32.const 0
              return
            end
            local.get 1
            i32.const 255
            i32.gt_u
            br_if 0 (;@4;)
            local.get 0
            local.get 2
            i32.const 1
            i32.add
            i32.store offset=8
            local.get 0
            i32.load offset=4
            local.get 2
            i32.add
            local.get 1
            i32.store8 offset=16
            i32.const 0
            return
          end
          local.get 1
          i32.const 65536
          i32.lt_u
          br_if 1 (;@2;)
        end
        i32.const -1
        local.get 0
        local.get 1
        i32.const 10
        i32.shr_u
        i32.const 55232
        i32.add
        call $fn_132
        br_if 1 (;@1;)
        drop
        local.get 1
        i32.const 1023
        i32.and
        i32.const 56320
        i32.or
        local.set 1
      end
      local.get 0
      local.get 1
      call $fn_132
    end)
  ;; Function 172
  ;; Direct call path from QTS_bjson_decode
  (func $via_QTS_bjson_decode_172 (type 14) (param i32 i32 i64) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    i32.const -1
    local.set 4
    local.get 0
    local.get 3
    i32.const 8
    i32.add
    local.get 2
    call $via_QTS_bjson_decode_240
    i32.eqz
    if  ;; label = @1
      i32.const 0
      local.set 4
      local.get 1
      local.get 3
      i64.load offset=8
      local.tee 2
      i64.const 9007199254740992
      i64.ge_u
      if (result i64)  ;; label = @2
        local.get 0
        i32.const 4226
        i32.const 0
        call $fn_50
        i32.const -1
        local.set 4
        i64.const 0
      else
        local.get 2
      end
      i64.store
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 173
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_173 (type 11) (param i32 i64) (result i32)
    (local i32)
    local.get 0
    i32.load offset=20
    if  ;; label = @1
      local.get 0
      i32.load
      local.get 1
      call $fn_19
      i32.const -1
      return
    end
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const -30064771072
      i64.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.get 1
      call $fn_64
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.ne
      br_if 0 (;@1;)
      local.get 0
      call $fn_430
      i32.const -1
      return
    end
    local.get 0
    local.get 1
    i32.wrap_i64
    local.tee 2
    i32.const 0
    local.get 2
    i32.load offset=4
    i32.const 2147483647
    i32.and
    call $fn_76
    local.get 0
    i32.load
    local.get 1
    call $fn_19)
  ;; Function 174
  (func $fn_174 (type 14) (param i32 i32 i64) (result i32)
    local.get 0
    local.get 1
    local.get 2
    i64.const 0
    i64.const 9007199254740991
    i64.const 0
    call $fn_101
    local.get 0
    local.get 2
    call $fn_19)
  ;; Function 175
  (func $fn_175 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 0
    local.get 1
    local.get 1
    local.get 2
    local.get 3
    i32.const 2
    call $fn_536)
  ;; Function 176
  ;; Direct call path from QTS_RuntimeDumpMemoryUsage
  ;; Direct callers in the API: QTS_RuntimeDumpMemoryUsage
  (func $via_QTS_RuntimeDumpMemoryUsage_176 (type 6) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 2
    i32.store offset=12
    local.get 0
    local.get 1
    local.get 2
    i32.const 96
    i32.const 0
    call $fn_559
    drop
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 177
  (func $fn_177 (type 1) (param i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.const 2147483647
          i32.and
          i32.store
          i32.const 1
          local.set 2
          br 1 (;@2;)
        end
        local.get 2
        local.get 0
        i32.load offset=16
        local.tee 0
        i32.load offset=44
        i32.ge_u
        br_if 1 (;@1;)
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=56
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 0
            i32.load offset=8
            i32.const -1073741824
            i32.and
            i32.const 1073741824
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.const 12
            i32.add
            local.get 0
            call $fn_712
            i32.eqz
            br_if 0 (;@4;)
            i32.const 1
            local.get 3
            i32.load offset=12
            local.tee 0
            i32.const -1
            i32.ne
            br_if 1 (;@3;)
            drop
          end
          i32.const 0
          local.set 0
          i32.const 0
        end
        local.set 2
        local.get 1
        local.get 0
        i32.store
      end
      local.get 3
      i32.const 16
      i32.add
      global.set 0
      local.get 2
      return
    end
    i32.const 13990
    i32.const 18527
    i32.const 3216
    i32.const 4246
    call $host_b
    unreachable)
  ;; Function 178
  (func $fn_178 (type 25) (param i32 i64 i64) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.wrap_i64
      local.tee 3
      i32.load16_u offset=6
      i32.const 4
      i32.sub
      local.tee 4
      i32.const 30
      i32.gt_u
      i32.const 1
      local.get 4
      i32.shl
      i32.const 1073741903
      i32.and
      i32.eqz
      i32.or
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i64.load offset=32
      call $fn_19
      local.get 3
      local.get 2
      i64.store offset=32
      i32.const 0
      return
    end
    local.get 0
    local.get 2
    call $fn_19
    local.get 1
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.ne
    if  ;; label = @1
      local.get 0
      i32.const 14761
      i32.const 0
      call $fn_22
    end
    i32.const -1)
  ;; Function 179
  (func $fn_179 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      local.tee 2
      i32.const -1073741825
      i32.gt_u
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.set 0
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=52
      local.get 2
      local.get 0
      i32.load offset=36
      i32.const 1
      i32.sub
      i32.and
      i32.const 2
      i32.shl
      i32.add
      local.set 2
      local.get 0
      i32.load offset=56
      local.set 3
      loop  ;; label = @2
        local.get 3
        local.get 2
        i32.load
        local.tee 0
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 2
        local.get 1
        i32.eq
        br_if 1 (;@1;)
        local.get 2
        i32.const 12
        i32.add
        local.set 2
        local.get 0
        br_if 0 (;@2;)
      end
      i32.const 22403
      i32.const 18527
      i32.const 2741
      i32.const 4208
      call $host_b
      unreachable
    end
    local.get 0)
  ;; Function 180
  (func $fn_180 (type 1) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=16
    local.tee 3
    i32.const 16
    i32.add
    local.get 1
    local.get 2
    local.get 3
    i32.load offset=8
    call_indirect (type 1)
    local.tee 1
    local.get 2
    i32.eqz
    i32.or
    i32.eqz
    if  ;; label = @1
      local.get 0
      call $fn_201
    end
    local.get 1)
  ;; Function 181
  (func $fn_181 (type 17) (param i32 i64 i32) (result i64)
    (local i64 i64 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.lt_u
      if  ;; label = @2
        local.get 1
        local.set 3
        br 1 (;@1;)
      end
      local.get 2
      i32.const 15
      i32.and
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 15
            i32.gt_u
            br_if 0 (;@4;)
            local.get 0
            local.get 1
            i32.const 225
            local.get 1
            i32.const 0
            call $fn_24
            local.tee 4
            i64.const -4294967296
            i64.and
            local.tee 3
            i64.const 8589934592
            i64.eq
            local.get 3
            i64.const 12884901888
            i64.eq
            i32.or
            br_if 0 (;@4;)
            local.get 3
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 6
            local.get 0
            i32.const 74
            i32.const 22
            local.get 5
            i32.const 1
            i32.eq
            select
            i32.const 76
            local.get 5
            select
            call $fn_51
            i64.store offset=8
            local.get 0
            local.get 4
            local.get 1
            i32.const 1
            local.get 6
            i32.const 8
            i32.add
            call $fn_61
            local.set 3
            local.get 0
            local.get 6
            i64.load offset=8
            call $fn_19
            local.get 3
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 0
            local.get 1
            call $fn_19
            local.get 3
            i64.const -4294967296
            i64.lt_u
            br_if 3 (;@1;)
            local.get 0
            local.get 3
            call $fn_19
            local.get 0
            i32.const 14171
            i32.const 0
            call $fn_22
            br 2 (;@2;)
          end
          local.get 5
          i32.const 0
          i32.ne
          local.set 5
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 2
            i32.const 2
            i32.ne
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 59
              i32.const 61
              local.get 2
              local.get 5
              i32.eq
              select
              local.get 1
              i32.const 0
              call $fn_24
              local.tee 3
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 2 (;@3;)
              block  ;; label = @6
                local.get 0
                local.get 3
                call $fn_48
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                local.get 3
                local.get 1
                i32.const 0
                i32.const 0
                call $fn_61
                local.tee 3
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                br_if 3 (;@3;)
                local.get 3
                i64.const -4294967297
                i64.gt_u
                br_if 0 (;@6;)
                local.get 0
                local.get 1
                call $fn_19
                br 5 (;@1;)
              end
              local.get 0
              local.get 3
              call $fn_19
              local.get 2
              i32.const 1
              i32.add
              local.set 2
              br 1 (;@4;)
            end
          end
          local.get 0
          i32.const 14171
          i32.const 0
          call $fn_22
        end
        local.get 0
        local.get 1
        call $fn_19
      end
      i64.const 25769803776
      local.set 3
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 182
  ;; Direct call path from QTS_bjson_decode
  ;; Direct callers in the API: QTS_bjson_decode
  (func $via_QTS_bjson_decode_182 (type 34) (param i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load
        local.tee 1
        i32.load offset=16
        i32.load offset=128
        local.get 3
        i32.gt_u
        if  ;; label = @3
          local.get 1
          call $fn_116
          br 1 (;@2;)
        end
        i64.const 25769803776
        local.set 10
        local.get 0
        local.get 3
        i32.const 30
        i32.add
        call $via_QTS_bjson_decode_202
        br_if 1 (;@1;)
        i64.const 8589934592
        local.set 10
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
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      local.get 3
                                                      i32.load8_u offset=30
                                                      local.tee 2
                                                      i32.const 1
                                                      i32.sub
                                                      br_table 24 (;@1;) 0 (;@25;) 1 (;@24;) 1 (;@24;) 2 (;@23;) 3 (;@22;) 4 (;@21;) 7 (;@18;) 8 (;@17;) 14 (;@11;) 8 (;@17;) 5 (;@20;) 6 (;@19;) 9 (;@16;) 10 (;@15;) 11 (;@14;) 12 (;@13;) 13 (;@12;) 15 (;@10;) 16 (;@9;)
                                                    end
                                                    i64.const 12884901888
                                                    local.set 10
                                                    br 23 (;@1;)
                                                  end
                                                  local.get 2
                                                  i32.const 3
                                                  i32.ne
                                                  i64.extend_i32_u
                                                  i64.const 4294967296
                                                  i64.or
                                                  local.set 10
                                                  br 22 (;@1;)
                                                end
                                                local.get 3
                                                i32.const 32
                                                i32.add
                                                local.get 0
                                                i32.load offset=8
                                                local.get 0
                                                i32.load offset=12
                                                call $fn_547
                                                local.tee 1
                                                i32.const 0
                                                i32.ge_s
                                                if  ;; label = @23
                                                  local.get 0
                                                  local.get 0
                                                  i32.load offset=8
                                                  local.get 1
                                                  i32.add
                                                  i32.store offset=8
                                                  local.get 3
                                                  i64.load32_u offset=32
                                                  local.set 10
                                                  br 22 (;@1;)
                                                end
                                                local.get 0
                                                call $via_QTS_bjson_decode_205
                                                br 20 (;@2;)
                                              end
                                              local.get 0
                                              local.get 3
                                              i32.const 32
                                              i32.add
                                              call $via_QTS_bjson_decode_821
                                              br_if 19 (;@2;)
                                              i64.const -42949672960
                                              local.get 3
                                              i64.load offset=32
                                              local.tee 10
                                              i64.const 9221120279990763520
                                              i64.sub
                                              local.get 10
                                              i64.const 9223372036854775807
                                              i64.and
                                              i64.const 9218868437227405312
                                              i64.gt_u
                                              select
                                              local.set 10
                                              br 20 (;@1;)
                                            end
                                            local.get 0
                                            call $via_QTS_bjson_decode_771
                                            local.tee 0
                                            i64.extend_i32_u
                                            i64.const -30064771072
                                            i64.or
                                            i64.const 25769803776
                                            local.get 0
                                            select
                                            local.set 10
                                            br 19 (;@1;)
                                          end
                                          local.get 0
                                          i32.load8_u offset=33
                                          i32.eqz
                                          br_if 10 (;@9;)
                                          local.get 0
                                          i32.load
                                          local.set 5
                                          local.get 3
                                          i32.const 36
                                          i32.add
                                          i32.const 0
                                          i32.const 84
                                          memory.fill
                                          local.get 3
                                          i32.const 1
                                          i32.store offset=32
                                          i64.const 12884901888
                                          local.set 10
                                          local.get 0
                                          local.get 3
                                          i32.const 136
                                          i32.add
                                          call $via_QTS_bjson_decode_820
                                          br_if 16 (;@3;)
                                          local.get 3
                                          local.get 0
                                          i32.load offset=32
                                          i32.const 5
                                          i32.shr_u
                                          i32.const 2048
                                          i32.and
                                          local.get 3
                                          i32.load16_u offset=136
                                          local.tee 1
                                          i32.const 2047
                                          i32.and
                                          local.get 1
                                          i32.const 1
                                          i32.shl
                                          i32.const 4096
                                          i32.and
                                          i32.or
                                          i32.or
                                          i32.store16 offset=49 align=1
                                          local.get 0
                                          local.get 3
                                          i32.const 31
                                          i32.add
                                          call $via_QTS_bjson_decode_202
                                          br_if 16 (;@3;)
                                          local.get 3
                                          local.get 3
                                          i32.load8_u offset=31
                                          i32.store8 offset=48
                                          local.get 0
                                          local.get 3
                                          i32.const 60
                                          i32.add
                                          call $via_QTS_bjson_decode_183
                                          br_if 16 (;@3;)
                                          local.get 0
                                          local.get 3
                                          i32.const 72
                                          i32.add
                                          call $via_QTS_bjson_decode_294
                                          br_if 16 (;@3;)
                                          local.get 0
                                          local.get 3
                                          i32.const 74
                                          i32.add
                                          call $via_QTS_bjson_decode_294
                                          br_if 16 (;@3;)
                                          local.get 0
                                          local.get 3
                                          i32.const 76
                                          i32.add
                                          call $via_QTS_bjson_decode_294
                                          br_if 16 (;@3;)
                                          local.get 0
                                          local.get 3
                                          i32.const 78
                                          i32.add
                                          call $via_QTS_bjson_decode_294
                                          br_if 16 (;@3;)
                                          local.get 0
                                          local.get 3
                                          i32.const 80
                                          i32.add
                                          call $via_QTS_bjson_decode_294
                                          br_if 16 (;@3;)
                                          local.get 0
                                          local.get 3
                                          i32.const 96
                                          i32.add
                                          call $via_QTS_bjson_decode_62
                                          br_if 16 (;@3;)
                                          local.get 0
                                          local.get 3
                                          i32.const 92
                                          i32.add
                                          call $via_QTS_bjson_decode_62
                                          br_if 16 (;@3;)
                                          local.get 0
                                          local.get 3
                                          i32.const 56
                                          i32.add
                                          call $via_QTS_bjson_decode_62
                                          br_if 16 (;@3;)
                                          local.get 0
                                          local.get 3
                                          i32.const 140
                                          i32.add
                                          call $via_QTS_bjson_decode_62
                                          br_if 16 (;@3;)
                                          local.get 5
                                          i32.const 88
                                          i32.const 68
                                          local.get 3
                                          i32.load16_u offset=49 align=1
                                          local.tee 1
                                          i32.const 1024
                                          i32.and
                                          select
                                          local.tee 6
                                          local.get 3
                                          i32.load offset=92
                                          i32.const 3
                                          i32.shl
                                          i32.add
                                          local.tee 4
                                          local.get 3
                                          i32.load offset=140
                                          local.tee 2
                                          i32.const 12
                                          i32.mul
                                          i32.add
                                          local.tee 7
                                          local.get 3
                                          i32.load offset=96
                                          i32.const 3
                                          i32.shl
                                          i32.add
                                          local.tee 8
                                          i32.const 0
                                          local.get 3
                                          i32.load offset=56
                                          local.get 1
                                          i32.const 2048
                                          i32.and
                                          select
                                          i32.add
                                          call $fn_63
                                          local.tee 1
                                          i32.eqz
                                          br_if 17 (;@2;)
                                          local.get 1
                                          local.get 3
                                          i32.const 32
                                          i32.add
                                          i32.const 68
                                          memory.copy
                                          local.get 1
                                          i32.const 1
                                          i32.store
                                          local.get 2
                                          if  ;; label = @20
                                            local.get 1
                                            local.get 1
                                            local.get 4
                                            i32.add
                                            i32.store offset=32
                                          end
                                          local.get 1
                                          i32.load offset=64
                                          local.tee 4
                                          if  ;; label = @20
                                            local.get 1
                                            local.get 1
                                            local.get 7
                                            i32.add
                                            i32.store offset=36
                                          end
                                          local.get 1
                                          i32.load offset=60
                                          if  ;; label = @20
                                            local.get 1
                                            local.get 1
                                            local.get 6
                                            i32.add
                                            i32.store offset=56
                                          end
                                          local.get 5
                                          i32.load offset=16
                                          local.set 6
                                          local.get 1
                                          local.get 1
                                          i32.load8_u offset=4
                                          i32.const 224
                                          i32.and
                                          i32.const 1
                                          i32.or
                                          i32.store8 offset=4
                                          local.get 6
                                          i32.load offset=80
                                          local.tee 7
                                          local.get 1
                                          i32.const 8
                                          i32.add
                                          local.tee 9
                                          i32.store offset=4
                                          local.get 1
                                          local.get 6
                                          i32.const 80
                                          i32.add
                                          i32.store offset=12
                                          local.get 1
                                          local.get 7
                                          i32.store offset=8
                                          local.get 6
                                          local.get 9
                                          i32.store offset=80
                                          local.get 1
                                          i64.extend_i32_u
                                          i64.const -8589934592
                                          i64.or
                                          local.set 10
                                          local.get 2
                                          if  ;; label = @20
                                            i32.const 0
                                            local.set 4
                                            local.get 2
                                            i32.const 0
                                            local.get 2
                                            i32.const 0
                                            i32.gt_s
                                            select
                                            local.set 6
                                            loop  ;; label = @21
                                              local.get 4
                                              local.get 6
                                              i32.ne
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 1
                                                i32.load offset=32
                                                local.get 4
                                                i32.const 12
                                                i32.mul
                                                i32.add
                                                local.tee 2
                                                call $via_QTS_bjson_decode_183
                                                br_if 19 (;@3;)
                                                local.get 0
                                                local.get 2
                                                i32.const 4
                                                i32.add
                                                call $via_QTS_bjson_decode_62
                                                br_if 19 (;@3;)
                                                local.get 2
                                                local.get 2
                                                i32.load offset=4
                                                i32.const 1
                                                i32.sub
                                                i32.store offset=4
                                                local.get 0
                                                local.get 2
                                                i32.const 10
                                                i32.add
                                                call $via_QTS_bjson_decode_294
                                                br_if 19 (;@3;)
                                                local.get 0
                                                local.get 3
                                                i32.const 31
                                                i32.add
                                                call $via_QTS_bjson_decode_202
                                                br_if 19 (;@3;)
                                                local.get 2
                                                local.get 3
                                                i32.load8_u offset=31
                                                local.tee 2
                                                i32.const 4
                                                i32.shl
                                                local.get 2
                                                i32.const 4
                                                i32.shr_u
                                                i32.or
                                                i32.store8 offset=8
                                                local.get 4
                                                i32.const 1
                                                i32.add
                                                local.set 4
                                                br 1 (;@21;)
                                              end
                                            end
                                            local.get 1
                                            i32.load offset=64
                                            local.set 4
                                          end
                                          block  ;; label = @20
                                            local.get 4
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            i32.const 0
                                            local.set 2
                                            loop  ;; label = @21
                                              local.get 2
                                              local.get 4
                                              i32.ge_s
                                              br_if 1 (;@20;)
                                              local.get 0
                                              local.get 1
                                              i32.load offset=36
                                              local.get 2
                                              i32.const 3
                                              i32.shl
                                              i32.add
                                              local.tee 4
                                              i32.const 4
                                              i32.add
                                              call $via_QTS_bjson_decode_183
                                              br_if 18 (;@3;)
                                              local.get 0
                                              local.get 3
                                              i32.const 128
                                              i32.add
                                              call $via_QTS_bjson_decode_62
                                              br_if 18 (;@3;)
                                              local.get 4
                                              local.get 3
                                              i32.load offset=128
                                              i32.store16 offset=2
                                              local.get 0
                                              local.get 3
                                              i32.const 136
                                              i32.add
                                              call $via_QTS_bjson_decode_820
                                              br_if 18 (;@3;)
                                              local.get 4
                                              local.get 4
                                              i32.load16_u
                                              i32.const 61664
                                              i32.and
                                              local.get 3
                                              i32.load16_u offset=136
                                              local.tee 4
                                              i32.const 7
                                              i32.and
                                              i32.or
                                              local.get 4
                                              i32.const 1
                                              i32.shl
                                              i32.const 16
                                              i32.and
                                              i32.or
                                              local.get 4
                                              i32.const 1
                                              i32.shr_u
                                              i32.const 8
                                              i32.and
                                              i32.or
                                              local.get 4
                                              i32.const 3
                                              i32.shl
                                              i32.const 3840
                                              i32.and
                                              i32.or
                                              i32.store16
                                              local.get 2
                                              i32.const 1
                                              i32.add
                                              local.set 2
                                              local.get 1
                                              i32.load offset=64
                                              local.set 4
                                              br 0 (;@21;)
                                            end
                                            unreachable
                                          end
                                          local.get 1
                                          i32.load offset=24
                                          local.set 4
                                          block  ;; label = @20
                                            local.get 0
                                            i32.load8_u offset=34
                                            if  ;; label = @21
                                              local.get 4
                                              local.get 0
                                              i32.load offset=12
                                              local.get 0
                                              i32.load offset=8
                                              local.tee 6
                                              i32.sub
                                              i32.gt_u
                                              if  ;; label = @22
                                                local.get 0
                                                call $via_QTS_bjson_decode_205
                                                br 19 (;@3;)
                                              end
                                              local.get 0
                                              local.get 4
                                              local.get 6
                                              i32.add
                                              i32.store offset=8
                                              br 1 (;@20;)
                                            end
                                            local.get 0
                                            local.get 1
                                            local.get 8
                                            i32.add
                                            local.tee 6
                                            local.get 4
                                            call $via_QTS_bjson_decode_577
                                            br_if 17 (;@3;)
                                          end
                                          local.get 1
                                          local.get 6
                                          i32.store offset=20
                                          i32.const 0
                                          local.set 2
                                          loop  ;; label = @20
                                            local.get 2
                                            local.get 4
                                            i32.lt_u
                                            if  ;; label = @21
                                              local.get 2
                                              local.get 6
                                              i32.add
                                              local.tee 7
                                              i32.load8_u
                                              local.tee 8
                                              i32.const 19
                                              i32.add
                                              local.get 8
                                              local.get 8
                                              i32.const 177
                                              i32.gt_u
                                              select
                                              i32.const 2
                                              i32.shl
                                              local.tee 8
                                              i32.load8_u offset=27968
                                              local.set 9
                                              block  ;; label = @22
                                                local.get 8
                                                i32.load8_u offset=27971
                                                i32.const 23
                                                i32.sub
                                                i32.const 255
                                                i32.and
                                                i32.const 4
                                                i32.gt_u
                                                br_if 0 (;@22;)
                                                local.get 7
                                                i32.load offset=1 align=1
                                                local.set 8
                                                local.get 0
                                                i32.load8_u offset=34
                                                if  ;; label = @23
                                                  local.get 0
                                                  i32.load
                                                  local.get 8
                                                  call $fn_32
                                                  drop
                                                  br 1 (;@22;)
                                                end
                                                local.get 0
                                                local.get 3
                                                i32.const 128
                                                i32.add
                                                local.get 8
                                                call $via_QTS_bjson_decode_819
                                                if  ;; label = @23
                                                  local.get 1
                                                  local.get 2
                                                  i32.store offset=24
                                                  br 20 (;@3;)
                                                end
                                                local.get 7
                                                local.get 3
                                                i32.load offset=128
                                                i32.store offset=1 align=1
                                              end
                                              local.get 2
                                              local.get 9
                                              i32.add
                                              local.set 2
                                              br 1 (;@20;)
                                            end
                                          end
                                          block  ;; label = @20
                                            local.get 1
                                            i32.load8_u offset=18
                                            i32.const 4
                                            i32.and
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            local.get 0
                                            local.get 1
                                            i32.const 68
                                            i32.add
                                            call $via_QTS_bjson_decode_183
                                            br_if 17 (;@3;)
                                            local.get 0
                                            local.get 1
                                            i32.const 76
                                            i32.add
                                            call $via_QTS_bjson_decode_62
                                            br_if 17 (;@3;)
                                            local.get 1
                                            i32.load offset=76
                                            local.tee 2
                                            if  ;; label = @21
                                              local.get 1
                                              local.get 5
                                              local.get 2
                                              call $fn_63
                                              local.tee 2
                                              i32.store offset=80
                                              local.get 2
                                              i32.eqz
                                              br_if 18 (;@3;)
                                              local.get 0
                                              local.get 2
                                              local.get 1
                                              i32.load offset=76
                                              call $via_QTS_bjson_decode_577
                                              br_if 18 (;@3;)
                                            end
                                            local.get 0
                                            local.get 1
                                            i32.const 72
                                            i32.add
                                            call $via_QTS_bjson_decode_62
                                            br_if 17 (;@3;)
                                            local.get 1
                                            i32.load offset=72
                                            local.tee 2
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            local.get 1
                                            local.get 5
                                            local.get 2
                                            call $fn_63
                                            local.tee 2
                                            i32.store offset=84
                                            local.get 2
                                            i32.eqz
                                            br_if 17 (;@3;)
                                            local.get 0
                                            local.get 2
                                            local.get 1
                                            i32.load offset=72
                                            call $via_QTS_bjson_decode_577
                                            br_if 17 (;@3;)
                                          end
                                          block  ;; label = @20
                                            local.get 1
                                            i32.load offset=60
                                            local.tee 4
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            i32.const 0
                                            local.set 2
                                            loop  ;; label = @21
                                              local.get 2
                                              local.get 4
                                              i32.ge_s
                                              br_if 1 (;@20;)
                                              local.get 0
                                              call $via_QTS_bjson_decode_182
                                              local.tee 11
                                              i64.const -4294967296
                                              i64.and
                                              i64.const 25769803776
                                              i64.eq
                                              br_if 18 (;@3;)
                                              local.get 1
                                              i32.load offset=56
                                              local.get 2
                                              i32.const 3
                                              i32.shl
                                              i32.add
                                              local.get 11
                                              i64.store
                                              local.get 2
                                              i32.const 1
                                              i32.add
                                              local.set 2
                                              local.get 1
                                              i32.load offset=60
                                              local.set 4
                                              br 0 (;@21;)
                                            end
                                            unreachable
                                          end
                                          local.get 5
                                          local.get 5
                                          i32.load
                                          i32.const 1
                                          i32.add
                                          i32.store
                                          local.get 1
                                          local.get 5
                                          i32.store offset=52
                                          br 18 (;@1;)
                                        end
                                        local.get 0
                                        i32.load8_u offset=33
                                        i32.eqz
                                        br_if 9 (;@9;)
                                        local.get 0
                                        i32.load
                                        local.set 4
                                        i64.const 25769803776
                                        local.set 10
                                        local.get 0
                                        local.get 3
                                        i32.const 32
                                        i32.add
                                        call $via_QTS_bjson_decode_183
                                        br_if 17 (;@1;)
                                        local.get 4
                                        local.get 3
                                        i32.load offset=32
                                        call $via_QTS_bjson_decode_657
                                        local.tee 1
                                        i32.eqz
                                        br_if 17 (;@1;)
                                        local.get 1
                                        local.get 1
                                        i32.load
                                        i32.const 1
                                        i32.add
                                        i32.store
                                        local.get 1
                                        i64.extend_i32_u
                                        i64.const -12884901888
                                        i64.or
                                        local.set 11
                                        local.get 0
                                        local.get 1
                                        i32.const 32
                                        i32.add
                                        call $via_QTS_bjson_decode_62
                                        br_if 14 (;@4;)
                                        block  ;; label = @19
                                          local.get 1
                                          i32.load offset=32
                                          local.tee 2
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 1
                                          local.get 2
                                          i32.store offset=36
                                          local.get 1
                                          local.get 4
                                          local.get 2
                                          i32.const 4
                                          i32.shl
                                          call $fn_63
                                          local.tee 2
                                          i32.store offset=28
                                          local.get 2
                                          i32.eqz
                                          br_if 15 (;@4;)
                                          i32.const 0
                                          local.set 2
                                          loop  ;; label = @20
                                            local.get 2
                                            local.get 1
                                            i32.load offset=32
                                            i32.ge_s
                                            br_if 1 (;@19;)
                                            local.get 0
                                            local.get 1
                                            i32.load offset=28
                                            local.get 2
                                            i32.const 4
                                            i32.shl
                                            i32.add
                                            local.tee 5
                                            call $via_QTS_bjson_decode_183
                                            br_if 16 (;@4;)
                                            local.get 0
                                            call $via_QTS_bjson_decode_182
                                            local.tee 12
                                            i64.const -4294967296
                                            i64.and
                                            i64.const 25769803776
                                            i64.eq
                                            br_if 16 (;@4;)
                                            local.get 5
                                            local.get 12
                                            i64.store offset=8
                                            local.get 2
                                            i32.const 1
                                            i32.add
                                            local.set 2
                                            br 0 (;@20;)
                                          end
                                          unreachable
                                        end
                                        local.get 0
                                        local.get 1
                                        i32.const 44
                                        i32.add
                                        call $via_QTS_bjson_decode_62
                                        br_if 14 (;@4;)
                                        block  ;; label = @19
                                          local.get 1
                                          i32.load offset=44
                                          local.tee 2
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 1
                                          local.get 2
                                          i32.store offset=48
                                          local.get 1
                                          local.get 4
                                          local.get 2
                                          i32.const 20
                                          i32.mul
                                          call $fn_63
                                          local.tee 2
                                          i32.store offset=40
                                          local.get 2
                                          i32.eqz
                                          br_if 15 (;@4;)
                                          i32.const 0
                                          local.set 2
                                          loop  ;; label = @20
                                            local.get 2
                                            local.get 1
                                            i32.load offset=44
                                            i32.ge_s
                                            br_if 1 (;@19;)
                                            local.get 1
                                            i32.load offset=40
                                            local.get 0
                                            local.get 3
                                            i32.const 128
                                            i32.add
                                            call $via_QTS_bjson_decode_202
                                            br_if 16 (;@4;)
                                            local.get 2
                                            i32.const 20
                                            i32.mul
                                            i32.add
                                            local.tee 5
                                            local.get 3
                                            i32.load8_u offset=128
                                            local.tee 7
                                            i32.store offset=8
                                            local.get 0
                                            local.get 5
                                            call $via_QTS_bjson_decode_62
                                            local.set 6
                                            block  ;; label = @21
                                              local.get 7
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 6
                                                i32.eqz
                                                br_if 1 (;@21;)
                                                br 18 (;@4;)
                                              end
                                              local.get 6
                                              br_if 17 (;@4;)
                                              local.get 0
                                              local.get 5
                                              i32.const 12
                                              i32.add
                                              call $via_QTS_bjson_decode_183
                                              br_if 17 (;@4;)
                                            end
                                            local.get 2
                                            i32.const 1
                                            i32.add
                                            local.set 2
                                            local.get 0
                                            local.get 5
                                            i32.const 16
                                            i32.add
                                            call $via_QTS_bjson_decode_183
                                            i32.eqz
                                            br_if 0 (;@20;)
                                          end
                                          br 15 (;@4;)
                                        end
                                        local.get 0
                                        local.get 1
                                        i32.const 56
                                        i32.add
                                        call $via_QTS_bjson_decode_62
                                        br_if 14 (;@4;)
                                        block  ;; label = @19
                                          local.get 1
                                          i32.load offset=56
                                          local.tee 2
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 1
                                          local.get 2
                                          i32.store offset=60
                                          local.get 1
                                          local.get 4
                                          local.get 2
                                          i32.const 2
                                          i32.shl
                                          call $fn_63
                                          local.tee 2
                                          i32.store offset=52
                                          local.get 2
                                          i32.eqz
                                          br_if 15 (;@4;)
                                          i32.const 0
                                          local.set 2
                                          loop  ;; label = @20
                                            local.get 2
                                            local.get 1
                                            i32.load offset=56
                                            i32.ge_s
                                            br_if 1 (;@19;)
                                            local.get 2
                                            i32.const 2
                                            i32.shl
                                            local.set 5
                                            local.get 2
                                            i32.const 1
                                            i32.add
                                            local.set 2
                                            local.get 0
                                            local.get 5
                                            local.get 1
                                            i32.load offset=52
                                            i32.add
                                            call $via_QTS_bjson_decode_62
                                            i32.eqz
                                            br_if 0 (;@20;)
                                          end
                                          br 15 (;@4;)
                                        end
                                        local.get 0
                                        local.get 1
                                        i32.const 68
                                        i32.add
                                        call $via_QTS_bjson_decode_62
                                        br_if 14 (;@4;)
                                        block  ;; label = @19
                                          local.get 1
                                          i32.load offset=68
                                          local.tee 2
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 1
                                          local.get 2
                                          i32.store offset=72
                                          local.get 1
                                          local.get 4
                                          local.get 2
                                          i32.const 4
                                          i32.shl
                                          call $fn_63
                                          local.tee 2
                                          i32.store offset=64
                                          local.get 2
                                          i32.eqz
                                          br_if 15 (;@4;)
                                          i32.const 0
                                          local.set 2
                                          loop  ;; label = @20
                                            local.get 2
                                            local.get 1
                                            i32.load offset=68
                                            i32.ge_s
                                            br_if 1 (;@19;)
                                            local.get 0
                                            local.get 1
                                            i32.load offset=64
                                            local.get 2
                                            i32.const 4
                                            i32.shl
                                            i32.add
                                            local.tee 5
                                            call $via_QTS_bjson_decode_62
                                            br_if 16 (;@4;)
                                            local.get 0
                                            local.get 3
                                            i32.const 140
                                            i32.add
                                            call $via_QTS_bjson_decode_202
                                            br_if 16 (;@4;)
                                            local.get 5
                                            local.get 3
                                            i32.load8_u offset=140
                                            i32.const 0
                                            i32.ne
                                            i32.store offset=4
                                            local.get 0
                                            local.get 5
                                            i32.const 8
                                            i32.add
                                            call $via_QTS_bjson_decode_183
                                            br_if 16 (;@4;)
                                            local.get 0
                                            local.get 5
                                            i32.const 12
                                            i32.add
                                            call $via_QTS_bjson_decode_62
                                            br_if 16 (;@4;)
                                            local.get 2
                                            i32.const 1
                                            i32.add
                                            local.set 2
                                            br 0 (;@20;)
                                          end
                                          unreachable
                                        end
                                        local.get 0
                                        local.get 3
                                        i32.const 128
                                        i32.add
                                        call $via_QTS_bjson_decode_202
                                        br_if 14 (;@4;)
                                        local.get 1
                                        local.get 3
                                        i32.load8_u offset=128
                                        i32.const 0
                                        i32.ne
                                        i32.store8 offset=100
                                        local.get 1
                                        local.get 0
                                        call $via_QTS_bjson_decode_182
                                        local.tee 12
                                        i64.store offset=88
                                        local.get 12
                                        i64.const -4294967296
                                        i64.and
                                        i64.const 25769803776
                                        i64.eq
                                        br_if 14 (;@4;)
                                        local.get 11
                                        local.set 10
                                        br 17 (;@1;)
                                      end
                                      block  ;; label = @18
                                        local.get 0
                                        local.get 0
                                        i32.load
                                        local.tee 1
                                        call $fn_103
                                        local.tee 10
                                        i32.wrap_i64
                                        call $via_QTS_bjson_decode_260
                                        br_if 0 (;@18;)
                                        local.get 0
                                        local.get 3
                                        i32.const 32
                                        i32.add
                                        call $via_QTS_bjson_decode_62
                                        br_if 0 (;@18;)
                                        i32.const 0
                                        local.set 2
                                        local.get 3
                                        i32.load offset=32
                                        local.set 5
                                        loop  ;; label = @19
                                          local.get 2
                                          local.get 5
                                          i32.eq
                                          br_if 18 (;@1;)
                                          local.get 0
                                          local.get 3
                                          i32.const 128
                                          i32.add
                                          call $via_QTS_bjson_decode_183
                                          br_if 1 (;@18;)
                                          local.get 0
                                          call $via_QTS_bjson_decode_182
                                          local.set 11
                                          local.get 3
                                          i32.load offset=128
                                          local.set 4
                                          local.get 11
                                          i64.const -4294967296
                                          i64.and
                                          i64.const 25769803776
                                          i64.eq
                                          if  ;; label = @20
                                            local.get 1
                                            local.get 4
                                            call $fn_25
                                            br 2 (;@18;)
                                          end
                                          local.get 1
                                          local.get 10
                                          local.get 4
                                          local.get 11
                                          i32.const 7
                                          call $fn_30
                                          local.get 1
                                          local.get 4
                                          call $fn_25
                                          local.get 2
                                          i32.const 1
                                          i32.add
                                          local.set 2
                                          i32.const 0
                                          i32.ge_s
                                          br_if 0 (;@19;)
                                        end
                                      end
                                      local.get 1
                                      local.get 10
                                      call $fn_19
                                      br 15 (;@2;)
                                    end
                                    local.get 0
                                    local.get 0
                                    i32.load
                                    local.tee 4
                                    call $fn_66
                                    local.tee 10
                                    i32.wrap_i64
                                    call $via_QTS_bjson_decode_260
                                    br_if 11 (;@5;)
                                    local.get 0
                                    local.get 3
                                    i32.const 32
                                    i32.add
                                    call $via_QTS_bjson_decode_62
                                    br_if 11 (;@5;)
                                    i32.const 4
                                    i32.const 7
                                    local.get 2
                                    i32.const 11
                                    i32.eq
                                    select
                                    local.set 5
                                    local.get 3
                                    i32.load offset=32
                                    local.set 6
                                    i32.const 0
                                    local.set 1
                                    loop  ;; label = @17
                                      local.get 1
                                      local.get 6
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 0
                                        call $via_QTS_bjson_decode_182
                                        local.tee 11
                                        i64.const -4294967296
                                        i64.and
                                        i64.const 25769803776
                                        i64.eq
                                        br_if 13 (;@5;)
                                        local.get 4
                                        local.get 10
                                        local.get 1
                                        local.get 11
                                        local.get 5
                                        call $fn_196
                                        local.get 1
                                        i32.const 1
                                        i32.add
                                        local.set 1
                                        i32.const 0
                                        i32.ge_s
                                        br_if 1 (;@17;)
                                        br 13 (;@5;)
                                      end
                                    end
                                    local.get 2
                                    i32.const 11
                                    i32.ne
                                    br_if 15 (;@1;)
                                    local.get 0
                                    call $via_QTS_bjson_decode_182
                                    local.tee 11
                                    i64.const -4294967296
                                    i64.and
                                    local.tee 12
                                    i64.const 12884901888
                                    i64.ne
                                    if  ;; label = @17
                                      local.get 12
                                      i64.const 25769803776
                                      i64.eq
                                      br_if 12 (;@5;)
                                      local.get 4
                                      local.get 10
                                      i32.const 116
                                      local.get 11
                                      i32.const 0
                                      call $fn_30
                                      i32.const 0
                                      i32.lt_s
                                      br_if 12 (;@5;)
                                    end
                                    local.get 4
                                    local.get 10
                                    call $fn_381
                                    drop
                                    br 15 (;@1;)
                                  end
                                  local.get 0
                                  i32.load
                                  local.set 1
                                  i64.const 25769803776
                                  local.set 10
                                  local.get 0
                                  local.get 3
                                  i32.const 136
                                  i32.add
                                  call $via_QTS_bjson_decode_202
                                  br_if 14 (;@1;)
                                  local.get 3
                                  i32.load8_u offset=136
                                  local.tee 4
                                  i32.const 12
                                  i32.ge_u
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const 4082
                                    i32.const 0
                                    call $fn_22
                                    br 15 (;@1;)
                                  end
                                  local.get 0
                                  local.get 3
                                  i32.const 140
                                  i32.add
                                  call $via_QTS_bjson_decode_62
                                  br_if 14 (;@1;)
                                  local.get 0
                                  local.get 3
                                  i32.const 128
                                  i32.add
                                  call $via_QTS_bjson_decode_62
                                  br_if 14 (;@1;)
                                  local.get 0
                                  i32.load offset=40
                                  local.set 5
                                  i64.const 12884901888
                                  local.set 10
                                  i64.const 12884901888
                                  local.set 11
                                  block  ;; label = @16
                                    local.get 0
                                    i32.const 0
                                    call $via_QTS_bjson_decode_260
                                    br_if 0 (;@16;)
                                    i64.const 25769803776
                                    local.set 10
                                    local.get 0
                                    call $via_QTS_bjson_decode_182
                                    local.tee 11
                                    i64.const -4294967296
                                    i64.and
                                    i64.const 25769803776
                                    i64.eq
                                    br_if 15 (;@1;)
                                    local.get 1
                                    local.get 11
                                    call $fn_485
                                    i32.eqz
                                    br_if 10 (;@6;)
                                    local.get 3
                                    local.get 11
                                    i64.store offset=32
                                    local.get 3
                                    block (result i64)  ;; label = @17
                                      local.get 3
                                      i32.load offset=128
                                      local.tee 2
                                      i32.const 0
                                      i32.ge_s
                                      if  ;; label = @18
                                        local.get 2
                                        i64.extend_i32_u
                                        br 1 (;@17;)
                                      end
                                      i64.const -42949672960
                                      local.get 2
                                      f64.convert_i32_u
                                      i64.reinterpret_f64
                                      local.tee 10
                                      i64.const 9221120279990763520
                                      i64.sub
                                      local.get 10
                                      i64.const 9218868437227405312
                                      i64.gt_u
                                      select
                                    end
                                    i64.store offset=40
                                    local.get 3
                                    block (result i64)  ;; label = @17
                                      local.get 3
                                      i32.load offset=140
                                      local.tee 2
                                      i32.const 0
                                      i32.ge_s
                                      if  ;; label = @18
                                        local.get 2
                                        i64.extend_i32_u
                                        br 1 (;@17;)
                                      end
                                      i64.const -42949672960
                                      local.get 2
                                      f64.convert_i32_u
                                      i64.reinterpret_f64
                                      local.tee 10
                                      i64.const 9221120279990763520
                                      i64.sub
                                      local.get 10
                                      i64.const 9218868437227405312
                                      i64.gt_u
                                      select
                                    end
                                    i64.store offset=48
                                    local.get 1
                                    i64.const 12884901888
                                    local.get 0
                                    local.get 3
                                    i32.const 32
                                    i32.add
                                    local.get 4
                                    i32.const 21
                                    i32.add
                                    i32.const 255
                                    i32.and
                                    call $via_QTS_bjson_decode_493
                                    local.tee 10
                                    i64.const -4294967296
                                    i64.and
                                    i64.const 25769803776
                                    i64.eq
                                    br_if 0 (;@16;)
                                    local.get 0
                                    i32.load offset=32
                                    i32.const 16777216
                                    i32.lt_u
                                    br_if 10 (;@6;)
                                    local.get 0
                                    i32.load offset=36
                                    local.get 5
                                    i32.const 2
                                    i32.shl
                                    i32.add
                                    local.get 10
                                    i64.store32
                                    br 10 (;@6;)
                                  end
                                  local.get 1
                                  local.get 11
                                  call $fn_19
                                  local.get 1
                                  local.get 10
                                  call $fn_19
                                  br 13 (;@2;)
                                end
                                local.get 0
                                i32.load
                                local.set 1
                                i64.const 25769803776
                                local.set 10
                                local.get 0
                                local.get 3
                                i32.const 128
                                i32.add
                                call $via_QTS_bjson_decode_62
                                br_if 13 (;@1;)
                                local.get 0
                                local.get 3
                                i32.const 140
                                i32.add
                                call $via_QTS_bjson_decode_62
                                br_if 13 (;@1;)
                                local.get 3
                                i32.load offset=140
                                local.tee 2
                                local.get 3
                                i32.load offset=128
                                local.tee 4
                                i32.lt_u
                                if  ;; label = @15
                                  local.get 1
                                  i32.const 9823
                                  i32.const 0
                                  call $fn_22
                                  br 14 (;@1;)
                                end
                                local.get 2
                                i32.const -1
                                i32.eq
                                if (result i32)  ;; label = @15
                                  i32.const 0
                                else
                                  local.get 3
                                  local.get 2
                                  i64.extend_i32_u
                                  i64.store offset=32
                                  local.get 3
                                  i32.const 32
                                  i32.add
                                end
                                local.set 2
                                local.get 0
                                i32.load offset=12
                                local.get 0
                                i32.load offset=8
                                local.tee 5
                                i32.sub
                                local.get 4
                                i32.lt_u
                                br_if 7 (;@7;)
                                block  ;; label = @15
                                  local.get 1
                                  i64.const 12884901888
                                  local.get 4
                                  i64.extend_i32_u
                                  local.get 2
                                  i32.const 19
                                  local.get 5
                                  i32.const 44
                                  i32.const 1
                                  call $fn_298
                                  local.tee 11
                                  i64.const -4294967296
                                  i64.and
                                  i64.const 25769803776
                                  i64.eq
                                  br_if 0 (;@15;)
                                  local.get 0
                                  local.get 11
                                  i32.wrap_i64
                                  call $via_QTS_bjson_decode_260
                                  br_if 0 (;@15;)
                                  local.get 0
                                  local.get 0
                                  i32.load offset=8
                                  local.get 4
                                  i32.add
                                  i32.store offset=8
                                  local.get 11
                                  local.set 10
                                  br 14 (;@1;)
                                end
                                local.get 1
                                local.get 11
                                call $fn_19
                                br 13 (;@1;)
                              end
                              local.get 0
                              i32.load8_u offset=32
                              i32.eqz
                              br_if 4 (;@9;)
                              local.get 1
                              i32.load offset=16
                              i32.load offset=220
                              i32.eqz
                              br_if 4 (;@9;)
                              local.get 0
                              i32.load
                              local.set 1
                              i64.const 25769803776
                              local.set 10
                              local.get 0
                              local.get 3
                              i32.const 140
                              i32.add
                              call $via_QTS_bjson_decode_62
                              br_if 12 (;@1;)
                              local.get 0
                              local.get 3
                              i32.const 136
                              i32.add
                              call $via_QTS_bjson_decode_62
                              br_if 12 (;@1;)
                              local.get 3
                              i32.load offset=136
                              local.tee 2
                              local.get 3
                              i32.load offset=140
                              local.tee 4
                              i32.lt_u
                              if  ;; label = @14
                                local.get 1
                                i32.const 9823
                                i32.const 0
                                call $fn_22
                                br 13 (;@1;)
                              end
                              local.get 2
                              i32.const -1
                              i32.eq
                              if (result i32)  ;; label = @14
                                i32.const 0
                              else
                                local.get 3
                                local.get 2
                                i64.extend_i32_u
                                i64.store offset=32
                                local.get 3
                                i32.const 32
                                i32.add
                              end
                              local.set 2
                              local.get 0
                              local.get 3
                              i32.const 128
                              i32.add
                              call $via_QTS_bjson_decode_821
                              br_if 12 (;@1;)
                              block  ;; label = @14
                                local.get 1
                                i64.const 12884901888
                                local.get 4
                                i64.extend_i32_u
                                local.get 2
                                i32.const 20
                                local.get 3
                                i32.load offset=128
                                i32.const 0
                                i32.const 0
                                call $fn_298
                                local.tee 11
                                i64.const -4294967296
                                i64.and
                                i64.const 25769803776
                                i64.eq
                                br_if 0 (;@14;)
                                local.get 0
                                local.get 11
                                i32.wrap_i64
                                call $via_QTS_bjson_decode_260
                                br_if 0 (;@14;)
                                local.get 11
                                local.set 10
                                br 13 (;@1;)
                              end
                              local.get 1
                              local.get 11
                              call $fn_19
                              br 12 (;@1;)
                            end
                            local.get 0
                            i32.load
                            local.set 1
                            i64.const 25769803776
                            local.set 10
                            i64.const 12884901888
                            local.set 12
                            block  ;; label = @13
                              local.get 0
                              call $via_QTS_bjson_decode_182
                              local.tee 13
                              i64.const -4294967296
                              i64.and
                              i64.const 25769803776
                              i64.eq
                              br_if 0 (;@13;)
                              local.get 13
                              i64.const 32
                              i64.shr_u
                              local.tee 11
                              i64.eqz
                              local.get 11
                              i32.wrap_i64
                              i32.const 9
                              i32.add
                              i32.const 16
                              i32.gt_u
                              i32.or
                              i32.eqz
                              if  ;; label = @14
                                local.get 1
                                i32.const 14367
                                i32.const 0
                                call $fn_22
                                br 1 (;@13;)
                              end
                              i64.const 25769803776
                              local.set 12
                              local.get 1
                              local.get 1
                              i32.load offset=56
                              i64.load offset=80
                              i32.const 10
                              call $fn_105
                              local.tee 11
                              i64.const 25769803776
                              i64.eq
                              br_if 0 (;@13;)
                              local.get 0
                              local.get 11
                              i32.wrap_i64
                              call $via_QTS_bjson_decode_260
                              i32.eqz
                              br_if 5 (;@8;)
                              local.get 11
                              local.set 12
                            end
                            local.get 1
                            local.get 13
                            call $fn_19
                            local.get 1
                            local.get 12
                            call $fn_19
                            br 11 (;@1;)
                          end
                          local.get 0
                          i32.load
                          local.set 1
                          i64.const 25769803776
                          local.set 10
                          i64.const 12884901888
                          local.set 11
                          block  ;; label = @12
                            local.get 0
                            call $via_QTS_bjson_decode_182
                            local.tee 12
                            i64.const -4294967296
                            i64.and
                            i64.const 25769803776
                            i64.eq
                            br_if 0 (;@12;)
                            local.get 1
                            local.get 12
                            call $fn_38
                            local.tee 11
                            i64.const -4294967296
                            i64.and
                            i64.const 25769803776
                            i64.eq
                            br_if 0 (;@12;)
                            local.get 0
                            local.get 11
                            i32.wrap_i64
                            call $via_QTS_bjson_decode_260
                            br_if 0 (;@12;)
                            local.get 1
                            local.get 12
                            call $fn_19
                            local.get 11
                            local.set 10
                            br 11 (;@1;)
                          end
                          local.get 1
                          local.get 12
                          call $fn_19
                          local.get 1
                          local.get 11
                          call $fn_19
                          br 10 (;@1;)
                        end
                        i64.const 25769803776
                        local.set 10
                        local.get 0
                        local.get 3
                        i32.const 32
                        i32.add
                        call $via_QTS_bjson_decode_62
                        br_if 9 (;@1;)
                        local.get 3
                        i32.load offset=32
                        local.tee 2
                        i32.eqz
                        if  ;; label = @11
                          i64.const 30064771072
                          local.set 10
                          br 10 (;@1;)
                        end
                        local.get 0
                        i32.load
                        local.get 2
                        i32.const 1
                        i32.sub
                        i32.const 2
                        i32.shr_u
                        i32.const 1
                        i32.add
                        call $fn_89
                        local.tee 4
                        i32.eqz
                        br_if 9 (;@1;)
                        local.get 4
                        i32.const 8
                        i32.add
                        local.set 6
                        local.get 2
                        i32.const 2
                        i32.shr_u
                        local.set 7
                        i32.const 0
                        local.set 1
                        loop  ;; label = @11
                          local.get 1
                          local.get 7
                          i32.ne
                          if  ;; label = @12
                            local.get 0
                            i32.load offset=12
                            local.get 0
                            i32.load offset=8
                            local.tee 5
                            i32.sub
                            i32.const 3
                            i32.le_s
                            br_if 5 (;@7;)
                            local.get 5
                            i32.load align=1
                            local.set 8
                            local.get 0
                            local.get 5
                            i32.const 4
                            i32.add
                            i32.store offset=8
                            local.get 6
                            local.get 1
                            i32.const 2
                            i32.shl
                            i32.add
                            local.get 8
                            i32.store
                            local.get 1
                            i32.const 1
                            i32.add
                            local.set 1
                            br 1 (;@11;)
                          end
                        end
                        local.get 2
                        i32.const 3
                        i32.and
                        local.tee 5
                        if  ;; label = @11
                          i32.const 0
                          local.set 1
                          i32.const 0
                          local.set 2
                          loop  ;; label = @12
                            local.get 1
                            local.get 5
                            i32.ne
                            if  ;; label = @13
                              local.get 0
                              local.get 3
                              i32.const 128
                              i32.add
                              call $via_QTS_bjson_decode_202
                              br_if 12 (;@1;)
                              local.get 3
                              i32.load8_u offset=128
                              local.get 1
                              i32.const 3
                              i32.shl
                              i32.shl
                              local.get 2
                              i32.or
                              local.set 2
                              local.get 1
                              i32.const 1
                              i32.add
                              local.set 1
                              br 1 (;@12;)
                            end
                          end
                          local.get 4
                          i32.const 4
                          i32.add
                          local.get 4
                          i32.load offset=4
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 2
                          i32.const 32
                          local.get 5
                          i32.const 3
                          i32.shl
                          i32.sub
                          local.tee 1
                          i32.shl
                          local.get 1
                          i32.shr_s
                          i32.store
                        end
                        local.get 0
                        i32.load
                        local.get 4
                        call $fn_194
                        local.set 10
                        br 9 (;@1;)
                      end
                      local.get 0
                      i32.load offset=32
                      i32.const 16777215
                      i32.le_u
                      if  ;; label = @10
                        local.get 1
                        i32.const 17441
                        i32.const 0
                        call $fn_149
                        br 8 (;@2;)
                      end
                      local.get 0
                      local.get 3
                      i32.const 32
                      i32.add
                      call $via_QTS_bjson_decode_62
                      br_if 7 (;@2;)
                      local.get 3
                      i32.load offset=32
                      local.tee 2
                      local.get 0
                      i32.load offset=40
                      local.tee 4
                      i32.ge_u
                      if  ;; label = @10
                        local.get 3
                        local.get 4
                        i32.store offset=20
                        local.get 3
                        local.get 2
                        i32.store offset=16
                        local.get 1
                        i32.const 22556
                        local.get 3
                        i32.const 16
                        i32.add
                        call $fn_149
                        br 8 (;@2;)
                      end
                      local.get 0
                      i32.load offset=36
                      local.get 2
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.tee 0
                      local.get 0
                      i32.load
                      i32.const 1
                      i32.add
                      i32.store
                      local.get 0
                      i64.extend_i32_u
                      i64.const -4294967296
                      i64.or
                      local.set 10
                      br 8 (;@1;)
                    end
                    local.get 0
                    i32.load offset=4
                    local.set 4
                    local.get 0
                    i32.load offset=8
                    local.set 0
                    local.get 3
                    local.get 2
                    i32.store
                    local.get 3
                    local.get 0
                    local.get 4
                    i32.sub
                    i32.store offset=4
                    local.get 1
                    i32.const 22528
                    local.get 3
                    call $fn_149
                    br 6 (;@2;)
                  end
                  local.get 1
                  local.get 11
                  local.get 13
                  call $fn_178
                  drop
                  local.get 11
                  local.set 10
                  br 6 (;@1;)
                end
                local.get 0
                call $via_QTS_bjson_decode_205
                br 5 (;@1;)
              end
              local.get 1
              local.get 11
              call $fn_19
              br 4 (;@1;)
            end
            local.get 4
            local.get 10
            call $fn_19
            br 2 (;@2;)
          end
          local.get 4
          local.get 11
          call $fn_19
          br 2 (;@1;)
        end
        local.get 5
        local.get 10
        call $fn_19
      end
      i64.const 25769803776
      local.set 10
    end
    local.get 3
    i32.const 144
    i32.add
    global.set 0
    local.get 10)
  ;; Function 183
  ;; Direct call path from QTS_bjson_decode
  (func $via_QTS_bjson_decode_183 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block (result i32)  ;; label = @1
      i32.const -1
      local.get 0
      local.get 3
      i32.const 12
      i32.add
      call $via_QTS_bjson_decode_62
      br_if 0 (;@1;)
      drop
      local.get 3
      i32.load offset=12
      local.tee 4
      i32.const 1
      i32.shr_u
      local.set 2
      local.get 4
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        local.get 2
        i32.const -2147483648
        i32.or
        i32.store
        i32.const 0
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 2
      call $via_QTS_bjson_decode_819
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 184
  ;; Direct call path from QTS_bjson_encode
  (func $via_QTS_bjson_encode_184 (type 0) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.const 4
      i32.add
      local.get 1
      i32.const 0
      i32.lt_s
      if (result i32)  ;; label = @2
        local.get 1
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
      else
        local.get 0
        local.get 2
        i32.const 12
        i32.add
        local.get 1
        call $via_QTS_bjson_encode_822
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=12
        i32.const 1
        i32.shl
      end
      call $via_QTS_bjson_encode_42
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 185
  (func $fn_185 (type 60) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    i32.const 2
    local.set 12
    i32.const 1
    local.set 13
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=52
                local.tee 8
                call $fn_152
                local.tee 9
                i32.const 67
                i32.sub
                br_table 4 (;@2;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 1 (;@5;) 0 (;@6;)
              end
              block  ;; label = @6
                local.get 9
                i32.const 61
                i32.ne
                if  ;; label = @7
                  local.get 9
                  i32.const 189
                  i32.eq
                  br_if 1 (;@6;)
                  local.get 9
                  i32.const 182
                  i32.ne
                  br_if 3 (;@4;)
                  local.get 8
                  i32.load offset=256
                  local.get 8
                  i32.load offset=280
                  i32.add
                  local.tee 11
                  i32.load offset=1 align=1
                  local.tee 10
                  i32.const 8
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 11
                  i32.load16_u offset=5 align=1
                  local.set 11
                  local.get 10
                  i32.const 62
                  i32.ne
                  if  ;; label = @8
                    local.get 10
                    i32.const 117
                    i32.eq
                    br_if 4 (;@4;)
                    local.get 10
                    i32.const 81
                    i32.ne
                    br_if 5 (;@3;)
                  end
                  local.get 8
                  i32.load8_u offset=106
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 4 (;@3;)
                  local.get 0
                  i32.const 15934
                  i32.const 0
                  call $via_QTS_Dump_27
                  br 6 (;@1;)
                end
                local.get 8
                i32.load offset=256
                local.get 8
                i32.load offset=280
                i32.add
                i32.load offset=1 align=1
                local.set 10
                i32.const 1
                local.set 12
                br 4 (;@2;)
              end
              local.get 8
              i32.load offset=256
              local.get 8
              i32.load offset=280
              i32.add
              local.tee 7
              i32.load16_u offset=5 align=1
              local.set 11
              local.get 7
              i32.load offset=1 align=1
              local.set 10
              i32.const 1
              local.set 12
              br 3 (;@2;)
            end
            i32.const 3
            local.set 12
            br 2 (;@2;)
          end
          local.get 7
          i32.const -69
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.const 16461
            i32.const 0
            call $via_QTS_Dump_27
            br 3 (;@1;)
          end
          local.get 7
          i32.const -2
          i32.and
          i32.const -108
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.const 17120
            i32.const 0
            call $via_QTS_Dump_27
            br 3 (;@1;)
          end
          local.get 7
          i32.const -33
          i32.and
          i32.const 91
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.const 6379
            i32.const 0
            call $via_QTS_Dump_27
            br 3 (;@1;)
          end
          local.get 0
          i32.const 16494
          i32.const 0
          call $via_QTS_Dump_27
          br 2 (;@1;)
        end
        i32.const 2
        i32.const 0
        local.get 8
        local.get 11
        call $fn_857
        local.tee 13
        select
        local.set 12
        local.get 13
        i32.eqz
        local.set 14
      end
      local.get 8
      i32.load offset=280
      local.set 15
      i32.const -1
      local.set 7
      local.get 8
      i32.const -1
      i32.store offset=280
      local.get 8
      local.get 15
      i32.store offset=260
      block  ;; label = @2
        local.get 6
        if  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 9
                  i32.const 67
                  i32.sub
                  br_table 1 (;@6;) 3 (;@4;) 3 (;@4;) 3 (;@4;) 2 (;@5;) 0 (;@7;)
                end
                block  ;; label = @7
                  local.get 9
                  i32.const 61
                  i32.ne
                  if  ;; label = @8
                    local.get 9
                    i32.const 189
                    i32.eq
                    br_if 1 (;@7;)
                    local.get 9
                    i32.const 182
                    i32.ne
                    br_if 4 (;@4;)
                    local.get 14
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      call $fn_58
                      local.tee 7
                      i32.const 0
                      i32.lt_s
                      br_if 8 (;@1;)
                      local.get 0
                      i32.load offset=52
                      i32.const 185
                      call $fn_20
                      local.get 0
                      local.get 10
                      call $fn_29
                      local.get 0
                      i32.load offset=52
                      i32.const 256
                      i32.add
                      local.get 7
                      call $via_QTS_bjson_encode_31
                      local.get 0
                      i32.load offset=52
                      i32.const 256
                      i32.add
                      local.get 11
                      call $via_QTS_bjson_encode_26
                      local.get 8
                      local.get 7
                      i32.const 1
                      call $fn_106
                      drop
                      i32.const 59
                      local.set 9
                      local.get 0
                      i32.load offset=52
                      i32.const 59
                      call $fn_20
                      br 7 (;@2;)
                    end
                    i32.const 182
                    local.set 9
                    local.get 8
                    i32.const 182
                    call $fn_20
                    local.get 0
                    local.get 10
                    call $fn_29
                    local.get 0
                    i32.load offset=52
                    i32.const 256
                    i32.add
                    local.get 11
                    call $via_QTS_bjson_encode_26
                    br 6 (;@2;)
                  end
                  local.get 8
                  i32.const 62
                  call $fn_20
                  local.get 0
                  local.get 10
                  call $fn_29
                  i32.const 61
                  local.set 9
                  br 5 (;@2;)
                end
                local.get 8
                i32.const 190
                call $fn_20
                local.get 0
                local.get 10
                call $fn_29
                local.get 0
                i32.load offset=52
                i32.const 256
                i32.add
                local.get 11
                call $via_QTS_bjson_encode_26
                i32.const 189
                local.set 9
                br 4 (;@2;)
              end
              local.get 8
              i32.const 69
              call $fn_20
              i32.const 67
              local.set 9
              br 3 (;@2;)
            end
            local.get 8
            i32.const 112
            call $fn_20
            local.get 0
            i32.load offset=52
            i32.const 20
            call $fn_20
            i32.const 71
            local.set 9
            local.get 0
            i32.load offset=52
            i32.const 71
            call $fn_20
            br 2 (;@2;)
          end
          call $fn_46
          unreachable
        end
        local.get 13
        i32.const 1
        i32.xor
        local.get 9
        i32.const 182
        i32.ne
        i32.or
        br_if 0 (;@2;)
        local.get 0
        call $fn_58
        local.tee 7
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=52
        i32.const 185
        call $fn_20
        local.get 0
        local.get 10
        call $fn_29
        local.get 0
        i32.load offset=52
        i32.const 256
        i32.add
        local.get 7
        call $via_QTS_bjson_encode_31
        local.get 0
        i32.load offset=52
        i32.const 256
        i32.add
        local.get 11
        call $via_QTS_bjson_encode_26
        local.get 8
        local.get 7
        i32.const 1
        call $fn_106
        drop
        i32.const 59
        local.set 9
      end
      local.get 1
      local.get 9
      i32.store
      local.get 2
      local.get 11
      i32.store
      local.get 3
      local.get 10
      i32.store
      local.get 4
      local.get 7
      i32.store
      local.get 5
      if  ;; label = @2
        local.get 5
        local.get 12
        i32.store
      end
      i32.const 0
      return
    end
    i32.const -1)
  ;; Function 186
  (func $fn_186 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=8
              local.tee 2
              i32.const 40
              i32.ne
              if  ;; label = @6
                local.get 2
                i32.const -41
                i32.ne
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=52
                local.tee 2
                i32.load8_u offset=104
                i32.const 1
                i32.and
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.const 16779
                  i32.const 0
                  call $via_QTS_Dump_27
                  br 5 (;@2;)
                end
                local.get 2
                i32.load offset=100
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.const 11172
                  i32.const 0
                  call $via_QTS_Dump_27
                  br 5 (;@2;)
                end
                i32.const -1
                local.set 2
                local.get 0
                call $fn_23
                br_if 5 (;@1;)
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 0
                        i32.load offset=8
                        local.tee 3
                        i32.const 41
                        i32.sub
                        br_table 2 (;@8;) 1 (;@9;) 1 (;@9;) 2 (;@8;) 0 (;@10;)
                      end
                      local.get 3
                      i32.const 93
                      i32.eq
                      local.get 3
                      i32.const 58
                      i32.sub
                      i32.const 2
                      i32.lt_u
                      i32.or
                      local.get 3
                      i32.const 125
                      i32.eq
                      i32.or
                      br_if 1 (;@8;)
                    end
                    local.get 0
                    i32.load offset=32
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const 42
                    i32.ne
                    if (result i32)  ;; label = @9
                      i32.const 0
                    else
                      local.get 0
                      call $fn_23
                      br_if 8 (;@1;)
                      i32.const 1
                    end
                    local.set 3
                    local.get 0
                    local.get 1
                    call $fn_186
                    i32.eqz
                    br_if 1 (;@7;)
                    br 7 (;@1;)
                  end
                  local.get 0
                  i32.load offset=52
                  i32.const 6
                  call $fn_20
                  i32.const 0
                  local.set 3
                end
                local.get 0
                i32.load offset=52
                local.tee 2
                i32.load8_u offset=104
                local.set 1
                local.get 3
                if  ;; label = @7
                  local.get 0
                  call $fn_58
                  local.set 3
                  local.get 0
                  call $fn_58
                  local.set 2
                  local.get 0
                  i32.load offset=52
                  i32.const 124
                  i32.const 123
                  local.get 1
                  i32.const 3
                  i32.eq
                  local.tee 5
                  local.tee 7
                  select
                  call $fn_20
                  local.get 0
                  i32.load offset=52
                  i32.const 14
                  call $fn_20
                  local.get 0
                  i32.load offset=52
                  i32.const 6
                  call $fn_20
                  local.get 0
                  i32.load offset=52
                  i32.const 6
                  call $fn_20
                  local.get 0
                  local.get 3
                  call $fn_36
                  local.get 0
                  i32.load offset=52
                  i32.const 131
                  call $fn_20
                  local.get 5
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=52
                    i32.const 137
                    call $fn_20
                  end
                  local.get 0
                  i32.load offset=52
                  i32.const 128
                  call $fn_20
                  local.get 0
                  i32.load offset=52
                  i32.const 62
                  call $fn_20
                  local.get 0
                  i32.const 109
                  call $fn_29
                  local.get 0
                  i32.const 105
                  i32.const -1
                  call $fn_35
                  local.set 5
                  local.get 0
                  local.get 2
                  call $fn_36
                  local.get 0
                  i32.load offset=52
                  local.set 6
                  block  ;; label = @8
                    local.get 7
                    i32.eqz
                    if  ;; label = @9
                      local.get 6
                      i32.const 135
                      call $fn_20
                      br 1 (;@8;)
                    end
                    local.get 6
                    i32.const 61
                    call $fn_20
                    local.get 0
                    i32.const 68
                    call $fn_29
                    local.get 0
                    i32.load offset=52
                    i32.const 136
                    call $fn_20
                  end
                  local.get 0
                  i32.load offset=52
                  i32.const 17
                  call $fn_20
                  local.get 0
                  i32.const 105
                  i32.const -1
                  call $fn_35
                  local.set 6
                  local.get 0
                  i32.load offset=52
                  i32.const 14
                  call $fn_20
                  local.get 0
                  i32.const 106
                  local.get 3
                  call $fn_35
                  drop
                  local.get 0
                  local.get 6
                  call $fn_36
                  local.get 0
                  i32.load offset=52
                  i32.const 1
                  call $fn_20
                  local.get 0
                  i32.load offset=52
                  i32.const 256
                  i32.add
                  i32.const 2
                  call $via_QTS_bjson_encode_31
                  local.get 0
                  i32.load offset=52
                  i32.const 169
                  call $fn_20
                  local.get 0
                  i32.const 105
                  i32.const -1
                  call $fn_35
                  local.set 3
                  local.get 1
                  i32.const 3
                  i32.ne
                  local.tee 6
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=52
                    i32.const 137
                    call $fn_20
                  end
                  local.get 0
                  i32.load offset=52
                  i32.const 132
                  call $fn_20
                  local.get 0
                  i32.load offset=52
                  i32.const 256
                  i32.add
                  i32.const 0
                  call $fn_21
                  local.get 0
                  i32.const 105
                  i32.const -1
                  call $fn_35
                  local.set 7
                  local.get 6
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=52
                    i32.const 137
                    call $fn_20
                  end
                  local.get 0
                  i32.load offset=52
                  i32.const 128
                  call $fn_20
                  local.get 0
                  i32.load offset=52
                  i32.const 62
                  call $fn_20
                  local.get 0
                  i32.const 109
                  call $fn_29
                  local.get 0
                  i32.const 104
                  local.get 2
                  call $fn_35
                  drop
                  local.get 0
                  i32.load offset=52
                  i32.const 61
                  call $fn_20
                  local.get 0
                  i32.const 68
                  call $fn_29
                  local.get 0
                  local.get 7
                  call $fn_36
                  local.get 0
                  i32.load offset=52
                  i32.const 15
                  call $fn_20
                  local.get 0
                  i32.load offset=52
                  i32.const 15
                  call $fn_20
                  local.get 0
                  i32.load offset=52
                  i32.const 15
                  call $fn_20
                  local.get 0
                  i32.const 1
                  call $fn_268
                  local.get 0
                  local.get 3
                  call $fn_36
                  local.get 0
                  i32.load offset=52
                  i32.const 132
                  call $fn_20
                  local.get 0
                  i32.load offset=52
                  i32.const 256
                  i32.add
                  i32.const 1
                  call $fn_21
                  local.get 0
                  i32.const 105
                  i32.const -1
                  call $fn_35
                  local.set 3
                  local.get 1
                  i32.const 3
                  i32.ne
                  local.tee 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=52
                    i32.const 137
                    call $fn_20
                  end
                  local.get 0
                  i32.load offset=52
                  i32.const 128
                  call $fn_20
                  local.get 0
                  i32.load offset=52
                  i32.const 62
                  call $fn_20
                  local.get 0
                  i32.const 109
                  call $fn_29
                  local.get 0
                  i32.const 104
                  local.get 2
                  call $fn_35
                  drop
                  local.get 0
                  i32.const 106
                  local.get 5
                  call $fn_35
                  drop
                  local.get 0
                  local.get 3
                  call $fn_36
                  local.get 0
                  i32.load offset=52
                  i32.const 132
                  call $fn_20
                  local.get 0
                  i32.load offset=52
                  i32.const 256
                  i32.add
                  i32.const 2
                  call $fn_21
                  local.get 0
                  i32.const 105
                  i32.const -1
                  call $fn_35
                  local.set 2
                  local.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=52
                    i32.const 137
                    call $fn_20
                  end
                  local.get 0
                  local.get 2
                  call $fn_36
                  local.get 0
                  i32.load offset=52
                  i32.const 49
                  call $fn_20
                  i32.const 0
                  local.set 2
                  local.get 0
                  i32.const 0
                  call $fn_29
                  local.get 0
                  i32.load offset=52
                  i32.const 256
                  i32.add
                  i32.const 4
                  call $fn_21
                  local.get 0
                  local.get 5
                  call $fn_36
                  local.get 0
                  i32.load offset=52
                  i32.const 61
                  call $fn_20
                  local.get 0
                  i32.const 68
                  call $fn_29
                  local.get 0
                  i32.load offset=52
                  i32.const 15
                  call $fn_20
                  local.get 0
                  i32.load offset=52
                  i32.const 15
                  call $fn_20
                  local.get 0
                  i32.load offset=52
                  i32.const 15
                  call $fn_20
                  br 6 (;@1;)
                end
                local.get 1
                i32.const 3
                i32.eq
                if (result i32)  ;; label = @7
                  local.get 2
                  i32.const 137
                  call $fn_20
                  local.get 0
                  i32.load offset=52
                else
                  local.get 2
                end
                i32.const 134
                call $fn_20
                local.get 0
                i32.const 104
                i32.const -1
                call $fn_35
                local.set 1
                local.get 0
                i32.const 1
                call $fn_268
                br 2 (;@4;)
              end
              local.get 0
              i32.const 0
              i32.const 1
              call $fn_167
              i32.const -92
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              i32.const 3
              i32.const 0
              local.get 0
              i32.load offset=12
              call $fn_210
              local.set 2
              br 4 (;@1;)
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.const 137
                call $fn_73
                if  ;; label = @7
                  local.get 0
                  i32.load offset=44
                  i32.const 1
                  call $fn_99
                  local.tee 2
                  i32.const -59
                  i32.eq
                  local.get 2
                  i32.const 10
                  i32.eq
                  i32.or
                  br_if 2 (;@5;)
                  local.get 0
                  i32.load offset=32
                  local.set 6
                  local.get 0
                  i32.load offset=12
                  local.set 3
                  i32.const -1
                  local.set 2
                  local.get 0
                  call $fn_23
                  br_if 6 (;@1;)
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=8
                    local.tee 5
                    i32.const 40
                    i32.eq
                    if (result i32)  ;; label = @9
                      local.get 0
                      i32.const 0
                      i32.const 1
                      call $fn_167
                      i32.const -92
                      i32.eq
                      br_if 1 (;@8;)
                      local.get 0
                      i32.load offset=8
                    else
                      local.get 5
                    end
                    i32.const -125
                    i32.ne
                    br_if 2 (;@6;)
                    local.get 0
                    i32.load offset=24
                    br_if 2 (;@6;)
                    local.get 0
                    i32.load offset=44
                    i32.const 1
                    call $fn_99
                    i32.const -92
                    i32.ne
                    br_if 2 (;@6;)
                  end
                  local.get 0
                  i32.const 3
                  i32.const 2
                  local.get 3
                  call $fn_210
                  local.set 2
                  br 6 (;@1;)
                end
                local.get 0
                i32.load offset=8
                local.tee 2
                i32.const -125
                i32.eq
                if (result i32)  ;; label = @7
                  local.get 0
                  i32.load offset=44
                  i32.const 1
                  call $fn_99
                  i32.const -92
                  i32.eq
                  if  ;; label = @8
                    local.get 0
                    i32.const 3
                    i32.const 0
                    local.get 0
                    i32.load offset=12
                    call $fn_210
                    local.set 2
                    br 7 (;@1;)
                  end
                  local.get 0
                  i32.load offset=8
                else
                  local.get 2
                end
                i32.const 32
                i32.or
                i32.const 123
                i32.ne
                br_if 1 (;@5;)
                local.get 0
                local.get 4
                i32.const 20
                i32.add
                i32.const 0
                call $fn_167
                i32.const 61
                i32.ne
                br_if 1 (;@5;)
                local.get 0
                i32.const 0
                i32.const 0
                i32.const 0
                local.get 4
                i32.load offset=20
                i32.const 2
                i32.and
                i32.const 1
                i32.const 0
                call $fn_209
                i32.const 31
                i32.shr_s
                local.set 2
                br 5 (;@1;)
              end
              local.get 0
              local.get 6
              i32.store offset=32
              local.get 0
              local.get 3
              i32.store offset=44
              local.get 0
              call $fn_23
              br_if 4 (;@1;)
            end
            i32.const 0
            local.set 5
            local.get 0
            i32.load offset=8
            i32.const -125
            i32.eq
            if  ;; label = @5
              local.get 0
              i32.load offset=16
              local.set 5
            end
            i32.const -1
            local.set 2
            local.get 0
            i32.const -94
            local.get 1
            call $fn_592
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=8
            local.tee 3
            i32.const -90
            i32.eq
            if  ;; label = @5
              local.get 0
              call $fn_58
              local.set 3
              loop  ;; label = @6
                local.get 0
                call $fn_23
                br_if 5 (;@1;)
                local.get 0
                i32.load offset=52
                i32.const 17
                call $fn_20
                local.get 0
                i32.load offset=52
                i32.const 174
                call $fn_20
                local.get 0
                i32.const 104
                local.get 3
                call $fn_35
                drop
                local.get 0
                i32.load offset=52
                i32.const 14
                call $fn_20
                local.get 0
                i32.const 8
                local.get 1
                call $fn_299
                br_if 5 (;@1;)
                local.get 0
                i32.load offset=8
                i32.const -90
                i32.eq
                br_if 0 (;@6;)
              end
              local.get 0
              local.get 3
              call $fn_36
              local.get 0
              i32.load offset=8
              local.set 3
            end
            local.get 3
            i32.const 63
            i32.eq
            if  ;; label = @5
              local.get 0
              call $fn_23
              br_if 4 (;@1;)
              local.get 0
              i32.const 104
              i32.const -1
              call $fn_35
              local.set 3
              local.get 0
              call $fn_82
              br_if 4 (;@1;)
              local.get 0
              i32.const 58
              call $fn_43
              br_if 4 (;@1;)
              local.get 0
              i32.const 106
              i32.const -1
              call $fn_35
              local.set 6
              local.get 0
              local.get 3
              call $fn_36
              local.get 0
              local.get 1
              call $fn_186
              br_if 4 (;@1;)
              local.get 0
              local.get 6
              call $fn_36
              local.get 0
              i32.load offset=8
              local.set 3
            end
            local.get 3
            i32.const 61
            i32.ne
            local.tee 6
            local.get 3
            i32.const 123
            i32.add
            i32.const 11
            i32.gt_u
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=12
              local.set 2
              local.get 0
              call $fn_23
              br_if 3 (;@2;)
              local.get 0
              local.get 4
              i32.const 28
              i32.add
              local.get 4
              i32.const 24
              i32.add
              local.get 4
              i32.const 16
              i32.add
              local.get 4
              i32.const 12
              i32.add
              i32.const 0
              local.get 6
              local.get 3
              call $fn_185
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
              local.get 0
              local.get 1
              call $fn_186
              if  ;; label = @6
                local.get 0
                i32.load
                local.get 4
                i32.load offset=16
                call $fn_25
                br 4 (;@2;)
              end
              block  ;; label = @6
                local.get 3
                i32.const 61
                i32.eq
                if  ;; label = @7
                  local.get 4
                  i32.load offset=28
                  local.tee 1
                  i32.const 182
                  i32.ne
                  local.get 1
                  i32.const 59
                  i32.ne
                  i32.and
                  br_if 1 (;@6;)
                  local.get 4
                  i32.load offset=16
                  local.get 5
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 0
                  local.get 5
                  call $fn_169
                  br 1 (;@6;)
                end
                local.get 0
                local.get 2
                call $fn_98
                local.get 0
                i32.load offset=52
                local.get 3
                i32.const 32235
                i32.add
                i32.load8_u
                call $fn_20
                local.get 4
                i32.load offset=28
                local.set 1
              end
              i32.const 0
              local.set 2
              local.get 0
              local.get 1
              local.get 4
              i32.load offset=24
              local.get 4
              i32.load offset=16
              local.get 4
              i32.load offset=12
              i32.const 2
              i32.const 0
              call $fn_208
              br 4 (;@1;)
            end
            i32.const 0
            local.set 2
            local.get 3
            i32.const 111
            i32.add
            i32.const 2
            i32.gt_u
            br_if 3 (;@1;)
            local.get 0
            call $fn_23
            br_if 2 (;@2;)
            local.get 0
            local.get 4
            i32.const 28
            i32.add
            local.get 4
            i32.const 24
            i32.add
            local.get 4
            i32.const 16
            i32.add
            local.get 4
            i32.const 12
            i32.add
            local.get 4
            i32.const 8
            i32.add
            i32.const 1
            local.get 3
            call $fn_185
            i32.const 0
            i32.lt_s
            br_if 2 (;@2;)
            local.get 0
            i32.load offset=52
            i32.const 17
            call $fn_20
            local.get 3
            i32.const -109
            i32.eq
            if  ;; label = @5
              local.get 0
              i32.load offset=52
              i32.const 174
              call $fn_20
            end
            local.get 0
            i32.const 105
            i32.const 104
            local.get 3
            i32.const -110
            i32.eq
            select
            i32.const -1
            call $fn_35
            local.set 3
            local.get 0
            i32.load offset=52
            i32.const 14
            call $fn_20
            local.get 0
            local.get 1
            call $fn_186
            if  ;; label = @5
              local.get 0
              i32.load
              local.get 4
              i32.load offset=16
              call $fn_25
              br 3 (;@2;)
            end
            block  ;; label = @5
              local.get 4
              i32.load offset=28
              local.tee 1
              i32.const 182
              i32.ne
              local.get 1
              i32.const 59
              i32.ne
              i32.and
              br_if 0 (;@5;)
              local.get 4
              i32.load offset=16
              local.get 5
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              local.get 5
              call $fn_169
            end
            local.get 4
            i32.load offset=8
            local.tee 2
            i32.const 4
            i32.ge_u
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=52
            i32.const 387323153
            local.get 2
            i32.const 3
            i32.shl
            i32.shr_u
            i32.const 23
            i32.and
            call $fn_20
            local.get 0
            local.get 1
            local.get 4
            i32.load offset=24
            local.get 4
            i32.load offset=16
            local.get 4
            i32.load offset=12
            i32.const 1
            i32.const 0
            call $fn_208
            local.get 0
            i32.const 106
            i32.const -1
            call $fn_35
            local.set 1
            local.get 0
            local.get 3
            call $fn_36
            loop  ;; label = @5
              local.get 2
              if  ;; label = @6
                local.get 0
                i32.load offset=52
                i32.const 15
                call $fn_20
                local.get 2
                i32.const 1
                i32.sub
                local.set 2
                br 1 (;@5;)
              end
            end
          end
          local.get 0
          local.get 1
          call $fn_36
          i32.const 0
          local.set 2
          br 2 (;@1;)
        end
        call $fn_46
        unreachable
      end
      i32.const -1
      local.set 2
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 2)
  ;; Function 187
  (func $fn_187 (type 26) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 6
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load
            local.get 2
            i32.le_u
            if  ;; label = @5
              local.get 6
              local.get 2
              i32.store offset=52
              local.get 6
              local.get 3
              i32.store offset=48
              local.get 0
              i32.const 23016
              local.get 6
              i32.const 48
              i32.add
              call $fn_54
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 4
              local.get 1
              i32.load offset=4
              i32.le_s
              br_if 0 (;@5;)
              local.get 1
              local.get 4
              i32.store offset=4
              local.get 4
              i32.const 65535
              i32.lt_s
              br_if 0 (;@5;)
              local.get 6
              local.get 2
              i32.store offset=4
              local.get 6
              local.get 3
              i32.store
              local.get 0
              i32.const 23056
              local.get 6
              call $fn_54
              br 1 (;@4;)
            end
            local.get 1
            i32.load offset=8
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            local.tee 7
            i32.load16_u
            local.tee 3
            i32.const 65535
            i32.ne
            if  ;; label = @5
              local.get 3
              local.get 4
              i32.ne
              if  ;; label = @6
                local.get 6
                local.get 2
                i32.store offset=40
                local.get 6
                local.get 4
                i32.store offset=36
                local.get 6
                local.get 3
                i32.store offset=32
                local.get 0
                i32.const 22977
                local.get 6
                i32.const 32
                i32.add
                call $fn_54
                br 2 (;@4;)
              end
              local.get 1
              i32.load offset=12
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 1
              local.get 5
              i32.eq
              br_if 3 (;@2;)
              local.get 6
              local.get 2
              i32.store offset=24
              local.get 6
              local.get 5
              i32.store offset=20
              local.get 6
              local.get 1
              i32.store offset=16
              local.get 0
              i32.const 22934
              local.get 6
              i32.const 16
              i32.add
              call $fn_54
              br 1 (;@4;)
            end
            local.get 7
            local.get 4
            i32.store16
            local.get 1
            i32.load offset=12
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            local.get 5
            i32.store
            local.get 0
            local.get 1
            i32.const 16
            i32.add
            i32.const 4
            local.get 1
            i32.const 24
            i32.add
            local.get 1
            i32.load offset=20
            i32.const 1
            i32.add
            call $fn_84
            i32.eqz
            br_if 1 (;@3;)
          end
          i32.const -1
          br 2 (;@1;)
        end
        local.get 1
        local.get 1
        i32.load offset=20
        local.tee 0
        i32.const 1
        i32.add
        i32.store offset=20
        local.get 1
        i32.load offset=16
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.get 2
        i32.store
      end
      i32.const 0
    end
    local.get 6
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 188
  (func $fn_188 (type 4) (param i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 3
      i32.const -86
      i32.eq
      br_if 0 (;@1;)
      local.get 3
      i32.const 59
      i32.ne
      if  ;; label = @2
        local.get 3
        i32.const 125
        i32.eq
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=32
        br_if 1 (;@1;)
        local.get 1
        i32.const 59
        i32.store
        local.get 0
        i32.const 23856
        local.get 1
        call $via_QTS_Dump_27
        i32.const -1
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      call $fn_23
      local.set 2
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 189
  (func $fn_189 (type 1) (param i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    call $fn_21
    local.get 0
    i32.load offset=4
    local.get 0
    local.get 2
    call $fn_190
    drop)
  ;; Function 190
  (func $fn_190 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=8
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.sub
    i32.const 3
    i32.le_u
    if  ;; label = @1
      local.get 0
      local.get 1
      call $via_QTS_bjson_encode_604
      return
    end
    local.get 0
    i32.load
    local.get 2
    i32.add
    local.get 1
    i32.store align=1
    local.get 0
    local.get 2
    i32.const 4
    i32.add
    i32.store offset=4
    i32.const 0)
  ;; Function 191
  ;; Direct callers in the API: QTS_ExecutePendingJob, QTS_FreeContext, QTS_NewContext
  (func $fn_191 (type 9) (param i32)
    (local i32 i32 i32)
    local.get 0
    local.get 0
    i32.load
    local.tee 1
    i32.const 1
    i32.sub
    local.tee 2
    i32.store
    block  ;; label = @1
      local.get 1
      i32.const 1
      i32.gt_s
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.set 2
        i32.const 0
        local.set 1
        local.get 0
        i32.const 0
        call $fn_762
        local.get 0
        local.get 0
        i64.load offset=208
        call $fn_19
        local.get 0
        local.get 0
        i64.load offset=216
        call $fn_19
        local.get 0
        local.get 0
        i64.load offset=192
        call $fn_19
        local.get 0
        local.get 0
        i64.load offset=200
        call $fn_19
        local.get 0
        local.get 0
        i64.load offset=184
        call $fn_19
        local.get 0
        i32.const 104
        i32.add
        local.set 3
        loop  ;; label = @3
          local.get 1
          i32.const 8
          i32.eq
          if  ;; label = @4
            i32.const 0
            local.set 1
            loop  ;; label = @5
              local.get 0
              i32.load offset=56
              local.set 3
              local.get 1
              local.get 2
              i32.load offset=64
              i32.ge_s
              i32.eqz
              if  ;; label = @6
                local.get 0
                local.get 3
                local.get 1
                i32.const 3
                i32.shl
                i32.add
                i64.load
                call $fn_19
                local.get 1
                i32.const 1
                i32.add
                local.set 1
                br 1 (;@5;)
              end
            end
            local.get 2
            i32.const 16
            i32.add
            local.get 3
            local.get 2
            i32.load offset=4
            call_indirect (type 0)
            local.get 0
            local.get 0
            i64.load offset=168
            call $fn_19
            local.get 0
            local.get 0
            i64.load offset=176
            call $fn_19
            local.get 0
            local.get 0
            i64.load offset=96
            call $fn_19
            local.get 0
            local.get 0
            i64.load offset=80
            call $fn_19
            local.get 0
            local.get 0
            i64.load offset=88
            call $fn_19
            local.get 0
            local.get 0
            i64.load offset=72
            call $fn_19
            local.get 0
            local.get 0
            i64.load offset=64
            call $fn_19
            local.get 0
            i32.load offset=16
            local.get 0
            i32.load offset=36
            call $fn_347
            local.get 0
            i32.load offset=16
            local.get 0
            i32.load offset=40
            call $fn_347
            local.get 0
            i32.load offset=16
            local.get 0
            i32.load offset=44
            call $fn_347
            local.get 0
            i32.load offset=16
            local.get 0
            i32.load offset=48
            call $fn_347
            local.get 0
            i32.load offset=16
            local.get 0
            i32.load offset=52
            call $fn_347
            local.get 0
            i32.load offset=20
            local.tee 1
            local.get 0
            i32.load offset=24
            local.tee 2
            i32.store offset=4
            local.get 2
            local.get 1
            i32.store
            local.get 0
            i64.const 0
            i64.store offset=20 align=4
            local.get 0
            i32.load offset=8
            local.tee 1
            local.get 0
            i32.load offset=12
            local.tee 2
            i32.store offset=4
            local.get 2
            local.get 1
            i32.store
            local.get 0
            i64.const 0
            i64.store offset=8
            local.get 0
            i32.load offset=16
            local.tee 1
            i32.const 16
            i32.add
            local.get 0
            local.get 1
            i32.load offset=4
            call_indirect (type 0)
            br 3 (;@1;)
          else
            local.get 0
            local.get 3
            local.get 1
            i32.const 3
            i32.shl
            i32.add
            i64.load
            call $fn_19
            local.get 1
            i32.const 1
            i32.add
            local.set 1
            br 1 (;@3;)
          end
          unreachable
        end
        unreachable
      end
      i32.const 22294
      i32.const 18527
      i32.const 2344
      i32.const 4891
      call $host_b
      unreachable
    end)
  ;; Function 192
  (func $fn_192 (type 14) (param i32 i32 i64) (result i32)
    (local i32)
    local.get 2
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 2
      i32.wrap_i64
      local.tee 3
      local.get 3
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 0
    local.get 1
    local.get 2
    call $via_QTS_Dump_662)
  ;; Function 193
  ;; Direct call path from QTS_NewContext
  (func $via_QTS_NewContext_193 (type 31) (param i32 i64 i32 i32) (result i32)
    (local i64 i64 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 9
    global.set 0
    local.get 3
    i32.const 0
    local.get 3
    i32.const 0
    i32.gt_s
    select
    local.set 12
    loop  ;; label = @1
      block  ;; label = @2
        local.get 10
        local.get 12
        i32.eq
        if  ;; label = @3
          i32.const 0
          local.set 11
          br 1 (;@2;)
        end
        i32.const -1
        local.set 11
        local.get 0
        local.get 2
        local.get 10
        i32.const 4
        i32.shl
        i32.add
        local.tee 3
        i32.load
        call $via_QTS_NewContext_697
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.load8_u offset=4
        local.set 8
        i64.const 12884901888
        local.set 4
        block (result i32)  ;; label = @3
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
                                local.get 3
                                i32.load8_u offset=5
                                br_table 1 (;@13;) 2 (;@12;) 2 (;@12;) 7 (;@7;) 9 (;@5;) 3 (;@11;) 4 (;@10;) 10 (;@4;) 7 (;@7;) 0 (;@14;) 5 (;@9;) 6 (;@8;) 8 (;@6;)
                              end
                              local.get 0
                              local.get 3
                              i32.load offset=8
                              call $via_QTS_NewContext_697
                              local.set 6
                              block (result i64)  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 3
                                      i32.load offset=12
                                      i32.const 1
                                      i32.add
                                      br_table 2 (;@15;) 0 (;@17;) 1 (;@16;) 11 (;@6;)
                                    end
                                    local.get 0
                                    local.get 0
                                    i64.load offset=208
                                    local.tee 4
                                    local.get 6
                                    local.get 4
                                    i32.const 0
                                    call $fn_24
                                    br 2 (;@14;)
                                  end
                                  local.get 0
                                  local.get 0
                                  i32.load offset=56
                                  i64.load offset=16
                                  local.tee 4
                                  local.get 6
                                  local.get 4
                                  i32.const 0
                                  call $fn_24
                                  br 1 (;@14;)
                                end
                                local.get 0
                                local.get 1
                                local.get 6
                                local.get 1
                                i32.const 0
                                call $fn_24
                              end
                              local.set 4
                              local.get 0
                              local.get 6
                              call $fn_25
                              i32.const -1
                              local.get 4
                              i64.const -4294967296
                              i64.and
                              i64.const 25769803776
                              i64.eq
                              br_if 10 (;@3;)
                              drop
                              local.get 7
                              i32.const 225
                              i32.eq
                              if  ;; label = @14
                                i32.const 1
                                local.set 8
                                br 10 (;@4;)
                              end
                              local.get 7
                              i32.const 234
                              i32.ne
                              br_if 9 (;@4;)
                              i32.const 0
                              local.set 8
                              br 9 (;@4;)
                            end
                            block  ;; label = @13
                              local.get 7
                              i32.const 225
                              i32.eq
                              if  ;; label = @14
                                i32.const 1
                                local.set 8
                                br 1 (;@13;)
                              end
                              local.get 7
                              i32.const 234
                              i32.ne
                              br_if 0 (;@13;)
                              i32.const 0
                              local.set 8
                            end
                            local.get 0
                            local.get 1
                            local.get 7
                            i32.const 2
                            local.get 3
                            local.get 8
                            call $fn_419
                            i32.const 31
                            i32.shr_s
                            br 9 (;@3;)
                          end
                          i64.const 12884901888
                          local.set 5
                          local.get 3
                          i32.load offset=8
                          if  ;; label = @12
                            local.get 9
                            local.get 3
                            i32.load
                            i32.store offset=16
                            local.get 9
                            i32.const 32
                            i32.add
                            local.tee 6
                            i32.const 64
                            i32.const 8529
                            local.get 9
                            i32.const 16
                            i32.add
                            call $fn_102
                            drop
                            i32.const -1
                            local.get 0
                            local.get 3
                            i32.load offset=8
                            local.get 6
                            i32.const 0
                            i32.const 10
                            i32.const 8
                            local.get 3
                            i32.load8_u offset=5
                            i32.const 2
                            i32.eq
                            select
                            local.get 3
                            i32.load16_s offset=6
                            call $via_QTS_NewContext_403
                            local.tee 4
                            i64.const 25769803776
                            i64.eq
                            br_if 9 (;@3;)
                            drop
                          end
                          block  ;; label = @12
                            local.get 3
                            i32.load offset=12
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 9
                            local.get 3
                            i32.load
                            i32.store
                            local.get 9
                            i32.const 32
                            i32.add
                            local.tee 6
                            i32.const 64
                            i32.const 8522
                            local.get 9
                            call $fn_102
                            drop
                            local.get 0
                            local.get 3
                            i32.load offset=12
                            local.get 6
                            i32.const 1
                            i32.const 11
                            i32.const 9
                            local.get 3
                            i32.load8_u offset=5
                            i32.const 2
                            i32.eq
                            select
                            local.get 3
                            i32.load16_s offset=6
                            call $via_QTS_NewContext_403
                            local.tee 5
                            i64.const 25769803776
                            i64.ne
                            br_if 0 (;@12;)
                            local.get 0
                            local.get 4
                            call $fn_19
                            i32.const -1
                            br 9 (;@3;)
                          end
                          local.get 0
                          local.get 1
                          local.get 7
                          i64.const 12884901888
                          local.get 4
                          local.get 5
                          local.get 8
                          i32.const 7424
                          i32.or
                          call $fn_120
                          local.get 0
                          local.get 4
                          call $fn_19
                          local.get 0
                          local.get 5
                          call $fn_19
                          i32.const 31
                          i32.shr_s
                          br 8 (;@3;)
                        end
                        local.get 3
                        i64.load offset=8
                        local.tee 4
                        i64.const 2147483648
                        i64.add
                        i64.const 4294967295
                        i64.le_u
                        if  ;; label = @11
                          local.get 4
                          i64.const 4294967295
                          i64.and
                          local.set 4
                          br 7 (;@4;)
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
                        local.set 4
                        br 6 (;@4;)
                      end
                      i64.const -42949672960
                      local.get 3
                      i64.load offset=8
                      local.tee 4
                      i64.const 9221120279990763520
                      i64.sub
                      local.get 4
                      i64.const 9223372036854775807
                      i64.and
                      i64.const 9218868437227405312
                      i64.gt_u
                      select
                      local.set 4
                      br 5 (;@4;)
                    end
                    local.get 0
                    local.get 3
                    i32.load offset=8
                    call $fn_87
                    local.set 4
                    br 4 (;@4;)
                  end
                  local.get 3
                  i32.load offset=8
                  i32.const 0
                  i32.ne
                  i64.extend_i32_u
                  i64.const 4294967296
                  i64.or
                  local.set 4
                  br 3 (;@4;)
                end
                local.get 0
                local.get 1
                local.get 7
                i32.const 2
                local.get 3
                local.get 8
                call $fn_419
                i32.const 31
                i32.shr_s
                br 3 (;@3;)
              end
              call $fn_46
              unreachable
            end
            local.get 3
            i64.load32_u offset=8
            local.set 4
          end
          local.get 0
          local.get 1
          local.get 7
          local.get 4
          local.get 8
          call $fn_30
          i32.const 31
          i32.shr_s
        end
        local.get 0
        local.get 7
        call $fn_25
        local.get 10
        i32.const 1
        i32.add
        local.set 10
        i32.eqz
        br_if 1 (;@1;)
      end
    end
    local.get 9
    i32.const 96
    i32.add
    global.set 0
    local.get 11)
  ;; Function 194
  (func $fn_194 (type 13) (param i32 i32) (result i64)
    (local i64)
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      i64.load32_u offset=8
      local.get 0
      i32.load offset=16
      local.tee 0
      i32.const 16
      i32.add
      local.get 1
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
      i64.const 30064771072
      i64.or
      return
    end
    local.get 1
    i64.extend_i32_u
    i64.const -38654705664
    i64.or)
  ;; Function 195
  (func $fn_195 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=16
    local.tee 4
    i32.const 16
    i32.add
    local.get 1
    local.get 2
    local.get 4
    i32.load offset=8
    call_indirect (type 1)
    local.tee 1
    local.get 2
    i32.eqz
    i32.or
    i32.eqz
    if  ;; label = @1
      local.get 0
      call $fn_201
      local.get 1
      return
    end
    local.get 3
    local.get 1
    local.get 0
    i32.load offset=16
    i32.load offset=12
    call_indirect (type 4)
    local.tee 0
    local.get 2
    i32.sub
    local.tee 2
    i32.const 0
    local.get 0
    local.get 2
    i32.ge_u
    select
    i32.store
    local.get 1)
  ;; Function 196
  (func $fn_196 (type 36) (param i32 i64 i32 i64 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    i32.const 0
    i32.ge_s
    if (result i64)  ;; label = @1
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
    local.get 3
    local.get 4
    call $fn_160)
  ;; Function 197
  (func $fn_197 (type 17) (param i32 i64 i32) (result i64)
    (local i64 i64 i64 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 237
          local.get 1
          i32.const 0
          call $fn_24
          local.tee 3
          i64.const -4294967296
          i64.and
          local.tee 4
          i64.const 8589934592
          i64.ne
          if  ;; label = @4
            local.get 4
            i64.const 25769803776
            i64.eq
            br_if 3 (;@1;)
            local.get 4
            i64.const 12884901888
            i64.ne
            br_if 2 (;@2;)
          end
          local.get 0
          local.get 1
          i32.const 226
          local.get 1
          i32.const 0
          call $fn_24
          local.tee 3
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 2 (;@1;)
          local.get 0
          local.get 1
          local.get 3
          call $fn_244
          local.set 4
          local.get 0
          local.get 3
          call $fn_19
          local.get 4
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          if  ;; label = @4
            local.get 4
            return
          end
          i64.const 25769803776
          local.set 3
          block  ;; label = @4
            local.get 0
            local.get 4
            i32.const 110
            local.get 4
            i32.const 0
            call $fn_24
            local.tee 5
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 0 (;@4;)
            local.get 0
            i32.const 57
            call $fn_136
            local.tee 1
            i64.const 25769803776
            i64.eq
            if  ;; label = @5
              local.get 0
              local.get 5
              call $fn_19
              br 1 (;@4;)
            end
            local.get 0
            i32.const 16
            call $fn_63
            local.tee 2
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_19
              local.get 0
              local.get 5
              call $fn_19
              br 1 (;@4;)
            end
            local.get 4
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
              local.get 4
              i32.wrap_i64
              local.tee 6
              local.get 6
              i32.load
              i32.const 1
              i32.add
              i32.store
            end
            local.get 2
            local.get 5
            i64.store offset=8
            local.get 2
            local.get 4
            i64.store
            local.get 1
            i64.const -4294967296
            i64.ge_u
            if  ;; label = @5
              local.get 1
              i32.wrap_i64
              local.get 2
              i32.store offset=32
            end
            local.get 1
            local.set 3
          end
          local.get 0
          local.get 4
          call $fn_19
          local.get 3
          return
        end
        local.get 0
        local.get 1
        i32.const 226
        local.get 1
        i32.const 0
        call $fn_24
        local.tee 3
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 3
      call $fn_48
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 3
        call $fn_19
        local.get 0
        i32.const 15695
        i32.const 0
        call $fn_22
        i64.const 25769803776
        return
      end
      local.get 0
      local.get 1
      local.get 3
      call $fn_244
      local.get 0
      local.get 3
      call $fn_19
      local.set 3
    end
    local.get 3)
  ;; Function 198
  (func $fn_198 (type 79) (param i32 i32 i64 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block (result i64)  ;; label = @1
      block  ;; label = @2
        local.get 2
        i64.const -4294967296
        i64.and
        i64.const -30064771072
        i64.ne
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_64
          local.tee 2
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 5
        i32.const 8
        i32.add
        local.tee 4
        local.get 1
        call $fn_65
        local.tee 7
        local.get 3
        call $fn_65
        local.tee 8
        i32.add
        local.get 2
        i32.wrap_i64
        local.tee 6
        i32.load offset=4
        local.tee 9
        i32.const 2147483647
        i32.and
        i32.add
        local.get 9
        i32.const 31
        i32.shr_u
        call $fn_283
        br_if 0 (;@2;)
        local.get 4
        local.get 1
        local.get 7
        call $fn_277
        drop
        local.get 4
        local.get 6
        i32.const 0
        local.get 6
        i32.load offset=4
        i32.const 2147483647
        i32.and
        call $fn_76
        drop
        local.get 4
        local.get 3
        local.get 8
        call $fn_277
        drop
        local.get 0
        local.get 2
        call $fn_19
        local.get 4
        call $fn_60
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      call $fn_19
      i64.const 25769803776
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 199
  (func $fn_199 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 32
    call $fn_39
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.store
      local.get 2
      i32.const 0
      i32.store8 offset=7
      local.get 2
      i32.const 1
      i32.store16 offset=5 align=1
      local.get 2
      i64.const 17179869184
      i64.const 12884901888
      local.get 1
      select
      i64.store offset=24
      local.get 2
      local.get 2
      i32.const 24
      i32.add
      i32.store offset=16
      local.get 0
      i32.load offset=16
      local.set 0
      local.get 2
      local.get 2
      i32.load8_u offset=4
      i32.const 224
      i32.and
      i32.const 3
      i32.or
      i32.store8 offset=4
      local.get 0
      i32.load offset=80
      local.tee 1
      local.get 2
      i32.const 8
      i32.add
      local.tee 3
      i32.store offset=4
      local.get 2
      local.get 0
      i32.const 80
      i32.add
      i32.store offset=12
      local.get 2
      local.get 1
      i32.store offset=8
      local.get 0
      local.get 3
      i32.store offset=80
    end
    local.get 2)
