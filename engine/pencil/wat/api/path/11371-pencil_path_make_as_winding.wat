  ;; Function 11371
  ;; Exports: Mh = pencil_path_make_as_winding
  (func $pencil_path_make_as_winding (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 f32 f32 f32 f32 f32 f32 v128 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 16
    global.set 0
    local.get 16
    i32.const 4
    i32.add
    local.set 8
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      local.tee 3
      call $fn_730
      i32.eqz
      if  ;; label = @2
        local.get 8
        i32.const 0
        i32.store8 offset=8
        local.get 8
        i32.const 0
        i32.store8
        br 1 (;@1;)
      end
      local.get 3
      i32.load8_u offset=4
      local.tee 0
      i32.const 253
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.load
        local.tee 0
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 8
        local.get 0
        i32.store
        local.get 8
        local.get 3
        i32.load16_u offset=4
        i32.store16 offset=4
        local.get 8
        i32.const 1
        i32.store8 offset=8
        br 1 (;@1;)
      end
      local.get 0
      i32.const 2
      i32.and
      local.set 12
      block  ;; label = @2
        local.get 3
        i32.load
        i32.load offset=56
        if  ;; label = @3
          local.get 3
          call $fn_1134
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 3
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 2
        i32.const 8
        i32.add
        local.tee 0
        local.get 1
        i32.store
        local.get 0
        local.get 3
        i32.load16_u offset=4
        i32.store16 offset=4
        local.get 0
        local.get 12
        i32.store8 offset=4
        local.get 0
        i32.load
        local.set 1
        local.get 0
        i32.const 0
        i32.store
        local.get 8
        local.get 1
        i32.store
        local.get 8
        local.get 0
        i32.load16_u offset=4
        i32.store16 offset=4
        local.get 8
        i32.const 1
        i32.store8 offset=8
        local.get 0
        call $fn_217
        drop
        br 1 (;@1;)
      end
      local.get 2
      i32.const 0
      i32.store offset=76
      local.get 2
      i64.const 0
      i64.store offset=68 align=4
      local.get 2
      local.get 3
      i32.store offset=64
      local.get 2
      i32.const 68
      i32.add
      local.set 7
      global.get 0
      i32.const 80
      i32.sub
      local.tee 0
      global.set 0
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=48
      local.get 0
      i32.const 0
      i32.store offset=44
      local.get 0
      i32.const 0
      i32.store offset=40
      local.get 0
      local.get 2
      i32.const -64
      i32.sub
      i32.load
      local.tee 1
      i32.load
      i64.load offset=52 align=4
      i64.store offset=16 align=4
      local.get 0
      local.get 1
      i32.load
      i64.load offset=36 align=4
      i64.store offset=72 align=4
      local.get 0
      i32.load offset=72
      local.set 10
      local.get 0
      i32.const -64
      i32.sub
      local.get 1
      i32.load
      i64.load offset=44 align=4
      i64.store align=4
      local.get 0
      i32.load offset=20
      local.set 6
      local.get 0
      i32.load offset=16
      local.set 4
      block  ;; label = @2
        local.get 1
        call $fn_730
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 6
        i32.add
        local.set 9
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.load8_u
                local.tee 1
                i32.const 1
                i32.sub
                i32.const 5
                i32.ge_u
                if  ;; label = @7
                  local.get 1
                  br_if 2 (;@5;)
                  block  ;; label = @8
                    local.get 0
                    f32.load offset=48
                    local.get 0
                    f32.load offset=56
                    f32.lt
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    f32.load offset=52
                    local.get 0
                    f32.load offset=60
                    f32.lt
                    i32.eqz
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      local.get 7
                      i32.load offset=4
                      local.tee 1
                      local.get 7
                      i32.load offset=8
                      i32.lt_u
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=44
                        local.set 6
                        local.get 1
                        i32.const 0
                        i32.store offset=8
                        local.get 1
                        i64.const 0
                        i64.store align=4
                        local.get 0
                        v128.load offset=48
                        local.set 26
                        local.get 1
                        i32.const 0
                        i32.store16 offset=48
                        local.get 1
                        i32.const 0
                        i32.store offset=44
                        local.get 1
                        local.get 5
                        i32.store offset=40
                        local.get 1
                        local.get 6
                        i32.store offset=36
                        local.get 1
                        i64.const 9187343237679939583
                        i64.store offset=28 align=4
                        local.get 1
                        local.get 26
                        v128.store offset=12 align=4
                        local.get 1
                        i32.const 52
                        i32.add
                        local.set 6
                        br 1 (;@9;)
                      end
                      local.get 7
                      local.get 0
                      i32.const 48
                      i32.add
                      local.get 0
                      i32.const 44
                      i32.add
                      local.get 0
                      i32.const 40
                      i32.add
                      call $via_path_make_as_winding_4219
                      local.set 6
                      local.get 0
                      i32.load offset=40
                      local.set 5
                    end
                    local.get 7
                    local.get 6
                    i32.store offset=4
                    local.get 0
                    local.get 5
                    i32.store offset=44
                  end
                  local.get 0
                  i32.const 1
                  i32.store offset=20
                  local.get 0
                  local.get 10
                  i32.store offset=16
                  local.get 0
                  local.get 0
                  i64.load offset=16 align=4
                  i64.store
                  local.get 0
                  i32.const 48
                  i32.add
                  local.get 0
                  call $fn_1954
                  drop
                  br 1 (;@6;)
                end
                local.get 1
                i32.const 4
                i32.gt_u
                br_if 0 (;@6;)
                local.get 0
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=16
                local.get 0
                local.get 1
                i32.const 846972
                i32.add
                i32.load8_u
                i32.store offset=76
                local.get 0
                local.get 10
                local.get 1
                i32.const 2
                i32.shl
                i32.const 846948
                i32.add
                i32.load
                i32.const 3
                i32.shl
                i32.add
                i32.const 8
                i32.sub
                i32.store offset=72
                local.get 0
                local.get 0
                i64.load offset=72 align=4
                i64.store offset=8
                local.get 0
                i32.const 16
                i32.add
                local.get 0
                i32.const 8
                i32.add
                call $fn_1954
                drop
                local.get 0
                local.get 0
                v128.load offset=16
                local.tee 26
                local.get 0
                v128.load offset=48
                local.tee 27
                local.get 26
                local.get 27
                i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                local.get 27
                local.get 26
                i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                f32x4.lt
                v128.bitselect
                v128.store offset=48
              end
              local.get 0
              local.get 0
              i32.load offset=40
              local.tee 1
              i32.const 1
              i32.add
              local.tee 5
              i32.store offset=40
              i32.const 1
              local.set 6
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 4
                        i32.load8_u
                        br_table 2 (;@8;) 2 (;@8;) 3 (;@7;) 3 (;@7;) 1 (;@9;) 0 (;@10;) 5 (;@5;)
                      end
                      i32.const 0
                      local.set 6
                      br 1 (;@8;)
                    end
                    i32.const 3
                    local.set 6
                  end
                  local.get 10
                  local.get 6
                  i32.const 3
                  i32.shl
                  i32.add
                  br 1 (;@6;)
                end
                local.get 10
                i32.const 16
                i32.add
              end
              local.set 10
              local.get 9
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              i32.ne
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          unreachable
        end
        local.get 0
        f32.load offset=48
        local.get 0
        f32.load offset=56
        f32.lt
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        f32.load offset=52
        local.get 0
        f32.load offset=60
        f32.lt
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.const 2
        i32.add
        local.tee 4
        i32.store offset=40
        local.get 7
        block (result i32)  ;; label = @3
          local.get 7
          i32.load offset=4
          local.tee 1
          local.get 7
          i32.load offset=8
          i32.lt_u
          if  ;; label = @4
            local.get 0
            i32.load offset=44
            local.set 5
            local.get 1
            i32.const 0
            i32.store offset=8
            local.get 1
            i64.const 0
            i64.store align=4
            local.get 0
            v128.load offset=48
            local.set 26
            local.get 1
            i32.const 0
            i32.store16 offset=48
            local.get 1
            i32.const 0
            i32.store offset=44
            local.get 1
            local.get 4
            i32.store offset=40
            local.get 1
            local.get 5
            i32.store offset=36
            local.get 1
            i64.const 9187343237679939583
            i64.store offset=28 align=4
            local.get 1
            local.get 26
            v128.store offset=12 align=4
            local.get 1
            i32.const 52
            i32.add
            br 1 (;@3;)
          end
          local.get 7
          local.get 0
          i32.const 48
          i32.add
          local.get 0
          i32.const 44
          i32.add
          local.get 0
          i32.const 40
          i32.add
          call $via_path_make_as_winding_4219
        end
        i32.store offset=4
      end
      local.get 0
      i32.const 80
      i32.add
      global.set 0
      block  ;; label = @2
        local.get 2
        i32.load offset=72
        local.tee 14
        local.get 2
        i32.load offset=68
        local.tee 1
        i32.sub
        i32.const 52
        i32.div_s
        i32.const 1
        i32.le_u
        if  ;; label = @3
          local.get 3
          i32.load
          local.tee 1
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 2
          i32.const 8
          i32.add
          local.tee 0
          local.get 1
          i32.store
          local.get 0
          local.get 3
          i32.load16_u offset=4
          i32.store16 offset=4
          local.get 0
          local.get 12
          i32.store8 offset=4
          local.get 0
          i32.load
          local.set 1
          local.get 0
          i32.const 0
          i32.store
          local.get 8
          local.get 1
          i32.store
          local.get 8
          local.get 0
          i32.load16_u offset=4
          i32.store16 offset=4
          local.get 8
          i32.const 1
          i32.store8 offset=8
          local.get 0
          call $fn_217
          drop
          br 1 (;@2;)
        end
        local.get 2
        i32.const 0
        i32.store offset=32
        local.get 2
        i64.const 0
        i64.store offset=24
        local.get 2
        i64.const 0
        i64.store offset=50 align=2
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=8 align=8
        local.get 2
        i64.const 0
        i64.store offset=44 align=4
        local.get 2
        i64.const 9187343237679939583
        i64.store offset=36 align=4
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              local.get 14
              i32.eq
              br_if 0 (;@5;)
              loop  ;; label = @6
                local.get 1
                local.set 7
                block  ;; label = @7
                  local.get 2
                  i32.const 8
                  i32.add
                  local.tee 0
                  i32.load
                  local.tee 5
                  local.get 0
                  i32.load offset=4
                  local.tee 6
                  i32.ne
                  if  ;; label = @8
                    local.get 0
                    i32.const 4
                    i32.add
                    local.set 10
                    local.get 1
                    f32.load offset=12
                    local.tee 20
                    local.get 1
                    f32.load offset=20
                    local.tee 21
                    f32.lt
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 1
                    f32.load offset=16
                    local.tee 23
                    local.get 1
                    f32.load offset=24
                    local.tee 24
                    f32.lt
                    i32.eqz
                    br_if 1 (;@7;)
                    loop  ;; label = @9
                      local.get 0
                      local.set 1
                      local.get 5
                      local.set 4
                      block  ;; label = @10
                        loop  ;; label = @11
                          block  ;; label = @12
                            local.get 4
                            i32.load
                            local.tee 0
                            f32.load offset=20
                            local.tee 22
                            local.get 21
                            f32.ge
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            f32.load offset=12
                            local.tee 25
                            local.get 20
                            f32.le
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 22
                            local.get 25
                            f32.gt
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            f32.load offset=16
                            local.tee 22
                            local.get 0
                            f32.load offset=24
                            local.tee 25
                            f32.lt
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 22
                            local.get 23
                            f32.le
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 24
                            local.get 25
                            f32.le
                            br_if 2 (;@10;)
                          end
                          local.get 4
                          i32.const 4
                          i32.add
                          local.tee 4
                          local.get 6
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 1
                        i32.const 4
                        i32.add
                        local.set 10
                        local.get 1
                        local.set 0
                        br 3 (;@7;)
                      end
                      local.get 0
                      i32.load
                      local.tee 5
                      local.get 0
                      i32.load offset=4
                      local.tee 6
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 0
                  i32.const 4
                  i32.add
                  local.set 10
                end
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 5
                      local.get 6
                      i32.ne
                      if  ;; label = @10
                        loop  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 5
                                i32.load
                                local.tee 4
                                f32.load offset=12
                                local.tee 20
                                local.get 4
                                f32.load offset=20
                                local.tee 21
                                f32.lt
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 4
                                f32.load offset=16
                                local.tee 23
                                local.get 4
                                f32.load offset=24
                                local.tee 24
                                f32.lt
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 21
                                local.get 7
                                f32.load offset=20
                                local.tee 22
                                f32.le
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 20
                                local.get 7
                                f32.load offset=12
                                local.tee 21
                                f32.ge
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 21
                                local.get 22
                                f32.lt
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 7
                                f32.load offset=16
                                local.tee 20
                                local.get 7
                                f32.load offset=24
                                local.tee 21
                                f32.lt
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 20
                                local.get 23
                                f32.le
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 21
                                local.get 24
                                f32.ge
                                br_if 1 (;@13;)
                              end
                              local.get 5
                              i32.const 4
                              i32.add
                              local.set 5
                              br 1 (;@12;)
                            end
                            block  ;; label = @13
                              local.get 7
                              i32.load offset=4
                              local.tee 1
                              local.get 7
                              i32.load offset=8
                              local.tee 11
                              i32.lt_u
                              if  ;; label = @14
                                local.get 1
                                local.get 4
                                i32.store
                                local.get 1
                                i32.const 4
                                i32.add
                                local.set 4
                                br 1 (;@13;)
                              end
                              local.get 1
                              local.get 7
                              i32.load
                              local.tee 1
                              i32.sub
                              local.tee 9
                              i32.const 2
                              i32.shr_s
                              local.tee 15
                              i32.const 1
                              i32.add
                              local.tee 6
                              i32.const 1073741824
                              i32.ge_u
                              br_if 4 (;@9;)
                              block  ;; label = @14
                                i32.const 1073741823
                                local.get 11
                                local.get 1
                                i32.sub
                                local.tee 11
                                i32.const 1
                                i32.shr_s
                                local.tee 13
                                local.get 6
                                local.get 6
                                local.get 13
                                i32.lt_u
                                select
                                local.get 11
                                i32.const 2147483644
                                i32.ge_u
                                select
                                local.tee 11
                                i32.eqz
                                if  ;; label = @15
                                  i32.const 0
                                  local.set 6
                                  br 1 (;@14;)
                                end
                                local.get 11
                                i32.const 1073741824
                                i32.ge_u
                                br_if 6 (;@8;)
                                local.get 11
                                i32.const 2
                                i32.shl
                                call $allocate_or_abort_207
                                local.set 6
                                local.get 5
                                i32.load
                                local.set 4
                              end
                              local.get 6
                              local.get 9
                              i32.add
                              local.tee 13
                              local.get 4
                              i32.store
                              local.get 13
                              local.get 15
                              i32.const 2
                              i32.shl
                              i32.sub
                              local.set 15
                              local.get 9
                              if  ;; label = @14
                                local.get 15
                                local.get 1
                                local.get 9
                                memory.copy
                              end
                              local.get 7
                              local.get 6
                              local.get 11
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.store offset=8
                              local.get 7
                              local.get 13
                              i32.const 4
                              i32.add
                              local.tee 4
                              i32.store offset=4
                              local.get 7
                              local.get 15
                              i32.store
                              local.get 1
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 1
                              call $free
                            end
                            local.get 7
                            local.get 4
                            i32.store offset=4
                            local.get 10
                            i32.load
                            local.tee 6
                            local.get 5
                            i32.const 4
                            i32.add
                            local.tee 4
                            i32.sub
                            local.set 1
                            block  ;; label = @13
                              local.get 4
                              local.get 6
                              i32.eq
                              br_if 0 (;@13;)
                              local.get 1
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 5
                              local.get 4
                              local.get 1
                              memory.copy
                            end
                            local.get 10
                            local.get 1
                            local.get 5
                            i32.add
                            local.tee 6
                            i32.store
                          end
                          local.get 5
                          local.get 6
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 0
                      i32.load offset=8
                      local.tee 9
                      local.get 6
                      i32.gt_u
                      if  ;; label = @10
                        local.get 6
                        local.get 7
                        i32.store
                        local.get 10
                        local.get 6
                        i32.const 4
                        i32.add
                        i32.store
                        br 3 (;@7;)
                      end
                      local.get 6
                      local.get 0
                      i32.load
                      local.tee 1
                      i32.sub
                      local.tee 4
                      i32.const 2
                      i32.shr_s
                      local.tee 11
                      i32.const 1
                      i32.add
                      local.tee 5
                      i32.const 1073741824
                      i32.ge_u
                      br_if 0 (;@9;)
                      local.get 4
                      i32.const 1073741823
                      local.get 9
                      local.get 1
                      i32.sub
                      local.tee 6
                      i32.const 1
                      i32.shr_s
                      local.tee 9
                      local.get 5
                      local.get 5
                      local.get 9
                      i32.lt_u
                      select
                      local.get 6
                      i32.const 2147483644
                      i32.ge_u
                      select
                      local.tee 5
                      if (result i32)  ;; label = @10
                        local.get 5
                        i32.const 1073741824
                        i32.ge_u
                        br_if 2 (;@8;)
                        local.get 5
                        i32.const 2
                        i32.shl
                        call $allocate_or_abort_207
                      else
                        i32.const 0
                      end
                      local.tee 13
                      i32.add
                      local.tee 6
                      local.get 7
                      i32.store
                      local.get 6
                      local.get 11
                      i32.const 2
                      i32.shl
                      i32.sub
                      local.set 9
                      local.get 4
                      if  ;; label = @10
                        local.get 9
                        local.get 1
                        local.get 4
                        memory.copy
                      end
                      local.get 0
                      local.get 9
                      i32.store
                      local.get 10
                      local.get 6
                      i32.const 4
                      i32.add
                      local.tee 4
                      i32.store
                      local.get 0
                      local.get 13
                      local.get 5
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.store offset=8
                      local.get 1
                      if  ;; label = @10
                        local.get 1
                        call $free
                      end
                      local.get 10
                      local.get 4
                      i32.store
                      br 2 (;@7;)
                    end
                    call $fn_225
                    unreachable
                  end
                  call $fn_237
                  unreachable
                end
                local.get 7
                i32.const 52
                i32.add
                local.tee 1
                local.get 14
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 2
              i32.load offset=8
              local.tee 0
              local.get 2
              i32.load offset=12
              local.tee 4
              i32.eq
              br_if 0 (;@5;)
              local.get 0
              local.set 1
              loop  ;; label = @6
                local.get 1
                i32.load
                local.tee 5
                i32.load
                local.get 5
                i32.load offset=4
                i32.eq
                if  ;; label = @7
                  local.get 4
                  local.get 1
                  i32.const 4
                  i32.add
                  local.tee 1
                  i32.ne
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
              end
              br 1 (;@4;)
            end
            local.get 3
            i32.load
            local.tee 0
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.atomic.rmw.add
              drop
            end
            local.get 2
            local.get 0
            i32.store
            local.get 2
            local.get 3
            i32.load16_u offset=4
            i32.store16 offset=4
            local.get 2
            local.get 12
            i32.store8 offset=4
            local.get 2
            i32.load
            local.set 0
            local.get 2
            i32.const 0
            i32.store
            local.get 8
            local.get 0
            i32.store
            local.get 8
            local.get 2
            i32.load16_u offset=4
            i32.store16 offset=4
            local.get 8
            i32.const 1
            i32.store8 offset=8
            local.get 2
            call $fn_217
            drop
            br 1 (;@3;)
          end
          block  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.const -64
                i32.sub
                local.tee 5
                local.get 0
                i32.load
                local.tee 1
                i32.const 0
                call $via_path_make_as_winding_2935
                drop
                local.get 1
                local.get 5
                local.get 1
                call $via_path_make_as_winding_4222
                i32.store offset=44
                local.get 5
                i32.const 0
                local.get 1
                call $via_path_make_as_winding_4221
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                local.get 0
                i32.const 4
                i32.add
                local.tee 0
                i32.ne
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
            end
            local.get 8
            i32.const 0
            i32.store8 offset=8
            local.get 8
            i32.const 0
            i32.store8
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 2
            i32.load offset=8
            local.tee 1
            local.get 2
            i32.load offset=12
            local.tee 4
            i32.ne
            if  ;; label = @5
              i32.const 0
              local.set 0
              loop  ;; label = @6
                local.get 2
                i32.const -64
                i32.sub
                i32.const 0
                local.get 1
                i32.load
                call $via_path_make_as_winding_4220
                local.get 0
                i32.or
                local.set 0
                local.get 1
                i32.const 4
                i32.add
                local.tee 1
                local.get 4
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 0
              i32.const 1
              i32.and
              br_if 1 (;@4;)
            end
            local.get 3
            i32.load
            local.tee 0
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.atomic.rmw.add
              drop
            end
            local.get 2
            local.get 0
            i32.store
            local.get 2
            local.get 3
            i32.load16_u offset=4
            i32.store16 offset=4
            local.get 2
            local.get 12
            i32.store8 offset=4
            local.get 2
            i32.load
            local.set 0
            local.get 2
            i32.const 0
            i32.store
            local.get 8
            local.get 0
            i32.store
            local.get 8
            local.get 2
            i32.load16_u offset=4
            i32.store16 offset=4
            local.get 8
            i32.const 1
            i32.store8 offset=8
            local.get 2
            call $fn_217
            drop
            br 1 (;@3;)
          end
          global.get 0
          i32.const 976
          i32.sub
          local.tee 3
          global.set 0
          local.get 3
          i32.const 560
          i32.add
          local.tee 4
          local.get 2
          i32.const -64
          i32.sub
          i32.load
          local.tee 0
          i32.load
          i64.load offset=52 align=4
          i64.store align=4
          local.get 3
          local.get 0
          i32.load
          i64.load offset=36 align=4
          i64.store offset=152 align=4
          local.get 3
          i32.load offset=152
          local.set 5
          local.get 3
          local.get 0
          i32.load
          i64.load offset=44 align=4
          i64.store offset=968 align=4
          local.get 3
          i32.load offset=968
          local.set 6
          local.get 3
          i32.load offset=564
          local.set 7
          local.get 3
          i32.load offset=560
          local.set 1
          local.get 0
          call $fn_730
          local.set 0
          local.get 4
          call $fn_399
          local.tee 11
          local.get 12
          i32.store8 offset=388
          local.get 2
          i32.load offset=68
          local.tee 9
          local.get 2
          i32.load offset=72
          local.tee 13
          i32.ne
          if  ;; label = @4
            local.get 1
            local.get 1
            local.get 7
            i32.add
            local.tee 4
            local.get 0
            select
            local.set 1
            i32.const 0
            local.set 0
            loop  ;; label = @5
              local.get 3
              i32.const 152
              i32.add
              call $fn_399
              local.set 14
              local.get 9
              i32.load8_u offset=49
              local.set 7
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  local.get 4
                  i32.ne
                  if  ;; label = @8
                    local.get 14
                    local.get 11
                    local.get 7
                    select
                    local.set 12
                    local.get 0
                    local.get 4
                    i32.add
                    local.get 1
                    i32.sub
                    local.set 7
                    block  ;; label = @9
                      loop  ;; label = @10
                        local.get 0
                        local.get 9
                        i32.load offset=40
                        i32.ge_s
                        br_if 1 (;@9;)
                        block (result i32)  ;; label = @11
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
                                                local.get 1
                                                i32.load8_u
                                                br_table 0 (;@22;) 1 (;@21;) 2 (;@20;) 3 (;@19;) 4 (;@18;) 5 (;@17;) 7 (;@15;)
                                              end
                                              local.get 3
                                              local.get 5
                                              i64.load align=4
                                              local.tee 17
                                              i64.store offset=8
                                              local.get 3
                                              local.get 17
                                              i64.store offset=144
                                              local.get 12
                                              local.get 3
                                              i32.const 8
                                              i32.add
                                              call $fn_463
                                              br 5 (;@16;)
                                            end
                                            local.get 3
                                            local.get 5
                                            i64.load align=4
                                            local.tee 17
                                            i64.store offset=16
                                            local.get 3
                                            local.get 17
                                            i64.store offset=136
                                            local.get 12
                                            local.get 3
                                            i32.const 16
                                            i32.add
                                            call $fn_325
                                            drop
                                            br 4 (;@16;)
                                          end
                                          local.get 3
                                          local.get 5
                                          i64.load align=4
                                          local.tee 17
                                          i64.store offset=128
                                          local.get 3
                                          local.get 5
                                          i64.load offset=8 align=4
                                          local.tee 18
                                          i64.store offset=120
                                          local.get 3
                                          local.get 17
                                          i64.store offset=32
                                          local.get 3
                                          local.get 18
                                          i64.store offset=24
                                          local.get 12
                                          local.get 3
                                          i32.const 32
                                          i32.add
                                          local.get 3
                                          i32.const 24
                                          i32.add
                                          call $fn_694
                                          br 3 (;@16;)
                                        end
                                        local.get 3
                                        local.get 5
                                        i64.load align=4
                                        local.tee 17
                                        i64.store offset=112
                                        local.get 3
                                        local.get 5
                                        i64.load offset=8 align=4
                                        local.tee 18
                                        i64.store offset=104
                                        local.get 6
                                        f32.load
                                        local.set 20
                                        local.get 3
                                        local.get 17
                                        i64.store offset=48
                                        local.get 3
                                        local.get 18
                                        i64.store offset=40
                                        local.get 12
                                        local.get 3
                                        i32.const 48
                                        i32.add
                                        local.get 3
                                        i32.const 40
                                        i32.add
                                        local.get 20
                                        call $fn_607
                                        br 2 (;@16;)
                                      end
                                      local.get 3
                                      local.get 5
                                      i64.load align=4
                                      local.tee 17
                                      i64.store offset=96
                                      local.get 3
                                      local.get 5
                                      i64.load offset=8 align=4
                                      local.tee 18
                                      i64.store offset=88
                                      local.get 3
                                      local.get 5
                                      i64.load offset=16 align=4
                                      local.tee 19
                                      i64.store offset=80
                                      local.get 3
                                      local.get 17
                                      i64.store offset=72
                                      local.get 3
                                      local.get 18
                                      i64.store offset=64
                                      local.get 3
                                      local.get 19
                                      i64.store offset=56
                                      local.get 12
                                      local.get 3
                                      i32.const 72
                                      i32.add
                                      local.get 3
                                      i32.const -64
                                      i32.sub
                                      local.get 3
                                      i32.const 56
                                      i32.add
                                      call $fn_870
                                      br 1 (;@16;)
                                    end
                                    local.get 12
                                    call $fn_725
                                  end
                                  i32.const 1
                                  local.set 10
                                  block  ;; label = @16
                                    local.get 1
                                    i32.load8_u
                                    local.tee 15
                                    br_table 3 (;@13;) 3 (;@13;) 4 (;@12;) 4 (;@12;) 2 (;@14;) 0 (;@16;) 1 (;@15;)
                                  end
                                  i32.const 0
                                  local.set 10
                                  br 2 (;@13;)
                                end
                                unreachable
                              end
                              i32.const 3
                              local.set 10
                            end
                            local.get 5
                            local.get 10
                            i32.const 3
                            i32.shl
                            i32.add
                            br 1 (;@11;)
                          end
                          local.get 6
                          i32.const 4
                          i32.const 0
                          local.get 15
                          i32.const 3
                          i32.eq
                          select
                          i32.add
                          local.set 6
                          local.get 5
                          i32.const 16
                          i32.add
                        end
                        local.set 5
                        local.get 0
                        i32.const 1
                        i32.add
                        local.set 0
                        local.get 1
                        i32.const 1
                        i32.add
                        local.tee 1
                        local.get 4
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 4
                      local.set 1
                      local.get 7
                      local.set 0
                    end
                    local.get 9
                    i32.load8_u offset=49
                    i32.const 1
                    i32.and
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                  local.get 4
                  local.set 1
                  local.get 7
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 3
                i32.const 968
                i32.add
                local.tee 7
                local.get 14
                i32.const 0
                call $fn_391
                local.get 11
                local.get 7
                call $fn_3468
                local.get 7
                call $fn_217
                drop
              end
              local.get 14
              call $fn_345
              drop
              local.get 9
              i32.const 52
              i32.add
              local.tee 9
              local.get 13
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 2
          local.get 11
          i32.const 0
          call $fn_391
          local.get 11
          call $fn_345
          drop
          local.get 3
          i32.const 976
          i32.add
          global.set 0
          local.get 2
          i32.load
          local.set 0
          local.get 2
          i32.const 0
          i32.store
          local.get 8
          local.get 0
          i32.store
          local.get 8
          local.get 2
          i32.load16_u offset=4
          i32.store16 offset=4
          local.get 8
          i32.const 1
          i32.store8 offset=8
          local.get 2
          call $fn_217
          drop
        end
        local.get 2
        i32.load offset=8
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 0
        i32.store offset=12
        local.get 2
        i32.load offset=16
        drop
        local.get 0
        call $free
      end
      local.get 2
      i32.load offset=68
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.tee 4
      local.get 2
      i32.load offset=72
      local.tee 1
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 1
          i32.const 52
          i32.sub
          local.tee 4
          i32.load
          local.tee 5
          if  ;; label = @4
            local.get 1
            i32.const 48
            i32.sub
            local.get 5
            i32.store
            local.get 1
            i32.const 44
            i32.sub
            i32.load
            drop
            local.get 5
            call $free
          end
          local.get 4
          local.tee 1
          local.get 0
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        i32.load offset=68
        local.set 4
      end
      local.get 2
      local.get 0
      i32.store offset=72
      local.get 2
      i32.load offset=76
      drop
      local.get 4
      call $free
    end
    local.get 2
    i32.const 80
    i32.add
    global.set 0
    i32.const 0
    local.set 0
    block  ;; label = @1
      local.get 16
      i32.load8_u offset=12
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      i32.const 8
      call $allocate_or_abort_207
      local.set 0
      local.get 8
      i32.load
      local.set 1
      local.get 8
      i32.const 0
      i32.store
      local.get 0
      local.get 1
      i32.store
      local.get 0
      local.get 8
      i32.load16_u offset=4
      i32.store16 offset=4
      local.get 16
      i32.load8_u offset=12
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 8
      call $fn_217
      drop
    end
    local.get 16
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
