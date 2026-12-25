  ;; Function 881
  ;; Initial table slot: 180
  (func $fn_881 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 1
        call $fn_379
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i64.load offset=8
        local.set 5
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i64.load
              local.tee 4
              i64.const -4294967296
              i64.lt_u
              br_if 0 (;@5;)
              local.get 4
              i32.wrap_i64
              local.tee 3
              i32.load16_u offset=6
              i32.const 18
              i32.ne
              br_if 0 (;@5;)
              local.get 5
              i64.const -4294967296
              i64.and
              i64.const 12884901888
              i64.ne
              if  ;; label = @6
                local.get 0
                i32.const 18115
                i32.const 0
                call $fn_22
                i64.const 25769803776
                return
              end
              local.get 3
              i32.load offset=32
              local.tee 7
              local.get 7
              i32.load
              i32.const 1
              i32.add
              i32.store
              local.get 3
              i32.load offset=36
              local.tee 3
              local.get 3
              i32.load
              i32.const 1
              i32.add
              i32.store
              local.get 7
              i64.extend_i32_u
              local.set 4
              local.get 3
              i64.extend_i32_u
              local.set 5
              br 1 (;@4;)
            end
            i64.const 12884901888
            local.set 6
            block (result i64)  ;; label = @5
              local.get 4
              i64.const -4294967296
              i64.and
              i64.const 12884901888
              i64.eq
              if  ;; label = @6
                local.get 0
                i32.const 47
                call $fn_51
                br 1 (;@5;)
              end
              local.get 0
              local.get 4
              call $fn_40
            end
            local.tee 4
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            i64.const 25769803776
            local.set 6
            local.get 0
            local.get 4
            local.get 5
            call $fn_475
            local.tee 5
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 2
          i64.load32_u
          i64.const -30064771072
          i64.or
          call $fn_19
          local.get 0
          local.get 2
          i64.load32_u offset=4
          i64.const -30064771072
          i64.or
          call $fn_19
          local.get 2
          local.get 5
          i64.store32 offset=4
          local.get 2
          local.get 4
          i64.store32
          local.get 0
          local.get 1
          i32.const 89
          i64.const 0
          call $fn_59
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          local.get 1
          i64.const -38654705664
          i64.lt_u
          br_if 2 (;@1;)
          local.get 1
          i32.wrap_i64
          local.tee 0
          local.get 0
          i32.load
          i32.const 1
          i32.add
          i32.store
          br 2 (;@1;)
        end
        local.get 0
        local.get 4
        call $fn_19
        local.get 0
        local.get 6
        call $fn_19
      end
      i64.const 25769803776
      return
    end
    local.get 1)
  ;; Function 882
  ;; Initial table slot: 82
  (func $fn_882 (type 17) (param i32 i64 i32) (result i64)
    (local i32)
    local.get 1
    i64.const -4294967297
    i64.le_u
    if  ;; label = @1
      local.get 0
      call $fn_37
      i64.const 25769803776
      return
    end
    block (result i64)  ;; label = @1
      local.get 1
      i32.wrap_i64
      local.tee 3
      i32.load16_u offset=6
      i32.const 18
      i32.ne
      if  ;; label = @2
        i64.const 12884901888
        local.get 0
        local.get 1
        local.get 0
        i32.load offset=56
        i64.load offset=144
        call $fn_69
        br_if 1 (;@1;)
        drop
        local.get 0
        i32.const 18
        call $fn_406
        i64.const 25769803776
        return
      end
      local.get 2
      local.get 3
      i32.load offset=36
      i32.load16_u offset=16 align=1
      i32.and
      i32.const 0
      i32.ne
      i64.extend_i32_u
      i64.const 4294967296
      i64.or
    end)
  ;; Function 883
  ;; Initial table slot: 179
  (func $fn_883 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i64.const -4294967297
              i64.le_u
              if  ;; label = @6
                local.get 0
                call $fn_37
                br 1 (;@5;)
              end
              local.get 0
              local.get 1
              local.get 0
              i32.load offset=56
              i64.load offset=144
              call $fn_69
              br_if 2 (;@3;)
              local.get 0
              local.get 1
              call $fn_379
              local.tee 2
              br_if 1 (;@4;)
            end
            i64.const 25769803776
            local.set 1
            br 3 (;@1;)
          end
          local.get 2
          i32.load
          local.tee 8
          i32.load offset=4
          local.tee 2
          i32.const 2147483647
          i32.and
          local.tee 3
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 23168
        call $fn_200
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      local.get 7
      i32.const 8
      i32.add
      local.get 3
      local.get 2
      i32.const 31
      i32.shr_u
      call $fn_283
      drop
      local.get 8
      i32.const 16
      i32.add
      local.set 6
      local.get 8
      i32.load offset=4
      i32.const 2147483647
      i32.and
      local.set 9
      i32.const 0
      local.set 0
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            local.get 9
            i32.lt_s
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.add
              local.set 2
              i32.const -1
              local.set 5
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block (result i32)  ;; label = @15
                                  local.get 8
                                  i32.load offset=4
                                  local.tee 10
                                  i32.const 0
                                  i32.ge_s
                                  local.tee 11
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 6
                                    local.get 0
                                    i32.const 1
                                    i32.shl
                                    i32.add
                                    i32.load16_u
                                    br 1 (;@15;)
                                  end
                                  local.get 0
                                  local.get 6
                                  i32.add
                                  i32.load8_u
                                end
                                local.tee 3
                                i32.const 91
                                i32.sub
                                br_table 3 (;@11;) 1 (;@13;) 2 (;@12;) 0 (;@14;)
                              end
                              local.get 2
                              local.set 0
                              block  ;; label = @14
                                local.get 3
                                i32.const 10
                                i32.sub
                                br_table 4 (;@10;) 11 (;@3;) 11 (;@3;) 5 (;@9;) 0 (;@14;)
                              end
                              local.get 3
                              i32.const 47
                              i32.ne
                              br_if 7 (;@6;)
                              local.get 4
                              i32.eqz
                              br_if 5 (;@8;)
                              i32.const 1
                              local.set 4
                              i32.const 47
                              local.set 3
                              br 7 (;@6;)
                            end
                            i32.const 92
                            local.set 3
                            local.get 2
                            local.get 9
                            i32.ge_s
                            br_if 6 (;@6;)
                            local.get 0
                            i32.const 2
                            i32.add
                            local.set 0
                            local.get 11
                            i32.eqz
                            if  ;; label = @13
                              local.get 6
                              local.get 2
                              i32.const 1
                              i32.shl
                              i32.add
                              i32.load16_u
                              local.set 5
                              br 10 (;@3;)
                            end
                            local.get 2
                            local.get 6
                            i32.add
                            i32.load8_u
                            local.set 5
                            br 9 (;@3;)
                          end
                          i32.const 0
                          local.set 4
                          i32.const 93
                          local.set 3
                          br 5 (;@6;)
                        end
                        i32.const 91
                        local.set 3
                        local.get 4
                        local.get 2
                        local.get 9
                        i32.ge_s
                        i32.or
                        br_if 6 (;@4;)
                        local.get 0
                        i32.const 2
                        i32.add
                        local.set 0
                        local.get 10
                        i32.const 0
                        i32.ge_s
                        if  ;; label = @11
                          i32.const 93
                          i32.const -1
                          local.get 2
                          local.get 6
                          i32.add
                          i32.load8_u
                          i32.const 93
                          i32.eq
                          local.tee 4
                          select
                          local.set 5
                          local.get 0
                          local.get 2
                          local.get 4
                          select
                          local.set 0
                          i32.const 1
                          local.set 4
                          br 8 (;@3;)
                        end
                        i32.const 1
                        local.set 4
                        i32.const 93
                        i32.const -1
                        local.get 6
                        local.get 2
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.load16_u
                        i32.const 93
                        i32.eq
                        local.tee 10
                        select
                        local.set 5
                        local.get 0
                        local.get 2
                        local.get 10
                        select
                        local.set 0
                        br 7 (;@3;)
                      end
                      i32.const 110
                      br 2 (;@7;)
                    end
                    i32.const 114
                    br 1 (;@7;)
                  end
                  i32.const 0
                  local.set 4
                  i32.const 47
                end
                local.set 5
                i32.const 92
                local.set 3
              end
              local.get 2
              local.set 0
              br 2 (;@3;)
            end
            local.get 7
            i32.const 8
            i32.add
            call $fn_60
            local.set 1
            br 3 (;@1;)
          end
          local.get 2
          local.set 0
          i32.const 1
          local.set 4
        end
        local.get 7
        i32.const 8
        i32.add
        local.tee 2
        local.get 3
        call $fn_132
        drop
        local.get 5
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 2
        local.get 5
        call $fn_132
        drop
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 7
    i32.const 32
    i32.add
    global.set 0
    local.get 1)
  ;; Function 884
  ;; Initial table slot: 81
  (func $fn_884 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block (result i64)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i64.const -4294967297
        i64.gt_u
        if  ;; label = @3
          local.get 4
          i32.const 8
          i32.add
          local.set 3
          loop  ;; label = @4
            local.get 2
            i32.const 8
            i32.ne
            if  ;; label = @5
              local.get 0
              local.get 0
              local.get 1
              local.get 2
              i32.const 2
              i32.shl
              i32.load offset=29824
              local.get 1
              i32.const 0
              call $fn_24
              call $fn_45
              local.tee 5
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
              local.get 5
              if  ;; label = @6
                local.get 3
                local.get 2
                i32.load8_u offset=29856
                i32.store8
                local.get 3
                i32.const 1
                i32.add
                local.set 3
              end
              local.get 2
              i32.const 1
              i32.add
              local.set 2
              br 1 (;@4;)
            end
          end
          local.get 0
          local.get 4
          i32.const 8
          i32.add
          local.tee 0
          local.get 3
          local.get 0
          i32.sub
          call $fn_361
          br 2 (;@1;)
        end
        local.get 0
        call $fn_37
      end
      i64.const 25769803776
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 885
  ;; Initial table slot: 188
  (func $fn_885 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i64 i64 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 4
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.get 1
              i32.const 47
              call $via_QTS_Eval_44
              local.tee 2
              i32.eqz
              if  ;; label = @6
                i64.const 12884901888
                local.set 1
                br 1 (;@5;)
              end
              local.get 2
              i32.load offset=24
              if  ;; label = @6
                i64.const 12884901888
                local.set 1
                i32.const 1
                br 5 (;@1;)
              end
              local.get 0
              local.get 2
              i64.load
              local.tee 8
              local.get 2
              i64.load offset=8
              local.tee 6
              call $fn_211
              local.tee 1
              i64.const -4294967296
              i64.and
              local.tee 7
              i64.const 25769803776
              i64.ne
              br_if 1 (;@4;)
            end
            i64.const 12884901888
            local.set 7
            br 1 (;@3;)
          end
          local.get 7
          i64.const 8589934592
          i64.eq
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.store offset=24
            i64.const 12884901888
            local.set 1
            i32.const 1
            br 3 (;@1;)
          end
          local.get 2
          i32.load offset=16
          if  ;; label = @4
            local.get 0
            local.get 0
            local.get 1
            i64.const 0
            call $fn_80
            call $fn_64
            local.tee 7
            i64.const -4294967296
            i64.and
            local.tee 9
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            block  ;; label = @5
              local.get 9
              i64.const -30064771072
              i64.ne
              br_if 0 (;@5;)
              local.get 7
              i32.wrap_i64
              i32.load offset=4
              i32.const 2147483647
              i32.and
              br_if 0 (;@5;)
              local.get 0
              local.get 3
              i32.const 8
              i32.add
              local.get 0
              local.get 8
              i32.const 89
              local.get 8
              i32.const 0
              call $fn_24
              call $fn_174
              i32.const 0
              i32.lt_s
              br_if 2 (;@3;)
              local.get 0
              local.get 8
              i32.const 89
              block (result i64)  ;; label = @6
                local.get 6
                i32.wrap_i64
                local.get 3
                i64.load offset=8
                local.get 2
                i32.load offset=20
                call $fn_309
                local.tee 6
                i64.const 2147483648
                i64.add
                i64.const 4294967295
                i64.le_u
                if  ;; label = @7
                  local.get 6
                  i64.const 4294967295
                  i64.and
                  br 1 (;@6;)
                end
                i64.const -42949672960
                local.get 6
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
              call $fn_59
              i32.const 0
              i32.lt_s
              br_if 2 (;@3;)
            end
            local.get 0
            local.get 7
            call $fn_19
            br 2 (;@2;)
          end
          local.get 2
          i32.const 1
          i32.store offset=24
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        call $fn_19
        local.get 0
        local.get 7
        call $fn_19
        i64.const 25769803776
        local.set 1
      end
      i32.const 0
    end
    i32.store
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 886
  ;; Initial table slot: 98
  (func $fn_886 (type 10) (param i32 i64)
    (local i32)
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      i32.const 88756
      i32.load
      local.get 1
      i32.wrap_i64
      local.tee 2
      i32.load16_u offset=6
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=32
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.load
      call $host_t
      local.get 0
      i32.const 16
      i32.add
      local.get 2
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
    end)
  ;; Function 887
  ;; Initial table slot: 42
  (func $fn_887 (type 1) (param i32 i32 i32) (result i32)
    local.get 0
    i32.load offset=16
    local.tee 0
    i32.const 16
    i32.add
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=8
    call_indirect (type 1))
  ;; Function 888
  ;; Initial table slot: 41
  (func $fn_888 (type 1) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 2
    i32.const 1073741823
    i32.le_u
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 0
      i32.const 16
      i32.add
      local.get 1
      local.get 2
      local.get 0
      i32.load offset=8
      call_indirect (type 1)
    else
      i32.const 0
    end)
  ;; Function 889
  ;; Initial table slot: 190
  (func $fn_889 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 0
    local.get 3
    i64.load
    local.get 3
    i64.load offset=8
    local.get 3
    i64.load offset=16
    call $via_QTS_Dump_558)
  ;; Function 890
  ;; Initial table slot: 189
  (func $fn_890 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 7
      i32.const 12
      i32.add
      local.get 3
      i64.load
      call $fn_225
      local.tee 8
      i32.eqz
      if  ;; label = @2
        i64.const 25769803776
        local.set 4
        br 1 (;@1;)
      end
      local.get 0
      local.get 8
      local.get 7
      i32.load offset=12
      i32.const 21339
      call $via_QTS_Dump_780
      local.set 1
      local.get 0
      local.get 8
      call $fn_81
      block  ;; label = @2
        local.get 2
        i32.const 2
        i32.lt_s
        local.get 1
        i64.const 25769803776
        i64.eq
        i32.or
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i64.load offset=8
        local.tee 6
        call $fn_48
        i32.eqz
        br_if 0 (;@2;)
        i64.const 25769803776
        local.set 4
        block  ;; label = @3
          local.get 0
          call $fn_103
          local.tee 5
          i64.const 25769803776
          i64.eq
          if  ;; label = @4
            local.get 1
            local.set 5
            br 1 (;@3;)
          end
          local.get 0
          local.get 5
          i32.const 47
          local.get 1
          i32.const 7
          call $fn_30
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 0
          local.get 5
          i32.const 47
          local.get 6
          call $fn_624
          local.set 4
        end
        local.get 0
        local.get 5
        call $fn_19
        br 1 (;@1;)
      end
      local.get 1
      local.set 4
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 891
  ;; Initial table slot: 147
  (func $fn_891 (type 18) (param i32 i64 i32)
    local.get 0
    local.get 1
    local.get 2
    i32.const 50
    call $fn_781)
  ;; Function 892
  ;; Initial table slot: 146
  (func $fn_892 (type 10) (param i32 i64)
    local.get 0
    local.get 1
    i32.const 50
    call $fn_782)
  ;; Function 893
  ;; Initial table slot: 158
  (func $fn_893 (type 11) (param i32 i64) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    i32.const -1
    local.set 3
    block  ;; label = @1
      local.get 0
      local.get 4
      i32.const 8
      i32.add
      local.get 1
      i32.const 102
      call $fn_130
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i64.load offset=8
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 12884901888
      i64.eq
      if  ;; label = @2
        local.get 0
        local.get 2
        i64.load
        call $fn_381
        local.set 3
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 2
      i64.load offset=8
      i32.const 1
      local.get 2
      call $fn_61
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      call $fn_45
      local.tee 3
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 3
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i64.load
      call $fn_156
      local.tee 2
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        local.set 3
        br 1 (;@1;)
      end
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 7750
      i32.const 0
      call $fn_22
      i32.const -1
      local.set 3
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 894
  ;; Initial table slot: 157
  (func $fn_894 (type 11) (param i32 i64) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    i32.const -1
    local.set 3
    block  ;; label = @1
      local.get 0
      local.get 4
      i32.const 8
      i32.add
      local.get 1
      i32.const 101
      call $fn_130
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i64.load offset=8
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 12884901888
      i64.eq
      if  ;; label = @2
        local.get 0
        local.get 2
        i64.load
        call $fn_156
        local.set 3
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 2
      i64.load offset=8
      i32.const 1
      local.get 2
      call $fn_61
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      call $fn_45
      local.set 3
      local.get 0
      local.get 2
      i64.load
      call $fn_156
      local.tee 2
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        local.set 3
        br 1 (;@1;)
      end
      local.get 2
      local.get 3
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 15481
      i32.const 0
      call $fn_22
      i32.const -1
      local.set 3
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 895
  ;; Initial table slot: 156
  (func $fn_895 (type 25) (param i32 i64 i64) (result i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 3
        i32.const 24
        i32.add
        local.get 1
        i32.const 100
        call $fn_130
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i64.load
        local.set 1
        local.get 3
        i64.load offset=24
        local.tee 7
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.eq
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          i32.const 0
          call $fn_280
          local.set 5
          br 2 (;@1;)
        end
        local.get 3
        local.get 2
        i64.store offset=8
        local.get 3
        local.get 1
        i64.store
        local.get 0
        local.get 7
        local.get 4
        i64.load offset=8
        i32.const 2
        local.get 3
        call $fn_61
        local.tee 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        call $fn_45
        i32.eqz
        if  ;; label = @3
          br 2 (;@1;)
        end
        local.get 0
        local.get 4
        i64.load
        call $fn_156
        local.tee 6
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        i32.const 1
        local.set 5
        local.get 6
        br_if 1 (;@1;)
        local.get 0
        local.get 4
        i64.load
        call $fn_220
        local.tee 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 1
        call $fn_69
        local.get 0
        local.get 1
        call $fn_19
        br_if 1 (;@1;)
        local.get 0
        i32.const 14694
        i32.const 0
        call $fn_22
      end
      i32.const -1
      local.set 5
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    local.get 5)
  ;; Function 896
  ;; Initial table slot: 155
  (func $fn_896 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 3
          i32.const 8
          i32.add
          local.get 1
          i32.const 99
          call $fn_130
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i64.load offset=8
          local.tee 1
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.eq
          if  ;; label = @4
            local.get 0
            local.get 2
            i64.load
            call $fn_220
            local.set 1
            br 3 (;@1;)
          end
          local.get 0
          local.get 1
          local.get 2
          i64.load offset=8
          i32.const 1
          local.get 2
          call $fn_61
          local.tee 5
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              i32.const 1
              i32.add
              br_table 0 (;@5;) 1 (;@4;) 1 (;@4;) 0 (;@5;) 1 (;@4;)
            end
            local.get 0
            local.get 2
            i64.load
            call $fn_156
            local.tee 4
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 0
              local.get 5
              call $fn_19
              br 2 (;@3;)
            end
            local.get 4
            br_if 2 (;@2;)
            i64.const 25769803776
            local.set 1
            local.get 0
            local.get 2
            i64.load
            call $fn_220
            local.tee 6
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            if  ;; label = @5
              local.get 0
              local.get 5
              call $fn_19
              br 4 (;@1;)
            end
            local.get 0
            local.get 6
            local.get 5
            call $fn_69
            local.get 0
            local.get 6
            call $fn_19
            br_if 2 (;@2;)
          end
          local.get 0
          local.get 5
          call $fn_19
          local.get 0
          i32.const 14694
          i32.const 0
          call $fn_22
        end
        i64.const 25769803776
        local.set 1
        br 1 (;@1;)
      end
      local.get 5
      local.set 1
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 897
  ;; Initial table slot: 154
  (func $fn_897 (type 45) (param i32 i64 i32 i64 i64 i32) (result i32)
    (local i32 i32 i32 i64 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 6
    global.set 0
    i32.const -1
    local.set 7
    block  ;; label = @1
      local.get 0
      local.get 6
      i32.const 72
      i32.add
      local.get 1
      i32.const 70
      call $fn_130
      local.tee 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i64.load offset=72
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 12884901888
      i64.eq
      if  ;; label = @2
        local.get 8
        i64.load
        local.set 1
        local.get 3
        i64.const -38654705664
        i64.ge_u
        if  ;; label = @3
          local.get 3
          i32.wrap_i64
          local.tee 7
          local.get 7
          i32.load
          i32.const 1
          i32.add
          i32.store
        end
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 5
        call $fn_161
        local.set 7
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      call $fn_87
      local.tee 9
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_19
        br 1 (;@1;)
      end
      local.get 8
      i64.load
      local.set 10
      local.get 6
      local.get 4
      i64.store offset=56
      local.get 6
      local.get 3
      i64.store offset=48
      local.get 6
      local.get 9
      i64.store offset=40
      local.get 6
      local.get 10
      i64.store offset=32
      local.get 0
      local.get 1
      local.get 8
      i64.load offset=8
      i32.const 4
      local.get 6
      i32.const 32
      i32.add
      call $fn_61
      local.set 1
      local.get 0
      local.get 9
      call $fn_19
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 1
          call $fn_45
          local.tee 7
          if  ;; label = @4
            local.get 0
            local.get 6
            local.get 8
            i32.load
            local.get 2
            call $fn_74
            local.tee 2
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            local.get 2
            i32.eqz
            br_if 3 (;@1;)
            block  ;; label = @5
              local.get 6
              i32.load
              local.tee 2
              i32.const 19
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 0
                local.get 6
                i64.load offset=8
                local.get 3
                call $fn_69
                i32.eqz
                br_if 1 (;@5;)
                br 4 (;@2;)
              end
              local.get 2
              i32.const 17
              i32.and
              i32.const 16
              i32.ne
              br_if 3 (;@2;)
              local.get 6
              i64.load32_u offset=28
              i64.const 32
              i64.shl
              i64.const 12884901888
              i64.ne
              br_if 3 (;@2;)
            end
            local.get 0
            local.get 6
            call $fn_78
            local.get 0
            i32.const 6321
            i32.const 0
            call $fn_22
            br 1 (;@3;)
          end
          local.get 5
          i32.const 16384
          i32.and
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 7
            local.get 5
            i32.const 32768
            i32.and
            i32.eqz
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=16
            i32.load offset=148
            local.tee 2
            i32.eqz
            br_if 3 (;@1;)
            local.get 2
            i32.load8_u offset=36
            i32.const 1
            i32.and
            i32.eqz
            br_if 3 (;@1;)
          end
          local.get 0
          i32.const 3430
          i32.const 0
          call $fn_22
        end
        i32.const -1
        local.set 7
        br 1 (;@1;)
      end
      local.get 0
      local.get 6
      call $fn_78
    end
    local.get 6
    i32.const 80
    i32.add
    global.set 0
    local.get 7)
  ;; Function 898
  ;; Initial table slot: 153
  (func $fn_898 (type 44) (param i32 i64 i32 i64) (result i64)
    (local i32 i32 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 4
        i32.const 56
        i32.add
        local.get 1
        i32.const 69
        call $fn_130
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i64.load offset=56
        local.tee 1
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.eq
        if  ;; label = @3
          local.get 0
          local.get 5
          i64.load
          local.get 2
          local.get 3
          i32.const 0
          call $fn_24
          local.set 1
          br 2 (;@1;)
        end
        local.get 0
        local.get 2
        call $fn_87
        local.tee 6
        i64.const 25769803776
        i64.eq
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_19
          br 1 (;@2;)
        end
        local.get 5
        i64.load
        local.set 7
        local.get 4
        local.get 3
        i64.store offset=48
        local.get 4
        local.get 6
        i64.store offset=40
        local.get 4
        local.get 7
        i64.store offset=32
        local.get 0
        local.get 1
        local.get 5
        i64.load offset=8
        i32.const 3
        local.get 4
        i32.const 32
        i32.add
        call $fn_61
        local.set 1
        local.get 0
        local.get 6
        call $fn_19
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 3
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 4
        local.get 5
        i32.load
        local.get 2
        call $fn_74
        local.tee 2
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_19
          br 1 (;@2;)
        end
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.load
            local.tee 2
            i32.const 19
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 4
              i64.load offset=8
              local.get 1
              call $fn_69
              i32.eqz
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 2
            i32.const 17
            i32.and
            i32.const 16
            i32.ne
            local.get 3
            i64.const 12884901888
            i64.eq
            i32.or
            br_if 1 (;@3;)
            local.get 4
            i64.load32_u offset=20
            i64.const 32
            i64.shl
            i64.const 12884901888
            i64.ne
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 4
          call $fn_78
          local.get 0
          local.get 1
          call $fn_19
          local.get 0
          i32.const 6455
          i32.const 0
          call $fn_22
          br 1 (;@2;)
        end
        local.get 0
        local.get 4
        call $fn_78
        br 1 (;@1;)
      end
      i64.const 25769803776
      local.set 1
    end
    local.get 4
    i32.const -64
    i32.sub
    global.set 0
    local.get 1)
  ;; Function 899
  ;; Initial table slot: 152
  (func $fn_899 (type 20) (param i32 i64 i32) (result i32)
    (local i32 i32 i32 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    i32.const -1
    local.set 4
    block  ;; label = @1
      local.get 0
      local.get 3
      i32.const 56
      i32.add
      local.get 1
      i32.const 103
      call $fn_130
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i64.load offset=56
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 12884901888
      i64.eq
      if  ;; label = @2
        local.get 0
        local.get 5
        i64.load
        local.get 2
        call $fn_75
        local.set 4
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      call $fn_87
      local.tee 6
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_19
        br 1 (;@1;)
      end
      local.get 5
      i64.load
      local.set 7
      local.get 3
      local.get 6
      i64.store offset=40
      local.get 3
      local.get 7
      i64.store offset=32
      local.get 0
      local.get 1
      local.get 5
      i64.load offset=8
      i32.const 2
      local.get 3
      i32.const 32
      i32.add
      call $fn_61
      local.set 1
      local.get 0
      local.get 6
      call $fn_19
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      call $fn_45
      local.tee 4
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        local.get 3
        local.get 5
        i32.load
        local.tee 4
        local.get 2
        call $fn_74
        local.tee 2
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          i32.load
          local.get 0
          local.get 3
          call $fn_78
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 4
            i32.load8_u offset=5
            i32.const 1
            i32.and
            br_if 2 (;@2;)
          end
          local.get 0
          i32.const 8488
          i32.const 0
          call $fn_22
        end
        i32.const -1
        local.set 4
        br 1 (;@1;)
      end
      i32.const 0
      local.set 4
    end
    local.get 3
    i32.const -64
    i32.sub
    global.set 0
    local.get 4)
