  ;; Function 500
  ;; Initial table slot: 128, 130, 162
  (func $fn_500 (type 18) (param i32 i64 i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i32.wrap_i64
      i32.load offset=32
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i64.load
      local.tee 1
      i64.const -12884901888
      i64.lt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.wrap_i64
      local.get 2
      call_indirect (type 0)
    end)
  ;; Function 501
  (func $fn_501 (type 0) (param i32 i32)
    (local i32 i32)
    local.get 1
    local.get 1
    i32.load
    i32.const 1
    i32.sub
    local.tee 2
    i32.store
    block  ;; label = @1
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load8_u offset=4
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=8
        local.tee 2
        local.get 1
        i32.load offset=12
        local.tee 3
        i32.store offset=4
        local.get 3
        local.get 2
        i32.store
        local.get 1
        i64.const 0
        i64.store offset=8 align=4
        local.get 0
        i32.const 16
        i32.add
        local.get 1
        local.get 0
        i32.load offset=4
        call_indirect (type 0)
      end
      return
    end
    i32.const 3657
    i32.const 18527
    i32.const 51062
    i32.const 16806
    call $host_b
    unreachable)
  ;; Function 502
  (func $fn_502 (type 9) (param i32)
    local.get 0
    i32.const 17633
    i32.const 0
    call $fn_54
    local.get 0
    i32.load offset=16
    i32.const 1
    i32.store8 offset=144)
  ;; Function 503
  (func $fn_503 (type 6) (param i32 i32 i32)
    (local i64 i32 i32 i32 i32 i32)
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
                        block  ;; label = @11
                          local.get 1
                          i32.load8_u offset=4
                          i32.const 15
                          i32.and
                          br_table 0 (;@11;) 1 (;@10;) 4 (;@7;) 2 (;@9;) 3 (;@8;) 5 (;@6;) 6 (;@5;) 8 (;@3;)
                        end
                        local.get 0
                        local.get 1
                        i32.load offset=20
                        local.tee 7
                        local.get 2
                        call_indirect (type 0)
                        local.get 7
                        i32.const 48
                        i32.add
                        local.set 5
                        loop  ;; label = @11
                          local.get 4
                          local.get 7
                          i32.load offset=32
                          i32.ge_s
                          i32.eqz
                          if  ;; label = @12
                            block  ;; label = @13
                              local.get 5
                              i32.load offset=4
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 1
                              i32.load offset=24
                              local.get 4
                              i32.const 3
                              i32.shl
                              i32.add
                              local.set 6
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 5
                                        i32.load
                                        i32.const 30
                                        i32.shr_u
                                        i32.const 1
                                        i32.sub
                                        br_table 0 (;@18;) 1 (;@17;) 2 (;@16;) 3 (;@15;)
                                      end
                                      local.get 6
                                      i32.load
                                      local.tee 8
                                      if  ;; label = @18
                                        local.get 0
                                        local.get 8
                                        local.get 2
                                        call_indirect (type 0)
                                      end
                                      local.get 6
                                      i32.load offset=4
                                      local.tee 6
                                      br_if 3 (;@14;)
                                      br 4 (;@13;)
                                    end
                                    local.get 6
                                    i32.load
                                    local.set 6
                                    br 2 (;@14;)
                                  end
                                  local.get 6
                                  i32.load
                                  i32.const -4
                                  i32.and
                                  local.set 6
                                  br 1 (;@14;)
                                end
                                local.get 6
                                i64.load
                                local.tee 3
                                i64.const -12884901888
                                i64.lt_u
                                br_if 1 (;@13;)
                                local.get 3
                                i32.wrap_i64
                                local.set 6
                              end
                              local.get 0
                              local.get 6
                              local.get 2
                              call_indirect (type 0)
                            end
                            local.get 4
                            i32.const 1
                            i32.add
                            local.set 4
                            local.get 5
                            i32.const 8
                            i32.add
                            local.set 5
                            br 1 (;@11;)
                          end
                        end
                        local.get 1
                        i32.load16_u offset=6
                        local.tee 4
                        i32.const 1
                        i32.eq
                        br_if 6 (;@4;)
                        local.get 0
                        i32.load offset=68
                        local.get 4
                        i32.const 24
                        i32.mul
                        i32.add
                        i32.load offset=12
                        local.tee 4
                        i32.eqz
                        br_if 6 (;@4;)
                        local.get 0
                        local.get 1
                        i64.extend_i32_u
                        i64.const -4294967296
                        i64.or
                        local.get 2
                        local.get 4
                        call_indirect (type 18)
                        return
                      end
                      loop  ;; label = @10
                        local.get 1
                        i32.load offset=60
                        local.get 4
                        i32.gt_s
                        if  ;; label = @11
                          local.get 1
                          i32.load offset=56
                          local.get 4
                          i32.const 3
                          i32.shl
                          i32.add
                          i64.load
                          local.tee 3
                          i64.const -12884901888
                          i64.ge_u
                          if  ;; label = @12
                            local.get 0
                            local.get 3
                            i32.wrap_i64
                            local.get 2
                            call_indirect (type 0)
                          end
                          local.get 4
                          i32.const 1
                          i32.add
                          local.set 4
                          br 1 (;@10;)
                        end
                      end
                      local.get 1
                      i32.load offset=52
                      local.tee 1
                      i32.eqz
                      br_if 5 (;@4;)
                      br 7 (;@2;)
                    end
                    local.get 1
                    i32.load8_u offset=5
                    if  ;; label = @9
                      local.get 1
                      i32.load offset=16
                      i64.load
                      local.tee 3
                      i64.const -12884901888
                      i64.lt_u
                      br_if 5 (;@4;)
                      br 8 (;@1;)
                    end
                    local.get 1
                    i32.load offset=28
                    local.tee 1
                    i32.load8_u offset=36
                    i32.const 4
                    i32.and
                    i32.eqz
                    br_if 4 (;@4;)
                    local.get 0
                    local.get 1
                    i32.const 56
                    i32.sub
                    local.get 2
                    call_indirect (type 0)
                    return
                  end
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=32
                    br_if 0 (;@8;)
                    local.get 1
                    i64.load offset=64
                    local.tee 3
                    i64.const -12884901888
                    i64.ge_u
                    if  ;; label = @9
                      local.get 0
                      local.get 3
                      i32.wrap_i64
                      local.get 2
                      call_indirect (type 0)
                    end
                    local.get 1
                    i64.load offset=16
                    local.tee 3
                    i64.const -12884901888
                    i64.ge_u
                    if  ;; label = @9
                      local.get 0
                      local.get 3
                      i32.wrap_i64
                      local.get 2
                      call_indirect (type 0)
                    end
                    local.get 1
                    i32.load offset=96
                    local.tee 5
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=72
                    local.set 4
                    loop  ;; label = @9
                      local.get 4
                      local.get 5
                      i32.ge_u
                      br_if 1 (;@8;)
                      local.get 4
                      i64.load
                      local.tee 3
                      i64.const -12884901888
                      i64.ge_u
                      if  ;; label = @10
                        local.get 0
                        local.get 3
                        i32.wrap_i64
                        local.get 2
                        call_indirect (type 0)
                        local.get 1
                        i32.load offset=96
                        local.set 5
                      end
                      local.get 4
                      i32.const 8
                      i32.add
                      local.set 4
                      br 0 (;@9;)
                    end
                    unreachable
                  end
                  local.get 1
                  i64.load offset=40
                  local.tee 3
                  i64.const -12884901888
                  i64.ge_u
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    i32.wrap_i64
                    local.get 2
                    call_indirect (type 0)
                  end
                  local.get 1
                  i64.load offset=48
                  local.tee 3
                  i64.const -12884901888
                  i64.lt_u
                  br_if 3 (;@4;)
                  br 6 (;@1;)
                end
                local.get 1
                i32.load offset=44
                local.tee 1
                i32.eqz
                br_if 2 (;@4;)
                br 4 (;@2;)
              end
              local.get 1
              i32.const 240
              i32.add
              local.set 4
              local.get 1
              i32.const 236
              i32.add
              local.set 5
              loop  ;; label = @6
                local.get 4
                i32.load
                local.tee 4
                local.get 5
                i32.eq
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  local.get 4
                  i32.const 20
                  i32.sub
                  local.get 2
                  call_indirect (type 0)
                  local.get 4
                  i32.const 4
                  i32.add
                  local.set 4
                  br 1 (;@6;)
                end
              end
              local.get 1
              i64.load offset=208
              local.tee 3
              i64.const -12884901888
              i64.ge_u
              if  ;; label = @6
                local.get 0
                local.get 3
                i32.wrap_i64
                local.get 2
                call_indirect (type 0)
              end
              local.get 1
              i64.load offset=216
              local.tee 3
              i64.const -12884901888
              i64.ge_u
              if  ;; label = @6
                local.get 0
                local.get 3
                i32.wrap_i64
                local.get 2
                call_indirect (type 0)
              end
              local.get 1
              i64.load offset=192
              local.tee 3
              i64.const -12884901888
              i64.ge_u
              if  ;; label = @6
                local.get 0
                local.get 3
                i32.wrap_i64
                local.get 2
                call_indirect (type 0)
              end
              local.get 1
              i64.load offset=200
              local.tee 3
              i64.const -12884901888
              i64.ge_u
              if  ;; label = @6
                local.get 0
                local.get 3
                i32.wrap_i64
                local.get 2
                call_indirect (type 0)
              end
              local.get 1
              i64.load offset=184
              local.tee 3
              i64.const -12884901888
              i64.ge_u
              if  ;; label = @6
                local.get 0
                local.get 3
                i32.wrap_i64
                local.get 2
                call_indirect (type 0)
              end
              local.get 1
              i32.const 104
              i32.add
              local.set 5
              i32.const 0
              local.set 4
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  i32.const 8
                  i32.eq
                  if  ;; label = @8
                    i32.const 0
                    local.set 4
                    loop  ;; label = @9
                      local.get 4
                      local.get 0
                      i32.load offset=64
                      i32.ge_s
                      br_if 2 (;@7;)
                      local.get 1
                      i32.load offset=56
                      local.get 4
                      i32.const 3
                      i32.shl
                      i32.add
                      i64.load
                      local.tee 3
                      i64.const -12884901888
                      i64.ge_u
                      if  ;; label = @10
                        local.get 0
                        local.get 3
                        i32.wrap_i64
                        local.get 2
                        call_indirect (type 0)
                      end
                      local.get 4
                      i32.const 1
                      i32.add
                      local.set 4
                      br 0 (;@9;)
                    end
                    unreachable
                  end
                  local.get 5
                  local.get 4
                  i32.const 3
                  i32.shl
                  i32.add
                  i64.load
                  local.tee 3
                  i64.const -12884901888
                  i64.ge_u
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    i32.wrap_i64
                    local.get 2
                    call_indirect (type 0)
                  end
                  local.get 4
                  i32.const 1
                  i32.add
                  local.set 4
                  br 1 (;@6;)
                end
              end
              local.get 1
              i64.load offset=168
              local.tee 3
              i64.const -12884901888
              i64.ge_u
              if  ;; label = @6
                local.get 0
                local.get 3
                i32.wrap_i64
                local.get 2
                call_indirect (type 0)
              end
              local.get 1
              i64.load offset=176
              local.tee 3
              i64.const -12884901888
              i64.ge_u
              if  ;; label = @6
                local.get 0
                local.get 3
                i32.wrap_i64
                local.get 2
                call_indirect (type 0)
              end
              local.get 1
              i64.load offset=96
              local.tee 3
              i64.const -12884901888
              i64.ge_u
              if  ;; label = @6
                local.get 0
                local.get 3
                i32.wrap_i64
                local.get 2
                call_indirect (type 0)
              end
              local.get 1
              i64.load offset=80
              local.tee 3
              i64.const -12884901888
              i64.ge_u
              if  ;; label = @6
                local.get 0
                local.get 3
                i32.wrap_i64
                local.get 2
                call_indirect (type 0)
              end
              local.get 1
              i64.load offset=88
              local.tee 3
              i64.const -12884901888
              i64.ge_u
              if  ;; label = @6
                local.get 0
                local.get 3
                i32.wrap_i64
                local.get 2
                call_indirect (type 0)
              end
              local.get 1
              i64.load offset=72
              local.tee 3
              i64.const -12884901888
              i64.ge_u
              if  ;; label = @6
                local.get 0
                local.get 3
                i32.wrap_i64
                local.get 2
                call_indirect (type 0)
              end
              local.get 1
              i64.load offset=64
              local.tee 3
              i64.const -12884901888
              i64.ge_u
              if  ;; label = @6
                local.get 0
                local.get 3
                i32.wrap_i64
                local.get 2
                call_indirect (type 0)
              end
              local.get 1
              i32.load offset=36
              local.tee 4
              if  ;; label = @6
                local.get 0
                local.get 4
                local.get 2
                call_indirect (type 0)
              end
              local.get 1
              i32.load offset=40
              local.tee 4
              if  ;; label = @6
                local.get 0
                local.get 4
                local.get 2
                call_indirect (type 0)
              end
              local.get 1
              i32.load offset=44
              local.tee 4
              if  ;; label = @6
                local.get 0
                local.get 4
                local.get 2
                call_indirect (type 0)
              end
              local.get 1
              i32.load offset=48
              local.tee 4
              if  ;; label = @6
                local.get 0
                local.get 4
                local.get 2
                call_indirect (type 0)
              end
              local.get 1
              i32.load offset=52
              local.tee 1
              i32.eqz
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
            loop  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=32
                local.get 4
                i32.le_s
                if  ;; label = @7
                  i32.const 0
                  local.set 4
                  loop  ;; label = @8
                    local.get 4
                    local.get 1
                    i32.load offset=44
                    i32.ge_s
                    br_if 2 (;@6;)
                    block  ;; label = @9
                      local.get 1
                      i32.load offset=40
                      local.get 4
                      i32.const 20
                      i32.mul
                      i32.add
                      local.tee 5
                      i32.load offset=8
                      br_if 0 (;@9;)
                      local.get 5
                      i32.load offset=4
                      local.tee 5
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 5
                      local.get 2
                      call_indirect (type 0)
                    end
                    local.get 4
                    i32.const 1
                    i32.add
                    local.set 4
                    br 0 (;@8;)
                  end
                  unreachable
                end
                local.get 1
                i32.load offset=28
                local.get 4
                i32.const 4
                i32.shl
                i32.add
                i64.load offset=8
                local.tee 3
                i64.const -12884901888
                i64.ge_u
                if  ;; label = @7
                  local.get 0
                  local.get 3
                  i32.wrap_i64
                  local.get 2
                  call_indirect (type 0)
                end
                local.get 4
                i32.const 1
                i32.add
                local.set 4
                br 1 (;@5;)
              end
            end
            local.get 1
            i64.load offset=80
            local.tee 3
            i64.const -12884901888
            i64.ge_u
            if  ;; label = @5
              local.get 0
              local.get 3
              i32.wrap_i64
              local.get 2
              call_indirect (type 0)
            end
            local.get 1
            i64.load offset=88
            local.tee 3
            i64.const -12884901888
            i64.ge_u
            if  ;; label = @5
              local.get 0
              local.get 3
              i32.wrap_i64
              local.get 2
              call_indirect (type 0)
            end
            local.get 1
            i64.load offset=184
            local.tee 3
            i64.const -12884901888
            i64.ge_u
            if  ;; label = @5
              local.get 0
              local.get 3
              i32.wrap_i64
              local.get 2
              call_indirect (type 0)
            end
            local.get 1
            i64.load offset=192
            local.tee 3
            i64.const -12884901888
            i64.ge_u
            if  ;; label = @5
              local.get 0
              local.get 3
              i32.wrap_i64
              local.get 2
              call_indirect (type 0)
            end
            local.get 1
            i64.load offset=152
            local.tee 3
            i64.const -12884901888
            i64.ge_u
            if  ;; label = @5
              local.get 0
              local.get 3
              i32.wrap_i64
              local.get 2
              call_indirect (type 0)
            end
            local.get 1
            i64.load offset=160
            local.tee 3
            i64.const -12884901888
            i64.ge_u
            if  ;; label = @5
              local.get 0
              local.get 3
              i32.wrap_i64
              local.get 2
              call_indirect (type 0)
            end
            local.get 1
            i64.load offset=168
            local.tee 3
            i64.const -12884901888
            i64.ge_u
            if  ;; label = @5
              local.get 0
              local.get 3
              i32.wrap_i64
              local.get 2
              call_indirect (type 0)
            end
            local.get 1
            i64.load offset=200
            local.tee 3
            i64.const -12884901888
            i64.lt_u
            br_if 0 (;@4;)
            local.get 0
            local.get 3
            i32.wrap_i64
            local.get 2
            call_indirect (type 0)
          end
          return
        end
        call $fn_46
        unreachable
      end
      local.get 0
      local.get 1
      local.get 2
      call_indirect (type 0)
      return
    end
    local.get 0
    local.get 3
    i32.wrap_i64
    local.get 2
    call_indirect (type 0))
  ;; Function 504
  (func $fn_504 (type 6) (param i32 i32 i32)
    (local i32 i32 i64)
    local.get 2
    i32.load8_u offset=4
    i32.eqz
    if  ;; label = @1
      local.get 2
      i64.load offset=24
      local.set 5
      block  ;; label = @2
        local.get 1
        i32.load
        if  ;; label = @3
          local.get 0
          local.get 5
          call $fn_155
          br 1 (;@2;)
        end
        local.get 0
        local.get 5
        call $fn_34
      end
      local.get 0
      local.get 2
      i64.load offset=32
      call $fn_34
      local.get 2
      local.get 2
      i32.load
      i32.const 1
      i32.sub
      local.tee 3
      i32.store
      block  ;; label = @2
        local.get 3
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.load offset=8
          local.tee 3
          local.get 2
          i32.load offset=12
          local.tee 4
          i32.store offset=4
          local.get 4
          local.get 3
          i32.store
          local.get 2
          i64.const 0
          i64.store offset=8 align=4
          local.get 0
          i32.const 16
          i32.add
          local.get 2
          local.get 0
          i32.load offset=4
          call_indirect (type 0)
          br 1 (;@2;)
        end
        local.get 2
        i64.const 12884901888
        i64.store offset=32
        local.get 2
        i64.const 12884901888
        i64.store offset=24
        local.get 2
        i32.const 1
        i32.store8 offset=4
      end
      local.get 1
      local.get 1
      i32.load offset=12
      i32.const 1
      i32.sub
      i32.store offset=12
    end)
  ;; Function 505
  ;; Direct call path from QTS_Eval
  (func $via_QTS_Eval_505 (type 72) (param i32 i64 i64 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.wrap_i64
    local.tee 9
    i32.load offset=32
    local.tee 6
    i32.load16_u offset=40
    local.tee 5
    local.get 3
    local.get 3
    local.get 5
    i32.lt_s
    select
    local.tee 10
    local.get 6
    i32.load16_u offset=42
    i32.add
    local.get 6
    i32.load16_u offset=46
    i32.add
    i32.const 3
    i32.shl
    local.get 6
    i32.load16_u offset=48
    i32.const 2
    i32.shl
    i32.add
    i32.const 104
    i32.add
    call $fn_39
    local.tee 5
    if  ;; label = @1
      local.get 5
      i32.const 0
      i32.const 104
      memory.fill
      local.get 5
      i32.const 1
      i32.store
      local.get 0
      i32.load offset=16
      local.set 0
      local.get 5
      i32.const 4
      i32.store8 offset=4
      local.get 0
      i32.load offset=80
      local.tee 7
      local.get 5
      i32.const 8
      i32.add
      local.tee 8
      i32.store offset=4
      local.get 5
      local.get 0
      i32.const 80
      i32.add
      i32.store offset=12
      local.get 5
      local.get 7
      i32.store offset=8
      local.get 0
      local.get 8
      i32.store offset=80
      local.get 5
      local.get 6
      i32.load8_u offset=16
      i32.const 4
      i32.or
      i32.store offset=92
      local.get 6
      i32.load offset=20
      local.set 0
      local.get 5
      local.get 5
      i32.const 104
      i32.add
      local.tee 7
      i32.store offset=72
      local.get 5
      local.get 0
      i32.store offset=84
      local.get 1
      i64.const -38654705664
      i64.ge_u
      if  ;; label = @2
        local.get 9
        local.get 9
        i32.load
        i32.const 1
        i32.add
        i32.store
      end
      local.get 5
      local.get 1
      i64.store offset=64
      local.get 2
      i64.const -38654705664
      i64.ge_u
      if  ;; label = @2
        local.get 2
        i32.wrap_i64
        local.tee 0
        local.get 0
        i32.load
        i32.const 1
        i32.add
        i32.store
      end
      local.get 5
      local.get 10
      i32.store offset=88
      local.get 5
      local.get 3
      i32.store offset=24
      local.get 5
      local.get 2
      i64.store offset=16
      local.get 5
      local.get 7
      local.get 10
      i32.const 3
      i32.shl
      i32.add
      local.tee 0
      i32.store offset=76
      local.get 5
      local.get 0
      local.get 6
      i32.load16_u offset=42
      local.tee 9
      i32.const 3
      i32.shl
      i32.add
      local.tee 0
      i32.store offset=96
      local.get 5
      local.get 0
      local.get 6
      i32.load16_u offset=46
      i32.const 3
      i32.shl
      i32.add
      local.tee 8
      i32.store offset=80
      local.get 6
      i32.load16_u offset=48
      local.set 6
      i32.const 0
      local.set 0
      loop  ;; label = @2
        local.get 0
        local.get 6
        i32.eq
        if  ;; label = @3
          i32.const 0
          local.set 0
          local.get 3
          i32.const 0
          local.get 3
          i32.const 0
          i32.gt_s
          select
          local.set 6
          loop  ;; label = @4
            local.get 0
            local.get 6
            i32.ne
            if  ;; label = @5
              local.get 4
              local.get 0
              i32.const 3
              i32.shl
              local.tee 8
              i32.add
              i64.load
              local.tee 1
              i64.const -38654705664
              i64.ge_u
              if  ;; label = @6
                local.get 1
                i32.wrap_i64
                local.tee 11
                local.get 11
                i32.load
                i32.const 1
                i32.add
                i32.store
              end
              local.get 7
              local.get 8
              i32.add
              local.get 1
              i64.store
              local.get 0
              i32.const 1
              i32.add
              local.set 0
              br 1 (;@4;)
            end
          end
          local.get 3
          local.get 9
          local.get 10
          i32.add
          local.tee 0
          local.get 0
          local.get 3
          i32.lt_s
          select
          local.set 0
          loop  ;; label = @4
            local.get 0
            local.get 3
            i32.eq
            i32.eqz
            if  ;; label = @5
              local.get 7
              local.get 3
              i32.const 3
              i32.shl
              i32.add
              i64.const 12884901888
              i64.store
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              br 1 (;@4;)
            end
          end
          local.get 5
          i64.const 12884901888
          i64.store offset=48
          local.get 5
          i64.const 12884901888
          i64.store offset=40
          local.get 5
          i32.const 0
          i32.store offset=32
        else
          local.get 8
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          i32.const 0
          i32.store
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          br 1 (;@2;)
        end
      end
    end
    local.get 5)
  ;; Function 506
  ;; Initial table slot: 66
  (func $fn_506 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 5
    i32.load
    local.set 4
    local.get 2
    local.get 3
    i64.load
    local.tee 1
    i64.store offset=8
    block (result i64)  ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=16
      i32.load offset=128
      i32.lt_u
      if  ;; label = @2
        local.get 0
        call $fn_116
        i64.const 25769803776
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.load offset=100
              local.tee 3
              i32.const 24
              i32.shr_u
              i32.const 4
              i32.sub
              br_table 2 (;@3;) 0 (;@5;) 1 (;@4;)
            end
            local.get 4
            i32.load8_u offset=176
            br_if 2 (;@2;)
            i32.const 10781
            i32.const 18527
            i32.const 30674
            i32.const 17825
            call $host_b
            unreachable
          end
          i32.const 21287
          i32.const 18527
          i32.const 30678
          i32.const 17825
          call $host_b
          unreachable
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.load8_u offset=176
            i32.eqz
            if  ;; label = @5
              local.get 4
              i32.load offset=132
              i32.eqz
              br_if 1 (;@4;)
              local.get 4
              i32.const 1
              i32.store8 offset=176
              local.get 1
              i64.const -38654705664
              i64.ge_u
              if  ;; label = @6
                local.get 1
                i32.wrap_i64
                local.tee 3
                local.get 3
                i32.load
                i32.const 1
                i32.add
                i32.store
                local.get 4
                i32.load offset=100
                local.set 3
              end
              i32.const 0
              local.set 5
              local.get 4
              i32.const 0
              i32.store offset=132
              local.get 4
              local.get 1
              i64.store offset=184
              local.get 4
              local.get 3
              i32.const 16777215
              i32.and
              i32.const 83886080
              i32.or
              i32.store offset=100
              local.get 4
              i64.load32_u offset=156
              i64.const 32
              i64.shl
              i64.const 12884901888
              i64.ne
              if  ;; label = @6
                local.get 4
                i32.load offset=144
                local.get 4
                i32.ne
                br_if 3 (;@3;)
                local.get 0
                local.get 0
                local.get 4
                i64.load offset=168
                i64.const 12884901888
                i32.const 1
                local.get 2
                i32.const 8
                i32.add
                call $fn_28
                call $fn_19
              end
              loop  ;; label = @6
                local.get 5
                local.get 4
                i32.load offset=120
                i32.ge_s
                br_if 4 (;@2;)
                local.get 4
                i32.load offset=116
                local.get 5
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.tee 3
                local.get 3
                i32.load
                i32.const 1
                i32.add
                i32.store
                local.get 2
                local.get 3
                i64.extend_i32_u
                i64.const -12884901888
                i64.or
                local.tee 1
                i64.store
                local.get 0
                local.get 1
                local.get 5
                local.get 2
                i32.const 8
                i32.add
                local.get 5
                local.get 2
                call $fn_506
                drop
                local.get 0
                local.get 1
                call $fn_19
                local.get 5
                i32.const 1
                i32.add
                local.set 5
                br 0 (;@6;)
              end
              unreachable
            end
            i32.const 10780
            i32.const 18527
            i32.const 30679
            i32.const 17825
            call $host_b
            unreachable
          end
          i32.const 11119
          i32.const 18527
          i32.const 30680
          i32.const 17825
          call $host_b
          unreachable
        end
        i32.const 15419
        i32.const 18527
        i32.const 30689
        i32.const 17825
        call $host_b
        unreachable
      end
      i64.const 12884901888
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 507
  ;; Direct call path from QTS_Eval
  ;; Initial table slot: 38
  (func $via_QTS_Eval_507 (type 23) (param i32 i64 i64 i32 i32 i32) (result i64)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    call $via_QTS_Eval_505
    local.tee 3
    i32.eqz
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    i64.const 25769803776
    local.set 2
    local.get 0
    local.get 3
    i32.const 40
    i32.add
    call $fn_287
    local.tee 1
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.ne
    if  ;; label = @1
      local.get 0
      local.get 3
      call $via_QTS_Eval_679
      local.get 1
      local.set 2
    end
    local.get 0
    i32.load offset=16
    local.get 3
    call $fn_252
    local.get 2)
  ;; Function 508
  (func $fn_508 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 1
        i32.const -2147483648
        i32.or
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      i32.const 5
      i32.add
      local.tee 4
      local.get 4
      local.get 1
      call $fn_223
      call $fn_117
      local.tee 5
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.get 5
      i32.wrap_i64
      i32.const 1
      call $fn_326
      local.set 2
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 509
  (func $fn_509 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    i32.const -1
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 1
      i32.shl
      i32.const 16
      i32.add
      local.get 3
      i32.const 12
      i32.add
      call $fn_195
      local.tee 4
      i32.eqz
      if  ;; label = @2
        local.get 0
        call $fn_430
        br 1 (;@1;)
      end
      local.get 4
      i32.const 16
      i32.add
      local.set 5
      local.get 0
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=12
      local.set 6
      loop  ;; label = @2
        local.get 2
        i32.const 0
        i32.le_s
        i32.eqz
        if  ;; label = @3
          local.get 5
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          i32.const 1
          i32.shl
          i32.add
          local.get 2
          local.get 5
          i32.add
          i32.load8_u
          i32.store16
          br 1 (;@2;)
        end
      end
      local.get 0
      i32.const 1
      i32.store offset=16
      local.get 0
      local.get 4
      i32.store offset=4
      local.get 0
      local.get 6
      i32.const 1
      i32.shr_u
      local.get 1
      i32.add
      i32.store offset=12
      i32.const 0
      local.set 2
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 510
  (func $fn_510 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 16
    i32.add
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 0
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 0
        i32.const 2147483647
        i32.and
        local.set 3
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 0
          local.get 3
          i32.eq
          br_if 2 (;@1;)
          local.get 2
          local.get 0
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          local.get 1
          i32.const 263
          i32.mul
          i32.add
          local.set 1
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 2
      local.get 0
      local.get 1
      call $fn_695
      local.set 1
    end
    local.get 1)
  ;; Function 511
  (func $fn_511 (type 19) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 3
    i32.const 0
    local.get 3
    i32.const 0
    i32.gt_s
    select
    local.set 6
    i32.const 0
    local.set 3
    loop  ;; label = @1
      local.get 3
      local.get 6
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        local.tee 4
        i32.add
        local.get 1
        local.get 4
        i32.add
        i32.load
        local.tee 7
        local.get 2
        local.get 4
        i32.add
        i32.load
        local.tee 4
        i32.sub
        local.tee 8
        local.get 5
        i32.sub
        i32.store
        local.get 4
        local.get 7
        i32.gt_u
        local.get 5
        local.get 8
        i32.gt_u
        i32.or
        local.set 5
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        br 1 (;@1;)
      end
    end)
  ;; Function 512
  (func $fn_512 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.set 5
    i32.const 32
    local.get 3
    i32.sub
    local.set 6
    i32.const 0
    local.set 2
    loop  ;; label = @1
      local.get 2
      local.get 5
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.const 2
        i32.shl
        local.tee 7
        i32.add
        local.get 4
        local.get 1
        local.get 7
        i32.add
        i32.load
        local.tee 4
        local.get 3
        i32.shl
        i32.or
        i32.store
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        local.get 4
        local.get 6
        i32.shr_u
        local.set 4
        br 1 (;@1;)
      end
    end
    local.get 4)
  ;; Function 513
  (func $fn_513 (type 90) (param i32 i32 i32 i32 i32) (result f64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    local.get 0
    i32.store offset=12
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load8_u
          local.tee 5
          i32.const 43
          i32.sub
          br_table 1 (;@2;) 2 (;@1;) 0 (;@3;) 2 (;@1;)
        end
        i64.const -9223372036854775808
        local.set 24
      end
      local.get 7
      local.get 0
      i32.const 1
      i32.add
      local.tee 6
      i32.store offset=12
      local.get 0
      i32.load8_u offset=1
      local.set 5
      local.get 6
      local.set 0
    end
    block (result f64)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 5
                      i32.const 255
                      i32.and
                      i32.const 48
                      i32.eq
                      if  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 0
                                      i32.load8_u offset=1
                                      local.tee 6
                                      i32.const 120
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 6
                                        i32.const 111
                                        i32.eq
                                        br_if 2 (;@16;)
                                        local.get 6
                                        i32.const 88
                                        i32.ne
                                        br_if 1 (;@17;)
                                      end
                                      local.get 2
                                      i32.const -17
                                      i32.and
                                      i32.eqz
                                      if  ;; label = @18
                                        i32.const 16
                                        local.set 2
                                        br 7 (;@11;)
                                      end
                                      local.get 6
                                      i32.const 98
                                      i32.eq
                                      br_if 11 (;@6;)
                                      local.get 6
                                      i32.const 111
                                      i32.eq
                                      br_if 11 (;@6;)
                                      br 8 (;@9;)
                                    end
                                    local.get 2
                                    i32.eqz
                                    local.get 6
                                    i32.const 79
                                    i32.eq
                                    i32.and
                                    br_if 1 (;@15;)
                                    local.get 6
                                    i32.const 98
                                    i32.eq
                                    br_if 2 (;@14;)
                                    local.get 2
                                    i32.eqz
                                    local.set 9
                                    local.get 2
                                    local.get 6
                                    i32.const 66
                                    i32.ne
                                    i32.or
                                    br_if 7 (;@9;)
                                    br 3 (;@13;)
                                  end
                                  local.get 0
                                  local.set 5
                                  local.get 2
                                  br_if 10 (;@5;)
                                end
                                local.get 3
                                i32.const 2
                                i32.ge_u
                                br_if 2 (;@12;)
                                br 6 (;@8;)
                              end
                              local.get 0
                              local.set 5
                              local.get 2
                              br_if 8 (;@5;)
                            end
                            i32.const 2
                            local.set 2
                            local.get 3
                            i32.const 2
                            i32.lt_u
                            br_if 4 (;@8;)
                            br 1 (;@11;)
                          end
                          i32.const 8
                          local.set 2
                        end
                        local.get 7
                        local.get 0
                        i32.const 2
                        i32.add
                        local.tee 5
                        i32.store offset=12
                        local.get 0
                        i32.load8_u offset=2
                        call $fn_115
                        local.get 2
                        i32.lt_u
                        br_if 5 (;@5;)
                        br 8 (;@2;)
                      end
                      local.get 0
                      local.set 5
                      local.get 3
                      i32.const 1
                      i32.and
                      br_if 2 (;@7;)
                      local.get 0
                      i32.const 3667
                      local.get 7
                      i32.const 12
                      i32.add
                      call $fn_409
                      br_if 5 (;@4;)
                      local.get 7
                      i32.load offset=12
                      local.set 5
                      br 2 (;@7;)
                    end
                    local.get 0
                    local.set 5
                    local.get 9
                    i32.eqz
                    local.get 6
                    i32.extend8_s
                    i32.const 48
                    i32.lt_s
                    i32.or
                    local.get 6
                    i32.const 58
                    i32.ge_u
                    i32.or
                    br_if 1 (;@7;)
                  end
                  i32.const 10
                  local.set 2
                  br 1 (;@6;)
                end
                local.get 2
                i32.const 10
                local.get 2
                select
                local.set 2
                br 1 (;@5;)
              end
              local.get 0
              local.set 5
            end
            local.get 4
            i64.const 1
            i64.store align=4
            local.get 2
            i32.ctz
            local.tee 17
            i32.const 0
            local.get 2
            local.get 17
            i32.shr_s
            local.tee 18
            i32.const 1
            i32.eq
            select
            local.set 13
            local.get 3
            i32.const 1
            i32.and
            local.set 15
            local.get 2
            i32.const 39406
            i32.add
            i32.load8_u
            local.set 19
            local.get 2
            i32.const 39358
            i32.add
            i32.load8_u
            local.set 20
            local.get 2
            i32.const 2
            i32.sub
            local.tee 21
            i32.const 2
            i32.shl
            i32.const 39456
            i32.add
            i32.load
            local.set 22
            i32.const -1
            local.set 14
            i32.const 0
            local.set 9
            block (result i32)  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 5
                        i32.load8_u
                        local.tee 3
                        i32.const 46
                        i32.ne
                        if  ;; label = @11
                          local.get 5
                          local.set 10
                          br 1 (;@10;)
                        end
                        block  ;; label = @11
                          local.get 0
                          local.get 5
                          i32.ge_u
                          if  ;; label = @12
                            i32.const 46
                            local.set 3
                            local.get 15
                            local.get 5
                            i32.load8_s offset=1
                            call $fn_115
                            local.get 2
                            i32.ge_s
                            i32.or
                            br_if 3 (;@9;)
                            local.get 14
                            i32.const 0
                            i32.lt_s
                            br_if 1 (;@11;)
                            br 3 (;@9;)
                          end
                          i32.const 46
                          local.set 3
                          local.get 15
                          local.get 14
                          i32.const 0
                          i32.ge_s
                          i32.or
                          br_if 2 (;@9;)
                        end
                        local.get 7
                        local.get 5
                        i32.const 1
                        i32.add
                        local.tee 10
                        i32.store offset=12
                        local.get 5
                        i32.load8_u offset=1
                        local.set 3
                        local.get 9
                        local.set 14
                      end
                      local.get 3
                      i32.const 255
                      i32.and
                      i32.const 48
                      i32.eq
                      br_if 1 (;@8;)
                      local.get 10
                      local.set 5
                    end
                    local.get 9
                    local.set 10
                    loop  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 3
                                i32.const 255
                                i32.and
                                i32.const 46
                                i32.ne
                                br_if 0 (;@14;)
                                block  ;; label = @15
                                  local.get 0
                                  local.get 5
                                  i32.ge_u
                                  if  ;; label = @16
                                    i32.const 46
                                    local.set 3
                                    local.get 15
                                    local.get 5
                                    i32.load8_s offset=1
                                    call $fn_115
                                    local.get 2
                                    i32.ge_s
                                    i32.or
                                    br_if 2 (;@14;)
                                    br 1 (;@15;)
                                  end
                                  i32.const 46
                                  local.set 3
                                  local.get 15
                                  br_if 1 (;@14;)
                                end
                                local.get 14
                                i32.const 0
                                i32.ge_s
                                br_if 2 (;@12;)
                                local.get 7
                                local.get 5
                                i32.const 1
                                i32.add
                                local.tee 6
                                i32.store offset=12
                                local.get 5
                                i32.load8_u offset=1
                                local.set 3
                                local.get 10
                                local.set 14
                                br 1 (;@13;)
                              end
                              local.get 5
                              local.set 6
                            end
                            local.get 3
                            i32.extend8_s
                            call $fn_115
                            local.tee 3
                            local.get 2
                            i32.lt_u
                            br_if 1 (;@11;)
                            local.get 6
                            local.set 5
                          end
                          local.get 8
                          if  ;; label = @12
                            local.get 4
                            local.get 2
                            local.get 8
                            call $fn_429
                            i32.wrap_i64
                            local.get 12
                            call $fn_813
                          end
                          local.get 13
                          i32.eqz
                          local.get 16
                          i32.eqz
                          i32.or
                          i32.eqz
                          if  ;; label = @12
                            local.get 4
                            local.get 4
                            i32.load offset=4
                            i32.const 1
                            i32.or
                            i32.store offset=4
                          end
                          i32.const 1
                          local.set 12
                          local.get 15
                          i32.eqz
                          br_if 1 (;@10;)
                          br 4 (;@7;)
                        end
                        local.get 7
                        local.get 6
                        i32.const 1
                        i32.add
                        local.tee 5
                        i32.store offset=12
                        block  ;; label = @11
                          local.get 11
                          local.get 20
                          i32.lt_s
                          if  ;; label = @12
                            local.get 3
                            local.get 2
                            local.get 12
                            i32.mul
                            i32.add
                            local.set 12
                            local.get 19
                            local.get 8
                            i32.const 1
                            i32.add
                            local.tee 8
                            i32.eq
                            if  ;; label = @13
                              local.get 4
                              local.get 22
                              local.get 12
                              call $fn_813
                              i32.const 0
                              local.set 12
                              i32.const 0
                              local.set 8
                            end
                            local.get 11
                            i32.const 1
                            i32.add
                            local.set 11
                            br 1 (;@11;)
                          end
                          local.get 3
                          local.get 16
                          i32.or
                          local.set 16
                        end
                        local.get 10
                        i32.const 1
                        i32.add
                        local.set 10
                        local.get 5
                        i32.load8_u
                        local.set 3
                        br 1 (;@9;)
                      end
                    end
                    local.get 5
                    i32.load8_u
                    local.set 3
                    block  ;; label = @9
                      local.get 2
                      i32.const 10
                      i32.eq
                      if  ;; label = @10
                        local.get 3
                        local.tee 6
                        i32.const 32
                        i32.or
                        i32.const 101
                        i32.ne
                        br_if 3 (;@7;)
                        br 1 (;@9;)
                      end
                      i32.const 64
                      local.set 6
                      local.get 3
                      i32.const 64
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 13
                      i32.const 1
                      i32.sub
                      i32.const 3
                      i32.gt_u
                      br_if 2 (;@7;)
                      local.get 3
                      local.tee 6
                      i32.const 32
                      i32.or
                      i32.const 112
                      i32.ne
                      br_if 2 (;@7;)
                    end
                    local.get 0
                    local.get 5
                    i32.ge_u
                    br_if 1 (;@7;)
                    i32.const 1
                    local.set 8
                    local.get 7
                    local.get 5
                    i32.const 1
                    i32.add
                    local.tee 2
                    i32.store offset=12
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 5
                          i32.load8_u offset=1
                          local.tee 3
                          i32.const 43
                          i32.sub
                          br_table 1 (;@10;) 2 (;@9;) 0 (;@11;) 2 (;@9;)
                        end
                        i32.const 0
                        local.set 8
                      end
                      local.get 7
                      local.get 5
                      i32.const 2
                      i32.add
                      local.tee 2
                      i32.store offset=12
                      local.get 5
                      i32.load8_u offset=2
                      local.set 3
                    end
                    local.get 3
                    i32.extend8_s
                    call $fn_115
                    local.tee 3
                    i32.const 9
                    i32.gt_u
                    br_if 6 (;@2;)
                    local.get 6
                    i32.const 223
                    i32.and
                    i32.const 80
                    i32.ne
                    local.set 12
                    i32.const 0
                    local.set 6
                    loop  ;; label = @9
                      local.get 7
                      local.get 2
                      i32.const 1
                      i32.add
                      local.tee 5
                      i32.store offset=12
                      local.get 2
                      i32.load8_s offset=1
                      call $fn_115
                      local.tee 2
                      i32.const 9
                      i32.gt_u
                      i32.eqz
                      if  ;; label = @10
                        local.get 3
                        local.get 2
                        local.get 3
                        i32.const 10
                        i32.mul
                        i32.add
                        local.get 6
                        local.get 3
                        i32.const 214748363
                        i32.gt_s
                        i32.or
                        local.tee 6
                        i32.const 1
                        i32.and
                        select
                        local.set 3
                        local.get 5
                        local.set 2
                        br 1 (;@9;)
                      end
                    end
                    local.get 6
                    local.get 11
                    i32.const 0
                    i32.ne
                    i32.and
                    if  ;; label = @9
                      i64.const 9218868437227405312
                      i64.const 0
                      local.get 8
                      select
                      local.set 23
                      br 6 (;@3;)
                    end
                    local.get 3
                    i32.const 0
                    local.get 3
                    i32.sub
                    local.get 8
                    select
                    br 3 (;@5;)
                  end
                  local.get 7
                  local.get 10
                  i32.const 1
                  i32.add
                  local.tee 5
                  i32.store offset=12
                  local.get 9
                  i32.const 1
                  i32.add
                  local.set 9
                  br 1 (;@6;)
                end
              end
              i32.const 0
            end
            local.set 3
            local.get 0
            local.get 5
            i32.eq
            br_if 2 (;@2;)
            local.get 11
            i32.eqz
            br_if 1 (;@3;)
            local.get 9
            local.get 11
            i32.add
            local.get 10
            local.get 14
            local.get 14
            i32.const 0
            i32.lt_s
            select
            i32.sub
            local.set 0
            block (result i64)  ;; label = @5
              local.get 13
              if  ;; label = @6
                local.get 13
                i32.const 1
                local.get 12
                select
                local.get 3
                i32.mul
                local.get 0
                local.get 13
                i32.mul
                i32.sub
                local.tee 0
                local.get 11
                local.get 13
                i32.mul
                i32.add
                local.tee 2
                local.get 13
                i32.const 1024
                i32.or
                i32.ge_s
                br_if 2 (;@4;)
                local.get 2
                i32.const -1074
                i32.lt_s
                br_if 3 (;@3;)
                local.get 7
                i32.const 8
                i32.add
                local.get 4
                i32.const 0
                local.get 0
                i32.sub
                call $fn_818
                br 1 (;@5;)
              end
              local.get 3
              local.get 0
              i32.sub
              local.tee 0
              local.get 11
              i32.add
              local.tee 2
              local.get 21
              i32.const 1
              i32.shl
              local.tee 3
              i32.const 39600
              i32.add
              i32.load16_s
              i32.gt_s
              br_if 1 (;@4;)
              local.get 2
              local.get 3
              i32.const 39680
              i32.add
              i32.load16_s
              i32.le_s
              br_if 2 (;@3;)
              local.get 7
              i32.const 8
              i32.add
              local.get 4
              local.get 18
              local.get 17
              local.get 0
              call $fn_758
            end
            local.tee 25
            i64.eqz
            br_if 1 (;@3;)
            local.get 7
            i32.load offset=8
            local.tee 0
            i32.const 1024
            i32.gt_s
            br_if 0 (;@4;)
            local.get 0
            i32.const -1073
            i32.lt_s
            br_if 1 (;@3;)
            local.get 0
            i32.const -1022
            i32.le_s
            if  ;; label = @5
              local.get 25
              i32.const -1021
              local.get 0
              i32.sub
              i64.extend_i32_u
              i64.shr_u
              local.set 23
              br 2 (;@3;)
            end
            local.get 25
            i64.const 4503599627370495
            i64.and
            local.get 0
            i32.const 1022
            i32.add
            i64.extend_i32_u
            i64.const 52
            i64.shl
            i64.or
            local.set 23
            br 1 (;@3;)
          end
          i64.const 9218868437227405312
          local.set 23
        end
        local.get 23
        local.get 24
        i64.or
        f64.reinterpret_i64
        br 1 (;@1;)
      end
      f64.const nan (;=nan;)
    end
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 7
      i32.load offset=12
      i32.store
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 514
  (func $fn_514 (type 4) (param i32) (result i32)
    (local i32 i32 i32 i64)
    local.get 0
    i32.load offset=480
    local.tee 3
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    local.get 3
    i32.const 1
    i32.sub
    local.tee 1
    i32.store offset=480
    local.get 0
    local.get 1
    i32.const 3
    i32.shl
    i32.add
    local.set 2
    loop  ;; label = @1
      local.get 2
      i64.load
      local.tee 4
      i64.const -4294967296
      i64.and
      i64.const -30064771072
      i64.eq
      if  ;; label = @2
        local.get 4
        i32.wrap_i64
        return
      end
      local.get 1
      i32.const 60
      i32.lt_s
      if  ;; label = @2
        local.get 4
        i32.wrap_i64
        local.tee 2
        i64.load offset=24
        local.set 4
        local.get 0
        local.get 1
        i32.const 1
        i32.add
        local.tee 3
        i32.store offset=480
        local.get 0
        local.get 1
        i32.const 3
        i32.shl
        i32.add
        local.get 4
        i64.store
        local.get 2
        i32.const 16
        i32.add
        local.set 2
        local.get 3
        local.set 1
        br 1 (;@1;)
      end
    end
    i32.const 20034
    i32.const 18527
    i32.const 4338
    i32.const 4955
    call $host_b
    unreachable)
  ;; Function 515
  (func $fn_515 (type 25) (param i32 i64 i64) (result i32)
    (local i32 i32 i32 i32 i64)
    block  ;; label = @1
      local.get 0
      local.get 2
      call $fn_48
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.wrap_i64
      local.tee 5
      i32.load16_u offset=6
      i32.const 14
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 5
        i32.load offset=32
        i64.load
        call $fn_733
        return
      end
      local.get 1
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        local.get 2
        i32.const 63
        local.get 2
        i32.const 0
        call $fn_24
        local.tee 7
        i64.const -4294967297
        i64.le_u
        if  ;; label = @3
          i32.const -1
          local.set 4
          local.get 7
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 0
          i32.const 6654
          i32.const 0
          call $fn_22
          br 1 (;@2;)
        end
        local.get 1
        i32.wrap_i64
        local.set 3
        local.get 7
        i32.wrap_i64
        local.set 6
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load offset=20
            i32.load offset=44
            local.tee 5
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.load16_u offset=4
              i32.const 3072
              i32.and
              i32.const 1024
              i32.ne
              br_if 3 (;@2;)
              local.get 3
              local.get 3
              i32.load
              i32.const 1
              i32.add
              i32.store
              local.get 3
              i64.extend_i32_u
              i64.const -4294967296
              i64.or
              local.set 1
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_334
                  local.tee 1
                  i64.const -4294967296
                  i64.and
                  local.tee 2
                  i64.const 8589934592
                  i64.eq
                  br_if 5 (;@2;)
                  local.get 2
                  i64.const 25769803776
                  i64.eq
                  br_if 1 (;@6;)
                  local.get 1
                  i32.wrap_i64
                  local.get 6
                  i32.eq
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    call $fn_19
                    br 4 (;@4;)
                  end
                  local.get 0
                  call $fn_127
                  i32.eqz
                  br_if 0 (;@7;)
                end
                local.get 0
                local.get 1
                call $fn_19
              end
              i32.const -1
              local.set 4
              br 3 (;@2;)
            end
            local.get 5
            local.tee 3
            local.get 6
            i32.ne
            br_if 1 (;@3;)
          end
        end
        i32.const 1
        local.set 4
      end
      local.get 0
      local.get 7
      call $fn_19
    end
    local.get 4)
  ;; Function 516
  (func $fn_516 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.const 0
      local.get 1
      i32.const 0
      local.get 0
      i32.load offset=4
      i32.const 2147483647
      i32.and
      local.tee 0
      local.get 1
      i32.load offset=4
      i32.const 2147483647
      i32.and
      local.tee 2
      local.get 0
      local.get 2
      i32.lt_u
      local.tee 3
      select
      call $fn_411
      local.tee 1
      br_if 0 (;@1;)
      i32.const 0
      local.set 1
      local.get 0
      local.get 2
      i32.eq
      br_if 0 (;@1;)
      i32.const -1
      i32.const 1
      local.get 3
      select
      local.set 1
    end
    local.get 1)
  ;; Function 517
  (func $fn_517 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    local.get 0
    local.get 2
    i32.load offset=4
    local.get 1
    i32.load offset=4
    i32.add
    call $fn_89
    local.tee 7
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 2
    i32.const 4
    i32.add
    local.set 5
    local.get 1
    i32.const 4
    i32.add
    local.set 6
    local.get 2
    i32.load offset=4
    local.set 3
    local.get 7
    i32.const 8
    i32.add
    local.tee 4
    local.get 1
    i32.load offset=4
    local.tee 8
    i32.const 2
    i32.shl
    local.tee 12
    i32.add
    local.get 4
    local.get 1
    i32.const 8
    i32.add
    local.tee 9
    local.get 8
    local.get 2
    i32.load offset=8
    i32.const 0
    call $fn_408
    i32.store
    i32.const 1
    local.get 3
    local.get 3
    i32.const 1
    i32.le_u
    select
    local.set 13
    local.get 2
    i32.const 8
    i32.add
    local.set 10
    i32.const 1
    local.set 3
    loop  ;; label = @1
      local.get 3
      local.get 13
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 4
        local.get 3
        i32.const 2
        i32.shl
        local.tee 1
        i32.add
        local.set 11
        local.get 1
        local.get 10
        i32.add
        i64.load32_u
        local.set 16
        i32.const 0
        local.set 1
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 2
          local.get 8
          i32.eq
          i32.eqz
          if  ;; label = @4
            local.get 11
            local.get 2
            i32.const 2
            i32.shl
            local.tee 14
            i32.add
            local.tee 15
            local.get 15
            i64.load32_u
            local.get 1
            i64.extend_i32_u
            local.get 9
            local.get 14
            i32.add
            i64.load32_u
            local.get 16
            i64.mul
            i64.add
            i64.add
            local.tee 17
            i64.store32
            local.get 17
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            local.set 1
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            br 1 (;@3;)
          end
        end
        local.get 11
        local.get 12
        i32.add
        local.get 1
        i32.store
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        br 1 (;@1;)
      end
    end
    local.get 6
    local.get 6
    i32.load
    i32.const 2
    i32.shl
    local.tee 1
    i32.add
    i32.load
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      local.get 4
      i32.add
      local.tee 1
      local.get 1
      local.get 10
      local.get 5
      i32.load
      call $fn_511
    end
    local.get 5
    local.get 5
    i32.load
    local.tee 1
    i32.const 2
    i32.shl
    i32.add
    i32.load
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.tee 1
      local.get 1
      local.get 9
      local.get 6
      i32.load
      call $fn_511
    end
    local.get 0
    local.get 7
    call $fn_251)
  ;; Function 518
  (func $fn_518 (type 11) (param i32 i64) (result i32)
    block  ;; label = @1
      local.get 1
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 0
        i32.const 1
        call $fn_89
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i64.store32 offset=8
        local.get 0
        return
      end
      local.get 0
      i32.const 2
      call $fn_89
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i64.store offset=8 align=4
      local.get 0
      return
    end
    i32.const 0)
  ;; Function 519
  (func $fn_519 (type 21) (param i32 i64 i64) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64)
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.wrap_i64
      local.tee 3
      local.get 2
      call $fn_737
      if  ;; label = @2
        local.get 1
        local.set 9
        br 1 (;@1;)
      end
      block (result i64)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.wrap_i64
            local.tee 6
            i32.load offset=4
            local.tee 4
            i32.const 2147483647
            i32.and
            local.get 3
            i32.load offset=4
            local.tee 7
            i32.const 2147483647
            i32.and
            i32.add
            local.tee 8
            i32.const 1073741824
            i32.ge_u
            if  ;; label = @5
              local.get 0
              i32.const 13201
              i32.const 0
              call $fn_54
              br 1 (;@4;)
            end
            local.get 0
            local.get 8
            local.get 4
            local.get 7
            i32.or
            local.tee 5
            i32.const 31
            i32.shr_u
            call $fn_224
            local.tee 7
            br_if 1 (;@3;)
          end
          i64.const 25769803776
          br 1 (;@2;)
        end
        local.get 7
        i32.const 16
        i32.add
        local.set 4
        block  ;; label = @3
          local.get 5
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 3
            i32.load offset=4
            i32.const 2147483647
            i32.and
            local.tee 5
            if  ;; label = @5
              local.get 4
              local.get 3
              i32.const 16
              i32.add
              local.get 5
              memory.copy
            end
            local.get 6
            i32.load offset=4
            i32.const 2147483647
            i32.and
            local.tee 5
            if  ;; label = @5
              local.get 4
              local.get 3
              i32.load offset=4
              i32.const 2147483647
              i32.and
              i32.add
              local.get 6
              i32.const 16
              i32.add
              local.get 5
              memory.copy
            end
            local.get 4
            local.get 8
            i32.add
            i32.const 0
            i32.store8
            br 1 (;@3;)
          end
          local.get 4
          local.get 3
          local.get 3
          i32.load offset=4
          i32.const 2147483647
          i32.and
          call $fn_703
          local.get 4
          local.get 3
          i32.load offset=4
          i32.const 1
          i32.shl
          i32.add
          local.get 6
          local.get 6
          i32.load offset=4
          i32.const 2147483647
          i32.and
          call $fn_703
        end
        local.get 7
        i64.extend_i32_u
        i64.const -30064771072
        i64.or
      end
      local.set 9
      local.get 0
      local.get 1
      call $fn_19
    end
    local.get 0
    local.get 2
    call $fn_19
    local.get 9)
  ;; Function 520
  ;; Direct callers in the API: QTS_RuntimeDumpMemoryUsage
  (func $fn_520 (type 6) (param i32 i32 i32)
    local.get 2
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.extend8_s
      local.get 2
      memory.fill
    end)
  ;; Function 521
  (func $fn_521 (type 7) (param i32 i64) (result i64)
    local.get 1
    i64.const 2147483647
    i64.le_u
    if  ;; label = @1
      local.get 1
      i64.const 30064771072
      i64.or
      return
    end
    block  ;; label = @1
      local.get 1
      i64.const 0
      i64.ge_s
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_699
        local.set 0
        br 1 (;@1;)
      end
      local.get 0
      i32.const 3
      call $fn_89
      local.tee 0
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 0
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store offset=16
      local.get 0
      local.get 1
      i64.store offset=8 align=4
    end
    local.get 0
    i64.extend_i32_u
    i64.const -38654705664
    i64.or
    i64.const 25769803776
    local.get 0
    select)
  ;; Function 522
  (func $fn_522 (type 20) (param i32 i64 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 1
    i32.wrap_i64
    local.tee 5
    i32.load offset=20
    local.tee 3
    i32.const 48
    i32.add
    local.set 7
    local.get 3
    local.get 3
    i32.load offset=24
    local.get 2
    i32.and
    i32.const -1
    i32.xor
    i32.const 2
    i32.shl
    i32.add
    i32.load
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        loop  ;; label = @3
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
          local.get 7
          local.get 3
          i32.const 1
          i32.sub
          local.tee 4
          i32.const 3
          i32.shl
          i32.add
          local.tee 3
          i32.load
          local.set 6
          local.get 2
          local.get 3
          i32.load offset=4
          i32.ne
          if  ;; label = @4
            local.get 6
            i32.const 67108863
            i32.and
            local.set 3
            br 1 (;@3;)
          end
        end
        local.get 6
        i32.const -1073741824
        i32.ge_s
        br_if 1 (;@1;)
        local.get 5
        i32.load offset=24
        local.get 4
        i32.const 3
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
        return
      end
      i32.const 0
      local.set 3
      local.get 0
      i32.const 1
      call $fn_199
      local.tee 4
      if (result i32)  ;; label = @2
        local.get 0
        local.get 5
        local.get 2
        i32.const 39
        call $fn_126
        local.tee 2
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=16
          local.get 4
          call $fn_141
          i32.const 0
          return
        end
        local.get 2
        local.get 4
        i32.store
        local.get 4
        local.get 4
        i32.load
        i32.const 1
        i32.add
        i32.store
        local.get 4
      else
        i32.const 0
      end
      return
    end
    i32.const 20206
    i32.const 18527
    i32.const 16694
    i32.const 10253
    call $host_b
    unreachable)
  ;; Function 523
  (func $fn_523 (type 14) (param i32 i32 i64) (result i32)
    (local i64 i32)
    block (result i32)  ;; label = @1
      local.get 0
      local.get 2
      call $fn_701
      local.tee 3
      i64.const -4294967296
      i64.and
      local.tee 2
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        i64.const 0
        local.set 2
        i32.const -1
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 2
        i64.const 30064771072
        i64.eq
        if  ;; label = @3
          local.get 3
          i64.extend32_s
          local.set 2
          br 1 (;@2;)
        end
        local.get 3
        i32.wrap_i64
        local.tee 4
        i64.load32_u offset=8
        local.set 2
        local.get 4
        i32.load offset=4
        i32.const 2
        i32.ge_u
        if  ;; label = @3
          local.get 4
          i64.load32_u offset=12
          i64.const 32
          i64.shl
          local.get 2
          i64.or
          local.set 2
        end
        local.get 0
        local.get 3
        call $fn_19
      end
      i32.const 0
    end
    local.get 1
    local.get 2
    i64.store)
  ;; Function 524
  (func $fn_524 (type 24) (param i32 i32 i64 i32) (result i32)
    (local i32 i32 i32 i64)
    local.get 1
    i32.load offset=24
    local.tee 5
    i64.load
    local.tee 7
    i64.const 4294967295
    i64.gt_u
    local.get 1
    i32.load offset=40
    local.tee 6
    i32.const 1
    i32.add
    local.tee 4
    local.get 7
    i32.wrap_i64
    i32.le_u
    i32.or
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.load offset=20
      i32.load8_u offset=51
      i32.const 8
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_19
        local.get 0
        local.get 3
        i32.const 50
        call $fn_417
        return
      end
      local.get 5
      local.get 4
      i64.extend_i32_u
      i64.store
    end
    block  ;; label = @1
      local.get 4
      local.get 1
      i32.load offset=32
      i32.le_u
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 4
      call $fn_281
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      call $fn_19
      i32.const -1
      return
    end
    local.get 1
    i32.load offset=36
    local.get 6
    i32.const 3
    i32.shl
    i32.add
    local.get 2
    i64.store
    local.get 1
    local.get 4
    i32.store offset=40
    i32.const 1)
  ;; Function 525
  (func $fn_525 (type 91) (param i32 i32 i64 i64 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 3
    i64.store offset=8
    block  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.const 1
        i32.add
        i32.store
        local.get 0
        local.get 1
        i64.extend_i32_u
        i64.const -4294967296
        i64.or
        local.get 2
        i32.const 1
        local.get 5
        i32.const 8
        i32.add
        call $fn_61
        local.set 2
        local.get 0
        local.get 5
        i64.load offset=8
        call $fn_19
        i32.const -1
        local.set 1
        local.get 2
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        call $fn_19
        i32.const 1
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      call $fn_19
      local.get 4
      i32.const 16384
      i32.and
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 1
        local.get 4
        i32.const 32768
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=16
        i32.load offset=148
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 4
        i32.load8_u offset=36
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 3457
      i32.const 0
      call $fn_22
      i32.const -1
      local.set 1
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 526
  ;; Direct call path from QTS_Eval
  ;; Initial table slot: 215
  (func $via_QTS_Eval_526 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 1
        i32.const 51
        call $via_QTS_Eval_44
        if  ;; label = @3
          local.get 0
          local.get 1
          i64.const 12884901888
          call $via_QTS_Eval_275
          local.tee 4
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 2 (;@1;)
          local.get 0
          local.get 6
          local.get 4
          call $fn_246
          local.set 5
          local.get 0
          local.get 4
          call $fn_19
          local.get 5
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 0
          local.get 1
          local.get 3
          local.get 6
          call $via_QTS_Eval_324
          loop  ;; label = @4
            local.get 7
            i32.const 2
            i32.eq
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 6
              local.get 7
              i32.const 3
              i32.shl
              i32.add
              i64.load
              call $fn_19
              local.get 7
              i32.const 1
              i32.add
              local.set 7
              br 1 (;@4;)
            end
          end
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          local.get 5
          call $fn_19
        end
        i64.const 25769803776
        local.set 4
        br 1 (;@1;)
      end
      local.get 5
      local.set 4
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 527
  (func $fn_527 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    block  ;; label = @1
      local.get 1
      i32.load offset=100
      local.tee 2
      i32.const 65280
      i32.and
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.const 256
      i32.or
      i32.store offset=100
      loop  ;; label = @2
        local.get 1
        i32.load offset=32
        local.get 3
        i32.le_s
        if  ;; label = @3
          i32.const 0
          return
        end
        local.get 1
        i32.load offset=28
        local.get 3
        i32.const 4
        i32.shl
        i32.add
        local.tee 7
        i64.load offset=8
        local.set 8
        local.get 7
        i32.load
        local.set 4
        i32.const -1
        local.set 6
        local.get 0
        local.get 1
        i32.load offset=16
        call $fn_550
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 0
          local.get 4
          call $fn_550
          local.tee 4
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 5
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          local.get 4
          local.get 8
          call $fn_728
          local.set 5
          local.get 0
          local.get 2
          call $fn_81
          local.get 4
          local.set 2
        end
        local.get 0
        local.get 2
        call $fn_81
        local.get 5
        i32.eqz
        br_if 1 (;@1;)
        local.get 7
        local.get 5
        i32.store offset=4
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 0
        local.get 5
        call $fn_527
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
      end
    end
    local.get 6)
  ;; Function 528
  (func $fn_528 (type 6) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 0
    i32.load offset=16
    local.get 3
    i32.const 16
    i32.add
    local.get 1
    call $fn_133
    i32.store
    local.get 0
    local.get 2
    local.get 3
    call $fn_149
    local.get 3
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 529
  (func $fn_529 (type 22) (param i32 i32 i32) (result i64)
    (local i32)
    local.get 0
    i32.load offset=16
    local.tee 3
    local.get 1
    local.get 2
    call $fn_326
    local.tee 1
    i32.eqz
    if  ;; label = @1
      local.get 0
      call $fn_201
      i64.const 25769803776
      return
    end
    local.get 3
    i32.load offset=56
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    i64.load32_u
    i64.const -34359738368
    i64.or)
  ;; Function 530
  (func $fn_530 (type 11) (param i32 i64) (result i32)
    (local i32 i32)
    i32.const 144
    local.set 2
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
                        br_table 9 (;@1;) 7 (;@3;) 2 (;@8;) 2 (;@8;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 3 (;@7;) 0 (;@10;) 1 (;@9;) 6 (;@4;) 4 (;@6;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 9 (;@1;) 0 (;@10;) 8 (;@2;)
                      end
                      i32.const 74
                      return
                    end
                    i32.const 75
                    return
                  end
                  i32.const 76
                  return
                end
                local.get 1
                i32.wrap_i64
                i32.load16_s offset=4
                i32.const 0
                i32.ge_s
                br_if 1 (;@5;)
              end
              i32.const 73
              return
            end
            local.get 0
            local.get 1
            call $fn_48
            i32.eqz
            br_if 0 (;@4;)
            i32.const 27
            return
          end
          i32.const 77
          return
        end
        i32.const 78
        return
      end
      i32.const 80
      local.set 2
    end
    local.get 2)
  ;; Function 531
  (func $fn_531 (type 7) (param i32 i64) (result i64)
    local.get 0
    local.get 1
    i32.const 1
    call $fn_546)
  ;; Function 532
  (func $fn_532 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.wrap_i64
    local.tee 6
    local.get 2
    i32.store offset=32
    local.get 6
    i64.const 0
    i64.store offset=36 align=4
    block  ;; label = @1
      local.get 2
      i32.load offset=64
      local.tee 8
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        local.get 8
        i32.const 2
        i32.shl
        call $fn_63
        local.tee 15
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        local.get 15
        i32.store offset=36
        block  ;; label = @3
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=64
          local.tee 5
          i32.const 0
          local.get 5
          i32.const 0
          i32.gt_s
          select
          local.set 9
          loop  ;; label = @4
            local.get 9
            local.get 12
            i32.eq
            br_if 1 (;@3;)
            block  ;; label = @5
              local.get 2
              i32.load offset=36
              local.get 12
              i32.const 3
              i32.shl
              i32.add
              local.tee 6
              i32.load16_u
              local.tee 5
              i32.const 7
              i32.and
              i32.const 4
              i32.ne
              br_if 0 (;@5;)
              local.get 5
              i32.const 4
              i32.shl
              i32.const 128
              i32.and
              local.tee 8
              i32.const 64
              i32.or
              local.get 8
              local.get 5
              i32.const 3840
              i32.and
              i32.const 2560
              i32.eq
              select
              local.set 8
              local.get 0
              i32.load offset=208
              local.tee 7
              i32.load offset=20
              local.tee 5
              i32.const 48
              i32.add
              local.set 11
              local.get 5
              local.get 6
              i32.load offset=4
              local.tee 6
              local.get 5
              i32.load offset=24
              i32.and
              i32.const -1
              i32.xor
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.set 5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        loop  ;; label = @11
                          local.get 5
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 11
                          local.get 5
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 10
                          i32.const 8
                          i32.sub
                          local.set 5
                          local.get 6
                          local.get 10
                          i32.const 4
                          i32.sub
                          i32.load
                          i32.ne
                          if  ;; label = @12
                            local.get 5
                            i32.load
                            i32.const 67108863
                            i32.and
                            local.set 5
                            br 1 (;@11;)
                          end
                        end
                        local.get 8
                        i32.const 128
                        i32.ge_u
                        if  ;; label = @11
                          local.get 5
                          i32.eqz
                          br_if 4 (;@7;)
                          local.get 5
                          i32.load8_u offset=3
                          i32.const 4
                          i32.and
                          br_if 4 (;@7;)
                          br 5 (;@6;)
                        end
                        local.get 5
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 8
                        i32.eqz
                        br_if 3 (;@7;)
                        local.get 5
                        i32.load
                        local.tee 5
                        i32.const 67108864
                        i32.and
                        br_if 3 (;@7;)
                        local.get 5
                        i32.const -1073741824
                        i32.and
                        i32.const 1073741824
                        i32.eq
                        br_if 2 (;@8;)
                        local.get 5
                        i32.const 402653184
                        i32.and
                        i32.const 402653184
                        i32.eq
                        br_if 3 (;@7;)
                        br 2 (;@8;)
                      end
                      local.get 8
                      i32.const 128
                      i32.ge_u
                      br_if 2 (;@7;)
                    end
                    local.get 7
                    i32.load8_u offset=5
                    i32.const 1
                    i32.and
                    br_if 1 (;@7;)
                  end
                  local.get 0
                  local.get 6
                  i32.const 23633
                  call $fn_148
                  br 5 (;@2;)
                end
                local.get 0
                i32.load offset=216
                i32.load offset=20
                local.tee 5
                i32.const 48
                i32.add
                local.set 8
                local.get 5
                local.get 5
                i32.load offset=24
                local.get 6
                i32.and
                i32.const -1
                i32.xor
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.set 5
                loop  ;; label = @7
                  local.get 5
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 8
                  local.get 5
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 7
                  i32.const 8
                  i32.sub
                  local.set 5
                  local.get 6
                  local.get 7
                  i32.const 4
                  i32.sub
                  i32.load
                  i32.ne
                  if  ;; label = @8
                    local.get 5
                    i32.load
                    i32.const 67108863
                    i32.and
                    local.set 5
                    br 1 (;@7;)
                  end
                end
                local.get 5
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 0
              local.get 6
              call $fn_749
              br 3 (;@2;)
            end
            local.get 12
            i32.const 1
            i32.add
            local.set 12
            br 0 (;@4;)
          end
          unreachable
        end
        i32.const 0
        local.set 12
        loop  ;; label = @3
          local.get 12
          local.get 2
          i32.load offset=64
          i32.ge_s
          br_if 2 (;@1;)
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
                                      local.get 2
                                      i32.load offset=36
                                      local.get 12
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      local.tee 8
                                      i32.load16_u
                                      local.tee 5
                                      i32.const 7
                                      i32.and
                                      i32.const 1
                                      i32.sub
                                      br_table 3 (;@14;) 4 (;@13;) 4 (;@13;) 0 (;@17;) 1 (;@16;) 5 (;@12;) 13 (;@4;) 2 (;@15;)
                                    end
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 5
                                        i32.const 8
                                        i32.and
                                        if  ;; label = @19
                                          i32.const 5
                                          i32.const 7
                                          local.get 5
                                          i32.const 16
                                          i32.and
                                          select
                                          local.set 11
                                          local.get 0
                                          i32.load offset=216
                                          local.tee 6
                                          i32.load offset=20
                                          local.tee 7
                                          i32.const 48
                                          i32.add
                                          local.set 10
                                          local.get 7
                                          local.get 8
                                          i32.load offset=4
                                          local.tee 9
                                          local.get 7
                                          i32.load offset=24
                                          i32.and
                                          i32.const -1
                                          i32.xor
                                          i32.const 2
                                          i32.shl
                                          i32.add
                                          i32.load
                                          local.set 7
                                          block  ;; label = @20
                                            loop  ;; label = @21
                                              local.get 7
                                              i32.eqz
                                              br_if 1 (;@20;)
                                              local.get 10
                                              local.get 7
                                              i32.const 1
                                              i32.sub
                                              i32.const 3
                                              i32.shl
                                              local.tee 13
                                              i32.add
                                              local.tee 14
                                              i32.load
                                              local.set 7
                                              local.get 9
                                              local.get 14
                                              i32.load offset=4
                                              i32.ne
                                              if  ;; label = @22
                                                local.get 7
                                                i32.const 67108863
                                                i32.and
                                                local.set 7
                                                br 1 (;@21;)
                                              end
                                            end
                                            local.get 7
                                            i32.const -1073741824
                                            i32.ge_s
                                            br_if 10 (;@10;)
                                            local.get 6
                                            i32.load offset=24
                                            local.get 13
                                            i32.add
                                            i32.load
                                            local.tee 5
                                            local.get 5
                                            i32.load
                                            i32.const 1
                                            i32.add
                                            i32.store
                                            br 15 (;@5;)
                                          end
                                          local.get 0
                                          i32.load offset=208
                                          local.tee 7
                                          i32.load offset=20
                                          local.tee 10
                                          i32.const 48
                                          i32.add
                                          local.set 13
                                          local.get 10
                                          local.get 10
                                          i32.load offset=24
                                          local.get 9
                                          i32.and
                                          i32.const -1
                                          i32.xor
                                          i32.const 2
                                          i32.shl
                                          i32.add
                                          i32.load
                                          local.set 10
                                          loop  ;; label = @20
                                            local.get 10
                                            i32.eqz
                                            br_if 2 (;@18;)
                                            local.get 9
                                            local.get 13
                                            local.get 10
                                            i32.const 1
                                            i32.sub
                                            i32.const 3
                                            i32.shl
                                            local.tee 14
                                            i32.add
                                            local.tee 10
                                            i32.load offset=4
                                            i32.ne
                                            if  ;; label = @21
                                              local.get 10
                                              i32.load
                                              i32.const 67108863
                                              i32.and
                                              local.set 10
                                              br 1 (;@20;)
                                            end
                                          end
                                          local.get 10
                                          i32.load
                                          i32.const -1073741825
                                          i32.gt_s
                                          br_if 1 (;@18;)
                                          local.get 7
                                          i32.load offset=24
                                          local.set 5
                                          local.get 0
                                          i32.const 0
                                          call $fn_199
                                          local.tee 9
                                          i32.eqz
                                          br_if 17 (;@2;)
                                          local.get 9
                                          local.get 5
                                          local.get 14
                                          i32.add
                                          local.tee 7
                                          i32.load
                                          local.tee 5
                                          i64.load offset=24
                                          i64.store offset=24
                                          local.get 5
                                          i64.const 17179869184
                                          i64.store offset=24
                                          local.get 7
                                          local.get 9
                                          i32.store
                                          br 2 (;@17;)
                                        end
                                        i32.const 7
                                        i32.const 6
                                        local.get 2
                                        i32.load8_u offset=18
                                        i32.const 16
                                        i32.and
                                        select
                                        local.set 11
                                        local.get 0
                                        i32.load offset=208
                                        local.set 6
                                        block  ;; label = @19
                                          loop  ;; label = @20
                                            local.get 6
                                            i32.load offset=20
                                            local.tee 5
                                            i32.const 48
                                            i32.add
                                            local.set 10
                                            local.get 5
                                            local.get 8
                                            i32.load offset=4
                                            local.tee 9
                                            local.get 5
                                            i32.load offset=24
                                            i32.and
                                            i32.const -1
                                            i32.xor
                                            i32.const 2
                                            i32.shl
                                            i32.add
                                            i32.load
                                            local.set 5
                                            loop  ;; label = @21
                                              local.get 5
                                              i32.eqz
                                              br_if 2 (;@19;)
                                              local.get 9
                                              local.get 10
                                              local.get 5
                                              i32.const 1
                                              i32.sub
                                              i32.const 3
                                              i32.shl
                                              local.tee 5
                                              i32.add
                                              local.tee 7
                                              i32.load offset=4
                                              i32.ne
                                              if  ;; label = @22
                                                local.get 7
                                                i32.load
                                                i32.const 67108863
                                                i32.and
                                                local.set 5
                                                br 1 (;@21;)
                                              end
                                            end
                                            local.get 6
                                            i32.load offset=24
                                            local.get 5
                                            i32.add
                                            local.set 10
                                            local.get 7
                                            i32.load
                                            i32.const 26
                                            i32.shr_u
                                            i32.const 48
                                            i32.and
                                            local.tee 5
                                            i32.const 32
                                            i32.ne
                                            if  ;; label = @21
                                              local.get 5
                                              i32.const 48
                                              i32.ne
                                              br_if 10 (;@11;)
                                              local.get 0
                                              local.get 6
                                              local.get 9
                                              local.get 10
                                              local.get 7
                                              call $fn_250
                                              i32.eqz
                                              br_if 1 (;@20;)
                                              br 19 (;@2;)
                                            end
                                          end
                                          local.get 10
                                          i32.load
                                          local.tee 5
                                          local.get 5
                                          i32.load
                                          i32.const 1
                                          i32.add
                                          i32.store
                                          br 13 (;@6;)
                                        end
                                        local.get 6
                                        i32.load8_u offset=5
                                        i32.const 1
                                        i32.and
                                        i32.eqz
                                        br_if 9 (;@9;)
                                        local.get 0
                                        i32.load offset=208
                                        local.set 7
                                        local.get 8
                                        i32.load16_u
                                        local.set 5
                                      end
                                      local.get 0
                                      local.get 7
                                      i64.load offset=32
                                      local.get 9
                                      local.get 5
                                      i32.const 3
                                      i32.shr_u
                                      i32.const 1
                                      i32.and
                                      call $fn_722
                                      local.tee 5
                                      i32.eqz
                                      br_if 15 (;@2;)
                                    end
                                    local.get 8
                                    i32.load8_u
                                    i32.const 8
                                    i32.and
                                    if  ;; label = @17
                                      local.get 5
                                      i32.const 1
                                      i32.store8 offset=6
                                      local.get 5
                                      local.get 8
                                      i32.load8_u
                                      i32.const 4
                                      i32.shr_u
                                      i32.const 1
                                      i32.and
                                      i32.store8 offset=7
                                    end
                                    local.get 0
                                    local.get 6
                                    local.get 8
                                    i32.load offset=4
                                    local.get 11
                                    i32.const 32
                                    i32.or
                                    call $fn_126
                                    local.tee 6
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 0
                                      i32.load offset=16
                                      local.get 5
                                      call $fn_141
                                      br 15 (;@2;)
                                    end
                                    local.get 6
                                    local.get 5
                                    i32.store
                                    local.get 5
                                    local.get 5
                                    i32.load
                                    i32.const 1
                                    i32.add
                                    i32.store
                                    br 11 (;@5;)
                                  end
                                  local.get 0
                                  i32.load offset=216
                                  local.tee 6
                                  i32.load offset=20
                                  local.tee 5
                                  i32.const 48
                                  i32.add
                                  local.set 9
                                  local.get 5
                                  local.get 8
                                  i32.load offset=4
                                  local.tee 7
                                  local.get 5
                                  i32.load offset=24
                                  i32.and
                                  i32.const -1
                                  i32.xor
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  i32.load
                                  local.set 5
                                  block  ;; label = @16
                                    loop  ;; label = @17
                                      local.get 5
                                      i32.eqz
                                      br_if 1 (;@16;)
                                      local.get 9
                                      local.get 5
                                      i32.const 1
                                      i32.sub
                                      i32.const 3
                                      i32.shl
                                      local.tee 11
                                      i32.add
                                      local.tee 10
                                      i32.load
                                      local.set 5
                                      local.get 7
                                      local.get 10
                                      i32.load offset=4
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 5
                                        i32.const 67108863
                                        i32.and
                                        local.set 5
                                        br 1 (;@17;)
                                      end
                                    end
                                    local.get 5
                                    i32.const -1073741824
                                    i32.ge_s
                                    br_if 8 (;@8;)
                                    local.get 6
                                    i32.load offset=24
                                    local.get 11
                                    i32.add
                                    i32.load
                                    local.tee 5
                                    local.get 5
                                    i32.load
                                    i32.const 1
                                    i32.add
                                    i32.store
                                    br 11 (;@5;)
                                  end
                                  local.get 0
                                  i32.load offset=208
                                  local.set 5
                                  block  ;; label = @16
                                    loop  ;; label = @17
                                      local.get 5
                                      i32.load offset=20
                                      local.tee 6
                                      i32.const 48
                                      i32.add
                                      local.set 7
                                      local.get 6
                                      local.get 8
                                      i32.load offset=4
                                      local.tee 9
                                      local.get 6
                                      i32.load offset=24
                                      i32.and
                                      i32.const -1
                                      i32.xor
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      i32.load
                                      local.set 6
                                      loop  ;; label = @18
                                        local.get 6
                                        i32.eqz
                                        br_if 2 (;@16;)
                                        local.get 9
                                        local.get 7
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
                                        if  ;; label = @19
                                          local.get 6
                                          i32.load
                                          i32.const 67108863
                                          i32.and
                                          local.set 6
                                          br 1 (;@18;)
                                        end
                                      end
                                      local.get 5
                                      i32.load offset=24
                                      local.get 11
                                      i32.add
                                      local.set 7
                                      local.get 6
                                      i32.load
                                      i32.const 26
                                      i32.shr_u
                                      i32.const 48
                                      i32.and
                                      local.tee 11
                                      i32.const 32
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 11
                                        i32.const 48
                                        i32.ne
                                        br_if 2 (;@16;)
                                        local.get 0
                                        local.get 5
                                        local.get 9
                                        local.get 7
                                        local.get 6
                                        call $fn_250
                                        i32.eqz
                                        br_if 1 (;@17;)
                                        br 16 (;@2;)
                                      end
                                    end
                                    local.get 7
                                    i32.load
                                    local.tee 5
                                    local.get 5
                                    i32.load
                                    i32.const 1
                                    i32.add
                                    i32.store
                                    br 11 (;@5;)
                                  end
                                  local.get 0
                                  local.get 5
                                  i64.load offset=32
                                  local.get 9
                                  call $fn_522
                                  local.set 5
                                  br 8 (;@7;)
                                end
                                local.get 0
                                local.get 4
                                local.get 8
                                i32.load16_u offset=2
                                i32.const 0
                                call $fn_426
                                local.set 5
                                br 7 (;@7;)
                              end
                              local.get 0
                              local.get 4
                              local.get 8
                              i32.load16_u offset=2
                              i32.const 1
                              call $fn_426
                              local.set 5
                              br 6 (;@7;)
                            end
                            local.get 3
                            local.get 8
                            i32.load16_u offset=2
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.load
                            local.tee 5
                            local.get 5
                            i32.load
                            i32.const 1
                            i32.add
                            i32.store
                            br 7 (;@5;)
                          end
                          local.get 0
                          local.get 5
                          i32.const 3
                          i32.shr_u
                          i32.const 1
                          i32.and
                          call $fn_199
                          local.set 5
                          br 4 (;@7;)
                        end
                        local.get 0
                        local.get 6
                        i64.load offset=32
                        local.get 9
                        call $fn_522
                        local.tee 5
                        br_if 4 (;@6;)
                        br 8 (;@2;)
                      end
                      i32.const 20206
                      i32.const 18527
                      i32.const 16757
                      i32.const 10224
                      call $host_b
                      unreachable
                    end
                    local.get 0
                    local.get 6
                    i64.load offset=32
                    local.get 9
                    call $fn_522
                    local.set 5
                    br 1 (;@7;)
                  end
                  i32.const 20206
                  i32.const 18527
                  i32.const 16853
                  i32.const 10202
                  call $host_b
                  unreachable
                end
                local.get 5
                i32.eqz
                br_if 4 (;@2;)
                br 1 (;@5;)
              end
              local.get 8
              i32.load16_u
              i32.const 3840
              i32.and
              i32.const 2560
              i32.ne
              br_if 0 (;@5;)
              local.get 7
              i32.load
              local.tee 6
              i32.const 67108864
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 6
                i32.const 26
                i32.shr_u
                local.tee 8
                i32.const 48
                i32.and
                local.tee 9
                i32.const 32
                i32.ne
                if  ;; label = @7
                  local.get 9
                  i32.const 16
                  i32.eq
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=16
                    local.get 10
                    local.get 8
                    call $fn_432
                    local.get 7
                    local.get 7
                    i32.load
                    i32.const 67108863
                    i32.and
                    local.get 11
                    i32.const 26
                    i32.shl
                    i32.or
                    i32.const -2147483648
                    i32.or
                    i32.store
                    local.get 10
                    local.get 5
                    i32.store
                    local.get 5
                    local.get 5
                    i32.load
                    i32.const 1
                    i32.add
                    i32.store
                    br 2 (;@6;)
                  end
                  i32.const 20206
                  i32.const 18527
                  i32.const 16809
                  i32.const 10224
                  call $host_b
                  unreachable
                end
                local.get 7
                local.get 6
                i32.const 67108863
                i32.and
                local.get 8
                i32.const 40
                i32.and
                local.get 11
                i32.or
                i32.const 26
                i32.shl
                i32.or
                i32.store
              end
              local.get 5
              i32.const 0
              i32.store8 offset=7
            end
            local.get 15
            local.get 12
            i32.const 2
            i32.shl
            i32.add
            local.get 5
            i32.store
          end
          local.get 12
          i32.const 1
          i32.add
          local.set 12
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 0
      local.get 1
      call $fn_19
      i64.const 25769803776
      local.set 1
    end
    local.get 1)
  ;; Function 533
  (func $fn_533 (type 92) (param i32 i64 i64)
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
      call $fn_255
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=32
      i32.load8_u offset=17
      i32.const 8
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=40
      local.tee 4
      if  ;; label = @2
        local.get 0
        local.get 4
        i64.extend_i32_u
        i64.const -4294967296
        i64.or
        call $fn_19
      end
      i32.const 0
      local.set 0
      local.get 2
      i64.const -4294967296
      i64.ge_u
      if  ;; label = @2
        local.get 2
        i32.wrap_i64
        local.tee 0
        local.get 0
        i32.load
        i32.const 1
        i32.add
        i32.store
      end
      local.get 3
      local.get 0
      i32.store offset=40
    end)
  ;; Function 534
  (func $fn_534 (type 9) (param i32)
    local.get 0
    i32.const 12067
    i32.const 0
    call $fn_22)
  ;; Function 535
  (func $fn_535 (type 14) (param i32 i32 i64) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 2
      i64.const -4294967297
      i64.le_u
      if  ;; label = @2
        local.get 0
        i32.const 6848
        i32.const 0
        call $fn_22
        br 1 (;@1;)
      end
      local.get 0
      local.get 5
      i32.const 8
      i32.add
      local.get 2
      call $fn_56
      br_if 0 (;@1;)
      local.get 5
      i64.load offset=8
      local.tee 9
      i64.const 65535
      i64.ge_s
      if  ;; label = @2
        local.get 5
        i32.const 65534
        i32.store
        local.get 0
        i32.const 22816
        local.get 5
        call $fn_50
        br 1 (;@1;)
      end
      local.get 0
      i32.const 1
      local.get 9
      i32.wrap_i64
      local.tee 4
      local.get 4
      i32.const 1
      i32.le_u
      select
      i32.const 3
      i32.shl
      call $fn_63
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.wrap_i64
          local.tee 7
          i32.load16_u offset=6
          local.tee 8
          i32.const 9
          i32.gt_u
          i32.const 1
          local.get 8
          i32.shl
          i32.const 772
          i32.and
          i32.eqz
          i32.or
          br_if 0 (;@3;)
          local.get 7
          i32.load8_u offset=5
          i32.const 8
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=40
          local.get 4
          i32.ne
          br_if 0 (;@3;)
          local.get 8
          i32.const 9
          i32.eq
          if  ;; label = @4
            loop  ;; label = @5
              local.get 3
              local.get 4
              i32.eq
              br_if 3 (;@2;)
              local.get 7
              i32.load offset=36
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.load offset=16
              i64.load
              local.tee 2
              i64.const -38654705664
              i64.ge_u
              if  ;; label = @6
                local.get 2
                i32.wrap_i64
                local.tee 0
                local.get 0
                i32.load
                i32.const 1
                i32.add
                i32.store
              end
              local.get 6
              local.get 3
              i32.const 3
              i32.shl
              i32.add
              local.get 2
              i64.store
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              br 0 (;@5;)
            end
            unreachable
          end
          loop  ;; label = @4
            local.get 3
            local.get 4
            i32.eq
            br_if 2 (;@2;)
            local.get 3
            i32.const 3
            i32.shl
            local.tee 8
            local.get 7
            i32.load offset=36
            i32.add
            i64.load
            local.tee 2
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
              local.get 2
              i32.wrap_i64
              local.tee 0
              local.get 0
              i32.load
              i32.const 1
              i32.add
              i32.store
            end
            local.get 6
            local.get 8
            i32.add
            local.get 2
            i64.store
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            br 0 (;@4;)
          end
          unreachable
        end
        loop  ;; label = @3
          local.get 3
          local.get 4
          i32.eq
          br_if 1 (;@2;)
          local.get 0
          local.get 2
          local.get 3
          call $fn_163
          local.tee 9
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          if  ;; label = @4
            local.get 0
            local.get 6
            local.get 3
            call $fn_423
            i32.const 0
            local.set 3
            br 3 (;@1;)
          else
            local.get 6
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            local.get 9
            i64.store
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            br 1 (;@3;)
          end
          unreachable
        end
        unreachable
      end
      local.get 1
      local.get 4
      i32.store
      local.get 6
      local.set 3
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 536
  (func $fn_536 (type 23) (param i32 i64 i64 i32 i32 i32) (result i64)
    (local i32 i32 i64)
    block (result i64)  ;; label = @1
      i64.const 25769803776
      local.get 0
      call $fn_127
      br_if 0 (;@1;)
      drop
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i64.const -4294967296
          i64.ge_u
          if  ;; label = @4
            local.get 1
            i32.wrap_i64
            local.tee 7
            i32.load8_u offset=5
            i32.const 16
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_278
              i64.const 25769803776
              return
            end
            local.get 5
            i32.const 1
            i32.or
            local.set 6
            local.get 7
            i32.load16_u offset=6
            local.tee 5
            i32.const 13
            i32.eq
            br_if 2 (;@2;)
            local.get 0
            i32.load offset=16
            i32.load offset=68
            local.get 5
            i32.const 24
            i32.mul
            i32.add
            i32.load offset=16
            local.tee 5
            br_if 1 (;@3;)
          end
          local.get 0
          i32.const 10953
          i32.const 0
          call $fn_22
          i64.const 25769803776
          return
        end
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 6
        local.get 5
        call_indirect (type 23)
        return
      end
      local.get 7
      i32.load offset=32
      i32.load8_u offset=17
      i32.const 4
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 1
        i64.const 12884901888
        local.get 2
        local.get 3
        local.get 4
        local.get 6
        call $fn_221
        return
      end
      i64.const 25769803776
      local.get 0
      local.get 2
      i32.const 1
      call $fn_86
      local.tee 8
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      drop
      local.get 0
      local.get 1
      local.get 8
      local.get 2
      local.get 3
      local.get 4
      local.get 6
      call $fn_221
      local.tee 1
      i64.const -4294967297
      i64.le_u
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.ne
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 8
        call $fn_19
        local.get 1
        return
      end
      local.get 0
      local.get 1
      call $fn_19
      local.get 8
    end)
  ;; Function 537
  (func $fn_537 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i64)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 1
        i32.wrap_i64
        local.tee 5
        i32.load16_u offset=17 align=1
        i32.const 3
        i32.shr_u
        i32.const 6
        i32.and
        i32.load16_u offset=29264
        call $fn_136
        local.tee 6
        i64.const 25769803776
        i64.eq
        if  ;; label = @3
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          local.get 6
          local.get 5
          local.get 2
          local.get 3
          local.get 4
          call $fn_532
          local.tee 1
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 5
          i32.load offset=28
          local.tee 2
          i32.const 47
          local.get 2
          select
          local.get 5
          i32.load16_u offset=44
          call $fn_420
          local.get 5
          i32.load16_u offset=17 align=1
          local.tee 2
          i32.const 16
          i32.and
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=56
            i32.const 472
            i32.const 384
            local.get 2
            i32.const 48
            i32.and
            i32.const 48
            i32.eq
            select
            i32.add
            i64.load
            call $fn_144
            local.tee 6
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 0
            local.get 1
            i32.const 63
            local.get 6
            i32.const 2
            call $fn_30
            drop
            local.get 1
            return
          end
          local.get 2
          i32.const 1
          i32.and
          i32.eqz
          br_if 2 (;@1;)
          local.get 1
          i64.const -4294967296
          i64.ge_u
          if  ;; label = @4
            local.get 1
            i32.wrap_i64
            local.tee 2
            local.get 2
            i32.load16_u offset=4
            i32.const 4096
            i32.or
            i32.store16 offset=4
          end
          local.get 0
          local.get 1
          i32.const 63
          i32.const 0
          i32.const 0
          i32.const 2
          call $fn_419
          drop
          local.get 1
          return
        end
      end
      local.get 0
      local.get 1
      call $fn_19
      i64.const 25769803776
      local.set 1
    end
    local.get 1)
  ;; Function 538
  (func $fn_538 (type 7) (param i32 i64) (result i64)
    (local i32 i64)
    i64.const 8589934592
    local.set 3
    i32.const 17
    local.get 1
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    local.tee 2
    i32.const 9
    i32.add
    local.get 2
    i32.const 8
    i32.sub
    i32.const -17
    i32.lt_u
    select
    local.tee 2
    i32.const 17
    i32.gt_u
    i32.const 198159
    local.get 2
    i32.shr_u
    i32.const 1
    i32.and
    i32.eqz
    i32.or
    if (result i64)  ;; label = @1
      i64.const 8589934592
    else
      local.get 0
      i32.load offset=56
      local.get 2
      i32.const 2
      i32.shl
      i32.load offset=39088
      i32.add
      i64.load
    end)
  ;; Function 539
  (func $fn_539 (type 3) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store offset=8
    local.get 2
    i64.const 4294967296
    i64.store align=4
    local.get 0
    local.get 2
    local.get 1
    i32.const 1
    call $fn_342
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 540
  (func $fn_540 (type 26) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    local.get 2
    i32.const 0
    local.get 3
    i32.sub
    local.tee 10
    i32.mul
    local.set 7
    block  ;; label = @1
      local.get 1
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.const 39406
      i32.add
      i32.load8_u
      local.set 9
      local.get 3
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 0
        i32.const 4
        i32.add
        local.set 5
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 3
          i32.eqz
          br_if 2 (;@1;)
          local.get 4
          local.get 3
          local.get 9
          local.get 3
          local.get 9
          i32.lt_s
          select
          local.tee 2
          i32.ne
          if  ;; label = @4
            local.get 1
            local.get 2
            call $fn_429
            i32.wrap_i64
            local.set 8
            local.get 2
            local.set 4
          end
          local.get 5
          local.get 5
          local.get 0
          i32.load
          local.get 8
          i32.const 0
          call $fn_408
          local.tee 13
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load
            local.tee 6
            i32.const 1
            i32.add
            i32.store
            local.get 5
            local.get 6
            i32.const 2
            i32.shl
            i32.add
            local.get 13
            i32.store
          end
          local.get 3
          local.get 2
          i32.sub
          local.set 3
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 9
      local.get 3
      i32.const -1
      i32.xor
      i32.add
      local.get 9
      i32.div_s
      i32.const 5
      i32.shl
      local.tee 3
      local.get 7
      i32.add
      local.set 15
      block (result i32)  ;; label = @2
        local.get 4
        i32.eqz
        if  ;; label = @3
          local.get 5
          local.get 0
          call $fn_817
          i32.sub
          br 1 (;@2;)
        end
        local.get 5
        local.get 15
        i32.sub
        i32.const 2
        i32.add
      end
      local.set 2
      i32.const 0
      local.set 5
      local.get 0
      i32.const 0
      local.get 3
      local.get 2
      i32.const 0
      local.get 2
      i32.const 0
      i32.gt_s
      select
      local.tee 16
      i32.add
      i32.sub
      i32.const 2
      call $fn_344
      local.get 0
      i32.const 4
      i32.add
      local.set 2
      local.get 1
      i32.const 5
      i32.ne
      local.set 17
      i32.const 0
      local.set 7
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 10
        if  ;; label = @3
          local.get 5
          local.get 10
          local.get 9
          local.get 9
          local.get 10
          i32.gt_s
          select
          local.tee 3
          i32.ne
          if  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 17
              local.get 3
              i32.const 13
              i32.gt_u
              i32.or
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.const 2
                i32.shl
                local.tee 5
                i32.const 39900
                i32.add
                i32.load
                local.tee 7
                local.get 7
                i32.clz
                local.tee 7
                i32.shl
                local.set 8
                local.get 5
                i32.const 39980
                i32.add
                i32.load
                br 1 (;@5;)
              end
              local.get 1
              local.get 3
              call $fn_429
              i32.wrap_i64
              local.tee 5
              local.get 5
              i32.clz
              local.tee 7
              i32.shl
              local.tee 8
              i32.const -1
              i32.xor
              i64.extend_i32_u
              i64.const 32
              i64.shl
              i64.const 4294967295
              i64.or
              local.get 8
              i64.extend_i32_u
              i64.div_u
              i32.wrap_i64
            end
            local.set 13
            local.get 3
            local.set 5
          end
          local.get 0
          i32.load
          local.set 11
          i32.const 0
          local.set 6
          local.get 7
          if  ;; label = @4
            local.get 2
            local.get 2
            local.get 11
            local.get 7
            call $fn_816
            local.set 6
          end
          local.get 8
          i64.extend_i32_u
          local.set 18
          local.get 13
          i64.extend_i32_u
          local.set 19
          loop  ;; label = @4
            local.get 11
            i32.const 1
            i32.sub
            local.tee 11
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 2
              local.get 11
              i32.const 2
              i32.shl
              local.tee 12
              i32.add
              local.get 6
              local.get 6
              local.get 2
              local.get 12
              i32.add
              i32.load
              local.tee 12
              i32.const 31
              i32.shr_s
              local.tee 14
              i32.sub
              i64.extend_i32_u
              local.get 19
              i64.mul
              local.get 8
              local.get 14
              i32.and
              local.get 12
              i32.add
              i64.extend_i32_u
              i64.add
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              i32.add
              local.tee 14
              local.get 14
              i64.extend_i32_u
              i64.const -1
              i64.xor
              local.get 18
              i64.mul
              local.get 12
              i64.extend_i32_u
              local.get 6
              i64.extend_i32_u
              i64.const 32
              i64.shl
              i64.or
              i64.add
              local.tee 20
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              local.tee 6
              i32.add
              i32.const 1
              i32.add
              i32.store
              local.get 20
              i32.wrap_i64
              local.get 6
              local.get 8
              i32.and
              i32.add
              local.set 6
              br 1 (;@4;)
            end
          end
          local.get 6
          local.get 7
          i32.shr_u
          local.set 6
          local.get 0
          call $fn_359
          local.get 4
          local.get 6
          i32.or
          local.set 4
          local.get 10
          local.get 3
          i32.sub
          local.set 10
          br 1 (;@2;)
        end
      end
      local.get 2
      local.get 2
      i32.load
      local.get 4
      i32.const 0
      i32.ne
      i32.or
      i32.store
      local.get 15
      local.get 16
      i32.add
      local.set 7
    end
    local.get 7)
  ;; Function 541
  (func $fn_541 (type 93) (param i32 i64 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    i64.store offset=4 align=4
    local.get 0
    i32.const 1
    i32.const 2
    local.get 1
    i64.const 4294967296
    i64.lt_u
    select
    i32.store
    local.get 0
    local.get 0
    local.get 3
    local.get 4
    local.get 5
    i32.const 1
    local.get 2
    call $fn_540
    local.get 2
    i32.sub
    local.get 6
    call $fn_344)
  ;; Function 542
  (func $fn_542 (type 20) (param i32 i64 i32) (result i32)
    (local i32 i32 i32 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.const 10
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_494
        local.set 2
        br 1 (;@1;)
      end
      local.get 2
      local.get 2
      i32.const 1
      i32.sub
      i32.and
      i32.eqz
      if  ;; label = @2
        i32.const 31
        local.get 2
        i32.clz
        i32.sub
        local.set 3
        local.get 1
        i64.eqz
        if  ;; label = @3
          i32.const 1
          local.set 2
          local.get 0
          i64.const 0
          local.get 3
          i32.const 1
          call $fn_575
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        local.get 3
        local.get 3
        local.get 1
        i64.clz
        i32.wrap_i64
        i32.sub
        i32.const 63
        i32.add
        i32.extend8_s
        local.get 3
        i32.div_s
        i32.extend8_s
        local.tee 2
        call $fn_575
        br 1 (;@1;)
      end
      local.get 2
      i64.extend_i32_u
      local.set 6
      local.get 5
      i32.const 41
      i32.add
      local.tee 2
      local.set 3
      loop  ;; label = @2
        local.get 3
        i32.const 1
        i32.sub
        local.tee 3
        i32.const 48
        i32.const 87
        local.get 1
        local.get 1
        local.get 6
        i64.div_u
        local.tee 7
        local.get 6
        i64.mul
        i64.sub
        i32.wrap_i64
        local.tee 4
        i32.const 10
        i32.lt_s
        select
        local.get 4
        i32.add
        i32.store8
        local.get 1
        local.get 6
        i64.ge_u
        local.get 7
        local.set 1
        br_if 0 (;@2;)
      end
      local.get 2
      local.get 3
      i32.sub
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      local.get 2
      memory.copy
    end
    local.get 5
    i32.const 48
    i32.add
    global.set 0
    local.get 2)
  ;; Function 543
  (func $fn_543 (type 3) (param i32 i32) (result i32)
    local.get 1
    local.get 1
    i32.const 1
    i32.sub
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.clz
      local.tee 1
      i32.const 30
      i32.sub
      local.get 0
      i32.const 31
      i32.shr_s
      i32.and
      local.get 0
      i32.add
      i32.const 31
      local.get 1
      i32.sub
      i32.div_s
      return
    end
    local.get 1
    i32.const 2
    i32.shl
    i32.const 39752
    i32.add
    i64.load32_s
    local.get 0
    i64.extend_i32_s
    i64.mul
    i64.const 24
    i64.shr_u
    i32.wrap_i64)
  ;; Function 544
  (func $fn_544 (type 29) (param f64 f64) (result f64)
    (local i64 i64 i64 i64 i32 i32)
    block  ;; label = @1
      local.get 1
      i64.reinterpret_f64
      local.tee 4
      i64.const 1
      i64.shl
      local.tee 3
      i64.eqz
      local.get 1
      i64.reinterpret_f64
      i64.const 9223372036854775807
      i64.and
      i64.const 9218868437227405312
      i64.gt_u
      i32.or
      i32.eqz
      if  ;; label = @2
        local.get 0
        i64.reinterpret_f64
        local.tee 5
        i64.const 52
        i64.shr_u
        i32.wrap_i64
        i32.const 2047
        i32.and
        local.tee 6
        i32.const 2047
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 1
      f64.mul
      local.tee 0
      local.get 0
      f64.div
      return
    end
    local.get 3
    local.get 5
    i64.const 1
    i64.shl
    local.tee 2
    i64.ge_u
    if  ;; label = @1
      local.get 0
      f64.const 0x0p+0 (;=0;)
      f64.mul
      local.get 0
      local.get 2
      local.get 3
      i64.eq
      select
      return
    end
    local.get 4
    i64.const 52
    i64.shr_u
    i32.wrap_i64
    i32.const 2047
    i32.and
    local.set 7
    block (result i64)  ;; label = @1
      local.get 6
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 6
        local.get 5
        i64.const 12
        i64.shl
        local.tee 2
        i64.const 0
        i64.ge_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 6
            i32.const 1
            i32.sub
            local.set 6
            local.get 2
            i64.const 1
            i64.shl
            local.tee 2
            i64.const 0
            i64.ge_s
            br_if 0 (;@4;)
          end
        end
        local.get 5
        i32.const 1
        local.get 6
        i32.sub
        i64.extend_i32_u
        i64.shl
        br 1 (;@1;)
      end
      local.get 5
      i64.const 4503599627370495
      i64.and
      i64.const 4503599627370496
      i64.or
    end
    local.set 2
    block (result i64)  ;; label = @1
      local.get 7
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 7
        local.get 4
        i64.const 12
        i64.shl
        local.tee 3
        i64.const 0
        i64.ge_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 7
            i32.const 1
            i32.sub
            local.set 7
            local.get 3
            i64.const 1
            i64.shl
            local.tee 3
            i64.const 0
            i64.ge_s
            br_if 0 (;@4;)
          end
        end
        local.get 4
        i32.const 1
        local.get 7
        i32.sub
        i64.extend_i32_u
        i64.shl
        br 1 (;@1;)
      end
      local.get 4
      i64.const 4503599627370495
      i64.and
      i64.const 4503599627370496
      i64.or
    end
    local.set 4
    local.get 6
    local.get 7
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.get 4
          i64.sub
          local.tee 3
          i64.const 0
          i64.lt_s
          br_if 0 (;@3;)
          local.get 3
          local.tee 2
          i64.const 0
          i64.ne
          br_if 0 (;@3;)
          local.get 0
          f64.const 0x0p+0 (;=0;)
          f64.mul
          return
        end
        local.get 2
        i64.const 1
        i64.shl
        local.set 2
        local.get 6
        i32.const 1
        i32.sub
        local.tee 6
        local.get 7
        i32.gt_s
        br_if 0 (;@2;)
      end
      local.get 7
      local.set 6
    end
    block  ;; label = @1
      local.get 2
      local.get 4
      i64.sub
      local.tee 3
      i64.const 0
      i64.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.tee 2
      i64.const 0
      i64.ne
      br_if 0 (;@1;)
      local.get 0
      f64.const 0x0p+0 (;=0;)
      f64.mul
      return
    end
    local.get 2
    i64.const 4503599627370495
    i64.le_u
    if  ;; label = @1
      loop  ;; label = @2
        local.get 6
        i32.const 1
        i32.sub
        local.set 6
        local.get 2
        local.tee 3
        i64.const 1
        i64.shl
        local.set 2
        local.get 3
        i64.const 2251799813685248
        i64.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i64.const -9223372036854775808
    i64.and
    local.get 2
    i64.const 4503599627370496
    i64.sub
    local.get 6
    i64.extend_i32_u
    i64.const 52
    i64.shl
    i64.or
    local.get 2
    i32.const 1
    local.get 6
    i32.sub
    i64.extend_i32_u
    i64.shr_u
    local.get 6
    i32.const 0
    i32.gt_s
    select
    i64.or
    f64.reinterpret_i64)
  ;; Function 545
  (func $fn_545 (type 29) (param f64 f64) (result f64)
    (local f64 f64 f64 f64 f64 f64 f64 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64)
    f64.const 0x1p+0 (;=1;)
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i64.reinterpret_f64
          local.tee 17
          i64.const 32
          i64.shr_u
          local.tee 19
          i32.wrap_i64
          local.tee 16
          i32.const 2147483647
          i32.and
          local.tee 9
          local.get 17
          i32.wrap_i64
          local.tee 12
          i32.or
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i64.reinterpret_f64
          local.tee 18
          i32.wrap_i64
          local.tee 15
          i32.eqz
          local.get 18
          i64.const 32
          i64.shr_u
          local.tee 20
          i64.const 1072693248
          i64.eq
          i32.and
          br_if 0 (;@3;)
          local.get 20
          i32.wrap_i64
          local.tee 11
          i32.const 2147483647
          i32.and
          local.tee 10
          i32.const 2146435072
          i32.gt_u
          local.get 10
          i32.const 2146435072
          i32.eq
          local.get 15
          i32.const 0
          i32.ne
          i32.and
          i32.or
          local.get 9
          i32.const 2146435072
          i32.gt_u
          i32.or
          i32.eqz
          local.get 12
          i32.eqz
          local.get 9
          i32.const 2146435072
          i32.ne
          i32.or
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 1
            f64.add
            return
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block (result i32)  ;; label = @9
                      i32.const 0
                      local.get 18
                      i64.const 0
                      i64.ge_s
                      br_if 0 (;@9;)
                      drop
                      i32.const 2
                      local.get 9
                      i32.const 1128267775
                      i32.gt_u
                      br_if 0 (;@9;)
                      drop
                      i32.const 0
                      local.get 9
                      i32.const 1072693248
                      i32.lt_u
                      br_if 0 (;@9;)
                      drop
                      local.get 9
                      i32.const 20
                      i32.shr_u
                      local.set 13
                      local.get 9
                      i32.const 1094713344
                      i32.lt_u
                      br_if 1 (;@8;)
                      i32.const 0
                      local.get 12
                      i32.const 1075
                      local.get 13
                      i32.sub
                      local.tee 14
                      i32.shr_u
                      local.tee 13
                      local.get 14
                      i32.shl
                      local.get 12
                      i32.ne
                      br_if 0 (;@9;)
                      drop
                      i32.const 2
                      local.get 13
                      i32.const 1
                      i32.and
                      i32.sub
                    end
                    local.set 14
                    local.get 12
                    br_if 2 (;@6;)
                    local.get 9
                    i32.const 2146435072
                    i32.ne
                    br_if 1 (;@7;)
                    local.get 10
                    i32.const 1072693248
                    i32.sub
                    local.get 15
                    i32.or
                    i32.eqz
                    br_if 5 (;@3;)
                    local.get 10
                    i32.const 1072693248
                    i32.lt_u
                    br_if 3 (;@5;)
                    local.get 1
                    f64.const 0x0p+0 (;=0;)
                    local.get 17
                    i64.const 0
                    i64.ge_s
                    select
                    return
                  end
                  local.get 12
                  br_if 1 (;@6;)
                  local.get 9
                  i32.const 1043
                  local.get 13
                  i32.sub
                  local.tee 12
                  i32.shr_u
                  local.tee 13
                  local.get 12
                  i32.shl
                  local.get 9
                  i32.ne
                  br_if 0 (;@7;)
                  i32.const 2
                  local.get 13
                  i32.const 1
                  i32.and
                  i32.sub
                  local.set 14
                end
                local.get 9
                i32.const 1072693248
                i32.eq
                if  ;; label = @7
                  local.get 17
                  i64.const 0
                  i64.ge_s
                  if  ;; label = @8
                    local.get 0
                    return
                  end
                  f64.const 0x1p+0 (;=1;)
                  local.get 0
                  f64.div
                  return
                end
                local.get 19
                i64.const 1073741824
                i64.eq
                if  ;; label = @7
                  local.get 0
                  local.get 0
                  f64.mul
                  return
                end
                local.get 19
                i64.const 1071644672
                i64.ne
                local.get 18
                i64.const 0
                i64.lt_s
                i32.or
                br_if 0 (;@6;)
                local.get 0
                f64.sqrt
                return
              end
              local.get 0
              f64.abs
              local.set 2
              local.get 15
              br_if 1 (;@4;)
              block  ;; label = @6
                local.get 11
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 11
                  i32.const -2147483648
                  i32.eq
                  local.get 11
                  i32.const -1074790400
                  i32.eq
                  i32.or
                  local.get 11
                  i32.const -1048576
                  i32.eq
                  i32.or
                  br_if 1 (;@6;)
                  br 3 (;@4;)
                end
                local.get 11
                i32.eqz
                local.get 11
                i32.const 2146435072
                i32.eq
                i32.or
                br_if 0 (;@6;)
                local.get 11
                i32.const 1072693248
                i32.ne
                br_if 2 (;@4;)
              end
              f64.const 0x1p+0 (;=1;)
              local.get 2
              f64.div
              local.get 2
              local.get 17
              i64.const 0
              i64.lt_s
              select
              local.set 3
              local.get 18
              i64.const 0
              i64.ge_s
              br_if 2 (;@3;)
              local.get 14
              local.get 10
              i32.const 1072693248
              i32.sub
              i32.or
              i32.eqz
              if  ;; label = @6
                local.get 3
                local.get 3
                f64.sub
                local.tee 0
                local.get 0
                f64.div
                return
              end
              local.get 3
              f64.neg
              local.get 3
              local.get 14
              i32.const 1
              i32.eq
              select
              return
            end
            f64.const 0x0p+0 (;=0;)
            local.get 1
            f64.neg
            local.get 17
            i64.const 0
            i64.ge_s
            select
            return
          end
          block  ;; label = @4
            local.get 18
            i64.const 0
            i64.ge_s
            br_if 0 (;@4;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 14
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;)
              end
              local.get 0
              local.get 0
              f64.sub
              local.tee 0
              local.get 0
              f64.div
              return
            end
            f64.const -0x1p+0 (;=-1;)
            local.set 3
          end
          block (result f64)  ;; label = @4
            local.get 9
            i32.const 1105199105
            i32.ge_u
            if  ;; label = @5
              local.get 9
              i32.const 1139802113
              i32.ge_u
              if  ;; label = @6
                local.get 10
                i32.const 1072693247
                i32.le_u
                if  ;; label = @7
                  f64.const inf (;=inf;)
                  f64.const 0x0p+0 (;=0;)
                  local.get 17
                  i64.const 0
                  i64.lt_s
                  select
                  return
                end
                f64.const inf (;=inf;)
                f64.const 0x0p+0 (;=0;)
                local.get 16
                i32.const 0
                i32.gt_s
                select
                return
              end
              local.get 10
              i32.const 1072693246
              i32.le_u
              if  ;; label = @6
                local.get 3
                f64.const 0x1.7e43c8800759cp+996 (;=1e+300;)
                f64.mul
                f64.const 0x1.7e43c8800759cp+996 (;=1e+300;)
                f64.mul
                local.get 3
                f64.const 0x1.56e1fc2f8f359p-997 (;=1e-300;)
                f64.mul
                f64.const 0x1.56e1fc2f8f359p-997 (;=1e-300;)
                f64.mul
                local.get 17
                i64.const 0
                i64.lt_s
                select
                return
              end
              local.get 10
              i32.const 1072693249
              i32.ge_u
              if  ;; label = @6
                local.get 3
                f64.const 0x1.7e43c8800759cp+996 (;=1e+300;)
                f64.mul
                f64.const 0x1.7e43c8800759cp+996 (;=1e+300;)
                f64.mul
                local.get 3
                f64.const 0x1.56e1fc2f8f359p-997 (;=1e-300;)
                f64.mul
                f64.const 0x1.56e1fc2f8f359p-997 (;=1e-300;)
                f64.mul
                local.get 16
                i32.const 0
                i32.gt_s
                select
                return
              end
              local.get 2
              f64.const -0x1p+0 (;=-1;)
              f64.add
              local.tee 0
              f64.const 0x1.4ae0bf85ddf44p-26 (;=1.92596e-08;)
              f64.mul
              local.get 0
              local.get 0
              f64.mul
              f64.const 0x1p-1 (;=0.5;)
              local.get 0
              local.get 0
              f64.const -0x1p-2 (;=-0.25;)
              f64.mul
              f64.const 0x1.5555555555555p-2 (;=0.333333;)
              f64.add
              f64.mul
              f64.sub
              f64.mul
              f64.const -0x1.71547652b82fep+0 (;=-1.4427;)
              f64.mul
              f64.add
              local.tee 2
              local.get 2
              local.get 0
              f64.const 0x1.715476p+0 (;=1.4427;)
              f64.mul
              local.tee 2
              f64.add
              i64.reinterpret_f64
              i64.const -4294967296
              i64.and
              f64.reinterpret_i64
              local.tee 0
              local.get 2
              f64.sub
              f64.sub
              br 1 (;@4;)
            end
            local.get 2
            f64.const 0x1p+53 (;=9.0072e+15;)
            f64.mul
            local.tee 0
            local.get 2
            local.get 10
            i32.const 1048576
            i32.lt_u
            local.tee 9
            select
            local.set 2
            local.get 0
            i64.reinterpret_f64
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            local.get 10
            local.get 9
            select
            local.tee 12
            i32.const 1048575
            i32.and
            local.tee 10
            i32.const 1072693248
            i32.or
            local.set 11
            local.get 12
            i32.const 20
            i32.shr_s
            i32.const -1076
            i32.const -1023
            local.get 9
            select
            i32.add
            local.set 12
            i32.const 0
            local.set 9
            block  ;; label = @5
              local.get 10
              i32.const 235663
              i32.lt_u
              br_if 0 (;@5;)
              local.get 10
              i32.const 767610
              i32.lt_u
              if  ;; label = @6
                i32.const 1
                local.set 9
                br 1 (;@5;)
              end
              local.get 10
              i32.const 1071644672
              i32.or
              local.set 11
              local.get 12
              i32.const 1
              i32.add
              local.set 12
            end
            local.get 9
            i32.const 3
            i32.shl
            local.tee 10
            f64.load offset=3200
            local.get 2
            i64.reinterpret_f64
            i64.const 4294967295
            i64.and
            local.get 11
            i64.extend_i32_u
            i64.const 32
            i64.shl
            i64.or
            f64.reinterpret_i64
            local.tee 4
            local.get 10
            f64.load offset=3184
            local.tee 5
            f64.sub
            local.tee 6
            f64.const 0x1p+0 (;=1;)
            local.get 5
            local.get 4
            f64.add
            f64.div
            local.tee 7
            f64.mul
            local.tee 2
            i64.reinterpret_f64
            i64.const -4294967296
            i64.and
            f64.reinterpret_i64
            local.tee 0
            local.get 0
            local.get 0
            f64.mul
            local.tee 8
            f64.const 0x1.8p+1 (;=3;)
            f64.add
            local.get 7
            local.get 6
            local.get 0
            local.get 9
            i32.const 18
            i32.shl
            local.get 11
            i32.const 1
            i32.shr_u
            i32.add
            i32.const 537395200
            i32.add
            i64.extend_i32_u
            i64.const 32
            i64.shl
            f64.reinterpret_i64
            local.tee 6
            f64.mul
            f64.sub
            local.get 0
            local.get 5
            local.get 6
            f64.sub
            local.get 4
            f64.add
            f64.mul
            f64.sub
            f64.mul
            local.tee 4
            local.get 2
            local.get 0
            f64.add
            f64.mul
            local.get 2
            local.get 2
            f64.mul
            local.tee 0
            local.get 0
            f64.mul
            local.get 0
            local.get 0
            local.get 0
            local.get 0
            local.get 0
            f64.const 0x1.a7e284a454eefp-3 (;=0.206975;)
            f64.mul
            f64.const 0x1.d864a93c9db65p-3 (;=0.230661;)
            f64.add
            f64.mul
            f64.const 0x1.17460a91d4101p-2 (;=0.272728;)
            f64.add
            f64.mul
            f64.const 0x1.55555518f264dp-2 (;=0.333333;)
            f64.add
            f64.mul
            f64.const 0x1.b6db6db6fabffp-2 (;=0.428571;)
            f64.add
            f64.mul
            f64.const 0x1.3333333333303p-1 (;=0.6;)
            f64.add
            f64.mul
            f64.add
            local.tee 5
            f64.add
            i64.reinterpret_f64
            i64.const -4294967296
            i64.and
            f64.reinterpret_i64
            local.tee 0
            f64.mul
            local.tee 6
            local.get 4
            local.get 0
            f64.mul
            local.get 2
            local.get 5
            local.get 0
            f64.const -0x1.8p+1 (;=-3;)
            f64.add
            local.get 8
            f64.sub
            f64.sub
            f64.mul
            f64.add
            local.tee 2
            f64.add
            i64.reinterpret_f64
            i64.const -4294967296
            i64.and
            f64.reinterpret_i64
            local.tee 0
            f64.const -0x1.e2fe0145b01f5p-28 (;=-7.02846e-09;)
            f64.mul
            local.get 2
            local.get 0
            local.get 6
            f64.sub
            f64.sub
            f64.const 0x1.ec709dc3a03fdp-1 (;=0.961797;)
            f64.mul
            f64.add
            f64.add
            local.tee 2
            local.get 10
            f64.load offset=3216
            local.tee 4
            local.get 2
            local.get 0
            f64.const 0x1.ec709ep-1 (;=0.961797;)
            f64.mul
            local.tee 2
            f64.add
            f64.add
            local.get 12
            f64.convert_i32_s
            local.tee 5
            f64.add
            i64.reinterpret_f64
            i64.const -4294967296
            i64.and
            f64.reinterpret_i64
            local.tee 0
            local.get 5
            f64.sub
            local.get 4
            f64.sub
            local.get 2
            f64.sub
            f64.sub
          end
          local.set 2
          local.get 1
          local.get 17
          i64.const -4294967296
          i64.and
          f64.reinterpret_i64
          local.tee 4
          f64.sub
          local.get 0
          f64.mul
          local.get 1
          local.get 2
          f64.mul
          f64.add
          local.tee 2
          local.get 0
          local.get 4
          f64.mul
          local.tee 1
          f64.add
          local.tee 0
          i64.reinterpret_f64
          local.tee 17
          i32.wrap_i64
          local.set 9
          block  ;; label = @4
            local.get 17
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            local.tee 10
            i32.const 1083179008
            i32.ge_s
            if  ;; label = @5
              local.get 10
              i32.const 1083179008
              i32.sub
              local.get 9
              i32.or
              br_if 3 (;@2;)
              local.get 2
              f64.const 0x1.71547652b82fep-54 (;=8.00857e-17;)
              f64.add
              local.get 0
              local.get 1
              f64.sub
              f64.gt
              i32.eqz
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
            local.get 10
            i32.const 2147482624
            i32.and
            i32.const 1083231232
            i32.lt_u
            br_if 0 (;@4;)
            local.get 10
            i32.const 1064252416
            i32.add
            local.get 9
            i32.or
            br_if 3 (;@1;)
            local.get 2
            local.get 0
            local.get 1
            f64.sub
            f64.le
            i32.eqz
            br_if 0 (;@4;)
            br 3 (;@1;)
          end
          i32.const 0
          local.set 9
          local.get 3
          block (result f64)  ;; label = @4
            local.get 10
            i32.const 2147483647
            i32.and
            local.tee 11
            i32.const 1071644673
            i32.ge_u
            if (result i64)  ;; label = @5
              i32.const 0
              i32.const 1048576
              local.get 11
              i32.const 20
              i32.shr_u
              i32.const 1022
              i32.sub
              i32.shr_u
              local.get 10
              i32.add
              local.tee 10
              i32.const 1048575
              i32.and
              i32.const 1048576
              i32.or
              i32.const 1043
              local.get 10
              i32.const 20
              i32.shr_u
              i32.const 2047
              i32.and
              local.tee 11
              i32.sub
              i32.shr_u
              local.tee 9
              i32.sub
              local.get 9
              local.get 17
              i64.const 0
              i64.lt_s
              select
              local.set 9
              local.get 2
              local.get 1
              i32.const -1048576
              local.get 11
              i32.const 1023
              i32.sub
              i32.shr_s
              local.get 10
              i32.and
              i64.extend_i32_u
              i64.const 32
              i64.shl
              f64.reinterpret_i64
              f64.sub
              local.tee 1
              f64.add
              i64.reinterpret_f64
            else
              local.get 17
            end
            i64.const -4294967296
            i64.and
            f64.reinterpret_i64
            local.tee 0
            f64.const 0x1.62e43p-1 (;=0.693147;)
            f64.mul
            local.tee 3
            local.get 2
            local.get 0
            local.get 1
            f64.sub
            f64.sub
            f64.const 0x1.62e42fefa39efp-1 (;=0.693147;)
            f64.mul
            local.get 0
            f64.const -0x1.05c610ca86c39p-29 (;=-1.90465e-09;)
            f64.mul
            f64.add
            local.tee 2
            f64.add
            local.tee 0
            local.get 0
            local.get 0
            local.get 0
            local.get 0
            f64.mul
            local.tee 1
            local.get 1
            local.get 1
            local.get 1
            local.get 1
            f64.const 0x1.6376972bea4dp-25 (;=4.13814e-08;)
            f64.mul
            f64.const -0x1.bbd41c5d26bf1p-20 (;=-1.65339e-06;)
            f64.add
            f64.mul
            f64.const 0x1.1566aaf25de2cp-14 (;=6.61376e-05;)
            f64.add
            f64.mul
            f64.const -0x1.6c16c16bebd93p-9 (;=-0.00277778;)
            f64.add
            f64.mul
            f64.const 0x1.555555555553ep-3 (;=0.166667;)
            f64.add
            f64.mul
            f64.sub
            local.tee 1
            f64.mul
            local.get 1
            f64.const -0x1p+1 (;=-2;)
            f64.add
            f64.div
            local.get 0
            local.get 2
            local.get 0
            local.get 3
            f64.sub
            f64.sub
            local.tee 0
            f64.mul
            local.get 0
            f64.add
            f64.sub
            f64.sub
            f64.const 0x1p+0 (;=1;)
            f64.add
            local.tee 0
            i64.reinterpret_f64
            local.tee 17
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            local.get 9
            i32.const 20
            i32.shl
            i32.add
            local.tee 10
            i32.const 1048575
            i32.le_s
            if  ;; label = @5
              local.get 0
              local.get 9
              call $fn_350
              br 1 (;@4;)
            end
            local.get 17
            i64.const 4294967295
            i64.and
            local.get 10
            i64.extend_i32_u
            i64.const 32
            i64.shl
            i64.or
            f64.reinterpret_i64
          end
          f64.mul
          local.set 3
        end
        local.get 3
        return
      end
      local.get 3
      f64.const 0x1.7e43c8800759cp+996 (;=1e+300;)
      f64.mul
      f64.const 0x1.7e43c8800759cp+996 (;=1e+300;)
      f64.mul
      return
    end
    local.get 3
    f64.const 0x1.56e1fc2f8f359p-997 (;=1e-300;)
    f64.mul
    f64.const 0x1.56e1fc2f8f359p-997 (;=1e-300;)
    f64.mul)
  ;; Function 546
  (func $fn_546 (type 17) (param i32 i64 i32) (result i64)
    (local i64 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    i64.const 25769803776
    local.set 3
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
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                i32.const 8
                                local.get 1
                                i64.const 32
                                i64.shr_u
                                i32.wrap_i64
                                local.tee 5
                                local.get 5
                                i32.const 8
                                i32.sub
                                i32.const -17
                                i32.lt_u
                                select
                                i32.const 9
                                i32.add
                                br_table 10 (;@4;) 8 (;@6;) 0 (;@14;) 1 (;@13;) 11 (;@3;) 11 (;@3;) 11 (;@3;) 7 (;@7;) 6 (;@8;) 2 (;@12;) 3 (;@11;) 4 (;@10;) 5 (;@9;) 11 (;@3;) 11 (;@3;) 13 (;@1;) 10 (;@4;) 9 (;@5;) 11 (;@3;)
                              end
                              local.get 1
                              i64.const -38654705664
                              i64.lt_u
                              br_if 11 (;@2;)
                              local.get 1
                              i32.wrap_i64
                              local.tee 0
                              local.get 0
                              i32.load
                              i32.const 1
                              i32.add
                              i32.store
                              br 11 (;@2;)
                            end
                            local.get 1
                            i32.wrap_i64
                            local.set 2
                            local.get 1
                            i64.const -38654705664
                            i64.ge_u
                            if  ;; label = @13
                              local.get 2
                              local.get 2
                              i32.load
                              i32.const 1
                              i32.add
                              i32.store
                            end
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 2
                                i64.load offset=24
                                local.tee 3
                                i64.const -4294967296
                                i64.and
                                i64.const -30064771072
                                i64.ne
                                br_if 0 (;@14;)
                                local.get 3
                                i32.wrap_i64
                                i32.load offset=4
                                i32.const 2147483647
                                i32.and
                                br_if 0 (;@14;)
                                local.get 2
                                i64.load offset=16
                                local.tee 3
                                i64.const -38654705664
                                i64.lt_u
                                br_if 1 (;@13;)
                                local.get 3
                                i32.wrap_i64
                                local.tee 2
                                local.get 2
                                i32.load
                                i32.const 1
                                i32.add
                                i32.store
                                br 1 (;@13;)
                              end
                              i64.const 25769803776
                              local.set 3
                              local.get 0
                              local.get 4
                              local.get 2
                              i32.load offset=4
                              local.get 2
                              i32.load8_u offset=8
                              call $fn_283
                              br_if 0 (;@13;)
                              local.get 4
                              local.get 1
                              call $fn_140
                              br_if 0 (;@13;)
                              local.get 4
                              call $fn_60
                              local.set 3
                              local.get 2
                              i32.load
                              i32.const 2
                              i32.lt_s
                              br_if 0 (;@13;)
                              local.get 0
                              local.get 2
                              i64.load offset=16
                              call $fn_19
                              local.get 0
                              local.get 2
                              i64.load offset=24
                              call $fn_19
                              local.get 3
                              i64.const -38654705664
                              i64.ge_u
                              if  ;; label = @14
                                local.get 3
                                i32.wrap_i64
                                local.tee 5
                                local.get 5
                                i32.load
                                i32.const 1
                                i32.add
                                i32.store
                              end
                              local.get 2
                              local.get 3
                              i64.store offset=16
                              local.get 2
                              local.get 0
                              i32.const 47
                              call $fn_51
                              i64.store offset=24
                            end
                            local.get 0
                            local.get 1
                            call $fn_19
                            br 11 (;@1;)
                          end
                          local.get 0
                          local.get 4
                          block (result i32)  ;; label = @12
                            local.get 1
                            i32.wrap_i64
                            local.tee 2
                            i32.const 0
                            i32.ge_s
                            if  ;; label = @13
                              local.get 4
                              local.get 2
                              call $fn_223
                              br 1 (;@12;)
                            end
                            local.get 4
                            i32.const 45
                            i32.store8
                            local.get 4
                            i32.const 1
                            i32.or
                            i32.const 0
                            local.get 2
                            i32.sub
                            call $fn_223
                            i32.const 1
                            i32.add
                          end
                          call $fn_117
                          local.set 3
                          br 10 (;@1;)
                        end
                        local.get 0
                        i32.const 3
                        i32.const 2
                        local.get 1
                        i32.wrap_i64
                        select
                        call $fn_51
                        local.set 3
                        br 9 (;@1;)
                      end
                      local.get 0
                      i32.const 1
                      call $fn_51
                      local.set 3
                      br 8 (;@1;)
                    end
                    local.get 0
                    i32.const 73
                    call $fn_51
                    local.set 3
                    br 7 (;@1;)
                  end
                  local.get 0
                  local.get 1
                  i32.const 0
                  call $fn_345
                  local.tee 1
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.eq
                  if  ;; label = @8
                    local.get 1
                    local.set 3
                    br 7 (;@1;)
                  end
                  local.get 0
                  local.get 1
                  local.get 2
                  call $fn_546
                  local.set 3
                  local.get 0
                  local.get 1
                  call $fn_19
                  br 6 (;@1;)
                end
                local.get 0
                i32.const 19039
                call $fn_200
                local.set 3
                br 5 (;@1;)
              end
              local.get 2
              if  ;; label = @6
                local.get 1
                i64.const -38654705664
                i64.lt_u
                br_if 4 (;@2;)
                local.get 1
                i32.wrap_i64
                local.tee 0
                local.get 0
                i32.load
                i32.const 1
                i32.add
                i32.store
                br 4 (;@2;)
              end
              local.get 0
              i32.const 13264
              i32.const 0
              call $fn_22
              br 4 (;@1;)
            end
            local.get 0
            local.get 1
            i64.const 9221120279990763520
            i64.add
            f64.reinterpret_i64
            i32.const 10
            i32.const 0
            i32.const 0
            call $fn_282
            local.set 3
            br 3 (;@1;)
          end
          local.get 0
          local.get 1
          i32.const 10
          call $fn_759
          local.set 3
          br 2 (;@1;)
        end
        local.get 0
        i32.const 19020
        call $fn_200
        local.set 3
        br 1 (;@1;)
      end
      local.get 1
      local.set 3
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 3)
  ;; Function 547
  (func $fn_547 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 3
      i32.const 12
      i32.add
      local.get 1
      local.get 2
      call $fn_346
      local.tee 2
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        i32.const -1
        local.set 2
        br 1 (;@1;)
      end
      local.get 3
      i32.load offset=12
      local.tee 1
      i32.const 1
      i32.shr_u
      i32.const 0
      local.get 1
      i32.const 1
      i32.and
      i32.sub
      i32.xor
      local.set 4
    end
    local.get 0
    local.get 4
    i32.store
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 548
  (func $fn_548 (type 0) (param i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=244
    local.get 1
    i32.load offset=20
    i32.const 32
    local.get 0
    i32.load offset=232
    i32.sub
    i32.shr_u
    i32.const 2
    i32.shl
    i32.add
    local.set 2
    loop  ;; label = @1
      local.get 2
      local.tee 3
      i32.load
      local.tee 4
      i32.const 40
      i32.add
      local.set 2
      local.get 1
      local.get 4
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 3
    local.get 1
    i32.load offset=40
    i32.store
    local.get 0
    local.get 0
    i32.load offset=240
    i32.const 1
    i32.sub
    i32.store offset=240)
  ;; Function 549
  (func $fn_549 (type 9) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 1
    i32.store8 offset=104
    local.get 0
    i32.const 88
    i32.add
    local.set 2
    block  ;; label = @1
      loop  ;; label = @2
        local.get 2
        local.get 0
        i32.load offset=92
        local.tee 1
        i32.ne
        if  ;; label = @3
          local.get 1
          i32.const 8
          i32.sub
          local.tee 1
          i32.load
          br_if 2 (;@1;)
          local.get 0
          local.get 1
          call $fn_767
          br 1 (;@2;)
        end
      end
      local.get 0
      i32.const 0
      i32.store8 offset=104
      return
    end
    i32.const 22276
    i32.const 18527
    i32.const 6009
    i32.const 5297
    call $host_b
    unreachable)
  ;; Function 550
  (func $fn_550 (type 3) (param i32 i32) (result i32)
    (local i32 i64)
    local.get 0
    local.get 1
    call $fn_51
    local.tee 3
    i64.const 25769803776
    i64.ne
    if  ;; label = @1
      local.get 0
      i32.const 0
      local.get 3
      call $fn_225
      local.set 2
      local.get 0
      local.get 3
      call $fn_19
    end
    local.get 2)
  ;; Function 551
  (func $fn_551 (type 19) (param i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 0
      i32.load offset=16
      local.tee 0
      i32.load16_u offset=144
      i32.const 255
      i32.gt_u
      br_if 0 (;@1;)
      drop
      i32.const 1
      local.get 0
      i32.load offset=148
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 0
      i64.load offset=8
      call $fn_434
      i32.eqz
    end
    call $fn_770)
  ;; Function 552
  ;; Direct callers in the API: QTS_NewFunction
  (func $fn_552 (type 36) (param i32 i64 i32 i64 i32) (result i32)
    local.get 0
    local.get 2
    call $fn_139
    local.tee 2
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
    local.get 2
    local.get 3
    local.get 4
    call $fn_30
    local.get 0
    local.get 2
    call $fn_25)
  ;; Function 553
  ;; Direct call path from QTS_IsEqual
  ;; Direct callers in the API: QTS_IsEqual
  (func $via_QTS_IsEqual_553 (type 25) (param i32 i64 i64) (result i32)
    local.get 0
    local.get 1
    local.get 2
    i32.const 2
    call $fn_784)
  ;; Function 554
  ;; Direct callers in the API: QTS_Eval, QTS_PromiseResult
  (func $fn_554 (type 42) (param i64) (result i64)
    (local i32 i64)
    i64.const 12884901888
    local.set 2
    block  ;; label = @1
      local.get 0
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.wrap_i64
      local.tee 1
      i32.load16_u offset=6
      i32.const 51
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=32
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i64.load offset=24
      local.tee 2
      i64.const -38654705664
      i64.lt_u
      br_if 0 (;@1;)
      local.get 2
      i32.wrap_i64
      local.tee 1
      local.get 1
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 2)
  ;; Function 555
  ;; Direct callers in the API: QTS_Eval, QTS_PromiseState
  (func $fn_555 (type 32) (param i64) (result i32)
    (local i32 i32)
    i32.const -1
    local.set 2
    block  ;; label = @1
      local.get 0
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.wrap_i64
      local.tee 1
      i32.load16_u offset=6
      i32.const 51
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=32
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.set 2
    end
    local.get 2)
  ;; Function 556
  ;; Direct call path from QTS_Eval
  ;; Direct callers in the API: QTS_Eval
  (func $via_QTS_Eval_556 (type 47) (param i32 i32 i32 i32 i32) (result i64)
    local.get 4
    i32.const 2
    i32.and
    if  ;; label = @1
      i32.const 20300
      i32.const 18527
      i32.const 36753
      i32.const 7894
      call $host_b
      unreachable
    end
    local.get 0
    local.get 0
    i64.load offset=208
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    i32.const -1
    call $fn_729)
  ;; Function 557
  ;; Direct call path from QTS_Eval
  ;; Direct callers in the API: QTS_Eval
  (func $via_QTS_Eval_557 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          loop  ;; label = @4
            local.get 5
            local.get 3
            local.tee 4
            i32.const 1
            i32.add
            local.tee 3
            i32.store offset=12
            block  ;; label = @5
              local.get 4
              i32.load8_u
              local.tee 2
              i32.const 9
              i32.sub
              local.tee 6
              i32.const 23
              i32.gt_u
              br_if 0 (;@5;)
              i32.const 1
              local.get 6
              i32.shl
              local.tee 6
              i32.const 8388621
              i32.and
              br_if 1 (;@4;)
              local.get 6
              i32.const 18
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.eqz
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        i32.const 47
                        i32.ne
                        if  ;; label = @11
                          block  ;; label = @12
                            local.get 2
                            i32.const 101
                            i32.sub
                            br_table 4 (;@8;) 5 (;@7;) 7 (;@5;) 7 (;@5;) 3 (;@9;) 0 (;@12;)
                          end
                          local.get 2
                          i32.const 61
                          i32.eq
                          br_if 1 (;@10;)
                          local.get 2
                          i32.const 92
                          i32.eq
                          br_if 5 (;@6;)
                          local.get 2
                          i32.const 111
                          i32.ne
                          br_if 6 (;@5;)
                          i32.const -39
                          i32.const -125
                          local.get 3
                          i32.const 13896
                          call $via_QTS_Eval_363
                          select
                          local.set 2
                          br 10 (;@1;)
                        end
                        local.get 3
                        i32.load8_u
                        local.tee 4
                        i32.const 42
                        i32.ne
                        if  ;; label = @11
                          local.get 4
                          i32.const 47
                          i32.ne
                          if  ;; label = @12
                            i32.const 47
                            local.set 2
                            br 11 (;@1;)
                          end
                          i32.const 47
                          local.set 2
                          local.get 1
                          br_if 9 (;@2;)
                          loop  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 2
                                i32.const 10
                                i32.sub
                                br_table 10 (;@4;) 1 (;@13;) 1 (;@13;) 10 (;@4;) 0 (;@14;)
                              end
                              local.get 2
                              i32.eqz
                              br_if 9 (;@4;)
                            end
                            local.get 5
                            local.get 3
                            i32.const 1
                            i32.add
                            local.tee 4
                            i32.store offset=12
                            local.get 3
                            i32.load8_u offset=1
                            local.set 2
                            local.get 4
                            local.set 3
                            br 0 (;@12;)
                          end
                          unreachable
                        end
                        loop  ;; label = @11
                          local.get 5
                          local.get 3
                          local.tee 4
                          i32.const 1
                          i32.add
                          local.tee 3
                          i32.store offset=12
                          local.get 4
                          i32.load8_u offset=1
                          local.tee 2
                          i32.const 13
                          i32.eq
                          if  ;; label = @12
                            local.get 1
                            br_if 10 (;@2;)
                            br 1 (;@11;)
                          end
                          local.get 2
                          i32.eqz
                          br_if 7 (;@4;)
                          local.get 1
                          i32.const 0
                          local.get 2
                          i32.const 10
                          i32.eq
                          select
                          br_if 9 (;@2;)
                          local.get 2
                          i32.const 42
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 4
                          i32.load8_u offset=2
                          i32.const 47
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 5
                        local.get 4
                        i32.const 3
                        i32.add
                        local.tee 3
                        i32.store offset=12
                        br 6 (;@4;)
                      end
                      local.get 3
                      i32.load8_u
                      i32.const 62
                      i32.ne
                      if  ;; label = @10
                        i32.const 61
                        local.set 2
                        br 9 (;@1;)
                      end
                      i32.const -92
                      local.set 2
                      br 8 (;@1;)
                    end
                    local.get 3
                    i32.const 11965
                    call $via_QTS_Eval_363
                    if  ;; label = @9
                      i32.const -73
                      local.set 2
                      br 8 (;@1;)
                    end
                    local.get 3
                    i32.const 5219
                    call $via_QTS_Eval_363
                    i32.eqz
                    br_if 5 (;@3;)
                    local.get 0
                    local.get 4
                    i32.const 6
                    i32.add
                    i32.store
                    i32.const -51
                    local.set 2
                    br 7 (;@1;)
                  end
                  i32.const -53
                  i32.const -125
                  local.get 3
                  i32.const 5213
                  call $via_QTS_Eval_363
                  select
                  local.set 2
                  br 6 (;@1;)
                end
                i32.const -59
                i32.const -125
                local.get 3
                i32.const 11050
                call $via_QTS_Eval_363
                select
                local.set 2
                br 5 (;@1;)
              end
              i32.const 92
              local.set 2
              local.get 3
              i32.load8_u
              i32.const 117
              i32.ne
              br_if 4 (;@1;)
              local.get 5
              i32.const 12
              i32.add
              i32.const 1
              call $via_QTS_Eval_232
              call $via_QTS_Eval_307
              br_if 2 (;@3;)
              br 4 (;@1;)
            end
            block  ;; label = @5
              local.get 2
              i32.extend8_s
              i32.const 0
              i32.ge_s
              br_if 0 (;@5;)
              local.get 4
              i32.const 6
              local.get 5
              i32.const 12
              i32.add
              call $fn_77
              local.set 2
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const -2
              i32.and
              i32.const 8232
              i32.eq
              br_if 3 (;@2;)
            end
            local.get 2
            call $fn_214
            if  ;; label = @5
              local.get 5
              i32.load offset=12
              local.set 3
              br 1 (;@4;)
            end
          end
          local.get 2
          call $via_QTS_Eval_307
          i32.eqz
          br_if 2 (;@1;)
        end
        i32.const -125
        local.set 2
        br 1 (;@1;)
      end
      i32.const 10
      local.set 2
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 558
  ;; Direct call path from QTS_Dump
  ;; Direct callers in the API: QTS_Dump
  (func $via_QTS_Dump_558 (type 94) (param i32 i64 i64 i64) (result i64)
    (local i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 4
    global.set 0
    i64.const 12884901888
    local.set 10
    local.get 4
    i64.const 12884901888
    i64.store offset=48
    local.get 4
    i64.const 12884901888
    i64.store offset=40
    local.get 4
    i64.const 12884901888
    i64.store offset=24
    local.get 4
    local.get 4
    i32.const 72
    i32.add
    local.tee 6
    i32.store offset=64
    local.get 4
    local.get 0
    i32.const 47
    call $fn_51
    local.tee 9
    i64.store offset=56
    local.get 0
    local.get 6
    i32.const 0
    call $fn_67
    drop
    local.get 4
    local.get 0
    call $fn_66
    local.tee 7
    i64.store offset=32
    i64.const 25769803776
    local.set 8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 7
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.get 2
              call $fn_48
              if  ;; label = @6
                local.get 4
                local.get 2
                i64.store offset=24
                br 1 (;@5;)
              end
              local.get 0
              local.get 2
              call $via_QTS_Dump_213
              local.tee 5
              i32.const 0
              i32.lt_s
              br_if 2 (;@3;)
              local.get 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              local.get 0
              call $fn_66
              local.tee 13
              i64.store offset=40
              local.get 13
              i64.const 25769803776
              i64.eq
              br_if 2 (;@3;)
              local.get 0
              local.get 4
              i32.const 8
              i32.add
              local.get 2
              call $fn_56
              br_if 2 (;@3;)
              local.get 4
              i64.load offset=8
              local.tee 7
              i64.const 0
              local.get 7
              i64.const 0
              i64.gt_s
              select
              local.set 15
              loop  ;; label = @6
                local.get 11
                local.get 15
                i64.eq
                br_if 1 (;@5;)
                local.get 4
                local.get 0
                local.get 2
                local.get 11
                call $via_QTS_Dump_114
                local.tee 7
                i64.store offset=16
                local.get 7
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                br_if 3 (;@3;)
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 7
                      i64.const -4294967296
                      i64.ge_u
                      if  ;; label = @10
                        local.get 7
                        i32.wrap_i64
                        i32.load16_u offset=6
                        i32.const 65534
                        i32.and
                        i32.const 4
                        i32.ne
                        br_if 2 (;@8;)
                        local.get 4
                        local.get 0
                        local.get 7
                        call $fn_64
                        local.tee 7
                        i64.store offset=16
                        local.get 7
                        i64.const -4294967296
                        i64.and
                        i64.const 25769803776
                        i64.ne
                        br_if 1 (;@9;)
                        br 6 (;@4;)
                      end
                      local.get 7
                      i64.const 32
                      i64.shr_u
                      local.tee 12
                      i64.eqz
                      i32.eqz
                      local.get 12
                      i32.wrap_i64
                      i32.const 9
                      i32.add
                      i32.const 17
                      i32.lt_u
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        local.get 4
                        local.get 0
                        local.get 7
                        call $fn_64
                        local.tee 7
                        i64.store offset=16
                        local.get 7
                        i64.const -4294967296
                        i64.and
                        i64.const 25769803776
                        i64.ne
                        br_if 1 (;@9;)
                        br 6 (;@4;)
                      end
                      local.get 12
                      i64.const 4294967291
                      i64.sub
                      i64.const -3
                      i64.le_u
                      br_if 1 (;@8;)
                    end
                    local.get 0
                    local.get 13
                    i32.const 1
                    local.get 4
                    i32.const 16
                    i32.add
                    call $via_QTS_Dump_496
                    local.tee 12
                    i64.const 30064771072
                    i64.and
                    i64.const 25769803776
                    i64.eq
                    if  ;; label = @9
                      local.get 0
                      local.get 7
                      call $fn_19
                      br 6 (;@3;)
                    end
                    local.get 0
                    local.get 12
                    call $fn_45
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 13
                    local.get 14
                    local.get 7
                    call $via_QTS_Dump_154
                    drop
                    local.get 14
                    i64.const 1
                    i64.add
                    local.set 14
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.get 7
                  call $fn_19
                end
                local.get 11
                i64.const 1
                i64.add
                local.set 11
                br 0 (;@6;)
              end
              unreachable
            end
            block  ;; label = @5
              local.get 3
              i64.const -38654705664
              i64.lt_u
              br_if 0 (;@5;)
              local.get 3
              i32.wrap_i64
              local.tee 5
              local.get 5
              i32.load
              i32.const 1
              i32.add
              i32.store
              local.get 3
              i64.const -4294967296
              i64.lt_u
              br_if 0 (;@5;)
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    i32.load16_u offset=6
                    i32.const 4
                    i32.sub
                    br_table 0 (;@8;) 1 (;@7;) 2 (;@6;)
                  end
                  local.get 0
                  local.get 3
                  call $fn_134
                  local.set 3
                  br 1 (;@6;)
                end
                local.get 0
                local.get 3
                call $fn_64
                local.set 3
              end
              local.get 3
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.ne
              br_if 0 (;@5;)
              local.get 0
              local.get 3
              call $fn_19
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 3
              i64.const 32
              i64.shr_u
              local.tee 2
              i64.eqz
              i32.eqz
              local.get 2
              i32.wrap_i64
              i32.const 9
              i32.add
              i32.const 17
              i32.lt_u
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 0
                local.get 4
                i32.const 4
                i32.add
                local.get 3
                i32.const 10
                i32.const 0
                call $via_QTS_Dump_90
                br_if 2 (;@4;)
                local.get 4
                local.get 0
                i32.const 24117
                local.get 4
                i32.load offset=4
                call $fn_117
                local.tee 2
                i64.store offset=48
                br 1 (;@5;)
              end
              local.get 2
              i64.const 4294967291
              i64.sub
              i64.const -2
              i64.ge_u
              if  ;; label = @6
                local.get 4
                local.get 0
                local.get 3
                i32.wrap_i64
                local.tee 5
                i32.const 0
                i32.const 10
                local.get 5
                i32.load offset=4
                i32.const 2147483647
                i32.and
                local.tee 5
                local.get 5
                i32.const 10
                i32.ge_u
                select
                call $via_QTS_Dump_145
                local.tee 2
                i64.store offset=48
                br 1 (;@5;)
              end
              local.get 9
              i64.const -38654705664
              i64.ge_u
              if  ;; label = @6
                local.get 9
                i32.wrap_i64
                local.tee 5
                local.get 5
                i32.load
                i32.const 1
                i32.add
                i32.store
              end
              local.get 4
              local.get 9
              i64.store offset=48
              local.get 9
              local.set 2
            end
            local.get 0
            local.get 3
            call $fn_19
            local.get 2
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 0
            call $fn_103
            local.tee 10
            i64.const 25769803776
            i64.eq
            if  ;; label = @5
              i64.const 25769803776
              local.set 10
              br 2 (;@3;)
            end
            local.get 1
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
              local.get 1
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
            i32.const 47
            local.get 1
            i32.const 7
            call $fn_30
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            local.get 1
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
              local.get 1
              i32.wrap_i64
              local.tee 5
              local.get 5
              i32.load
              i32.const 1
              i32.add
              i32.store
            end
            local.get 0
            local.get 4
            i32.const 24
            i32.add
            local.tee 5
            local.get 10
            local.get 1
            local.get 9
            call $via_QTS_Dump_474
            local.tee 1
            i64.const -4294967296
            i64.and
            local.tee 8
            i64.const 12884901888
            i64.eq
            local.get 8
            i64.const 25769803776
            i64.eq
            i32.or
            br_if 1 (;@3;)
            local.get 0
            local.get 5
            local.get 1
            local.get 9
            call $via_QTS_Dump_473
            local.get 4
            i32.load offset=64
            local.set 6
            i32.eqz
            br_if 2 (;@2;)
          end
          i64.const 25769803776
          local.set 8
        end
        local.get 6
        i32.load
        i32.load offset=16
        local.tee 5
        i32.const 16
        i32.add
        local.get 6
        i32.load offset=4
        local.get 5
        i32.load offset=4
        call_indirect (type 0)
        local.get 6
        i32.const 0
        i32.store offset=4
        br 1 (;@1;)
      end
      local.get 6
      call $fn_60
      local.set 8
    end
    local.get 0
    local.get 10
    call $fn_19
    local.get 0
    local.get 4
    i64.load offset=56
    call $fn_19
    local.get 0
    local.get 4
    i64.load offset=48
    call $fn_19
    local.get 0
    local.get 4
    i64.load offset=40
    call $fn_19
    local.get 0
    local.get 4
    i64.load offset=32
    call $fn_19
    local.get 4
    i32.const 96
    i32.add
    global.set 0
    local.get 8)
  ;; Function 559
  (func $fn_559 (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 2
    i32.store offset=204
    local.get 5
    i32.const 160
    i32.add
    local.tee 2
    i32.const 0
    i32.const 40
    memory.fill
    local.get 5
    local.get 5
    i32.load offset=204
    i32.store offset=200
    block  ;; label = @1
      i32.const 0
      local.get 1
      local.get 5
      i32.const 200
      i32.add
      local.get 5
      i32.const 80
      i32.add
      local.get 2
      local.get 3
      local.get 4
      call $fn_789
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        i32.const -1
        local.set 4
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=76
      i32.const 0
      i32.lt_s
      local.get 0
      local.get 0
      i32.load
      local.tee 8
      i32.const -33
      i32.and
      i32.store
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=48
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 80
              i32.store offset=48
              local.get 0
              i32.const 0
              i32.store offset=28
              local.get 0
              i64.const 0
              i64.store offset=16
              local.get 0
              i32.load offset=44
              local.set 6
              local.get 0
              local.get 5
              i32.store offset=44
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=16
            br_if 1 (;@3;)
          end
          i32.const -1
          local.get 0
          call $fn_466
          br_if 1 (;@2;)
          drop
        end
        local.get 0
        local.get 1
        local.get 5
        i32.const 200
        i32.add
        local.get 5
        i32.const 80
        i32.add
        local.get 5
        i32.const 160
        i32.add
        local.get 3
        local.get 4
        call $fn_789
      end
      local.set 2
      local.get 6
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.const 0
        local.get 0
        i32.load offset=36
        call_indirect (type 1)
        drop
        local.get 0
        i32.const 0
        i32.store offset=48
        local.get 0
        local.get 6
        i32.store offset=44
        local.get 0
        i32.const 0
        i32.store offset=28
        local.get 0
        i32.load offset=20
        local.set 1
        local.get 0
        i64.const 0
        i64.store offset=16
        local.get 2
        i32.const -1
        local.get 1
        select
        local.set 2
      end
      local.get 0
      local.get 0
      i32.load
      local.tee 0
      local.get 8
      i32.const 32
      i32.and
      i32.or
      i32.store
      i32.const -1
      local.get 2
      local.get 0
      i32.const 32
      i32.and
      select
      local.set 4
      br_if 0 (;@1;)
    end
    local.get 5
    i32.const 208
    i32.add
    global.set 0
    local.get 4)
  ;; Function 560
  (func $fn_560 (type 95) (param f64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 f64 f64 f64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i64.reinterpret_f64
          local.tee 24
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.tee 3
          i32.const 2147483647
          i32.and
          local.tee 6
          i32.const 1074752122
          i32.le_u
          if  ;; label = @4
            local.get 3
            i32.const 1048575
            i32.and
            i32.const 598523
            i32.eq
            br_if 1 (;@3;)
            local.get 6
            i32.const 1073928572
            i32.le_u
            if  ;; label = @5
              local.get 24
              i64.const 0
              i64.ge_s
              if  ;; label = @6
                local.get 1
                local.get 0
                f64.const -0x1.921fb544p+0 (;=-1.5708;)
                f64.add
                local.tee 0
                f64.const -0x1.0b4611a626331p-34 (;=-6.0771e-11;)
                f64.add
                local.tee 20
                f64.store
                local.get 1
                local.get 0
                local.get 20
                f64.sub
                f64.const -0x1.0b4611a626331p-34 (;=-6.0771e-11;)
                f64.add
                f64.store offset=8
                i32.const 1
                local.set 3
                br 5 (;@1;)
              end
              local.get 1
              local.get 0
              f64.const 0x1.921fb544p+0 (;=1.5708;)
              f64.add
              local.tee 0
              f64.const 0x1.0b4611a626331p-34 (;=6.0771e-11;)
              f64.add
              local.tee 20
              f64.store
              local.get 1
              local.get 0
              local.get 20
              f64.sub
              f64.const 0x1.0b4611a626331p-34 (;=6.0771e-11;)
              f64.add
              f64.store offset=8
              i32.const -1
              local.set 3
              br 4 (;@1;)
            end
            local.get 24
            i64.const 0
            i64.ge_s
            if  ;; label = @5
              local.get 1
              local.get 0
              f64.const -0x1.921fb544p+1 (;=-3.14159;)
              f64.add
              local.tee 0
              f64.const -0x1.0b4611a626331p-33 (;=-1.21542e-10;)
              f64.add
              local.tee 20
              f64.store
              local.get 1
              local.get 0
              local.get 20
              f64.sub
              f64.const -0x1.0b4611a626331p-33 (;=-1.21542e-10;)
              f64.add
              f64.store offset=8
              i32.const 2
              local.set 3
              br 4 (;@1;)
            end
            local.get 1
            local.get 0
            f64.const 0x1.921fb544p+1 (;=3.14159;)
            f64.add
            local.tee 0
            f64.const 0x1.0b4611a626331p-33 (;=1.21542e-10;)
            f64.add
            local.tee 20
            f64.store
            local.get 1
            local.get 0
            local.get 20
            f64.sub
            f64.const 0x1.0b4611a626331p-33 (;=1.21542e-10;)
            f64.add
            f64.store offset=8
            i32.const -2
            local.set 3
            br 3 (;@1;)
          end
          local.get 6
          i32.const 1075594811
          i32.le_u
          if  ;; label = @4
            local.get 6
            i32.const 1075183036
            i32.le_u
            if  ;; label = @5
              local.get 6
              i32.const 1074977148
              i32.eq
              br_if 2 (;@3;)
              local.get 24
              i64.const 0
              i64.ge_s
              if  ;; label = @6
                local.get 1
                local.get 0
                f64.const -0x1.2d97c7f3p+2 (;=-4.71239;)
                f64.add
                local.tee 0
                f64.const -0x1.90e91a79394cap-33 (;=-1.82313e-10;)
                f64.add
                local.tee 20
                f64.store
                local.get 1
                local.get 0
                local.get 20
                f64.sub
                f64.const -0x1.90e91a79394cap-33 (;=-1.82313e-10;)
                f64.add
                f64.store offset=8
                i32.const 3
                local.set 3
                br 5 (;@1;)
              end
              local.get 1
              local.get 0
              f64.const 0x1.2d97c7f3p+2 (;=4.71239;)
              f64.add
              local.tee 0
              f64.const 0x1.90e91a79394cap-33 (;=1.82313e-10;)
              f64.add
              local.tee 20
              f64.store
              local.get 1
              local.get 0
              local.get 20
              f64.sub
              f64.const 0x1.90e91a79394cap-33 (;=1.82313e-10;)
              f64.add
              f64.store offset=8
              i32.const -3
              local.set 3
              br 4 (;@1;)
            end
            local.get 6
            i32.const 1075388923
            i32.eq
            br_if 1 (;@3;)
            local.get 24
            i64.const 0
            i64.ge_s
            if  ;; label = @5
              local.get 1
              local.get 0
              f64.const -0x1.921fb544p+2 (;=-6.28319;)
              f64.add
              local.tee 0
              f64.const -0x1.0b4611a626331p-32 (;=-2.43084e-10;)
              f64.add
              local.tee 20
              f64.store
              local.get 1
              local.get 0
              local.get 20
              f64.sub
              f64.const -0x1.0b4611a626331p-32 (;=-2.43084e-10;)
              f64.add
              f64.store offset=8
              i32.const 4
              local.set 3
              br 4 (;@1;)
            end
            local.get 1
            local.get 0
            f64.const 0x1.921fb544p+2 (;=6.28319;)
            f64.add
            local.tee 0
            f64.const 0x1.0b4611a626331p-32 (;=2.43084e-10;)
            f64.add
            local.tee 20
            f64.store
            local.get 1
            local.get 0
            local.get 20
            f64.sub
            f64.const 0x1.0b4611a626331p-32 (;=2.43084e-10;)
            f64.add
            f64.store offset=8
            i32.const -4
            local.set 3
            br 3 (;@1;)
          end
          local.get 6
          i32.const 1094263290
          i32.gt_u
          br_if 1 (;@2;)
        end
        local.get 0
        f64.const 0x1.45f306dc9c883p-1 (;=0.63662;)
        f64.mul
        f64.const 0x1.8p+52 (;=6.7554e+15;)
        f64.add
        f64.const -0x1.8p+52 (;=-6.7554e+15;)
        f64.add
        local.tee 21
        i32.trunc_sat_f64_s
        local.set 3
        block  ;; label = @3
          local.get 0
          local.get 21
          f64.const -0x1.921fb544p+0 (;=-1.5708;)
          f64.mul
          f64.add
          local.tee 20
          local.get 21
          f64.const 0x1.0b4611a626331p-34 (;=6.0771e-11;)
          f64.mul
          local.tee 22
          f64.sub
          local.tee 23
          f64.const -0x1.921fb54442d18p-1 (;=-0.785398;)
          f64.lt
          if  ;; label = @4
            local.get 3
            i32.const 1
            i32.sub
            local.set 3
            local.get 21
            f64.const -0x1p+0 (;=-1;)
            f64.add
            local.tee 21
            f64.const 0x1.0b4611a626331p-34 (;=6.0771e-11;)
            f64.mul
            local.set 22
            local.get 0
            local.get 21
            f64.const -0x1.921fb544p+0 (;=-1.5708;)
            f64.mul
            f64.add
            local.set 20
            br 1 (;@3;)
          end
          local.get 23
          f64.const 0x1.921fb54442d18p-1 (;=0.785398;)
          f64.gt
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 21
          f64.const 0x1p+0 (;=1;)
          f64.add
          local.tee 21
          f64.const 0x1.0b4611a626331p-34 (;=6.0771e-11;)
          f64.mul
          local.set 22
          local.get 0
          local.get 21
          f64.const -0x1.921fb544p+0 (;=-1.5708;)
          f64.mul
          f64.add
          local.set 20
        end
        local.get 1
        local.get 20
        local.get 22
        f64.sub
        local.tee 0
        f64.store
        block  ;; label = @3
          local.get 6
          i32.const 20
          i32.shr_u
          local.tee 2
          local.get 0
          i64.reinterpret_f64
          i64.const 52
          i64.shr_u
          i32.wrap_i64
          i32.const 2047
          i32.and
          i32.sub
          i32.const 17
          i32.lt_s
          br_if 0 (;@3;)
          local.get 1
          local.get 20
          local.get 21
          f64.const 0x1.0b4611a6p-34 (;=6.0771e-11;)
          f64.mul
          local.tee 0
          f64.sub
          local.tee 23
          local.get 21
          f64.const 0x1.3198a2e037073p-69 (;=2.02227e-21;)
          f64.mul
          local.get 20
          local.get 23
          f64.sub
          local.get 0
          f64.sub
          f64.sub
          local.tee 22
          f64.sub
          local.tee 0
          f64.store
          local.get 2
          local.get 0
          i64.reinterpret_f64
          i64.const 52
          i64.shr_u
          i32.wrap_i64
          i32.const 2047
          i32.and
          i32.sub
          i32.const 50
          i32.lt_s
          if  ;; label = @4
            local.get 23
            local.set 20
            br 1 (;@3;)
          end
          local.get 1
          local.get 23
          local.get 21
          f64.const 0x1.3198a2ep-69 (;=2.02227e-21;)
          f64.mul
          local.tee 0
          f64.sub
          local.tee 20
          local.get 21
          f64.const 0x1.b839a252049c1p-104 (;=8.47843e-32;)
          f64.mul
          local.get 23
          local.get 20
          f64.sub
          local.get 0
          f64.sub
          f64.sub
          local.tee 22
          f64.sub
          local.tee 0
          f64.store
        end
        local.get 1
        local.get 20
        local.get 0
        f64.sub
        local.get 22
        f64.sub
        f64.store offset=8
        br 1 (;@1;)
      end
      local.get 6
      i32.const 2146435072
      i32.ge_u
      if  ;; label = @2
        local.get 1
        local.get 0
        local.get 0
        f64.sub
        local.tee 0
        f64.store
        local.get 1
        local.get 0
        f64.store offset=8
        i32.const 0
        local.set 3
        br 1 (;@1;)
      end
      local.get 10
      i32.const 16
      i32.add
      local.tee 3
      i32.const 8
      i32.or
      local.set 4
      local.get 24
      i64.const 4503599627370495
      i64.and
      i64.const 4710765210229538816
      i64.or
      f64.reinterpret_i64
      local.set 0
      i32.const 1
      local.set 2
      loop  ;; label = @2
        local.get 3
        local.get 0
        i32.trunc_sat_f64_s
        f64.convert_i32_s
        local.tee 20
        f64.store
        local.get 0
        local.get 20
        f64.sub
        f64.const 0x1p+24 (;=1.67772e+07;)
        f64.mul
        local.set 0
        local.get 2
        i32.const 0
        local.set 2
        local.get 4
        local.set 3
        br_if 0 (;@2;)
      end
      local.get 10
      local.get 0
      f64.store offset=32
      i32.const 2
      local.set 3
      loop  ;; label = @2
        local.get 3
        local.tee 2
        i32.const 1
        i32.sub
        local.set 3
        local.get 10
        i32.const 16
        i32.add
        local.tee 15
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        f64.load
        f64.const 0x0p+0 (;=0;)
        f64.eq
        br_if 0 (;@2;)
      end
      block (result i32)  ;; label = @2
        i32.const 0
        local.set 4
        global.get 0
        i32.const 560
        i32.sub
        local.tee 5
        global.set 0
        local.get 6
        i32.const 20
        i32.shr_u
        i32.const 1046
        i32.sub
        local.tee 3
        i32.const 3
        i32.sub
        i32.const 24
        i32.div_s
        local.tee 8
        i32.const 0
        local.get 8
        i32.const 0
        i32.gt_s
        select
        local.tee 7
        i32.const -24
        i32.mul
        local.get 3
        i32.add
        local.set 12
        i32.const 83268
        i32.load
        local.tee 8
        local.get 2
        i32.const 1
        i32.add
        local.tee 9
        i32.const 1
        i32.sub
        local.tee 11
        i32.add
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 8
          local.get 9
          i32.add
          local.set 3
          local.get 7
          local.get 11
          i32.sub
          local.set 2
          loop  ;; label = @4
            local.get 5
            i32.const 320
            i32.add
            local.get 4
            i32.const 3
            i32.shl
            i32.add
            local.get 2
            i32.const 0
            i32.lt_s
            if (result f64)  ;; label = @5
              f64.const 0x0p+0 (;=0;)
            else
              local.get 2
              i32.const 2
              i32.shl
              i32.load offset=83280
              f64.convert_i32_s
            end
            f64.store
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 12
        i32.const 24
        i32.sub
        local.set 6
        i32.const 0
        local.set 3
        local.get 8
        i32.const 0
        local.get 8
        i32.const 0
        i32.gt_s
        select
        local.set 4
        local.get 9
        i32.const 0
        i32.le_s
        local.set 13
        loop  ;; label = @3
          block  ;; label = @4
            local.get 13
            if  ;; label = @5
              f64.const 0x0p+0 (;=0;)
              local.set 0
              br 1 (;@4;)
            end
            local.get 3
            local.get 11
            i32.add
            local.set 14
            i32.const 0
            local.set 2
            f64.const 0x0p+0 (;=0;)
            local.set 0
            loop  ;; label = @5
              local.get 15
              local.get 2
              i32.const 3
              i32.shl
              i32.add
              f64.load
              local.get 5
              i32.const 320
              i32.add
              local.get 14
              local.get 2
              i32.sub
              i32.const 3
              i32.shl
              i32.add
              f64.load
              f64.mul
              local.get 0
              f64.add
              local.set 0
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 5
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          local.get 0
          f64.store
          local.get 3
          local.get 4
          i32.eq
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          i32.eqz
          br_if 0 (;@3;)
        end
        i32.const 47
        local.get 12
        i32.sub
        local.set 17
        i32.const 48
        local.get 12
        i32.sub
        local.set 14
        local.get 7
        i32.const 2
        i32.shl
        i32.const 83280
        i32.add
        local.set 18
        local.get 12
        i32.const 25
        i32.lt_s
        local.set 16
        local.get 8
        local.set 3
        loop  ;; label = @3
          local.get 5
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          f64.load
          local.set 0
          i32.const 0
          local.set 2
          local.get 3
          local.set 4
          local.get 3
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 5
              i32.const 480
              i32.add
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              local.get 0
              f64.const 0x1p-24 (;=5.96046e-08;)
              f64.mul
              i32.trunc_sat_f64_s
              f64.convert_i32_s
              local.tee 20
              f64.const -0x1p+24 (;=-1.67772e+07;)
              f64.mul
              local.get 0
              f64.add
              i32.trunc_sat_f64_s
              i32.store
              local.get 5
              local.get 4
              i32.const 3
              i32.shl
              i32.add
              i32.const 8
              i32.sub
              f64.load
              local.get 20
              f64.add
              local.set 0
              local.get 4
              i32.const 1
              i32.sub
              local.set 4
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 3
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 0
          local.get 6
          call $fn_350
          local.tee 0
          local.get 0
          f64.const 0x1p-3 (;=0.125;)
          f64.mul
          f64.floor
          f64.const -0x1p+3 (;=-8;)
          f64.mul
          f64.add
          local.tee 0
          local.get 0
          i32.trunc_sat_f64_s
          local.tee 13
          f64.convert_i32_s
          f64.sub
          local.set 0
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  local.get 16
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.const 2
                    i32.shl
                    local.get 5
                    i32.add
                    local.tee 2
                    local.get 2
                    i32.load offset=476
                    local.tee 2
                    local.get 2
                    local.get 14
                    i32.shr_s
                    local.tee 2
                    local.get 14
                    i32.shl
                    i32.sub
                    local.tee 4
                    i32.store offset=476
                    local.get 2
                    local.get 13
                    i32.add
                    local.set 13
                    local.get 4
                    local.get 17
                    i32.shr_s
                    br 1 (;@7;)
                  end
                  local.get 6
                  br_if 1 (;@6;)
                  local.get 3
                  i32.const 2
                  i32.shl
                  local.get 5
                  i32.add
                  i32.load offset=476
                  i32.const 23
                  i32.shr_s
                end
                local.tee 11
                i32.const 0
                i32.le_s
                br_if 2 (;@4;)
                br 1 (;@5;)
              end
              i32.const 2
              local.set 11
              local.get 0
              f64.const 0x1p-1 (;=0.5;)
              f64.ge
              br_if 0 (;@5;)
              i32.const 0
              local.set 11
              br 1 (;@4;)
            end
            i32.const 0
            local.set 2
            i32.const 0
            local.set 7
            i32.const 1
            local.set 4
            local.get 3
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              loop  ;; label = @6
                local.get 5
                i32.const 480
                i32.add
                local.get 2
                i32.const 2
                i32.shl
                i32.add
                local.tee 19
                i32.load
                local.set 4
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    local.get 19
                    local.get 7
                    if (result i32)  ;; label = @9
                      i32.const 16777215
                    else
                      local.get 4
                      i32.eqz
                      br_if 1 (;@8;)
                      i32.const 16777216
                    end
                    local.get 4
                    i32.sub
                    i32.store
                    i32.const 1
                    local.set 7
                    i32.const 0
                    br 1 (;@7;)
                  end
                  i32.const 0
                  local.set 7
                  i32.const 1
                end
                local.set 4
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                local.get 3
                i32.ne
                br_if 0 (;@6;)
              end
            end
            block  ;; label = @5
              local.get 16
              br_if 0 (;@5;)
              i32.const 8388607
              local.set 2
              block  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  i32.const 1
                  i32.sub
                  br_table 1 (;@6;) 0 (;@7;) 2 (;@5;)
                end
                i32.const 4194303
                local.set 2
              end
              local.get 3
              i32.const 2
              i32.shl
              local.get 5
              i32.add
              local.tee 7
              local.get 7
              i32.load offset=476
              local.get 2
              i32.and
              i32.store offset=476
            end
            local.get 13
            i32.const 1
            i32.add
            local.set 13
            local.get 11
            i32.const 2
            i32.ne
            br_if 0 (;@4;)
            f64.const 0x1p+0 (;=1;)
            local.get 0
            f64.sub
            local.set 0
            i32.const 2
            local.set 11
            local.get 4
            br_if 0 (;@4;)
            local.get 0
            f64.const 0x1p+0 (;=1;)
            local.get 6
            call $fn_350
            f64.sub
            local.set 0
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              f64.const 0x0p+0 (;=0;)
              f64.eq
              if  ;; label = @6
                i32.const 0
                local.set 4
                local.get 3
                local.set 2
                local.get 3
                local.get 8
                i32.le_s
                br_if 2 (;@4;)
                loop  ;; label = @7
                  local.get 5
                  i32.const 480
                  i32.add
                  local.get 2
                  i32.const 1
                  i32.sub
                  local.tee 2
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.get 4
                  i32.or
                  local.set 4
                  local.get 2
                  local.get 8
                  i32.gt_s
                  br_if 0 (;@7;)
                end
                local.get 4
                i32.eqz
                br_if 2 (;@4;)
                loop  ;; label = @7
                  local.get 6
                  i32.const 24
                  i32.sub
                  local.set 6
                  local.get 5
                  i32.const 480
                  i32.add
                  local.get 3
                  i32.const 1
                  i32.sub
                  local.tee 3
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  i32.eqz
                  br_if 0 (;@7;)
                end
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 0
                i32.const 24
                local.get 12
                i32.sub
                call $fn_350
                local.tee 0
                f64.const 0x1p+24 (;=1.67772e+07;)
                f64.ge
                if  ;; label = @7
                  local.get 5
                  i32.const 480
                  i32.add
                  local.get 3
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 0
                  f64.const 0x1p-24 (;=5.96046e-08;)
                  f64.mul
                  i32.trunc_sat_f64_s
                  local.tee 2
                  f64.convert_i32_s
                  f64.const -0x1p+24 (;=-1.67772e+07;)
                  f64.mul
                  local.get 0
                  f64.add
                  i32.trunc_sat_f64_s
                  i32.store
                  local.get 3
                  i32.const 1
                  i32.add
                  local.set 3
                  local.get 12
                  local.set 6
                  br 1 (;@6;)
                end
                local.get 0
                i32.trunc_sat_f64_s
                local.set 2
              end
              local.get 5
              i32.const 480
              i32.add
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              local.get 2
              i32.store
            end
            f64.const 0x1p+0 (;=1;)
            local.get 6
            call $fn_350
            local.set 0
            local.get 3
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 3
              local.set 2
              loop  ;; label = @6
                local.get 5
                local.get 2
                local.tee 4
                i32.const 3
                i32.shl
                i32.add
                local.get 0
                local.get 5
                i32.const 480
                i32.add
                local.get 2
                i32.const 2
                i32.shl
                i32.add
                i32.load
                f64.convert_i32_s
                f64.mul
                f64.store
                local.get 2
                i32.const 1
                i32.sub
                local.set 2
                local.get 0
                f64.const 0x1p-24 (;=5.96046e-08;)
                f64.mul
                local.set 0
                local.get 4
                br_if 0 (;@6;)
              end
              i32.const 0
              local.set 7
              local.get 3
              local.set 4
              loop  ;; label = @6
                local.get 8
                local.get 7
                local.get 7
                local.get 8
                i32.gt_s
                select
                local.set 6
                local.get 5
                local.get 4
                i32.const 3
                i32.shl
                i32.add
                local.set 12
                i32.const 0
                local.set 2
                f64.const 0x0p+0 (;=0;)
                local.set 0
                loop  ;; label = @7
                  local.get 2
                  i32.const 3
                  i32.shl
                  local.tee 9
                  f64.load offset=86048
                  local.get 9
                  local.get 12
                  i32.add
                  f64.load
                  f64.mul
                  local.get 0
                  f64.add
                  local.set 0
                  local.get 2
                  local.get 6
                  i32.ne
                  local.get 2
                  i32.const 1
                  i32.add
                  local.set 2
                  br_if 0 (;@7;)
                end
                local.get 5
                i32.const 160
                i32.add
                local.get 3
                local.get 4
                i32.sub
                i32.const 3
                i32.shl
                i32.add
                local.get 0
                f64.store
                local.get 4
                i32.const 1
                i32.sub
                local.set 4
                local.get 3
                local.get 7
                i32.ne
                local.get 7
                i32.const 1
                i32.add
                local.set 7
                br_if 0 (;@6;)
              end
            end
            f64.const 0x0p+0 (;=0;)
            local.set 0
            local.get 3
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 3
              local.set 2
              loop  ;; label = @6
                local.get 2
                local.tee 4
                i32.const 1
                i32.sub
                local.set 2
                local.get 0
                local.get 5
                i32.const 160
                i32.add
                local.get 4
                i32.const 3
                i32.shl
                i32.add
                f64.load
                f64.add
                local.set 0
                local.get 4
                br_if 0 (;@6;)
              end
            end
            local.get 10
            local.get 0
            f64.neg
            local.get 0
            local.get 11
            select
            f64.store
            local.get 5
            f64.load offset=160
            local.get 0
            f64.sub
            local.set 0
            i32.const 1
            local.set 2
            local.get 3
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              loop  ;; label = @6
                local.get 0
                local.get 5
                i32.const 160
                i32.add
                local.get 2
                i32.const 3
                i32.shl
                i32.add
                f64.load
                f64.add
                local.set 0
                local.get 2
                local.get 3
                i32.ne
                local.get 2
                i32.const 1
                i32.add
                local.set 2
                br_if 0 (;@6;)
              end
            end
            local.get 10
            local.get 0
            f64.neg
            local.get 0
            local.get 11
            select
            f64.store offset=8
            local.get 5
            i32.const 560
            i32.add
            global.set 0
            local.get 13
            i32.const 7
            i32.and
            br 2 (;@2;)
          end
          i32.const 1
          local.set 2
          loop  ;; label = @4
            local.get 2
            local.tee 4
            i32.const 1
            i32.add
            local.set 2
            local.get 5
            i32.const 480
            i32.add
            local.get 8
            local.get 4
            i32.sub
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.eqz
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 4
          i32.add
          local.set 4
          loop  ;; label = @4
            local.get 5
            i32.const 320
            i32.add
            local.get 3
            local.get 9
            i32.add
            local.tee 7
            i32.const 3
            i32.shl
            i32.add
            local.get 18
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            f64.convert_i32_s
            f64.store
            i32.const 0
            local.set 2
            f64.const 0x0p+0 (;=0;)
            local.set 0
            local.get 9
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              loop  ;; label = @6
                local.get 15
                local.get 2
                i32.const 3
                i32.shl
                i32.add
                f64.load
                local.get 5
                i32.const 320
                i32.add
                local.get 7
                local.get 2
                i32.sub
                i32.const 3
                i32.shl
                i32.add
                f64.load
                f64.mul
                local.get 0
                f64.add
                local.set 0
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 5
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            local.get 0
            f64.store
            local.get 3
            local.get 4
            i32.lt_s
            br_if 0 (;@4;)
          end
          local.get 4
          local.set 3
          br 0 (;@3;)
        end
        unreachable
      end
      local.set 3
      local.get 10
      f64.load
      local.set 0
      local.get 24
      i64.const 0
      i64.lt_s
      if  ;; label = @2
        local.get 1
        local.get 0
        f64.neg
        f64.store
        local.get 1
        local.get 10
        f64.load offset=8
        f64.neg
        f64.store offset=8
        i32.const 0
        local.get 3
        i32.sub
        local.set 3
        br 1 (;@1;)
      end
      local.get 1
      local.get 0
      f64.store
      local.get 1
      local.get 10
      f64.load offset=8
      f64.store offset=8
    end
    local.get 10
    i32.const 48
    i32.add
    global.set 0
    local.get 3)
  ;; Function 561
  ;; Initial table slot: 359
  (func $fn_561 (type 12) (param f64) (result f64)
    (local f64 f64 f64 i32 i32 i64)
    local.get 0
    i64.reinterpret_f64
    local.tee 6
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.const 2147483647
    i32.and
    local.tee 4
    i32.const 1141899264
    i32.ge_u
    if  ;; label = @1
      local.get 0
      f64.const 0x1.921fb54442d18p+0 (;=1.5708;)
      local.get 0
      f64.copysign
      local.get 0
      i64.reinterpret_f64
      i64.const 9223372036854775807
      i64.and
      i64.const 9218868437227405312
      i64.gt_u
      select
      return
    end
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 4
        i32.const 1071382527
        i32.le_u
        if  ;; label = @3
          i32.const -1
          local.get 4
          i32.const 1044381696
          i32.ge_u
          br_if 1 (;@2;)
          drop
          br 2 (;@1;)
        end
        local.get 0
        f64.abs
        local.set 0
        local.get 4
        i32.const 1072889855
        i32.le_u
        if  ;; label = @3
          local.get 4
          i32.const 1072037887
          i32.le_u
          if  ;; label = @4
            local.get 0
            local.get 0
            f64.add
            f64.const -0x1p+0 (;=-1;)
            f64.add
            local.get 0
            f64.const 0x1p+1 (;=2;)
            f64.add
            f64.div
            local.set 0
            i32.const 0
            br 2 (;@2;)
          end
          local.get 0
          f64.const -0x1p+0 (;=-1;)
          f64.add
          local.get 0
          f64.const 0x1p+0 (;=1;)
          f64.add
          f64.div
          local.set 0
          i32.const 1
          br 1 (;@2;)
        end
        local.get 4
        i32.const 1073971199
        i32.le_u
        if  ;; label = @3
          local.get 0
          f64.const -0x1.8p+0 (;=-1.5;)
          f64.add
          local.get 0
          f64.const 0x1.8p+0 (;=1.5;)
          f64.mul
          f64.const 0x1p+0 (;=1;)
          f64.add
          f64.div
          local.set 0
          i32.const 2
          br 1 (;@2;)
        end
        f64.const -0x1p+0 (;=-1;)
        local.get 0
        f64.div
        local.set 0
        i32.const 3
      end
      local.get 0
      local.get 0
      f64.mul
      local.tee 2
      local.get 2
      f64.mul
      local.tee 1
      local.get 1
      local.get 1
      local.get 1
      local.get 1
      f64.const -0x1.2b4442c6a6c2fp-5 (;=-0.0365316;)
      f64.mul
      f64.const -0x1.dde2d52defd9ap-5 (;=-0.0583357;)
      f64.add
      f64.mul
      f64.const -0x1.3b0f2af749a6dp-4 (;=-0.0769188;)
      f64.add
      f64.mul
      f64.const -0x1.c71c6fe231671p-4 (;=-0.111111;)
      f64.add
      f64.mul
      f64.const -0x1.999999998ebc4p-3 (;=-0.2;)
      f64.add
      f64.mul
      local.set 3
      local.get 2
      local.get 1
      local.get 1
      local.get 1
      local.get 1
      local.get 1
      f64.const 0x1.0ad3ae322da11p-6 (;=0.0162858;)
      f64.mul
      f64.const 0x1.97b4b24760debp-5 (;=0.0497688;)
      f64.add
      f64.mul
      f64.const 0x1.10d66a0d03d51p-4 (;=0.0666107;)
      f64.add
      f64.mul
      f64.const 0x1.745cdc54c206ep-4 (;=0.0909089;)
      f64.add
      f64.mul
      f64.const 0x1.24924920083ffp-3 (;=0.142857;)
      f64.add
      f64.mul
      f64.const 0x1.555555555550dp-2 (;=0.333333;)
      f64.add
      f64.mul
      local.set 1
      local.get 4
      i32.const 1071382527
      i32.le_u
      if  ;; label = @2
        local.get 0
        local.get 0
        local.get 3
        local.get 1
        f64.add
        f64.mul
        f64.sub
        return
      end
      i32.const 3
      i32.shl
      local.tee 4
      f64.load offset=83136
      local.get 0
      local.get 3
      local.get 1
      f64.add
      f64.mul
      local.get 4
      f64.load offset=83168
      f64.sub
      local.get 0
      f64.sub
      f64.sub
      local.tee 0
      f64.neg
      local.get 0
      local.get 6
      i64.const 0
      i64.lt_s
      select
      local.set 0
    end
    local.get 0)
  ;; Function 562
  (func $fn_562 (type 4) (param i32) (result i32)
    local.get 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    i32.const 88256
    local.get 0
    i32.store
    i32.const -1)
  ;; Function 563
  (func $fn_563 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.get 1
              i32.or
              i32.const 15
              i32.and
              br_table 0 (;@5;) 4 (;@1;) 3 (;@2;) 4 (;@1;) 2 (;@3;) 4 (;@1;) 3 (;@2;) 4 (;@1;) 1 (;@4;) 4 (;@1;) 3 (;@2;) 4 (;@1;) 2 (;@3;) 4 (;@1;) 3 (;@2;) 4 (;@1;)
            end
            i32.const 86
            i32.const 87
            local.get 1
            i32.const 16
            i32.eq
            select
            return
          end
          i32.const 88
          i32.const 89
          local.get 1
          i32.const 8
          i32.eq
          select
          return
        end
        i32.const 90
        i32.const 91
        local.get 1
        i32.const 4
        i32.eq
        select
        return
      end
      i32.const 92
      i32.const 93
      local.get 1
      i32.const 2
      i32.eq
      select
      return
    end
    i32.const 94
    i32.const 95
    local.get 1
    i32.const 1
    i32.eq
    select)
  ;; Function 564
  (func $fn_564 (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 4
    i32.const 15
    i32.shr_u
    local.set 5
    local.get 4
    i32.const 8
    i32.shl
    i32.const 3840
    i32.and
    local.tee 7
    local.get 3
    i32.load8_u offset=53824
    local.tee 6
    i32.or
    local.set 3
    block (result i32)  ;; label = @1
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
                              local.get 4
                              i32.const 4
                              i32.shr_u
                              local.tee 8
                              i32.const 15
                              i32.and
                              local.tee 4
                              br_table 0 (;@13;) 0 (;@13;) 0 (;@13;) 0 (;@13;) 1 (;@12;) 2 (;@11;) 3 (;@10;) 4 (;@9;) 5 (;@8;) 6 (;@7;) 6 (;@7;) 8 (;@5;) 7 (;@6;) 9 (;@4;)
                            end
                            local.get 2
                            i32.const 2
                            i32.ne
                            local.get 4
                            i32.const 2
                            i32.lt_u
                            i32.or
                            local.get 8
                            i32.const 1
                            i32.and
                            local.get 2
                            i32.ne
                            i32.and
                            br_if 10 (;@2;)
                            local.get 1
                            local.get 5
                            i32.sub
                            local.get 3
                            i32.const 2
                            i32.shl
                            i32.load offset=40144
                            i32.const 15
                            i32.shr_u
                            i32.add
                            local.set 1
                            br 10 (;@2;)
                          end
                          local.get 1
                          local.get 5
                          i32.sub
                          local.tee 3
                          i32.const 1
                          i32.and
                          local.get 2
                          i32.const 0
                          i32.ne
                          i32.eq
                          br_if 9 (;@2;)
                          local.get 3
                          i32.const 1
                          i32.xor
                          local.get 5
                          i32.add
                          local.set 1
                          br 9 (;@2;)
                        end
                        local.get 1
                        local.get 5
                        i32.sub
                        local.tee 3
                        i32.const 1
                        i32.eq
                        if  ;; label = @11
                          i32.const 1
                          i32.const -1
                          local.get 2
                          select
                          local.get 1
                          i32.add
                          local.set 1
                          br 9 (;@2;)
                        end
                        local.get 3
                        i32.const 0
                        i32.const 2
                        local.get 2
                        select
                        i32.ne
                        br_if 8 (;@2;)
                        i32.const 2
                        i32.const -2
                        local.get 2
                        select
                        local.get 1
                        i32.add
                        local.set 1
                        br 8 (;@2;)
                      end
                      local.get 1
                      local.get 5
                      i32.sub
                      local.set 1
                      local.get 2
                      br_if 6 (;@3;)
                      local.get 0
                      i32.const 921
                      i32.store offset=4
                      local.get 0
                      local.get 1
                      local.get 3
                      i32.const 5
                      i32.shr_u
                      i32.const 126
                      i32.and
                      i32.load16_u offset=54208
                      i32.add
                      i32.store
                      i32.const 2
                      return
                    end
                    local.get 2
                    i32.const 1
                    i32.eq
                    br_if 6 (;@2;)
                    local.get 3
                    i32.const 32
                    i32.const 0
                    local.get 2
                    i32.const 2
                    i32.eq
                    select
                    i32.add
                    local.set 1
                    br 6 (;@2;)
                  end
                  local.get 2
                  i32.const 1
                  i32.eq
                  br_if 5 (;@2;)
                  local.get 3
                  i32.const 1
                  i32.shl
                  i32.load16_u offset=54208
                  local.get 2
                  i32.const 2
                  i32.eq
                  i32.add
                  local.set 1
                  br 5 (;@2;)
                end
                local.get 4
                i32.const 9
                i32.sub
                local.get 2
                i32.const 0
                i32.ne
                i32.ne
                br_if 4 (;@2;)
                local.get 3
                i32.const 1
                i32.shl
                i32.load16_u offset=54208
                local.set 1
                br 4 (;@2;)
              end
              local.get 2
              i32.eqz
              br_if 3 (;@2;)
              local.get 0
              local.get 6
              i32.const 63
              i32.and
              i32.const 1
              i32.shl
              i32.load16_u offset=54208
              i32.store offset=4
              local.get 0
              local.get 3
              i32.const 5
              i32.shr_u
              i32.const 126
              i32.and
              i32.load16_u offset=54208
              local.get 1
              local.get 5
              i32.sub
              i32.add
              i32.store
              i32.const 2
              return
            end
            local.get 2
            i32.const 1
            i32.eq
            br_if 2 (;@2;)
            local.get 0
            local.get 6
            i32.const 63
            i32.and
            i32.const 1
            i32.shl
            i32.load16_u offset=54208
            local.tee 6
            i32.store offset=4
            local.get 0
            local.get 3
            i32.const 5
            i32.shr_u
            i32.const 126
            i32.and
            i32.load16_u offset=54208
            local.get 1
            local.get 5
            i32.sub
            i32.add
            local.tee 1
            i32.store
            i32.const 2
            local.get 2
            i32.const 2
            i32.ne
            br_if 3 (;@1;)
            drop
            local.get 0
            local.get 1
            call $fn_355
            i32.store
            local.get 0
            local.get 6
            call $fn_355
            i32.store offset=4
            i32.const 2
            return
          end
          local.get 2
          i32.const 1
          i32.eq
          br_if 1 (;@2;)
          local.get 0
          local.get 7
          i32.const 7
          i32.shr_u
          i32.load16_u offset=54208
          local.tee 1
          i32.store
          local.get 0
          local.get 6
          i32.const 15
          i32.and
          i32.const 1
          i32.shl
          i32.load16_u offset=54208
          local.tee 3
          i32.store offset=8
          local.get 0
          local.get 6
          i32.const 3
          i32.shr_u
          i32.const 30
          i32.and
          i32.load16_u offset=54208
          local.tee 5
          i32.store offset=4
          i32.const 3
          local.get 2
          i32.const 2
          i32.ne
          br_if 2 (;@1;)
          drop
          local.get 0
          local.get 1
          call $fn_355
          i32.store
          local.get 0
          local.get 5
          call $fn_355
          i32.store offset=4
          local.get 0
          local.get 3
          call $fn_355
          i32.store offset=8
          i32.const 3
          return
        end
        local.get 1
        local.get 6
        i32.const 63
        i32.and
        i32.const 1
        i32.shl
        i32.load16_u offset=54208
        i32.add
        local.set 1
      end
      local.get 0
      local.get 1
      i32.store
      i32.const 1
    end)
  ;; Function 565
  (func $fn_565 (type 4) (param i32) (result i32)
    (local i32)
    i32.const 1
    local.set 1
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.const 10
          i32.sub
          br_table 2 (;@1;) 1 (;@2;) 1 (;@2;) 2 (;@1;) 0 (;@3;)
        end
        local.get 0
        i32.const 8232
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 8233
      i32.eq
      local.set 1
    end
    local.get 1)
  ;; Function 566
  (func $fn_566 (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      local.tee 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 2
      i32.shl
      local.set 9
      local.get 0
      i32.load offset=32
      local.get 3
      i32.const 32
      local.get 0
      i32.load offset=28
      i32.sub
      i32.shr_u
      local.tee 6
      i32.const 2
      i32.shl
      i32.add
      local.set 5
      loop  ;; label = @2
        local.get 5
        i32.load
        local.tee 5
        i32.eqz
        br_if 1 (;@1;)
        local.get 5
        i32.load offset=4
        local.get 3
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=8
        local.get 1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        i32.const 12
        i32.add
        local.get 2
        local.get 9
        call $fn_125
        br_if 0 (;@2;)
      end
      i32.const 1
      return
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=24
        local.get 8
        i32.const 1
        i32.add
        i32.lt_u
        if  ;; label = @3
          i32.const 0
          local.set 6
          local.get 0
          i32.load offset=12
          i32.load offset=16
          local.tee 7
          i32.const 16
          i32.add
          i32.const 0
          i32.const 8
          i32.const 3
          local.get 0
          i32.load offset=28
          local.tee 4
          local.get 4
          i32.const 3
          i32.le_s
          select
          local.tee 4
          i32.shl
          local.tee 5
          local.get 7
          i32.load offset=8
          call_indirect (type 1)
          local.tee 7
          i32.eqz
          br_if 2 (;@1;)
          local.get 5
          if  ;; label = @4
            local.get 7
            i32.const 0
            local.get 5
            memory.fill
          end
          i32.const 2
          local.get 4
          i32.shl
          local.set 9
          local.get 4
          i32.const 1
          i32.add
          local.set 10
          i32.const 31
          local.get 4
          i32.sub
          local.set 8
          local.get 0
          i32.load offset=24
          local.set 11
          loop  ;; label = @4
            local.get 6
            local.get 11
            i32.eq
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=32
              local.get 6
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.set 5
              loop  ;; label = @6
                local.get 5
                if  ;; label = @7
                  local.get 5
                  i32.load
                  local.get 5
                  local.get 7
                  local.get 5
                  i32.load offset=4
                  local.get 8
                  i32.shr_u
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 12
                  i32.load
                  i32.store
                  local.get 12
                  local.get 5
                  i32.store
                  local.set 5
                  br 1 (;@6;)
                end
              end
              local.get 6
              i32.const 1
              i32.add
              local.set 6
              br 1 (;@4;)
            end
          end
          local.get 0
          i32.load offset=12
          i32.load offset=16
          local.tee 4
          i32.const 16
          i32.add
          local.get 0
          i32.load offset=32
          i32.const 0
          local.get 4
          i32.load offset=8
          call_indirect (type 1)
          drop
          local.get 0
          local.get 7
          i32.store offset=32
          local.get 0
          local.get 9
          i32.store offset=24
          local.get 0
          local.get 10
          i32.store offset=28
          local.get 3
          local.get 8
          i32.shr_u
          local.set 6
        end
        local.get 0
        i32.load offset=12
        i32.load offset=16
        local.tee 4
        i32.const 16
        i32.add
        i32.const 0
        local.get 1
        i32.const 2
        i32.shl
        local.tee 5
        i32.const 12
        i32.add
        local.get 4
        i32.load offset=8
        call_indirect (type 1)
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 4
        local.get 0
        i32.load offset=32
        local.get 6
        i32.const 2
        i32.shl
        i32.add
        local.tee 6
        i32.load
        i32.store
        local.get 6
        local.get 4
        i32.store
        i32.const 1
        local.set 7
        local.get 0
        local.get 0
        i32.load offset=20
        i32.const 1
        i32.add
        i32.store offset=20
        local.get 4
        local.get 1
        i32.store offset=8
        local.get 4
        local.get 3
        i32.store offset=4
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 12
        i32.add
        local.get 2
        local.get 5
        memory.copy
      end
      local.get 7
      return
    end
    i32.const -1)
  ;; Function 567
  (func $fn_567 (type 6) (param i32 i32 i32)
    local.get 0
    local.get 1
    call $fn_21
    local.get 0
    local.get 2
    i32.const 65535
    i32.and
    call $via_QTS_bjson_encode_26)
  ;; Function 568
  (func $fn_568 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      local.get 2
      call $fn_804
      if  ;; label = @2
        i32.const -1
        local.set 4
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=20
      local.tee 4
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 4
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=76
      local.set 0
      local.get 3
      local.get 4
      i32.store offset=32
      local.get 3
      i32.const 42
      i32.store offset=28
      local.get 3
      local.get 0
      i32.store offset=24
      i32.const 0
      local.set 4
      local.get 3
      i32.const 0
      i32.store offset=20
      local.get 3
      i64.const 0
      i64.store offset=12 align=4
      local.get 3
      local.get 1
      i32.load offset=24
      local.tee 9
      i32.store offset=36
      local.get 3
      local.get 1
      i32.load offset=28
      i32.store offset=40
      local.get 3
      local.get 1
      i32.load offset=32
      local.tee 10
      i32.store offset=44
      local.get 1
      i64.const 0
      i64.store offset=28 align=4
      local.get 1
      i64.const 0
      i64.store offset=20 align=4
      loop  ;; label = @2
        block  ;; label = @3
          local.get 5
          local.get 9
          i32.ne
          if  ;; label = @4
            local.get 10
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            local.set 6
            loop  ;; label = @5
              local.get 6
              i32.load
              local.tee 6
              i32.eqz
              br_if 2 (;@3;)
              local.get 6
              i32.const 12
              i32.add
              local.set 7
              local.get 6
              i32.load offset=8
              local.set 8
              i32.const 0
              local.set 0
              loop  ;; label = @6
                local.get 0
                local.get 8
                i32.eq
                i32.eqz
                if  ;; label = @7
                  local.get 7
                  local.get 0
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 11
                  local.get 11
                  i32.load
                  local.get 2
                  call $fn_165
                  i32.store
                  local.get 0
                  i32.const 1
                  i32.add
                  local.set 0
                  br 1 (;@6;)
                end
              end
              local.get 1
              local.get 8
              local.get 7
              call $fn_204
              i32.eqz
              br_if 0 (;@5;)
            end
            i32.const -1
            local.set 4
          end
          local.get 3
          i32.const 12
          i32.add
          call $fn_121
          br 2 (;@1;)
        end
        local.get 5
        i32.const 1
        i32.add
        local.set 5
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0
    local.get 4)
  ;; Function 569
  (func $fn_569 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    i32.const -1
    local.set 5
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.load offset=8
      local.get 1
      i32.load
      local.get 2
      call $fn_570
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.const 1
              i32.sub
              br_table 1 (;@4;) 2 (;@3;) 1 (;@4;) 0 (;@5;)
            end
            local.get 1
            i32.load offset=20
            i32.eqz
            br_if 2 (;@2;)
            loop  ;; label = @5
              local.get 3
              local.get 1
              i32.load offset=24
              i32.ge_u
              br_if 3 (;@2;)
              local.get 1
              i32.load offset=32
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              local.set 2
              loop  ;; label = @6
                local.get 2
                i32.load
                local.tee 2
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  i32.load offset=8
                  local.get 2
                  i32.const 12
                  i32.add
                  local.get 2
                  i32.load offset=4
                  i32.const 1
                  call $fn_566
                  i32.const 0
                  i32.ge_s
                  br_if 1 (;@6;)
                  br 6 (;@1;)
                end
              end
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              br 0 (;@5;)
            end
            unreachable
          end
          i32.const 0
          local.set 5
          local.get 2
          i32.const 3
          i32.eq
          local.set 7
          loop  ;; label = @4
            local.get 4
            local.get 0
            i32.load offset=24
            i32.ge_u
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=32
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            local.set 3
            loop  ;; label = @5
              local.get 3
              i32.load
              local.tee 2
              if  ;; label = @6
                local.get 1
                local.get 2
                i32.load offset=8
                local.get 2
                i32.const 12
                i32.add
                local.get 2
                i32.load offset=4
                i32.const 0
                call $fn_566
                local.tee 6
                i32.eqz
                local.get 6
                local.get 7
                select
                if  ;; label = @7
                  local.get 2
                  local.set 3
                  br 2 (;@5;)
                else
                  local.get 3
                  local.get 2
                  i32.load
                  i32.store
                  local.get 0
                  local.get 0
                  i32.load offset=20
                  i32.const 1
                  i32.sub
                  i32.store offset=20
                  local.get 0
                  i32.load offset=12
                  i32.load offset=16
                  local.tee 6
                  i32.const 16
                  i32.add
                  local.get 2
                  i32.const 0
                  local.get 6
                  i32.load offset=8
                  call_indirect (type 1)
                  drop
                  br 2 (;@5;)
                end
                unreachable
              end
            end
            local.get 4
            i32.const 1
            i32.add
            local.set 4
            br 0 (;@4;)
          end
          unreachable
        end
        call $fn_46
        unreachable
      end
      i32.const 0
      local.set 5
    end
    local.get 5)
  ;; Function 570
  (func $fn_570 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=8
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    i32.load
    local.set 5
    local.get 0
    i64.const 0
    i64.store align=4
    local.get 0
    i32.load offset=16
    local.set 6
    local.get 0
    i32.load offset=12
    local.get 0
    local.get 4
    local.get 5
    local.get 1
    local.get 2
    local.get 3
    call $fn_258
    local.set 0
    local.get 4
    i32.const 0
    local.get 6
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 571
  (func $fn_571 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=76
        local.tee 4
        i32.load offset=16
        i32.load offset=128
        local.get 3
        i32.gt_u
        if  ;; label = @3
          local.get 0
          i32.const 4474
          i32.const 0
          call $fn_52
          br 1 (;@2;)
        end
        local.get 1
        i64.const 0
        i64.store offset=20 align=4
        local.get 1
        i32.const 42
        i32.store offset=16
        local.get 1
        local.get 4
        i32.store offset=12
        local.get 1
        i32.const 0
        i32.store offset=8
        local.get 1
        i64.const 0
        i64.store align=4
        local.get 1
        i64.const 0
        i64.store offset=28 align=4
        local.get 3
        local.get 2
        i32.load
        local.tee 4
        i32.const 1
        i32.add
        local.tee 6
        i32.store offset=60
        local.get 4
        i32.load8_u offset=1
        local.tee 9
        i32.const 94
        i32.eq
        if  ;; label = @3
          local.get 3
          local.get 4
          i32.const 2
          i32.add
          local.tee 6
          i32.store offset=60
        end
        i32.const 1
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 6
                              i32.load8_u
                              i32.const 91
                              i32.sub
                              br_table 0 (;@13;) 1 (;@12;) 2 (;@11;) 1 (;@12;)
                            end
                            local.get 0
                            i32.load offset=44
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            local.get 3
                            i32.const 24
                            i32.add
                            local.get 3
                            i32.const 60
                            i32.add
                            call $fn_571
                            br_if 9 (;@3;)
                            br 4 (;@8;)
                          end
                          local.get 0
                          local.get 3
                          i32.const 24
                          i32.add
                          local.get 3
                          i32.const 60
                          i32.add
                          i32.const 1
                          call $fn_357
                          local.tee 7
                          i32.const 0
                          i32.lt_s
                          br_if 8 (;@3;)
                          local.get 3
                          i32.load offset=60
                          local.tee 6
                          i32.load8_u
                          i32.const 45
                          i32.ne
                          br_if 1 (;@10;)
                          local.get 6
                          i32.load8_u offset=1
                          local.tee 5
                          i32.const 93
                          i32.eq
                          br_if 1 (;@10;)
                          local.get 3
                          local.get 6
                          i32.const 1
                          i32.add
                          i32.store offset=20
                          local.get 5
                          i32.const 45
                          i32.eq
                          if  ;; label = @12
                            i32.const 1
                            local.get 4
                            local.get 0
                            i32.load offset=44
                            i32.const 0
                            i32.ne
                            i32.and
                            br_if 3 (;@9;)
                            drop
                          end
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 7
                              i32.const 1073741824
                              i32.ge_u
                              if  ;; label = @14
                                local.get 4
                                local.get 0
                                i32.load offset=40
                                i32.eqz
                                br_if 5 (;@9;)
                                drop
                                local.get 3
                                i32.const 24
                                i32.add
                                call $fn_121
                                br 1 (;@13;)
                              end
                              local.get 0
                              local.get 3
                              i32.const 24
                              i32.add
                              local.tee 8
                              local.get 3
                              i32.const 20
                              i32.add
                              i32.const 1
                              call $fn_357
                              local.tee 5
                              i32.const 0
                              i32.lt_s
                              br_if 10 (;@3;)
                              local.get 5
                              i32.const 1073741824
                              i32.ge_u
                              if  ;; label = @14
                                local.get 8
                                call $fn_121
                                local.get 4
                                local.get 0
                                i32.load offset=40
                                i32.eqz
                                br_if 5 (;@9;)
                                drop
                                br 1 (;@13;)
                              end
                              local.get 3
                              local.get 3
                              i32.load offset=20
                              local.tee 6
                              i32.store offset=60
                              local.get 5
                              local.get 7
                              i32.ge_u
                              br_if 1 (;@12;)
                            end
                            local.get 0
                            i32.const 15890
                            i32.const 0
                            call $fn_52
                            br 9 (;@3;)
                          end
                          block  ;; label = @12
                            local.get 0
                            i32.load offset=48
                            if  ;; label = @13
                              local.get 0
                              i32.load offset=76
                              local.set 4
                              local.get 3
                              i32.const 42
                              i32.store offset=16
                              local.get 3
                              local.get 4
                              i32.store offset=12
                              local.get 3
                              i32.const 0
                              i32.store offset=8
                              local.get 3
                              i64.const 0
                              i64.store align=4
                              local.get 3
                              i32.const 2
                              call $fn_291
                              local.set 8
                              local.get 3
                              i32.load offset=8
                              local.set 4
                              block  ;; label = @14
                                local.get 8
                                br_if 0 (;@14;)
                                local.get 4
                                local.get 3
                                i32.load
                                local.tee 8
                                i32.const 2
                                i32.shl
                                i32.add
                                local.tee 4
                                local.get 7
                                i32.store
                                local.get 3
                                local.get 8
                                i32.const 2
                                i32.add
                                i32.store
                                local.get 4
                                local.get 5
                                i32.const 1
                                i32.add
                                i32.store offset=4
                                local.get 3
                                local.get 0
                                i32.load offset=40
                                call $fn_804
                                local.get 3
                                i32.load offset=8
                                local.set 4
                                br_if 0 (;@14;)
                                local.get 1
                                local.get 4
                                local.get 3
                                i32.load
                                i32.const 0
                                call $fn_570
                                br_if 0 (;@14;)
                                local.get 3
                                i32.load offset=12
                                local.get 4
                                i32.const 0
                                local.get 3
                                i32.load offset=16
                                call_indirect (type 1)
                                drop
                                br 2 (;@12;)
                              end
                              local.get 3
                              i32.load offset=12
                              local.get 4
                              i32.const 0
                              local.get 3
                              i32.load offset=16
                              call_indirect (type 1)
                              drop
                              br 7 (;@6;)
                            end
                            local.get 1
                            local.get 7
                            local.get 5
                            call $fn_442
                            br_if 6 (;@6;)
                          end
                          i32.const 0
                          local.set 5
                          br 4 (;@7;)
                        end
                        local.get 2
                        local.get 6
                        i32.const 1
                        i32.add
                        i32.store
                        i32.const 0
                        local.set 6
                        local.get 9
                        i32.const 94
                        i32.ne
                        br_if 9 (;@1;)
                        local.get 1
                        i32.load offset=20
                        if  ;; label = @11
                          local.get 0
                          i32.const 16275
                          i32.const 0
                          call $fn_52
                          br 8 (;@3;)
                        end
                        local.get 1
                        call $fn_259
                        i32.eqz
                        br_if 9 (;@1;)
                        br 4 (;@6;)
                      end
                      local.get 4
                    end
                    local.set 5
                    local.get 7
                    i32.const 1073741824
                    i32.ge_u
                    if  ;; label = @9
                      local.get 5
                      local.set 4
                      br 1 (;@8;)
                    end
                    local.get 0
                    i32.load offset=48
                    if  ;; label = @9
                      local.get 7
                      local.get 0
                      i32.load offset=40
                      call $fn_165
                      local.set 7
                    end
                    local.get 1
                    local.get 7
                    local.get 7
                    call $fn_442
                    br_if 2 (;@6;)
                    br 1 (;@7;)
                  end
                  local.get 1
                  local.get 3
                  i32.const 24
                  i32.add
                  local.tee 7
                  i32.const 0
                  call $fn_569
                  local.get 7
                  call $fn_121
                  br_if 1 (;@6;)
                  local.get 3
                  i32.load offset=60
                  local.set 6
                  local.get 4
                  local.set 5
                end
                i32.const 0
                local.set 4
                local.get 5
                i32.eqz
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=44
                i32.eqz
                br_if 1 (;@5;)
                local.get 6
                i32.load8_u
                local.tee 5
                i32.const 45
                i32.ne
                if  ;; label = @7
                  local.get 5
                  i32.const 38
                  i32.ne
                  br_if 2 (;@5;)
                  local.get 6
                  i32.load8_u offset=1
                  i32.const 38
                  i32.ne
                  br_if 2 (;@5;)
                  local.get 6
                  i32.load8_u offset=2
                  i32.const 38
                  i32.eq
                  br_if 2 (;@5;)
                  loop  ;; label = @8
                    local.get 3
                    i32.load offset=60
                    local.tee 6
                    i32.load8_u
                    local.tee 5
                    i32.const 38
                    i32.ne
                    if  ;; label = @9
                      i32.const 0
                      local.set 4
                      local.get 5
                      i32.const 93
                      i32.eq
                      br_if 4 (;@5;)
                      br 5 (;@4;)
                    end
                    local.get 6
                    i32.load8_u offset=1
                    i32.const 38
                    i32.ne
                    br_if 4 (;@4;)
                    local.get 6
                    i32.load8_u offset=2
                    i32.const 38
                    i32.eq
                    br_if 4 (;@4;)
                    local.get 3
                    local.get 6
                    i32.const 2
                    i32.add
                    i32.store offset=60
                    local.get 0
                    local.get 3
                    i32.const 24
                    i32.add
                    local.tee 5
                    local.get 3
                    i32.const 60
                    i32.add
                    call $fn_803
                    br_if 5 (;@3;)
                    local.get 1
                    local.get 5
                    i32.const 1
                    call $fn_569
                    local.get 5
                    call $fn_121
                    i32.eqz
                    br_if 0 (;@8;)
                  end
                  br 1 (;@6;)
                end
                local.get 6
                i32.load8_u offset=1
                i32.const 45
                i32.ne
                br_if 1 (;@5;)
                loop  ;; label = @7
                  local.get 3
                  i32.load offset=60
                  local.tee 6
                  i32.load8_u
                  local.tee 5
                  i32.const 45
                  i32.ne
                  if  ;; label = @8
                    i32.const 0
                    local.set 4
                    local.get 5
                    i32.const 93
                    i32.eq
                    br_if 3 (;@5;)
                    br 4 (;@4;)
                  end
                  local.get 6
                  i32.load8_u offset=1
                  i32.const 45
                  i32.ne
                  br_if 3 (;@4;)
                  local.get 3
                  local.get 6
                  i32.const 2
                  i32.add
                  i32.store offset=60
                  local.get 0
                  local.get 3
                  i32.const 24
                  i32.add
                  local.tee 5
                  local.get 3
                  i32.const 60
                  i32.add
                  call $fn_803
                  br_if 4 (;@3;)
                  local.get 1
                  local.get 5
                  i32.const 3
                  call $fn_569
                  local.get 5
                  call $fn_121
                  i32.eqz
                  br_if 0 (;@7;)
                end
              end
            end
            local.get 0
            call $fn_233
            br 1 (;@3;)
          end
          local.get 0
          i32.const 11299
          i32.const 0
          call $fn_52
        end
        local.get 1
        call $fn_121
      end
      i32.const -1
      local.set 6
    end
    local.get 3
    i32.const -64
    i32.sub
    global.set 0
    local.get 6)
  ;; Function 572
  (func $fn_572 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=32
    local.set 4
    i32.const 1
    local.set 7
    loop  ;; label = @1
      local.get 6
      local.get 4
      i32.store offset=140
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=28
          local.tee 8
          local.get 4
          i32.le_u
          if  ;; label = @4
            local.get 7
            local.set 5
            br 1 (;@3;)
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  i32.load8_u
                  local.tee 5
                  i32.const 91
                  i32.sub
                  br_table 1 (;@6;) 2 (;@5;) 0 (;@7;)
                end
                local.get 5
                i32.const 40
                i32.ne
                br_if 4 (;@2;)
                local.get 4
                i32.load8_u offset=1
                i32.const 63
                i32.ne
                br_if 2 (;@4;)
                local.get 4
                i32.load8_u offset=2
                i32.const 60
                i32.ne
                br_if 4 (;@2;)
                local.get 4
                i32.load8_u offset=3
                local.tee 5
                i32.const 33
                i32.eq
                local.get 5
                i32.const 61
                i32.eq
                i32.or
                br_if 4 (;@2;)
                local.get 1
                i32.const 1
                i32.store
                block  ;; label = @7
                  local.get 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 6
                  local.get 4
                  i32.const 3
                  i32.add
                  i32.store offset=140
                  local.get 6
                  local.get 6
                  i32.const 140
                  i32.add
                  call $fn_574
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 6
                    local.tee 5
                    i32.load8_u
                    local.tee 8
                    i32.eqz
                    local.get 8
                    local.get 2
                    local.tee 4
                    i32.load8_u
                    local.tee 9
                    i32.ne
                    i32.or
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      local.get 4
                      i32.load8_u offset=1
                      local.set 9
                      local.get 5
                      i32.load8_u offset=1
                      local.tee 8
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 4
                      i32.const 1
                      i32.add
                      local.set 4
                      local.get 5
                      i32.const 1
                      i32.add
                      local.set 5
                      local.get 8
                      local.get 9
                      i32.eq
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 8
                  local.get 9
                  i32.sub
                  br_if 0 (;@7;)
                  local.get 3
                  if  ;; label = @8
                    local.get 0
                    local.get 7
                    i32.const 255
                    i32.and
                    call $fn_21
                  end
                  local.get 10
                  i32.const 1
                  i32.add
                  local.set 10
                end
                local.get 7
                i32.const 1
                i32.add
                local.set 5
                local.get 7
                i32.const 253
                i32.gt_s
                br_if 3 (;@3;)
                local.get 6
                i32.load offset=140
                local.set 4
                local.get 5
                local.set 7
                br 4 (;@2;)
              end
              loop  ;; label = @6
                local.get 6
                local.get 4
                local.tee 5
                i32.const 1
                i32.add
                local.tee 4
                i32.store offset=140
                local.get 4
                local.get 8
                i32.ge_u
                br_if 4 (;@2;)
                block  ;; label = @7
                  local.get 4
                  i32.load8_u
                  i32.const 92
                  i32.sub
                  br_table 0 (;@7;) 5 (;@2;) 1 (;@6;)
                end
                local.get 6
                local.get 5
                i32.const 2
                i32.add
                local.tee 4
                i32.store offset=140
                br 0 (;@6;)
              end
              unreachable
            end
            local.get 6
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            i32.store offset=140
            br 2 (;@2;)
          end
          local.get 7
          i32.const 253
          i32.gt_s
          local.get 7
          i32.const 1
          i32.add
          local.tee 5
          local.set 7
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 6
        i32.const 144
        i32.add
        global.set 0
        local.get 10
        local.get 5
        local.get 2
        select
        return
      end
      local.get 4
      i32.const 1
      i32.add
      local.set 4
      br 0 (;@1;)
    end
    unreachable)
  ;; Function 573
  (func $fn_573 (type 4) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=72
    local.tee 1
    i32.const 0
    i32.lt_s
    if (result i32)  ;; label = @1
      local.get 0
      call $fn_809
      drop
      local.get 0
      i32.load offset=72
    else
      local.get 1
    end)
  ;; Function 574
  (func $fn_574 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    i32.load
    local.tee 5
    i32.store offset=12
    local.get 0
    local.set 4
    block (result i32)  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            block (result i32)  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 5
                      i32.load8_u
                      local.tee 2
                      i32.const 92
                      i32.ne
                      if  ;; label = @10
                        local.get 2
                        i32.const 62
                        i32.ne
                        br_if 1 (;@9;)
                        local.get 0
                        local.get 4
                        i32.eq
                        br_if 7 (;@3;)
                        local.get 4
                        i32.const 0
                        i32.store8
                        local.get 1
                        local.get 3
                        i32.load offset=12
                        i32.const 1
                        i32.add
                        i32.store
                        i32.const 0
                        br 9 (;@1;)
                      end
                      local.get 3
                      local.get 5
                      i32.const 1
                      i32.add
                      i32.store offset=12
                      local.get 5
                      i32.load8_u offset=1
                      i32.const 117
                      i32.eq
                      br_if 1 (;@8;)
                      br 6 (;@3;)
                    end
                    local.get 2
                    i32.extend8_s
                    i32.const 0
                    i32.ge_s
                    br_if 2 (;@6;)
                    local.get 5
                    i32.const 6
                    local.get 3
                    i32.const 12
                    i32.add
                    call $fn_77
                    local.tee 2
                    i32.const -1024
                    i32.and
                    i32.const 55296
                    i32.ne
                    br_if 1 (;@7;)
                    local.get 3
                    i32.load offset=12
                    i32.const 6
                    local.get 3
                    i32.const 8
                    i32.add
                    call $fn_77
                    local.tee 5
                    i32.const -1024
                    i32.and
                    i32.const 56320
                    i32.ne
                    br_if 4 (;@4;)
                    local.get 2
                    i32.const 10
                    i32.shl
                    local.get 5
                    i32.add
                    i32.const 56613888
                    i32.sub
                    local.set 2
                    local.get 3
                    i32.load offset=8
                    br 3 (;@5;)
                  end
                  local.get 3
                  i32.const 12
                  i32.add
                  i32.const 2
                  call $via_QTS_Eval_232
                  local.set 2
                end
                local.get 2
                i32.const 1114111
                i32.gt_u
                br_if 3 (;@3;)
                br 2 (;@4;)
              end
              local.get 5
              i32.const 1
              i32.add
            end
            i32.store offset=12
          end
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  local.get 4
                  i32.eq
                  if  ;; label = @8
                    block (result i32)  ;; label = @9
                      local.get 2
                      i32.const 127
                      i32.le_u
                      if  ;; label = @10
                        local.get 2
                        i32.load8_u offset=53376
                        i32.const 60
                        i32.and
                        br 1 (;@9;)
                      end
                      local.get 2
                      call $via_QTS_Eval_591
                    end
                    i32.eqz
                    br_if 5 (;@3;)
                    br 1 (;@7;)
                  end
                  block (result i32)  ;; label = @8
                    local.get 2
                    i32.const 127
                    i32.le_u
                    if  ;; label = @9
                      local.get 2
                      i32.load8_u offset=53376
                      i32.const 62
                      i32.and
                      br 1 (;@8;)
                    end
                    local.get 2
                    i32.const 2097150
                    i32.and
                    i32.const 8204
                    i32.eq
                    br_if 2 (;@6;)
                    local.get 2
                    call $via_QTS_Eval_854
                  end
                  i32.eqz
                  br_if 4 (;@3;)
                end
                local.get 4
                local.get 0
                i32.sub
                i32.const 121
                i32.gt_s
                br_if 3 (;@3;)
                local.get 2
                i32.const 127
                i32.gt_u
                br_if 1 (;@5;)
                local.get 4
                local.get 2
                i32.store8
                local.get 4
                i32.const 1
                i32.add
                br 2 (;@4;)
              end
              local.get 4
              local.get 0
              i32.sub
              i32.const 121
              i32.gt_s
              br_if 2 (;@3;)
            end
            local.get 4
            local.get 2
            call $fn_431
            local.get 4
            i32.add
          end
          local.set 4
          local.get 3
          i32.load offset=12
          local.set 5
          br 1 (;@2;)
        end
      end
      i32.const -1
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 575
  (func $fn_575 (type 48) (param i32 i64 i32 i32)
    (local i32 i64)
    i32.const -1
    local.get 2
    i32.shl
    i32.const -1
    i32.xor
    local.set 4
    local.get 2
    i64.extend_i32_u
    local.set 5
    loop  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.const 1
        i32.sub
        local.tee 3
        i32.add
        local.get 1
        i32.wrap_i64
        local.get 4
        i32.and
        local.tee 2
        i32.const 48
        i32.or
        local.get 2
        i32.const 87
        i32.add
        local.get 2
        i32.const 10
        i32.lt_u
        select
        i32.store8
        local.get 1
        local.get 5
        i64.shr_u
        local.set 1
        br 1 (;@1;)
      end
    end)
  ;; Function 576
  (func $fn_576 (type 6) (param i32 i32 i32)
    loop  ;; label = @1
      local.get 2
      i32.const 1
      i32.sub
      local.tee 2
      i32.const 0
      i32.lt_s
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.add
        local.get 1
        local.get 1
        i32.const 10
        i32.div_u
        local.tee 1
        i32.const 246
        i32.mul
        i32.add
        i32.const 48
        i32.or
        i32.store8
        br 1 (;@1;)
      end
    end)
  ;; Function 577
  ;; Direct call path from QTS_bjson_decode
  (func $via_QTS_bjson_decode_577 (type 1) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 2
    if  ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=8
      local.tee 3
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 0
        call $via_QTS_bjson_decode_205
        i32.const -1
        return
      end
      local.get 2
      if  ;; label = @2
        local.get 1
        local.get 3
        local.get 2
        memory.copy
      end
      local.get 0
      local.get 0
      i32.load offset=8
      local.get 2
      i32.add
      i32.store offset=8
    end
    i32.const 0)
  ;; Function 578
  (func $fn_578 (type 0) (param i32 i32)
    (local f64)
    local.get 0
    i32.load offset=8
    i32.const 1073741823
    i32.le_u
    if  ;; label = @1
      local.get 1
      local.get 1
      f64.load offset=8
      f64.const 0x1p+0 (;=1;)
      local.get 0
      i32.load
      f64.convert_i32_s
      local.tee 2
      f64.div
      f64.add
      f64.store offset=8
      local.get 1
      local.get 1
      f64.load offset=16
      local.get 0
      i32.load offset=4
      local.tee 0
      i32.const 31
      i32.shr_s
      local.get 0
      i32.const 2147483647
      i32.and
      local.get 0
      i32.const 31
      i32.shr_u
      i32.shl
      i32.add
      i32.const 17
      i32.add
      f64.convert_i32_u
      local.get 2
      f64.div
      f64.add
      f64.store offset=16
    end)
  ;; Function 579
  ;; Direct callers in the API: QTS_GetArrayBuffer, QTS_GetArrayBufferLength, QTS_bjson_decode
  (func $fn_579 (type 14) (param i32 i32 i64) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      local.get 2
      call $fn_485
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.load8_u offset=8
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        call $fn_131
      end
      local.get 1
      i32.const 0
      i32.store
      i32.const 0
      return
    end
    local.get 1
    local.get 3
    i32.load
    i32.store
    local.get 3
    i32.load offset=12)
  ;; Function 580
  (func $fn_580 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 16
    i32.add
    local.set 4
    loop  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.gt_s
        if (result i32)  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 0
            i32.load offset=4
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 4
              local.get 1
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              br 1 (;@4;)
            end
            local.get 1
            local.get 4
            i32.add
            i32.load8_u
          end
          call $fn_235
          local.tee 5
          i32.const 0
          i32.ge_s
          br_if 1 (;@2;)
          i32.const -1
        else
          local.get 3
        end
        return
      end
      local.get 2
      i32.const 1
      i32.sub
      local.set 2
      local.get 1
      i32.const 1
      i32.add
      local.set 1
      local.get 5
      local.get 3
      i32.const 4
      i32.shl
      i32.or
      local.set 3
      br 0 (;@1;)
    end
    unreachable)
  ;; Function 581
  (func $fn_581 (type 0) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.const 5
    local.get 1
    i32.const 0
    call $fn_551
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 582
  (func $fn_582 (type 24) (param i32 i32 i64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i64.const -4294967296
              i64.and
              i64.const -30064771072
              i64.ne
              if  ;; label = @6
                local.get 0
                local.get 2
                call $fn_40
                local.tee 2
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                br_if 2 (;@4;)
                local.get 2
                i32.wrap_i64
                local.set 4
                br 1 (;@5;)
              end
              local.get 2
              i32.wrap_i64
              local.tee 4
              local.get 4
              i32.load
              i32.const 1
              i32.add
              i32.store
            end
            local.get 4
            i32.const 16
            i32.add
            local.set 8
            local.get 4
            i32.load offset=4
            local.tee 6
            i32.const 2147483647
            i32.and
            local.set 7
            i32.const 0
            local.set 4
            block  ;; label = @5
              local.get 6
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                i32.const 0
                local.set 3
                loop  ;; label = @7
                  local.get 4
                  local.get 7
                  i32.eq
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    local.get 4
                    local.get 8
                    i32.add
                    i32.load8_u
                    i32.const 7
                    i32.shr_u
                    i32.add
                    local.set 3
                    local.get 4
                    i32.const 1
                    i32.add
                    local.set 4
                    br 1 (;@7;)
                  end
                end
                local.get 3
                i32.eqz
                if  ;; label = @7
                  local.get 8
                  local.set 4
                  local.get 1
                  br_if 4 (;@3;)
                  br 6 (;@1;)
                end
                local.get 0
                local.get 3
                local.get 7
                i32.add
                i32.const 0
                call $fn_224
                local.tee 9
                i32.eqz
                br_if 2 (;@4;)
                local.get 9
                i32.const 16
                i32.add
                local.set 4
                i32.const 0
                local.set 3
                loop  ;; label = @7
                  local.get 3
                  local.get 7
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 3
                  local.get 8
                  i32.add
                  i32.load8_s
                  local.tee 5
                  i32.const 0
                  i32.ge_s
                  if (result i32)  ;; label = @8
                    local.get 4
                    i32.const 1
                    i32.add
                  else
                    local.get 4
                    local.get 5
                    i32.const 191
                    i32.and
                    i32.store8 offset=1
                    local.get 5
                    i32.const 192
                    i32.and
                    i32.const 6
                    i32.shr_u
                    i32.const -64
                    i32.or
                    local.set 5
                    local.get 4
                    i32.const 2
                    i32.add
                  end
                  local.get 4
                  local.get 5
                  i32.store8
                  local.get 3
                  i32.const 1
                  i32.add
                  local.set 3
                  local.set 4
                  br 0 (;@7;)
                end
                unreachable
              end
              local.get 0
              local.get 7
              i32.const 3
              i32.mul
              i32.const 0
              call $fn_224
              local.tee 9
              i32.eqz
              br_if 1 (;@4;)
              local.get 9
              i32.const 16
              i32.add
              local.set 4
              loop  ;; label = @6
                local.get 5
                local.tee 10
                local.get 7
                i32.ge_s
                br_if 1 (;@5;)
                local.get 5
                i32.const 1
                i32.add
                local.set 5
                local.get 8
                local.get 10
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                local.tee 6
                i32.const 127
                i32.le_u
                if  ;; label = @7
                  local.get 4
                  local.get 6
                  i32.store8
                  local.get 4
                  i32.const 1
                  i32.add
                  local.set 4
                else
                  block  ;; label = @8
                    local.get 6
                    i32.const 64512
                    i32.and
                    i32.const 55296
                    i32.ne
                    local.get 3
                    i32.or
                    local.get 5
                    local.get 7
                    i32.ge_s
                    i32.or
                    br_if 0 (;@8;)
                    local.get 8
                    local.get 5
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    local.tee 11
                    i32.const 64512
                    i32.and
                    i32.const 56320
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 10
                    i32.const 2
                    i32.add
                    local.set 5
                    local.get 6
                    i32.const 10
                    i32.shl
                    local.get 11
                    i32.add
                    i32.const 56613888
                    i32.sub
                    local.set 6
                  end
                  local.get 4
                  local.get 6
                  call $fn_431
                  local.get 4
                  i32.add
                  local.set 4
                end
                br 0 (;@6;)
              end
              unreachable
            end
            local.get 4
            i32.const 0
            i32.store8
            local.get 9
            local.get 9
            i32.load offset=4
            i32.const -2147483648
            i32.and
            local.get 4
            local.get 9
            i32.const 16
            i32.add
            local.tee 8
            i32.sub
            i32.const 2147483647
            i32.and
            i32.or
            i32.store offset=4
            local.get 0
            local.get 2
            call $fn_19
            local.get 1
            i32.eqz
            br_if 2 (;@2;)
            local.get 9
            i32.load offset=4
            i32.const 2147483647
            i32.and
            local.set 7
            br 1 (;@3;)
          end
          i32.const 0
          local.set 7
          i32.const 0
          local.set 8
          i32.const 0
          local.set 4
          local.get 1
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 1
        local.get 7
        i32.store
      end
      local.get 8
      local.set 4
    end
    local.get 4)
  ;; Function 583
  (func $fn_583 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.load offset=16
      local.tee 3
      if (result i32)  ;; label = @2
        local.get 3
      else
        local.get 2
        call $fn_466
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=16
      end
      local.get 2
      i32.load offset=20
      local.tee 4
      i32.sub
      local.get 1
      i32.lt_u
      if  ;; label = @2
        local.get 2
        local.get 0
        local.get 1
        local.get 2
        i32.load offset=36
        call_indirect (type 1)
        return
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.eqz
          local.get 2
          i32.load offset=80
          i32.const 0
          i32.lt_s
          i32.or
          br_if 0 (;@3;)
          local.get 1
          local.set 3
          loop  ;; label = @4
            local.get 0
            local.get 3
            i32.add
            local.tee 5
            i32.const 1
            i32.sub
            i32.load8_u
            i32.const 10
            i32.ne
            if  ;; label = @5
              local.get 3
              i32.const 1
              i32.sub
              local.tee 3
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          local.get 2
          local.get 0
          local.get 3
          local.get 2
          i32.load offset=36
          call_indirect (type 1)
          local.tee 4
          local.get 3
          i32.lt_u
          br_if 2 (;@1;)
          local.get 1
          local.get 3
          i32.sub
          local.set 1
          local.get 2
          i32.load offset=20
          local.set 4
          br 1 (;@2;)
        end
        local.get 0
        local.set 5
        i32.const 0
        local.set 3
      end
      local.get 4
      local.get 5
      local.get 1
      call $fn_212
      drop
      local.get 2
      local.get 2
      i32.load offset=20
      local.get 1
      i32.add
      i32.store offset=20
      local.get 1
      local.get 3
      i32.add
      local.set 4
    end
    local.get 4)
  ;; Function 584
  (func $fn_584 (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.const 16
    i32.add
    local.set 8
    local.get 0
    i32.const 16
    i32.add
    local.set 9
    block  ;; label = @1
      loop  ;; label = @2
        local.get 4
        local.get 5
        i32.eq
        br_if 1 (;@1;)
        local.get 2
        local.get 5
        i32.add
        local.set 6
        local.get 3
        local.get 5
        i32.add
        local.set 7
        local.get 5
        i32.const 1
        i32.add
        local.set 5
        block (result i32)  ;; label = @3
          local.get 0
          i32.load offset=4
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 9
            local.get 6
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            br 1 (;@3;)
          end
          local.get 6
          local.get 9
          i32.add
          i32.load8_u
        end
        local.tee 6
        block (result i32)  ;; label = @3
          local.get 1
          i32.load offset=4
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 8
            local.get 7
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            br 1 (;@3;)
          end
          local.get 7
          local.get 8
          i32.add
          i32.load8_u
        end
        local.tee 7
        i32.eq
        br_if 0 (;@2;)
      end
      local.get 6
      local.get 7
      i32.sub
      local.set 10
    end
    local.get 10)
  ;; Function 585
  (func $fn_585 (type 7) (param i32 i64) (result i64)
    (local i64 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i64.const 32
          i64.shr_u
          local.tee 2
          i64.const 4294967295
          i64.ne
          if  ;; label = @4
            local.get 2
            i32.wrap_i64
            i32.const -8
            i32.ne
            br_if 1 (;@3;)
            local.get 1
            i64.const -38654705664
            i64.lt_u
            br_if 2 (;@2;)
            br 3 (;@1;)
          end
          local.get 1
          i32.wrap_i64
          local.tee 3
          i32.load16_u offset=6
          i32.const 7
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i64.load offset=32
          local.tee 1
          i64.const -4294967296
          i64.and
          i64.const -34359738368
          i64.ne
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        local.get 0
        i32.const 12067
        i32.const 0
        call $fn_22
        i64.const 25769803776
        local.set 1
      end
      local.get 1
      return
    end
    local.get 1
    i32.wrap_i64
    local.tee 0
    local.get 0
    i32.load
    i32.const 1
    i32.add
    i32.store
    local.get 1)
  ;; Function 586
  (func $fn_586 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 1
    i32.load
    local.set 3
    loop  ;; label = @1
      local.get 2
      i32.load8_u
      local.tee 4
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.add
        i32.load8_u
        local.tee 5
        i32.const 32
        i32.sub
        local.get 5
        local.get 5
        i32.const 97
        i32.sub
        i32.const 255
        i32.and
        i32.const 26
        i32.lt_u
        select
        i32.const 255
        i32.and
        local.get 4
        i32.const 32
        i32.sub
        local.get 4
        local.get 4
        i32.const 97
        i32.sub
        i32.const 255
        i32.and
        i32.const 26
        i32.lt_u
        select
        i32.const 255
        i32.and
        i32.ne
        if  ;; label = @3
          i32.const 0
          return
        else
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          br 2 (;@1;)
        end
        unreachable
      end
    end
    local.get 1
    local.get 3
    i32.store
    i32.const 1)
  ;; Function 587
  (func $fn_587 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    i32.load
    local.tee 5
    i32.const 1
    i32.add
    local.tee 6
    i32.store offset=4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.get 5
              i32.add
              i32.load8_u
              local.tee 8
              i32.const 43
              i32.sub
              br_table 1 (;@4;) 4 (;@1;) 1 (;@4;) 0 (;@5;)
            end
            local.get 8
            i32.const 90
            i32.eq
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          local.get 0
          local.get 4
          i32.const 4
          i32.add
          local.get 4
          i32.const 12
          i32.add
          i32.const 1
          i32.const 0
          call $fn_143
          i32.eqz
          br_if 1 (;@2;)
          local.get 4
          i32.load offset=4
          local.tee 9
          local.get 6
          i32.sub
          local.set 5
          block  ;; label = @4
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.const 2
            i32.sub
            br_table 0 (;@4;) 3 (;@1;) 0 (;@4;) 3 (;@1;)
          end
          local.get 4
          i32.load offset=12
          local.set 6
          loop  ;; label = @4
            local.get 5
            i32.const 5
            i32.lt_s
            i32.eqz
            if  ;; label = @5
              local.get 6
              i32.const 100
              i32.div_s
              local.set 6
              local.get 5
              i32.const 2
              i32.sub
              local.set 5
              br 1 (;@4;)
            end
          end
          block  ;; label = @4
            local.get 5
            i32.const 3
            i32.ge_s
            if  ;; label = @5
              local.get 6
              local.get 6
              i32.const 100
              i32.div_s
              local.tee 6
              i32.const -100
              i32.mul
              i32.add
              local.set 5
              br 1 (;@4;)
            end
            local.get 4
            i32.const 0
            i32.store offset=8
            local.get 0
            local.get 9
            i32.add
            i32.load8_u
            i32.const 58
            i32.eq
            if  ;; label = @5
              local.get 4
              local.get 9
              i32.const 1
              i32.add
              i32.store offset=4
              local.get 0
              local.get 4
              i32.const 4
              i32.add
              local.get 4
              i32.const 8
              i32.add
              i32.const 2
              i32.const 2
              call $fn_143
              i32.eqz
              br_if 4 (;@1;)
              local.get 4
              i32.load offset=8
              local.set 5
              br 1 (;@4;)
            end
            i32.const 0
            local.set 5
            local.get 3
            br_if 3 (;@1;)
          end
          local.get 6
          i32.const 23
          i32.gt_s
          br_if 1 (;@2;)
          local.get 5
          i32.const 59
          i32.gt_s
          br_if 2 (;@1;)
          local.get 6
          i32.const 60
          i32.mul
          local.get 5
          i32.add
          local.tee 0
          i32.const 0
          local.get 0
          i32.sub
          local.get 8
          i32.const 43
          i32.eq
          select
          local.set 7
          local.get 4
          i32.load offset=4
          local.set 6
        end
        local.get 1
        local.get 6
        i32.store
        local.get 2
        local.get 7
        i32.store
        i32.const 1
        local.set 7
        br 1 (;@1;)
      end
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 7)
  ;; Function 588
  (func $fn_588 (type 49) (param i32 i32) (result f64)
    (local f64 f64 f64 f64 f64 f64 i64 i64 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 11
    global.set 0
    f64.const nan (;=nan;)
    local.set 6
    block  ;; label = @1
      local.get 0
      f64.load
      local.get 0
      f64.load offset=8
      local.tee 3
      f64.const 0x1.8p+3 (;=12;)
      f64.div
      f64.floor
      f64.add
      local.tee 2
      f64.const -0x1.09734p+18 (;=-271821;)
      f64.lt
      local.get 2
      f64.const 0x1.0d4cp+18 (;=275760;)
      f64.gt
      i32.or
      br_if 0 (;@1;)
      local.get 0
      f64.load offset=16
      local.set 4
      local.get 3
      f64.const 0x1.8p+3 (;=12;)
      call $fn_544
      local.tee 3
      f64.const 0x1.8p+3 (;=12;)
      f64.add
      local.get 3
      local.get 3
      f64.const 0x0p+0 (;=0;)
      f64.lt
      select
      i32.trunc_sat_f64_s
      local.tee 12
      i32.const 0
      local.get 12
      i32.const 0
      i32.gt_s
      select
      local.set 12
      local.get 2
      i32.trunc_sat_f64_s
      i64.extend_i32_s
      local.tee 9
      call $fn_847
      local.set 8
      loop  ;; label = @2
        local.get 10
        local.get 12
        i32.eq
        i32.eqz
        if  ;; label = @3
          local.get 8
          local.get 10
          i32.const 2
          i32.shl
          i64.load32_s offset=29216
          i64.add
          local.set 8
          local.get 10
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 9
            call $fn_846
            local.get 8
            i64.add
            i64.const 365
            i64.sub
            local.set 8
          end
          local.get 10
          i32.const 1
          i32.add
          local.set 10
          br 1 (;@2;)
        end
      end
      local.get 0
      f64.load offset=24
      local.set 2
      local.get 0
      f64.load offset=48
      local.set 3
      local.get 0
      f64.load offset=40
      local.set 5
      local.get 11
      local.get 0
      f64.load offset=32
      f64.const 0x1.d4cp+15 (;=60000;)
      f64.mul
      local.tee 7
      f64.store offset=8
      local.get 11
      local.get 5
      f64.const 0x1.f4p+9 (;=1000;)
      f64.mul
      local.tee 5
      f64.store offset=8
      local.get 11
      local.get 4
      local.get 8
      f64.convert_i64_s
      f64.add
      f64.const -0x1p+0 (;=-1;)
      f64.add
      f64.const 0x1.4997p+26 (;=8.64e+07;)
      f64.mul
      local.tee 4
      f64.store offset=8
      local.get 4
      local.get 3
      local.get 2
      f64.const 0x1.b774p+21 (;=3.6e+06;)
      f64.mul
      local.get 7
      f64.add
      local.get 5
      f64.add
      f64.add
      f64.add
      local.tee 2
      i64.reinterpret_f64
      i64.const 9223372036854775807
      i64.and
      i64.const 9218868437227405311
      i64.gt_u
      br_if 0 (;@1;)
      local.get 1
      if  ;; label = @2
        local.get 2
        i64.const -9223372036854775808
        i64.const 9223372036854775807
        local.get 2
        i64.trunc_sat_f64_s
        local.get 2
        f64.const 0x1p+63 (;=9.22337e+18;)
        f64.ge
        select
        local.get 2
        f64.const -0x1p+63 (;=-9.22337e+18;)
        f64.lt
        select
        call $fn_589
        i32.const 60000
        i32.mul
        f64.convert_i32_s
        f64.add
        local.set 2
      end
      local.get 2
      f64.trunc
      f64.const 0x0p+0 (;=0;)
      f64.add
      f64.const nan (;=nan;)
      local.get 2
      f64.abs
      f64.const 0x1.eb208c2dcp+52 (;=8.64e+15;)
      f64.le
      select
      local.set 6
    end
    local.get 11
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  ;; Function 589
  (func $fn_589 (type 32) (param i64) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 1
    global.set 0
    i32.const 88780
    i32.load8_u
    i32.const 1
    i32.and
    local.tee 2
    local.get 2
    i32.or
    i32.eqz
    if  ;; label = @1
      i32.const 88764
      i32.const 88768
      i32.const 88784
      i32.const 88816
      call $host_n
      i32.const 88776
      i32.const 88816
      i32.store
      i32.const 88772
      i32.const 88784
      i32.store
      i32.const 88780
      i32.const 1
      i32.store8
    end
    local.get 0
    i64.const 1000
    i64.div_s
    local.get 1
    i32.const 4
    i32.add
    call $host_m
    local.get 1
    i32.const 88776
    i32.const 88772
    local.get 1
    i32.load offset=36
    select
    i32.load
    i32.store offset=44
    local.get 1
    i32.load offset=40
    local.get 1
    i32.const 48
    i32.add
    global.set 0
    i32.const -60
    i32.div_s)
  ;; Function 590
  (func $fn_590 (type 62) (param i32 i64 i32 i32 i32) (result i32)
    (local i64 i64 i64 i64 i64 i32 i32 i32 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 10
      i32.const 8
      i32.add
      local.get 1
      call $fn_362
      if  ;; label = @2
        i32.const -1
        local.set 2
        br 1 (;@1;)
      end
      block (result f64)  ;; label = @2
        local.get 10
        f64.load offset=8
        local.tee 13
        i64.reinterpret_f64
        i64.const 9223372036854775807
        i64.and
        i64.const 9218868437227405313
        i64.ge_u
        if  ;; label = @3
          local.get 4
          if  ;; label = @4
            i64.const 0
            local.set 1
            f64.const 0x0p+0 (;=0;)
            br 2 (;@2;)
          end
          i32.const 0
          local.set 2
          br 2 (;@1;)
        end
        local.get 13
        i64.trunc_sat_f64_s
        local.set 1
        f64.const 0x0p+0 (;=0;)
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        drop
        i32.const 0
        local.get 1
        call $fn_589
        i32.sub
        local.tee 0
        i64.extend_i32_s
        i64.const 60000
        i64.mul
        local.get 1
        i64.add
        local.set 1
        local.get 0
        f64.convert_i32_s
      end
      local.set 13
      local.get 1
      local.get 1
      i64.const 86400000
      i64.rem_s
      local.tee 1
      i64.const 63
      i64.shr_s
      i64.const 86400000
      i64.and
      local.get 1
      i64.add
      local.tee 6
      i64.sub
      i64.const 86400000
      i64.div_s
      local.tee 5
      i64.const 10000
      i64.mul
      local.tee 1
      local.get 1
      i64.const 3652425
      i64.rem_s
      local.tee 1
      i64.sub
      local.get 1
      i64.const 63
      i64.shr_s
      i64.const -3652425
      i64.and
      i64.add
      i64.const 3652425
      i64.div_s
      i64.const 1970
      i64.add
      local.set 1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 5
          local.get 1
          call $fn_847
          i64.sub
          local.tee 7
          i64.const 0
          i64.lt_s
          if (result i64)  ;; label = @4
            i64.const -1
          else
            local.get 7
            local.get 1
            call $fn_846
            local.tee 8
            i64.lt_u
            br_if 1 (;@3;)
            i64.const 1
          end
          local.get 1
          i64.add
          local.set 1
          br 1 (;@2;)
        end
      end
      local.get 5
      i64.const 4
      i64.add
      i64.const 7
      i64.rem_s
      local.tee 5
      i64.const 63
      i64.shr_s
      i64.const 7
      i64.and
      local.get 5
      i64.add
      local.set 9
      local.get 8
      i64.const 365
      i64.sub
      local.set 8
      local.get 6
      i32.wrap_i64
      local.tee 0
      i32.const 3600000
      i32.div_s
      local.set 3
      local.get 0
      i32.const 1000
      i32.div_s
      local.tee 4
      i32.const 60
      i32.rem_s
      local.set 11
      local.get 0
      i32.const 60000
      i32.div_s
      i32.extend16_s
      i32.const 60
      i32.rem_s
      local.set 12
      local.get 4
      i32.const -1000
      i32.mul
      local.get 0
      i32.add
      local.set 0
      i64.const 0
      local.set 5
      loop  ;; label = @2
        i64.const 11
        local.set 6
        block  ;; label = @3
          local.get 5
          i64.const 11
          i64.ne
          if  ;; label = @4
            local.get 7
            local.get 5
            i32.wrap_i64
            i32.const 2
            i32.shl
            i64.load32_s offset=29216
            local.get 8
            i64.const 0
            local.get 5
            i64.const 1
            i64.eq
            select
            i64.add
            local.tee 6
            i64.ge_s
            br_if 1 (;@3;)
            local.get 5
            local.set 6
          end
          local.get 2
          local.get 13
          f64.store offset=64
          local.get 2
          local.get 9
          f64.convert_i64_s
          f64.store offset=56
          local.get 2
          local.get 0
          f64.convert_i32_s
          f64.store offset=48
          local.get 2
          local.get 11
          f64.convert_i32_s
          f64.store offset=40
          local.get 2
          local.get 12
          f64.convert_i32_s
          f64.store offset=32
          local.get 2
          local.get 3
          f64.convert_i32_s
          f64.store offset=24
          local.get 2
          local.get 6
          f64.convert_i64_u
          f64.store offset=8
          local.get 2
          local.get 1
          f64.convert_i64_s
          f64.store
          local.get 2
          local.get 7
          i64.const 1
          i64.add
          f64.convert_i64_u
          f64.store offset=16
          i32.const 1
          local.set 2
          br 2 (;@1;)
        end
        local.get 5
        i64.const 1
        i64.add
        local.set 5
        local.get 7
        local.get 6
        i64.sub
        local.set 7
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 10
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 591
  ;; Direct call path from QTS_Eval
  (func $via_QTS_Eval_591 (type 4) (param i32) (result i32)
    local.get 0
    i32.const 42768
    i32.const 43920
    i32.const 36
    call $via_QTS_Eval_439)
  ;; Function 592
  (func $fn_592 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const -95
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 8
          local.get 2
          call $fn_299
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 0
        i32.const -95
        local.get 2
        call $fn_592
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        local.get 1
        i32.ne
        br_if 0 (;@2;)
        i32.const 104
        i32.const 105
        local.get 1
        i32.const -95
        i32.eq
        select
        local.set 5
        local.get 0
        call $fn_58
        local.set 4
        loop  ;; label = @3
          i32.const -1
          local.set 3
          local.get 0
          call $fn_23
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=52
          i32.const 17
          call $fn_20
          local.get 0
          local.get 5
          local.get 4
          call $fn_35
          drop
          local.get 0
          i32.load offset=52
          i32.const 14
          call $fn_20
          block  ;; label = @4
            local.get 1
            i32.const -95
            i32.eq
            if  ;; label = @5
              local.get 0
              i32.const 8
              local.get 2
              call $fn_299
              i32.eqz
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
            local.get 0
            i32.const -95
            local.get 2
            call $fn_592
            br_if 2 (;@2;)
          end
          local.get 0
          i32.load offset=8
          local.tee 3
          local.get 1
          i32.eq
          br_if 0 (;@3;)
        end
        local.get 3
        i32.const -90
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 3257
          i32.const 0
          call $via_QTS_Dump_27
          i32.const -1
          return
        end
        local.get 0
        local.get 4
        call $fn_36
        i32.const 0
        local.set 3
      end
      local.get 3
      return
    end
    i32.const -1)
  ;; Function 593
  (func $fn_593 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    i32.const 1
    local.set 3
    local.get 1
    i32.const 1
    i32.shr_u
    local.set 9
    i32.const -2
    local.set 4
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
                                                      block  ;; label = @26
                                                        local.get 0
                                                        i32.load offset=8
                                                        local.tee 2
                                                        i32.const 128
                                                        i32.add
                                                        br_table 18 (;@8;) 16 (;@10;) 17 (;@9;) 6 (;@20;) 1 (;@25;) 1 (;@25;) 15 (;@11;) 0 (;@26;)
                                                      end
                                                      block  ;; label = @26
                                                        local.get 2
                                                        i32.const 85
                                                        i32.add
                                                        br_table 10 (;@16;) 8 (;@18;) 7 (;@19;) 1 (;@25;) 1 (;@25;) 1 (;@25;) 1 (;@25;) 9 (;@17;) 1 (;@25;) 1 (;@25;) 1 (;@25;) 4 (;@22;) 0 (;@26;)
                                                      end
                                                      block  ;; label = @26
                                                        local.get 2
                                                        i32.const 59
                                                        i32.add
                                                        br_table 12 (;@14;) 1 (;@25;) 1 (;@25;) 11 (;@15;) 1 (;@25;) 1 (;@25;) 1 (;@25;) 1 (;@25;) 2 (;@24;) 3 (;@23;) 0 (;@26;)
                                                      end
                                                      local.get 2
                                                      i32.const 40
                                                      i32.eq
                                                      br_if 12 (;@13;)
                                                      local.get 2
                                                      i32.const 47
                                                      i32.eq
                                                      br_if 13 (;@12;)
                                                      local.get 2
                                                      i32.const 91
                                                      i32.ne
                                                      if  ;; label = @26
                                                        local.get 2
                                                        i32.const 123
                                                        i32.ne
                                                        br_if 1 (;@25;)
                                                        local.get 0
                                                        call $fn_23
                                                        br_if 21 (;@5;)
                                                        local.get 0
                                                        i32.const 52
                                                        i32.add
                                                        i32.load
                                                        i32.const 11
                                                        call $fn_20
                                                        loop  ;; label = @27
                                                          local.get 0
                                                          i32.load offset=8
                                                          local.tee 2
                                                          i32.const 125
                                                          i32.eq
                                                          br_if 20 (;@7;)
                                                          block  ;; label = @28
                                                            local.get 2
                                                            i32.const -91
                                                            i32.eq
                                                            if  ;; label = @29
                                                              local.get 0
                                                              call $fn_23
                                                              br_if 27 (;@2;)
                                                              local.get 0
                                                              call $fn_82
                                                              br_if 27 (;@2;)
                                                              local.get 0
                                                              i32.load offset=52
                                                              i32.const 7
                                                              call $fn_20
                                                              local.get 0
                                                              i32.load offset=52
                                                              i32.const 80
                                                              call $fn_20
                                                              local.get 0
                                                              i32.load offset=52
                                                              i32.const 256
                                                              i32.add
                                                              i32.const 6
                                                              call $fn_21
                                                              local.get 0
                                                              i32.load offset=52
                                                              i32.const 14
                                                              call $fn_20
                                                              local.get 0
                                                              i32.load offset=52
                                                              i32.const 14
                                                              call $fn_20
                                                              br 1 (;@28;)
                                                            end
                                                            local.get 0
                                                            i32.load offset=12
                                                            local.set 4
                                                            local.get 0
                                                            local.get 6
                                                            i32.const 12
                                                            i32.add
                                                            i32.const 1
                                                            i32.const 1
                                                            i32.const 0
                                                            call $fn_452
                                                            local.tee 3
                                                            i32.const 0
                                                            i32.lt_s
                                                            if  ;; label = @29
                                                              local.get 6
                                                              i32.load offset=12
                                                              local.set 4
                                                              br 25 (;@4;)
                                                            end
                                                            block  ;; label = @29
                                                              block  ;; label = @30
                                                                local.get 3
                                                                i32.const 1
                                                                i32.eq
                                                                if  ;; label = @31
                                                                  local.get 0
                                                                  i32.load offset=52
                                                                  i32.const 182
                                                                  call $fn_20
                                                                  local.get 0
                                                                  local.get 6
                                                                  i32.load offset=12
                                                                  local.tee 4
                                                                  call $fn_29
                                                                  local.get 0
                                                                  i32.load offset=52
                                                                  local.tee 2
                                                                  i32.const 256
                                                                  i32.add
                                                                  local.get 2
                                                                  i32.load16_u offset=188
                                                                  call $via_QTS_bjson_encode_26
                                                                  br 1 (;@30;)
                                                                end
                                                                local.get 0
                                                                i32.load offset=8
                                                                i32.const 40
                                                                i32.eq
                                                                if  ;; label = @31
                                                                  block (result i32)  ;; label = @32
                                                                    local.get 3
                                                                    i32.const 2147483646
                                                                    i32.and
                                                                    local.tee 7
                                                                    i32.const 2
                                                                    i32.eq
                                                                    if  ;; label = @33
                                                                      local.get 3
                                                                      i32.const 2
                                                                      i32.add
                                                                      local.set 5
                                                                      i32.const 0
                                                                      br 1 (;@32;)
                                                                    end
                                                                    i32.const 6
                                                                    local.set 5
                                                                    local.get 3
                                                                    i32.const 3
                                                                    i32.sub
                                                                    i32.const 0
                                                                    local.get 3
                                                                    i32.const 4
                                                                    i32.sub
                                                                    i32.const 3
                                                                    i32.lt_u
                                                                    select
                                                                  end
                                                                  local.set 2
                                                                  local.get 0
                                                                  local.get 5
                                                                  local.get 2
                                                                  local.get 4
                                                                  call $fn_210
                                                                  local.get 6
                                                                  i32.load offset=12
                                                                  local.set 4
                                                                  br_if 27 (;@4;)
                                                                  local.get 0
                                                                  i32.load offset=52
                                                                  local.set 2
                                                                  block  ;; label = @32
                                                                    local.get 4
                                                                    i32.eqz
                                                                    if  ;; label = @33
                                                                      local.get 2
                                                                      i32.const 82
                                                                      call $fn_20
                                                                      br 1 (;@32;)
                                                                    end
                                                                    local.get 2
                                                                    i32.const 81
                                                                    call $fn_20
                                                                    local.get 0
                                                                    local.get 4
                                                                    call $fn_29
                                                                  end
                                                                  local.get 0
                                                                  i32.load offset=52
                                                                  i32.const 256
                                                                  i32.add
                                                                  i32.const 4
                                                                  local.get 3
                                                                  i32.const 3
                                                                  i32.add
                                                                  local.get 7
                                                                  i32.const 2
                                                                  i32.ne
                                                                  select
                                                                  i32.const 255
                                                                  i32.and
                                                                  call $fn_21
                                                                  br 2 (;@29;)
                                                                end
                                                                local.get 6
                                                                i32.load offset=12
                                                                local.tee 4
                                                                i32.eqz
                                                                if  ;; label = @31
                                                                  local.get 0
                                                                  i32.load offset=52
                                                                  i32.const 112
                                                                  call $fn_20
                                                                end
                                                                local.get 0
                                                                i32.const 58
                                                                call $fn_43
                                                                br_if 26 (;@4;)
                                                                local.get 0
                                                                call $fn_82
                                                                br_if 26 (;@4;)
                                                                block  ;; label = @31
                                                                  local.get 4
                                                                  i32.const 72
                                                                  i32.ne
                                                                  if  ;; label = @32
                                                                    local.get 4
                                                                    br_if 1 (;@31;)
                                                                    local.get 0
                                                                    i32.load offset=52
                                                                    call $fn_450
                                                                    local.get 0
                                                                    i32.load offset=52
                                                                    i32.const 78
                                                                    call $fn_20
                                                                    local.get 0
                                                                    i32.load offset=52
                                                                    i32.const 14
                                                                    call $fn_20
                                                                    i32.const 0
                                                                    local.set 4
                                                                    br 3 (;@29;)
                                                                  end
                                                                  local.get 8
                                                                  if  ;; label = @32
                                                                    local.get 0
                                                                    i32.const 15046
                                                                    i32.const 0
                                                                    call $via_QTS_Dump_27
                                                                    i32.const 72
                                                                    local.set 4
                                                                    br 28 (;@4;)
                                                                  end
                                                                  local.get 0
                                                                  i32.load offset=52
                                                                  i32.const 76
                                                                  call $fn_20
                                                                  i32.const 1
                                                                  local.set 8
                                                                  i32.const 72
                                                                  local.set 4
                                                                  br 2 (;@29;)
                                                                end
                                                                local.get 0
                                                                local.get 4
                                                                call $fn_169
                                                              end
                                                              local.get 0
                                                              i32.load offset=52
                                                              i32.const 73
                                                              call $fn_20
                                                              local.get 0
                                                              local.get 4
                                                              call $fn_29
                                                            end
                                                            local.get 0
                                                            i32.load
                                                            local.get 4
                                                            call $fn_25
                                                          end
                                                          local.get 6
                                                          i32.const 0
                                                          i32.store offset=12
                                                          local.get 0
                                                          i32.load offset=8
                                                          i32.const 44
                                                          i32.ne
                                                          br_if 20 (;@7;)
                                                          local.get 0
                                                          call $fn_23
                                                          i32.eqz
                                                          br_if 0 (;@27;)
                                                        end
                                                        br 21 (;@5;)
                                                      end
                                                      i32.const -1
                                                      local.set 4
                                                      local.get 0
                                                      call $fn_23
                                                      br_if 24 (;@1;)
                                                      i32.const 0
                                                      local.set 2
                                                      loop  ;; label = @26
                                                        block  ;; label = @27
                                                          local.get 2
                                                          i32.const 31
                                                          i32.gt_u
                                                          br_if 0 (;@27;)
                                                          local.get 0
                                                          i32.load offset=8
                                                          local.tee 5
                                                          i32.const 93
                                                          i32.eq
                                                          local.get 5
                                                          i32.const -91
                                                          i32.eq
                                                          i32.or
                                                          local.get 5
                                                          i32.const 44
                                                          i32.eq
                                                          i32.or
                                                          br_if 0 (;@27;)
                                                          local.get 0
                                                          call $fn_82
                                                          br_if 26 (;@1;)
                                                          local.get 2
                                                          i32.const 1
                                                          i32.add
                                                          local.set 2
                                                          local.get 0
                                                          i32.load offset=8
                                                          local.tee 5
                                                          i32.const 93
                                                          i32.eq
                                                          br_if 1 (;@26;)
                                                          local.get 5
                                                          i32.const 44
                                                          i32.ne
                                                          br_if 6 (;@21;)
                                                          local.get 0
                                                          call $fn_23
                                                          i32.eqz
                                                          br_if 1 (;@26;)
                                                          br 26 (;@1;)
                                                        end
                                                      end
                                                      local.get 0
                                                      i32.const 52
                                                      i32.add
                                                      i32.load
                                                      i32.const 38
                                                      call $fn_20
                                                      local.get 0
                                                      i32.load offset=52
                                                      i32.const 256
                                                      i32.add
                                                      local.get 2
                                                      i32.const 65535
                                                      i32.and
                                                      call $via_QTS_bjson_encode_26
                                                      i32.const 0
                                                      local.set 5
                                                      loop  ;; label = @26
                                                        local.get 0
                                                        i32.load offset=8
                                                        local.set 3
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              block  ;; label = @30
                                                                local.get 2
                                                                i32.const 2147483647
                                                                i32.ne
                                                                if  ;; label = @31
                                                                  local.get 3
                                                                  i32.const 44
                                                                  i32.eq
                                                                  br_if 3 (;@28;)
                                                                  local.get 3
                                                                  i32.const -91
                                                                  i32.eq
                                                                  br_if 2 (;@29;)
                                                                  local.get 3
                                                                  i32.const 93
                                                                  i32.eq
                                                                  br_if 1 (;@30;)
                                                                  local.get 0
                                                                  call $fn_82
                                                                  br_if 30 (;@1;)
                                                                  local.get 0
                                                                  i32.load offset=52
                                                                  i32.const 73
                                                                  call $fn_20
                                                                  local.get 0
                                                                  i32.load offset=52
                                                                  i32.const 256
                                                                  i32.add
                                                                  local.get 2
                                                                  i32.const -2147483648
                                                                  i32.or
                                                                  call $via_QTS_bjson_encode_31
                                                                  local.get 2
                                                                  i32.const 1
                                                                  i32.add
                                                                  local.set 2
                                                                  i32.const 0
                                                                  local.set 5
                                                                  local.get 0
                                                                  i32.load offset=8
                                                                  i32.const 44
                                                                  i32.ne
                                                                  br_if 5 (;@26;)
                                                                  br 4 (;@27;)
                                                                end
                                                                i32.const 2147483647
                                                                local.set 2
                                                                local.get 3
                                                                i32.const 93
                                                                i32.ne
                                                                br_if 1 (;@29;)
                                                              end
                                                              local.get 5
                                                              i32.eqz
                                                              br_if 8 (;@21;)
                                                              local.get 0
                                                              i32.const 52
                                                              i32.add
                                                              i32.load
                                                              i32.const 17
                                                              call $fn_20
                                                              local.get 0
                                                              i32.load offset=52
                                                              i32.const 1
                                                              call $fn_20
                                                              local.get 0
                                                              i32.load offset=52
                                                              i32.const 256
                                                              i32.add
                                                              local.get 2
                                                              call $via_QTS_bjson_encode_31
                                                              local.get 0
                                                              i32.load offset=52
                                                              i32.const 63
                                                              call $fn_20
                                                              local.get 0
                                                              i32.const 50
                                                              call $fn_29
                                                              br 8 (;@21;)
                                                            end
                                                            local.get 0
                                                            i32.const 52
                                                            i32.add
                                                            i32.load
                                                            i32.const 1
                                                            call $fn_20
                                                            local.get 0
                                                            i32.load offset=52
                                                            i32.const 256
                                                            i32.add
                                                            local.get 2
                                                            call $via_QTS_bjson_encode_31
                                                            loop  ;; label = @29
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  block  ;; label = @32
                                                                    local.get 0
                                                                    i32.load offset=8
                                                                    local.tee 2
                                                                    i32.const -91
                                                                    i32.ne
                                                                    if  ;; label = @33
                                                                      i32.const 141
                                                                      local.set 3
                                                                      local.get 2
                                                                      i32.const 44
                                                                      i32.ne
                                                                      br_if 1 (;@32;)
                                                                      i32.const 1
                                                                      local.set 5
                                                                      br 2 (;@31;)
                                                                    end
                                                                    local.get 0
                                                                    call $fn_23
                                                                    br_if 31 (;@1;)
                                                                    i32.const 79
                                                                    local.set 3
                                                                    local.get 0
                                                                    call $fn_82
                                                                    i32.eqz
                                                                    br_if 1 (;@31;)
                                                                    br 31 (;@1;)
                                                                  end
                                                                  local.get 2
                                                                  i32.const 93
                                                                  i32.eq
                                                                  br_if 1 (;@30;)
                                                                  local.get 0
                                                                  call $fn_82
                                                                  br_if 30 (;@1;)
                                                                  local.get 0
                                                                  i32.load offset=52
                                                                  i32.const 78
                                                                  call $fn_20
                                                                  i32.const 0
                                                                  local.set 5
                                                                end
                                                                local.get 0
                                                                i32.load offset=52
                                                                local.get 3
                                                                call $fn_20
                                                                local.get 0
                                                                i32.load offset=8
                                                                i32.const 44
                                                                i32.ne
                                                                br_if 0 (;@30;)
                                                                local.get 0
                                                                call $fn_23
                                                                i32.eqz
                                                                br_if 1 (;@29;)
                                                                br 29 (;@1;)
                                                              end
                                                            end
                                                            local.get 0
                                                            i32.const 52
                                                            i32.add
                                                            i32.load
                                                            local.set 2
                                                            local.get 5
                                                            if  ;; label = @29
                                                              local.get 2
                                                              i32.const 18
                                                              call $fn_20
                                                              local.get 0
                                                              i32.load offset=52
                                                              i32.const 63
                                                              call $fn_20
                                                              local.get 0
                                                              i32.const 50
                                                              call $fn_29
                                                              br 8 (;@21;)
                                                            end
                                                            local.get 2
                                                            i32.const 14
                                                            call $fn_20
                                                            br 7 (;@21;)
                                                          end
                                                          i32.const 1
                                                          local.set 5
                                                          local.get 2
                                                          i32.const 1
                                                          i32.add
                                                          local.set 2
                                                        end
                                                        local.get 0
                                                        call $fn_23
                                                        i32.eqz
                                                        br_if 0 (;@26;)
                                                      end
                                                      br 24 (;@1;)
                                                    end
                                                    local.get 0
                                                    i32.load offset=44
                                                    local.set 1
                                                    local.get 6
                                                    local.get 0
                                                    i32.load offset=12
                                                    local.tee 2
                                                    i32.store offset=4
                                                    local.get 6
                                                    local.get 1
                                                    local.get 2
                                                    i32.sub
                                                    i32.store
                                                    local.get 0
                                                    i32.const 23386
                                                    local.get 6
                                                    call $via_QTS_Dump_27
                                                    br 22 (;@2;)
                                                  end
                                                  i32.const -1
                                                  local.set 4
                                                  local.get 0
                                                  call $fn_23
                                                  br_if 22 (;@1;)
                                                  local.get 0
                                                  i32.load offset=8
                                                  i32.const 46
                                                  i32.eq
                                                  if  ;; label = @24
                                                    local.get 0
                                                    call $fn_23
                                                    br_if 23 (;@1;)
                                                    local.get 0
                                                    i32.const 127
                                                    call $fn_73
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 0
                                                      i32.const 17811
                                                      i32.const 0
                                                      call $via_QTS_Dump_27
                                                      br 24 (;@1;)
                                                    end
                                                    local.get 0
                                                    i32.load offset=56
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 0
                                                      i32.const 16410
                                                      i32.const 0
                                                      call $via_QTS_Dump_27
                                                      br 24 (;@1;)
                                                    end
                                                    local.get 0
                                                    call $fn_23
                                                    br_if 23 (;@1;)
                                                    local.get 0
                                                    i32.const 52
                                                    i32.add
                                                    i32.load
                                                    i32.const 12
                                                    call $fn_20
                                                    local.get 0
                                                    i32.load offset=52
                                                    i32.const 256
                                                    i32.add
                                                    i32.const 6
                                                    call $fn_21
                                                    br 18 (;@6;)
                                                  end
                                                  local.get 0
                                                  i32.const 40
                                                  call $fn_43
                                                  br_if 22 (;@1;)
                                                  local.get 1
                                                  i32.const 1
                                                  i32.le_u
                                                  if  ;; label = @24
                                                    local.get 0
                                                    i32.const 23972
                                                    i32.const 0
                                                    call $via_QTS_Dump_27
                                                    br 23 (;@1;)
                                                  end
                                                  local.get 0
                                                  call $fn_82
                                                  br_if 22 (;@1;)
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      local.get 0
                                                      i32.load offset=8
                                                      i32.const 44
                                                      i32.ne
                                                      br_if 0 (;@25;)
                                                      local.get 0
                                                      call $fn_23
                                                      br_if 24 (;@1;)
                                                      local.get 0
                                                      i32.load offset=8
                                                      i32.const 41
                                                      i32.eq
                                                      br_if 0 (;@25;)
                                                      local.get 0
                                                      call $fn_82
                                                      br_if 24 (;@1;)
                                                      local.get 0
                                                      i32.load offset=8
                                                      i32.const 44
                                                      i32.ne
                                                      br_if 1 (;@24;)
                                                      local.get 0
                                                      call $fn_23
                                                      i32.eqz
                                                      br_if 1 (;@24;)
                                                      br 24 (;@1;)
                                                    end
                                                    local.get 0
                                                    i32.load offset=52
                                                    i32.const 6
                                                    call $fn_20
                                                  end
                                                  local.get 0
                                                  i32.const 41
                                                  call $fn_43
                                                  br_if 22 (;@1;)
                                                  local.get 0
                                                  i32.load offset=52
                                                  i32.const 54
                                                  call $fn_20
                                                  i32.const 0
                                                  local.set 2
                                                  i32.const 1
                                                  local.set 9
                                                  br 20 (;@3;)
                                                end
                                                i32.const -1
                                                local.set 4
                                                local.get 0
                                                call $fn_23
                                                br_if 21 (;@1;)
                                                block  ;; label = @23
                                                  local.get 0
                                                  i32.load offset=8
                                                  local.tee 2
                                                  i32.const 91
                                                  i32.eq
                                                  local.get 2
                                                  i32.const 46
                                                  i32.eq
                                                  i32.or
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 2
                                                    i32.const 40
                                                    i32.ne
                                                    br_if 1 (;@23;)
                                                    local.get 0
                                                    i32.load offset=52
                                                    i32.load offset=84
                                                    if  ;; label = @25
                                                      i32.const 2
                                                      local.set 2
                                                      br 22 (;@3;)
                                                    end
                                                    local.get 0
                                                    i32.const 8649
                                                    i32.const 0
                                                    call $via_QTS_Dump_27
                                                    br 23 (;@1;)
                                                  end
                                                  local.get 0
                                                  i32.const 52
                                                  i32.add
                                                  i32.load
                                                  local.tee 2
                                                  i32.load offset=88
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 0
                                                    i32.const 16916
                                                    i32.const 0
                                                    call $via_QTS_Dump_27
                                                    br 23 (;@1;)
                                                  end
                                                  local.get 2
                                                  i32.const 182
                                                  call $fn_20
                                                  local.get 0
                                                  i32.const 8
                                                  call $fn_29
                                                  i32.const 0
                                                  local.set 2
                                                  local.get 0
                                                  i32.load offset=52
                                                  i32.const 256
                                                  i32.add
                                                  i32.const 0
                                                  call $via_QTS_bjson_encode_26
                                                  local.get 0
                                                  i32.load offset=52
                                                  i32.const 182
                                                  call $fn_20
                                                  local.get 0
                                                  i32.const 119
                                                  call $fn_29
                                                  local.get 0
                                                  i32.load offset=52
                                                  i32.const 256
                                                  i32.add
                                                  i32.const 0
                                                  call $via_QTS_bjson_encode_26
                                                  local.get 0
                                                  i32.load offset=52
                                                  i32.const 53
                                                  call $fn_20
                                                  br 20 (;@3;)
                                                end
                                                local.get 0
                                                i32.const 23723
                                                i32.const 0
                                                call $via_QTS_Dump_27
                                                br 21 (;@1;)
                                              end
                                              i32.const -1
                                              local.set 4
                                              local.get 0
                                              call $fn_23
                                              br_if 20 (;@1;)
                                              local.get 0
                                              i32.load offset=8
                                              i32.const 46
                                              i32.eq
                                              if  ;; label = @22
                                                local.get 0
                                                call $fn_23
                                                br_if 21 (;@1;)
                                                local.get 0
                                                i32.const 90
                                                call $fn_73
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 0
                                                  i32.const 6362
                                                  i32.const 0
                                                  call $via_QTS_Dump_27
                                                  br 22 (;@1;)
                                                end
                                                local.get 0
                                                i32.load offset=52
                                                i32.load offset=80
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 0
                                                  i32.const 7678
                                                  i32.const 0
                                                  call $via_QTS_Dump_27
                                                  br 22 (;@1;)
                                                end
                                                local.get 0
                                                call $fn_23
                                                br_if 21 (;@1;)
                                                local.get 0
                                                i32.const 52
                                                i32.add
                                                i32.load
                                                i32.const 182
                                                call $fn_20
                                                local.get 0
                                                i32.const 117
                                                call $fn_29
                                                i32.const 0
                                                local.set 2
                                                local.get 0
                                                i32.load offset=52
                                                i32.const 256
                                                i32.add
                                                i32.const 0
                                                call $via_QTS_bjson_encode_26
                                                br 19 (;@3;)
                                              end
                                              local.get 0
                                              i32.const 0
                                              call $fn_593
                                              br_if 20 (;@1;)
                                              i32.const 1
                                              local.set 9
                                              local.get 0
                                              i32.load offset=8
                                              i32.const 40
                                              i32.eq
                                              if  ;; label = @22
                                                i32.const 1
                                                local.set 2
                                                br 19 (;@3;)
                                              end
                                              local.get 0
                                              local.get 0
                                              i32.load offset=12
                                              call $fn_98
                                              local.get 0
                                              i32.const 52
                                              i32.add
                                              i32.load
                                              i32.const 17
                                              call $fn_20
                                              local.get 0
                                              i32.load offset=52
                                              i32.const 33
                                              call $fn_20
                                              i32.const 0
                                              local.set 2
                                              local.get 0
                                              i32.load offset=52
                                              i32.const 256
                                              i32.add
                                              i32.const 0
                                              call $via_QTS_bjson_encode_26
                                              br 18 (;@3;)
                                            end
                                            local.get 0
                                            i32.const 93
                                            call $fn_43
                                            i32.eqz
                                            br_if 14 (;@6;)
                                            br 19 (;@1;)
                                          end
                                          local.get 0
                                          i32.load offset=24
                                          if  ;; label = @20
                                            local.get 0
                                            call $fn_230
                                            br 18 (;@2;)
                                          end
                                          local.get 0
                                          i32.load offset=12
                                          local.set 5
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              local.get 0
                                              i32.const 137
                                              call $fn_73
                                              i32.eqz
                                              br_if 0 (;@21;)
                                              local.get 0
                                              i32.load offset=44
                                              i32.const 1
                                              call $fn_99
                                              i32.const 10
                                              i32.eq
                                              br_if 0 (;@21;)
                                              i32.const -1
                                              local.set 4
                                              local.get 0
                                              call $fn_23
                                              br_if 20 (;@1;)
                                              i32.const 137
                                              local.set 2
                                              local.get 0
                                              i32.load offset=8
                                              i32.const -59
                                              i32.ne
                                              br_if 1 (;@20;)
                                              local.get 0
                                              i32.const 2
                                              i32.const 2
                                              local.get 5
                                              call $fn_210
                                              i32.eqz
                                              br_if 15 (;@6;)
                                              br 20 (;@1;)
                                            end
                                            block  ;; label = @21
                                              local.get 0
                                              i32.load offset=16
                                              local.tee 2
                                              i32.const 81
                                              i32.ne
                                              if  ;; label = @22
                                                local.get 0
                                                i32.load
                                                local.get 2
                                                call $fn_32
                                                drop
                                                br 1 (;@21;)
                                              end
                                              local.get 0
                                              i32.load offset=52
                                              i32.load offset=92
                                              br_if 0 (;@21;)
                                              local.get 0
                                              i32.const 9137
                                              i32.const 0
                                              call $via_QTS_Dump_27
                                              br 19 (;@2;)
                                            end
                                            local.get 0
                                            call $fn_23
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            local.get 0
                                            i32.load
                                            local.get 2
                                            call $fn_25
                                            br 18 (;@2;)
                                          end
                                          local.get 0
                                          local.get 5
                                          call $fn_98
                                          local.get 0
                                          i32.const 52
                                          i32.add
                                          i32.load
                                          i32.const 182
                                          call $fn_20
                                          local.get 0
                                          i32.load offset=52
                                          i32.const 256
                                          i32.add
                                          local.get 2
                                          call $via_QTS_bjson_encode_31
                                          local.get 0
                                          i32.load offset=52
                                          local.tee 2
                                          i32.const 256
                                          i32.add
                                          local.get 2
                                          i32.load16_u offset=188
                                          call $via_QTS_bjson_encode_26
                                          br 13 (;@6;)
                                        end
                                        local.get 0
                                        call $fn_23
                                        br_if 16 (;@2;)
                                        local.get 0
                                        i32.load offset=52
                                        i32.const 10
                                        call $fn_20
                                        br 12 (;@6;)
                                      end
                                      local.get 0
                                      call $fn_23
                                      br_if 15 (;@2;)
                                      local.get 0
                                      i32.load offset=52
                                      i32.const 9
                                      call $fn_20
                                      br 11 (;@6;)
                                    end
                                    local.get 0
                                    call $fn_23
                                    br_if 14 (;@2;)
                                    local.get 0
                                    i32.const 52
                                    i32.add
                                    i32.load
                                    i32.const 182
                                    call $fn_20
                                    local.get 0
                                    i32.const 8
                                    call $fn_29
                                    i32.const 0
                                    local.set 2
                                    local.get 0
                                    i32.load offset=52
                                    i32.const 256
                                    i32.add
                                    i32.const 0
                                    call $via_QTS_bjson_encode_26
                                    br 13 (;@3;)
                                  end
                                  local.get 0
                                  call $fn_23
                                  br_if 13 (;@2;)
                                  local.get 0
                                  i32.load offset=52
                                  i32.const 7
                                  call $fn_20
                                  br 9 (;@6;)
                                end
                                i32.const 0
                                local.set 2
                                local.get 0
                                i32.const 1
                                i32.const 0
                                call $fn_377
                                br_if 12 (;@2;)
                                br 11 (;@3;)
                              end
                              i32.const 0
                              local.set 2
                              local.get 0
                              i32.const 2
                              i32.const 0
                              local.get 0
                              i32.load offset=12
                              call $fn_210
                              br_if 11 (;@2;)
                              br 10 (;@3;)
                            end
                            local.get 0
                            call $fn_262
                            i32.eqz
                            br_if 6 (;@6;)
                            br 10 (;@2;)
                          end
                          i32.const -1
                          local.set 4
                        end
                        local.get 0
                        local.get 0
                        i32.load offset=44
                        local.get 4
                        i32.add
                        i32.store offset=44
                        local.get 0
                        i32.load
                        i32.load offset=244
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          i32.const 17563
                          i32.const 0
                          call $via_QTS_Dump_27
                          br 9 (;@2;)
                        end
                        i32.const -1
                        local.set 4
                        local.get 0
                        call $fn_595
                        br_if 9 (;@1;)
                        local.get 0
                        local.get 0
                        i64.load offset=16
                        i32.const 0
                        call $fn_226
                        drop
                        local.get 0
                        i32.load
                        local.tee 2
                        local.get 0
                        i64.load offset=16
                        local.get 0
                        i64.load offset=24
                        local.get 2
                        i32.load offset=244
                        call_indirect (type 21)
                        local.tee 12
                        i64.const -4294967296
                        i64.and
                        i64.const 25769803776
                        i64.eq
                        if  ;; label = @11
                          local.get 6
                          i32.const 12
                          i32.add
                          local.get 0
                          i32.load offset=40
                          local.tee 1
                          local.get 0
                          i32.load offset=12
                          local.get 1
                          i32.sub
                          call $via_QTS_Dump_380
                          local.set 1
                          local.get 0
                          i32.load
                          local.tee 2
                          local.get 2
                          i32.load offset=16
                          i64.load offset=136
                          local.get 0
                          i32.load offset=4
                          local.get 1
                          i32.const 1
                          i32.add
                          local.get 6
                          i32.load offset=12
                          i32.const 1
                          i32.add
                          i32.const 0
                          call $fn_348
                          br 10 (;@1;)
                        end
                        local.get 0
                        local.get 12
                        i32.const 0
                        call $fn_226
                        local.get 0
                        i32.load
                        local.get 12
                        call $fn_19
                        br_if 9 (;@1;)
                        local.get 0
                        i32.load offset=52
                        i32.const 52
                        call $fn_20
                        local.get 0
                        call $fn_23
                        i32.eqz
                        br_if 4 (;@6;)
                        br 9 (;@1;)
                      end
                      i32.const -1
                      local.set 4
                      local.get 0
                      local.get 0
                      i64.load offset=16
                      i32.const 1
                      call $fn_226
                      br_if 8 (;@1;)
                      local.get 0
                      call $fn_23
                      i32.eqz
                      br_if 3 (;@6;)
                      br 8 (;@1;)
                    end
                    i32.const 0
                    local.set 2
                    local.get 0
                    i32.const 0
                    i32.const 0
                    call $fn_856
                    br_if 6 (;@2;)
                    br 5 (;@3;)
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i64.load offset=16
                      local.tee 12
                      i64.const 32
                      i64.shr_u
                      local.tee 13
                      i64.eqz
                      i32.eqz
                      if  ;; label = @10
                        local.get 13
                        i32.wrap_i64
                        i32.const 7
                        i32.ne
                        br_if 1 (;@9;)
                        i32.const 176
                        local.set 3
                      end
                      local.get 0
                      i32.const 52
                      i32.add
                      i32.load
                      local.get 3
                      call $fn_20
                      local.get 0
                      i32.load offset=52
                      i32.const 256
                      i32.add
                      local.get 12
                      i32.wrap_i64
                      call $via_QTS_bjson_encode_31
                      br 1 (;@8;)
                    end
                    local.get 0
                    local.get 12
                    i32.const 0
                    call $fn_226
                    i32.const 0
                    i32.lt_s
                    br_if 6 (;@2;)
                  end
                  local.get 0
                  call $fn_23
                  br_if 5 (;@2;)
                  br 1 (;@6;)
                end
                local.get 0
                i32.const 125
                call $fn_43
                br_if 1 (;@5;)
              end
              i32.const 0
              local.set 2
              br 2 (;@3;)
            end
            i32.const 0
            local.set 4
          end
          local.get 0
          i32.load
          local.get 4
          call $fn_25
          br 1 (;@2;)
        end
        local.get 6
        i32.const -1
        i32.store offset=12
        local.get 1
        i32.const 1
        i32.gt_u
        local.set 10
        loop  ;; label = @3
          local.get 0
          i32.load offset=52
          local.set 3
          block  ;; label = @4
            block  ;; label = @5
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block (result i32)  ;; label = @15
                                  block (result i32)  ;; label = @16
                                    local.get 0
                                    i32.load offset=8
                                    local.tee 1
                                    i32.const -89
                                    i32.ne
                                    local.tee 4
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 10
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 0
                                        i32.const 11703
                                        i32.const 0
                                        call $via_QTS_Dump_27
                                        br 16 (;@2;)
                                      end
                                      local.get 0
                                      i32.load offset=12
                                      local.set 5
                                      local.get 0
                                      call $fn_23
                                      br_if 15 (;@2;)
                                      local.get 9
                                      i32.eqz
                                      local.get 0
                                      i32.load offset=8
                                      local.tee 1
                                      i32.const 40
                                      i32.ne
                                      i32.or
                                      br_if 4 (;@13;)
                                      i32.const 1
                                      br 1 (;@16;)
                                    end
                                    local.get 1
                                    i32.const -126
                                    i32.ne
                                    local.get 2
                                    i32.or
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 6
                                      i32.load offset=12
                                      i32.const 0
                                      i32.ge_s
                                      if  ;; label = @18
                                        local.get 0
                                        i32.const 11651
                                        i32.const 0
                                        call $via_QTS_Dump_27
                                        br 16 (;@2;)
                                      end
                                      local.get 0
                                      i32.load offset=12
                                      local.set 8
                                      i32.const 3
                                      local.set 5
                                      i32.const 0
                                      local.set 1
                                      i32.const 1
                                      br 2 (;@15;)
                                    end
                                    local.get 9
                                    i32.eqz
                                    local.get 1
                                    i32.const 40
                                    i32.ne
                                    i32.or
                                    br_if 2 (;@14;)
                                    i32.const 0
                                  end
                                  local.set 1
                                  local.get 0
                                  i32.load offset=12
                                  local.set 8
                                  local.get 0
                                  call $fn_23
                                  br_if 13 (;@2;)
                                  i32.const 0
                                  local.set 5
                                  local.get 2
                                  if  ;; label = @16
                                    i32.const 0
                                    local.set 7
                                    local.get 2
                                    local.set 5
                                    br 12 (;@4;)
                                  end
                                  i32.const 0
                                end
                                local.set 11
                                i32.const 0
                                local.set 7
                                i32.const 1
                                local.set 4
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              local.get 3
                                              call $fn_152
                                              local.tee 2
                                              i32.const 189
                                              i32.sub
                                              br_table 2 (;@19;) 16 (;@5;) 16 (;@5;) 16 (;@5;) 1 (;@20;) 4 (;@17;) 0 (;@21;)
                                            end
                                            block  ;; label = @21
                                              local.get 2
                                              i32.const 67
                                              i32.sub
                                              br_table 3 (;@18;) 16 (;@5;) 16 (;@5;) 16 (;@5;) 6 (;@15;) 0 (;@21;)
                                            end
                                            local.get 2
                                            i32.const 182
                                            i32.eq
                                            br_if 4 (;@16;)
                                            local.get 2
                                            i32.const 61
                                            i32.ne
                                            br_if 15 (;@5;)
                                            local.get 3
                                            i32.load offset=256
                                            local.get 3
                                            i32.load offset=280
                                            i32.add
                                            i32.const 62
                                            i32.store8
                                            br 13 (;@7;)
                                          end
                                          local.get 3
                                          i32.load offset=256
                                          local.get 3
                                          i32.load offset=280
                                          i32.add
                                          local.tee 2
                                          i32.const 62
                                          i32.store8
                                          local.get 2
                                          i32.load offset=6 align=1
                                          local.set 2
                                          local.get 3
                                          local.get 3
                                          i32.load offset=280
                                          i32.const 5
                                          i32.add
                                          i32.store offset=260
                                          local.get 0
                                          i32.const 106
                                          i32.const -1
                                          call $fn_35
                                          local.set 4
                                          local.get 0
                                          local.get 2
                                          call $fn_36
                                          local.get 0
                                          i32.load offset=52
                                          i32.const 6
                                          call $fn_20
                                          local.get 0
                                          local.get 4
                                          call $fn_36
                                          br 12 (;@7;)
                                        end
                                        local.get 3
                                        i32.load offset=256
                                        local.get 3
                                        i32.load offset=280
                                        i32.add
                                        i32.const 190
                                        i32.store8
                                        i32.const 189
                                        br 12 (;@6;)
                                      end
                                      local.get 3
                                      i32.load offset=256
                                      local.get 3
                                      i32.load offset=280
                                      i32.add
                                      i32.const 68
                                      i32.store8
                                      br 9 (;@8;)
                                    end
                                    local.get 3
                                    i32.load offset=256
                                    local.get 3
                                    i32.load offset=280
                                    i32.add
                                    local.tee 2
                                    i32.const 68
                                    i32.store8
                                    local.get 2
                                    i32.load offset=2 align=1
                                    local.set 2
                                    local.get 3
                                    local.get 3
                                    i32.load offset=280
                                    i32.const 1
                                    i32.add
                                    i32.store offset=260
                                    local.get 0
                                    i32.const 106
                                    i32.const -1
                                    call $fn_35
                                    local.set 4
                                    local.get 0
                                    local.get 2
                                    call $fn_36
                                    local.get 0
                                    i32.load offset=52
                                    i32.const 6
                                    call $fn_20
                                    local.get 0
                                    local.get 4
                                    call $fn_36
                                    br 8 (;@8;)
                                  end
                                  local.get 3
                                  i32.load offset=256
                                  local.get 3
                                  i32.load offset=280
                                  i32.add
                                  local.set 2
                                  local.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    i32.const 50
                                    local.set 7
                                    local.get 11
                                    local.get 2
                                    i32.load offset=1 align=1
                                    i32.const 62
                                    i32.ne
                                    i32.or
                                    i32.eqz
                                    br_if 12 (;@4;)
                                  end
                                  local.get 3
                                  local.get 2
                                  i32.load16_u offset=5 align=1
                                  call $fn_857
                                  i32.eqz
                                  if  ;; label = @16
                                    i32.const 182
                                    local.set 7
                                    br 11 (;@5;)
                                  end
                                  i32.const 186
                                  local.set 7
                                  local.get 2
                                  i32.const 186
                                  i32.store8
                                  br 10 (;@5;)
                                end
                                local.get 3
                                i32.load offset=256
                                local.get 3
                                i32.load offset=280
                                i32.add
                                i32.const 67
                                i32.store8
                                i32.const 67
                                br 8 (;@6;)
                              end
                              local.get 1
                              i32.const 91
                              i32.eq
                              br_if 2 (;@11;)
                              local.get 1
                              i32.const 46
                              i32.ne
                              br_if 4 (;@9;)
                              local.get 0
                              i32.load offset=12
                              local.set 5
                              local.get 0
                              call $fn_23
                              br_if 11 (;@2;)
                              br 1 (;@12;)
                            end
                            local.get 1
                            i32.const 91
                            i32.eq
                            br_if 2 (;@10;)
                          end
                          local.get 0
                          local.get 5
                          call $fn_98
                          block  ;; label = @12
                            local.get 0
                            i32.load offset=8
                            local.tee 1
                            i32.const -87
                            i32.eq
                            if  ;; label = @13
                              local.get 3
                              call $fn_152
                              i32.const 53
                              i32.eq
                              if  ;; label = @14
                                local.get 0
                                i32.const 9462
                                i32.const 0
                                call $via_QTS_Dump_27
                                br 12 (;@2;)
                              end
                              local.get 4
                              i32.eqz
                              if  ;; label = @14
                                local.get 0
                                local.get 6
                                i32.const 12
                                i32.add
                                i32.const 1
                                call $fn_445
                              end
                              local.get 0
                              i32.load offset=52
                              i32.const 189
                              call $fn_20
                              local.get 0
                              local.get 0
                              i32.load offset=16
                              call $fn_29
                              local.get 0
                              i32.load offset=52
                              local.tee 1
                              i32.const 256
                              i32.add
                              local.get 1
                              i32.load16_u offset=188
                              call $via_QTS_bjson_encode_26
                              br 1 (;@12;)
                            end
                            local.get 1
                            i32.const -125
                            i32.eq
                            local.get 1
                            i32.const 39
                            i32.add
                            i32.const -47
                            i32.gt_u
                            i32.or
                            i32.eqz
                            if  ;; label = @13
                              local.get 0
                              i32.const 15291
                              i32.const 0
                              call $via_QTS_Dump_27
                              br 11 (;@2;)
                            end
                            local.get 3
                            call $fn_152
                            i32.const 53
                            i32.eq
                            if  ;; label = @13
                              local.get 0
                              local.get 0
                              i32.load
                              local.get 0
                              i32.load offset=16
                              call $fn_87
                              local.tee 12
                              i32.const 1
                              call $fn_226
                              local.get 0
                              i32.load
                              local.get 12
                              call $fn_19
                              br_if 11 (;@2;)
                              local.get 0
                              i32.load offset=52
                              i32.const 71
                              call $fn_20
                              br 1 (;@12;)
                            end
                            local.get 4
                            i32.eqz
                            if  ;; label = @13
                              local.get 0
                              local.get 6
                              i32.const 12
                              i32.add
                              i32.const 1
                              call $fn_445
                            end
                            local.get 0
                            i32.load offset=52
                            i32.const 61
                            call $fn_20
                            local.get 0
                            local.get 0
                            i32.load offset=16
                            call $fn_29
                          end
                          local.get 0
                          call $fn_23
                          br_if 9 (;@2;)
                          br 8 (;@3;)
                        end
                        local.get 0
                        i32.load offset=12
                        local.set 5
                      end
                      local.get 3
                      call $fn_152
                      local.get 4
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        local.get 6
                        i32.const 12
                        i32.add
                        i32.const 1
                        call $fn_445
                      end
                      i32.const -1
                      local.set 4
                      local.get 0
                      call $fn_23
                      br_if 8 (;@1;)
                      local.get 0
                      call $fn_166
                      br_if 8 (;@1;)
                      local.get 0
                      i32.const 93
                      call $fn_43
                      br_if 8 (;@1;)
                      local.get 0
                      local.get 5
                      call $fn_98
                      local.get 0
                      i32.load offset=52
                      local.set 1
                      i32.const 53
                      i32.eq
                      if  ;; label = @10
                        local.get 1
                        i32.const 71
                        call $fn_20
                        br 7 (;@3;)
                      end
                      local.get 1
                      i32.const 67
                      call $fn_20
                      br 6 (;@3;)
                    end
                    i32.const 0
                    local.set 4
                    local.get 6
                    i32.load offset=12
                    local.tee 1
                    i32.const 0
                    i32.lt_s
                    br_if 7 (;@1;)
                    local.get 3
                    i32.const 256
                    i32.add
                    i32.const 180
                    call $fn_21
                    local.get 0
                    i32.const 52
                    i32.add
                    i32.load
                    i32.const 256
                    i32.add
                    local.get 1
                    call $via_QTS_bjson_encode_31
                    local.get 0
                    i32.load offset=52
                    local.tee 0
                    i32.load offset=292
                    local.get 1
                    i32.const 20
                    i32.mul
                    i32.add
                    local.get 0
                    i32.load offset=260
                    i32.store offset=4
                    block  ;; label = @9
                      local.get 3
                      call $fn_152
                      local.tee 0
                      i32.const 61
                      i32.eq
                      if (result i32)  ;; label = @10
                        i32.const 193
                      else
                        local.get 0
                        i32.const 67
                        i32.ne
                        br_if 1 (;@9;)
                        i32.const 194
                      end
                      local.set 0
                      local.get 3
                      i32.load offset=256
                      local.get 3
                      i32.load offset=280
                      i32.add
                      local.get 0
                      i32.store8
                      br 8 (;@1;)
                    end
                    local.get 3
                    i32.const -1
                    i32.store offset=280
                    br 7 (;@1;)
                  end
                  i32.const 67
                  br 1 (;@6;)
                end
                i32.const 61
              end
              local.set 7
              i32.const 2
              local.set 4
            end
            local.get 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            local.get 6
            i32.const 12
            i32.add
            local.get 4
            call $fn_445
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.const 3
              i32.eq
              if  ;; label = @6
                local.get 0
                i32.const 1
                local.get 6
                i32.const 8
                i32.add
                call $fn_856
                br_if 4 (;@2;)
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 5
                i32.const 2
                i32.ne
                local.tee 2
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.load offset=52
                  i32.const 182
                  call $fn_20
                  local.get 0
                  i32.const 118
                  call $fn_29
                  local.get 0
                  i32.load offset=52
                  i32.const 256
                  i32.add
                  i32.const 0
                  call $via_QTS_bjson_encode_26
                  local.get 0
                  i32.load offset=52
                  i32.const 53
                  call $fn_20
                  local.get 0
                  i32.load offset=52
                  i32.const 182
                  call $fn_20
                  local.get 0
                  i32.const 117
                  call $fn_29
                  local.get 0
                  i32.load offset=52
                  i32.const 256
                  i32.add
                  i32.const 0
                  call $via_QTS_bjson_encode_26
                  br 1 (;@6;)
                end
                local.get 5
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=52
                i32.const 17
                call $fn_20
              end
              i32.const 0
              local.set 1
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 0
                  i32.load offset=8
                  local.tee 4
                  i32.const 41
                  i32.eq
                  br_if 1 (;@6;)
                  local.get 1
                  i32.const 65535
                  i32.eq
                  if  ;; label = @8
                    local.get 0
                    i32.const 7131
                    i32.const 0
                    call $via_QTS_Dump_27
                    br 6 (;@2;)
                  end
                  local.get 4
                  i32.const -91
                  i32.ne
                  if  ;; label = @8
                    i32.const -1
                    local.set 4
                    local.get 0
                    call $fn_82
                    br_if 7 (;@1;)
                    local.get 1
                    i32.const 1
                    i32.add
                    local.set 1
                    local.get 0
                    i32.load offset=8
                    i32.const 41
                    i32.eq
                    br_if 2 (;@6;)
                    local.get 0
                    i32.const 44
                    call $fn_43
                    i32.eqz
                    br_if 1 (;@7;)
                    br 7 (;@1;)
                  end
                end
                local.get 6
                local.get 1
                i32.store offset=8
                local.get 0
                i32.load offset=52
                i32.const 38
                call $fn_20
                local.get 0
                i32.load offset=52
                i32.const 256
                i32.add
                local.get 1
                i32.const 65535
                i32.and
                call $via_QTS_bjson_encode_26
                local.get 0
                i32.load offset=52
                i32.const 1
                call $fn_20
                local.get 0
                i32.load offset=52
                i32.const 256
                i32.add
                local.get 1
                call $via_QTS_bjson_encode_31
                loop  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i32.load offset=8
                      local.tee 1
                      i32.const -91
                      i32.ne
                      if  ;; label = @10
                        local.get 1
                        i32.const 41
                        i32.eq
                        br_if 2 (;@8;)
                        local.get 0
                        call $fn_82
                        br_if 8 (;@2;)
                        local.get 0
                        i32.load offset=52
                        i32.const 78
                        call $fn_20
                        i32.const 141
                        local.set 1
                        br 1 (;@9;)
                      end
                      i32.const -1
                      local.set 4
                      local.get 0
                      call $fn_23
                      br_if 8 (;@1;)
                      i32.const 79
                      local.set 1
                      local.get 0
                      call $fn_82
                      br_if 8 (;@1;)
                    end
                    local.get 0
                    i32.load offset=52
                    local.get 1
                    call $fn_20
                    local.get 0
                    i32.load offset=8
                    i32.const 41
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 44
                    call $fn_43
                    i32.eqz
                    br_if 1 (;@7;)
                    br 6 (;@2;)
                  end
                end
                local.get 0
                call $fn_23
                br_if 4 (;@2;)
                local.get 0
                i32.load offset=52
                i32.const 14
                call $fn_20
                local.get 0
                local.get 8
                call $fn_98
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 7
                        i32.const 186
                        i32.sub
                        br_table 1 (;@9;) 3 (;@7;) 3 (;@7;) 1 (;@9;) 0 (;@10;)
                      end
                      local.get 7
                      i32.const 50
                      i32.eq
                      br_if 1 (;@8;)
                      local.get 7
                      i32.const 67
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 7
                      i32.const 61
                      i32.ne
                      br_if 2 (;@7;)
                    end
                    local.get 0
                    i32.load offset=52
                    i32.const 24
                    call $fn_20
                    local.get 0
                    i32.load offset=52
                    i32.const 39
                    call $fn_20
                    local.get 0
                    i32.load offset=52
                    i32.const 256
                    i32.add
                    local.get 5
                    i32.const 1
                    i32.eq
                    call $via_QTS_bjson_encode_26
                    i32.const 0
                    local.set 2
                    br 5 (;@3;)
                  end
                  local.get 0
                  i32.load offset=52
                  i32.const 51
                  call $fn_20
                  br 3 (;@4;)
                end
                local.get 2
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.load offset=52
                  i32.const 39
                  call $fn_20
                  local.get 0
                  i32.load offset=52
                  i32.const 256
                  i32.add
                  i32.const 1
                  call $via_QTS_bjson_encode_26
                  local.get 0
                  i32.load offset=52
                  i32.const 17
                  call $fn_20
                  local.get 0
                  i32.load offset=52
                  i32.const 187
                  call $fn_20
                  local.get 0
                  i32.const 8
                  call $fn_29
                  i32.const 0
                  local.set 2
                  local.get 0
                  i32.load offset=52
                  i32.const 256
                  i32.add
                  i32.const 0
                  call $via_QTS_bjson_encode_26
                  local.get 0
                  call $fn_368
                  br 4 (;@3;)
                end
                local.get 0
                i32.load offset=52
                local.set 1
                local.get 5
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 1
                  i32.const 24
                  call $fn_20
                  local.get 0
                  i32.load offset=52
                  i32.const 39
                  call $fn_20
                  local.get 0
                  i32.load offset=52
                  i32.const 256
                  i32.add
                  i32.const 1
                  call $via_QTS_bjson_encode_26
                  i32.const 0
                  local.set 2
                  br 4 (;@3;)
                end
                local.get 1
                i32.const 6
                call $fn_20
                local.get 0
                i32.load offset=52
                i32.const 27
                call $fn_20
                local.get 0
                i32.load offset=52
                i32.const 39
                call $fn_20
                i32.const 0
                local.set 2
                local.get 0
                i32.load offset=52
                i32.const 256
                i32.add
                i32.const 0
                call $via_QTS_bjson_encode_26
                br 3 (;@3;)
              end
              local.get 6
              local.get 1
              i32.store offset=8
              local.get 0
              call $fn_23
              br_if 3 (;@2;)
            end
            local.get 0
            local.get 8
            call $fn_98
            local.get 0
            i32.load offset=52
            local.set 1
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 7
                    i32.const 186
                    i32.sub
                    br_table 1 (;@7;) 3 (;@5;) 3 (;@5;) 1 (;@7;) 0 (;@8;)
                  end
                  local.get 7
                  i32.const 50
                  i32.eq
                  br_if 1 (;@6;)
                  local.get 7
                  i32.const 67
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 7
                  i32.const 61
                  i32.ne
                  br_if 2 (;@5;)
                end
                local.get 1
                i32.const 36
                call $fn_20
                local.get 0
                i32.load offset=52
                i32.const 256
                i32.add
                local.get 6
                i32.load16_u offset=8
                call $via_QTS_bjson_encode_26
                i32.const 0
                local.set 2
                br 3 (;@3;)
              end
              local.get 1
              i32.const 50
              call $fn_20
              local.get 0
              i32.load offset=52
              i32.const 256
              i32.add
              local.get 6
              i32.load16_u offset=8
              call $via_QTS_bjson_encode_26
              br 1 (;@4;)
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  i32.const 1
                  i32.sub
                  br_table 1 (;@6;) 0 (;@7;) 2 (;@5;)
                end
                local.get 1
                i32.const 33
                call $fn_20
                local.get 0
                i32.load offset=52
                i32.const 256
                i32.add
                local.get 6
                i32.load16_u offset=8
                call $via_QTS_bjson_encode_26
                local.get 0
                i32.load offset=52
                i32.const 17
                call $fn_20
                local.get 0
                i32.load offset=52
                i32.const 187
                call $fn_20
                local.get 0
                i32.const 8
                call $fn_29
                i32.const 0
                local.set 2
                local.get 0
                i32.load offset=52
                i32.const 256
                i32.add
                i32.const 0
                call $via_QTS_bjson_encode_26
                local.get 0
                call $fn_368
                br 3 (;@3;)
              end
              local.get 1
              i32.const 33
              call $fn_20
              local.get 0
              i32.load offset=52
              i32.const 256
              i32.add
              local.get 6
              i32.load16_u offset=8
              call $via_QTS_bjson_encode_26
              i32.const 0
              local.set 2
              br 2 (;@3;)
            end
            local.get 1
            i32.const 34
            call $fn_20
            local.get 0
            i32.load offset=52
            i32.const 256
            i32.add
            local.get 6
            i32.load16_u offset=8
            call $via_QTS_bjson_encode_26
            i32.const 0
            local.set 2
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=52
          i32.const 256
          i32.add
          local.get 3
          i32.load16_u offset=188
          call $via_QTS_bjson_encode_26
          local.get 3
          i32.const 1
          i32.store offset=68
          i32.const 0
          local.set 2
          br 0 (;@3;)
        end
        unreachable
      end
      i32.const -1
      local.set 4
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 594
  (func $fn_594 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        i32.const -125
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=24
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=16
        local.set 2
        local.get 0
        i32.load offset=52
        i32.load8_u offset=106
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.const 81
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        i32.const 62
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 6379
      i32.const 0
      call $via_QTS_Dump_27
      i32.const 0
      return
    end
    local.get 0
    i32.load
    local.get 2
    call $fn_32
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_447
          br_if 1 (;@2;)
        end
        local.get 0
        call $fn_23
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load
      local.get 2
      call $fn_25
      i32.const 0
      local.set 2
    end
    local.get 2)
  ;; Function 595
  (func $fn_595 (type 4) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 1
    global.set 0
    local.get 0
    i32.load offset=44
    local.set 2
    i32.const -1
    local.set 7
    block  ;; label = @1
      local.get 0
      i32.load
      local.get 1
      i32.const 40
      i32.add
      i32.const 32
      call $fn_67
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load
        local.get 1
        i32.const 16
        i32.add
        i32.const 1
        call $fn_67
        br_if 0 (;@2;)
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        block  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              local.get 2
              local.tee 6
              local.get 0
              i32.load offset=48
              i32.ge_u
              br_if 2 (;@3;)
              local.get 5
              local.set 8
              i32.const 1
              local.set 5
              local.get 2
              i32.const 1
              i32.add
              local.set 2
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 6
                                i32.load8_u
                                local.tee 3
                                i32.const 91
                                i32.sub
                                br_table 7 (;@7;) 2 (;@12;) 1 (;@13;) 0 (;@14;)
                              end
                              local.get 3
                              i32.const 47
                              i32.ne
                              if  ;; label = @14
                                local.get 2
                                local.set 4
                                local.get 3
                                i32.const 10
                                i32.sub
                                br_table 4 (;@10;) 3 (;@11;) 3 (;@11;) 4 (;@10;) 3 (;@11;)
                              end
                              local.get 8
                              i32.eqz
                              br_if 7 (;@6;)
                              i32.const 47
                              local.set 3
                              br 6 (;@7;)
                            end
                            i32.const 93
                            local.set 3
                            i32.const 0
                            local.set 5
                            br 5 (;@7;)
                          end
                          local.get 1
                          i32.const 40
                          i32.add
                          i32.const 92
                          call $fn_53
                          br_if 9 (;@2;)
                          local.get 6
                          i32.const 2
                          i32.add
                          local.set 4
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 6
                                i32.load8_u offset=1
                                local.tee 3
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 10
                                  i32.sub
                                  br_table 5 (;@10;) 1 (;@14;) 1 (;@14;) 5 (;@10;) 1 (;@14;)
                                end
                                local.get 4
                                local.get 0
                                i32.load offset=48
                                i32.ge_u
                                br_if 11 (;@3;)
                                i32.const 0
                                local.set 3
                                br 1 (;@13;)
                              end
                              local.get 3
                              i32.extend8_s
                              i32.const 0
                              i32.lt_s
                              br_if 1 (;@12;)
                            end
                            local.get 8
                            local.set 5
                            local.get 4
                            local.set 2
                            br 5 (;@7;)
                          end
                          local.get 2
                          i32.const 6
                          local.get 1
                          i32.const 12
                          i32.add
                          call $fn_77
                          local.set 3
                          local.get 4
                          local.get 1
                          i32.load offset=12
                          local.get 3
                          i32.const 1114111
                          i32.gt_u
                          local.tee 4
                          select
                          local.set 2
                          i32.const 7
                          i32.const 6
                          i32.const 0
                          local.get 3
                          i32.const 2097150
                          i32.and
                          i32.const 8232
                          i32.eq
                          select
                          local.get 4
                          select
                          local.tee 5
                          i32.eqz
                          br_if 3 (;@8;)
                          local.get 2
                          local.set 4
                          local.get 5
                          i32.const 7
                          i32.sub
                          br_if 1 (;@10;)
                          br 7 (;@4;)
                        end
                        local.get 3
                        i32.extend8_s
                        i32.const 0
                        i32.ge_s
                        br_if 2 (;@8;)
                        local.get 6
                        i32.const 6
                        local.get 1
                        i32.const 8
                        i32.add
                        call $fn_77
                        local.tee 3
                        i32.const 1114112
                        i32.ge_u
                        br_if 6 (;@4;)
                        local.get 3
                        i32.const 2097150
                        i32.and
                        i32.const 8232
                        i32.ne
                        br_if 1 (;@9;)
                      end
                      local.get 0
                      local.get 4
                      i32.const 1
                      i32.sub
                      i32.const 10454
                      i32.const 0
                      call $via_QTS_Dump_122
                      br 7 (;@2;)
                    end
                    local.get 1
                    i32.load offset=8
                    local.set 2
                  end
                  local.get 8
                  local.set 5
                end
                local.get 1
                i32.const 40
                i32.add
                local.get 3
                call $via_QTS_Dump_171
                i32.eqz
                br_if 1 (;@5;)
                br 4 (;@2;)
              end
            end
            loop  ;; label = @5
              local.get 1
              local.get 2
              i32.const 1
              i32.add
              local.tee 4
              i32.store offset=12
              block  ;; label = @6
                local.get 2
                i32.load8_s
                local.tee 3
                i32.const 0
                i32.ge_s
                br_if 0 (;@6;)
                local.get 2
                i32.const 6
                local.get 1
                i32.const 12
                i32.add
                call $fn_77
                local.tee 3
                i32.const 1114112
                i32.lt_u
                br_if 0 (;@6;)
                local.get 4
                local.set 2
                br 2 (;@4;)
              end
              local.get 3
              call $via_QTS_Eval_378
              if  ;; label = @6
                local.get 1
                i32.const 16
                i32.add
                local.get 3
                call $via_QTS_Dump_171
                br_if 4 (;@2;)
                local.get 1
                i32.load offset=12
                local.set 2
                br 1 (;@5;)
              end
            end
            local.get 1
            i32.const 40
            i32.add
            call $fn_60
            local.tee 9
            i64.const 25769803776
            i64.ne
            local.get 1
            i32.const 16
            i32.add
            call $fn_60
            local.tee 10
            i64.const 25769803776
            i64.ne
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load
              local.get 9
              call $fn_19
              local.get 0
              i32.load
              local.get 10
              call $fn_19
              br 4 (;@1;)
            end
            local.get 0
            local.get 2
            i32.store offset=44
            local.get 0
            local.get 10
            i64.store offset=24
            local.get 0
            local.get 9
            i64.store offset=16
            local.get 0
            i32.const -124
            i32.store offset=8
            i32.const 0
            local.set 7
            br 3 (;@1;)
          end
          local.get 0
          local.get 2
          i32.const 1
          i32.sub
          i32.const 16622
          i32.const 0
          call $via_QTS_Dump_122
          br 1 (;@2;)
        end
        local.get 0
        i32.const 10491
        i32.const 0
        call $via_QTS_Dump_27
      end
      local.get 1
      i32.load offset=40
      i32.load offset=16
      local.tee 0
      i32.const 16
      i32.add
      local.get 1
      i32.load offset=44
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
      local.get 1
      i32.load offset=16
      i32.load offset=16
      local.tee 0
      i32.const 16
      i32.add
      local.get 1
      i32.load offset=20
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 1
    i32.const -64
    i32.sub
    global.set 0
    local.get 7)
  ;; Function 596
  (func $fn_596 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    i32.const -1
    local.set 2
    i32.const 1
    local.set 3
    loop  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 1
        call $fn_186
        br_if 0 (;@2;)
        local.get 3
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=52
          i32.const -1
          i32.store offset=280
        end
        local.get 0
        i32.load offset=8
        i32.const 44
        i32.ne
        if  ;; label = @3
          i32.const 0
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        call $fn_23
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=52
        i32.const 14
        call $fn_20
        i32.const 0
        local.set 3
        br 1 (;@1;)
      end
    end
    local.get 2)
  ;; Function 597
  (func $fn_597 (type 1) (param i32 i32 i32) (result i32)
    (local i32)
    loop  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 0
        i32.ge_s
        if (result i32)  ;; label = @3
          local.get 1
          local.get 2
          i32.ne
          br_if 1 (;@2;)
          i32.const 1
        else
          i32.const 0
        end
        return
      end
      local.get 0
      i32.load offset=204
      local.get 1
      i32.const 3
      i32.shl
      i32.add
      i32.load
      local.set 1
      br 0 (;@1;)
    end
    unreachable)
  ;; Function 598
  (func $fn_598 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load offset=56
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load8_u offset=106
          i32.const 1
          i32.and
          if  ;; label = @4
            block  ;; label = @5
              local.get 3
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=64
              i32.eqz
              br_if 0 (;@5;)
              i32.const 9324
              local.set 3
              br 3 (;@2;)
            end
            i32.const 16238
            local.set 3
            local.get 2
            i32.const 62
            i32.eq
            local.get 2
            i32.const 81
            i32.eq
            i32.or
            local.get 2
            i32.const 46
            i32.sub
            i32.const -10
            i32.gt_u
            i32.or
            br_if 2 (;@2;)
            i32.const 0
            local.set 2
            local.get 1
            i32.load offset=132
            local.tee 3
            i32.const 0
            local.get 3
            i32.const 0
            i32.gt_s
            select
            local.set 6
            loop  ;; label = @5
              local.get 2
              local.get 6
              i32.eq
              br_if 2 (;@3;)
              i32.const 16201
              local.set 3
              local.get 1
              i32.load offset=124
              local.get 2
              i32.const 20
              i32.mul
              i32.add
              i32.load
              local.tee 4
              i32.const 62
              i32.eq
              local.get 4
              i32.const 81
              i32.eq
              i32.or
              br_if 3 (;@2;)
              local.get 2
              i32.const 1
              i32.add
              local.set 2
              local.get 4
              i32.const 46
              i32.sub
              i32.const -9
              i32.lt_u
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load16_u offset=104
          local.tee 2
          i32.const 1538
          i32.eq
          br_if 0 (;@3;)
          local.get 2
          i32.const 8
          i32.shr_u
          i32.const 3
          i32.sub
          br_table 0 (;@3;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;)
        end
        i32.const 0
        local.set 4
        local.get 1
        i32.load offset=132
        local.tee 2
        i32.const 0
        local.get 2
        i32.const 0
        i32.gt_s
        select
        local.set 8
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 2
          local.get 8
          i32.eq
          br_if 2 (;@1;)
          i32.const 0
          local.set 3
          block  ;; label = @4
            local.get 1
            i32.load offset=124
            local.tee 5
            local.get 2
            i32.const 20
            i32.mul
            i32.add
            i32.load
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            loop  ;; label = @5
              block  ;; label = @6
                local.get 2
                local.get 3
                i32.eq
                if  ;; label = @7
                  i32.const 0
                  local.set 3
                  local.get 1
                  i32.load offset=120
                  local.tee 5
                  i32.const 0
                  local.get 5
                  i32.const 0
                  i32.gt_s
                  select
                  local.set 5
                  loop  ;; label = @8
                    local.get 3
                    local.get 5
                    i32.eq
                    br_if 4 (;@4;)
                    local.get 6
                    local.get 1
                    i32.load offset=112
                    local.get 3
                    i32.const 20
                    i32.mul
                    i32.add
                    local.tee 7
                    i32.load
                    i32.eq
                    if  ;; label = @9
                      local.get 7
                      i32.load offset=4
                      i32.eqz
                      br_if 3 (;@6;)
                    end
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 3
                    br 0 (;@8;)
                  end
                  unreachable
                end
                local.get 3
                i32.const 20
                i32.mul
                local.set 7
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                local.get 5
                local.get 7
                i32.add
                i32.load
                local.get 6
                i32.ne
                br_if 1 (;@5;)
              end
            end
            i32.const 4742
            local.set 3
            br 2 (;@2;)
          end
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 0
      local.get 3
      i32.const 0
      call $via_QTS_Dump_27
      i32.const -1
      local.set 4
    end
    local.get 4)
  ;; Function 599
  (func $fn_599 (type 0) (param i32 i32)
    local.get 0
    local.get 1
    i32.store offset=52
    local.get 1
    i32.const 41
    call $fn_20
    local.get 0
    local.get 0
    i32.load offset=52
    i32.load offset=4
    i32.store offset=52
    local.get 1
    local.get 0
    i64.const 8589934592
    call $fn_367
    local.tee 1
    i32.store offset=8
    local.get 0
    i32.load offset=52
    i32.const 3
    call $fn_20
    local.get 0
    i32.load offset=52
    i32.const 256
    i32.add
    local.get 1
    call $via_QTS_bjson_encode_31
    local.get 0
    i32.load offset=52
    i32.const 77
    call $fn_20)
