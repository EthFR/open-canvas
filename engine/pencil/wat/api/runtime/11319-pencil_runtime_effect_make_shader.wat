  ;; Function 11319
  ;; Exports: Ei = pencil_runtime_effect_make_shader
  (func $pencil_runtime_effect_make_shader (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64 f32 v128)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 6
      i32.const -64
      i32.sub
      local.get 1
      local.get 2
      call $fn_395
      local.get 6
      i32.load offset=64
      local.set 10
    end
    local.get 6
    i64.const 34359738368
    i64.store offset=128 align=4
    local.get 6
    local.get 6
    i32.const 108
    i32.add
    i32.store offset=124
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                i32.const 0
                local.set 1
                local.get 4
                if  ;; label = @7
                  local.get 6
                  i32.const 124
                  i32.add
                  local.set 7
                  local.get 4
                  i32.const 5
                  i32.ge_s
                  if  ;; label = @8
                    local.get 4
                    i32.const 1073741824
                    i32.ge_s
                    if  ;; label = @9
                      call $fn_230
                      local.get 6
                      i32.load offset=128
                      local.set 1
                    end
                    local.get 6
                    i64.const 1073741823
                    i64.store offset=72
                    local.get 6
                    i32.const 4
                    i32.store offset=64
                    local.get 6
                    i32.const 136
                    i32.add
                    local.get 6
                    i32.const -64
                    i32.sub
                    local.get 1
                    local.get 4
                    i32.add
                    f64.const 0x1p+0 (;=1;)
                    call $fn_220
                    local.get 6
                    local.get 6
                    i64.load offset=136 align=4
                    i64.store offset=40
                    local.get 7
                    local.get 6
                    i32.const 40
                    i32.add
                    call $via_runtime_effect_make_shader_3669
                  end
                  loop  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 3
                        local.get 8
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        local.tee 2
                        if  ;; label = @11
                          local.get 2
                          i32.load offset=4
                          local.tee 1
                          i32.const 0
                          i32.le_s
                          br_if 6 (;@5;)
                          local.get 2
                          local.get 1
                          i32.const 1
                          i32.add
                          i32.store offset=4
                          local.get 6
                          i32.load offset=128
                          local.tee 1
                          local.get 6
                          i32.load offset=132
                          i32.const 1
                          i32.shr_u
                          i32.lt_s
                          if  ;; label = @12
                            local.get 6
                            i32.load offset=124
                            local.get 1
                            i32.const 2
                            i32.shl
                            i32.add
                            local.get 2
                            i32.store
                            br 3 (;@9;)
                          end
                          local.get 1
                          i32.const 1073741823
                          i32.ge_u
                          if  ;; label = @12
                            call $fn_230
                            local.get 6
                            i32.load offset=128
                            local.set 1
                          end
                          local.get 6
                          i64.const 1073741823
                          i64.store offset=72
                          local.get 6
                          i32.const 4
                          i32.store offset=64
                          local.get 6
                          i32.const 136
                          i32.add
                          local.get 6
                          i32.const -64
                          i32.sub
                          local.get 1
                          i32.const 1
                          i32.add
                          f64.const 0x1.8p+0 (;=1.5;)
                          call $fn_220
                          local.get 6
                          i32.load offset=136
                          local.get 6
                          i32.load offset=128
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 2
                          i32.store
                          local.get 6
                          local.get 6
                          i64.load offset=136
                          local.tee 11
                          i64.store offset=64
                          local.get 6
                          local.get 11
                          i64.store offset=32
                          local.get 7
                          local.get 6
                          i32.const 32
                          i32.add
                          call $via_runtime_effect_make_shader_3669
                          br 1 (;@10;)
                        end
                        local.get 6
                        i32.load offset=128
                        local.tee 1
                        local.get 6
                        i32.load offset=132
                        i32.const 1
                        i32.shr_u
                        i32.lt_s
                        if  ;; label = @11
                          local.get 6
                          i32.load offset=124
                          local.get 1
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.const 0
                          i32.store
                          br 2 (;@9;)
                        end
                        local.get 1
                        i32.const 1073741823
                        i32.ge_u
                        if  ;; label = @11
                          call $fn_230
                          local.get 6
                          i32.load offset=128
                          local.set 1
                        end
                        local.get 6
                        i64.const 1073741823
                        i64.store offset=72
                        local.get 6
                        i32.const 4
                        i32.store offset=64
                        local.get 6
                        i32.const 136
                        i32.add
                        local.get 6
                        i32.const -64
                        i32.sub
                        local.get 1
                        i32.const 1
                        i32.add
                        f64.const 0x1.8p+0 (;=1.5;)
                        call $fn_220
                        local.get 6
                        i32.load offset=136
                        local.get 6
                        i32.load offset=128
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.const 0
                        i32.store
                        local.get 6
                        local.get 6
                        i64.load offset=136
                        local.tee 11
                        i64.store offset=64
                        local.get 6
                        local.get 11
                        i64.store offset=24
                        local.get 7
                        local.get 6
                        i32.const 24
                        i32.add
                        call $via_runtime_effect_make_shader_3669
                      end
                      local.get 6
                      i32.load offset=128
                      local.set 1
                    end
                    local.get 6
                    local.get 1
                    i32.const 1
                    i32.add
                    local.tee 1
                    i32.store offset=128
                    local.get 8
                    i32.const 1
                    i32.add
                    local.tee 8
                    local.get 4
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 6
                i64.const 69784829952
                i64.store offset=96
                local.get 6
                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                v128.store offset=80
                local.get 6
                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                v128.store offset=64
                local.get 5
                if  ;; label = @7
                  local.get 5
                  f32.load offset=32
                  local.set 12
                  local.get 6
                  local.get 5
                  v128.load align=4
                  v128.store offset=64
                  local.get 5
                  v128.load offset=16 align=4
                  local.set 13
                  local.get 6
                  i32.const 128
                  i32.store offset=100
                  local.get 6
                  local.get 12
                  f32.store offset=96
                  local.get 6
                  local.get 13
                  v128.store offset=80
                  local.get 6
                  i32.const -64
                  i32.sub
                  local.set 9
                end
                local.get 6
                local.get 10
                i32.store offset=60
                local.get 1
                i32.const 0
                i32.lt_s
                br_if 2 (;@4;)
                local.get 6
                local.get 1
                i32.store offset=56
                local.get 6
                local.get 6
                i32.load offset=124
                local.tee 2
                i32.store offset=52
                block  ;; label = @7
                  local.get 2
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i32.eqz
                    br_if 1 (;@7;)
                    call $fn_631
                    unreachable
                  end
                  local.get 1
                  i32.const 1073741823
                  i32.ge_u
                  br_if 4 (;@3;)
                end
                local.get 6
                local.get 6
                i64.load offset=52 align=4
                i64.store offset=16
                local.get 6
                i32.const 136
                i32.add
                local.get 0
                local.get 6
                i32.const 60
                i32.add
                local.get 6
                i32.const 16
                i32.add
                local.get 9
                call $fn_2524
                block  ;; label = @7
                  local.get 6
                  i32.load offset=60
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 0
                  i32.load
                  local.tee 1
                  i32.const 1
                  i32.sub
                  i32.store
                  local.get 1
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const 1
                  i32.store
                  local.get 0
                  i32.load offset=4
                  local.tee 1
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=12
                    local.get 0
                    i32.load offset=8
                    local.get 1
                    call_indirect (type 2)
                  end
                  local.get 0
                  call $free
                end
                local.get 6
                i32.load offset=136
                local.get 6
                i32.load offset=128
                local.tee 0
                if  ;; label = @7
                  local.get 6
                  i32.load offset=124
                  local.tee 2
                  i32.eqz
                  br_if 5 (;@2;)
                  local.get 2
                  local.get 0
                  i32.const 2
                  i32.shl
                  i32.add
                  local.set 4
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.load
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=4
                      local.tee 1
                      i32.const 0
                      i32.le_s
                      br_if 8 (;@1;)
                      local.get 0
                      local.get 1
                      i32.const 1
                      i32.sub
                      i32.store offset=4
                      local.get 1
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 0
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                    end
                    local.get 2
                    i32.const 4
                    i32.add
                    local.tee 2
                    local.get 4
                    i32.lt_u
                    br_if 0 (;@8;)
                  end
                end
                local.get 6
                i32.load8_u offset=132
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 6
                  i32.load offset=124
                  call $free_if_nonzero_208
                end
                local.get 6
                i32.const 144
                i32.add
                global.set 0
                return
              end
              call $fn_6025
              unreachable
            end
            call $fn_479
            unreachable
          end
          call $fn_1062
          unreachable
        end
        call $fn_613
        unreachable
      end
      local.get 6
      i32.const 106830
      i32.store offset=8
      local.get 6
      i32.const 407
      i32.store offset=4
      local.get 6
      i32.const 55937
      i32.store
      i32.const 125774
      local.get 6
      call $fn_231
      unreachable
    end
    call $fn_407
    unreachable)
