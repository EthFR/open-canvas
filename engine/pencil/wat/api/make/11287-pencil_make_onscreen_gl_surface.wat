  ;; Function 11287
  ;; Exports: gj = pencil_make_onscreen_gl_surface
  (func $pencil_make_onscreen_gl_surface (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 7
    global.set 0
    i32.const 36160
    i32.const 0
    call $host_rb
    f32.const 0x0p+0 (;=0;)
    f32.const 0x0p+0 (;=0;)
    f32.const 0x0p+0 (;=0;)
    f32.const 0x0p+0 (;=0;)
    call $host_qb
    i32.const 0
    call $host_pb
    i32.const 17408
    call $host_ob
    local.get 0
    i32.load offset=60
    local.tee 6
    local.get 6
    i32.load offset=12
    i32.const 1025
    i32.or
    i32.store offset=12
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;) 3 (;@4;) 4 (;@3;) 5 (;@2;)
                end
                local.get 7
                i32.const 236
                i32.add
                call $fn_414
                br 5 (;@1;)
              end
              local.get 7
              i32.const 236
              i32.add
              call $fn_909
              br 4 (;@1;)
            end
            local.get 7
            i32.const 236
            i32.add
            i32.const 893504
            i32.const 893532
            call $fn_509
            br 3 (;@1;)
          end
          local.get 7
          i32.const 236
          i32.add
          i32.const 893504
          i32.const 893568
          call $fn_509
          br 2 (;@1;)
        end
        local.get 7
        i32.const 0
        i32.store offset=236
        br 1 (;@1;)
      end
      local.get 7
      i32.const 236
      i32.add
      call $fn_414
    end
    local.get 7
    i64.const 0
    i64.store offset=224
    local.get 7
    i32.const 0
    i32.store8 offset=232
    local.get 7
    i32.const 34842
    i32.const 32856
    local.get 3
    i32.const -2
    i32.and
    i32.const 2
    i32.eq
    local.tee 3
    select
    i32.store offset=228
    local.get 7
    i32.const 16
    i32.add
    local.get 1
    local.get 2
    local.get 4
    local.get 5
    local.get 7
    i32.const 224
    i32.add
    call $via_make_onscreen_gl_surface_6091
    local.get 7
    i32.load offset=236
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 7
    local.get 1
    i32.store offset=8
    local.get 7
    i32.const 16
    i32.add
    local.set 4
    i32.const 16
    i32.const 4
    local.get 3
    select
    local.set 2
    global.get 0
    i32.const 128
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.load8_u
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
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
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            local.get 2
                                                            br_table 26 (;@2;) 25 (;@3;) 25 (;@3;) 24 (;@4;) 0 (;@28;) 2 (;@26;) 3 (;@25;) 9 (;@19;) 11 (;@17;) 10 (;@18;) 26 (;@2;) 26 (;@2;) 26 (;@2;) 12 (;@16;) 5 (;@23;) 6 (;@22;) 7 (;@21;) 8 (;@20;) 13 (;@15;) 14 (;@14;) 18 (;@10;) 19 (;@9;) 20 (;@8;) 15 (;@13;) 16 (;@12;) 17 (;@11;) 21 (;@7;) 1 (;@27;) 22 (;@6;) 4 (;@24;) 23 (;@5;)
                                                          end
                                                          i32.const 5
                                                          local.set 2
                                                          br 24 (;@3;)
                                                        end
                                                        i32.const 6
                                                        local.set 2
                                                        br 23 (;@3;)
                                                      end
                                                      i32.const 7
                                                      local.set 2
                                                      br 22 (;@3;)
                                                    end
                                                    i32.const 9
                                                    local.set 2
                                                    br 21 (;@3;)
                                                  end
                                                  i32.const 10
                                                  local.set 2
                                                  br 20 (;@3;)
                                                end
                                                i32.const 15
                                                local.set 2
                                                br 19 (;@3;)
                                              end
                                              i32.const 20
                                              local.set 2
                                              br 18 (;@3;)
                                            end
                                            i32.const 18
                                            local.set 2
                                            br 17 (;@3;)
                                          end
                                          i32.const 19
                                          local.set 2
                                          br 16 (;@3;)
                                        end
                                        i32.const 11
                                        local.set 2
                                        br 15 (;@3;)
                                      end
                                      i32.const 13
                                      local.set 2
                                      br 14 (;@3;)
                                    end
                                    i32.const 12
                                    local.set 2
                                    br 13 (;@3;)
                                  end
                                  i32.const 14
                                  local.set 2
                                  br 12 (;@3;)
                                end
                                i32.const 21
                                local.set 2
                                br 11 (;@3;)
                              end
                              i32.const 8
                              local.set 2
                              br 10 (;@3;)
                            end
                            i32.const 22
                            local.set 2
                            br 9 (;@3;)
                          end
                          i32.const 32
                          local.set 2
                          br 8 (;@3;)
                        end
                        i32.const 23
                        local.set 2
                        br 7 (;@3;)
                      end
                      i32.const 17
                      local.set 2
                      br 6 (;@3;)
                    end
                    i32.const 33
                    local.set 2
                    br 5 (;@3;)
                  end
                  i32.const 24
                  local.set 2
                  br 4 (;@3;)
                end
                i32.const 25
                local.set 2
                br 3 (;@3;)
              end
              i32.const 31
              local.set 2
              br 2 (;@3;)
            end
            unreachable
          end
          i32.const 4
          local.set 2
        end
        local.get 0
        i32.load offset=8
        i32.load offset=120
        local.set 5
        local.get 1
        i32.const 24
        i32.add
        local.tee 3
        local.get 4
        call $via_make_onscreen_gl_surface_1868
        local.get 5
        local.get 2
        local.get 3
        call $fn_2839
        local.get 3
        i32.load8_u offset=80
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.load
          i32.load
          call_indirect (type 1)
          drop
        end
        local.get 3
        i32.const 0
        i32.store8 offset=80
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 4
        call $via_make_onscreen_gl_surface_1868
        local.get 5
        local.get 2
        local.get 3
        local.get 4
        i32.load offset=12
        local.get 5
        i32.load
        i32.load offset=28
        call_indirect (type 8)
        local.get 3
        i32.load8_u offset=80
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.load
          i32.load
          call_indirect (type 1)
          drop
        end
        local.get 3
        i32.const 0
        i32.store8 offset=80
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=16
        local.tee 3
        i32.const 16
        i32.gt_u
        br_if 0 (;@2;)
        i32.const 1
        local.get 3
        i32.shl
        i32.const 65793
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=32
        local.set 5
        local.get 1
        i32.const 0
        i32.store offset=16
        global.get 0
        i32.const 16
        i32.sub
        local.tee 3
        global.set 0
        block  ;; label = @3
          local.get 5
          i32.load
          local.tee 6
          local.get 6
          i32.load
          i32.load offset=32
          call_indirect (type 1)
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store offset=20
            br 1 (;@3;)
          end
          local.get 5
          i32.load
          local.tee 5
          local.get 5
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          local.tee 5
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store offset=20
            br 1 (;@3;)
          end
          local.get 3
          i32.const 12
          i32.add
          local.set 10
          block  ;; label = @4
            local.get 5
            i32.load offset=68
            local.tee 5
            i32.load
            i32.eqz
            if  ;; label = @5
              local.get 10
              i32.const 0
              i32.store
              br 1 (;@4;)
            end
            local.get 5
            i32.load offset=4
            local.set 6
            global.get 0
            i32.const 224
            i32.sub
            local.tee 5
            global.set 0
            local.get 6
            i32.load offset=12
            local.tee 8
            if  ;; label = @5
              local.get 6
              local.get 8
              local.get 6
              i32.load
              i32.load offset=152
              call_indirect (type 2)
              local.get 6
              i32.const 0
              i32.store offset=12
            end
            local.get 6
            i32.load offset=8
            local.set 9
            local.get 5
            i32.const 120
            i32.add
            local.tee 8
            local.get 4
            call $via_make_onscreen_gl_surface_1868
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 9
                  local.get 8
                  local.get 4
                  i32.load offset=12
                  local.get 9
                  i32.load
                  i32.load offset=32
                  call_indirect (type 5)
                  i32.eqz
                  if  ;; label = @8
                    local.get 8
                    i32.load8_u offset=80
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 8
                      local.get 8
                      i32.load
                      i32.load
                      call_indirect (type 1)
                      drop
                    end
                    local.get 8
                    i32.const 0
                    i32.store8 offset=80
                    br 1 (;@7;)
                  end
                  local.get 4
                  i32.load offset=12
                  local.set 11
                  local.get 5
                  i32.const 16
                  i32.add
                  local.tee 8
                  local.get 4
                  call $via_make_onscreen_gl_surface_1868
                  local.get 5
                  local.get 4
                  i32.load offset=4
                  i32.store offset=8
                  local.get 5
                  local.get 4
                  i32.load offset=8
                  i32.store offset=12
                  local.get 5
                  local.get 5
                  i64.load offset=8 align=4
                  i64.store
                  local.get 9
                  local.get 11
                  local.get 8
                  local.get 5
                  call $fn_2227
                  local.get 8
                  i32.load8_u offset=80
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 8
                    local.get 8
                    i32.load
                    i32.load
                    call_indirect (type 1)
                    drop
                  end
                  local.get 8
                  i32.const 0
                  i32.store8 offset=80
                  local.get 5
                  i32.const 120
                  i32.add
                  local.tee 8
                  i32.load8_u offset=80
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 8
                    local.get 8
                    i32.load
                    i32.load
                    call_indirect (type 1)
                    drop
                  end
                  local.get 8
                  i32.const 0
                  i32.store8 offset=80
                  br_if 1 (;@6;)
                end
                local.get 10
                i32.const 0
                i32.store
                br 1 (;@5;)
              end
              local.get 10
              local.get 6
              local.get 4
              local.get 6
              i32.load
              i32.load offset=180
              call_indirect (type 4)
              local.get 4
              i32.load8_u offset=1
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 10
              i32.load
              local.tee 4
              local.get 4
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
              local.tee 4
              local.get 4
              i32.load offset=148
              i32.const 8
              i32.or
              i32.store offset=148
            end
            local.get 5
            i32.const 224
            i32.add
            global.set 0
          end
          local.get 3
          i32.load offset=12
          local.tee 5
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store offset=20
            br 1 (;@3;)
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=16
              local.tee 4
              i32.eqz
              if  ;; label = @6
                i32.const 224
                call $allocate_or_abort_207
                local.set 4
                local.get 3
                i32.const 0
                i32.store offset=12
                br 1 (;@5;)
              end
              local.get 5
              i32.load
              i32.const 12
              i32.sub
              i32.load
              local.set 8
              i32.const 0
              local.set 6
              local.get 1
              i32.const 0
              i32.store offset=16
              local.get 3
              local.get 4
              i32.store offset=8
              local.get 5
              local.get 8
              i32.add
              local.get 3
              i32.const 8
              i32.add
              call $fn_2838
              block  ;; label = @6
                local.get 3
                i32.load offset=8
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 4
                  i32.load offset=20
                  local.tee 5
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=24
                    local.get 4
                    i32.load8_u offset=28
                    local.get 4
                    i32.const 32
                    i32.add
                    local.get 5
                    call_indirect (type 4)
                    br 1 (;@7;)
                  end
                  local.get 4
                  i32.load offset=12
                  local.tee 5
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=24
                    local.get 4
                    i32.const 32
                    i32.add
                    local.get 5
                    call_indirect (type 2)
                    br 1 (;@7;)
                  end
                  local.get 4
                  i32.load offset=16
                  local.tee 5
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=24
                    local.get 4
                    i32.load8_u offset=28
                    local.get 5
                    call_indirect (type 2)
                    br 1 (;@7;)
                  end
                  local.get 4
                  i32.load offset=8
                  local.tee 5
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load offset=24
                  local.get 5
                  call_indirect (type 0)
                end
                local.get 4
                call $free
              end
              local.get 3
              i32.load offset=12
              local.set 5
              i32.const 224
              call $allocate_or_abort_207
              local.set 4
              local.get 3
              i32.const 0
              i32.store offset=12
              local.get 5
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 5
            local.get 5
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            local.set 6
          end
          local.get 3
          local.get 6
          i32.store offset=4
          global.get 0
          i32.const 16
          i32.sub
          local.tee 5
          global.set 0
          local.get 3
          i32.load offset=4
          local.set 6
          local.get 3
          i32.const 0
          i32.store offset=4
          local.get 5
          local.get 6
          i32.store offset=12
          local.get 4
          i32.const 32
          i32.add
          local.get 5
          i32.const 12
          i32.add
          i32.const 0
          call $fn_3712
          block  ;; label = @4
            local.get 5
            i32.load offset=12
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 6
            call $fn_241
          end
          local.get 4
          i32.const 1841012
          i32.store
          i32.const 1841092
          i32.store
          local.get 4
          i32.load offset=40
          local.tee 6
          local.get 6
          i32.load
          i32.load offset=56
          call_indirect (type 1)
          i32.load offset=12
          local.set 6
          local.get 4
          i32.const 0
          i32.store8 offset=6
          local.get 4
          i32.const 0
          i32.store8 offset=5
          local.get 4
          local.get 6
          i32.store8 offset=4
          local.get 4
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=8 align=4
          local.get 4
          i32.const 0
          i32.store offset=24
          local.get 5
          i32.const 16
          i32.add
          global.set 0
          local.get 1
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.get 4
          i32.add
          i32.store offset=20
          block  ;; label = @4
            local.get 3
            i32.load offset=4
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 4
            call $fn_241
          end
          local.get 3
          i32.load offset=12
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 4
          i32.const 4
          i32.add
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          call $fn_241
        end
        local.get 3
        i32.const 16
        i32.add
        global.set 0
        block  ;; label = @3
          local.get 1
          i32.load offset=16
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 3
            i32.load offset=20
            local.tee 4
            if  ;; label = @5
              local.get 3
              i32.load offset=24
              local.get 3
              i32.load8_u offset=28
              local.get 3
              i32.const 32
              i32.add
              local.get 4
              call_indirect (type 4)
              br 1 (;@4;)
            end
            local.get 3
            i32.load offset=12
            local.tee 4
            if  ;; label = @5
              local.get 3
              i32.load offset=24
              local.get 3
              i32.const 32
              i32.add
              local.get 4
              call_indirect (type 2)
              br 1 (;@4;)
            end
            local.get 3
            i32.load offset=16
            local.tee 4
            if  ;; label = @5
              local.get 3
              i32.load offset=24
              local.get 3
              i32.load8_u offset=28
              local.get 4
              call_indirect (type 2)
              br 1 (;@4;)
            end
            local.get 3
            i32.load offset=8
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=24
            local.get 4
            call_indirect (type 0)
          end
          local.get 3
          call $free
        end
        local.get 1
        i32.load offset=20
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 7
          i32.const 0
          i32.store offset=12
          br 2 (;@1;)
        end
        local.get 1
        i32.const 0
        i32.store offset=20
        local.get 1
        local.get 3
        i32.store offset=4
        local.get 1
        local.get 0
        i32.store offset=8
        local.get 7
        i32.load offset=8
        local.set 0
        local.get 7
        i32.const 0
        i32.store offset=8
        local.get 1
        local.get 0
        i32.store
        local.get 1
        i32.const 24
        i32.add
        local.tee 4
        local.tee 0
        i64.const 1056964608
        i64.store offset=8 align=4
        local.get 0
        i64.const 0
        i64.store align=4
        global.get 0
        i32.const 16
        i32.sub
        local.tee 0
        global.set 0
        local.get 1
        i32.load offset=8
        local.get 1
        i32.load offset=4
        local.set 3
        local.get 1
        i32.const 0
        i32.store offset=4
        local.get 0
        local.get 3
        i32.store offset=12
        local.get 1
        i32.load
        local.set 3
        local.get 1
        i32.const 0
        i32.store
        local.get 0
        local.get 3
        i32.store offset=8
        local.get 1
        i32.const 12
        i32.add
        local.set 6
        global.get 0
        i32.const 16
        i32.sub
        local.tee 3
        global.set 0
        local.get 0
        i32.load offset=12
        local.set 8
        local.get 0
        i32.const 0
        i32.store offset=12
        local.get 3
        local.get 8
        i32.store offset=12
        local.get 0
        i32.load offset=8
        local.set 8
        local.get 0
        i32.const 0
        i32.store offset=8
        local.get 3
        local.get 8
        i32.store offset=8
        local.get 2
        local.get 3
        i32.const 12
        i32.add
        local.get 3
        i32.const 8
        i32.add
        i32.const 1
        local.get 4
        call $fn_3778
        local.set 4
        block  ;; label = @3
          local.get 3
          i32.load offset=8
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          call $free
        end
        block  ;; label = @3
          local.get 3
          i32.load offset=12
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 6
        local.get 4
        i32.const 2
        i32.const 1
        call $fn_3744
        local.get 3
        i32.const 16
        i32.add
        global.set 0
        block  ;; label = @3
          local.get 0
          i32.load offset=8
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          call $free
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=12
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 0
        i32.const 16
        i32.add
        global.set 0
        block  ;; label = @3
          local.get 1
          i32.load
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          call $free
        end
        block  ;; label = @3
          local.get 1
          i32.load offset=4
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 1
          i32.load offset=12
          local.tee 0
          i32.eqz
          if  ;; label = @4
            local.get 7
            i32.const 0
            i32.store offset=12
            br 1 (;@3;)
          end
          i32.const 56
          call $allocate_or_abort_207
          local.get 1
          i32.const 0
          i32.store offset=12
          local.get 0
          i32.load offset=24
          local.set 3
          local.get 0
          i32.load offset=20
          local.get 1
          i32.const 0
          i32.store offset=24
          local.get 3
          local.get 0
          i32.const 28
          i32.add
          local.get 1
          i32.const 24
          i32.add
          call $fn_3331
          local.set 2
          block  ;; label = @4
            local.get 1
            i32.load offset=24
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            local.get 3
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 2
          local.get 0
          i32.store offset=52
          local.get 2
          i32.const 1845688
          i32.store
          local.get 7
          local.get 2
          i32.store offset=12
          local.get 1
          i32.load offset=12
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 1
        i32.load offset=20
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        br 1 (;@1;)
      end
      local.get 7
      i32.const 0
      i32.store offset=12
    end
    local.get 1
    i32.const 128
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 7
      i32.load offset=8
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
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
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store
      local.get 0
      call $free
    end
    local.get 7
    i32.load offset=12
    local.get 7
    i32.const 16
    i32.add
    local.tee 0
    i32.load8_u offset=200
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 24
      i32.add
      local.get 0
      i32.load offset=24
      i32.load
      call_indirect (type 1)
      drop
    end
    local.get 0
    i32.const 0
    i32.store8 offset=200
    block  ;; label = @1
      local.get 7
      i32.load offset=236
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      local.tee 2
      i32.const 1
      i32.sub
      i32.store
      local.get 2
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store
      local.get 0
      call $free
    end
    local.get 7
    i32.const 240
    i32.add
    global.set 0)
