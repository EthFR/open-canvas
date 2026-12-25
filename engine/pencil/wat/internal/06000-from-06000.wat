  ;; Function 6000
  ;; Public source: copysignl | match: close
  (func $fn_6000 (type 241) (param i32 i64 i64 i64)
    local.get 0
    local.get 1
    i64.store
    local.get 0
    local.get 2
    i64.const 281474976710655
    i64.and
    local.get 2
    i64.const 9223090561878065152
    i64.and
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.get 3
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.const 32768
    i32.and
    i32.or
    i64.extend_i32_u
    i64.const 48
    i64.shl
    i64.or
    i64.store offset=8)
  ;; Function 6001
  ;; Public source: scanexp | match: close
  (func $fn_6001 (type 58) (param i32 i32) (result i64)
    (local i32 i32 i32 i32 i64)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  local.get 0
                  i32.load offset=4
                  local.tee 2
                  local.get 0
                  i32.load offset=104
                  i32.ne
                  if  ;; label = @8
                    local.get 0
                    local.get 2
                    i32.const 1
                    i32.add
                    i32.store offset=4
                    local.get 2
                    i32.load8_u
                    br 1 (;@7;)
                  end
                  local.get 0
                  call $fn_417
                end
                local.tee 2
                i32.const 43
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 0 (;@6;) 1 (;@5;)
              end
              local.get 2
              i32.const 45
              i32.eq
              local.set 5
              block (result i32)  ;; label = @6
                local.get 0
                i32.load offset=4
                local.tee 3
                local.get 0
                i32.load offset=104
                i32.ne
                if  ;; label = @7
                  local.get 0
                  local.get 3
                  i32.const 1
                  i32.add
                  i32.store offset=4
                  local.get 3
                  i32.load8_u
                  br 1 (;@6;)
                end
                local.get 0
                call $fn_417
              end
              local.tee 3
              i32.const 58
              i32.sub
              local.set 4
              local.get 1
              i32.eqz
              br_if 1 (;@4;)
              local.get 4
              i32.const -11
              i32.gt_u
              br_if 1 (;@4;)
              local.get 0
              i64.load offset=112
              i64.const 0
              i64.ge_s
              br_if 2 (;@3;)
              br 4 (;@1;)
            end
            local.get 2
            i32.const 58
            i32.sub
            local.set 4
            local.get 2
            local.set 3
          end
          local.get 4
          i32.const -11
          i32.le_u
          if  ;; label = @4
            local.get 0
            i64.load offset=112
            i64.const 0
            i64.lt_s
            br_if 3 (;@1;)
            br 2 (;@2;)
          end
          block  ;; label = @4
            local.get 3
            i32.const 48
            i32.sub
            i32.const 10
            i32.ge_u
            br_if 0 (;@4;)
            i32.const 0
            local.set 2
            loop  ;; label = @5
              local.get 3
              local.get 2
              i32.const 10
              i32.mul
              i32.add
              block (result i32)  ;; label = @6
                local.get 0
                i32.load offset=4
                local.tee 2
                local.get 0
                i32.load offset=104
                i32.ne
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  i32.const 1
                  i32.add
                  i32.store offset=4
                  local.get 2
                  i32.load8_u
                  br 1 (;@6;)
                end
                local.get 0
                call $fn_417
              end
              local.set 3
              i32.const 48
              i32.sub
              local.set 2
              local.get 2
              i32.const 214748364
              i32.lt_s
              local.get 3
              i32.const 48
              i32.sub
              local.tee 1
              i32.const 9
              i32.le_u
              i32.and
              br_if 0 (;@5;)
            end
            local.get 2
            i64.extend_i32_s
            local.set 6
            local.get 1
            i32.const 10
            i32.ge_u
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 3
              i64.extend_i32_u
              local.get 6
              i64.const 10
              i64.mul
              i64.add
              local.set 6
              block (result i32)  ;; label = @6
                local.get 0
                i32.load offset=4
                local.tee 1
                local.get 0
                i32.load offset=104
                i32.ne
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  i32.const 1
                  i32.add
                  i32.store offset=4
                  local.get 1
                  i32.load8_u
                  br 1 (;@6;)
                end
                local.get 0
                call $fn_417
              end
              local.tee 3
              i32.const 48
              i32.sub
              local.tee 1
              i32.const 9
              i32.le_u
              local.get 6
              i64.const 48
              i64.sub
              local.tee 6
              i64.const 92233720368547758
              i64.lt_s
              i32.and
              br_if 0 (;@5;)
            end
            local.get 1
            i32.const 10
            i32.ge_u
            br_if 0 (;@4;)
            loop  ;; label = @5
              block (result i32)  ;; label = @6
                local.get 0
                i32.load offset=4
                local.tee 1
                local.get 0
                i32.load offset=104
                i32.ne
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  i32.const 1
                  i32.add
                  i32.store offset=4
                  local.get 1
                  i32.load8_u
                  br 1 (;@6;)
                end
                local.get 0
                call $fn_417
              end
              i32.const 48
              i32.sub
              i32.const 10
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i64.load offset=112
          i64.const 0
          i64.ge_s
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=4
            i32.const 1
            i32.sub
            i32.store offset=4
          end
          i64.const 0
          local.get 6
          i64.sub
          local.get 6
          local.get 5
          select
          return
        end
        local.get 0
        local.get 0
        i32.load offset=4
        i32.const 1
        i32.sub
        i32.store offset=4
      end
      local.get 0
      local.get 0
      i32.load offset=4
      i32.const 1
      i32.sub
      i32.store offset=4
    end
    i64.const -9223372036854775808)
  ;; Function 6002
  ;; Public source: __floatscan | match: close
  (func $fn_6002 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 f64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 14
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 2
        i32.gt_u
        br_if 0 (;@2;)
        local.get 2
        i32.const 2
        i32.shl
        local.tee 2
        i32.load offset=897452
        local.set 17
        local.get 2
        i32.load offset=897440
        local.set 16
        loop  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 2
            local.get 1
            i32.load offset=104
            i32.ne
            if  ;; label = @5
              local.get 1
              local.get 2
              i32.const 1
              i32.add
              i32.store offset=4
              local.get 2
              i32.load8_u
              br 1 (;@4;)
            end
            local.get 1
            call $fn_417
          end
          local.tee 2
          i32.const 32
          i32.eq
          local.get 2
          i32.const 9
          i32.sub
          i32.const 5
          i32.lt_u
          i32.or
          br_if 0 (;@3;)
        end
        i32.const 1
        local.set 10
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 43
            i32.sub
            br_table 0 (;@4;) 1 (;@3;) 0 (;@4;) 1 (;@3;)
          end
          i32.const -1
          i32.const 1
          local.get 2
          i32.const 45
          i32.eq
          select
          local.set 10
          local.get 1
          i32.load offset=4
          local.tee 2
          local.get 1
          i32.load offset=104
          i32.ne
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.const 1
            i32.add
            i32.store offset=4
            local.get 2
            i32.load8_u
            local.set 2
            br 1 (;@3;)
          end
          local.get 1
          call $fn_417
          local.set 2
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.const -33
                    i32.and
                    local.tee 7
                    i32.const 73
                    i32.eq
                    if  ;; label = @9
                      i32.const 0
                      local.set 2
                      block  ;; label = @10
                        loop  ;; label = @11
                          local.get 2
                          local.tee 7
                          i32.const 7
                          i32.eq
                          br_if 1 (;@10;)
                          block (result i32)  ;; label = @12
                            local.get 1
                            i32.load offset=4
                            local.tee 2
                            local.get 1
                            i32.load offset=104
                            i32.ne
                            if  ;; label = @13
                              local.get 1
                              local.get 2
                              i32.const 1
                              i32.add
                              i32.store offset=4
                              local.get 2
                              i32.load8_u
                              br 1 (;@12;)
                            end
                            local.get 1
                            call $fn_417
                          end
                          local.set 13
                          local.get 7
                          i32.const 1
                          i32.add
                          local.set 2
                          local.get 7
                          i32.load8_s offset=24633
                          local.get 13
                          i32.const 32
                          i32.or
                          i32.eq
                          br_if 0 (;@11;)
                        end
                        local.get 2
                        i32.const 3
                        i32.ne
                        if  ;; label = @11
                          local.get 2
                          i32.const 8
                          i32.eq
                          local.tee 13
                          br_if 1 (;@10;)
                          local.get 3
                          i32.const 0
                          i32.ne
                          local.set 6
                          local.get 3
                          i32.eqz
                          br_if 3 (;@8;)
                          local.get 7
                          i32.const 3
                          i32.lt_u
                          br_if 3 (;@8;)
                          local.get 13
                          br_if 1 (;@10;)
                        end
                        local.get 1
                        i64.load offset=112
                        local.tee 21
                        i64.const 0
                        i64.ge_s
                        if  ;; label = @11
                          local.get 1
                          local.get 1
                          i32.load offset=4
                          i32.const 1
                          i32.sub
                          i32.store offset=4
                        end
                        local.get 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 2
                        i32.const 4
                        i32.lt_u
                        br_if 0 (;@10;)
                        local.get 21
                        i64.const 0
                        i64.lt_s
                        local.set 3
                        loop  ;; label = @11
                          local.get 3
                          i32.eqz
                          if  ;; label = @12
                            local.get 1
                            local.get 1
                            i32.load offset=4
                            i32.const 1
                            i32.sub
                            i32.store offset=4
                          end
                          local.get 2
                          i32.const 1
                          i32.sub
                          local.tee 2
                          i32.const 3
                          i32.gt_u
                          br_if 0 (;@11;)
                        end
                      end
                      i64.const 0
                      local.set 21
                      global.get 0
                      i32.const 16
                      i32.sub
                      local.tee 7
                      global.set 0
                      local.get 10
                      f32.convert_i32_s
                      f32.const inf (;=inf;)
                      f32.mul
                      i32.reinterpret_f32
                      local.tee 3
                      i32.const 8388607
                      i32.and
                      local.set 10
                      block (result i32)  ;; label = @10
                        local.get 3
                        i32.const 23
                        i32.shr_u
                        local.tee 2
                        i32.const 255
                        i32.and
                        local.tee 1
                        if  ;; label = @11
                          local.get 1
                          i32.const 255
                          i32.ne
                          if  ;; label = @12
                            local.get 10
                            i64.extend_i32_u
                            i64.const 25
                            i64.shl
                            local.set 21
                            local.get 2
                            i32.const 255
                            i32.and
                            i32.const 16256
                            i32.add
                            br 2 (;@10;)
                          end
                          local.get 10
                          i64.extend_i32_u
                          i64.const 25
                          i64.shl
                          local.set 21
                          i32.const 32767
                          br 1 (;@10;)
                        end
                        i32.const 0
                        local.get 10
                        i32.eqz
                        br_if 0 (;@10;)
                        drop
                        local.get 7
                        local.get 10
                        i64.extend_i32_u
                        i64.const 0
                        local.get 10
                        i32.clz
                        local.tee 1
                        i32.const 81
                        i32.add
                        call $fn_739
                        local.get 7
                        i64.load offset=8
                        i64.const 281474976710656
                        i64.xor
                        local.set 21
                        local.get 7
                        i64.load
                        local.set 22
                        i32.const 16265
                        local.get 1
                        i32.sub
                      end
                      local.set 1
                      local.get 14
                      local.get 22
                      i64.store
                      local.get 14
                      local.get 1
                      i64.extend_i32_u
                      i64.const 48
                      i64.shl
                      local.get 3
                      i32.const 31
                      i32.shr_u
                      i64.extend_i32_u
                      i64.const 63
                      i64.shl
                      i64.or
                      local.get 21
                      i64.or
                      i64.store offset=8
                      local.get 7
                      i32.const 16
                      i32.add
                      global.set 0
                      local.get 14
                      i64.load offset=8
                      local.set 21
                      local.get 14
                      i64.load
                      local.set 22
                      br 8 (;@1;)
                    end
                    local.get 7
                    i32.const 78
                    i32.ne
                    br_if 4 (;@4;)
                    i32.const 0
                    local.set 2
                    local.get 3
                    i32.const 0
                    i32.ne
                    local.set 6
                    loop  ;; label = @9
                      local.get 2
                      i32.const 2
                      i32.eq
                      br_if 2 (;@7;)
                      block (result i32)  ;; label = @10
                        local.get 1
                        i32.load offset=4
                        local.tee 3
                        local.get 1
                        i32.load offset=104
                        i32.ne
                        if  ;; label = @11
                          local.get 1
                          local.get 3
                          i32.const 1
                          i32.add
                          i32.store offset=4
                          local.get 3
                          i32.load8_u
                          br 1 (;@10;)
                        end
                        local.get 1
                        call $fn_417
                      end
                      local.set 7
                      local.get 2
                      i32.load8_s offset=49546
                      local.get 2
                      i32.const 1
                      i32.add
                      local.set 2
                      local.get 7
                      i32.const 32
                      i32.or
                      i32.eq
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 2
                  i32.const 3
                  i32.ne
                  br_if 1 (;@6;)
                end
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    local.get 1
                    i32.load offset=4
                    local.tee 2
                    local.get 1
                    i32.load offset=104
                    i32.ne
                    if  ;; label = @9
                      local.get 1
                      local.get 2
                      i32.const 1
                      i32.add
                      i32.store offset=4
                      local.get 2
                      i32.load8_u
                      br 1 (;@8;)
                    end
                    local.get 1
                    call $fn_417
                  end
                  i32.const 40
                  i32.eq
                  if  ;; label = @8
                    i32.const 1
                    local.set 2
                    br 1 (;@7;)
                  end
                  i64.const 9223231299366420480
                  local.set 21
                  local.get 1
                  i64.load offset=112
                  i64.const 0
                  i64.lt_s
                  br_if 6 (;@1;)
                  local.get 1
                  local.get 1
                  i32.load offset=4
                  i32.const 1
                  i32.sub
                  i32.store offset=4
                  br 6 (;@1;)
                end
                loop  ;; label = @7
                  block (result i32)  ;; label = @8
                    local.get 1
                    i32.load offset=4
                    local.tee 3
                    local.get 1
                    i32.load offset=104
                    i32.ne
                    if  ;; label = @9
                      local.get 1
                      local.get 3
                      i32.const 1
                      i32.add
                      i32.store offset=4
                      local.get 3
                      i32.load8_u
                      br 1 (;@8;)
                    end
                    local.get 1
                    call $fn_417
                  end
                  local.tee 7
                  i32.const 65
                  i32.sub
                  local.set 3
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 7
                      i32.const 48
                      i32.sub
                      i32.const 10
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const 26
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 7
                      i32.const 95
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 7
                      i32.const 97
                      i32.sub
                      i32.const 26
                      i32.ge_u
                      br_if 1 (;@8;)
                    end
                    local.get 2
                    i32.const 1
                    i32.add
                    local.set 2
                    br 1 (;@7;)
                  end
                end
                i64.const 9223231299366420480
                local.set 21
                local.get 7
                i32.const 41
                i32.eq
                br_if 5 (;@1;)
                local.get 1
                i64.load offset=112
                local.tee 22
                i64.const 0
                i64.ge_s
                if  ;; label = @7
                  local.get 1
                  local.get 1
                  i32.load offset=4
                  i32.const 1
                  i32.sub
                  i32.store offset=4
                end
                block  ;; label = @7
                  local.get 6
                  if  ;; label = @8
                    local.get 2
                    br_if 1 (;@7;)
                    br 5 (;@3;)
                  end
                  i32.const 1870720
                  i32.const 28
                  i32.store
                  i64.const 0
                  local.set 22
                  br 2 (;@5;)
                end
                loop  ;; label = @7
                  local.get 22
                  i64.const 0
                  i64.ge_s
                  if  ;; label = @8
                    local.get 1
                    local.get 1
                    i32.load offset=4
                    i32.const 1
                    i32.sub
                    i32.store offset=4
                  end
                  local.get 2
                  i32.const 1
                  i32.sub
                  local.tee 2
                  br_if 0 (;@7;)
                end
                br 3 (;@3;)
              end
              local.get 1
              i64.load offset=112
              i64.const 0
              i64.ge_s
              if  ;; label = @6
                local.get 1
                local.get 1
                i32.load offset=4
                i32.const 1
                i32.sub
                i32.store offset=4
              end
              i32.const 1870720
              i32.const 28
              i32.store
            end
            local.get 1
            i64.const 0
            call $fn_1057
            br 2 (;@2;)
          end
          block  ;; label = @4
            local.get 2
            i32.const 48
            i32.ne
            br_if 0 (;@4;)
            block (result i32)  ;; label = @5
              local.get 1
              i32.load offset=4
              local.tee 7
              local.get 1
              i32.load offset=104
              i32.ne
              if  ;; label = @6
                local.get 1
                local.get 7
                i32.const 1
                i32.add
                i32.store offset=4
                local.get 7
                i32.load8_u
                br 1 (;@5;)
              end
              local.get 1
              call $fn_417
            end
            i32.const -33
            i32.and
            i32.const 88
            i32.eq
            if  ;; label = @5
              global.get 0
              i32.const 432
              i32.sub
              local.tee 5
              global.set 0
              block (result i32)  ;; label = @6
                local.get 1
                i32.load offset=4
                local.tee 2
                local.get 1
                i32.load offset=104
                i32.ne
                if  ;; label = @7
                  local.get 1
                  local.get 2
                  i32.const 1
                  i32.add
                  i32.store offset=4
                  local.get 2
                  i32.load8_u
                  br 1 (;@6;)
                end
                local.get 1
                call $fn_417
              end
              local.set 2
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  loop  ;; label = @8
                    local.get 2
                    i32.const 48
                    i32.ne
                    if  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        i32.const 46
                        i32.ne
                        br_if 4 (;@6;)
                        local.get 1
                        i32.load offset=4
                        local.tee 2
                        local.get 1
                        i32.load offset=104
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 1
                        local.get 2
                        i32.const 1
                        i32.add
                        i32.store offset=4
                        local.get 2
                        i32.load8_u
                        br 3 (;@7;)
                      end
                    else
                      local.get 1
                      i32.load offset=4
                      local.tee 2
                      local.get 1
                      i32.load offset=104
                      i32.ne
                      if (result i32)  ;; label = @10
                        i32.const 1
                        local.set 8
                        local.get 1
                        local.get 2
                        i32.const 1
                        i32.add
                        i32.store offset=4
                        local.get 2
                        i32.load8_u
                      else
                        i32.const 1
                        local.set 8
                        local.get 1
                        call $fn_417
                      end
                      local.set 2
                      br 1 (;@8;)
                    end
                  end
                  local.get 1
                  call $fn_417
                end
                local.tee 2
                i32.const 48
                i32.ne
                if  ;; label = @7
                  i32.const 1
                  local.set 12
                  br 1 (;@6;)
                end
                loop  ;; label = @7
                  local.get 24
                  i64.const 1
                  i64.sub
                  local.set 24
                  block (result i32)  ;; label = @8
                    local.get 1
                    i32.load offset=4
                    local.tee 2
                    local.get 1
                    i32.load offset=104
                    i32.ne
                    if  ;; label = @9
                      local.get 1
                      local.get 2
                      i32.const 1
                      i32.add
                      i32.store offset=4
                      local.get 2
                      i32.load8_u
                      br 1 (;@8;)
                    end
                    local.get 1
                    call $fn_417
                  end
                  local.tee 2
                  i32.const 48
                  i32.eq
                  br_if 0 (;@7;)
                end
                i32.const 1
                local.set 12
                i32.const 1
                local.set 8
              end
              i64.const 4611404543450677248
              local.set 22
              block  ;; label = @6
                loop  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        local.tee 6
                        i32.const 48
                        i32.sub
                        local.tee 13
                        i32.const 10
                        i32.lt_u
                        br_if 0 (;@10;)
                        local.get 2
                        i32.const 46
                        i32.ne
                        local.tee 7
                        local.get 2
                        i32.const 32
                        i32.or
                        local.tee 6
                        i32.const 97
                        i32.sub
                        i32.const 5
                        i32.gt_u
                        i32.and
                        br_if 4 (;@6;)
                        local.get 7
                        br_if 0 (;@10;)
                        local.get 12
                        br_if 2 (;@8;)
                        i32.const 1
                        local.set 12
                        local.get 21
                        local.set 24
                        br 1 (;@9;)
                      end
                      local.get 6
                      i32.const 87
                      i32.sub
                      local.get 13
                      local.get 2
                      i32.const 57
                      i32.gt_s
                      select
                      local.set 2
                      block  ;; label = @10
                        local.get 21
                        i64.const 7
                        i64.le_s
                        if  ;; label = @11
                          local.get 2
                          local.get 9
                          i32.const 4
                          i32.shl
                          i32.add
                          local.set 9
                          br 1 (;@10;)
                        end
                        local.get 21
                        i64.const 28
                        i64.le_u
                        if  ;; label = @11
                          local.get 5
                          i32.const 48
                          i32.add
                          local.get 2
                          call $fn_878
                          local.get 5
                          i32.const 32
                          i32.add
                          local.get 26
                          local.get 22
                          i64.const 0
                          i64.const 4610278643543834624
                          call $fn_480
                          local.get 5
                          i32.const 16
                          i32.add
                          local.get 5
                          i64.load offset=48
                          local.get 5
                          i64.load offset=56
                          local.get 5
                          i64.load offset=32
                          local.tee 26
                          local.get 5
                          i64.load offset=40
                          local.tee 22
                          call $fn_480
                          local.get 5
                          local.get 5
                          i64.load offset=16
                          local.get 5
                          i64.load offset=24
                          local.get 23
                          local.get 25
                          call $fn_836
                          local.get 5
                          i64.load offset=8
                          local.set 25
                          local.get 5
                          i64.load
                          local.set 23
                          br 1 (;@10;)
                        end
                        local.get 2
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 11
                        br_if 0 (;@10;)
                        local.get 5
                        i32.const 80
                        i32.add
                        local.get 26
                        local.get 22
                        i64.const 0
                        i64.const 4611123068473966592
                        call $fn_480
                        local.get 5
                        i32.const -64
                        i32.sub
                        local.get 5
                        i64.load offset=80
                        local.get 5
                        i64.load offset=88
                        local.get 23
                        local.get 25
                        call $fn_836
                        i32.const 1
                        local.set 11
                        local.get 5
                        i64.load offset=72
                        local.set 25
                        local.get 5
                        i64.load offset=64
                        local.set 23
                      end
                      local.get 21
                      i64.const 1
                      i64.add
                      local.set 21
                      i32.const 1
                      local.set 8
                    end
                    local.get 1
                    i32.load offset=4
                    local.tee 2
                    local.get 1
                    i32.load offset=104
                    i32.ne
                    if (result i32)  ;; label = @9
                      local.get 1
                      local.get 2
                      i32.const 1
                      i32.add
                      i32.store offset=4
                      local.get 2
                      i32.load8_u
                    else
                      local.get 1
                      call $fn_417
                    end
                    local.set 2
                    br 1 (;@7;)
                  end
                end
                i32.const 46
                local.set 2
              end
              block (result i64)  ;; label = @6
                local.get 8
                i32.eqz
                if  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      i64.load offset=112
                      i64.const 0
                      i64.ge_s
                      if  ;; label = @10
                        local.get 1
                        local.get 1
                        i32.load offset=4
                        local.tee 2
                        i32.const 1
                        i32.sub
                        i32.store offset=4
                        local.get 3
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 1
                        local.get 2
                        i32.const 2
                        i32.sub
                        i32.store offset=4
                        local.get 12
                        i32.eqz
                        br_if 2 (;@8;)
                        local.get 1
                        local.get 2
                        i32.const 3
                        i32.sub
                        i32.store offset=4
                        br 2 (;@8;)
                      end
                      local.get 3
                      br_if 1 (;@8;)
                    end
                    local.get 1
                    i64.const 0
                    call $fn_1057
                  end
                  local.get 5
                  i32.const 96
                  i32.add
                  f64.const 0x0p+0 (;=0;)
                  local.get 10
                  f64.convert_i32_s
                  f64.copysign
                  call $fn_1149
                  local.get 5
                  i64.load offset=96
                  local.set 23
                  local.get 5
                  i64.load offset=104
                  br 1 (;@6;)
                end
                local.get 21
                i64.const 7
                i64.le_s
                if  ;; label = @7
                  local.get 21
                  local.set 22
                  loop  ;; label = @8
                    local.get 9
                    i32.const 4
                    i32.shl
                    local.set 9
                    local.get 22
                    i64.const 1
                    i64.add
                    local.tee 22
                    i64.const 8
                    i64.ne
                    br_if 0 (;@8;)
                  end
                end
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.const -33
                      i32.and
                      i32.const 80
                      i32.eq
                      if  ;; label = @10
                        local.get 1
                        local.get 3
                        call $fn_6001
                        local.tee 22
                        i64.const -9223372036854775808
                        i64.ne
                        br_if 3 (;@7;)
                        local.get 3
                        if  ;; label = @11
                          local.get 1
                          i64.load offset=112
                          i64.const 0
                          i64.ge_s
                          br_if 2 (;@9;)
                          br 3 (;@8;)
                        end
                        i64.const 0
                        local.set 23
                        local.get 1
                        i64.const 0
                        call $fn_1057
                        i64.const 0
                        br 4 (;@6;)
                      end
                      i64.const 0
                      local.set 22
                      local.get 1
                      i64.load offset=112
                      i64.const 0
                      i64.lt_s
                      br_if 2 (;@7;)
                    end
                    local.get 1
                    local.get 1
                    i32.load offset=4
                    i32.const 1
                    i32.sub
                    i32.store offset=4
                  end
                  i64.const 0
                  local.set 22
                end
                local.get 9
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  i32.const 112
                  i32.add
                  f64.const 0x0p+0 (;=0;)
                  local.get 10
                  f64.convert_i32_s
                  f64.copysign
                  call $fn_1149
                  local.get 5
                  i64.load offset=112
                  local.set 23
                  local.get 5
                  i64.load offset=120
                  br 1 (;@6;)
                end
                local.get 24
                local.get 21
                local.get 12
                select
                i64.const 2
                i64.shl
                local.get 22
                i64.add
                i64.const 32
                i64.sub
                local.tee 21
                i32.const 0
                local.get 17
                i32.sub
                i64.extend_i32_u
                i64.gt_s
                if  ;; label = @7
                  i32.const 1870720
                  i32.const 68
                  i32.store
                  local.get 5
                  i32.const 160
                  i32.add
                  local.get 10
                  call $fn_878
                  local.get 5
                  i32.const 144
                  i32.add
                  local.get 5
                  i64.load offset=160
                  local.get 5
                  i64.load offset=168
                  i64.const -1
                  i64.const 9223090561878065151
                  call $fn_480
                  local.get 5
                  i32.const 128
                  i32.add
                  local.get 5
                  i64.load offset=144
                  local.get 5
                  i64.load offset=152
                  i64.const -1
                  i64.const 9223090561878065151
                  call $fn_480
                  local.get 5
                  i64.load offset=128
                  local.set 23
                  local.get 5
                  i64.load offset=136
                  br 1 (;@6;)
                end
                local.get 17
                i32.const 226
                i32.sub
                i64.extend_i32_s
                local.get 21
                i64.le_s
                if  ;; label = @7
                  local.get 9
                  i32.const 0
                  i32.ge_s
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 5
                      i32.const 416
                      i32.add
                      local.get 23
                      local.get 25
                      i64.const 0
                      i64.const -4611967493404098560
                      call $fn_836
                      local.get 23
                      local.get 25
                      i64.const 4611123068473966592
                      call $fn_6033
                      local.set 1
                      local.get 5
                      i32.const 400
                      i32.add
                      local.get 23
                      local.get 25
                      local.get 5
                      i64.load offset=416
                      local.get 23
                      local.get 1
                      i32.const 0
                      i32.ge_s
                      local.tee 2
                      select
                      local.get 5
                      i64.load offset=424
                      local.get 25
                      local.get 2
                      select
                      call $fn_836
                      local.get 2
                      local.get 9
                      i32.const 1
                      i32.shl
                      local.tee 1
                      i32.or
                      local.set 9
                      local.get 21
                      i64.const 1
                      i64.sub
                      local.set 21
                      local.get 5
                      i64.load offset=408
                      local.set 25
                      local.get 5
                      i64.load offset=400
                      local.set 23
                      local.get 1
                      i32.const 0
                      i32.ge_s
                      br_if 0 (;@9;)
                    end
                  end
                  block (result i64)  ;; label = @8
                    local.get 21
                    i32.const 32
                    local.get 17
                    i32.sub
                    i64.extend_i32_u
                    i64.add
                    local.tee 22
                    i32.wrap_i64
                    local.tee 1
                    i32.const 0
                    local.get 1
                    i32.const 0
                    i32.gt_s
                    select
                    local.get 16
                    local.get 22
                    local.get 16
                    i64.extend_i32_u
                    i64.lt_s
                    select
                    local.tee 1
                    i32.const 113
                    i32.ge_u
                    if  ;; label = @9
                      local.get 5
                      i32.const 384
                      i32.add
                      local.get 10
                      call $fn_878
                      local.get 5
                      i64.load offset=392
                      local.set 22
                      local.get 5
                      i64.load offset=384
                      local.set 26
                      i64.const 0
                      br 1 (;@8;)
                    end
                    local.get 5
                    i32.const 352
                    i32.add
                    f64.const 0x1p+0 (;=1;)
                    i32.const 144
                    local.get 1
                    i32.sub
                    call $fn_1403
                    call $fn_1149
                    local.get 5
                    i32.const 336
                    i32.add
                    local.get 10
                    call $fn_878
                    local.get 5
                    i64.load offset=336
                    local.set 26
                    local.get 5
                    i32.const 368
                    i32.add
                    local.get 5
                    i64.load offset=352
                    local.get 5
                    i64.load offset=360
                    local.get 5
                    i64.load offset=344
                    local.tee 22
                    call $fn_6000
                    local.get 5
                    i64.load offset=376
                    local.set 27
                    local.get 5
                    i64.load offset=368
                  end
                  local.set 24
                  local.get 5
                  i32.const 320
                  i32.add
                  local.get 9
                  local.get 9
                  i32.const 1
                  i32.and
                  i32.eqz
                  local.get 23
                  local.get 25
                  i64.const 0
                  i64.const 0
                  call $fn_1579
                  i32.const 0
                  i32.ne
                  local.get 1
                  i32.const 32
                  i32.lt_u
                  i32.and
                  i32.and
                  local.tee 1
                  i32.or
                  call $fn_1824
                  local.get 5
                  i32.const 304
                  i32.add
                  local.get 26
                  local.get 22
                  local.get 5
                  i64.load offset=320
                  local.get 5
                  i64.load offset=328
                  call $fn_480
                  local.get 5
                  i32.const 272
                  i32.add
                  local.get 5
                  i64.load offset=304
                  local.get 5
                  i64.load offset=312
                  local.get 24
                  local.get 27
                  call $fn_836
                  local.get 5
                  i32.const 288
                  i32.add
                  local.get 26
                  local.get 22
                  i64.const 0
                  local.get 23
                  local.get 1
                  select
                  i64.const 0
                  local.get 25
                  local.get 1
                  select
                  call $fn_480
                  local.get 5
                  i32.const 256
                  i32.add
                  local.get 5
                  i64.load offset=288
                  local.get 5
                  i64.load offset=296
                  local.get 5
                  i64.load offset=272
                  local.get 5
                  i64.load offset=280
                  call $fn_836
                  local.get 5
                  i32.const 240
                  i32.add
                  local.get 5
                  i64.load offset=256
                  local.get 5
                  i64.load offset=264
                  local.get 24
                  local.get 27
                  call $fn_3672
                  local.get 5
                  i64.load offset=240
                  local.tee 24
                  local.get 5
                  i64.load offset=248
                  local.tee 22
                  i64.const 0
                  i64.const 0
                  call $fn_1579
                  i32.eqz
                  if  ;; label = @8
                    i32.const 1870720
                    i32.const 68
                    i32.store
                  end
                  local.get 5
                  i32.const 224
                  i32.add
                  local.get 24
                  local.get 22
                  local.get 21
                  i32.wrap_i64
                  call $fn_5999
                  local.get 5
                  i64.load offset=224
                  local.set 23
                  local.get 5
                  i64.load offset=232
                  br 1 (;@6;)
                end
                i32.const 1870720
                i32.const 68
                i32.store
                local.get 5
                i32.const 208
                i32.add
                local.get 10
                call $fn_878
                local.get 5
                i32.const 192
                i32.add
                local.get 5
                i64.load offset=208
                local.get 5
                i64.load offset=216
                i64.const 0
                i64.const 281474976710656
                call $fn_480
                local.get 5
                i32.const 176
                i32.add
                local.get 5
                i64.load offset=192
                local.get 5
                i64.load offset=200
                i64.const 0
                i64.const 281474976710656
                call $fn_480
                local.get 5
                i64.load offset=176
                local.set 23
                local.get 5
                i64.load offset=184
              end
              local.set 21
              local.get 14
              local.get 23
              i64.store offset=16
              local.get 14
              local.get 21
              i64.store offset=24
              local.get 5
              i32.const 432
              i32.add
              global.set 0
              local.get 14
              i64.load offset=24
              local.set 21
              local.get 14
              i64.load offset=16
              local.set 22
              br 4 (;@1;)
            end
            local.get 1
            i64.load offset=112
            i64.const 0
            i64.lt_s
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.load offset=4
            i32.const 1
            i32.sub
            i32.store offset=4
          end
          local.get 1
          local.set 8
          local.get 2
          local.set 6
          local.get 10
          local.set 13
          local.get 3
          local.set 7
          i32.const 0
          local.set 3
          global.get 0
          i32.const 8976
          i32.sub
          local.tee 4
          global.set 0
          i32.const 0
          local.get 17
          i32.sub
          local.tee 10
          local.get 16
          i32.sub
          local.set 19
          block  ;; label = @4
            block (result i32)  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  i32.const 48
                  i32.ne
                  if  ;; label = @8
                    local.get 6
                    i32.const 46
                    i32.ne
                    br_if 4 (;@4;)
                    local.get 8
                    i32.load offset=4
                    local.tee 1
                    local.get 8
                    i32.load offset=104
                    i32.eq
                    br_if 1 (;@7;)
                    local.get 8
                    local.get 1
                    i32.const 1
                    i32.add
                    i32.store offset=4
                    local.get 1
                    i32.load8_u
                    br 3 (;@5;)
                  end
                  local.get 8
                  i32.load offset=4
                  local.tee 1
                  local.get 8
                  i32.load offset=104
                  i32.ne
                  if  ;; label = @8
                    local.get 8
                    local.get 1
                    i32.const 1
                    i32.add
                    i32.store offset=4
                    local.get 1
                    i32.load8_u
                    local.set 6
                  else
                    local.get 8
                    call $fn_417
                    local.set 6
                  end
                  i32.const 1
                  local.set 3
                  br 1 (;@6;)
                end
              end
              local.get 8
              call $fn_417
            end
            local.tee 6
            i32.const 48
            i32.eq
            if  ;; label = @5
              loop  ;; label = @6
                local.get 21
                i64.const 1
                i64.sub
                local.set 21
                block (result i32)  ;; label = @7
                  local.get 8
                  i32.load offset=4
                  local.tee 1
                  local.get 8
                  i32.load offset=104
                  i32.ne
                  if  ;; label = @8
                    local.get 8
                    local.get 1
                    i32.const 1
                    i32.add
                    i32.store offset=4
                    local.get 1
                    i32.load8_u
                    br 1 (;@7;)
                  end
                  local.get 8
                  call $fn_417
                end
                local.tee 6
                i32.const 48
                i32.eq
                br_if 0 (;@6;)
              end
              i32.const 1
              local.set 3
            end
            i32.const 1
            local.set 12
          end
          local.get 4
          i32.const 0
          i32.store offset=784
          local.get 6
          i32.const 48
          i32.sub
          local.set 2
          block (result i64)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 6
                        i32.const 46
                        i32.eq
                        local.tee 1
                        br_if 0 (;@10;)
                        local.get 2
                        i32.const 9
                        i32.le_u
                        br_if 0 (;@10;)
                        br 1 (;@9;)
                      end
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.const 1
                          i32.and
                          if  ;; label = @12
                            local.get 12
                            i32.eqz
                            if  ;; label = @13
                              local.get 22
                              local.set 21
                              i32.const 1
                              local.set 12
                              br 2 (;@11;)
                            end
                            local.get 3
                            i32.eqz
                            local.set 1
                            br 4 (;@8;)
                          end
                          local.get 22
                          i64.const 1
                          i64.add
                          local.set 22
                          local.get 9
                          i32.const 2044
                          i32.le_s
                          if  ;; label = @12
                            local.get 15
                            local.get 22
                            i32.wrap_i64
                            local.get 6
                            i32.const 48
                            i32.eq
                            select
                            local.set 15
                            local.get 4
                            i32.const 784
                            i32.add
                            local.get 9
                            i32.const 2
                            i32.shl
                            i32.add
                            local.tee 1
                            local.get 11
                            if (result i32)  ;; label = @13
                              local.get 6
                              local.get 1
                              i32.load
                              i32.const 10
                              i32.mul
                              i32.add
                              i32.const 48
                              i32.sub
                            else
                              local.get 2
                            end
                            i32.store
                            i32.const 1
                            local.set 3
                            i32.const 0
                            local.get 11
                            i32.const 1
                            i32.add
                            local.tee 1
                            local.get 1
                            i32.const 9
                            i32.eq
                            local.tee 1
                            select
                            local.set 11
                            local.get 1
                            local.get 9
                            i32.add
                            local.set 9
                            br 1 (;@11;)
                          end
                          local.get 6
                          i32.const 48
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 4
                          local.get 4
                          i32.load offset=8960
                          i32.const 1
                          i32.or
                          i32.store offset=8960
                          i32.const 18396
                          local.set 15
                        end
                        block (result i32)  ;; label = @11
                          local.get 8
                          i32.load offset=4
                          local.tee 1
                          local.get 8
                          i32.load offset=104
                          i32.ne
                          if  ;; label = @12
                            local.get 8
                            local.get 1
                            i32.const 1
                            i32.add
                            i32.store offset=4
                            local.get 1
                            i32.load8_u
                            br 1 (;@11;)
                          end
                          local.get 8
                          call $fn_417
                        end
                        local.tee 6
                        i32.const 48
                        i32.sub
                        local.set 2
                        local.get 6
                        i32.const 46
                        i32.eq
                        local.tee 1
                        br_if 0 (;@10;)
                        local.get 2
                        i32.const 10
                        i32.lt_u
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 21
                    local.get 22
                    local.get 12
                    select
                    local.set 21
                    block  ;; label = @9
                      local.get 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 6
                      i32.const -33
                      i32.and
                      i32.const 69
                      i32.ne
                      br_if 0 (;@9;)
                      block  ;; label = @10
                        local.get 8
                        local.get 7
                        call $fn_6001
                        local.tee 23
                        i64.const -9223372036854775808
                        i64.ne
                        br_if 0 (;@10;)
                        local.get 7
                        i32.eqz
                        br_if 4 (;@6;)
                        i64.const 0
                        local.set 23
                        local.get 8
                        i64.load offset=112
                        i64.const 0
                        i64.lt_s
                        br_if 0 (;@10;)
                        local.get 8
                        local.get 8
                        i32.load offset=4
                        i32.const 1
                        i32.sub
                        i32.store offset=4
                      end
                      local.get 21
                      local.get 23
                      i64.add
                      local.set 21
                      br 4 (;@5;)
                    end
                    local.get 3
                    i32.eqz
                    local.set 1
                    local.get 6
                    i32.const 0
                    i32.lt_s
                    br_if 1 (;@7;)
                  end
                  local.get 8
                  i64.load offset=112
                  i64.const 0
                  i64.lt_s
                  br_if 0 (;@7;)
                  local.get 8
                  local.get 8
                  i32.load offset=4
                  i32.const 1
                  i32.sub
                  i32.store offset=4
                end
                local.get 1
                i32.eqz
                br_if 1 (;@5;)
                i32.const 1870720
                i32.const 28
                i32.store
              end
              local.get 8
              i64.const 0
              call $fn_1057
              i64.const 0
              local.set 21
              i64.const 0
              br 1 (;@4;)
            end
            local.get 4
            i32.load offset=784
            local.tee 1
            i32.eqz
            if  ;; label = @5
              local.get 4
              f64.const 0x0p+0 (;=0;)
              local.get 13
              f64.convert_i32_s
              f64.copysign
              call $fn_1149
              local.get 4
              i64.load offset=8
              local.set 21
              local.get 4
              i64.load
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 22
              i64.const 9
              i64.gt_s
              br_if 0 (;@5;)
              local.get 21
              local.get 22
              i64.ne
              br_if 0 (;@5;)
              local.get 16
              i32.const 30
              i32.le_u
              i32.const 0
              local.get 1
              local.get 16
              i32.shr_u
              select
              br_if 0 (;@5;)
              local.get 4
              i32.const 48
              i32.add
              local.get 13
              call $fn_878
              local.get 4
              i32.const 32
              i32.add
              local.get 1
              call $fn_1824
              local.get 4
              i32.const 16
              i32.add
              local.get 4
              i64.load offset=48
              local.get 4
              i64.load offset=56
              local.get 4
              i64.load offset=32
              local.get 4
              i64.load offset=40
              call $fn_480
              local.get 4
              i64.load offset=24
              local.set 21
              local.get 4
              i64.load offset=16
              br 1 (;@4;)
            end
            local.get 10
            i32.const 1
            i32.shr_u
            i64.extend_i32_u
            local.get 21
            i64.lt_s
            if  ;; label = @5
              i32.const 1870720
              i32.const 68
              i32.store
              local.get 4
              i32.const 96
              i32.add
              local.get 13
              call $fn_878
              local.get 4
              i32.const 80
              i32.add
              local.get 4
              i64.load offset=96
              local.get 4
              i64.load offset=104
              i64.const -1
              i64.const 9223090561878065151
              call $fn_480
              local.get 4
              i32.const -64
              i32.sub
              local.get 4
              i64.load offset=80
              local.get 4
              i64.load offset=88
              i64.const -1
              i64.const 9223090561878065151
              call $fn_480
              local.get 4
              i64.load offset=72
              local.set 21
              local.get 4
              i64.load offset=64
              br 1 (;@4;)
            end
            local.get 17
            i32.const 226
            i32.sub
            i64.extend_i32_s
            local.get 21
            i64.gt_s
            if  ;; label = @5
              i32.const 1870720
              i32.const 68
              i32.store
              local.get 4
              i32.const 144
              i32.add
              local.get 13
              call $fn_878
              local.get 4
              i32.const 128
              i32.add
              local.get 4
              i64.load offset=144
              local.get 4
              i64.load offset=152
              i64.const 0
              i64.const 281474976710656
              call $fn_480
              local.get 4
              i32.const 112
              i32.add
              local.get 4
              i64.load offset=128
              local.get 4
              i64.load offset=136
              i64.const 0
              i64.const 281474976710656
              call $fn_480
              local.get 4
              i64.load offset=120
              local.set 21
              local.get 4
              i64.load offset=112
              br 1 (;@4;)
            end
            local.get 11
            if  ;; label = @5
              local.get 11
              i32.const 8
              i32.le_s
              if  ;; label = @6
                local.get 4
                i32.const 784
                i32.add
                local.get 9
                i32.const 2
                i32.shl
                i32.add
                local.tee 1
                i32.load
                local.set 6
                loop  ;; label = @7
                  local.get 6
                  i32.const 10
                  i32.mul
                  local.set 6
                  local.get 11
                  i32.const 1
                  i32.add
                  local.tee 11
                  i32.const 9
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 1
                local.get 6
                i32.store
              end
              local.get 9
              i32.const 1
              i32.add
              local.set 9
            end
            local.get 21
            i32.wrap_i64
            local.set 11
            block  ;; label = @5
              local.get 15
              i32.const 9
              i32.ge_s
              br_if 0 (;@5;)
              local.get 21
              i64.const 17
              i64.gt_s
              br_if 0 (;@5;)
              local.get 11
              local.get 15
              i32.lt_s
              br_if 0 (;@5;)
              local.get 21
              i64.const 9
              i64.eq
              if  ;; label = @6
                local.get 4
                i32.const 192
                i32.add
                local.get 13
                call $fn_878
                local.get 4
                i32.const 176
                i32.add
                local.get 4
                i32.load offset=784
                call $fn_1824
                local.get 4
                i32.const 160
                i32.add
                local.get 4
                i64.load offset=192
                local.get 4
                i64.load offset=200
                local.get 4
                i64.load offset=176
                local.get 4
                i64.load offset=184
                call $fn_480
                local.get 4
                i64.load offset=168
                local.set 21
                local.get 4
                i64.load offset=160
                br 2 (;@4;)
              end
              local.get 21
              i64.const 8
              i64.le_s
              if  ;; label = @6
                local.get 4
                i32.const 272
                i32.add
                local.get 13
                call $fn_878
                local.get 4
                i32.const 256
                i32.add
                local.get 4
                i32.load offset=784
                call $fn_1824
                local.get 4
                i32.const 240
                i32.add
                local.get 4
                i64.load offset=272
                local.get 4
                i64.load offset=280
                local.get 4
                i64.load offset=256
                local.get 4
                i64.load offset=264
                call $fn_480
                local.get 4
                i32.const 224
                i32.add
                i32.const 8
                local.get 11
                i32.sub
                i32.const 2
                i32.shl
                i32.load offset=897408
                call $fn_878
                local.get 4
                i32.const 208
                i32.add
                local.get 4
                i64.load offset=240
                local.get 4
                i64.load offset=248
                local.get 4
                i64.load offset=224
                local.get 4
                i64.load offset=232
                call $fn_6032
                local.get 4
                i64.load offset=216
                local.set 21
                local.get 4
                i64.load offset=208
                br 2 (;@4;)
              end
              local.get 16
              local.get 11
              i32.const -3
              i32.mul
              i32.add
              i32.const 27
              i32.add
              local.tee 2
              i32.const 30
              i32.le_s
              i32.const 0
              local.get 4
              i32.load offset=784
              local.tee 1
              local.get 2
              i32.shr_u
              select
              br_if 0 (;@5;)
              local.get 4
              i32.const 352
              i32.add
              local.get 13
              call $fn_878
              local.get 4
              i32.const 336
              i32.add
              local.get 1
              call $fn_1824
              local.get 4
              i32.const 320
              i32.add
              local.get 4
              i64.load offset=352
              local.get 4
              i64.load offset=360
              local.get 4
              i64.load offset=336
              local.get 4
              i64.load offset=344
              call $fn_480
              local.get 4
              i32.const 304
              i32.add
              local.get 11
              i32.const 2
              i32.shl
              i32.const 897368
              i32.add
              i32.load
              call $fn_878
              local.get 4
              i32.const 288
              i32.add
              local.get 4
              i64.load offset=320
              local.get 4
              i64.load offset=328
              local.get 4
              i64.load offset=304
              local.get 4
              i64.load offset=312
              call $fn_480
              local.get 4
              i64.load offset=296
              local.set 21
              local.get 4
              i64.load offset=288
              br 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 9
              local.tee 1
              i32.const 1
              i32.sub
              local.set 9
              local.get 4
              i32.const 784
              i32.add
              local.get 1
              i32.const 2
              i32.shl
              i32.add
              local.tee 8
              i32.const 4
              i32.sub
              i32.load
              i32.eqz
              br_if 0 (;@5;)
            end
            i32.const 0
            local.set 15
            block  ;; label = @5
              local.get 11
              i32.const 9
              i32.rem_s
              local.tee 2
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 2
                br 1 (;@5;)
              end
              local.get 2
              i32.const 9
              i32.add
              local.get 2
              local.get 21
              i64.const 0
              i64.lt_s
              select
              local.set 5
              block  ;; label = @6
                local.get 1
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 2
                  i32.const 0
                  local.set 1
                  br 1 (;@6;)
                end
                i32.const 1000000000
                i32.const 0
                local.get 5
                i32.sub
                i32.const 2
                i32.shl
                i32.const 897440
                i32.add
                i32.load
                local.tee 12
                i32.div_s
                local.set 9
                i32.const 0
                local.set 2
                i32.const 0
                local.set 3
                i32.const 0
                local.set 6
                loop  ;; label = @7
                  local.get 4
                  i32.const 784
                  i32.add
                  local.get 6
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 7
                  local.get 3
                  local.get 7
                  i32.load
                  local.tee 10
                  local.get 12
                  i32.div_u
                  local.tee 7
                  i32.add
                  local.tee 3
                  i32.store
                  local.get 2
                  i32.const 1
                  i32.add
                  i32.const 2047
                  i32.and
                  local.get 2
                  local.get 3
                  i32.eqz
                  local.get 2
                  local.get 6
                  i32.eq
                  i32.and
                  local.tee 3
                  select
                  local.set 2
                  local.get 11
                  i32.const 9
                  i32.sub
                  local.get 11
                  local.get 3
                  select
                  local.set 11
                  local.get 9
                  local.get 10
                  local.get 7
                  local.get 12
                  i32.mul
                  i32.sub
                  i32.mul
                  local.set 3
                  local.get 6
                  i32.const 1
                  i32.add
                  local.tee 6
                  local.get 1
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 8
                local.get 3
                i32.store
                local.get 1
                i32.const 1
                i32.add
                local.set 1
              end
              local.get 11
              local.get 5
              i32.sub
              i32.const 9
              i32.add
              local.set 11
            end
            loop  ;; label = @5
              local.get 4
              i32.const 784
              i32.add
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              local.set 8
              local.get 11
              i32.const 36
              i32.lt_s
              local.set 6
              block  ;; label = @6
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    br_if 0 (;@8;)
                    local.get 11
                    i32.const 36
                    i32.ne
                    br_if 2 (;@6;)
                    local.get 8
                    i32.load
                    i32.const 10384592
                    i32.le_u
                    br_if 0 (;@8;)
                    i32.const 36
                    local.set 11
                    br 2 (;@6;)
                  end
                  local.get 1
                  i32.const 2047
                  i32.add
                  local.set 9
                  i32.const 0
                  local.set 3
                  loop  ;; label = @8
                    local.get 1
                    local.set 7
                    local.get 3
                    i64.extend_i32_u
                    local.get 4
                    i32.const 784
                    i32.add
                    local.get 9
                    i32.const 2047
                    i32.and
                    local.tee 12
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee 1
                    i64.load32_u
                    i64.const 29
                    i64.shl
                    i64.add
                    local.tee 21
                    i64.const 1000000001
                    i64.lt_u
                    if (result i32)  ;; label = @9
                      i32.const 0
                    else
                      local.get 21
                      i64.const 1000000000
                      i64.div_u
                      local.tee 22
                      i64.const -1000000000
                      i64.mul
                      local.get 21
                      i64.add
                      local.set 21
                      local.get 22
                      i32.wrap_i64
                    end
                    local.set 3
                    local.get 1
                    local.get 21
                    i64.store32
                    local.get 7
                    local.get 7
                    local.get 7
                    local.get 12
                    local.get 21
                    i64.const 0
                    i64.ne
                    select
                    local.get 12
                    local.get 7
                    i32.const 1
                    i32.sub
                    i32.const 2047
                    i32.and
                    local.tee 10
                    i32.ne
                    select
                    local.get 2
                    local.get 12
                    i32.eq
                    select
                    local.set 1
                    local.get 12
                    i32.const 1
                    i32.sub
                    local.set 9
                    local.get 2
                    local.get 12
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 15
                  i32.const 29
                  i32.sub
                  local.set 15
                  local.get 7
                  local.set 1
                  local.get 3
                  i32.eqz
                  br_if 0 (;@7;)
                end
                local.get 2
                i32.const 1
                i32.sub
                i32.const 2047
                i32.and
                local.tee 2
                local.get 1
                i32.eq
                if  ;; label = @7
                  local.get 4
                  i32.const 784
                  i32.add
                  local.tee 7
                  local.get 1
                  i32.const 2046
                  i32.add
                  i32.const 2047
                  i32.and
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 1
                  local.get 1
                  i32.load
                  local.get 10
                  i32.const 2
                  i32.shl
                  local.get 7
                  i32.add
                  i32.load
                  i32.or
                  i32.store
                  local.get 10
                  local.set 1
                end
                local.get 11
                i32.const 9
                i32.add
                local.set 11
                local.get 4
                i32.const 784
                i32.add
                local.get 2
                i32.const 2
                i32.shl
                i32.add
                local.get 3
                i32.store
                br 1 (;@5;)
              end
            end
            block  ;; label = @5
              loop  ;; label = @6
                local.get 1
                i32.const 1
                i32.add
                i32.const 2047
                i32.and
                local.set 7
                local.get 4
                i32.const 784
                i32.add
                local.get 1
                i32.const 1
                i32.sub
                i32.const 2047
                i32.and
                i32.const 2
                i32.shl
                i32.add
                local.set 20
                loop  ;; label = @7
                  i32.const 9
                  i32.const 1
                  local.get 11
                  i32.const 45
                  i32.gt_s
                  select
                  local.set 18
                  local.get 11
                  i32.const 36
                  i32.ne
                  local.set 9
                  block  ;; label = @8
                    loop  ;; label = @9
                      local.get 2
                      local.set 3
                      i32.const 0
                      local.set 6
                      block  ;; label = @10
                        loop  ;; label = @11
                          block  ;; label = @12
                            local.get 3
                            local.get 6
                            i32.add
                            i32.const 2047
                            i32.and
                            local.tee 2
                            local.get 1
                            i32.eq
                            br_if 0 (;@12;)
                            local.get 4
                            i32.const 784
                            i32.add
                            local.get 2
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.load
                            local.tee 10
                            local.get 6
                            i32.const 2
                            i32.shl
                            i32.load offset=897392
                            local.tee 2
                            i32.lt_u
                            br_if 0 (;@12;)
                            local.get 2
                            local.get 10
                            i32.lt_u
                            br_if 2 (;@10;)
                            local.get 6
                            i32.const 1
                            i32.add
                            local.tee 6
                            i32.const 4
                            i32.ne
                            br_if 1 (;@11;)
                          end
                        end
                        local.get 9
                        br_if 0 (;@10;)
                        i32.const 0
                        local.set 6
                        i64.const 0
                        local.set 21
                        i64.const 0
                        local.set 22
                        loop  ;; label = @11
                          local.get 1
                          local.get 3
                          local.get 6
                          i32.add
                          i32.const 2047
                          i32.and
                          local.tee 2
                          i32.eq
                          if  ;; label = @12
                            local.get 1
                            i32.const 1
                            i32.add
                            i32.const 2047
                            i32.and
                            local.tee 1
                            i32.const 2
                            i32.shl
                            local.get 4
                            i32.add
                            i32.const 0
                            i32.store offset=780
                          end
                          local.get 4
                          i32.const 768
                          i32.add
                          local.get 4
                          i32.const 784
                          i32.add
                          local.get 2
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          call $fn_1824
                          local.get 4
                          i32.const 752
                          i32.add
                          local.get 21
                          local.get 22
                          i64.const 0
                          i64.const 4619810130798575616
                          call $fn_480
                          local.get 4
                          i32.const 736
                          i32.add
                          local.get 4
                          i64.load offset=752
                          local.get 4
                          i64.load offset=760
                          local.get 4
                          i64.load offset=768
                          local.get 4
                          i64.load offset=776
                          call $fn_836
                          local.get 4
                          i64.load offset=744
                          local.set 22
                          local.get 4
                          i64.load offset=736
                          local.set 21
                          local.get 6
                          i32.const 1
                          i32.add
                          local.tee 6
                          i32.const 4
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 4
                        i32.const 720
                        i32.add
                        local.get 13
                        call $fn_878
                        local.get 4
                        i32.const 704
                        i32.add
                        local.get 21
                        local.get 22
                        local.get 4
                        i64.load offset=720
                        local.get 4
                        i64.load offset=728
                        call $fn_480
                        i64.const 0
                        local.set 21
                        local.get 4
                        i64.load offset=712
                        local.set 22
                        local.get 4
                        i64.load offset=704
                        local.set 23
                        local.get 15
                        i32.const 113
                        i32.add
                        local.tee 10
                        local.get 17
                        i32.sub
                        local.tee 6
                        i32.const 0
                        local.get 6
                        i32.const 0
                        i32.gt_s
                        select
                        local.get 16
                        local.get 6
                        local.get 16
                        i32.lt_s
                        local.tee 7
                        select
                        local.tee 9
                        i32.const 112
                        i32.le_u
                        br_if 2 (;@8;)
                        br 5 (;@5;)
                      end
                      local.get 15
                      local.get 18
                      i32.add
                      local.set 15
                      local.get 1
                      local.set 2
                      local.get 1
                      local.get 3
                      i32.eq
                      br_if 0 (;@9;)
                    end
                    i32.const 1000000000
                    local.get 18
                    i32.shr_u
                    local.set 5
                    i32.const -1
                    local.get 18
                    i32.shl
                    i32.const -1
                    i32.xor
                    local.set 12
                    i32.const 0
                    local.set 6
                    local.get 3
                    local.set 2
                    loop  ;; label = @9
                      local.get 4
                      i32.const 784
                      i32.add
                      local.tee 8
                      local.get 3
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee 10
                      local.get 6
                      local.get 10
                      i32.load
                      local.tee 9
                      local.get 18
                      i32.shr_u
                      i32.add
                      local.tee 10
                      i32.store
                      local.get 2
                      i32.const 1
                      i32.add
                      i32.const 2047
                      i32.and
                      local.get 2
                      local.get 10
                      i32.eqz
                      local.get 2
                      local.get 3
                      i32.eq
                      i32.and
                      local.tee 10
                      select
                      local.set 2
                      local.get 11
                      i32.const 9
                      i32.sub
                      local.get 11
                      local.get 10
                      select
                      local.set 11
                      local.get 9
                      local.get 12
                      i32.and
                      local.get 5
                      i32.mul
                      local.set 6
                      local.get 3
                      i32.const 1
                      i32.add
                      i32.const 2047
                      i32.and
                      local.tee 3
                      local.get 1
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 6
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 2
                    local.get 7
                    i32.ne
                    if  ;; label = @9
                      local.get 1
                      i32.const 2
                      i32.shl
                      local.get 8
                      i32.add
                      local.get 6
                      i32.store
                      local.get 7
                      local.set 1
                      br 3 (;@6;)
                    end
                    local.get 20
                    local.get 20
                    i32.load
                    i32.const 1
                    i32.or
                    i32.store
                    br 1 (;@7;)
                  end
                end
              end
              local.get 4
              i32.const 656
              i32.add
              f64.const 0x1p+0 (;=1;)
              i32.const 225
              local.get 9
              i32.sub
              call $fn_1403
              call $fn_1149
              local.get 4
              i32.const 688
              i32.add
              local.get 4
              i64.load offset=656
              local.get 4
              i64.load offset=664
              local.get 22
              call $fn_6000
              local.get 4
              i64.load offset=696
              local.set 26
              local.get 4
              i64.load offset=688
              local.set 25
              local.get 4
              i32.const 640
              i32.add
              f64.const 0x1p+0 (;=1;)
              i32.const 113
              local.get 9
              i32.sub
              call $fn_1403
              call $fn_1149
              local.get 4
              i32.const 672
              i32.add
              local.get 23
              local.get 22
              local.get 4
              i64.load offset=640
              local.get 4
              i64.load offset=648
              call $fn_6034
              local.get 4
              i32.const 624
              i32.add
              local.get 23
              local.get 22
              local.get 4
              i64.load offset=672
              local.tee 21
              local.get 4
              i64.load offset=680
              local.tee 24
              call $fn_3672
              local.get 4
              i32.const 608
              i32.add
              local.get 25
              local.get 26
              local.get 4
              i64.load offset=624
              local.get 4
              i64.load offset=632
              call $fn_836
              local.get 4
              i64.load offset=616
              local.set 22
              local.get 4
              i64.load offset=608
              local.set 23
            end
            block  ;; label = @5
              local.get 3
              i32.const 4
              i32.add
              i32.const 2047
              i32.and
              local.tee 2
              local.get 1
              i32.eq
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 4
                i32.const 784
                i32.add
                local.get 2
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.tee 2
                i32.const 499999999
                i32.le_u
                if  ;; label = @7
                  local.get 2
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.const 5
                    i32.add
                    i32.const 2047
                    i32.and
                    local.get 1
                    i32.eq
                    br_if 2 (;@6;)
                  end
                  local.get 4
                  i32.const 496
                  i32.add
                  local.get 13
                  f64.convert_i32_s
                  f64.const 0x1p-2 (;=0.25;)
                  f64.mul
                  call $fn_1149
                  local.get 4
                  i32.const 480
                  i32.add
                  local.get 21
                  local.get 24
                  local.get 4
                  i64.load offset=496
                  local.get 4
                  i64.load offset=504
                  call $fn_836
                  local.get 4
                  i64.load offset=488
                  local.set 24
                  local.get 4
                  i64.load offset=480
                  local.set 21
                  br 1 (;@6;)
                end
                local.get 2
                i32.const 500000000
                i32.ne
                if  ;; label = @7
                  local.get 4
                  i32.const 592
                  i32.add
                  local.get 13
                  f64.convert_i32_s
                  f64.const 0x1.8p-1 (;=0.75;)
                  f64.mul
                  call $fn_1149
                  local.get 4
                  i32.const 576
                  i32.add
                  local.get 21
                  local.get 24
                  local.get 4
                  i64.load offset=592
                  local.get 4
                  i64.load offset=600
                  call $fn_836
                  local.get 4
                  i64.load offset=584
                  local.set 24
                  local.get 4
                  i64.load offset=576
                  local.set 21
                  br 1 (;@6;)
                end
                local.get 13
                f64.convert_i32_s
                local.set 28
                local.get 1
                local.get 3
                i32.const 5
                i32.add
                i32.const 2047
                i32.and
                i32.eq
                if  ;; label = @7
                  local.get 4
                  i32.const 528
                  i32.add
                  local.get 28
                  f64.const 0x1p-1 (;=0.5;)
                  f64.mul
                  call $fn_1149
                  local.get 4
                  i32.const 512
                  i32.add
                  local.get 21
                  local.get 24
                  local.get 4
                  i64.load offset=528
                  local.get 4
                  i64.load offset=536
                  call $fn_836
                  local.get 4
                  i64.load offset=520
                  local.set 24
                  local.get 4
                  i64.load offset=512
                  local.set 21
                  br 1 (;@6;)
                end
                local.get 4
                i32.const 560
                i32.add
                local.get 28
                f64.const 0x1.8p-1 (;=0.75;)
                f64.mul
                call $fn_1149
                local.get 4
                i32.const 544
                i32.add
                local.get 21
                local.get 24
                local.get 4
                i64.load offset=560
                local.get 4
                i64.load offset=568
                call $fn_836
                local.get 4
                i64.load offset=552
                local.set 24
                local.get 4
                i64.load offset=544
                local.set 21
              end
              local.get 9
              i32.const 111
              i32.gt_u
              br_if 0 (;@5;)
              local.get 4
              i32.const 464
              i32.add
              local.get 21
              local.get 24
              i64.const 0
              i64.const 4611404543450677248
              call $fn_6034
              local.get 4
              i64.load offset=464
              local.get 4
              i64.load offset=472
              i64.const 0
              i64.const 0
              call $fn_1579
              br_if 0 (;@5;)
              local.get 4
              i32.const 448
              i32.add
              local.get 21
              local.get 24
              i64.const 0
              i64.const 4611404543450677248
              call $fn_836
              local.get 4
              i64.load offset=456
              local.set 24
              local.get 4
              i64.load offset=448
              local.set 21
            end
            local.get 4
            i32.const 432
            i32.add
            local.get 23
            local.get 22
            local.get 21
            local.get 24
            call $fn_836
            local.get 4
            i32.const 416
            i32.add
            local.get 4
            i64.load offset=432
            local.get 4
            i64.load offset=440
            local.get 25
            local.get 26
            call $fn_3672
            local.get 4
            i64.load offset=424
            local.set 22
            local.get 4
            i64.load offset=416
            local.set 23
            block  ;; label = @5
              local.get 19
              i32.const 2
              i32.sub
              local.get 10
              i32.const 2147483647
              i32.and
              i32.ge_s
              br_if 0 (;@5;)
              local.get 4
              local.get 22
              i64.const 9223372036854775807
              i64.and
              i64.store offset=408
              local.get 4
              local.get 23
              i64.store offset=400
              local.get 4
              i32.const 384
              i32.add
              local.get 23
              local.get 22
              i64.const 0
              i64.const 4611123068473966592
              call $fn_480
              local.get 4
              i64.load offset=400
              local.get 4
              i64.load offset=408
              i64.const 4643211215818981376
              call $fn_6033
              local.set 3
              local.get 4
              i64.load offset=392
              local.get 22
              local.get 3
              i32.const 0
              i32.ge_s
              local.tee 2
              select
              local.set 22
              local.get 4
              i64.load offset=384
              local.get 23
              local.get 2
              select
              local.set 23
              local.get 21
              local.get 24
              i64.const 0
              i64.const 0
              call $fn_1579
              local.set 1
              local.get 19
              local.get 2
              local.get 15
              i32.add
              local.tee 15
              i32.const 110
              i32.add
              i32.ge_s
              if  ;; label = @6
                local.get 7
                local.get 6
                local.get 9
                i32.ne
                local.get 3
                i32.const 0
                i32.lt_s
                i32.or
                i32.and
                local.get 1
                i32.const 0
                i32.ne
                i32.and
                i32.eqz
                br_if 1 (;@5;)
              end
              i32.const 1870720
              i32.const 68
              i32.store
            end
            local.get 4
            i32.const 368
            i32.add
            local.get 23
            local.get 22
            local.get 15
            call $fn_5999
            local.get 4
            i64.load offset=376
            local.set 21
            local.get 4
            i64.load offset=368
          end
          local.set 22
          local.get 14
          local.get 21
          i64.store offset=40
          local.get 14
          local.get 22
          i64.store offset=32
          local.get 4
          i32.const 8976
          i32.add
          global.set 0
          local.get 14
          i64.load offset=40
          local.set 21
          local.get 14
          i64.load offset=32
          local.set 22
          br 2 (;@1;)
        end
        i64.const 0
        local.set 22
        br 1 (;@1;)
      end
      i64.const 0
      local.set 21
    end
    local.get 0
    local.get 22
    i64.store
    local.get 0
    local.get 21
    i64.store offset=8
    local.get 14
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 6003
  ;; Public source: strspn | match: likely
  ;; Direct call path from pencil_make_webgl_gr_context
  (func $via_make_webgl_gr_context_6003 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store
    local.get 1
    i32.load8_u
    local.tee 2
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 1
    i32.load8_u offset=1
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.set 1
      loop  ;; label = @2
        local.get 1
        local.tee 3
        i32.const 1
        i32.add
        local.set 1
        local.get 3
        i32.load8_u
        local.get 2
        i32.eq
        br_if 0 (;@2;)
      end
      local.get 3
      local.get 0
      i32.sub
      return
    end
    loop  ;; label = @1
      local.get 3
      local.get 2
      i32.const 3
      i32.shr_u
      i32.const 28
      i32.and
      i32.add
      local.tee 4
      local.get 4
      i32.load
      i32.const 1
      local.get 2
      i32.shl
      i32.or
      i32.store
      local.get 1
      i32.load8_u offset=1
      local.set 2
      local.get 1
      i32.const 1
      i32.add
      local.set 1
      local.get 2
      br_if 0 (;@1;)
    end
    block  ;; label = @1
      local.get 0
      local.tee 1
      i32.load8_u
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 3
        local.get 2
        i32.const 3
        i32.shr_u
        i32.const 28
        i32.and
        i32.add
        i32.load
        local.get 2
        i32.shr_u
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load8_u offset=1
        local.set 2
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        local.get 2
        br_if 0 (;@2;)
      end
    end
    local.get 1
    local.get 0
    i32.sub)
  ;; Function 6004
  ;; Public source: vsscanf | match: close
  ;; Direct call path from pencil_make_webgl_gr_context
  (func $via_make_webgl_gr_context_6004 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 0
    i32.const 144
    memory.fill
    local.get 3
    i32.const -1
    i32.store offset=76
    local.get 3
    local.get 0
    i32.store offset=44
    local.get 3
    i32.const 9034
    i32.store offset=32
    local.get 3
    local.get 0
    i32.store offset=84
    local.get 2
    local.set 15
    global.get 0
    i32.const 304
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load offset=4
        i32.eqz
        if  ;; label = @3
          local.get 3
          call $fn_3659
          drop
          local.get 3
          i32.load offset=4
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 1
        i32.load8_u
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.const 255
                  i32.and
                  local.tee 0
                  i32.const 32
                  i32.eq
                  local.get 0
                  i32.const 9
                  i32.sub
                  i32.const 5
                  i32.lt_u
                  i32.or
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 1
                      local.tee 2
                      i32.const 1
                      i32.add
                      local.set 1
                      local.get 2
                      i32.load8_u offset=1
                      local.tee 0
                      i32.const 32
                      i32.eq
                      local.get 0
                      i32.const 9
                      i32.sub
                      i32.const 5
                      i32.lt_u
                      i32.or
                      br_if 0 (;@9;)
                    end
                    local.get 3
                    i64.const 0
                    call $fn_1057
                    loop  ;; label = @9
                      block (result i32)  ;; label = @10
                        local.get 3
                        i32.load offset=4
                        local.tee 0
                        local.get 3
                        i32.load offset=104
                        i32.ne
                        if  ;; label = @11
                          local.get 3
                          local.get 0
                          i32.const 1
                          i32.add
                          i32.store offset=4
                          local.get 0
                          i32.load8_u
                          br 1 (;@10;)
                        end
                        local.get 3
                        call $fn_417
                      end
                      local.tee 0
                      i32.const 32
                      i32.eq
                      local.get 0
                      i32.const 9
                      i32.sub
                      i32.const 5
                      i32.lt_u
                      i32.or
                      br_if 0 (;@9;)
                    end
                    local.get 3
                    i32.load offset=4
                    local.set 1
                    local.get 3
                    i64.load offset=112
                    i64.const 0
                    i64.ge_s
                    if  ;; label = @9
                      local.get 3
                      local.get 1
                      i32.const 1
                      i32.sub
                      local.tee 1
                      i32.store offset=4
                    end
                    local.get 1
                    local.get 3
                    i32.load offset=44
                    i32.sub
                    i64.extend_i32_s
                    local.get 3
                    i64.load offset=120
                    local.get 21
                    i64.add
                    i64.add
                    local.set 21
                    br 1 (;@7;)
                  end
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 0
                        i32.const 37
                        i32.eq
                        if  ;; label = @11
                          local.get 1
                          i32.load8_u offset=1
                          local.tee 0
                          i32.const 42
                          i32.eq
                          br_if 1 (;@10;)
                          local.get 0
                          i32.const 37
                          i32.ne
                          br_if 2 (;@9;)
                        end
                        local.get 3
                        i64.const 0
                        call $fn_1057
                        block  ;; label = @11
                          local.get 1
                          i32.load8_u
                          i32.const 37
                          i32.eq
                          if  ;; label = @12
                            loop  ;; label = @13
                              block (result i32)  ;; label = @14
                                local.get 3
                                i32.load offset=4
                                local.tee 0
                                local.get 3
                                i32.load offset=104
                                i32.ne
                                if  ;; label = @15
                                  local.get 3
                                  local.get 0
                                  i32.const 1
                                  i32.add
                                  i32.store offset=4
                                  local.get 0
                                  i32.load8_u
                                  br 1 (;@14;)
                                end
                                local.get 3
                                call $fn_417
                              end
                              local.tee 2
                              local.tee 0
                              i32.const 32
                              i32.eq
                              local.get 0
                              i32.const 9
                              i32.sub
                              i32.const 5
                              i32.lt_u
                              i32.or
                              br_if 0 (;@13;)
                            end
                            local.get 1
                            i32.const 1
                            i32.add
                            local.set 1
                            br 1 (;@11;)
                          end
                          local.get 3
                          i32.load offset=4
                          local.tee 0
                          local.get 3
                          i32.load offset=104
                          i32.ne
                          if  ;; label = @12
                            local.get 3
                            local.get 0
                            i32.const 1
                            i32.add
                            i32.store offset=4
                            local.get 0
                            i32.load8_u
                            local.set 2
                            br 1 (;@11;)
                          end
                          local.get 3
                          call $fn_417
                          local.set 2
                        end
                        local.get 1
                        i32.load8_u
                        local.get 2
                        i32.ne
                        if  ;; label = @11
                          local.get 3
                          i64.load offset=112
                          i64.const 0
                          i64.ge_s
                          if  ;; label = @12
                            local.get 3
                            local.get 3
                            i32.load offset=4
                            i32.const 1
                            i32.sub
                            i32.store offset=4
                          end
                          local.get 2
                          i32.const 0
                          i32.ge_s
                          br_if 10 (;@1;)
                          local.get 13
                          br_if 10 (;@1;)
                          br 9 (;@2;)
                        end
                        local.get 3
                        i32.load offset=4
                        local.get 3
                        i32.load offset=44
                        i32.sub
                        i64.extend_i32_s
                        local.get 3
                        i64.load offset=120
                        local.get 21
                        i64.add
                        i64.add
                        local.set 21
                        local.get 1
                        local.set 2
                        br 3 (;@7;)
                      end
                      i32.const 0
                      local.set 7
                      local.get 1
                      i32.const 2
                      i32.add
                      br 1 (;@8;)
                    end
                    block  ;; label = @9
                      local.get 0
                      i32.const 48
                      i32.sub
                      local.tee 0
                      i32.const 9
                      i32.gt_u
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load8_u offset=2
                      i32.const 36
                      i32.ne
                      br_if 0 (;@9;)
                      global.get 0
                      i32.const 16
                      i32.sub
                      local.tee 2
                      local.get 15
                      i32.store offset=12
                      local.get 2
                      local.get 15
                      local.get 0
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.const 4
                      i32.sub
                      local.get 15
                      local.get 0
                      i32.const 1
                      i32.gt_u
                      select
                      local.tee 0
                      i32.const 4
                      i32.add
                      i32.store offset=8
                      local.get 0
                      i32.load
                      local.set 7
                      local.get 1
                      i32.const 3
                      i32.add
                      br 1 (;@8;)
                    end
                    local.get 15
                    i32.load
                    local.set 7
                    local.get 15
                    i32.const 4
                    i32.add
                    local.set 15
                    local.get 1
                    i32.const 1
                    i32.add
                  end
                  local.set 2
                  i32.const 0
                  local.set 10
                  i32.const 0
                  local.set 4
                  local.get 2
                  i32.load8_u
                  local.tee 1
                  i32.const 48
                  i32.sub
                  i32.const 255
                  i32.and
                  i32.const 9
                  i32.le_u
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 4
                      i32.const 10
                      i32.mul
                      local.get 1
                      i32.const 255
                      i32.and
                      i32.add
                      i32.const 48
                      i32.sub
                      local.set 4
                      local.get 2
                      i32.load8_u offset=1
                      local.set 1
                      local.get 2
                      i32.const 1
                      i32.add
                      local.set 2
                      local.get 1
                      i32.const 48
                      i32.sub
                      i32.const 255
                      i32.and
                      i32.const 10
                      i32.lt_u
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 1
                  i32.const 255
                  i32.and
                  i32.const 109
                  i32.ne
                  if (result i32)  ;; label = @8
                    local.get 2
                  else
                    i32.const 0
                    local.set 8
                    local.get 7
                    i32.const 0
                    i32.ne
                    local.set 10
                    local.get 2
                    i32.load8_u offset=1
                    local.set 1
                    i32.const 0
                    local.set 12
                    local.get 2
                    i32.const 1
                    i32.add
                  end
                  local.tee 5
                  i32.const 1
                  i32.add
                  local.set 2
                  i32.const 3
                  local.set 0
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 1
                              i32.const 255
                              i32.and
                              i32.const 65
                              i32.sub
                              br_table 4 (;@9;) 9 (;@4;) 4 (;@9;) 9 (;@4;) 4 (;@9;) 4 (;@9;) 4 (;@9;) 9 (;@4;) 9 (;@4;) 9 (;@4;) 9 (;@4;) 3 (;@10;) 9 (;@4;) 9 (;@4;) 9 (;@4;) 9 (;@4;) 9 (;@4;) 9 (;@4;) 4 (;@9;) 9 (;@4;) 9 (;@4;) 9 (;@4;) 9 (;@4;) 4 (;@9;) 9 (;@4;) 9 (;@4;) 4 (;@9;) 9 (;@4;) 9 (;@4;) 9 (;@4;) 9 (;@4;) 9 (;@4;) 4 (;@9;) 9 (;@4;) 4 (;@9;) 4 (;@9;) 4 (;@9;) 4 (;@9;) 4 (;@9;) 0 (;@13;) 4 (;@9;) 5 (;@8;) 9 (;@4;) 1 (;@12;) 9 (;@4;) 4 (;@9;) 4 (;@9;) 4 (;@9;) 9 (;@4;) 9 (;@4;) 4 (;@9;) 2 (;@11;) 4 (;@9;) 9 (;@4;) 9 (;@4;) 4 (;@9;) 9 (;@4;) 2 (;@11;) 9 (;@4;)
                            end
                            local.get 5
                            i32.const 2
                            i32.add
                            local.get 2
                            local.get 5
                            i32.load8_u offset=1
                            i32.const 104
                            i32.eq
                            local.tee 0
                            select
                            local.set 2
                            i32.const -2
                            i32.const -1
                            local.get 0
                            select
                            local.set 0
                            br 4 (;@8;)
                          end
                          local.get 5
                          i32.const 2
                          i32.add
                          local.get 2
                          local.get 5
                          i32.load8_u offset=1
                          i32.const 108
                          i32.eq
                          local.tee 0
                          select
                          local.set 2
                          i32.const 3
                          i32.const 1
                          local.get 0
                          select
                          local.set 0
                          br 3 (;@8;)
                        end
                        i32.const 1
                        local.set 0
                        br 2 (;@8;)
                      end
                      i32.const 2
                      local.set 0
                      br 1 (;@8;)
                    end
                    i32.const 0
                    local.set 0
                    local.get 5
                    local.set 2
                  end
                  i32.const 1
                  local.get 0
                  local.get 2
                  i32.load8_u
                  local.tee 0
                  i32.const 47
                  i32.and
                  i32.const 3
                  i32.eq
                  local.tee 1
                  select
                  local.set 16
                  block  ;; label = @8
                    local.get 0
                    i32.const 32
                    i32.or
                    local.get 0
                    local.get 1
                    select
                    local.tee 11
                    i32.const 91
                    i32.eq
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      local.get 11
                      i32.const 110
                      i32.ne
                      if  ;; label = @10
                        local.get 11
                        i32.const 99
                        i32.ne
                        br_if 1 (;@9;)
                        i32.const 1
                        local.get 4
                        local.get 4
                        i32.const 1
                        i32.le_s
                        select
                        local.set 4
                        br 2 (;@8;)
                      end
                      local.get 7
                      local.get 16
                      local.get 21
                      call $via_make_webgl_gr_context_5993
                      br 2 (;@7;)
                    end
                    local.get 3
                    i64.const 0
                    call $fn_1057
                    loop  ;; label = @9
                      block (result i32)  ;; label = @10
                        local.get 3
                        i32.load offset=4
                        local.tee 0
                        local.get 3
                        i32.load offset=104
                        i32.ne
                        if  ;; label = @11
                          local.get 3
                          local.get 0
                          i32.const 1
                          i32.add
                          i32.store offset=4
                          local.get 0
                          i32.load8_u
                          br 1 (;@10;)
                        end
                        local.get 3
                        call $fn_417
                      end
                      local.tee 0
                      i32.const 32
                      i32.eq
                      local.get 0
                      i32.const 9
                      i32.sub
                      i32.const 5
                      i32.lt_u
                      i32.or
                      br_if 0 (;@9;)
                    end
                    local.get 3
                    i32.load offset=4
                    local.set 1
                    local.get 3
                    i64.load offset=112
                    i64.const 0
                    i64.ge_s
                    if  ;; label = @9
                      local.get 3
                      local.get 1
                      i32.const 1
                      i32.sub
                      local.tee 1
                      i32.store offset=4
                    end
                    local.get 1
                    local.get 3
                    i32.load offset=44
                    i32.sub
                    i64.extend_i32_s
                    local.get 3
                    i64.load offset=120
                    local.get 21
                    i64.add
                    i64.add
                    local.set 21
                  end
                  local.get 3
                  local.get 4
                  i64.extend_i32_s
                  local.tee 19
                  call $fn_1057
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=4
                    local.tee 0
                    local.get 3
                    i32.load offset=104
                    i32.ne
                    if  ;; label = @9
                      local.get 3
                      local.get 0
                      i32.const 1
                      i32.add
                      i32.store offset=4
                      br 1 (;@8;)
                    end
                    local.get 3
                    call $fn_417
                    i32.const 0
                    i32.lt_s
                    br_if 4 (;@4;)
                  end
                  local.get 3
                  i64.load offset=112
                  i64.const 0
                  i64.ge_s
                  if  ;; label = @8
                    local.get 3
                    local.get 3
                    i32.load offset=4
                    i32.const 1
                    i32.sub
                    i32.store offset=4
                  end
                  i32.const 16
                  local.set 1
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
                                          local.get 11
                                          i32.const 88
                                          i32.sub
                                          br_table 6 (;@13;) 11 (;@8;) 11 (;@8;) 2 (;@17;) 11 (;@8;) 11 (;@8;) 11 (;@8;) 11 (;@8;) 11 (;@8;) 1 (;@18;) 11 (;@8;) 2 (;@17;) 4 (;@15;) 1 (;@18;) 1 (;@18;) 1 (;@18;) 11 (;@8;) 5 (;@14;) 11 (;@8;) 11 (;@8;) 11 (;@8;) 11 (;@8;) 11 (;@8;) 3 (;@16;) 6 (;@13;) 11 (;@8;) 11 (;@8;) 2 (;@17;) 11 (;@8;) 4 (;@15;) 11 (;@8;) 11 (;@8;) 6 (;@13;) 0 (;@19;)
                                        end
                                        local.get 11
                                        i32.const 65
                                        i32.sub
                                        local.tee 0
                                        i32.const 6
                                        i32.gt_u
                                        br_if 10 (;@8;)
                                        i32.const 1
                                        local.get 0
                                        i32.shl
                                        i32.const 113
                                        i32.and
                                        i32.eqz
                                        br_if 10 (;@8;)
                                      end
                                      local.get 6
                                      i32.const 8
                                      i32.add
                                      local.get 3
                                      local.get 16
                                      i32.const 0
                                      call $fn_6002
                                      local.get 3
                                      i64.load offset=120
                                      i64.const 0
                                      local.get 3
                                      i32.load offset=4
                                      local.get 3
                                      i32.load offset=44
                                      i32.sub
                                      i64.extend_i32_s
                                      i64.sub
                                      i64.eq
                                      br_if 14 (;@3;)
                                      local.get 7
                                      i32.eqz
                                      br_if 9 (;@8;)
                                      local.get 6
                                      i64.load offset=16
                                      local.set 19
                                      local.get 6
                                      i64.load offset=8
                                      local.set 20
                                      local.get 16
                                      br_table 5 (;@12;) 6 (;@11;) 7 (;@10;) 9 (;@8;)
                                    end
                                    local.get 11
                                    i32.const 16
                                    i32.or
                                    i32.const 115
                                    i32.eq
                                    if  ;; label = @17
                                      local.get 6
                                      i32.const 32
                                      i32.add
                                      i32.const -1
                                      i32.const 257
                                      call $fn_1404
                                      local.get 6
                                      i32.const 0
                                      i32.store8 offset=32
                                      local.get 11
                                      i32.const 115
                                      i32.ne
                                      br_if 8 (;@9;)
                                      local.get 6
                                      i32.const 0
                                      i32.store8 offset=65
                                      local.get 6
                                      i32.const 0
                                      i32.store8 offset=46
                                      local.get 6
                                      i32.const 0
                                      i32.store offset=42 align=2
                                      br 8 (;@9;)
                                    end
                                    local.get 6
                                    i32.const 32
                                    i32.add
                                    local.get 2
                                    i32.load8_u offset=1
                                    local.tee 0
                                    i32.const 94
                                    i32.eq
                                    local.tee 1
                                    i32.const 257
                                    call $fn_1404
                                    local.get 6
                                    i32.const 0
                                    i32.store8 offset=32
                                    local.get 2
                                    i32.const 2
                                    i32.add
                                    local.get 2
                                    i32.const 1
                                    i32.add
                                    local.get 1
                                    select
                                    local.set 9
                                    block (result i32)  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 2
                                          i32.const 2
                                          i32.const 1
                                          local.get 1
                                          select
                                          i32.add
                                          i32.load8_u
                                          local.tee 1
                                          i32.const 45
                                          i32.ne
                                          if  ;; label = @20
                                            local.get 1
                                            i32.const 93
                                            i32.eq
                                            br_if 1 (;@19;)
                                            local.get 0
                                            i32.const 94
                                            i32.ne
                                            local.set 5
                                            local.get 9
                                            br 3 (;@17;)
                                          end
                                          local.get 6
                                          local.get 0
                                          i32.const 94
                                          i32.ne
                                          local.tee 5
                                          i32.store8 offset=78
                                          br 1 (;@18;)
                                        end
                                        local.get 6
                                        local.get 0
                                        i32.const 94
                                        i32.ne
                                        local.tee 5
                                        i32.store8 offset=126
                                      end
                                      local.get 9
                                      i32.const 1
                                      i32.add
                                    end
                                    local.set 2
                                    loop  ;; label = @17
                                      block  ;; label = @18
                                        local.get 2
                                        i32.load8_u
                                        local.tee 0
                                        i32.const 45
                                        i32.ne
                                        if  ;; label = @19
                                          local.get 0
                                          i32.eqz
                                          br_if 15 (;@4;)
                                          local.get 0
                                          i32.const 93
                                          i32.eq
                                          br_if 10 (;@9;)
                                          br 1 (;@18;)
                                        end
                                        i32.const 45
                                        local.set 0
                                        local.get 2
                                        i32.load8_u offset=1
                                        local.tee 9
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 9
                                        i32.const 93
                                        i32.eq
                                        br_if 0 (;@18;)
                                        local.get 2
                                        i32.const 1
                                        i32.add
                                        local.set 14
                                        block  ;; label = @19
                                          local.get 9
                                          local.get 2
                                          i32.const 1
                                          i32.sub
                                          i32.load8_u
                                          local.tee 1
                                          i32.le_u
                                          if  ;; label = @20
                                            local.get 9
                                            local.set 0
                                            br 1 (;@19;)
                                          end
                                          loop  ;; label = @20
                                            local.get 1
                                            i32.const 1
                                            i32.add
                                            local.tee 1
                                            local.get 6
                                            i32.const 32
                                            i32.add
                                            i32.add
                                            local.get 5
                                            i32.store8
                                            local.get 1
                                            local.get 14
                                            i32.load8_u
                                            local.tee 0
                                            i32.lt_u
                                            br_if 0 (;@20;)
                                          end
                                        end
                                        local.get 14
                                        local.set 2
                                      end
                                      local.get 6
                                      i32.const 32
                                      i32.add
                                      local.get 0
                                      i32.add
                                      local.get 5
                                      i32.store8 offset=1
                                      local.get 2
                                      i32.const 1
                                      i32.add
                                      local.set 2
                                      br 0 (;@17;)
                                    end
                                    unreachable
                                  end
                                  i32.const 8
                                  local.set 1
                                  br 2 (;@13;)
                                end
                                i32.const 10
                                local.set 1
                                br 1 (;@13;)
                              end
                              i32.const 0
                              local.set 1
                            end
                            i64.const 0
                            local.set 19
                            i32.const 0
                            local.set 4
                            i32.const 0
                            local.set 5
                            i64.const 0
                            local.set 20
                            global.get 0
                            i32.const 16
                            i32.sub
                            local.tee 9
                            global.set 0
                            block  ;; label = @13
                              local.get 1
                              i32.const 1
                              i32.eq
                              if  ;; label = @14
                                i32.const 1870720
                                i32.const 28
                                i32.store
                                br 1 (;@13;)
                              end
                              loop  ;; label = @14
                                block (result i32)  ;; label = @15
                                  local.get 3
                                  i32.load offset=4
                                  local.tee 0
                                  local.get 3
                                  i32.load offset=104
                                  i32.ne
                                  if  ;; label = @16
                                    local.get 3
                                    local.get 0
                                    i32.const 1
                                    i32.add
                                    i32.store offset=4
                                    local.get 0
                                    i32.load8_u
                                    br 1 (;@15;)
                                  end
                                  local.get 3
                                  call $fn_417
                                end
                                local.tee 0
                                i32.const 32
                                i32.eq
                                local.get 0
                                i32.const 9
                                i32.sub
                                i32.const 5
                                i32.lt_u
                                i32.or
                                br_if 0 (;@14;)
                              end
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 0
                                  i32.const 43
                                  i32.sub
                                  br_table 0 (;@15;) 1 (;@14;) 0 (;@15;) 1 (;@14;)
                                end
                                i64.const -1
                                i64.const 0
                                local.get 0
                                i32.const 45
                                i32.eq
                                select
                                local.set 20
                                local.get 3
                                i32.load offset=4
                                local.tee 0
                                local.get 3
                                i32.load offset=104
                                i32.ne
                                if  ;; label = @15
                                  local.get 3
                                  local.get 0
                                  i32.const 1
                                  i32.add
                                  i32.store offset=4
                                  local.get 0
                                  i32.load8_u
                                  local.set 0
                                  br 1 (;@14;)
                                end
                                local.get 3
                                call $fn_417
                                local.set 0
                              end
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 1
                                        i32.const 0
                                        i32.ne
                                        local.get 1
                                        i32.const 16
                                        i32.ne
                                        i32.and
                                        br_if 0 (;@18;)
                                        local.get 0
                                        i32.const 48
                                        i32.ne
                                        br_if 0 (;@18;)
                                        block (result i32)  ;; label = @19
                                          local.get 3
                                          i32.load offset=4
                                          local.tee 0
                                          local.get 3
                                          i32.load offset=104
                                          i32.ne
                                          if  ;; label = @20
                                            local.get 3
                                            local.get 0
                                            i32.const 1
                                            i32.add
                                            i32.store offset=4
                                            local.get 0
                                            i32.load8_u
                                            br 1 (;@19;)
                                          end
                                          local.get 3
                                          call $fn_417
                                        end
                                        local.tee 0
                                        i32.const -33
                                        i32.and
                                        i32.const 88
                                        i32.eq
                                        if  ;; label = @19
                                          i32.const 16
                                          local.set 1
                                          block (result i32)  ;; label = @20
                                            local.get 3
                                            i32.load offset=4
                                            local.tee 0
                                            local.get 3
                                            i32.load offset=104
                                            i32.ne
                                            if  ;; label = @21
                                              local.get 3
                                              local.get 0
                                              i32.const 1
                                              i32.add
                                              i32.store offset=4
                                              local.get 0
                                              i32.load8_u
                                              br 1 (;@20;)
                                            end
                                            local.get 3
                                            call $fn_417
                                          end
                                          local.tee 0
                                          i32.const 897953
                                          i32.add
                                          i32.load8_u
                                          i32.const 16
                                          i32.lt_u
                                          br_if 3 (;@16;)
                                          local.get 3
                                          i64.load offset=112
                                          i64.const 0
                                          i64.ge_s
                                          if  ;; label = @20
                                            local.get 3
                                            local.get 3
                                            i32.load offset=4
                                            i32.const 1
                                            i32.sub
                                            i32.store offset=4
                                          end
                                          local.get 3
                                          i64.const 0
                                          call $fn_1057
                                          br 6 (;@13;)
                                        end
                                        local.get 1
                                        br_if 1 (;@17;)
                                        i32.const 8
                                        local.set 1
                                        br 2 (;@16;)
                                      end
                                      local.get 1
                                      i32.const 10
                                      local.get 1
                                      select
                                      local.tee 1
                                      local.get 0
                                      i32.const 897953
                                      i32.add
                                      i32.load8_u
                                      i32.gt_u
                                      br_if 0 (;@17;)
                                      local.get 3
                                      i64.load offset=112
                                      i64.const 0
                                      i64.ge_s
                                      if  ;; label = @18
                                        local.get 3
                                        local.get 3
                                        i32.load offset=4
                                        i32.const 1
                                        i32.sub
                                        i32.store offset=4
                                      end
                                      local.get 3
                                      i64.const 0
                                      call $fn_1057
                                      i32.const 1870720
                                      i32.const 28
                                      i32.store
                                      br 4 (;@13;)
                                    end
                                    local.get 1
                                    i32.const 10
                                    i32.ne
                                    br_if 0 (;@16;)
                                    local.get 0
                                    i32.const 48
                                    i32.sub
                                    local.tee 4
                                    i32.const 9
                                    i32.le_u
                                    if  ;; label = @17
                                      i32.const 0
                                      local.set 0
                                      loop  ;; label = @18
                                        local.get 0
                                        i32.const 10
                                        i32.mul
                                        local.get 4
                                        i32.add
                                        local.tee 0
                                        i32.const 429496729
                                        i32.lt_u
                                        block (result i32)  ;; label = @19
                                          local.get 3
                                          i32.load offset=4
                                          local.tee 1
                                          local.get 3
                                          i32.load offset=104
                                          i32.ne
                                          if  ;; label = @20
                                            local.get 3
                                            local.get 1
                                            i32.const 1
                                            i32.add
                                            i32.store offset=4
                                            local.get 1
                                            i32.load8_u
                                            br 1 (;@19;)
                                          end
                                          local.get 3
                                          call $fn_417
                                        end
                                        i32.const 48
                                        i32.sub
                                        local.tee 4
                                        i32.const 9
                                        i32.le_u
                                        i32.and
                                        br_if 0 (;@18;)
                                      end
                                      local.get 0
                                      i64.extend_i32_u
                                      local.set 19
                                    end
                                    local.get 4
                                    i32.const 9
                                    i32.gt_u
                                    br_if 2 (;@14;)
                                    local.get 19
                                    i64.const 10
                                    i64.mul
                                    local.set 22
                                    local.get 4
                                    i64.extend_i32_u
                                    local.set 23
                                    loop  ;; label = @17
                                      block  ;; label = @18
                                        block (result i32)  ;; label = @19
                                          local.get 3
                                          i32.load offset=4
                                          local.tee 0
                                          local.get 3
                                          i32.load offset=104
                                          i32.ne
                                          if  ;; label = @20
                                            local.get 3
                                            local.get 0
                                            i32.const 1
                                            i32.add
                                            i32.store offset=4
                                            local.get 0
                                            i32.load8_u
                                            br 1 (;@19;)
                                          end
                                          local.get 3
                                          call $fn_417
                                        end
                                        local.tee 0
                                        i32.const 48
                                        i32.sub
                                        local.tee 1
                                        i32.const 9
                                        i32.le_u
                                        local.get 22
                                        local.get 23
                                        i64.add
                                        local.tee 19
                                        i64.const 1844674407370955162
                                        i64.lt_u
                                        i32.and
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 1
                                          i32.const 9
                                          i32.le_u
                                          br_if 1 (;@18;)
                                          br 5 (;@14;)
                                        end
                                        local.get 19
                                        i64.const 10
                                        i64.mul
                                        local.tee 22
                                        local.get 1
                                        i64.extend_i32_u
                                        local.tee 23
                                        i64.const -1
                                        i64.xor
                                        i64.le_u
                                        br_if 1 (;@17;)
                                      end
                                    end
                                    i32.const 10
                                    local.set 1
                                    br 1 (;@15;)
                                  end
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 1
                                      local.get 1
                                      i32.const 1
                                      i32.sub
                                      i32.and
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 0
                                        i32.const 897953
                                        i32.add
                                        i32.load8_u
                                        local.tee 5
                                        i32.gt_u
                                        br_if 1 (;@17;)
                                        br 2 (;@16;)
                                      end
                                      local.get 1
                                      local.get 0
                                      i32.const 897953
                                      i32.add
                                      i32.load8_u
                                      local.tee 4
                                      i32.le_u
                                      br_if 1 (;@16;)
                                      local.get 1
                                      i32.const 23
                                      i32.mul
                                      i32.const 5
                                      i32.shr_u
                                      i32.const 7
                                      i32.and
                                      i32.load8_s offset=898209
                                      local.set 14
                                      loop  ;; label = @18
                                        local.get 4
                                        local.get 5
                                        local.get 14
                                        i32.shl
                                        local.tee 17
                                        i32.or
                                        local.set 5
                                        local.get 1
                                        block (result i32)  ;; label = @19
                                          local.get 3
                                          i32.load offset=4
                                          local.tee 0
                                          local.get 3
                                          i32.load offset=104
                                          i32.ne
                                          if  ;; label = @20
                                            local.get 3
                                            local.get 0
                                            i32.const 1
                                            i32.add
                                            i32.store offset=4
                                            local.get 0
                                            i32.load8_u
                                            br 1 (;@19;)
                                          end
                                          local.get 3
                                          call $fn_417
                                        end
                                        local.tee 0
                                        i32.const 897953
                                        i32.add
                                        i32.load8_u
                                        local.tee 4
                                        i32.le_u
                                        local.tee 18
                                        i32.eqz
                                        local.get 17
                                        i32.const 134217728
                                        i32.lt_u
                                        i32.and
                                        br_if 0 (;@18;)
                                      end
                                      local.get 5
                                      i64.extend_i32_u
                                      local.set 19
                                      local.get 18
                                      br_if 2 (;@15;)
                                      i64.const -1
                                      local.get 14
                                      i64.extend_i32_u
                                      local.tee 22
                                      i64.shr_u
                                      local.tee 23
                                      local.get 19
                                      i64.lt_u
                                      br_if 2 (;@15;)
                                      loop  ;; label = @18
                                        local.get 4
                                        i64.extend_i32_u
                                        i64.const 255
                                        i64.and
                                        local.get 19
                                        local.get 22
                                        i64.shl
                                        i64.or
                                        local.set 19
                                        local.get 1
                                        block (result i32)  ;; label = @19
                                          local.get 3
                                          i32.load offset=4
                                          local.tee 0
                                          local.get 3
                                          i32.load offset=104
                                          i32.ne
                                          if  ;; label = @20
                                            local.get 3
                                            local.get 0
                                            i32.const 1
                                            i32.add
                                            i32.store offset=4
                                            local.get 0
                                            i32.load8_u
                                            br 1 (;@19;)
                                          end
                                          local.get 3
                                          call $fn_417
                                        end
                                        local.tee 0
                                        i32.const 897953
                                        i32.add
                                        i32.load8_u
                                        local.tee 4
                                        i32.le_u
                                        br_if 3 (;@15;)
                                        local.get 19
                                        local.get 23
                                        i64.le_u
                                        br_if 0 (;@18;)
                                      end
                                      br 2 (;@15;)
                                    end
                                    loop  ;; label = @17
                                      local.get 5
                                      local.get 1
                                      local.get 4
                                      i32.mul
                                      i32.add
                                      local.set 4
                                      local.get 1
                                      block (result i32)  ;; label = @18
                                        local.get 3
                                        i32.load offset=4
                                        local.tee 0
                                        local.get 3
                                        i32.load offset=104
                                        i32.ne
                                        if  ;; label = @19
                                          local.get 3
                                          local.get 0
                                          i32.const 1
                                          i32.add
                                          i32.store offset=4
                                          local.get 0
                                          i32.load8_u
                                          br 1 (;@18;)
                                        end
                                        local.get 3
                                        call $fn_417
                                      end
                                      local.tee 0
                                      i32.const 897953
                                      i32.add
                                      i32.load8_u
                                      local.tee 5
                                      i32.le_u
                                      local.tee 14
                                      i32.eqz
                                      local.get 4
                                      i32.const 119304647
                                      i32.lt_u
                                      i32.and
                                      br_if 0 (;@17;)
                                    end
                                    local.get 4
                                    i64.extend_i32_u
                                    local.set 19
                                    local.get 14
                                    br_if 1 (;@15;)
                                    local.get 1
                                    i64.extend_i32_u
                                    local.set 22
                                    loop  ;; label = @17
                                      local.get 19
                                      local.get 22
                                      i64.mul
                                      local.tee 23
                                      local.get 5
                                      i64.extend_i32_u
                                      i64.const 255
                                      i64.and
                                      local.tee 24
                                      i64.const -1
                                      i64.xor
                                      i64.gt_u
                                      br_if 2 (;@15;)
                                      local.get 23
                                      local.get 24
                                      i64.add
                                      local.set 19
                                      local.get 1
                                      block (result i32)  ;; label = @18
                                        local.get 3
                                        i32.load offset=4
                                        local.tee 0
                                        local.get 3
                                        i32.load offset=104
                                        i32.ne
                                        if  ;; label = @19
                                          local.get 3
                                          local.get 0
                                          i32.const 1
                                          i32.add
                                          i32.store offset=4
                                          local.get 0
                                          i32.load8_u
                                          br 1 (;@18;)
                                        end
                                        local.get 3
                                        call $fn_417
                                      end
                                      local.tee 0
                                      i32.const 897953
                                      i32.add
                                      i32.load8_u
                                      local.tee 5
                                      i32.le_u
                                      br_if 2 (;@15;)
                                      local.get 9
                                      local.get 22
                                      i64.const 0
                                      local.get 19
                                      i64.const 0
                                      call $fn_534
                                      local.get 9
                                      i64.load offset=8
                                      i64.eqz
                                      br_if 0 (;@17;)
                                    end
                                  end
                                end
                                local.get 1
                                local.get 0
                                i32.const 897953
                                i32.add
                                i32.load8_u
                                i32.le_u
                                br_if 0 (;@14;)
                                loop  ;; label = @15
                                  local.get 1
                                  block (result i32)  ;; label = @16
                                    local.get 3
                                    i32.load offset=4
                                    local.tee 0
                                    local.get 3
                                    i32.load offset=104
                                    i32.ne
                                    if  ;; label = @17
                                      local.get 3
                                      local.get 0
                                      i32.const 1
                                      i32.add
                                      i32.store offset=4
                                      local.get 0
                                      i32.load8_u
                                      br 1 (;@16;)
                                    end
                                    local.get 3
                                    call $fn_417
                                  end
                                  i32.const 897953
                                  i32.add
                                  i32.load8_u
                                  i32.gt_u
                                  br_if 0 (;@15;)
                                end
                                i32.const 1870720
                                i32.const 68
                                i32.store
                                i64.const -1
                                local.set 19
                                i64.const 0
                                local.set 20
                              end
                              local.get 3
                              i64.load offset=112
                              i64.const 0
                              i64.ge_s
                              if  ;; label = @14
                                local.get 3
                                local.get 3
                                i32.load offset=4
                                i32.const 1
                                i32.sub
                                i32.store offset=4
                              end
                              local.get 19
                              local.get 20
                              i64.xor
                              local.get 20
                              i64.sub
                              local.set 19
                            end
                            local.get 9
                            i32.const 16
                            i32.add
                            global.set 0
                            local.get 19
                            local.set 20
                            local.get 3
                            i64.load offset=120
                            i64.const 0
                            local.get 3
                            i32.load offset=4
                            local.get 3
                            i32.load offset=44
                            i32.sub
                            i64.extend_i32_s
                            i64.sub
                            i64.eq
                            br_if 9 (;@3;)
                            block  ;; label = @13
                              local.get 11
                              i32.const 112
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 7
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 7
                              local.get 19
                              i64.store32
                              br 5 (;@8;)
                            end
                            local.get 7
                            local.get 16
                            local.get 20
                            call $via_make_webgl_gr_context_5993
                            br 4 (;@8;)
                          end
                          local.get 7
                          local.get 20
                          local.get 19
                          call $via_make_webgl_gr_context_6031
                          f32.store
                          br 3 (;@8;)
                        end
                        local.get 7
                        local.get 20
                        local.get 19
                        call $fn_3671
                        f64.store
                        br 2 (;@8;)
                      end
                      local.get 7
                      local.get 20
                      i64.store
                      local.get 7
                      local.get 19
                      i64.store offset=8
                      br 1 (;@8;)
                    end
                    i32.const 31
                    local.get 4
                    i32.const 1
                    i32.add
                    local.get 11
                    i32.const 99
                    i32.ne
                    local.tee 9
                    select
                    local.set 5
                    block (result i32)  ;; label = @9
                      local.get 16
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        local.get 7
                        local.set 4
                        local.get 10
                        if  ;; label = @11
                          local.get 5
                          i32.const 2
                          i32.shl
                          call $malloc
                          local.tee 4
                          i32.eqz
                          br_if 5 (;@6;)
                        end
                        local.get 6
                        i64.const 0
                        i64.store offset=296 align=4
                        i32.const 0
                        local.set 1
                        block  ;; label = @11
                          block  ;; label = @12
                            loop  ;; label = @13
                              local.get 4
                              local.set 0
                              loop  ;; label = @14
                                local.get 6
                                block (result i32)  ;; label = @15
                                  local.get 3
                                  i32.load offset=4
                                  local.tee 4
                                  local.get 3
                                  i32.load offset=104
                                  i32.ne
                                  if  ;; label = @16
                                    local.get 3
                                    local.get 4
                                    i32.const 1
                                    i32.add
                                    i32.store offset=4
                                    local.get 4
                                    i32.load8_u
                                    br 1 (;@15;)
                                  end
                                  local.get 3
                                  call $fn_417
                                end
                                local.tee 4
                                i32.add
                                i32.load8_u offset=33
                                i32.eqz
                                br_if 2 (;@12;)
                                local.get 6
                                local.get 4
                                i32.store8 offset=27
                                local.get 6
                                i32.const 28
                                i32.add
                                local.get 6
                                i32.const 27
                                i32.add
                                i32.const 1
                                local.get 6
                                i32.const 296
                                i32.add
                                call $via_make_webgl_gr_context_2706
                                local.tee 4
                                i32.const -2
                                i32.eq
                                br_if 0 (;@14;)
                                local.get 4
                                i32.const -1
                                i32.eq
                                if  ;; label = @15
                                  i32.const 0
                                  local.set 8
                                  br 4 (;@11;)
                                end
                                local.get 0
                                if  ;; label = @15
                                  local.get 0
                                  local.get 1
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  local.get 6
                                  i32.load offset=28
                                  i32.store
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                  local.set 1
                                end
                                local.get 10
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 1
                                local.get 5
                                i32.ne
                                br_if 0 (;@14;)
                              end
                              local.get 0
                              local.get 5
                              local.tee 1
                              i32.const 1
                              i32.shl
                              i32.const 1
                              i32.or
                              local.tee 5
                              i32.const 2
                              i32.shl
                              call $fn_229
                              local.tee 4
                              br_if 0 (;@13;)
                            end
                            i32.const 0
                            local.set 8
                            local.get 0
                            local.set 12
                            i32.const 1
                            local.set 10
                            br 8 (;@4;)
                          end
                          i32.const 0
                          local.set 8
                          local.get 0
                          local.get 6
                          i32.load offset=296
                          i32.eqz
                          br_if 2 (;@9;)
                          drop
                        end
                        local.get 0
                        local.set 12
                        br 6 (;@4;)
                      end
                      local.get 10
                      if  ;; label = @10
                        i32.const 0
                        local.set 1
                        local.get 5
                        call $malloc
                        local.tee 4
                        i32.eqz
                        br_if 4 (;@6;)
                        loop  ;; label = @11
                          local.get 4
                          local.set 0
                          loop  ;; label = @12
                            local.get 6
                            block (result i32)  ;; label = @13
                              local.get 3
                              i32.load offset=4
                              local.tee 4
                              local.get 3
                              i32.load offset=104
                              i32.ne
                              if  ;; label = @14
                                local.get 3
                                local.get 4
                                i32.const 1
                                i32.add
                                i32.store offset=4
                                local.get 4
                                i32.load8_u
                                br 1 (;@13;)
                              end
                              local.get 3
                              call $fn_417
                            end
                            local.tee 4
                            i32.add
                            i32.load8_u offset=33
                            i32.eqz
                            if  ;; label = @13
                              local.get 0
                              local.set 8
                              i32.const 0
                              br 4 (;@9;)
                            end
                            local.get 0
                            local.get 1
                            i32.add
                            local.get 4
                            i32.store8
                            local.get 1
                            i32.const 1
                            i32.add
                            local.tee 1
                            local.get 5
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 0
                          local.get 5
                          local.tee 1
                          i32.const 1
                          i32.shl
                          i32.const 1
                          i32.or
                          local.tee 5
                          call $fn_229
                          local.tee 4
                          br_if 0 (;@11;)
                        end
                        i32.const 0
                        local.set 12
                        local.get 0
                        local.set 8
                        i32.const 1
                        local.set 10
                        br 6 (;@4;)
                      end
                      i32.const 0
                      local.set 1
                      local.get 7
                      if  ;; label = @10
                        loop  ;; label = @11
                          local.get 6
                          block (result i32)  ;; label = @12
                            local.get 3
                            i32.load offset=4
                            local.tee 0
                            local.get 3
                            i32.load offset=104
                            i32.ne
                            if  ;; label = @13
                              local.get 3
                              local.get 0
                              i32.const 1
                              i32.add
                              i32.store offset=4
                              local.get 0
                              i32.load8_u
                              br 1 (;@12;)
                            end
                            local.get 3
                            call $fn_417
                          end
                          local.tee 0
                          i32.add
                          i32.load8_u offset=33
                          if  ;; label = @12
                            local.get 1
                            local.get 7
                            i32.add
                            local.get 0
                            i32.store8
                            local.get 1
                            i32.const 1
                            i32.add
                            local.set 1
                            br 1 (;@11;)
                          else
                            local.get 7
                            local.tee 0
                            local.set 8
                            i32.const 0
                            br 3 (;@9;)
                          end
                          unreachable
                        end
                        unreachable
                      end
                      loop  ;; label = @10
                        block (result i32)  ;; label = @11
                          local.get 3
                          i32.load offset=4
                          local.tee 0
                          local.get 3
                          i32.load offset=104
                          i32.ne
                          if  ;; label = @12
                            local.get 3
                            local.get 0
                            i32.const 1
                            i32.add
                            i32.store offset=4
                            local.get 0
                            i32.load8_u
                            br 1 (;@11;)
                          end
                          local.get 3
                          call $fn_417
                        end
                        local.get 6
                        i32.add
                        i32.load8_u offset=33
                        br_if 0 (;@10;)
                      end
                      i32.const 0
                      local.set 0
                      i32.const 0
                      local.set 8
                      i32.const 0
                    end
                    local.set 12
                    local.get 3
                    i32.load offset=4
                    local.set 4
                    local.get 3
                    i64.load offset=112
                    i64.const 0
                    i64.ge_s
                    if  ;; label = @9
                      local.get 3
                      local.get 4
                      i32.const 1
                      i32.sub
                      local.tee 4
                      i32.store offset=4
                    end
                    local.get 3
                    i64.load offset=120
                    local.get 4
                    local.get 3
                    i32.load offset=44
                    i32.sub
                    i64.extend_i32_s
                    i64.add
                    local.tee 20
                    i64.eqz
                    br_if 5 (;@3;)
                    local.get 9
                    local.get 19
                    local.get 20
                    i64.eq
                    i32.or
                    i32.eqz
                    br_if 5 (;@3;)
                    local.get 10
                    if  ;; label = @9
                      local.get 7
                      local.get 0
                      i32.store
                    end
                    local.get 11
                    i32.const 99
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 12
                    if  ;; label = @9
                      local.get 12
                      local.get 1
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.const 0
                      i32.store
                    end
                    local.get 8
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      local.set 8
                      br 1 (;@8;)
                    end
                    local.get 1
                    local.get 8
                    i32.add
                    i32.const 0
                    i32.store8
                  end
                  local.get 3
                  i32.load offset=4
                  local.get 3
                  i32.load offset=44
                  i32.sub
                  i64.extend_i32_s
                  local.get 3
                  i64.load offset=120
                  local.get 21
                  i64.add
                  i64.add
                  local.set 21
                  local.get 13
                  local.get 7
                  i32.const 0
                  i32.ne
                  i32.add
                  local.set 13
                end
                local.get 2
                i32.const 1
                i32.add
                local.set 1
                local.get 2
                i32.load8_u offset=1
                local.tee 2
                br_if 1 (;@5;)
                br 5 (;@1;)
              end
            end
            i32.const 1
            local.set 10
            i32.const 0
            local.set 8
            i32.const 0
            local.set 12
          end
          local.get 13
          i32.const -1
          local.get 13
          select
          local.set 13
        end
        local.get 10
        i32.eqz
        br_if 1 (;@1;)
        local.get 8
        call $free
        local.get 12
        call $free
        br 1 (;@1;)
      end
      i32.const -1
      local.set 13
    end
    local.get 6
    i32.const 304
    i32.add
    global.set 0
    local.get 3
    i32.const 144
    i32.add
    global.set 0
    local.get 13)
  ;; Function 6005
  ;; Public source: cycle | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_6005 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 256
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.tee 7
      local.get 5
      i32.store
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 7
        i32.load
        local.get 1
        i32.load
        i32.const 256
        local.get 0
        local.get 0
        i32.const 256
        i32.ge_u
        select
        local.tee 4
        call $fn_1063
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 1
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.tee 6
          i32.load
          local.get 1
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 4
          call $fn_1063
          local.get 6
          local.get 6
          i32.load
          local.get 4
          i32.add
          i32.store
          local.get 2
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        local.get 4
        i32.sub
        local.tee 0
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.const 256
    i32.add
    global.set 0)
  ;; Function 6006
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_6006 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.const 1
    i32.sub
    local.tee 0
    i32.ctz
    i32.const 0
    local.get 0
    select
    local.tee 0
    if (result i32)  ;; label = @1
      local.get 0
    else
      local.get 1
      i32.ctz
      i32.const 0
      local.get 1
      select
      local.tee 0
      i32.const 32
      i32.or
      i32.const 0
      local.get 0
      select
    end)
  ;; Function 6007
  ;; Public source: checkint | match: likely
  (func $fn_6007 (type 1) (param i32) (result i32)
    (local i32)
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 0
      i32.const 23
      i32.shr_u
      i32.const 255
      i32.and
      local.tee 1
      i32.const 127
      i32.lt_u
      br_if 0 (;@1;)
      drop
      i32.const 2
      local.get 1
      i32.const 150
      i32.gt_u
      br_if 0 (;@1;)
      drop
      i32.const 0
      i32.const 1
      i32.const 150
      local.get 1
      i32.sub
      i32.shl
      local.tee 1
      i32.const 1
      i32.sub
      local.get 0
      i32.and
      br_if 0 (;@1;)
      drop
      i32.const 1
      i32.const 2
      local.get 0
      local.get 1
      i32.and
      select
    end)
  ;; Function 6008
  ;; Public source: __get_locale | match: close
  (func $fn_6008 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load8_u
      br_if 0 (;@1;)
      i32.const 76202
      call $fn_988
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.load8_u
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 12
      i32.mul
      i32.const 896656
      i32.add
      call $fn_988
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.load8_u
        br_if 1 (;@1;)
      end
      i32.const 77503
      call $fn_988
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.load8_u
        br_if 1 (;@1;)
      end
      i32.const 105157
      local.set 1
    end
    block  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          local.get 2
          i32.add
          i32.load8_u
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const 47
          i32.eq
          br_if 0 (;@3;)
          i32.const 23
          local.set 4
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          i32.const 23
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 2
      local.set 4
    end
    i32.const 105157
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load8_u
              local.tee 2
              i32.const 46
              i32.eq
              br_if 0 (;@5;)
              local.get 1
              local.get 4
              i32.add
              i32.load8_u
              br_if 0 (;@5;)
              local.get 1
              local.set 3
              local.get 2
              i32.const 67
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 3
            i32.load8_u offset=1
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 3
          i32.const 105157
          call $fn_235
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const 70755
          call $fn_235
          br_if 1 (;@2;)
        end
        local.get 0
        i32.eqz
        if  ;; label = @3
          i32.const 896756
          local.set 2
          local.get 3
          i32.load8_u offset=1
          i32.const 46
          i32.eq
          br_if 2 (;@1;)
        end
        i32.const 0
        return
      end
      i32.const 1871396
      i32.load
      local.tee 2
      if  ;; label = @2
        loop  ;; label = @3
          local.get 3
          local.get 2
          i32.const 8
          i32.add
          call $fn_235
          i32.eqz
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=32
          local.tee 2
          br_if 0 (;@3;)
        end
      end
      i32.const 36
      call $malloc
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 20
        i32.store offset=4
        local.get 2
        i32.const 896736
        i32.store
        local.get 2
        i32.const 8
        i32.add
        local.tee 1
        local.get 3
        local.get 4
        call $fn_1063
        local.get 1
        local.get 4
        i32.add
        i32.const 0
        i32.store8
        local.get 2
        i32.const 1871396
        i32.load
        i32.store offset=32
        i32.const 1871396
        local.get 2
        i32.store
      end
      local.get 2
      i32.const 896756
      local.get 0
      local.get 2
      i32.or
      select
      local.set 2
    end
    local.get 2)
  ;; Function 6009
  ;; Public source: __newlocale | match: close
  (func $fn_6009 (type 19) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        loop  ;; label = @3
          local.get 1
          i32.const 8
          i32.add
          local.tee 2
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          local.get 0
          i32.const 79487
          i32.const 126303
          i32.const 1
          local.get 0
          i32.shl
          i32.const 2147483647
          i32.and
          select
          call $fn_6008
          local.tee 3
          i32.store
          local.get 3
          i32.const -1
          i32.eq
          br_if 1 (;@2;)
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          i32.const 6
          i32.ne
          br_if 0 (;@3;)
        end
        i32.const 908112
        local.set 0
        local.get 2
        i32.const 908112
        i32.const 24
        call $fn_219
        i32.eqz
        br_if 1 (;@1;)
        i32.const 908136
        local.set 0
        local.get 2
        i32.const 908136
        i32.const 24
        call $fn_219
        i32.eqz
        br_if 1 (;@1;)
        i32.const 0
        local.set 0
        i32.const 1871392
        i32.load8_u
        i32.eqz
        if  ;; label = @3
          loop  ;; label = @4
            local.get 0
            i32.const 2
            i32.shl
            local.get 0
            i32.const 126303
            call $fn_6008
            i32.store offset=1871344
            local.get 0
            i32.const 1
            i32.add
            local.tee 0
            i32.const 6
            i32.ne
            br_if 0 (;@4;)
          end
          i32.const 1871392
          i32.const 1
          i32.store8
          i32.const 1871368
          i32.const 1871344
          i32.load
          i32.store
        end
        i32.const 1871344
        local.set 0
        local.get 1
        i32.const 8
        i32.add
        local.tee 2
        i32.const 1871344
        i32.const 24
        call $fn_219
        i32.eqz
        br_if 1 (;@1;)
        i32.const 1871368
        local.set 0
        local.get 2
        i32.const 1871368
        i32.const 24
        call $fn_219
        i32.eqz
        br_if 1 (;@1;)
        i32.const 24
        call $malloc
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i64.load offset=24 align=4
        i64.store offset=16 align=4
        local.get 0
        local.get 1
        v128.load offset=8 align=4
        v128.store align=4
        br 1 (;@1;)
      end
      i32.const 0
      local.set 0
    end
    local.get 1
    i32.const 32
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6010
  (func $fn_6010 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 0
    i32.store offset=12
    i32.const -28
    local.set 3
    block (result i32)  ;; label = @1
      i32.const 1871340
      i32.load
      local.tee 2
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          local.get 0
          local.get 2
          i32.load
          i32.eq
          br_if 2 (;@1;)
          drop
          local.get 4
          local.get 2
          i32.store offset=12
          local.get 2
          i32.load offset=36
          local.tee 2
          br_if 0 (;@3;)
        end
      end
      i32.const 0
    end
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=4
      local.get 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=36
      local.set 3
      block  ;; label = @2
        local.get 4
        i32.load offset=12
        local.tee 5
        if  ;; label = @3
          local.get 5
          local.get 3
          i32.store offset=36
          br 1 (;@2;)
        end
        i32.const 1871340
        local.get 3
        i32.store
      end
      local.get 2
      i32.load offset=16
      local.tee 3
      i32.const 32
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        i32.load offset=32
        local.get 3
        local.get 2
        i32.load offset=12
        local.get 2
        i64.load offset=24
        call $host_Za
        drop
      end
      local.get 2
      i32.load offset=8
      if  ;; label = @2
        local.get 2
        i32.load
        call $free
      end
      i32.const 0
      local.set 3
      local.get 2
      i32.load8_u offset=16
      i32.const 32
      i32.and
      br_if 0 (;@1;)
      local.get 2
      call $free
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 3
    local.tee 0
    i32.const -4095
    i32.ge_u
    if (result i32)  ;; label = @1
      i32.const 1870720
      i32.const 0
      local.get 3
      i32.sub
      i32.store
      i32.const 0
    else
      local.get 0
    end
    drop)
  ;; Function 6011
  (func $fn_6011 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 2147483647
    i32.ge_u
    if  ;; label = @1
      i32.const 1870720
      i32.const 48
      i32.store
      i32.const -1
      return
    end
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 32
          i32.and
          if  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 0
              i32.const 15
              i32.add
              i32.const -16
              i32.and
              local.tee 7
              i32.const 40
              i32.add
              local.tee 2
              i32.const -65600
              i32.ge_u
              if  ;; label = @6
                i32.const 1870720
                i32.const 48
                i32.store
                i32.const 0
                br 1 (;@5;)
              end
              i32.const 0
              i32.const 16
              local.get 2
              i32.const 11
              i32.add
              i32.const -8
              i32.and
              local.get 2
              i32.const 11
              i32.lt_u
              select
              local.tee 5
              i32.const 65548
              i32.add
              call $malloc
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              drop
              local.get 2
              i32.const 8
              i32.sub
              local.set 3
              block  ;; label = @6
                local.get 2
                i32.const 65535
                i32.and
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  local.set 2
                  br 1 (;@6;)
                end
                local.get 2
                i32.const 4
                i32.sub
                local.tee 8
                i32.load
                local.tee 9
                i32.const -8
                i32.and
                local.get 2
                i32.const 65535
                i32.add
                i32.const -65536
                i32.and
                i32.const 8
                i32.sub
                local.tee 2
                i32.const 65536
                i32.const 0
                local.get 2
                local.get 3
                i32.sub
                i32.const 15
                i32.le_u
                select
                i32.add
                local.tee 2
                local.get 3
                i32.sub
                local.tee 4
                i32.sub
                local.set 6
                local.get 9
                i32.const 3
                i32.and
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  i32.load
                  local.set 3
                  local.get 2
                  local.get 6
                  i32.store offset=4
                  local.get 2
                  local.get 3
                  local.get 4
                  i32.add
                  i32.store
                  br 1 (;@6;)
                end
                local.get 2
                local.get 6
                local.get 2
                i32.load offset=4
                i32.const 1
                i32.and
                i32.or
                i32.const 2
                i32.or
                i32.store offset=4
                local.get 2
                local.get 6
                i32.add
                local.tee 6
                local.get 6
                i32.load offset=4
                i32.const 1
                i32.or
                i32.store offset=4
                local.get 8
                local.get 4
                local.get 8
                i32.load
                i32.const 1
                i32.and
                i32.or
                i32.const 2
                i32.or
                i32.store
                local.get 3
                local.get 4
                i32.add
                local.tee 6
                local.get 6
                i32.load offset=4
                i32.const 1
                i32.or
                i32.store offset=4
                local.get 3
                local.get 4
                call $fn_2712
              end
              block  ;; label = @6
                local.get 2
                i32.load offset=4
                local.tee 3
                i32.const 3
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.const -8
                i32.and
                local.tee 4
                local.get 5
                i32.const 16
                i32.add
                i32.le_u
                br_if 0 (;@6;)
                local.get 2
                local.get 5
                local.get 3
                i32.const 1
                i32.and
                i32.or
                i32.const 2
                i32.or
                i32.store offset=4
                local.get 2
                local.get 5
                i32.add
                local.tee 3
                local.get 4
                local.get 5
                i32.sub
                local.tee 5
                i32.const 3
                i32.or
                i32.store offset=4
                local.get 2
                local.get 4
                i32.add
                local.tee 4
                local.get 4
                i32.load offset=4
                i32.const 1
                i32.or
                i32.store offset=4
                local.get 3
                local.get 5
                call $fn_2712
              end
              local.get 2
              i32.const 8
              i32.add
            end
            local.tee 2
            br_if 1 (;@3;)
            i32.const -48
            br 3 (;@1;)
          end
          local.get 0
          i32.const 1
          local.get 1
          local.get 2
          i64.const 0
          i32.const 40
          call $malloc
          local.tee 3
          i32.const 8
          i32.add
          local.get 3
          call $host_Ya
          local.tee 5
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 3
            local.get 2
            i32.store offset=12
            local.get 3
            i32.load
            local.set 2
            br 2 (;@2;)
          end
          local.get 3
          call $free
          local.get 5
          br 2 (;@1;)
        end
        local.get 2
        i32.const 0
        local.get 7
        call $fn_1404
        local.get 2
        local.get 7
        i32.add
        local.tee 3
        local.get 2
        i32.store
        local.get 3
        i64.const -4294967295
        i64.store offset=8
      end
      local.get 3
      i32.const 1
      i32.store offset=32
      local.get 3
      i64.const 0
      i64.store offset=24
      local.get 3
      local.get 1
      i32.store offset=16
      local.get 3
      local.get 0
      i32.store offset=4
      local.get 3
      i32.const 1871340
      i32.load
      i32.store offset=36
      i32.const 1871340
      local.get 3
      i32.store
      local.get 2
    end
    local.tee 0
    i32.const -48
    i32.const -63
    local.get 1
    i32.const 48
    i32.and
    i32.const 32
    i32.eq
    select
    local.get 0
    i32.const -63
    i32.ne
    select
    local.tee 0
    i32.const -4095
    i32.ge_u
    if (result i32)  ;; label = @1
      i32.const 1870720
      i32.const 0
      local.get 0
      i32.sub
      i32.store
      i32.const -1
    else
      local.get 0
    end)
  ;; Function 6012
  ;; Public source: roundf | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_6012 (type 52) (param f32) (result f32)
    (local f32 i32 i32)
    local.get 0
    i32.reinterpret_f32
    local.tee 2
    i32.const 23
    i32.shr_u
    i32.const 255
    i32.and
    local.tee 3
    i32.const 149
    i32.le_u
    if (result f32)  ;; label = @1
      local.get 3
      i32.const 125
      i32.le_u
      if  ;; label = @2
        local.get 0
        f32.const 0x0p+0 (;=0;)
        f32.mul
        return
      end
      block (result f32)  ;; label = @2
        local.get 0
        f32.abs
        local.tee 0
        f32.const 0x1p+23 (;=8.38861e+06;)
        f32.add
        f32.const -0x1p+23 (;=-8.38861e+06;)
        f32.add
        local.get 0
        f32.sub
        local.tee 1
        f32.const 0x1p-1 (;=0.5;)
        f32.gt
        if  ;; label = @3
          local.get 0
          local.get 1
          f32.add
          f32.const -0x1p+0 (;=-1;)
          f32.add
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        f32.add
        local.tee 0
        local.get 1
        f32.const -0x1p-1 (;=-0.5;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 0
        f32.const 0x1p+0 (;=1;)
        f32.add
      end
      local.tee 0
      f32.neg
      local.get 0
      local.get 2
      i32.const 0
      i32.lt_s
      select
    else
      local.get 0
    end)
  ;; Function 6013
  ;; Public source: set_as_rect(SkPathRaw*, SkSpan<SkPoint, 4294967295ul>, SkRect const&, SkPathDirection, unsigned int) | src/core/SkPathRawShapes.cpp | match: close
  (func $fn_6013 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.set 6
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    local.get 1
    i32.store
    local.get 0
    v128.const i32x4 0x00000004 0x0001edd4 0x00000005 0x00000000
    v128.store offset=4 align=4
    local.get 0
    local.get 3
    v128.load align=4
    v128.store offset=24 align=4
    local.get 0
    i32.const 0
    i32.store8 offset=40
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            local.tee 7
            br_table 1 (;@3;) 0 (;@4;) 2 (;@2;)
          end
          i32.const 1
          local.set 7
        end
        local.get 0
        i32.const 1
        i32.store8 offset=48
        local.get 0
        local.get 7
        i32.store offset=44
        local.get 3
        i32.load
        local.set 0
        local.get 6
        local.get 3
        i32.load offset=4
        local.tee 8
        i32.store offset=12
        local.get 6
        local.get 0
        i32.store offset=8
        local.get 3
        i32.load offset=8
        local.set 7
        local.get 6
        local.get 8
        i32.store offset=20
        local.get 6
        local.get 7
        i32.store offset=16
        local.get 6
        local.get 3
        i32.load offset=12
        local.tee 3
        i32.store offset=36
        local.get 6
        local.get 0
        i32.store offset=32
        local.get 6
        local.get 3
        i32.store offset=28
        local.get 6
        local.get 7
        i32.store offset=24
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 6
        i32.const 8
        i32.add
        local.tee 7
        local.get 5
        i32.const 3
        i32.and
        i32.const 3
        i32.shl
        i32.add
        i64.load align=4
        i64.store align=4
        local.get 2
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.const 3
        i32.const 1
        local.get 4
        select
        local.tee 0
        local.get 5
        i32.add
        local.tee 3
        i32.const 3
        i32.and
        i32.const 3
        i32.shl
        local.get 7
        i32.add
        i64.load align=4
        i64.store offset=8 align=4
        local.get 2
        i32.const 2
        i32.le_u
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        local.get 3
        i32.add
        local.tee 3
        i32.const 3
        i32.and
        i32.const 3
        i32.shl
        local.get 7
        i32.add
        i64.load align=4
        i64.store offset=16 align=4
        local.get 2
        i32.const 3
        i32.ne
        br_if 1 (;@1;)
      end
      unreachable
    end
    local.get 1
    local.get 6
    i32.const 8
    i32.add
    local.get 0
    local.get 3
    i32.add
    i32.const 3
    i32.and
    i32.const 3
    i32.shl
    i32.add
    i64.load align=4
    i64.store offset=24 align=4)
  ;; Function 6014
  ;; Public source: __fstatat | match: close
  (func $fn_6014 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            local.get 3
            i32.const 4096
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.load8_u
            br_if 1 (;@3;)
            local.get 0
            local.get 2
            call $host_gb
            br 3 (;@1;)
          end
          block  ;; label = @4
            local.get 0
            i32.const -100
            i32.ne
            if  ;; label = @5
              local.get 3
              i32.eqz
              local.get 1
              i32.load8_u
              local.tee 4
              i32.const 47
              i32.eq
              i32.and
              br_if 1 (;@4;)
              local.get 3
              i32.const 256
              i32.ne
              br_if 2 (;@3;)
              local.get 4
              i32.const 47
              i32.ne
              br_if 2 (;@3;)
              br 3 (;@2;)
            end
            local.get 3
            i32.const 256
            i32.eq
            br_if 2 (;@2;)
            local.get 3
            br_if 1 (;@3;)
          end
          local.get 1
          local.get 2
          call $host_eb
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        call $host_cb
        br 1 (;@1;)
      end
      local.get 1
      local.get 2
      call $host_db
    end
    local.tee 0
    i32.const -4095
    i32.ge_u
    if (result i32)  ;; label = @1
      i32.const 1870720
      i32.const 0
      local.get 0
      i32.sub
      i32.store
      i32.const -1
    else
      local.get 0
    end)
  ;; Function 6015
  ;; Public source: frexp | match: exact
  (func $fn_6015 (type 125) (param f64 i32) (result f64)
    (local i32 i64)
    local.get 0
    i64.reinterpret_f64
    local.tee 3
    i64.const 52
    i64.shr_u
    i32.wrap_i64
    i32.const 2047
    i32.and
    local.tee 2
    i32.const 2047
    i32.ne
    if (result f64)  ;; label = @1
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 0
        f64.const 0x0p+0 (;=0;)
        f64.eq
        if (result i32)  ;; label = @3
          i32.const 0
        else
          local.get 0
          f64.const 0x1p+64 (;=1.84467e+19;)
          f64.mul
          local.get 1
          call $fn_6015
          local.set 0
          local.get 1
          i32.load
          i32.const -64
          i32.add
        end
        i32.store
        local.get 0
        return
      end
      local.get 1
      local.get 2
      i32.const 1022
      i32.sub
      i32.store
      local.get 3
      i64.const -9218868437227405313
      i64.and
      i64.const 4602678819172646912
      i64.or
      f64.reinterpret_i64
    else
      local.get 0
    end)
  ;; Function 6016
  ;; Public source: fread | match: close
  (func $fn_6016 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 2
    local.get 2
    i32.load offset=72
    local.tee 3
    i32.const 1
    i32.sub
    local.get 3
    i32.or
    i32.store offset=72
    local.get 2
    i32.load offset=4
    local.tee 3
    local.get 2
    i32.load offset=8
    local.tee 4
    i32.eq
    if (result i32)  ;; label = @1
      local.get 1
    else
      local.get 0
      local.get 3
      local.get 4
      local.get 3
      i32.sub
      local.tee 4
      local.get 1
      local.get 1
      local.get 4
      i32.gt_u
      select
      local.tee 4
      call $fn_1063
      local.get 2
      local.get 3
      local.get 4
      i32.add
      i32.store offset=4
      local.get 0
      local.get 4
      i32.add
      local.set 0
      local.get 1
      local.get 4
      i32.sub
    end
    local.tee 3
    if  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          call $fn_3659
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 0
            local.get 3
            local.get 2
            i32.load offset=32
            call_indirect (type 5)
            local.tee 4
            br_if 1 (;@3;)
          end
          local.get 1
          local.get 3
          i32.sub
          return
        end
        local.get 0
        local.get 4
        i32.add
        local.set 0
        local.get 3
        local.get 4
        i32.sub
        local.tee 3
        br_if 0 (;@2;)
      end
    end
    local.get 1)
  ;; Function 6017
  ;; Public source: fopen | match: close
  (func $fn_6017 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        i32.const 69353
        local.get 1
        i32.load8_s
        call $via_make_webgl_gr_context_353
        i32.eqz
        if  ;; label = @3
          i32.const 1870720
          i32.const 28
          i32.store
          br 1 (;@2;)
        end
        i32.const 2
        local.set 2
        local.get 1
        i32.const 43
        call $via_make_webgl_gr_context_353
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.load8_u
          i32.const 114
          i32.ne
          local.set 2
        end
        local.get 2
        i32.const 128
        i32.or
        local.get 2
        local.get 1
        i32.const 120
        call $via_make_webgl_gr_context_353
        select
        local.tee 2
        i32.const 524288
        i32.or
        local.get 2
        local.get 1
        i32.const 101
        call $via_make_webgl_gr_context_353
        select
        local.tee 2
        local.get 2
        i32.const 64
        i32.or
        local.get 1
        i32.load8_u
        local.tee 2
        i32.const 114
        i32.eq
        select
        local.tee 3
        i32.const 512
        i32.or
        local.get 3
        local.get 2
        i32.const 119
        i32.eq
        select
        local.tee 3
        i32.const 1024
        i32.or
        local.get 3
        local.get 2
        i32.const 97
        i32.eq
        select
        local.set 2
        local.get 5
        i64.const 438
        i64.store
        i32.const -100
        local.get 0
        local.get 2
        i32.const 32768
        i32.or
        local.get 5
        call $host_n
        local.tee 2
        i32.const -4095
        i32.ge_u
        if  ;; label = @3
          i32.const 1870720
          i32.const 0
          local.get 2
          i32.sub
          i32.store
          i32.const -1
          local.set 2
        end
        local.get 2
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        global.get 0
        i32.const 32
        i32.sub
        local.tee 3
        global.set 0
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              i32.const 69353
              local.get 1
              i32.load8_s
              call $via_make_webgl_gr_context_353
              i32.eqz
              if  ;; label = @6
                i32.const 1870720
                i32.const 28
                i32.store
                br 1 (;@5;)
              end
              i32.const 1176
              call $malloc
              local.tee 0
              br_if 1 (;@4;)
            end
            i32.const 0
            br 1 (;@3;)
          end
          local.get 0
          i32.const 0
          i32.const 144
          call $fn_1404
          local.get 1
          i32.const 43
          call $via_make_webgl_gr_context_353
          local.get 1
          i32.load8_u
          local.set 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 8
            i32.const 4
            local.get 1
            i32.const 114
            i32.eq
            select
            i32.store
          end
          block  ;; label = @4
            local.get 1
            i32.const 97
            i32.ne
            if  ;; label = @5
              local.get 0
              i32.load
              local.set 1
              br 1 (;@4;)
            end
            local.get 2
            i32.const 3
            i32.const 0
            call $host_m
            local.tee 1
            i32.const 1024
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 3
              local.get 1
              i32.const 1024
              i32.or
              i64.extend_i32_s
              i64.store offset=16
              local.get 2
              i32.const 4
              local.get 3
              i32.const 16
              i32.add
              call $host_m
              drop
            end
            local.get 0
            local.get 0
            i32.load
            i32.const 128
            i32.or
            local.tee 1
            i32.store
          end
          local.get 0
          i32.const -1
          i32.store offset=80
          local.get 0
          i32.const 1024
          i32.store offset=48
          local.get 0
          local.get 2
          i32.store offset=60
          local.get 0
          local.get 0
          i32.const 152
          i32.add
          i32.store offset=44
          block  ;; label = @4
            local.get 1
            i32.const 8
            i32.and
            br_if 0 (;@4;)
            local.get 3
            local.get 3
            i32.const 24
            i32.add
            i64.extend_i32_u
            i64.store
            local.get 2
            i32.const 21523
            local.get 3
            call $host_jb
            br_if 0 (;@4;)
            local.get 0
            i32.const 10
            i32.store offset=80
          end
          local.get 0
          i32.const 9029
          i32.store offset=40
          local.get 0
          i32.const 9030
          i32.store offset=36
          local.get 0
          i32.const 9031
          i32.store offset=32
          local.get 0
          i32.const 9032
          i32.store offset=12
          i32.const 1871705
          i32.load8_u
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const -1
            i32.store offset=76
          end
          local.get 0
          i32.const 1871400
          i32.load
          local.tee 1
          i32.store offset=56
          local.get 1
          if  ;; label = @4
            local.get 1
            local.get 0
            i32.store offset=52
          end
          i32.const 1871400
          local.get 0
          i32.store
          local.get 0
        end
        local.set 4
        local.get 3
        i32.const 32
        i32.add
        global.set 0
        local.get 4
        br_if 1 (;@1;)
        local.get 2
        call $host_j
        drop
      end
      i32.const 0
      local.set 4
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 6018
  ;; Public source: __expo2 | match: exact
  (func $fn_6018 (type 62) (param f64 f64) (result f64)
    local.get 1
    f64.const 0x1p+1021 (;=2.24712e+307;)
    f64.mul
    local.get 0
    f64.const -0x1.62066151add8bp+10 (;=-1416.1;)
    f64.add
    call $fn_2714
    f64.mul
    f64.const 0x1p+1021 (;=2.24712e+307;)
    f64.mul)
  ;; Function 6019
  ;; Public source: __rem_pio2_large | match: likely
  (func $fn_6019 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local f64 f64 f64 f64 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 560
    i32.sub
    local.tee 10
    global.set 0
    local.get 2
    local.get 2
    i32.const 3
    i32.sub
    i32.const 24
    i32.div_s
    local.tee 9
    i32.const 0
    local.get 9
    i32.const 0
    i32.gt_s
    select
    local.tee 12
    i32.const -24
    i32.mul
    i32.add
    local.set 17
    local.get 4
    i32.const 2
    i32.shl
    i32.load offset=893808
    local.tee 15
    local.get 3
    i32.const 1
    i32.sub
    local.tee 14
    i32.add
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 3
      local.get 15
      i32.add
      local.set 9
      local.get 12
      local.get 14
      i32.sub
      local.set 2
      loop  ;; label = @2
        local.get 10
        i32.const 320
        i32.add
        local.get 11
        i32.const 3
        i32.shl
        i32.add
        local.get 2
        i32.const 0
        i32.lt_s
        if (result f64)  ;; label = @3
          f64.const 0x0p+0 (;=0;)
        else
          local.get 2
          i32.const 2
          i32.shl
          i32.load offset=893824
          f64.convert_i32_s
        end
        f64.store
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        local.get 11
        i32.const 1
        i32.add
        local.tee 11
        local.get 9
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 17
    i32.const 24
    i32.sub
    local.set 13
    i32.const 0
    local.set 9
    local.get 15
    i32.const 0
    local.get 15
    i32.const 0
    i32.gt_s
    select
    local.set 11
    local.get 3
    i32.const 0
    i32.le_s
    local.set 16
    loop  ;; label = @1
      block  ;; label = @2
        local.get 16
        if  ;; label = @3
          f64.const 0x0p+0 (;=0;)
          local.set 5
          br 1 (;@2;)
        end
        local.get 9
        local.get 14
        i32.add
        local.set 18
        i32.const 0
        local.set 2
        f64.const 0x0p+0 (;=0;)
        local.set 5
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          f64.load
          local.get 10
          i32.const 320
          i32.add
          local.get 18
          local.get 2
          i32.sub
          i32.const 3
          i32.shl
          i32.add
          f64.load
          f64.mul
          local.get 5
          f64.add
          local.set 5
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 10
      local.get 9
      i32.const 3
      i32.shl
      i32.add
      local.get 5
      f64.store
      local.get 9
      local.get 11
      i32.eq
      local.get 9
      i32.const 1
      i32.add
      local.set 9
      i32.eqz
      br_if 0 (;@1;)
    end
    i32.const 47
    local.get 17
    i32.sub
    local.set 20
    i32.const 48
    local.get 17
    i32.sub
    local.set 18
    local.get 12
    i32.const 2
    i32.shl
    i32.const 893824
    i32.add
    local.set 21
    local.get 17
    i32.const 25
    i32.lt_s
    local.set 19
    local.get 15
    local.set 9
    loop  ;; label = @1
      local.get 10
      local.get 9
      i32.const 3
      i32.shl
      i32.add
      f64.load
      local.set 5
      i32.const 0
      local.set 2
      local.get 9
      local.set 11
      local.get 9
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 10
          i32.const 480
          i32.add
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.get 5
          f64.const 0x1p-24 (;=5.96046e-08;)
          f64.mul
          i32.trunc_sat_f64_s
          f64.convert_i32_s
          local.tee 6
          f64.const -0x1p+24 (;=-1.67772e+07;)
          f64.mul
          local.get 5
          f64.add
          i32.trunc_sat_f64_s
          i32.store
          local.get 10
          local.get 11
          i32.const 3
          i32.shl
          i32.add
          i32.const 8
          i32.sub
          f64.load
          local.get 6
          f64.add
          local.set 5
          local.get 11
          i32.const 1
          i32.sub
          local.set 11
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      local.get 13
      call $fn_1403
      local.tee 5
      local.get 5
      f64.const 0x1p-3 (;=0.125;)
      f64.mul
      f64.floor
      f64.const -0x1p+3 (;=-8;)
      f64.mul
      f64.add
      local.tee 5
      local.get 5
      i32.trunc_sat_f64_s
      local.tee 16
      f64.convert_i32_s
      f64.sub
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 19
              i32.eqz
              if  ;; label = @6
                local.get 9
                i32.const 2
                i32.shl
                local.get 10
                i32.add
                local.tee 2
                local.get 2
                i32.load offset=476
                local.tee 2
                local.get 2
                local.get 18
                i32.shr_s
                local.tee 2
                local.get 18
                i32.shl
                i32.sub
                local.tee 11
                i32.store offset=476
                local.get 2
                local.get 16
                i32.add
                local.set 16
                local.get 11
                local.get 20
                i32.shr_s
                br 1 (;@5;)
              end
              local.get 13
              br_if 1 (;@4;)
              local.get 9
              i32.const 2
              i32.shl
              local.get 10
              i32.add
              i32.load offset=476
              i32.const 23
              i32.shr_s
            end
            local.tee 14
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          i32.const 2
          local.set 14
          local.get 5
          f64.const 0x1p-1 (;=0.5;)
          f64.ge
          br_if 0 (;@3;)
          i32.const 0
          local.set 14
          br 1 (;@2;)
        end
        i32.const 0
        local.set 2
        i32.const 0
        local.set 12
        i32.const 1
        local.set 11
        local.get 9
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 10
            i32.const 480
            i32.add
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            local.tee 22
            i32.load
            local.set 11
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 22
                local.get 12
                if (result i32)  ;; label = @7
                  i32.const 16777215
                else
                  local.get 11
                  i32.eqz
                  br_if 1 (;@6;)
                  i32.const 16777216
                end
                local.get 11
                i32.sub
                i32.store
                i32.const 1
                local.set 12
                i32.const 0
                br 1 (;@5;)
              end
              i32.const 0
              local.set 12
              i32.const 1
            end
            local.set 11
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          local.get 19
          br_if 0 (;@3;)
          i32.const 8388607
          local.set 2
          block  ;; label = @4
            block  ;; label = @5
              local.get 13
              i32.const 1
              i32.sub
              br_table 1 (;@4;) 0 (;@5;) 2 (;@3;)
            end
            i32.const 4194303
            local.set 2
          end
          local.get 9
          i32.const 2
          i32.shl
          local.get 10
          i32.add
          local.tee 12
          local.get 12
          i32.load offset=476
          local.get 2
          i32.and
          i32.store offset=476
        end
        local.get 16
        i32.const 1
        i32.add
        local.set 16
        local.get 14
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
        f64.const 0x1p+0 (;=1;)
        local.get 5
        f64.sub
        local.set 5
        i32.const 2
        local.set 14
        local.get 11
        br_if 0 (;@2;)
        local.get 5
        f64.const 0x1p+0 (;=1;)
        local.get 13
        call $fn_1403
        f64.sub
        local.set 5
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          f64.const 0x0p+0 (;=0;)
          f64.eq
          if  ;; label = @4
            i32.const 0
            local.set 11
            local.get 9
            local.set 2
            local.get 9
            local.get 15
            i32.le_s
            br_if 2 (;@2;)
            loop  ;; label = @5
              local.get 10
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
              local.get 11
              i32.or
              local.set 11
              local.get 2
              local.get 15
              i32.gt_s
              br_if 0 (;@5;)
            end
            local.get 11
            i32.eqz
            br_if 2 (;@2;)
            loop  ;; label = @5
              local.get 13
              i32.const 24
              i32.sub
              local.set 13
              local.get 10
              i32.const 480
              i32.add
              local.get 9
              i32.const 1
              i32.sub
              local.tee 9
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.eqz
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 5
            i32.const 24
            local.get 17
            i32.sub
            call $fn_1403
            local.tee 5
            f64.const 0x1p+24 (;=1.67772e+07;)
            f64.ge
            if  ;; label = @5
              local.get 10
              i32.const 480
              i32.add
              local.get 9
              i32.const 2
              i32.shl
              i32.add
              local.get 5
              f64.const 0x1p-24 (;=5.96046e-08;)
              f64.mul
              i32.trunc_sat_f64_s
              local.tee 2
              f64.convert_i32_s
              f64.const -0x1p+24 (;=-1.67772e+07;)
              f64.mul
              local.get 5
              f64.add
              i32.trunc_sat_f64_s
              i32.store
              local.get 9
              i32.const 1
              i32.add
              local.set 9
              local.get 17
              local.set 13
              br 1 (;@4;)
            end
            local.get 5
            i32.trunc_sat_f64_s
            local.set 2
          end
          local.get 10
          i32.const 480
          i32.add
          local.get 9
          i32.const 2
          i32.shl
          i32.add
          local.get 2
          i32.store
        end
        f64.const 0x1p+0 (;=1;)
        local.get 13
        call $fn_1403
        local.set 5
        local.get 9
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 9
          local.set 3
          loop  ;; label = @4
            local.get 10
            local.get 3
            local.tee 0
            i32.const 3
            i32.shl
            i32.add
            local.get 5
            local.get 10
            i32.const 480
            i32.add
            local.get 0
            i32.const 2
            i32.shl
            i32.add
            i32.load
            f64.convert_i32_s
            f64.mul
            f64.store
            local.get 0
            i32.const 1
            i32.sub
            local.set 3
            local.get 5
            f64.const 0x1p-24 (;=5.96046e-08;)
            f64.mul
            local.set 5
            local.get 0
            br_if 0 (;@4;)
          end
          local.get 9
          local.set 12
          loop  ;; label = @4
            block  ;; label = @5
              local.get 15
              local.get 9
              local.get 12
              i32.sub
              local.tee 0
              local.get 0
              local.get 15
              i32.gt_s
              select
              local.tee 3
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                f64.const 0x0p+0 (;=0;)
                local.set 5
                br 1 (;@5;)
              end
              local.get 10
              local.get 12
              i32.const 3
              i32.shl
              i32.add
              local.set 11
              i32.const 0
              local.set 2
              f64.const 0x0p+0 (;=0;)
              local.set 5
              loop  ;; label = @6
                local.get 2
                i32.const 3
                i32.shl
                local.tee 13
                f64.load offset=896592
                local.get 11
                local.get 13
                i32.add
                f64.load
                f64.mul
                local.get 5
                f64.add
                local.set 5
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
            i32.const 160
            i32.add
            local.get 0
            i32.const 3
            i32.shl
            i32.add
            local.get 5
            f64.store
            local.get 12
            i32.const 0
            i32.gt_s
            local.get 12
            i32.const 1
            i32.sub
            local.set 12
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  i32.const 1
                  i32.sub
                  br_table 2 (;@5;) 2 (;@5;) 0 (;@7;) 1 (;@6;)
                end
                f64.const 0x0p+0 (;=0;)
                local.set 5
                block  ;; label = @7
                  local.get 9
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 9
                  local.set 2
                  loop  ;; label = @8
                    local.get 10
                    i32.const 160
                    i32.add
                    local.get 2
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 0
                    i32.const 8
                    i32.sub
                    local.tee 3
                    local.get 3
                    f64.load
                    local.tee 6
                    local.get 0
                    f64.load
                    local.tee 7
                    f64.add
                    local.tee 8
                    f64.store
                    local.get 0
                    local.get 7
                    local.get 6
                    local.get 8
                    f64.sub
                    f64.add
                    f64.store
                    local.get 2
                    i32.const 1
                    i32.gt_u
                    local.get 2
                    i32.const 1
                    i32.sub
                    local.set 2
                    br_if 0 (;@8;)
                  end
                  local.get 9
                  i32.const 1
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 9
                  local.set 2
                  loop  ;; label = @8
                    local.get 10
                    i32.const 160
                    i32.add
                    local.get 2
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 0
                    i32.const 8
                    i32.sub
                    local.tee 3
                    local.get 3
                    f64.load
                    local.tee 5
                    local.get 0
                    f64.load
                    local.tee 6
                    f64.add
                    local.tee 7
                    f64.store
                    local.get 0
                    local.get 6
                    local.get 5
                    local.get 7
                    f64.sub
                    f64.add
                    f64.store
                    local.get 2
                    i32.const 2
                    i32.gt_u
                    local.get 2
                    i32.const 1
                    i32.sub
                    local.set 2
                    br_if 0 (;@8;)
                  end
                  f64.const 0x0p+0 (;=0;)
                  local.set 5
                  loop  ;; label = @8
                    local.get 5
                    local.get 10
                    i32.const 160
                    i32.add
                    local.get 9
                    i32.const 3
                    i32.shl
                    i32.add
                    f64.load
                    f64.add
                    local.set 5
                    local.get 9
                    i32.const 2
                    i32.gt_u
                    local.get 9
                    i32.const 1
                    i32.sub
                    local.set 9
                    br_if 0 (;@8;)
                  end
                end
                local.get 10
                f64.load offset=160
                local.set 6
                local.get 14
                br_if 2 (;@4;)
                local.get 1
                local.get 6
                f64.store
                local.get 10
                f64.load offset=168
                local.set 6
                local.get 1
                local.get 5
                f64.store offset=16
                local.get 1
                local.get 6
                f64.store offset=8
                br 3 (;@3;)
              end
              f64.const 0x0p+0 (;=0;)
              local.set 5
              local.get 9
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 9
                  local.tee 0
                  i32.const 1
                  i32.sub
                  local.set 9
                  local.get 5
                  local.get 10
                  i32.const 160
                  i32.add
                  local.get 0
                  i32.const 3
                  i32.shl
                  i32.add
                  f64.load
                  f64.add
                  local.set 5
                  local.get 0
                  br_if 0 (;@7;)
                end
              end
              local.get 1
              local.get 5
              f64.neg
              local.get 5
              local.get 14
              select
              f64.store
              br 2 (;@3;)
            end
            f64.const 0x0p+0 (;=0;)
            local.set 5
            local.get 9
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 9
              local.set 3
              loop  ;; label = @6
                local.get 3
                local.tee 0
                i32.const 1
                i32.sub
                local.set 3
                local.get 5
                local.get 10
                i32.const 160
                i32.add
                local.get 0
                i32.const 3
                i32.shl
                i32.add
                f64.load
                f64.add
                local.set 5
                local.get 0
                br_if 0 (;@6;)
              end
            end
            local.get 1
            local.get 5
            f64.neg
            local.get 5
            local.get 14
            select
            f64.store
            local.get 10
            f64.load offset=160
            local.get 5
            f64.sub
            local.set 5
            i32.const 1
            local.set 2
            local.get 9
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              loop  ;; label = @6
                local.get 5
                local.get 10
                i32.const 160
                i32.add
                local.get 2
                i32.const 3
                i32.shl
                i32.add
                f64.load
                f64.add
                local.set 5
                local.get 2
                local.get 9
                i32.ne
                local.get 2
                i32.const 1
                i32.add
                local.set 2
                br_if 0 (;@6;)
              end
            end
            local.get 1
            local.get 5
            f64.neg
            local.get 5
            local.get 14
            select
            f64.store offset=8
            br 1 (;@3;)
          end
          local.get 1
          local.get 6
          f64.neg
          f64.store
          local.get 10
          f64.load offset=168
          local.set 6
          local.get 1
          local.get 5
          f64.neg
          f64.store offset=16
          local.get 1
          local.get 6
          f64.neg
          f64.store offset=8
        end
        local.get 10
        i32.const 560
        i32.add
        global.set 0
        local.get 16
        i32.const 7
        i32.and
        return
      end
      i32.const 1
      local.set 2
      loop  ;; label = @2
        local.get 2
        local.tee 11
        i32.const 1
        i32.add
        local.set 2
        local.get 10
        i32.const 480
        i32.add
        local.get 15
        local.get 11
        i32.sub
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.eqz
        br_if 0 (;@2;)
      end
      local.get 9
      local.get 11
      i32.add
      local.set 11
      loop  ;; label = @2
        local.get 10
        i32.const 320
        i32.add
        local.get 3
        local.get 9
        i32.add
        local.tee 12
        i32.const 3
        i32.shl
        i32.add
        local.get 21
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        i32.const 2
        i32.shl
        i32.add
        i32.load
        f64.convert_i32_s
        f64.store
        i32.const 0
        local.set 2
        f64.const 0x0p+0 (;=0;)
        local.set 5
        local.get 3
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 0
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            f64.load
            local.get 10
            i32.const 320
            i32.add
            local.get 12
            local.get 2
            i32.sub
            i32.const 3
            i32.shl
            i32.add
            f64.load
            f64.mul
            local.get 5
            f64.add
            local.set 5
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 10
        local.get 9
        i32.const 3
        i32.shl
        i32.add
        local.get 5
        f64.store
        local.get 9
        local.get 11
        i32.lt_s
        br_if 0 (;@2;)
      end
      local.get 11
      local.set 9
      br 0 (;@1;)
    end
    unreachable)
  ;; Function 6020
  ;; Public source: cbrt | match: close
  (func $fn_6020 (type 53) (param f64) (result f64)
    (local f64 i32)
    local.get 0
    i64.reinterpret_f64
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.const 2147483647
    i32.and
    local.tee 2
    i32.const 2146435072
    i32.ge_u
    if  ;; label = @1
      local.get 0
      local.get 0
      f64.add
      return
    end
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 2
        i32.const 1048575
        i32.gt_u
        if  ;; label = @3
          local.get 0
          local.set 1
          i32.const 715094163
          br 1 (;@2;)
        end
        local.get 0
        f64.const 0x1p+54 (;=1.80144e+16;)
        f64.mul
        local.tee 1
        i64.reinterpret_f64
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.const 2147483647
        i32.and
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        i32.const 696219795
      end
      local.get 2
      i32.const 3
      i32.div_u
      i32.add
      i64.extend_i32_u
      i64.const 32
      i64.shl
      f64.reinterpret_i64
      local.get 1
      f64.copysign
      local.tee 1
      local.get 1
      local.get 1
      f64.mul
      local.get 1
      local.get 0
      f64.div
      f64.mul
      local.tee 1
      local.get 1
      local.get 1
      f64.mul
      f64.mul
      local.get 1
      f64.const 0x1.2b000d4e4edd7p-3 (;=0.145996;)
      f64.mul
      f64.const -0x1.844cbbee751d9p-1 (;=-0.758398;)
      f64.add
      f64.mul
      local.get 1
      local.get 1
      f64.const 0x1.9f1604a49d6c2p+0 (;=1.62143;)
      f64.mul
      f64.const -0x1.e28e092f0242p+0 (;=-1.88498;)
      f64.add
      f64.mul
      f64.const 0x1.e03e60f61e692p+0 (;=1.87595;)
      f64.add
      f64.add
      f64.mul
      i64.reinterpret_f64
      i64.const -1073741824
      i64.and
      i64.const 2147483648
      i64.add
      f64.reinterpret_i64
      local.tee 1
      local.get 0
      local.get 1
      local.get 1
      f64.mul
      f64.div
      local.tee 0
      local.get 1
      f64.sub
      local.get 1
      local.get 1
      f64.add
      local.get 0
      f64.add
      f64.div
      f64.mul
      local.get 1
      f64.add
      local.set 0
    end
    local.get 0)
  ;; Function 6021
  ;; Public source: do_tzset | match: exact
  (func $fn_6021 (type 25)
    i32.const 1871260
    i32.load
    i32.eqz
    if  ;; label = @1
      i32.const 1871252
      i32.const 1871256
      i32.const 1871280
      i32.const 1871312
      call $host_mb
      i32.const 1871264
      i32.const 1871312
      i32.store
      i32.const 1871260
      i32.const 1871280
      i32.store
    end)
  ;; Function 6022
  ;; Direct call path from pencil_text_style_set_font_variations
  ;; Direct callers in the API: pencil_text_style_set_font_variations
  (func $via_text_style_set_font_variations_6022 (type 2) (param i32 i32)
    (local i32 i64 i64)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 2
      i32.const 536870912
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 3
          i32.shl
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load
          local.get 0
          i32.load
          local.get 2
          memory.copy
        end
        local.get 0
        i32.load8_u offset=8
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load
          call $free_if_nonzero_208
        end
        local.get 1
        i64.load align=4
        local.tee 4
        i64.const 35
        i64.shr_u
        local.set 3
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.wrap_i64
            local.tee 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i64.eqz
              br_if 1 (;@4;)
              call $fn_631
              unreachable
            end
            local.get 3
            i64.const 536870911
            i64.ne
            br_if 1 (;@3;)
            call $fn_613
            unreachable
          end
          local.get 0
          i32.const 1
          i32.store offset=8
          local.get 0
          local.get 1
          i32.store
          call $fn_6024
          unreachable
        end
        local.get 0
        local.get 1
        i32.store
        local.get 0
        local.get 3
        i32.wrap_i64
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=8
        return
      end
      call $fn_6023
      unreachable
    end
    call $fn_1062
    unreachable)
  ;; Function 6023
  (func $fn_6023 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 24641
    i32.store offset=8
    local.get 0
    i32.const 624
    i32.store offset=4
    local.get 0
    i32.const 55937
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 6024
  (func $fn_6024 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 38387
    i32.store offset=8
    local.get 0
    i32.const 738
    i32.store offset=4
    local.get 0
    i32.const 55937
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 6025
  ;; Direct callers in the API: pencil_runtime_effect_make_shader, pencil_text_style_set_font_variations
  (func $fn_6025 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 106801
    i32.store offset=8
    local.get 0
    i32.const 180
    i32.store offset=4
    local.get 0
    i32.const 55937
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 6026
  ;; Direct callers in the API: pencil_paragraph_style_set_strut_style, pencil_text_style_set_font_families
  (func $fn_6026 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.get 0
      i32.load
      local.tee 4
      i32.sub
      local.tee 5
      i32.const 2
      i32.shr_s
      i32.const 1
      i32.add
      local.tee 3
      i32.const 1073741824
      i32.lt_u
      if  ;; label = @2
        i32.const 1073741823
        local.get 0
        i32.load offset=8
        local.get 4
        i32.sub
        local.tee 4
        i32.const 1
        i32.shr_s
        local.tee 6
        local.get 3
        local.get 3
        local.get 6
        i32.lt_u
        select
        local.get 4
        i32.const 2147483644
        i32.ge_u
        select
        local.tee 3
        i32.const 1073741824
        i32.ge_u
        br_if 1 (;@1;)
        local.get 3
        i32.const 2
        i32.shl
        local.tee 3
        call $allocate_or_abort_207
        local.tee 4
        local.get 3
        i32.add
        local.set 6
        local.get 4
        local.get 5
        i32.add
        local.get 1
        local.get 2
        call $fn_592
        local.tee 7
        local.get 0
        i32.load
        local.tee 2
        local.get 0
        i32.load offset=4
        local.tee 5
        i32.sub
        i32.add
        local.set 4
        local.get 2
        local.get 5
        i32.ne
        if  ;; label = @3
          local.get 2
          local.set 3
          local.get 4
          local.set 1
          loop  ;; label = @4
            local.get 1
            local.get 3
            call $fn_234
            i32.const 4
            i32.add
            local.set 1
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          loop  ;; label = @4
            local.get 2
            call $fn_209
            i32.const 4
            i32.add
            local.tee 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 0
          i32.load
          local.set 2
        end
        local.get 0
        local.get 7
        i32.const 4
        i32.add
        local.tee 1
        i32.store offset=4
        local.get 0
        local.get 4
        i32.store
        local.get 0
        i32.load offset=8
        drop
        local.get 0
        local.get 6
        i32.store offset=8
        local.get 2
        if  ;; label = @3
          local.get 2
          call $free
        end
        local.get 1
        return
      end
      call $fn_1823
      unreachable
    end
    call $fn_1822
    unreachable)
  ;; Function 6027
  ;; Direct callers in the API: pencil_paragraph_style_set_strut_style, pencil_text_style_set_font_families
  (func $fn_6027 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=8
        local.get 0
        i32.load
        local.tee 2
        i32.sub
        i32.const 2
        i32.shr_s
        i32.le_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 1073741824
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=4
        local.set 3
        local.get 1
        i32.const 2
        i32.shl
        local.tee 1
        call $allocate_or_abort_207
        local.tee 4
        local.get 1
        i32.add
        local.set 6
        local.get 4
        local.get 3
        local.get 2
        i32.sub
        i32.add
        local.set 7
        local.get 2
        local.get 3
        i32.ne
        if  ;; label = @3
          local.get 2
          local.set 1
          local.get 4
          local.set 5
          loop  ;; label = @4
            local.get 5
            local.get 1
            call $fn_234
            i32.const 4
            i32.add
            local.set 5
            local.get 1
            i32.const 4
            i32.add
            local.tee 1
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
          loop  ;; label = @4
            local.get 2
            call $fn_209
            i32.const 4
            i32.add
            local.tee 2
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 0
          i32.load offset=8
          drop
          local.get 0
          i32.load
          local.set 2
        end
        local.get 0
        local.get 6
        i32.store offset=8
        local.get 0
        local.get 7
        i32.store offset=4
        local.get 0
        local.get 4
        i32.store
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        call $free
      end
      return
    end
    call $fn_1823
    unreachable)
  ;; Function 6028
  (func $fn_6028 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    i32.store offset=12
    i32.const 1853000
    local.get 0
    local.get 1
    i32.const 9035
    i32.const 9036
    call $fn_2143
    drop
    local.get 0
    call $fn_218
    local.get 0
    i32.add
    i32.const 1
    i32.sub
    i32.load8_u
    i32.const 10
    i32.ne
    if  ;; label = @1
      i32.const 1853000
      call $fn_2713
    end
    call $fn_225
    unreachable)
