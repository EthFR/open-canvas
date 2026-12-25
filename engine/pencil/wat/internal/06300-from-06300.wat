  ;; Function 6300
  ;; Public source: skgpu::tess::StrokeIterator::next() | src/gpu/ganesh/tessellate/StrokeTessellator.cpp | match: exact
  (func $fn_6300 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 i64)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=148
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i32.const 1
        i32.sub
        i32.store offset=148
        local.get 0
        local.get 0
        i32.load offset=144
        i32.const 1
        i32.add
        local.tee 2
        i32.store offset=144
        i32.const 1
        local.get 3
        i32.const 2
        i32.gt_s
        br_if 1 (;@1;)
        drop
        local.get 0
        local.get 2
        i32.const 7
        i32.and
        i32.const 2
        i32.shl
        i32.add
        i32.load offset=48
        i32.const 7
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.const 0
        i32.store offset=148
      end
      local.get 0
      i32.load offset=8
      local.tee 3
      local.get 0
      i32.load offset=20
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 112
        i32.add
        local.set 7
        local.get 0
        i32.const 80
        i32.add
        local.set 8
        local.get 0
        i32.const 48
        i32.add
        local.set 9
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 3
                            i32.load8_u
                            local.tee 4
                            i32.const 1
                            i32.sub
                            local.tee 5
                            i32.const 5
                            i32.ge_u
                            if  ;; label = @13
                              local.get 4
                              br_if 5 (;@8;)
                              local.get 0
                              call $fn_6297
                              local.set 3
                              local.get 0
                              i32.load offset=8
                              local.tee 1
                              local.get 3
                              i32.eqz
                              br_if 4 (;@9;)
                              drop
                              br 1 (;@12;)
                            end
                            local.get 0
                            i32.load offset=12
                            local.tee 1
                            i32.const 8
                            i32.sub
                            local.set 2
                            local.get 0
                            i32.load offset=16
                            local.set 6
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 5
                                          i32.const 1
                                          i32.sub
                                          br_table 2 (;@17;) 2 (;@17;) 1 (;@18;) 5 (;@14;) 0 (;@19;)
                                        end
                                        local.get 1
                                        f32.load offset=4
                                        local.set 10
                                        local.get 1
                                        f32.load
                                        local.set 11
                                        br 2 (;@16;)
                                      end
                                      local.get 1
                                      f32.load offset=16
                                      local.get 1
                                      f32.load offset=8
                                      f32.ne
                                      br_if 2 (;@15;)
                                      local.get 1
                                      f32.load offset=20
                                      local.get 1
                                      f32.load offset=12
                                      f32.ne
                                      br_if 2 (;@15;)
                                    end
                                    local.get 1
                                    f32.load
                                    local.tee 11
                                    local.get 1
                                    f32.load offset=8
                                    f32.ne
                                    br_if 1 (;@15;)
                                    local.get 1
                                    f32.load offset=4
                                    local.tee 10
                                    local.get 1
                                    f32.load offset=12
                                    f32.ne
                                    br_if 1 (;@15;)
                                  end
                                  local.get 11
                                  local.get 2
                                  f32.load
                                  f32.ne
                                  br_if 0 (;@15;)
                                  local.get 10
                                  local.get 1
                                  i32.const 4
                                  i32.sub
                                  f32.load
                                  f32.eq
                                  br_if 4 (;@11;)
                                end
                                local.get 9
                                local.get 0
                                i32.load offset=148
                                local.tee 1
                                local.get 0
                                i32.load offset=144
                                i32.add
                                i32.const 7
                                i32.and
                                i32.const 2
                                i32.shl
                                local.tee 5
                                i32.add
                                local.get 4
                                i32.store
                                local.get 5
                                local.get 8
                                i32.add
                                local.get 2
                                i32.store
                                local.get 5
                                local.get 7
                                i32.add
                                local.get 6
                                i32.store
                                local.get 0
                                local.get 1
                                i32.const 1
                                i32.add
                                i32.store offset=148
                                local.get 1
                                br_if 1 (;@13;)
                                local.get 0
                                local.get 6
                                i32.store offset=40
                                local.get 0
                                local.get 2
                                i32.store offset=36
                                local.get 0
                                local.get 4
                                i32.store offset=32
                                br 4 (;@10;)
                              end
                              local.get 0
                              i32.load offset=148
                              local.tee 4
                              i32.eqz
                              br_if 2 (;@11;)
                              local.get 0
                              i32.load offset=144
                              local.set 5
                              block  ;; label = @14
                                local.get 2
                                f32.load
                                local.get 0
                                i32.load offset=36
                                local.tee 6
                                f32.load
                                f32.eq
                                if  ;; label = @15
                                  local.get 1
                                  i32.const 4
                                  i32.sub
                                  f32.load
                                  local.get 6
                                  f32.load offset=4
                                  f32.eq
                                  br_if 1 (;@14;)
                                end
                                local.get 2
                                i64.load align=4
                                local.set 12
                                local.get 0
                                local.get 6
                                i64.load align=4
                                i64.store offset=160 align=4
                                local.get 0
                                local.get 12
                                i64.store offset=152 align=4
                                local.get 9
                                local.get 4
                                local.get 5
                                i32.add
                                i32.const 7
                                i32.and
                                i32.const 2
                                i32.shl
                                local.tee 1
                                i32.add
                                i32.const 1
                                i32.store
                                local.get 1
                                local.get 8
                                i32.add
                                local.get 0
                                i32.const 152
                                i32.add
                                i32.store
                                local.get 1
                                local.get 7
                                i32.add
                                i32.const 0
                                i32.store
                                local.get 4
                                i32.const 1
                                i32.add
                                local.set 4
                              end
                              local.get 0
                              i32.load offset=40
                              local.set 2
                              local.get 9
                              local.get 4
                              local.get 5
                              i32.add
                              local.tee 5
                              i32.const 7
                              i32.and
                              i32.const 2
                              i32.shl
                              local.tee 1
                              i32.add
                              local.get 0
                              i32.load offset=32
                              i32.store
                              local.get 1
                              local.get 8
                              i32.add
                              local.get 6
                              i32.store
                              local.get 1
                              local.get 7
                              i32.add
                              local.get 2
                              i32.store
                              local.get 9
                              local.get 5
                              i32.const 1
                              i32.add
                              i32.const 7
                              i32.and
                              i32.const 2
                              i32.shl
                              local.tee 1
                              i32.add
                              i32.const 7
                              i32.store
                              local.get 1
                              local.get 8
                              i32.add
                              i32.const 0
                              i32.store
                              local.get 1
                              local.get 7
                              i32.add
                              i32.const 0
                              i32.store
                              local.get 0
                              i32.const 0
                              i32.store offset=44
                              local.get 0
                              local.get 4
                              i32.const 2
                              i32.add
                              i32.store offset=148
                            end
                            local.get 3
                            local.set 1
                          end
                          local.get 0
                          local.get 1
                          i32.const 1
                          i32.add
                          i32.store offset=8
                          i32.const 1
                          local.set 3
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 1
                                  i32.load8_u
                                  local.tee 2
                                  br_table 2 (;@13;) 2 (;@13;) 3 (;@12;) 3 (;@12;) 1 (;@14;) 0 (;@15;) 7 (;@8;)
                                end
                                i32.const 0
                                local.set 3
                                br 1 (;@13;)
                              end
                              i32.const 3
                              local.set 3
                            end
                            local.get 0
                            local.get 0
                            i32.load offset=12
                            local.get 3
                            i32.const 3
                            i32.shl
                            i32.add
                            i32.store offset=12
                            i32.const 1
                            return
                          end
                          local.get 0
                          local.get 0
                          i32.load offset=12
                          i32.const 16
                          i32.add
                          i32.store offset=12
                          i32.const 1
                          local.get 2
                          i32.const 3
                          i32.ne
                          br_if 10 (;@1;)
                          drop
                          local.get 0
                          local.get 0
                          i32.load offset=16
                          i32.const 4
                          i32.add
                          i32.store offset=16
                          i32.const 1
                          return
                        end
                        local.get 0
                        local.get 2
                        i32.store offset=44
                      end
                      local.get 3
                    end
                    local.set 1
                    i32.const 1
                    local.set 2
                    local.get 0
                    local.get 1
                    i32.const 1
                    i32.add
                    local.tee 3
                    i32.store offset=8
                    block  ;; label = @9
                      local.get 1
                      i32.load8_u
                      local.tee 1
                      br_table 3 (;@6;) 3 (;@6;) 4 (;@5;) 4 (;@5;) 2 (;@7;) 0 (;@9;) 1 (;@8;)
                    end
                    i32.const 0
                    local.set 2
                    br 2 (;@6;)
                  end
                  unreachable
                end
                i32.const 3
                local.set 2
              end
              local.get 0
              local.get 0
              i32.load offset=12
              local.get 2
              i32.const 3
              i32.shl
              i32.add
              i32.store offset=12
              br 1 (;@4;)
            end
            local.get 0
            local.get 0
            i32.load offset=12
            i32.const 16
            i32.add
            i32.store offset=12
            local.get 1
            i32.const 3
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            local.get 0
            i32.load offset=16
            i32.const 4
            i32.add
            i32.store offset=16
          end
          local.get 3
          local.get 0
          i32.load offset=20
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      call $fn_6297
    end)
  ;; Function 6301
  ;; Public source: skia_private::TArray<GrVertexChunk, true>::push_back_raw(int) | src/gpu/ganesh/GrVertexChunkArray.cpp | match: exact
  (func $fn_6301 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=8
      i32.const 1
      i32.shr_u
      local.get 0
      i32.load offset=4
      local.tee 2
      i32.sub
      i32.le_s
      if  ;; label = @2
        local.get 0
        i32.load
        local.set 4
        br 1 (;@1;)
      end
      i32.const 357913941
      local.get 2
      i32.sub
      local.get 1
      i32.lt_s
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=4
        local.set 2
      end
      local.get 3
      i64.const 357913941
      i64.store offset=24
      local.get 3
      i32.const 12
      i32.store offset=16
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      i32.const 16
      i32.add
      local.get 1
      local.get 2
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 3
      i32.load offset=12
      local.set 5
      local.get 3
      i32.load offset=8
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.const 12
        i32.mul
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 0
        i32.load
        local.get 2
        memory.copy
      end
      local.get 0
      i32.load8_u offset=8
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 4
      i32.store
      local.get 0
      local.get 5
      i32.const 12
      i32.div_u
      i32.const 1
      i32.shl
      i32.const 1
      i32.or
      i32.store offset=8
      local.get 0
      i32.load offset=4
      local.set 2
    end
    local.get 0
    local.get 1
    local.get 2
    i32.add
    i32.store offset=4
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    local.get 4
    local.get 2
    i32.const 12
    i32.mul
    i32.add)
  ;; Function 6302
  ;; Public source: skgpu::tess::(anonymous namespace)::write_curve_index_buffer_base_index(skgpu::VertexWriter, unsigned long, unsigned short) | src/gpu/tessellate/FixedCountBufferUtils.cpp | match: exact
  (func $fn_6302 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.const 6
    i32.div_u
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 5
        i32.le_u
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.add
          local.set 6
          local.get 2
          i32.const 2
          i32.or
          local.set 10
          br 1 (;@2;)
        end
        local.get 3
        i64.const 715827882
        i64.store offset=24
        local.get 3
        i32.const 6
        i32.store offset=16
        local.get 3
        i32.const 8
        i32.add
        local.get 3
        i32.const 16
        i32.add
        local.get 7
        f64.const 0x1p+0 (;=1;)
        call $fn_220
        local.get 3
        i32.load offset=8
        local.set 5
        local.get 3
        i32.load offset=12
        local.set 4
        i32.const 0
        call $free_if_nonzero_208
        local.get 2
        i32.const 1
        i32.add
        local.set 6
        local.get 2
        i32.const 2
        i32.or
        local.set 10
        local.get 4
        i32.const 6
        i32.lt_u
        br_if 0 (;@2;)
        local.get 5
        local.get 6
        i32.store16 offset=4
        local.get 5
        local.get 10
        i32.store16 offset=2
        local.get 5
        local.get 2
        i32.store16
        local.get 5
        local.set 8
        br 1 (;@1;)
      end
      local.get 3
      i64.const 715827882
      i64.store offset=24
      local.get 3
      i32.const 6
      i32.store offset=16
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      i32.const 16
      i32.add
      i32.const 1
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 3
      i32.load offset=8
      local.tee 8
      local.get 6
      i32.store16 offset=4
      local.get 8
      local.get 10
      i32.store16 offset=2
      local.get 8
      local.get 2
      i32.store16
      local.get 3
      i64.load offset=8
      local.set 16
      local.get 5
      call $free_if_nonzero_208
      local.get 16
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.set 4
      local.get 16
      i32.wrap_i64
      local.set 5
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 17
        i32.le_u
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          local.tee 0
          i32.const 6
          i32.add
          i32.store
          local.get 0
          local.get 5
          i32.load16_u offset=4 align=1
          i32.store16 offset=4 align=1
          local.get 0
          local.get 5
          i32.load align=1
          i32.store align=1
          br 1 (;@2;)
        end
        i32.const 2
        i32.const 32
        local.get 7
        i32.const 1
        i32.add
        i32.const 1
        i32.shr_u
        i32.clz
        i32.sub
        local.tee 1
        local.get 1
        i32.const 2
        i32.le_u
        select
        local.set 14
        local.get 2
        i32.const 3
        i32.add
        local.set 1
        local.get 4
        i32.const 6
        i32.div_u
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        local.set 7
        i32.const 2
        local.set 13
        i32.const 1
        local.set 2
        loop  ;; label = @3
          i32.const 0
          local.set 10
          i32.const 1
          local.get 13
          i32.const 1
          i32.sub
          i32.shl
          i32.const 1
          i32.shr_s
          local.tee 15
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 8
              i32.load16_u offset=2
              local.set 9
              local.get 8
              i32.load16_u
              local.set 11
              block  ;; label = @6
                local.get 2
                local.get 7
                i32.const 1
                i32.shr_u
                local.tee 6
                i32.lt_s
                if  ;; label = @7
                  local.get 5
                  local.get 2
                  i32.const 6
                  i32.mul
                  i32.add
                  local.tee 4
                  local.get 9
                  i32.store16 offset=4
                  local.get 4
                  local.get 1
                  i32.store16 offset=2
                  local.get 4
                  local.get 11
                  i32.store16
                  local.get 2
                  i32.const 1
                  i32.add
                  local.set 4
                  br 1 (;@6;)
                end
                local.get 2
                i32.const 715827882
                i32.ge_u
                if  ;; label = @7
                  call $fn_230
                end
                local.get 3
                i64.const 715827882
                i64.store offset=24
                local.get 3
                i32.const 6
                i32.store offset=16
                local.get 3
                i32.const 8
                i32.add
                local.get 3
                i32.const 16
                i32.add
                local.get 2
                i32.const 1
                i32.add
                local.tee 4
                f64.const 0x1.8p+0 (;=1.5;)
                call $fn_220
                local.get 2
                i32.const 6
                i32.mul
                local.tee 6
                local.get 3
                i32.load offset=8
                i32.add
                local.tee 12
                local.get 9
                i32.store16 offset=4
                local.get 12
                local.get 1
                i32.store16 offset=2
                local.get 12
                local.get 11
                i32.store16
                local.get 3
                i64.load offset=8
                local.set 16
                block  ;; label = @7
                  local.get 6
                  i32.eqz
                  local.tee 9
                  br_if 0 (;@7;)
                  local.get 9
                  br_if 0 (;@7;)
                  local.get 16
                  i32.wrap_i64
                  local.get 5
                  local.get 6
                  memory.copy
                end
                local.get 7
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 5
                  call $free_if_nonzero_208
                end
                local.get 16
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                i32.const 6
                i32.div_u
                local.tee 6
                i32.const 1
                i32.shl
                i32.const 1
                i32.or
                local.set 7
                local.get 16
                i32.wrap_i64
                local.set 5
              end
              local.get 1
              i32.const 1
              i32.add
              local.set 9
              local.get 8
              i32.load16_u offset=4
              local.set 11
              local.get 8
              i32.load16_u offset=2
              local.set 12
              block  ;; label = @6
                local.get 4
                local.get 6
                i32.lt_s
                if  ;; label = @7
                  local.get 5
                  local.get 4
                  i32.const 6
                  i32.mul
                  i32.add
                  local.tee 4
                  local.get 11
                  i32.store16 offset=4
                  local.get 4
                  local.get 9
                  i32.store16 offset=2
                  local.get 4
                  local.get 12
                  i32.store16
                  local.get 2
                  i32.const 2
                  i32.add
                  local.set 2
                  br 1 (;@6;)
                end
                local.get 4
                i32.const 715827882
                i32.ge_u
                if  ;; label = @7
                  call $fn_230
                end
                local.get 3
                i64.const 715827882
                i64.store offset=24
                local.get 3
                i32.const 6
                i32.store offset=16
                local.get 3
                i32.const 8
                i32.add
                local.get 3
                i32.const 16
                i32.add
                local.get 2
                i32.const 2
                i32.add
                local.tee 2
                f64.const 0x1.8p+0 (;=1.5;)
                call $fn_220
                local.get 4
                i32.const 6
                i32.mul
                local.tee 4
                local.get 3
                i32.load offset=8
                i32.add
                local.tee 6
                local.get 11
                i32.store16 offset=4
                local.get 6
                local.get 9
                i32.store16 offset=2
                local.get 6
                local.get 12
                i32.store16
                local.get 3
                i64.load offset=8
                local.set 16
                block  ;; label = @7
                  local.get 4
                  i32.eqz
                  local.tee 6
                  br_if 0 (;@7;)
                  local.get 6
                  br_if 0 (;@7;)
                  local.get 16
                  i32.wrap_i64
                  local.get 5
                  local.get 4
                  memory.copy
                end
                local.get 7
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 5
                  call $free_if_nonzero_208
                end
                local.get 16
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                i32.const 6
                i32.div_u
                i32.const 1
                i32.shl
                i32.const 1
                i32.or
                local.set 7
                local.get 16
                i32.wrap_i64
                local.set 5
              end
              local.get 1
              i32.const 2
              i32.add
              local.set 1
              local.get 8
              i32.const 6
              i32.add
              local.set 8
              local.get 10
              i32.const 1
              i32.add
              local.tee 10
              local.get 15
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 13
          local.get 14
          i32.eq
          local.get 13
          i32.const 1
          i32.add
          local.set 13
          i32.eqz
          br_if 0 (;@3;)
        end
        local.get 0
        local.get 0
        i32.load
        local.tee 1
        local.get 2
        i32.const 6
        i32.mul
        local.tee 0
        i32.add
        i32.store
        local.get 0
        if  ;; label = @3
          local.get 1
          local.get 5
          local.get 0
          memory.copy
        end
        local.get 7
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 5
      call $free_if_nonzero_208
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6303
  ;; Public source: skgpu::tess::PreChopPathCurves(float, SkPath const&, SkMatrix const&, SkRect const&) | src/gpu/tessellate/Tessellation.cpp | match: close
  (func $fn_6303 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 v128 v128 v128 v128 v128 i64 i64 i64)
    global.get 0
    i32.const 848
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    f32.const 0x1p+2 (;=4;)
    f32.store offset=112
    local.get 2
    f32.load
    local.set 15
    local.get 4
    local.get 2
    f32.load offset=12
    local.tee 18
    f32.store offset=132
    local.get 4
    local.get 15
    f32.store offset=128
    local.get 4
    local.get 18
    f32.neg
    f32.store offset=140
    local.get 4
    local.get 15
    f32.neg
    f32.store offset=136
    local.get 2
    f32.load offset=4
    local.set 17
    local.get 4
    local.get 2
    f32.load offset=16
    local.tee 23
    f32.store offset=148
    local.get 4
    local.get 17
    f32.store offset=144
    local.get 4
    local.get 23
    f32.neg
    f32.store offset=156
    local.get 4
    local.get 17
    f32.neg
    f32.store offset=152
    local.get 2
    f32.load offset=20
    local.set 24
    local.get 3
    v128.load align=4
    local.set 26
    local.get 2
    f32.load offset=8
    local.set 20
    local.get 4
    local.get 23
    f32.store offset=188
    local.get 4
    local.get 17
    f32.store offset=184
    local.get 4
    local.get 18
    f32.store offset=180
    local.get 4
    local.get 15
    f32.store offset=176
    local.get 4
    local.get 26
    local.get 20
    f32x4.replace_lane 2
    local.get 24
    f32x4.replace_lane 3
    local.get 20
    f32x4.splat
    local.get 24
    f32x4.replace_lane 1
    local.get 26
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
    f32x4.sub
    v128.store offset=160
    local.get 4
    i32.const 192
    i32.add
    call $fn_399
    local.set 8
    local.get 4
    local.get 4
    i32.const 600
    i32.add
    i32.store offset=664
    local.get 4
    local.get 4
    i32.const 676
    i32.add
    i32.store offset=684
    local.get 4
    i64.const 68719476736
    i64.store offset=668 align=4
    local.get 4
    i64.const 17179869184
    i64.store offset=688
    local.get 4
    i32.const 1
    i32.store8 offset=581
    local.get 4
    local.get 1
    i32.load
    i64.load offset=52 align=4
    i64.store offset=768 align=4
    local.get 4
    local.get 1
    i32.load
    i64.load offset=36 align=4
    i64.store offset=712 align=4
    local.get 4
    i32.load offset=712
    local.set 7
    local.get 4
    local.get 1
    i32.load
    i64.load offset=44 align=4
    i64.store offset=840 align=4
    local.get 4
    i32.load offset=772
    local.set 2
    local.get 4
    i32.load offset=768
    local.set 9
    local.get 4
    i32.load offset=840
    local.set 10
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        call $fn_730
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 9
        i32.add
        local.set 12
        local.get 4
        i32.const 188
        i32.add
        local.set 13
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 9
                        i32.load8_u
                        local.tee 2
                        i32.const 1
                        i32.sub
                        local.tee 3
                        i32.const 5
                        i32.ge_u
                        if  ;; label = @11
                          local.get 2
                          i32.eqz
                          br_if 1 (;@10;)
                          br 10 (;@1;)
                        end
                        local.get 7
                        i32.const 8
                        i32.sub
                        local.set 6
                        local.get 3
                        i32.const 1
                        i32.sub
                        br_table 2 (;@8;) 3 (;@7;) 4 (;@6;) 5 (;@5;) 1 (;@9;)
                      end
                      local.get 4
                      local.get 7
                      i64.load align=4
                      local.tee 31
                      i64.store offset=8
                      local.get 4
                      local.get 31
                      i64.store offset=768
                      local.get 8
                      local.get 4
                      i32.const 8
                      i32.add
                      call $fn_463
                      br 5 (;@4;)
                    end
                    local.get 4
                    local.get 7
                    i64.load align=4
                    local.tee 31
                    i64.store offset=16
                    local.get 4
                    local.get 31
                    i64.store offset=768
                    local.get 8
                    local.get 4
                    i32.const 16
                    i32.add
                    call $fn_325
                    drop
                    br 4 (;@4;)
                  end
                  block  ;; label = @8
                    local.get 4
                    i32.load offset=672
                    i32.const 1
                    i32.shr_u
                    local.get 4
                    i32.load offset=668
                    local.tee 2
                    i32.sub
                    i32.const 3
                    i32.ge_s
                    if  ;; label = @9
                      local.get 4
                      i32.load offset=664
                      local.set 3
                      br 1 (;@8;)
                    end
                    local.get 2
                    i32.const 536870909
                    i32.ge_s
                    if  ;; label = @9
                      call $fn_230
                      local.get 4
                      i32.load offset=668
                      local.set 2
                    end
                    local.get 4
                    i64.const 536870911
                    i64.store offset=776
                    local.get 4
                    i32.const 8
                    i32.store offset=768
                    local.get 4
                    i32.const 712
                    i32.add
                    local.get 4
                    i32.const 768
                    i32.add
                    local.get 2
                    i32.const 3
                    i32.add
                    f64.const 0x1.8p+0 (;=1.5;)
                    call $fn_220
                    local.get 4
                    i32.load offset=716
                    local.set 5
                    local.get 4
                    i32.load offset=712
                    local.set 3
                    block  ;; label = @9
                      local.get 4
                      i32.load offset=668
                      i32.const 3
                      i32.shl
                      local.tee 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      local.get 4
                      i32.load offset=664
                      local.get 2
                      memory.copy
                    end
                    local.get 4
                    i32.load8_u offset=672
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 4
                      i32.load offset=664
                      call $free_if_nonzero_208
                    end
                    local.get 4
                    local.get 3
                    i32.store offset=664
                    local.get 4
                    local.get 5
                    i32.const 2
                    i32.shr_u
                    i32.const 1
                    i32.or
                    i32.store offset=672
                    local.get 4
                    i32.load offset=668
                    local.set 2
                  end
                  local.get 4
                  local.get 2
                  i32.const 3
                  i32.add
                  i32.store offset=668
                  local.get 3
                  local.get 2
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 2
                  local.get 6
                  i64.load align=4
                  i64.store align=4
                  local.get 2
                  local.get 7
                  i64.load align=4
                  i64.store offset=8 align=4
                  local.get 2
                  local.get 7
                  i64.load offset=8 align=4
                  i64.store offset=16 align=4
                  i32.const 0
                  local.set 6
                  local.get 4
                  i32.load offset=668
                  local.tee 2
                  i32.eqz
                  br_if 3 (;@4;)
                  loop  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 4
                          f32.load offset=160
                          local.get 4
                          f32.load offset=144
                          local.tee 20
                          local.get 4
                          i32.load offset=664
                          local.get 2
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 2
                          i32.const 4
                          i32.sub
                          f32.load
                          local.tee 18
                          f32.mul
                          local.get 4
                          f32.load offset=128
                          local.tee 16
                          local.get 2
                          i32.const 8
                          i32.sub
                          local.tee 3
                          f32.load
                          local.tee 23
                          f32.mul
                          f32.add
                          local.tee 21
                          local.get 20
                          local.get 2
                          i32.const 12
                          i32.sub
                          f32.load
                          local.tee 15
                          f32.mul
                          local.get 16
                          local.get 2
                          i32.const 16
                          i32.sub
                          local.tee 5
                          f32.load
                          local.tee 17
                          f32.mul
                          f32.add
                          local.tee 14
                          local.get 2
                          i32.const 20
                          i32.sub
                          f32.load
                          local.tee 24
                          local.get 20
                          f32.mul
                          local.get 2
                          i32.const 24
                          i32.sub
                          local.tee 2
                          f32.load
                          local.tee 20
                          local.get 16
                          f32.mul
                          f32.add
                          local.tee 16
                          local.get 14
                          local.get 16
                          f32.gt
                          select
                          local.tee 16
                          local.get 16
                          local.get 21
                          f32.lt
                          select
                          f32.lt
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 4
                          f32.load offset=164
                          local.get 4
                          f32.load offset=148
                          local.tee 16
                          local.get 18
                          f32.mul
                          local.get 4
                          f32.load offset=132
                          local.tee 21
                          local.get 23
                          f32.mul
                          f32.add
                          local.tee 14
                          local.get 16
                          local.get 15
                          f32.mul
                          local.get 21
                          local.get 17
                          f32.mul
                          f32.add
                          local.tee 19
                          local.get 24
                          local.get 16
                          f32.mul
                          local.get 20
                          local.get 21
                          f32.mul
                          f32.add
                          local.tee 16
                          local.get 16
                          local.get 19
                          f32.lt
                          select
                          local.tee 16
                          local.get 14
                          local.get 16
                          f32.gt
                          select
                          f32.lt
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 4
                          f32.load offset=168
                          local.get 23
                          local.get 4
                          f32.load offset=136
                          local.tee 16
                          f32.mul
                          local.get 18
                          local.get 4
                          f32.load offset=152
                          local.tee 21
                          f32.mul
                          f32.add
                          local.tee 14
                          local.get 17
                          local.get 16
                          f32.mul
                          local.get 15
                          local.get 21
                          f32.mul
                          f32.add
                          local.tee 19
                          local.get 20
                          local.get 16
                          f32.mul
                          local.get 24
                          local.get 21
                          f32.mul
                          f32.add
                          local.tee 16
                          local.get 16
                          local.get 19
                          f32.lt
                          select
                          local.tee 16
                          local.get 14
                          local.get 16
                          f32.gt
                          select
                          f32.lt
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 4
                          f32.load offset=172
                          local.get 23
                          local.get 4
                          f32.load offset=140
                          local.tee 16
                          f32.mul
                          local.get 18
                          local.get 4
                          f32.load offset=156
                          local.tee 21
                          f32.mul
                          f32.add
                          local.tee 14
                          local.get 17
                          local.get 16
                          f32.mul
                          local.get 15
                          local.get 21
                          f32.mul
                          f32.add
                          local.tee 19
                          local.get 20
                          local.get 16
                          f32.mul
                          local.get 24
                          local.get 21
                          f32.mul
                          f32.add
                          local.tee 16
                          local.get 16
                          local.get 19
                          f32.lt
                          select
                          local.tee 16
                          local.get 14
                          local.get 16
                          f32.gt
                          select
                          f32.lt
                          br_if 1 (;@10;)
                        end
                        local.get 4
                        local.get 3
                        i64.load align=4
                        local.tee 31
                        i64.store offset=40
                        local.get 4
                        local.get 31
                        i64.store offset=832
                        local.get 8
                        local.get 4
                        i32.const 40
                        i32.add
                        call $fn_325
                        drop
                        br 1 (;@9;)
                      end
                      block  ;; label = @10
                        local.get 4
                        f32.load offset=112
                        local.tee 16
                        local.get 16
                        f32.mul
                        f32.const 0x1p-4 (;=0.0625;)
                        f32.mul
                        local.get 20
                        local.get 17
                        local.get 17
                        f32.add
                        f32.sub
                        local.get 23
                        f32.add
                        local.tee 17
                        local.get 4
                        f32.load offset=176
                        f32.mul
                        local.get 24
                        local.get 15
                        local.get 15
                        f32.add
                        f32.sub
                        local.get 18
                        f32.add
                        local.tee 15
                        local.get 4
                        f32.load offset=184
                        f32.mul
                        f32.add
                        local.tee 18
                        local.get 18
                        f32.mul
                        local.get 17
                        local.get 4
                        f32.load offset=180
                        f32.mul
                        local.get 15
                        local.get 4
                        f32.load offset=188
                        f32.mul
                        f32.add
                        local.tee 15
                        local.get 15
                        f32.mul
                        f32.add
                        f32.mul
                        f32.const 0x1p+40 (;=1.09951e+12;)
                        f32.gt
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 6
                        i32.const 4607
                        i32.gt_s
                        br_if 0 (;@10;)
                        local.get 2
                        local.get 4
                        i32.const 768
                        i32.add
                        call $via_contour_measure_iter_next_4344
                        local.get 4
                        i32.load offset=668
                        local.tee 3
                        local.get 3
                        i32.const 31
                        i32.shr_s
                        i32.const -1
                        i32.xor
                        i32.and
                        local.get 3
                        i32.const 1
                        i32.sub
                        local.tee 5
                        local.get 3
                        i32.const 3
                        i32.sub
                        local.tee 2
                        local.get 5
                        local.get 2
                        local.get 5
                        i32.lt_s
                        select
                        i32.sub
                        i32.le_u
                        br_if 9 (;@1;)
                        local.get 4
                        i32.load offset=672
                        local.set 5
                        local.get 4
                        local.get 2
                        i32.store offset=668
                        block  ;; label = @11
                          local.get 5
                          i32.const 1
                          i32.shr_u
                          local.get 2
                          i32.sub
                          i32.const 3
                          i32.ge_s
                          if  ;; label = @12
                            local.get 4
                            i32.load offset=664
                            local.set 3
                            br 1 (;@11;)
                          end
                          local.get 3
                          i32.const 536870915
                          i32.sub
                          i32.const -3
                          i32.ge_s
                          if  ;; label = @12
                            call $fn_230
                            local.get 4
                            i32.load offset=668
                            i32.const 3
                            i32.add
                            local.set 3
                          end
                          local.get 4
                          i64.const 536870911
                          i64.store offset=720
                          local.get 4
                          i32.const 8
                          i32.store offset=712
                          local.get 4
                          i32.const 840
                          i32.add
                          local.get 4
                          i32.const 712
                          i32.add
                          local.get 3
                          f64.const 0x1.8p+0 (;=1.5;)
                          call $fn_220
                          local.get 4
                          i32.load offset=844
                          local.set 5
                          local.get 4
                          i32.load offset=840
                          local.set 3
                          block  ;; label = @12
                            local.get 4
                            i32.load offset=668
                            i32.const 3
                            i32.shl
                            local.tee 2
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 2
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 3
                            local.get 4
                            i32.load offset=664
                            local.get 2
                            memory.copy
                          end
                          local.get 4
                          i32.load8_u offset=672
                          i32.const 1
                          i32.and
                          if  ;; label = @12
                            local.get 4
                            i32.load offset=664
                            call $free_if_nonzero_208
                          end
                          local.get 4
                          local.get 3
                          i32.store offset=664
                          local.get 4
                          local.get 5
                          i32.const 2
                          i32.shr_u
                          i32.const 1
                          i32.or
                          i32.store offset=672
                          local.get 4
                          i32.load offset=668
                          local.set 2
                        end
                        local.get 4
                        local.get 2
                        i32.const 3
                        i32.add
                        i32.store offset=668
                        local.get 3
                        local.get 2
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 2
                        local.get 4
                        i64.load offset=784
                        i64.store align=4
                        local.get 2
                        local.get 4
                        i64.load offset=792
                        i64.store offset=8 align=4
                        local.get 2
                        local.get 4
                        i64.load offset=800
                        i64.store offset=16 align=4
                        block  ;; label = @11
                          local.get 4
                          i32.load offset=672
                          i32.const 1
                          i32.shr_u
                          local.get 4
                          i32.load offset=668
                          local.tee 2
                          i32.sub
                          i32.const 3
                          i32.ge_s
                          if  ;; label = @12
                            local.get 4
                            i32.load offset=664
                            local.set 3
                            br 1 (;@11;)
                          end
                          local.get 2
                          i32.const 536870909
                          i32.ge_s
                          if  ;; label = @12
                            call $fn_230
                            local.get 4
                            i32.load offset=668
                            local.set 2
                          end
                          local.get 4
                          i64.const 536870911
                          i64.store offset=720
                          local.get 4
                          i32.const 8
                          i32.store offset=712
                          local.get 4
                          i32.const 840
                          i32.add
                          local.get 4
                          i32.const 712
                          i32.add
                          local.get 2
                          i32.const 3
                          i32.add
                          f64.const 0x1.8p+0 (;=1.5;)
                          call $fn_220
                          local.get 4
                          i32.load offset=844
                          local.set 5
                          local.get 4
                          i32.load offset=840
                          local.set 3
                          block  ;; label = @12
                            local.get 4
                            i32.load offset=668
                            i32.const 3
                            i32.shl
                            local.tee 2
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 2
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 3
                            local.get 4
                            i32.load offset=664
                            local.get 2
                            memory.copy
                          end
                          local.get 4
                          i32.load8_u offset=672
                          i32.const 1
                          i32.and
                          if  ;; label = @12
                            local.get 4
                            i32.load offset=664
                            call $free_if_nonzero_208
                          end
                          local.get 4
                          local.get 3
                          i32.store offset=664
                          local.get 4
                          local.get 5
                          i32.const 2
                          i32.shr_u
                          i32.const 1
                          i32.or
                          i32.store offset=672
                          local.get 4
                          i32.load offset=668
                          local.set 2
                        end
                        local.get 4
                        local.get 2
                        i32.const 3
                        i32.add
                        i32.store offset=668
                        local.get 3
                        local.get 2
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 2
                        local.get 4
                        i64.load offset=768
                        i64.store align=4
                        local.get 2
                        local.get 4
                        i64.load offset=776
                        i64.store offset=8 align=4
                        local.get 2
                        local.get 4
                        i64.load offset=784
                        i64.store offset=16 align=4
                        local.get 6
                        i32.const 1
                        i32.add
                        local.set 6
                        local.get 4
                        i32.load offset=668
                        local.tee 2
                        br_if 2 (;@8;)
                        br 6 (;@4;)
                      end
                      local.get 4
                      local.get 5
                      i64.load align=4
                      local.tee 31
                      i64.store offset=760
                      local.get 4
                      local.get 3
                      i64.load align=4
                      local.tee 32
                      i64.store offset=752
                      local.get 4
                      local.get 31
                      i64.store offset=32
                      local.get 4
                      local.get 32
                      i64.store offset=24
                      local.get 8
                      local.get 4
                      i32.const 32
                      i32.add
                      local.get 4
                      i32.const 24
                      i32.add
                      call $fn_694
                    end
                    local.get 4
                    i32.load offset=668
                    local.tee 2
                    local.get 2
                    i32.const 31
                    i32.shr_s
                    i32.const -1
                    i32.xor
                    i32.and
                    local.get 2
                    i32.const 1
                    i32.sub
                    local.tee 3
                    local.get 2
                    i32.const 3
                    i32.sub
                    local.tee 2
                    local.get 3
                    local.get 2
                    local.get 3
                    i32.lt_s
                    select
                    i32.sub
                    i32.le_u
                    br_if 7 (;@1;)
                    local.get 4
                    local.get 2
                    i32.store offset=668
                    local.get 2
                    br_if 0 (;@8;)
                  end
                  br 3 (;@4;)
                end
                local.get 10
                f32.load
                local.set 15
                block  ;; label = @7
                  local.get 4
                  i32.load offset=672
                  i32.const 1
                  i32.shr_u
                  local.get 4
                  i32.load offset=668
                  local.tee 2
                  i32.sub
                  i32.const 3
                  i32.ge_s
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=664
                    local.set 3
                    br 1 (;@7;)
                  end
                  local.get 2
                  i32.const 536870909
                  i32.ge_s
                  if  ;; label = @8
                    call $fn_230
                    local.get 4
                    i32.load offset=668
                    local.set 2
                  end
                  local.get 4
                  i64.const 536870911
                  i64.store offset=776
                  local.get 4
                  i32.const 8
                  i32.store offset=768
                  local.get 4
                  i32.const 712
                  i32.add
                  local.get 4
                  i32.const 768
                  i32.add
                  local.get 2
                  i32.const 3
                  i32.add
                  f64.const 0x1.8p+0 (;=1.5;)
                  call $fn_220
                  local.get 4
                  i32.load offset=716
                  local.set 5
                  local.get 4
                  i32.load offset=712
                  local.set 3
                  block  ;; label = @8
                    local.get 4
                    i32.load offset=668
                    i32.const 3
                    i32.shl
                    local.tee 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    local.get 4
                    i32.load offset=664
                    local.get 2
                    memory.copy
                  end
                  local.get 4
                  i32.load8_u offset=672
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=664
                    call $free_if_nonzero_208
                  end
                  local.get 4
                  local.get 3
                  i32.store offset=664
                  local.get 4
                  local.get 5
                  i32.const 2
                  i32.shr_u
                  i32.const 1
                  i32.or
                  i32.store offset=672
                  local.get 4
                  i32.load offset=668
                  local.set 2
                end
                local.get 4
                local.get 2
                i32.const 3
                i32.add
                i32.store offset=668
                local.get 3
                local.get 2
                i32.const 3
                i32.shl
                i32.add
                local.tee 2
                local.get 6
                i64.load align=4
                i64.store align=4
                local.get 2
                local.get 7
                i64.load align=4
                i64.store offset=8 align=4
                local.get 2
                local.get 7
                i64.load offset=8 align=4
                i64.store offset=16 align=4
                block  ;; label = @7
                  local.get 4
                  i32.load offset=688
                  local.tee 2
                  local.get 4
                  i32.load offset=692
                  i32.const 1
                  i32.shr_u
                  i32.lt_s
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=684
                    local.get 2
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 15
                    f32.store
                    br 1 (;@7;)
                  end
                  local.get 2
                  i32.const 1073741823
                  i32.ge_u
                  if  ;; label = @8
                    call $fn_230
                    local.get 4
                    i32.load offset=688
                    local.set 2
                  end
                  local.get 4
                  i64.const 1073741823
                  i64.store offset=776
                  local.get 4
                  i32.const 4
                  i32.store offset=768
                  local.get 4
                  i32.const 712
                  i32.add
                  local.get 4
                  i32.const 768
                  i32.add
                  local.get 2
                  i32.const 1
                  i32.add
                  f64.const 0x1.8p+0 (;=1.5;)
                  call $fn_220
                  local.get 4
                  i32.load offset=688
                  i32.const 2
                  i32.shl
                  local.tee 2
                  local.get 4
                  i32.load offset=712
                  i32.add
                  local.get 15
                  f32.store
                  local.get 4
                  i64.load offset=712
                  local.set 31
                  block  ;; label = @8
                    local.get 2
                    i32.eqz
                    local.tee 3
                    br_if 0 (;@8;)
                    local.get 3
                    br_if 0 (;@8;)
                    local.get 31
                    i32.wrap_i64
                    local.get 4
                    i32.load offset=684
                    local.get 2
                    memory.copy
                  end
                  local.get 4
                  i32.load8_u offset=692
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=684
                    call $free_if_nonzero_208
                  end
                  local.get 4
                  local.get 31
                  i64.store32 offset=684
                  local.get 4
                  local.get 31
                  i64.const 33
                  i64.shr_u
                  i32.wrap_i64
                  i32.const 1
                  i32.or
                  i32.store offset=692
                  local.get 4
                  i32.load offset=688
                  local.set 2
                end
                local.get 4
                local.get 2
                i32.const 1
                i32.add
                local.tee 3
                i32.store offset=688
                local.get 4
                i32.load offset=668
                local.tee 2
                i32.eqz
                br_if 2 (;@4;)
                local.get 3
                i32.eqz
                br_if 5 (;@1;)
                local.get 4
                i32.load offset=664
                local.get 2
                i32.const 3
                i32.shl
                i32.add
                local.set 2
                i32.const 0
                local.set 6
                loop  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 4
                        v128.load offset=160
                        local.get 2
                        i32.const 24
                        i32.sub
                        local.tee 5
                        v128.load64_zero align=4
                        local.tee 26
                        local.get 26
                        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                        local.get 4
                        v128.load offset=144
                        local.tee 29
                        local.get 4
                        v128.load offset=128
                        local.tee 28
                        i8x16.shuffle 0 1 2 3 20 21 22 23 0 1 2 3 0 1 2 3
                        local.tee 27
                        f32x4.mul
                        local.get 26
                        local.get 28
                        local.get 29
                        i8x16.shuffle 0 1 2 3 20 21 22 23 0 1 2 3 0 1 2 3
                        local.tee 28
                        f32x4.mul
                        f32x4.add
                        local.get 27
                        local.get 2
                        i32.const 16
                        i32.sub
                        local.tee 11
                        v128.load64_zero align=4
                        local.tee 29
                        local.get 26
                        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                        f32x4.mul
                        local.get 28
                        local.get 29
                        f32x4.mul
                        f32x4.add
                        f32x4.pmax
                        local.get 27
                        local.get 2
                        i32.const 8
                        i32.sub
                        local.tee 2
                        v128.load64_zero align=4
                        local.tee 27
                        local.get 26
                        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                        f32x4.mul
                        local.get 28
                        local.get 27
                        f32x4.mul
                        f32x4.add
                        f32x4.pmax
                        f32x4.lt
                        local.tee 28
                        i64x2.extract_lane 0
                        local.get 28
                        i64x2.extend_low_i32x4_s
                        i64x2.extract_lane 1
                        i64.and
                        i32.wrap_i64
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          local.get 4
                          v128.load64_zero offset=168
                          local.get 26
                          local.get 26
                          i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
                          local.get 4
                          v128.load64_zero offset=136
                          local.tee 28
                          f32x4.mul
                          local.get 26
                          local.get 26
                          i8x16.shuffle 4 5 6 7 4 5 6 7 0 1 2 3 0 1 2 3
                          local.get 4
                          v128.load64_zero offset=152
                          local.tee 30
                          f32x4.mul
                          f32x4.add
                          local.get 29
                          local.get 26
                          i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
                          local.get 28
                          f32x4.mul
                          local.get 29
                          local.get 26
                          i8x16.shuffle 4 5 6 7 4 5 6 7 0 1 2 3 0 1 2 3
                          local.get 30
                          f32x4.mul
                          f32x4.add
                          f32x4.pmax
                          local.get 27
                          local.get 26
                          i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
                          local.get 28
                          f32x4.mul
                          local.get 27
                          local.get 26
                          i8x16.shuffle 4 5 6 7 4 5 6 7 0 1 2 3 0 1 2 3
                          local.get 30
                          f32x4.mul
                          f32x4.add
                          f32x4.pmax
                          f32x4.lt
                          local.tee 28
                          i64x2.extract_lane 0
                          local.get 28
                          i64x2.extend_low_i32x4_s
                          i64x2.extract_lane 1
                          i64.and
                          i32.wrap_i64
                          i32.const 1
                          i32.and
                          br_if 1 (;@10;)
                        end
                        local.get 4
                        local.get 2
                        i64.load align=4
                        local.tee 31
                        i64.store offset=72
                        local.get 4
                        local.get 31
                        i64.store offset=832
                        local.get 8
                        local.get 4
                        i32.const 72
                        i32.add
                        call $fn_325
                        drop
                        br 1 (;@9;)
                      end
                      block  ;; label = @10
                        local.get 4
                        f32.load offset=112
                        local.tee 17
                        local.get 27
                        local.get 4
                        v128.load64_zero offset=180 align=4
                        local.tee 28
                        f32x4.mul
                        local.get 27
                        local.get 13
                        local.get 4
                        v128.load offset=176
                        v128.load32_lane 1
                        local.tee 27
                        f32x4.mul
                        local.get 26
                        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                        f32x4.add
                        local.tee 30
                        local.get 26
                        local.get 28
                        f32x4.mul
                        local.get 26
                        local.get 27
                        f32x4.mul
                        local.get 26
                        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                        f32x4.add
                        local.tee 26
                        local.get 29
                        local.get 28
                        f32x4.mul
                        local.get 29
                        local.get 27
                        f32x4.mul
                        local.get 26
                        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                        f32x4.add
                        local.tee 29
                        f32x4.pmin
                        local.get 30
                        f32x4.pmin
                        local.get 26
                        local.get 29
                        f32x4.pmax
                        local.get 30
                        f32x4.pmax
                        f32x4.add
                        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
                        f32x4.mul
                        local.tee 27
                        f32x4.sub
                        local.tee 28
                        local.get 26
                        local.get 27
                        f32x4.sub
                        local.tee 26
                        local.get 4
                        i32.load offset=684
                        local.get 3
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.const 4
                        i32.sub
                        f32.load
                        local.tee 15
                        f32.const -0x1p+1 (;=-2;)
                        f32.mul
                        local.tee 18
                        f32x4.splat
                        local.get 29
                        local.get 27
                        f32x4.sub
                        local.tee 29
                        f32x4.mul
                        f32x4.add
                        f32x4.add
                        local.tee 27
                        local.get 27
                        f32x4.mul
                        local.tee 27
                        f32x4.extract_lane 1
                        local.get 27
                        f32x4.extract_lane 0
                        f32.add
                        f32.sqrt
                        f32.mul
                        v128.const i32x4 0x00000000 0x40800000 0x00000000 0x00000000
                        local.get 18
                        f32.const 0x1p+1 (;=2;)
                        f32.add
                        f32.abs
                        f32x4.replace_lane 0
                        local.get 17
                        local.get 28
                        local.get 28
                        f32x4.mul
                        local.tee 27
                        f32x4.extract_lane 1
                        local.get 27
                        f32x4.extract_lane 0
                        f32.add
                        local.tee 17
                        local.get 29
                        local.get 29
                        f32x4.mul
                        local.tee 29
                        f32x4.extract_lane 1
                        local.get 29
                        f32x4.extract_lane 0
                        f32.add
                        local.tee 18
                        local.get 17
                        local.get 18
                        f32.gt
                        select
                        local.tee 17
                        local.get 26
                        local.get 26
                        f32x4.mul
                        local.tee 26
                        f32x4.extract_lane 1
                        local.get 26
                        f32x4.extract_lane 0
                        f32.add
                        local.tee 18
                        local.get 17
                        local.get 18
                        f32.gt
                        select
                        f32.sqrt
                        f32.mul
                        f32.const -0x1p+0 (;=-1;)
                        f32.add
                        f32x4.splat
                        local.get 15
                        f32x4.replace_lane 1
                        local.tee 26
                        f32.const 0x1p+0 (;=1;)
                        f32x4.replace_lane 1
                        local.get 26
                        f32.const 0x0p+0 (;=0;)
                        f32x4.replace_lane 0
                        local.get 26
                        v128.const i32x4 0x00000000 0x3f800000 0x00000000 0x00000000
                        f32x4.gt
                        v128.bitselect
                        f32x4.mul
                        local.tee 26
                        f32x4.extract_lane 0
                        f32.add
                        local.get 26
                        f32x4.extract_lane 1
                        f32.div
                        f32.const 0x1p+20 (;=1.04858e+06;)
                        f32.gt
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 6
                        i32.const 4607
                        i32.gt_s
                        br_if 0 (;@10;)
                        local.get 4
                        local.get 5
                        i64.load offset=16 align=4
                        i64.store offset=728
                        local.get 4
                        local.get 5
                        v128.load align=4
                        v128.store offset=712 align=8
                        local.get 4
                        local.get 15
                        f32.const 0x1p+0 (;=1;)
                        local.get 15
                        local.get 15
                        f32.sub
                        local.tee 17
                        local.get 17
                        f32.eq
                        select
                        f32.const 0x1p+0 (;=1;)
                        local.get 15
                        f32.const 0x0p+0 (;=0;)
                        f32.gt
                        select
                        f32.store offset=736
                        local.get 4
                        i32.const 712
                        i32.add
                        f32.const 0x1p-1 (;=0.5;)
                        local.get 4
                        i32.const 768
                        i32.add
                        call $fn_1606
                        i32.eqz
                        if  ;; label = @11
                          local.get 4
                          local.get 2
                          i64.load align=4
                          local.tee 31
                          i64.store offset=64
                          local.get 4
                          local.get 31
                          i64.store offset=712
                          local.get 8
                          local.get 4
                          i32.const -64
                          i32.sub
                          call $fn_325
                          drop
                          local.get 4
                          i32.load offset=668
                          local.tee 2
                          br_if 3 (;@8;)
                          br 7 (;@4;)
                        end
                        local.get 4
                        i32.load offset=668
                        local.tee 3
                        local.get 3
                        i32.const 31
                        i32.shr_s
                        i32.const -1
                        i32.xor
                        i32.and
                        local.get 3
                        i32.const 1
                        i32.sub
                        local.tee 5
                        local.get 3
                        i32.const 3
                        i32.sub
                        local.tee 2
                        local.get 5
                        local.get 2
                        local.get 5
                        i32.lt_s
                        select
                        i32.sub
                        i32.le_u
                        br_if 9 (;@1;)
                        local.get 4
                        local.get 2
                        i32.store offset=668
                        local.get 4
                        i32.load offset=688
                        local.tee 5
                        i32.eqz
                        br_if 9 (;@1;)
                        local.get 4
                        local.get 5
                        i32.const 1
                        i32.sub
                        i32.store offset=688
                        block  ;; label = @11
                          local.get 4
                          i32.load offset=672
                          i32.const 1
                          i32.shr_u
                          local.get 2
                          i32.sub
                          i32.const 3
                          i32.ge_s
                          if  ;; label = @12
                            local.get 4
                            i32.load offset=664
                            local.set 3
                            br 1 (;@11;)
                          end
                          local.get 2
                          i32.const 536870909
                          i32.ge_s
                          if  ;; label = @12
                            call $fn_230
                            local.get 4
                            i32.load offset=668
                            i32.const 3
                            i32.add
                            local.set 3
                          end
                          local.get 4
                          i64.const 536870911
                          i64.store offset=720
                          local.get 4
                          i32.const 8
                          i32.store offset=712
                          local.get 4
                          i32.const 840
                          i32.add
                          local.get 4
                          i32.const 712
                          i32.add
                          local.get 3
                          f64.const 0x1.8p+0 (;=1.5;)
                          call $fn_220
                          local.get 4
                          i32.load offset=844
                          local.set 5
                          local.get 4
                          i32.load offset=840
                          local.set 3
                          block  ;; label = @12
                            local.get 4
                            i32.load offset=668
                            i32.const 3
                            i32.shl
                            local.tee 2
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 2
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 3
                            local.get 4
                            i32.load offset=664
                            local.get 2
                            memory.copy
                          end
                          local.get 4
                          i32.load8_u offset=672
                          i32.const 1
                          i32.and
                          if  ;; label = @12
                            local.get 4
                            i32.load offset=664
                            call $free_if_nonzero_208
                          end
                          local.get 4
                          local.get 3
                          i32.store offset=664
                          local.get 4
                          local.get 5
                          i32.const 2
                          i32.shr_u
                          i32.const 1
                          i32.or
                          i32.store offset=672
                          local.get 4
                          i32.load offset=668
                          local.set 2
                        end
                        local.get 4
                        local.get 2
                        i32.const 3
                        i32.add
                        i32.store offset=668
                        local.get 3
                        local.get 2
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 2
                        local.get 4
                        i64.load offset=796 align=4
                        i64.store align=4
                        local.get 2
                        local.get 4
                        i64.load offset=804 align=4
                        i64.store offset=8 align=4
                        local.get 2
                        local.get 4
                        i64.load offset=812 align=4
                        i64.store offset=16 align=4
                        block  ;; label = @11
                          local.get 4
                          i32.load offset=688
                          local.tee 2
                          local.get 4
                          i32.load offset=692
                          i32.const 1
                          i32.shr_u
                          i32.lt_s
                          if  ;; label = @12
                            local.get 4
                            i32.load offset=684
                            local.get 2
                            i32.const 2
                            i32.shl
                            i32.add
                            local.get 4
                            f32.load offset=820
                            f32.store
                            br 1 (;@11;)
                          end
                          local.get 2
                          i32.const 1073741823
                          i32.ge_u
                          if  ;; label = @12
                            call $fn_230
                            local.get 4
                            i32.load offset=688
                            local.set 2
                          end
                          local.get 4
                          i64.const 1073741823
                          i64.store offset=720
                          local.get 4
                          i32.const 4
                          i32.store offset=712
                          local.get 4
                          i32.const 840
                          i32.add
                          local.get 4
                          i32.const 712
                          i32.add
                          local.get 2
                          i32.const 1
                          i32.add
                          f64.const 0x1.8p+0 (;=1.5;)
                          call $fn_220
                          local.get 4
                          i32.load offset=688
                          i32.const 2
                          i32.shl
                          local.tee 2
                          local.get 4
                          i32.load offset=840
                          i32.add
                          local.get 4
                          f32.load offset=820
                          f32.store
                          local.get 4
                          i64.load offset=840
                          local.set 31
                          block  ;; label = @12
                            local.get 2
                            i32.eqz
                            local.tee 3
                            br_if 0 (;@12;)
                            local.get 3
                            br_if 0 (;@12;)
                            local.get 31
                            i32.wrap_i64
                            local.get 4
                            i32.load offset=684
                            local.get 2
                            memory.copy
                          end
                          local.get 4
                          i32.load8_u offset=692
                          i32.const 1
                          i32.and
                          if  ;; label = @12
                            local.get 4
                            i32.load offset=684
                            call $free_if_nonzero_208
                          end
                          local.get 4
                          local.get 31
                          i64.store32 offset=684
                          local.get 4
                          local.get 31
                          i64.const 33
                          i64.shr_u
                          i32.wrap_i64
                          i32.const 1
                          i32.or
                          i32.store offset=692
                          local.get 4
                          i32.load offset=688
                          local.set 2
                        end
                        local.get 4
                        local.get 2
                        i32.const 1
                        i32.add
                        i32.store offset=688
                        block  ;; label = @11
                          local.get 4
                          i32.load offset=672
                          i32.const 1
                          i32.shr_u
                          local.get 4
                          i32.load offset=668
                          local.tee 2
                          i32.sub
                          i32.const 3
                          i32.ge_s
                          if  ;; label = @12
                            local.get 4
                            i32.load offset=664
                            local.set 3
                            br 1 (;@11;)
                          end
                          local.get 2
                          i32.const 536870909
                          i32.ge_s
                          if  ;; label = @12
                            call $fn_230
                            local.get 4
                            i32.load offset=668
                            local.set 2
                          end
                          local.get 4
                          i64.const 536870911
                          i64.store offset=720
                          local.get 4
                          i32.const 8
                          i32.store offset=712
                          local.get 4
                          i32.const 840
                          i32.add
                          local.get 4
                          i32.const 712
                          i32.add
                          local.get 2
                          i32.const 3
                          i32.add
                          f64.const 0x1.8p+0 (;=1.5;)
                          call $fn_220
                          local.get 4
                          i32.load offset=844
                          local.set 5
                          local.get 4
                          i32.load offset=840
                          local.set 3
                          block  ;; label = @12
                            local.get 4
                            i32.load offset=668
                            i32.const 3
                            i32.shl
                            local.tee 2
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 2
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 3
                            local.get 4
                            i32.load offset=664
                            local.get 2
                            memory.copy
                          end
                          local.get 4
                          i32.load8_u offset=672
                          i32.const 1
                          i32.and
                          if  ;; label = @12
                            local.get 4
                            i32.load offset=664
                            call $free_if_nonzero_208
                          end
                          local.get 4
                          local.get 3
                          i32.store offset=664
                          local.get 4
                          local.get 5
                          i32.const 2
                          i32.shr_u
                          i32.const 1
                          i32.or
                          i32.store offset=672
                          local.get 4
                          i32.load offset=668
                          local.set 2
                        end
                        local.get 4
                        local.get 2
                        i32.const 3
                        i32.add
                        i32.store offset=668
                        local.get 3
                        local.get 2
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 2
                        local.get 4
                        i64.load offset=768
                        i64.store align=4
                        local.get 2
                        local.get 4
                        i64.load offset=776
                        i64.store offset=8 align=4
                        local.get 2
                        local.get 4
                        i64.load offset=784
                        i64.store offset=16 align=4
                        block  ;; label = @11
                          local.get 4
                          i32.load offset=688
                          local.tee 2
                          local.get 4
                          i32.load offset=692
                          i32.const 1
                          i32.shr_u
                          i32.lt_s
                          if  ;; label = @12
                            local.get 4
                            i32.load offset=684
                            local.get 2
                            i32.const 2
                            i32.shl
                            i32.add
                            local.get 4
                            f32.load offset=792
                            f32.store
                            br 1 (;@11;)
                          end
                          local.get 2
                          i32.const 1073741823
                          i32.ge_u
                          if  ;; label = @12
                            call $fn_230
                            local.get 4
                            i32.load offset=688
                            local.set 2
                          end
                          local.get 4
                          i64.const 1073741823
                          i64.store offset=720
                          local.get 4
                          i32.const 4
                          i32.store offset=712
                          local.get 4
                          i32.const 840
                          i32.add
                          local.get 4
                          i32.const 712
                          i32.add
                          local.get 2
                          i32.const 1
                          i32.add
                          f64.const 0x1.8p+0 (;=1.5;)
                          call $fn_220
                          local.get 4
                          i32.load offset=688
                          i32.const 2
                          i32.shl
                          local.tee 2
                          local.get 4
                          i32.load offset=840
                          i32.add
                          local.get 4
                          f32.load offset=792
                          f32.store
                          local.get 4
                          i64.load offset=840
                          local.set 31
                          block  ;; label = @12
                            local.get 2
                            i32.eqz
                            local.tee 3
                            br_if 0 (;@12;)
                            local.get 3
                            br_if 0 (;@12;)
                            local.get 31
                            i32.wrap_i64
                            local.get 4
                            i32.load offset=684
                            local.get 2
                            memory.copy
                          end
                          local.get 4
                          i32.load8_u offset=692
                          i32.const 1
                          i32.and
                          if  ;; label = @12
                            local.get 4
                            i32.load offset=684
                            call $free_if_nonzero_208
                          end
                          local.get 4
                          local.get 31
                          i64.store32 offset=684
                          local.get 4
                          local.get 31
                          i64.const 33
                          i64.shr_u
                          i32.wrap_i64
                          i32.const 1
                          i32.or
                          i32.store offset=692
                          local.get 4
                          i32.load offset=688
                          local.set 2
                        end
                        local.get 4
                        local.get 2
                        i32.const 1
                        i32.add
                        i32.store offset=688
                        local.get 6
                        i32.const 1
                        i32.add
                        local.set 6
                        local.get 4
                        i32.load offset=668
                        local.tee 2
                        br_if 2 (;@8;)
                        br 6 (;@4;)
                      end
                      local.get 4
                      local.get 11
                      i64.load align=4
                      local.tee 31
                      i64.store offset=760
                      local.get 4
                      local.get 2
                      i64.load align=4
                      local.tee 32
                      i64.store offset=752
                      local.get 4
                      local.get 31
                      i64.store offset=56
                      local.get 4
                      local.get 32
                      i64.store offset=48
                      local.get 8
                      local.get 4
                      i32.const 56
                      i32.add
                      local.get 4
                      i32.const 48
                      i32.add
                      local.get 15
                      call $fn_607
                    end
                    local.get 4
                    i32.load offset=668
                    local.tee 2
                    local.get 2
                    i32.const 31
                    i32.shr_s
                    i32.const -1
                    i32.xor
                    i32.and
                    local.get 2
                    i32.const 1
                    i32.sub
                    local.tee 3
                    local.get 2
                    i32.const 3
                    i32.sub
                    local.tee 2
                    local.get 3
                    local.get 2
                    local.get 3
                    i32.lt_s
                    select
                    i32.sub
                    i32.le_u
                    br_if 7 (;@1;)
                    local.get 4
                    local.get 2
                    i32.store offset=668
                    local.get 4
                    i32.load offset=688
                    local.tee 3
                    i32.eqz
                    br_if 7 (;@1;)
                    local.get 4
                    local.get 3
                    i32.const 1
                    i32.sub
                    i32.store offset=688
                    local.get 2
                    i32.eqz
                    br_if 4 (;@4;)
                  end
                  local.get 4
                  i32.load offset=664
                  local.get 2
                  i32.const 3
                  i32.shl
                  i32.add
                  local.set 2
                  local.get 4
                  i32.load offset=688
                  local.tee 3
                  br_if 0 (;@7;)
                end
                br 5 (;@1;)
              end
              block  ;; label = @6
                local.get 4
                i32.load offset=672
                i32.const 1
                i32.shr_u
                local.get 4
                i32.load offset=668
                local.tee 2
                i32.sub
                i32.const 4
                i32.ge_s
                if  ;; label = @7
                  local.get 4
                  i32.load offset=664
                  local.set 3
                  br 1 (;@6;)
                end
                local.get 2
                i32.const 536870908
                i32.ge_s
                if  ;; label = @7
                  call $fn_230
                  local.get 4
                  i32.load offset=668
                  local.set 2
                end
                local.get 4
                i64.const 536870911
                i64.store offset=776
                local.get 4
                i32.const 8
                i32.store offset=768
                local.get 4
                i32.const 712
                i32.add
                local.get 4
                i32.const 768
                i32.add
                local.get 2
                i32.const 4
                i32.add
                f64.const 0x1.8p+0 (;=1.5;)
                call $fn_220
                local.get 4
                i32.load offset=716
                local.set 5
                local.get 4
                i32.load offset=712
                local.set 3
                block  ;; label = @7
                  local.get 4
                  i32.load offset=668
                  i32.const 3
                  i32.shl
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 4
                  i32.load offset=664
                  local.get 2
                  memory.copy
                end
                local.get 4
                i32.load8_u offset=672
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 4
                  i32.load offset=664
                  call $free_if_nonzero_208
                end
                local.get 4
                local.get 3
                i32.store offset=664
                local.get 4
                local.get 5
                i32.const 2
                i32.shr_u
                i32.const 1
                i32.or
                i32.store offset=672
                local.get 4
                i32.load offset=668
                local.set 2
              end
              local.get 4
              local.get 2
              i32.const 4
              i32.add
              i32.store offset=668
              local.get 3
              local.get 2
              i32.const 3
              i32.shl
              i32.add
              local.tee 2
              local.get 6
              i64.load align=4
              i64.store align=4
              local.get 2
              local.get 7
              i64.load align=4
              i64.store offset=8 align=4
              local.get 2
              local.get 7
              i64.load offset=8 align=4
              i64.store offset=16 align=4
              local.get 2
              local.get 7
              i64.load offset=16 align=4
              i64.store offset=24 align=4
              i32.const 0
              local.set 6
              local.get 4
              i32.load offset=668
              local.tee 2
              i32.eqz
              br_if 1 (;@4;)
              loop  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      f32.load offset=160
                      local.get 4
                      f32.load offset=144
                      local.tee 21
                      local.get 4
                      i32.load offset=664
                      local.get 2
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 2
                      i32.const 4
                      i32.sub
                      f32.load
                      local.tee 24
                      f32.mul
                      local.get 4
                      f32.load offset=128
                      local.tee 14
                      local.get 2
                      i32.const 8
                      i32.sub
                      local.tee 3
                      f32.load
                      local.tee 20
                      f32.mul
                      f32.add
                      local.tee 18
                      local.get 21
                      local.get 2
                      i32.const 12
                      i32.sub
                      f32.load
                      local.tee 15
                      f32.mul
                      local.get 14
                      local.get 2
                      i32.const 16
                      i32.sub
                      local.tee 5
                      f32.load
                      local.tee 17
                      f32.mul
                      f32.add
                      local.tee 23
                      local.get 18
                      local.get 23
                      f32.gt
                      select
                      local.tee 19
                      local.get 21
                      local.get 2
                      i32.const 20
                      i32.sub
                      f32.load
                      local.tee 18
                      f32.mul
                      local.get 14
                      local.get 2
                      i32.const 24
                      i32.sub
                      local.tee 11
                      f32.load
                      local.tee 23
                      f32.mul
                      f32.add
                      local.tee 22
                      local.get 2
                      i32.const 28
                      i32.sub
                      f32.load
                      local.tee 16
                      local.get 21
                      f32.mul
                      local.get 2
                      i32.const 32
                      i32.sub
                      local.tee 2
                      f32.load
                      local.tee 21
                      local.get 14
                      f32.mul
                      f32.add
                      local.tee 14
                      local.get 14
                      local.get 22
                      f32.lt
                      select
                      local.tee 14
                      local.get 14
                      local.get 19
                      f32.lt
                      select
                      f32.lt
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 4
                      f32.load offset=164
                      local.get 4
                      f32.load offset=148
                      local.tee 14
                      local.get 24
                      f32.mul
                      local.get 4
                      f32.load offset=132
                      local.tee 19
                      local.get 20
                      f32.mul
                      f32.add
                      local.tee 22
                      local.get 14
                      local.get 15
                      f32.mul
                      local.get 19
                      local.get 17
                      f32.mul
                      f32.add
                      local.tee 25
                      local.get 22
                      local.get 25
                      f32.gt
                      select
                      local.tee 22
                      local.get 14
                      local.get 18
                      f32.mul
                      local.get 19
                      local.get 23
                      f32.mul
                      f32.add
                      local.tee 25
                      local.get 16
                      local.get 14
                      f32.mul
                      local.get 21
                      local.get 19
                      f32.mul
                      f32.add
                      local.tee 14
                      local.get 14
                      local.get 25
                      f32.lt
                      select
                      local.tee 14
                      local.get 14
                      local.get 22
                      f32.lt
                      select
                      f32.lt
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 4
                      f32.load offset=168
                      local.get 20
                      local.get 4
                      f32.load offset=136
                      local.tee 14
                      f32.mul
                      local.get 24
                      local.get 4
                      f32.load offset=152
                      local.tee 19
                      f32.mul
                      f32.add
                      local.tee 22
                      local.get 17
                      local.get 14
                      f32.mul
                      local.get 15
                      local.get 19
                      f32.mul
                      f32.add
                      local.tee 25
                      local.get 22
                      local.get 25
                      f32.gt
                      select
                      local.tee 22
                      local.get 23
                      local.get 14
                      f32.mul
                      local.get 18
                      local.get 19
                      f32.mul
                      f32.add
                      local.tee 25
                      local.get 21
                      local.get 14
                      f32.mul
                      local.get 16
                      local.get 19
                      f32.mul
                      f32.add
                      local.tee 14
                      local.get 14
                      local.get 25
                      f32.lt
                      select
                      local.tee 14
                      local.get 14
                      local.get 22
                      f32.lt
                      select
                      f32.lt
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 4
                      f32.load offset=172
                      local.get 20
                      local.get 4
                      f32.load offset=140
                      local.tee 14
                      f32.mul
                      local.get 24
                      local.get 4
                      f32.load offset=156
                      local.tee 19
                      f32.mul
                      f32.add
                      local.tee 22
                      local.get 17
                      local.get 14
                      f32.mul
                      local.get 15
                      local.get 19
                      f32.mul
                      f32.add
                      local.tee 25
                      local.get 22
                      local.get 25
                      f32.gt
                      select
                      local.tee 22
                      local.get 23
                      local.get 14
                      f32.mul
                      local.get 18
                      local.get 19
                      f32.mul
                      f32.add
                      local.tee 25
                      local.get 21
                      local.get 14
                      f32.mul
                      local.get 16
                      local.get 19
                      f32.mul
                      f32.add
                      local.tee 14
                      local.get 14
                      local.get 25
                      f32.lt
                      select
                      local.tee 14
                      local.get 14
                      local.get 22
                      f32.lt
                      select
                      f32.lt
                      br_if 1 (;@8;)
                    end
                    local.get 4
                    local.get 3
                    i64.load align=4
                    local.tee 31
                    i64.store offset=104
                    local.get 4
                    local.get 31
                    i64.store offset=832
                    local.get 8
                    local.get 4
                    i32.const 104
                    i32.add
                    call $fn_325
                    drop
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 4
                    f32.load offset=112
                    local.tee 14
                    local.get 14
                    f32.mul
                    f32.const 0x1.2p-1 (;=0.5625;)
                    f32.mul
                    local.get 23
                    local.get 17
                    local.get 17
                    f32.add
                    f32.sub
                    local.get 20
                    f32.add
                    local.tee 20
                    local.get 4
                    f32.load offset=176
                    local.tee 14
                    f32.mul
                    local.get 18
                    local.get 15
                    local.get 15
                    f32.add
                    f32.sub
                    local.get 24
                    f32.add
                    local.tee 24
                    local.get 4
                    f32.load offset=184
                    local.tee 19
                    f32.mul
                    f32.add
                    local.tee 22
                    local.get 22
                    f32.mul
                    local.get 20
                    local.get 4
                    f32.load offset=180
                    local.tee 20
                    f32.mul
                    local.get 24
                    local.get 4
                    f32.load offset=188
                    local.tee 24
                    f32.mul
                    f32.add
                    local.tee 22
                    local.get 22
                    f32.mul
                    f32.add
                    local.tee 22
                    local.get 21
                    local.get 23
                    local.get 23
                    f32.add
                    f32.sub
                    local.get 17
                    f32.add
                    local.tee 17
                    local.get 14
                    f32.mul
                    local.get 16
                    local.get 18
                    local.get 18
                    f32.add
                    f32.sub
                    local.get 15
                    f32.add
                    local.tee 15
                    local.get 19
                    f32.mul
                    f32.add
                    local.tee 18
                    local.get 18
                    f32.mul
                    local.get 17
                    local.get 20
                    f32.mul
                    local.get 15
                    local.get 24
                    f32.mul
                    f32.add
                    local.tee 15
                    local.get 15
                    f32.mul
                    f32.add
                    local.tee 15
                    local.get 15
                    local.get 22
                    f32.lt
                    select
                    f32.mul
                    f32.const 0x1p+40 (;=1.09951e+12;)
                    f32.gt
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 6
                    i32.const 4607
                    i32.gt_s
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 4
                    i32.const 768
                    i32.add
                    call $fn_1870
                    local.get 4
                    i32.load offset=668
                    local.tee 3
                    local.get 3
                    i32.const 31
                    i32.shr_s
                    i32.const -1
                    i32.xor
                    i32.and
                    local.get 3
                    i32.const 1
                    i32.sub
                    local.tee 5
                    local.get 3
                    i32.const 4
                    i32.sub
                    local.tee 2
                    local.get 5
                    local.get 2
                    local.get 5
                    i32.lt_s
                    select
                    i32.sub
                    i32.le_u
                    br_if 7 (;@1;)
                    local.get 4
                    i32.load offset=672
                    local.set 5
                    local.get 4
                    local.get 2
                    i32.store offset=668
                    block  ;; label = @9
                      local.get 5
                      i32.const 1
                      i32.shr_u
                      local.get 2
                      i32.sub
                      i32.const 4
                      i32.ge_s
                      if  ;; label = @10
                        local.get 4
                        i32.load offset=664
                        local.set 3
                        br 1 (;@9;)
                      end
                      local.get 3
                      i32.const 536870916
                      i32.sub
                      i32.const -4
                      i32.ge_s
                      if  ;; label = @10
                        call $fn_230
                        local.get 4
                        i32.load offset=668
                        i32.const 4
                        i32.add
                        local.set 3
                      end
                      local.get 4
                      i64.const 536870911
                      i64.store offset=720
                      local.get 4
                      i32.const 8
                      i32.store offset=712
                      local.get 4
                      i32.const 840
                      i32.add
                      local.get 4
                      i32.const 712
                      i32.add
                      local.get 3
                      f64.const 0x1.8p+0 (;=1.5;)
                      call $fn_220
                      local.get 4
                      i32.load offset=844
                      local.set 5
                      local.get 4
                      i32.load offset=840
                      local.set 3
                      block  ;; label = @10
                        local.get 4
                        i32.load offset=668
                        i32.const 3
                        i32.shl
                        local.tee 2
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 2
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 3
                        local.get 4
                        i32.load offset=664
                        local.get 2
                        memory.copy
                      end
                      local.get 4
                      i32.load8_u offset=672
                      i32.const 1
                      i32.and
                      if  ;; label = @10
                        local.get 4
                        i32.load offset=664
                        call $free_if_nonzero_208
                      end
                      local.get 4
                      local.get 3
                      i32.store offset=664
                      local.get 4
                      local.get 5
                      i32.const 2
                      i32.shr_u
                      i32.const 1
                      i32.or
                      i32.store offset=672
                      local.get 4
                      i32.load offset=668
                      local.set 2
                    end
                    local.get 4
                    local.get 2
                    i32.const 4
                    i32.add
                    i32.store offset=668
                    local.get 3
                    local.get 2
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 2
                    local.get 4
                    i64.load offset=792
                    i64.store align=4
                    local.get 2
                    local.get 4
                    i64.load offset=800
                    i64.store offset=8 align=4
                    local.get 2
                    local.get 4
                    i64.load offset=808
                    i64.store offset=16 align=4
                    local.get 2
                    local.get 4
                    i64.load offset=816
                    i64.store offset=24 align=4
                    block  ;; label = @9
                      local.get 4
                      i32.load offset=672
                      i32.const 1
                      i32.shr_u
                      local.get 4
                      i32.load offset=668
                      local.tee 2
                      i32.sub
                      i32.const 4
                      i32.ge_s
                      if  ;; label = @10
                        local.get 4
                        i32.load offset=664
                        local.set 3
                        br 1 (;@9;)
                      end
                      local.get 2
                      i32.const 536870908
                      i32.ge_s
                      if  ;; label = @10
                        call $fn_230
                        local.get 4
                        i32.load offset=668
                        local.set 2
                      end
                      local.get 4
                      i64.const 536870911
                      i64.store offset=720
                      local.get 4
                      i32.const 8
                      i32.store offset=712
                      local.get 4
                      i32.const 840
                      i32.add
                      local.get 4
                      i32.const 712
                      i32.add
                      local.get 2
                      i32.const 4
                      i32.add
                      f64.const 0x1.8p+0 (;=1.5;)
                      call $fn_220
                      local.get 4
                      i32.load offset=844
                      local.set 5
                      local.get 4
                      i32.load offset=840
                      local.set 3
                      block  ;; label = @10
                        local.get 4
                        i32.load offset=668
                        i32.const 3
                        i32.shl
                        local.tee 2
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 2
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 3
                        local.get 4
                        i32.load offset=664
                        local.get 2
                        memory.copy
                      end
                      local.get 4
                      i32.load8_u offset=672
                      i32.const 1
                      i32.and
                      if  ;; label = @10
                        local.get 4
                        i32.load offset=664
                        call $free_if_nonzero_208
                      end
                      local.get 4
                      local.get 3
                      i32.store offset=664
                      local.get 4
                      local.get 5
                      i32.const 2
                      i32.shr_u
                      i32.const 1
                      i32.or
                      i32.store offset=672
                      local.get 4
                      i32.load offset=668
                      local.set 2
                    end
                    local.get 4
                    local.get 2
                    i32.const 4
                    i32.add
                    i32.store offset=668
                    local.get 3
                    local.get 2
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 2
                    local.get 4
                    i64.load offset=768
                    i64.store align=4
                    local.get 2
                    local.get 4
                    i64.load offset=776
                    i64.store offset=8 align=4
                    local.get 2
                    local.get 4
                    i64.load offset=784
                    i64.store offset=16 align=4
                    local.get 2
                    local.get 4
                    i64.load offset=792
                    i64.store offset=24 align=4
                    local.get 6
                    i32.const 1
                    i32.add
                    local.set 6
                    local.get 4
                    i32.load offset=668
                    local.tee 2
                    br_if 2 (;@6;)
                    br 4 (;@4;)
                  end
                  local.get 4
                  local.get 11
                  i64.load align=4
                  local.tee 31
                  i64.store offset=760
                  local.get 4
                  local.get 5
                  i64.load align=4
                  local.tee 32
                  i64.store offset=752
                  local.get 4
                  local.get 3
                  i64.load align=4
                  local.tee 33
                  i64.store offset=744
                  local.get 4
                  local.get 31
                  i64.store offset=96
                  local.get 4
                  local.get 32
                  i64.store offset=88
                  local.get 4
                  local.get 33
                  i64.store offset=80
                  local.get 8
                  local.get 4
                  i32.const 96
                  i32.add
                  local.get 4
                  i32.const 88
                  i32.add
                  local.get 4
                  i32.const 80
                  i32.add
                  call $fn_870
                end
                local.get 4
                i32.load offset=668
                local.tee 2
                local.get 2
                i32.const 31
                i32.shr_s
                i32.const -1
                i32.xor
                i32.and
                local.get 2
                i32.const 1
                i32.sub
                local.tee 3
                local.get 2
                i32.const 4
                i32.sub
                local.tee 2
                local.get 3
                local.get 2
                local.get 3
                i32.lt_s
                select
                i32.sub
                i32.le_u
                br_if 5 (;@1;)
                local.get 4
                local.get 2
                i32.store offset=668
                local.get 2
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 8
            call $fn_725
          end
          i32.const 1
          local.set 2
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 9
                    i32.load8_u
                    local.tee 3
                    br_table 2 (;@6;) 2 (;@6;) 3 (;@5;) 3 (;@5;) 1 (;@7;) 0 (;@8;) 7 (;@1;)
                  end
                  i32.const 0
                  local.set 2
                  br 1 (;@6;)
                end
                i32.const 3
                local.set 2
              end
              local.get 7
              local.get 2
              i32.const 3
              i32.shl
              i32.add
              br 1 (;@4;)
            end
            local.get 10
            i32.const 4
            i32.const 0
            local.get 3
            i32.const 3
            i32.eq
            select
            i32.add
            local.set 10
            local.get 7
            i32.const 16
            i32.add
          end
          local.set 7
          local.get 9
          i32.const 1
          i32.add
          local.tee 9
          local.get 12
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      local.get 1
      i32.load8_u offset=4
      i32.store8 offset=580
      local.get 0
      local.get 8
      i32.const 0
      call $fn_391
      local.get 4
      i32.load8_u offset=692
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 4
        i32.load offset=684
        call $free_if_nonzero_208
      end
      local.get 4
      i32.load8_u offset=672
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 4
        i32.load offset=664
        call $free_if_nonzero_208
      end
      local.get 8
      call $fn_345
      drop
      local.get 4
      i32.const 848
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 6304
  ;; Public source: (anonymous namespace)::CircularRRectEffect::onIsEqual(GrFragmentProcessor const&) const | src/gpu/ganesh/effects/GrRRectEffect.cpp | match: exact
  ;; Initial table slot: 7759, 7768
  (func $fn_6304 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=96
      local.get 1
      i32.load offset=96
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=44
      local.get 1
      f32.load offset=44
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=48
      local.get 1
      f32.load offset=48
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=52
      local.get 1
      f32.load offset=52
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=56
      local.get 1
      f32.load offset=56
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=60
      local.get 1
      f32.load offset=60
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=64
      local.get 1
      f32.load offset=64
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=68
      local.get 1
      f32.load offset=68
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=72
      local.get 1
      f32.load offset=72
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=76
      local.get 1
      f32.load offset=76
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=80
      local.get 1
      f32.load offset=80
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=84
      local.get 1
      f32.load offset=84
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=88
      local.get 1
      f32.load offset=88
      f32.ne
      br_if 0 (;@1;)
      i32.const 1
      local.set 2
    end
    local.get 2)
  ;; Function 6305
  ;; Public source: (anonymous namespace)::EllipticalRRectEffect::Make(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, GrClipEdgeType, SkRRect const&) | src/gpu/ganesh/effects/GrRRectEffect.cpp | match: exact
  (func $fn_6305 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    i32.const 1
    local.set 6
    block  ;; label = @1
      local.get 2
      i32.const -3
      i32.and
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 1
        local.set 4
        br 1 (;@1;)
      end
      i32.const 100
      call $fn_357
      local.set 4
      local.get 1
      if  ;; label = @2
        local.get 1
        i32.load offset=32
        i32.const 1
        i32.and
        local.set 6
      end
      local.get 4
      i32.const 20
      i32.store offset=4
      local.get 4
      i32.const 0
      i32.store8 offset=40
      local.get 4
      i32.const 0
      i32.store offset=36
      local.get 4
      local.get 6
      i32.store offset=32
      local.get 4
      i32.const 0
      i32.store offset=28
      local.get 4
      i64.const 17179869184
      i64.store offset=20 align=4
      local.get 4
      local.get 4
      i32.const 8
      i32.add
      i32.store offset=16
      local.get 4
      i32.const 1842220
      i32.store
      local.get 4
      local.get 3
      v128.load align=4
      v128.store offset=44 align=4
      local.get 4
      local.get 3
      v128.load offset=16 align=4
      v128.store offset=60 align=4
      local.get 4
      local.get 3
      v128.load offset=32 align=4
      v128.store offset=76 align=4
      local.get 4
      local.get 3
      i32.load offset=48
      i32.store offset=92
      local.get 4
      local.get 2
      i32.store offset=96
      local.get 5
      i32.const 0
      i32.store8 offset=12
      i32.const 1
      local.set 7
      local.get 5
      i32.const 1
      i32.store offset=8
      local.get 5
      local.get 5
      i64.load offset=8 align=4
      i64.store
      local.get 4
      local.get 1
      local.get 5
      call $fn_465
    end
    local.get 0
    local.get 4
    i32.store offset=4
    local.get 0
    local.get 7
    i32.store8
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6306
  ;; Public source: GrRRectEffect::Make(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, GrClipEdgeType, SkRRect const&, GrShaderCaps const&) | src/gpu/ganesh/effects/GrRRectEffect.cpp | match: close
  (func $fn_6306 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 i64 v128 v128 v128)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.load offset=48
                  local.tee 8
                  i32.const 1
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;) 3 (;@4;) 3 (;@4;) 4 (;@3;)
                end
                local.get 6
                local.get 3
                v128.load align=4
                v128.store offset=8 align=8
                local.get 0
                local.get 1
                local.get 2
                local.get 6
                i32.const 8
                i32.add
                call $fn_2207
                i32.store offset=4
                local.get 0
                i32.const 1
                i32.store8
                br 4 (;@2;)
              end
              global.get 0
              i32.const 48
              i32.sub
              local.tee 5
              global.set 0
              local.get 3
              f32.load offset=8
              local.get 3
              f32.load
              local.tee 11
              f32.sub
              local.tee 13
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              local.set 10
              block  ;; label = @6
                local.get 13
                local.get 3
                f32.load offset=12
                local.get 3
                f32.load offset=4
                local.tee 13
                f32.sub
                local.tee 12
                f32.sub
                f32.abs
                f32.const 0x1p-12 (;=0.000244141;)
                f32.le
                if  ;; label = @7
                  local.get 5
                  local.get 13
                  local.get 10
                  f32.add
                  f32.store offset=44
                  local.get 5
                  local.get 11
                  local.get 10
                  f32.add
                  f32.store offset=40
                  local.get 5
                  local.get 5
                  i64.load offset=40 align=4
                  i64.store offset=16
                  global.get 0
                  i32.const -64
                  i32.add
                  local.tee 3
                  global.set 0
                  block  ;; label = @8
                    block (result i32)  ;; label = @9
                      local.get 2
                      i32.const -2
                      i32.and
                      local.tee 7
                      i32.const 2
                      i32.eq
                      if  ;; label = @10
                        i32.const 0
                        local.get 10
                        f32.const 0x1p-1 (;=0.5;)
                        f32.lt
                        br_if 1 (;@9;)
                        drop
                      end
                      block  ;; label = @10
                        i32.const 1868520
                        i32.atomic.load8_u
                        i32.const 1
                        i32.and
                        br_if 0 (;@10;)
                        i32.const 1868520
                        call $fn_215
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 3
                        i32.const 0
                        i32.store8 offset=14
                        local.get 3
                        i32.const 0
                        i32.store8 offset=23
                        local.get 3
                        i32.const 0
                        i32.store16 offset=12
                        local.get 3
                        i32.const 0
                        i32.store8 offset=39
                        local.get 3
                        i64.const 0
                        i64.store offset=15 align=1
                        local.get 3
                        local.get 3
                        i32.load offset=19 align=1
                        i32.store offset=32 align=1
                        local.get 3
                        i32.const 0
                        i32.store16 offset=37 align=1
                        local.get 3
                        i32.const 0
                        i32.store8 offset=24
                        local.get 3
                        local.get 3
                        i64.load offset=12 align=2
                        i64.store offset=25 align=1
                        local.get 3
                        i64.const 0
                        i64.store offset=40
                        local.get 3
                        i32.const 1
                        i32.store8 offset=36
                        local.get 3
                        i32.const 56
                        i32.add
                        local.get 3
                        i32.const 52
                        i32.add
                        i32.const 21770
                        call $fn_236
                        local.tee 4
                        local.get 3
                        i32.const 24
                        i32.add
                        call $fn_460
                        local.get 4
                        call $fn_209
                        drop
                        local.get 3
                        i32.load offset=56
                        local.tee 8
                        i32.eqz
                        br_if 9 (;@1;)
                        local.get 3
                        i32.const 0
                        i32.store offset=56
                        local.get 3
                        i32.const 60
                        i32.add
                        call $fn_209
                        drop
                        block  ;; label = @11
                          local.get 3
                          i32.load offset=56
                          local.tee 4
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 4
                          i32.const -1
                          i32.atomic.rmw.add offset=4
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 4
                          local.get 4
                          i32.load
                          i32.load offset=8
                          call_indirect (type 0)
                        end
                        i32.const 1868516
                        local.get 8
                        i32.store
                        i32.const 1868520
                        i32.const 257
                        i32.store16 align=1
                      end
                      local.get 5
                      f32.load offset=20
                      local.set 11
                      local.get 5
                      f32.load offset=16
                      local.set 13
                      i32.const 1868516
                      i32.load
                      local.tee 4
                      call $fn_361
                      local.get 4
                      i32.load offset=40
                      local.get 4
                      i32.load offset=36
                      i32.sub
                      i32.const 24
                      i32.div_s
                      i32.add
                      call $fn_432
                      local.get 4
                      i32.const 1
                      i32.atomic.rmw.add offset=4
                      drop
                      local.get 3
                      local.get 4
                      i32.store offset=24
                      f32.const 0x1p+0 (;=1;)
                      local.get 10
                      f32.const -0x1p-1 (;=-0.5;)
                      f32.add
                      local.tee 12
                      f32.const 0x1.0624dep-10 (;=0.001;)
                      local.get 12
                      f32.const 0x1.0624dep-10 (;=0.001;)
                      f32.gt
                      select
                      local.get 10
                      f32.const 0x1p-1 (;=0.5;)
                      f32.add
                      local.get 7
                      i32.const 2
                      i32.eq
                      select
                      local.tee 10
                      f32.div
                      local.set 12
                      local.get 3
                      i32.const 24
                      i32.add
                      i32.const 61226
                      i32.const 1
                      call $fn_447
                      local.set 4
                      block  ;; label = @10
                        local.get 3
                        i32.load offset=24
                        local.tee 7
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 7
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 7
                        local.get 7
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                      end
                      local.get 4
                      i32.load offset=52
                      local.get 4
                      i32.const 72
                      i32.add
                      i32.add
                      i32.const 1
                      i32.store8
                      local.get 4
                      local.get 12
                      f32.store offset=88 align=1
                      local.get 4
                      local.get 10
                      f32.store offset=84 align=1
                      local.get 4
                      local.get 11
                      f32.store offset=80 align=1
                      local.get 4
                      local.get 13
                      f32.store offset=76 align=1
                      local.get 4
                      local.get 2
                      i32.store offset=72 align=1
                      local.get 1
                      local.get 4
                      i32.const 13
                      i32.const 0
                      call $fn_766
                      local.set 1
                      i32.const 1
                    end
                    local.set 2
                    local.get 0
                    local.get 1
                    i32.store offset=4
                    local.get 0
                    local.get 2
                    i32.store8
                    local.get 3
                    i32.const -64
                    i32.sub
                    global.set 0
                    br 0 (;@8;)
                  end
                  br 1 (;@6;)
                end
                local.get 5
                local.get 10
                f32.store offset=24
                local.get 5
                local.get 11
                local.get 10
                f32.add
                f32.store offset=32
                local.get 5
                local.get 12
                f32.const 0x1p-1 (;=0.5;)
                f32.mul
                local.tee 10
                f32.store offset=28
                local.get 5
                local.get 13
                local.get 10
                f32.add
                f32.store offset=36
                local.get 5
                local.get 5
                i64.load offset=24 align=4
                i64.store
                local.get 5
                local.get 5
                i64.load offset=32 align=4
                i64.store offset=8
                global.get 0
                i32.const -64
                i32.add
                local.tee 3
                global.set 0
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    i32.load8_u
                    local.tee 7
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      local.set 8
                      local.get 5
                      f32.load
                      local.tee 10
                      f32.const 0x1p-1 (;=0.5;)
                      f32.lt
                      br_if 1 (;@8;)
                      local.get 5
                      f32.load offset=4
                      local.tee 11
                      f32.const 0x1p-1 (;=0.5;)
                      f32.lt
                      br_if 1 (;@8;)
                      local.get 11
                      local.get 10
                      f32.const 0x1.fep+7 (;=255;)
                      f32.mul
                      f32.gt
                      br_if 1 (;@8;)
                      local.get 10
                      local.get 11
                      f32.const 0x1.fep+7 (;=255;)
                      f32.mul
                      f32.gt
                      br_if 1 (;@8;)
                      local.get 10
                      f32.const 0x1p+14 (;=16384;)
                      f32.gt
                      br_if 1 (;@8;)
                      local.get 11
                      f32.const 0x1p+14 (;=16384;)
                      f32.gt
                      br_if 1 (;@8;)
                    end
                    block  ;; label = @9
                      i32.const 1868528
                      i32.atomic.load8_u
                      i32.const 1
                      i32.and
                      br_if 0 (;@9;)
                      i32.const 1868528
                      call $fn_215
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const 0
                      i32.store8 offset=14
                      local.get 3
                      i32.const 0
                      i32.store8 offset=23
                      local.get 3
                      i32.const 0
                      i32.store16 offset=12
                      local.get 3
                      i32.const 0
                      i32.store8 offset=39
                      local.get 3
                      i64.const 0
                      i64.store offset=15 align=1
                      local.get 3
                      local.get 3
                      i32.load offset=19 align=1
                      i32.store offset=32 align=1
                      local.get 3
                      i32.const 0
                      i32.store16 offset=37 align=1
                      local.get 3
                      i32.const 0
                      i32.store8 offset=24
                      local.get 3
                      local.get 3
                      i64.load offset=12 align=2
                      i64.store offset=25 align=1
                      local.get 3
                      i64.const 0
                      i64.store offset=40
                      local.get 3
                      i32.const 1
                      i32.store8 offset=36
                      local.get 3
                      i32.const 56
                      i32.add
                      local.get 3
                      i32.const 52
                      i32.add
                      i32.const 15554
                      call $fn_236
                      local.tee 4
                      local.get 3
                      i32.const 24
                      i32.add
                      call $fn_460
                      local.get 4
                      call $fn_209
                      drop
                      local.get 3
                      i32.load offset=56
                      local.tee 8
                      i32.eqz
                      br_if 8 (;@1;)
                      local.get 3
                      i32.const 0
                      i32.store offset=56
                      local.get 3
                      i32.const 60
                      i32.add
                      call $fn_209
                      drop
                      block  ;; label = @10
                        local.get 3
                        i32.load offset=56
                        local.tee 4
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 4
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 4
                        local.get 4
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                      end
                      i32.const 1868524
                      local.get 8
                      i32.store
                      i32.const 1868528
                      i32.const 257
                      i32.store16 align=1
                    end
                    local.get 5
                    f32.load
                    local.set 10
                    block (result f32)  ;; label = @9
                      local.get 7
                      i32.eqz
                      if  ;; label = @10
                        local.get 5
                        f32.load offset=4
                        local.tee 11
                        local.get 10
                        f32.lt
                        if  ;; label = @11
                          f32.const 0x1p+0 (;=1;)
                          local.set 13
                          local.get 10
                          local.get 10
                          f32.mul
                          local.get 11
                          local.get 11
                          f32.mul
                          f32.div
                          local.set 12
                          f32.const 0x1p+0 (;=1;)
                          local.get 10
                          f32.div
                          br 2 (;@9;)
                        end
                        f32.const 0x1p+0 (;=1;)
                        local.set 12
                        local.get 11
                        local.get 11
                        f32.mul
                        local.get 10
                        local.get 10
                        f32.mul
                        f32.div
                        local.set 13
                        f32.const 0x1p+0 (;=1;)
                        local.get 11
                        local.tee 10
                        f32.div
                        br 1 (;@9;)
                      end
                      local.get 10
                      local.get 10
                      f32.mul
                      local.set 11
                      f32.const 0x1p+0 (;=1;)
                      local.set 10
                      f32.const 0x1p+0 (;=1;)
                      local.get 11
                      f32.div
                      local.set 13
                      f32.const 0x1p+0 (;=1;)
                      local.get 5
                      f32.load offset=4
                      local.tee 11
                      local.get 11
                      f32.mul
                      f32.div
                      local.set 12
                      f32.const 0x1p+0 (;=1;)
                    end
                    local.set 11
                    local.get 7
                    i32.const 1
                    i32.xor
                    local.set 9
                    local.get 5
                    f32.load offset=12
                    local.set 14
                    local.get 5
                    f32.load offset=8
                    local.set 15
                    i32.const 1
                    local.set 8
                    i32.const 1868524
                    i32.load
                    local.tee 4
                    call $fn_361
                    local.get 4
                    i32.load offset=40
                    local.get 4
                    i32.load offset=36
                    i32.sub
                    i32.const 24
                    i32.div_s
                    i32.add
                    call $fn_432
                    local.get 4
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                    local.get 3
                    local.get 4
                    i32.store offset=24
                    local.get 3
                    i32.const 24
                    i32.add
                    i32.const 59006
                    i32.const 1
                    call $fn_447
                    local.set 4
                    block  ;; label = @9
                      local.get 3
                      i32.load offset=24
                      local.tee 7
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 7
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 7
                      local.get 7
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                    end
                    local.get 4
                    i32.load offset=52
                    local.get 4
                    i32.const 72
                    i32.add
                    i32.add
                    local.tee 7
                    i32.const 1
                    i32.store8
                    local.get 4
                    local.get 2
                    i32.store offset=72 align=1
                    local.get 7
                    i32.const 1
                    i32.store8 offset=1
                    local.get 4
                    local.get 11
                    f32.store offset=100 align=1
                    local.get 4
                    local.get 10
                    f32.store offset=96 align=1
                    local.get 4
                    local.get 12
                    f32.store offset=92 align=1
                    local.get 4
                    local.get 13
                    f32.store offset=88 align=1
                    local.get 4
                    local.get 14
                    f32.store offset=84 align=1
                    local.get 4
                    local.get 15
                    f32.store offset=80 align=1
                    local.get 4
                    local.get 9
                    i32.store offset=76 align=1
                    local.get 4
                    local.get 1
                    i32.const 13
                    i32.const 0
                    call $fn_766
                    local.set 1
                  end
                  local.get 0
                  local.get 1
                  i32.store offset=4
                  local.get 0
                  local.get 8
                  i32.store8
                  local.get 3
                  i32.const -64
                  i32.sub
                  global.set 0
                  br 0 (;@7;)
                end
              end
              local.get 5
              i32.const 48
              i32.add
              global.set 0
              br 3 (;@2;)
            end
            block  ;; label = @5
              local.get 3
              f32.load offset=16
              local.tee 10
              f32.const 0x1p-1 (;=0.5;)
              f32.lt
              i32.eqz
              if  ;; label = @6
                local.get 3
                f32.load offset=20
                local.tee 11
                f32.const 0x1p-1 (;=0.5;)
                f32.lt
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 6
              local.get 3
              v128.load align=4
              v128.store offset=24 align=8
              local.get 0
              local.get 1
              local.get 2
              local.get 6
              i32.const 24
              i32.add
              call $fn_2207
              i32.store offset=4
              local.get 0
              i32.const 1
              i32.store8
              br 3 (;@2;)
            end
            local.get 10
            local.get 11
            f32.sub
            f32.abs
            f32.const 0x1p-12 (;=0.000244141;)
            f32.le
            if  ;; label = @5
              global.get 0
              i32.const 16
              i32.sub
              local.tee 5
              global.set 0
              i32.const 1
              local.set 8
              block  ;; label = @6
                local.get 2
                i32.const -3
                i32.and
                i32.const 1
                i32.ne
                if  ;; label = @7
                  local.get 1
                  local.set 4
                  br 1 (;@6;)
                end
                i32.const 104
                call $fn_357
                local.set 4
                local.get 1
                if  ;; label = @7
                  local.get 1
                  i32.load offset=32
                  i32.const 1
                  i32.and
                  local.set 8
                end
                local.get 4
                i32.const 7
                i32.store offset=4
                local.get 4
                i32.const 0
                i32.store8 offset=40
                local.get 4
                i32.const 0
                i32.store offset=36
                local.get 4
                local.get 8
                i32.store offset=32
                local.get 4
                i32.const 0
                i32.store offset=28
                local.get 4
                i64.const 17179869184
                i64.store offset=20 align=4
                local.get 4
                local.get 4
                i32.const 8
                i32.add
                i32.store offset=16
                local.get 4
                i32.const 1842156
                i32.store
                local.get 3
                i32.load offset=48
                local.set 7
                local.get 3
                v128.load offset=32 align=4
                local.set 18
                local.get 3
                v128.load offset=16 align=4
                local.set 19
                local.get 3
                v128.load align=4
                local.set 20
                local.get 4
                i32.const 15
                i32.store offset=100
                local.get 4
                local.get 2
                i32.store offset=96
                local.get 4
                local.get 20
                v128.store offset=44 align=4
                local.get 4
                local.get 19
                v128.store offset=60 align=4
                local.get 4
                local.get 18
                v128.store offset=76 align=4
                local.get 4
                local.get 7
                i32.store offset=92
                local.get 5
                i32.const 0
                i32.store8 offset=12
                i32.const 1
                local.set 7
                local.get 5
                i32.const 1
                i32.store offset=8
                local.get 5
                local.get 5
                i64.load offset=8 align=4
                i64.store
                local.get 4
                local.get 1
                local.get 5
                call $fn_465
              end
              local.get 0
              local.get 4
              i32.store offset=4
              local.get 0
              local.get 7
              i32.store8
              local.get 5
              i32.const 16
              i32.add
              global.set 0
              br 3 (;@2;)
            end
            local.get 0
            local.get 1
            local.get 2
            local.get 3
            call $fn_6305
            br 2 (;@2;)
          end
          local.get 6
          local.get 3
          i64.load offset=16 align=4
          local.tee 17
          i64.store offset=128
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 17
                      i32.wrap_i64
                      f32.reinterpret_i32
                      local.tee 13
                      f32.const 0x0p+0 (;=0;)
                      f32.eq
                      local.tee 4
                      local.get 17
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      f32.reinterpret_i32
                      local.tee 14
                      f32.const 0x0p+0 (;=0;)
                      f32.ne
                      i32.eq
                      br_if 0 (;@9;)
                      block (result i32)  ;; label = @10
                        local.get 4
                        if (result i32)  ;; label = @11
                          i32.const 1
                        else
                          local.get 13
                          f32.const 0x1p-1 (;=0.5;)
                          f32.lt
                          local.get 14
                          f32.const 0x1p-1 (;=0.5;)
                          f32.lt
                          i32.or
                          if  ;; label = @12
                            local.get 6
                            i64.const 0
                            i64.store offset=128
                            i32.const 1
                            local.set 4
                            i32.const 1
                            br 2 (;@10;)
                          end
                          local.get 13
                          local.get 14
                          f32.ne
                          br_if 6 (;@5;)
                          i32.const 1
                          local.set 5
                          local.get 13
                          local.set 10
                          i32.const 0
                        end
                        local.set 4
                        i32.const 0
                      end
                      local.set 7
                      local.get 6
                      local.get 3
                      i64.load offset=24 align=4
                      local.tee 17
                      i64.store offset=136
                      local.get 17
                      i32.wrap_i64
                      f32.reinterpret_i32
                      local.tee 11
                      f32.const 0x0p+0 (;=0;)
                      f32.eq
                      local.tee 9
                      local.get 17
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      f32.reinterpret_i32
                      local.tee 12
                      f32.const 0x0p+0 (;=0;)
                      f32.ne
                      i32.eq
                      br_if 0 (;@9;)
                      block  ;; label = @10
                        local.get 9
                        br_if 0 (;@10;)
                        block  ;; label = @11
                          local.get 11
                          f32.const 0x1p-1 (;=0.5;)
                          f32.lt
                          br_if 0 (;@11;)
                          local.get 12
                          f32.const 0x1p-1 (;=0.5;)
                          f32.lt
                          br_if 0 (;@11;)
                          local.get 11
                          local.get 12
                          f32.ne
                          br_if 6 (;@5;)
                          local.get 4
                          if  ;; label = @12
                            local.get 11
                            local.set 10
                            i32.const 2
                            local.set 5
                            br 2 (;@10;)
                          end
                          local.get 10
                          local.get 11
                          f32.ne
                          br_if 6 (;@5;)
                          local.get 5
                          i32.const 2
                          i32.or
                          local.set 5
                          br 1 (;@10;)
                        end
                        local.get 6
                        i64.const 0
                        i64.store offset=136
                        i32.const 1
                        local.set 7
                      end
                      local.get 6
                      local.get 3
                      i64.load offset=32 align=4
                      local.tee 17
                      i64.store offset=144
                      local.get 17
                      i32.wrap_i64
                      f32.reinterpret_i32
                      local.tee 11
                      f32.const 0x0p+0 (;=0;)
                      f32.eq
                      local.tee 4
                      local.get 17
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      f32.reinterpret_i32
                      local.tee 12
                      f32.const 0x0p+0 (;=0;)
                      f32.ne
                      i32.eq
                      br_if 0 (;@9;)
                      block  ;; label = @10
                        local.get 4
                        br_if 0 (;@10;)
                        block  ;; label = @11
                          local.get 11
                          f32.const 0x1p-1 (;=0.5;)
                          f32.lt
                          br_if 0 (;@11;)
                          local.get 12
                          f32.const 0x1p-1 (;=0.5;)
                          f32.lt
                          br_if 0 (;@11;)
                          local.get 11
                          local.get 12
                          f32.ne
                          br_if 6 (;@5;)
                          local.get 5
                          i32.eqz
                          if  ;; label = @12
                            i32.const 4
                            local.set 5
                            local.get 11
                            local.set 10
                            br 2 (;@10;)
                          end
                          local.get 10
                          local.get 11
                          f32.ne
                          br_if 6 (;@5;)
                          local.get 5
                          i32.const 4
                          i32.or
                          local.set 5
                          br 1 (;@10;)
                        end
                        local.get 6
                        i64.const 0
                        i64.store offset=144
                        i32.const 1
                        local.set 7
                      end
                      local.get 6
                      local.get 3
                      i64.load offset=40 align=4
                      local.tee 17
                      i64.store offset=152
                      local.get 17
                      i32.wrap_i64
                      f32.reinterpret_i32
                      local.tee 15
                      f32.const 0x0p+0 (;=0;)
                      f32.eq
                      local.tee 4
                      local.get 17
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      f32.reinterpret_i32
                      local.tee 16
                      f32.const 0x0p+0 (;=0;)
                      f32.ne
                      i32.eq
                      br_if 0 (;@9;)
                      block  ;; label = @10
                        local.get 4
                        br_if 0 (;@10;)
                        block  ;; label = @11
                          local.get 15
                          f32.const 0x1p-1 (;=0.5;)
                          f32.lt
                          br_if 0 (;@11;)
                          local.get 16
                          f32.const 0x1p-1 (;=0.5;)
                          f32.lt
                          br_if 0 (;@11;)
                          local.get 15
                          local.get 16
                          f32.ne
                          br_if 6 (;@5;)
                          local.get 5
                          i32.eqz
                          if  ;; label = @12
                            local.get 6
                            local.get 3
                            i32.store offset=120
                            local.get 6
                            i32.const 0
                            i32.store8 offset=116
                            local.get 6
                            i32.const 0
                            i32.store8 offset=64
                            i32.const 8
                            local.set 5
                            local.get 7
                            br_if 5 (;@7;)
                            br 6 (;@6;)
                          end
                          local.get 10
                          local.get 15
                          f32.ne
                          br_if 6 (;@5;)
                          local.get 5
                          i32.const 8
                          i32.or
                          local.set 5
                          br 1 (;@10;)
                        end
                        local.get 6
                        i64.const 0
                        i64.store offset=152
                        i32.const 1
                        local.set 7
                      end
                      local.get 5
                      i32.const 15
                      i32.gt_u
                      br_if 5 (;@4;)
                      i32.const 1
                      local.get 5
                      i32.shl
                      i32.const 37726
                      i32.and
                      br_if 1 (;@8;)
                      local.get 5
                      br_if 5 (;@4;)
                      local.get 6
                      local.get 3
                      v128.load align=4
                      v128.store offset=48 align=8
                      local.get 0
                      local.get 1
                      local.get 2
                      local.get 6
                      i32.const 48
                      i32.add
                      call $fn_2207
                      i32.store offset=4
                      local.get 0
                      i32.const 1
                      i32.store8
                      br 7 (;@2;)
                    end
                    local.get 0
                    local.get 1
                    i32.store offset=4
                    local.get 0
                    i32.const 0
                    i32.store8
                    br 6 (;@2;)
                  end
                  local.get 6
                  local.get 3
                  i32.store offset=120
                  local.get 6
                  i32.const 0
                  i32.store8 offset=116
                  local.get 6
                  i32.const 0
                  i32.store8 offset=64
                  local.get 7
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 6
                local.get 3
                i32.load offset=48
                i32.store offset=112
                local.get 6
                local.get 3
                v128.load offset=32 align=4
                v128.store offset=96 align=8
                local.get 6
                local.get 3
                v128.load offset=16 align=4
                v128.store offset=80 align=8
                local.get 6
                local.get 3
                v128.load align=4
                v128.store offset=64 align=8
                local.get 6
                i32.const 1
                i32.store8 offset=116
                local.get 6
                local.get 6
                i32.const -64
                i32.sub
                local.tee 4
                i32.store offset=120
                local.get 4
                local.get 3
                local.get 6
                i32.const 128
                i32.add
                call $fn_982
                local.get 6
                i32.load offset=120
                local.set 3
              end
              i32.const 1
              local.set 7
              i32.const 0
              local.set 8
              block  ;; label = @6
                local.get 2
                i32.const -3
                i32.and
                i32.const 1
                i32.ne
                if  ;; label = @7
                  local.get 1
                  local.set 4
                  br 1 (;@6;)
                end
                i32.const 104
                call $fn_357
                local.set 4
                local.get 1
                if  ;; label = @7
                  local.get 1
                  i32.load offset=32
                  i32.const 1
                  i32.and
                  local.set 7
                end
                local.get 4
                i32.const 7
                i32.store offset=4
                local.get 4
                i32.const 0
                i32.store8 offset=40
                local.get 4
                i32.const 0
                i32.store offset=36
                local.get 4
                local.get 7
                i32.store offset=32
                local.get 4
                i32.const 0
                i32.store offset=28
                local.get 4
                i64.const 17179869184
                i64.store offset=20 align=4
                local.get 4
                local.get 4
                i32.const 8
                i32.add
                i32.store offset=16
                local.get 4
                i32.const 1842156
                i32.store
                local.get 3
                i32.load offset=48
                local.set 7
                local.get 3
                v128.load offset=32 align=4
                local.set 18
                local.get 3
                v128.load offset=16 align=4
                local.set 19
                local.get 3
                v128.load align=4
                local.set 20
                local.get 4
                local.get 5
                i32.store offset=100
                local.get 4
                local.get 2
                i32.store offset=96
                local.get 4
                local.get 20
                v128.store offset=44 align=4
                local.get 4
                local.get 19
                v128.store offset=60 align=4
                local.get 4
                local.get 18
                v128.store offset=76 align=4
                local.get 4
                local.get 7
                i32.store offset=92
                local.get 6
                i32.const 0
                i32.store8 offset=172
                i32.const 1
                local.set 8
                local.get 6
                i32.const 1
                i32.store offset=168
                local.get 6
                local.get 6
                i64.load offset=168 align=4
                i64.store offset=40
                local.get 4
                local.get 1
                local.get 6
                i32.const 40
                i32.add
                call $fn_465
              end
              local.get 0
              local.get 4
              i32.store offset=4
              local.get 0
              local.get 8
              i32.store8
              br 3 (;@2;)
            end
            local.get 3
            f32.load offset=36
            local.set 12
            local.get 3
            f32.load offset=32
            local.set 11
          end
          block  ;; label = @4
            local.get 8
            i32.const 4
            i32.ne
            br_if 0 (;@4;)
            local.get 13
            f32.const 0x1p-1 (;=0.5;)
            f32.ge
            i32.eqz
            br_if 0 (;@4;)
            local.get 14
            f32.const 0x1p-1 (;=0.5;)
            f32.ge
            i32.eqz
            br_if 0 (;@4;)
            local.get 11
            f32.const 0x1p-1 (;=0.5;)
            f32.ge
            i32.eqz
            br_if 0 (;@4;)
            local.get 12
            f32.const 0x1p-1 (;=0.5;)
            f32.ge
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            local.get 1
            local.get 2
            local.get 3
            call $fn_6305
            br 2 (;@2;)
          end
          local.get 0
          local.get 1
          i32.store offset=4
          local.get 0
          i32.const 0
          i32.store8
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.store offset=4
        local.get 0
        i32.const 0
        i32.store8
      end
      local.get 6
      i32.const 176
      i32.add
      global.set 0
      return
    end
    local.get 3
    i32.const 219
    i32.store offset=4
    local.get 3
    i32.const 56062
    i32.store
    local.get 3
    local.get 3
    i32.load offset=60
    i32.const 8
    i32.add
    i32.store offset=8
    i32.const 121689
    local.get 3
    call $fn_231
    unreachable)
  ;; Function 6307
  ;; Public source: skgpu::ganesh::SurfaceDrawContext::drawStrokedLine(GrClip const*, GrPaint&&, GrAA, SkMatrix const&, SkPoint const*, SkStrokeRec const&) | src/gpu/ganesh/SurfaceDrawContext.cpp | match: close
  (func $fn_6307 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 6
      f32.load offset=4
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      local.tee 10
      f32.const 0x0p+0 (;=0;)
      f32.le
      br_if 0 (;@1;)
      local.get 7
      local.get 5
      f32.load offset=8
      local.get 5
      f32.load
      f32.sub
      f32.store offset=104
      local.get 7
      local.get 5
      f32.load offset=12
      local.get 5
      f32.load offset=4
      f32.sub
      f32.store offset=108
      local.get 7
      i32.const 104
      i32.add
      call $fn_4465
      local.set 11
      local.get 7
      local.get 10
      local.get 7
      f32.load offset=108
      f32.const 0x0p+0 (;=0;)
      local.get 11
      f32.const 0x0p+0 (;=0;)
      f32.ne
      local.tee 8
      select
      f32.mul
      local.tee 11
      f32.store offset=108
      local.get 7
      local.get 10
      local.get 7
      f32.load offset=104
      f32.const 0x1p+0 (;=1;)
      local.get 8
      select
      f32.mul
      local.tee 10
      f32.store offset=104
      local.get 5
      f32.load offset=12
      local.set 14
      local.get 5
      f32.load offset=8
      local.set 15
      local.get 5
      f32.load offset=4
      local.set 12
      local.get 5
      f32.load
      local.set 13
      local.get 6
      i32.load16_u offset=12
      i32.const 2
      i32.eq
      if  ;; label = @2
        local.get 11
        local.get 14
        f32.add
        local.set 14
        local.get 10
        local.get 15
        f32.add
        local.set 15
        local.get 13
        local.get 10
        f32.sub
        local.set 13
        local.get 12
        local.get 11
        f32.sub
        local.set 12
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.load offset=8
        i32.load offset=120
        local.tee 5
        i32.load8_u offset=17
        i32.const 2
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=52
        i32.const 2
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
          local.get 5
          i32.load offset=12
          i32.load8_u offset=79
          i32.const 1
          i32.and
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 7
        i64.const 550821167104
        i64.store offset=96 align=4
        local.get 7
        i64.const 0
        i64.store offset=88 align=4
        local.get 7
        local.get 10
        f32.neg
        f32.store offset=80
        local.get 7
        local.get 11
        f32.store offset=68
        local.get 7
        local.get 12
        f32.store offset=84
        local.get 7
        local.get 14
        local.get 12
        f32.sub
        f32.store offset=76
        local.get 7
        local.get 13
        f32.store offset=72
        local.get 7
        local.get 15
        local.get 13
        f32.sub
        f32.store offset=64
        local.get 0
        i32.load offset=4
        local.get 7
        i32.const 112
        i32.add
        local.get 0
        i32.load offset=36
        local.tee 5
        local.get 5
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        call $fn_1067
        local.get 7
        i32.load offset=112
        local.tee 5
        i32.const 4
        i32.add
        local.set 6
        block  ;; label = @3
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          i32.const 20
          i32.add
          call $fn_438
          drop
          local.get 6
          call $fn_280
          drop
          local.get 5
          call $free
        end
        local.get 7
        i64.const 69784829952
        i64.store offset=48
        local.get 7
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=32
        local.get 7
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=16
        local.get 7
        i32.const 16
        i32.add
        local.get 4
        local.get 7
        i32.const -64
        i32.sub
        call $fn_406
        local.get 7
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=128 align=8
        local.get 7
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=144 align=8
        local.get 7
        i32.const 0
        i32.store offset=160
        local.get 7
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=112 align=8
        local.get 7
        v128.const i32x4 0x00000000 0xbf800000 0x3f800000 0x3f800000
        v128.store
        local.get 7
        i32.const 112
        i32.add
        local.get 7
        call $fn_793
        if  ;; label = @3
          local.get 7
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=144 align=8
          local.get 7
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=128 align=8
          local.get 7
          i32.const 1
          i32.store offset=160
        end
        global.get 0
        i32.const 48
        i32.sub
        local.tee 5
        global.set 0
        local.get 5
        i32.const 1
        i32.store8 offset=4
        local.get 5
        local.get 7
        i32.const -64
        i32.sub
        local.tee 8
        v128.load offset=8 align=4
        v128.store offset=16 align=4
        local.get 5
        local.get 8
        v128.load offset=24 align=4
        v128.store offset=32 align=4
        local.get 5
        local.get 8
        i64.load align=4
        i64.store offset=8 align=4
        local.get 6
        local.get 2
        local.get 7
        i32.const 16
        i32.add
        local.get 7
        i32.const 112
        i32.add
        local.tee 8
        local.get 5
        i32.const 4
        i32.add
        i32.const 1
        call $fn_6377
        local.set 6
        local.get 5
        i32.const 48
        i32.add
        global.set 0
        local.get 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        i32.const 0
        i32.store offset=128
        local.get 0
        local.get 1
        local.get 6
        local.get 8
        call $fn_454
        br 1 (;@1;)
      end
      local.get 7
      local.get 10
      local.get 14
      f32.add
      f32.store offset=92
      local.get 7
      local.get 15
      local.get 11
      f32.sub
      f32.store offset=88
      local.get 7
      local.get 14
      local.get 10
      f32.sub
      f32.store offset=84
      local.get 7
      local.get 11
      local.get 15
      f32.add
      f32.store offset=80
      local.get 7
      local.get 12
      local.get 10
      f32.sub
      f32.store offset=76
      local.get 7
      local.get 11
      local.get 13
      f32.add
      f32.store offset=72
      local.get 7
      local.get 10
      local.get 12
      f32.add
      f32.store offset=68
      local.get 7
      local.get 13
      local.get 11
      f32.sub
      f32.store offset=64
      local.get 7
      i32.const 112
      i32.add
      local.tee 5
      local.get 7
      i32.const -64
      i32.sub
      local.tee 6
      local.get 4
      call $fn_881
      local.get 7
      i32.const 164
      i32.add
      local.get 6
      i32.const 908636
      call $fn_881
      local.get 7
      i32.const 15
      i32.const 0
      local.get 3
      select
      i32.store offset=216
      local.get 0
      local.get 1
      local.get 2
      local.get 5
      i32.const 0
      call $fn_705
    end
    local.get 7
    i32.const 224
    i32.add
    global.set 0)
  ;; Function 6308
  ;; Public source: skgpu::ganesh::SurfaceDrawContext::drawOval(GrClip const*, GrPaint&&, GrAA, SkMatrix const&, SkRect const&, GrStyle const&) | src/gpu/ganesh/SurfaceDrawContext.cpp | match: likely
  (func $fn_6308 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 i64 v128)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 7
      local.get 7
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      i32.load offset=16
      local.tee 7
      i32.load8_u offset=64
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 7
        i32.const 48
        i32.add
        local.get 10
        i32.const 56
        i32.add
        i32.const 52196
        call $fn_236
        local.tee 7
        call $fn_352
        local.get 7
        call $fn_209
        drop
      end
      block  ;; label = @2
        local.get 5
        f32.load
        local.get 5
        f32.load offset=8
        f32.lt
        i32.eqz
        local.get 5
        f32.load offset=4
        local.get 5
        f32.load offset=12
        f32.lt
        i32.eqz
        i32.or
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        i32.load offset=16
        br_if 0 (;@2;)
        local.get 6
        call $fn_263
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 5
        local.get 6
        call $fn_1598
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            local.get 0
            i32.load offset=8
            local.tee 7
            if (result i32)  ;; label = @5
              local.get 7
              local.get 7
              i32.load
              i32.load offset=20
              call_indirect (type 1)
            else
              i32.const 0
            end
            i32.load8_s offset=4
            i32.const 1
            i32.gt_s
            local.get 0
            i32.load8_u offset=68
            i32.or
            local.tee 13
            i32.const 1
            i32.xor
            i32.and
            local.tee 14
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=4
            i32.load offset=8
            i32.load offset=120
            i32.load offset=12
            i32.load8_u offset=79
            br_if 0 (;@4;)
            local.get 5
            f32.load offset=8
            local.get 5
            f32.load
            f32.sub
            local.tee 16
            f32.const 0x1p-12 (;=0.000244141;)
            f32.gt
            i32.eqz
            br_if 0 (;@4;)
            local.get 16
            local.get 5
            f32.load offset=12
            local.get 5
            f32.load offset=4
            f32.sub
            f32.ne
            br_if 0 (;@4;)
            local.get 4
            call $fn_926
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=4
            local.set 12
            local.get 0
            i32.load offset=4
            i32.load offset=8
            i32.load offset=120
            i32.load offset=12
            local.set 15
            global.get 0
            i32.const 96
            i32.sub
            local.tee 9
            global.set 0
            local.get 5
            f32.load
            local.set 17
            local.get 5
            f32.load offset=8
            local.set 18
            local.get 5
            f32.load offset=12
            local.set 19
            local.get 5
            f32.load offset=4
            local.set 20
            block  ;; label = @5
              local.get 6
              i32.load offset=16
              i32.const 0
              local.get 6
              i32.load offset=20
              local.tee 7
              i32.const 1
              i32.ne
              select
              br_if 0 (;@5;)
              local.get 18
              local.get 17
              f32.sub
              local.tee 21
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              local.set 16
              local.get 20
              f64.promote_f32
              local.get 19
              f64.promote_f32
              f64.add
              f64.const 0x1p-1 (;=0.5;)
              f64.mul
              f32.demote_f64
              local.set 19
              local.get 18
              f64.promote_f32
              local.get 17
              f64.promote_f32
              f64.add
              f64.const 0x1p-1 (;=0.5;)
              f64.mul
              f32.demote_f64
              local.set 17
              local.get 7
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 6
                i32.load16_u offset=12
                br_if 1 (;@5;)
                local.get 6
                i32.load offset=52
                i32.const 2
                i32.ne
                br_if 1 (;@5;)
                local.get 6
                f32.load offset=4
                local.tee 18
                local.get 21
                f32.ge
                br_if 1 (;@5;)
                local.get 6
                i32.load offset=28
                local.tee 7
                f32.load offset=4
                local.tee 20
                f32.const 0x0p+0 (;=0;)
                f32.eq
                if  ;; label = @7
                  local.get 9
                  i32.const 0
                  i32.store offset=36
                  global.get 0
                  i32.const 16
                  i32.sub
                  local.tee 8
                  global.set 0
                  local.get 6
                  v128.load align=4
                  local.set 24
                  local.get 9
                  i32.const 40
                  i32.add
                  local.tee 7
                  i32.const 0
                  i32.store offset=52
                  local.get 7
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=16 align=4
                  local.get 7
                  local.get 24
                  v128.store align=4
                  local.get 9
                  i32.load offset=36
                  local.set 11
                  local.get 9
                  i32.const 0
                  i32.store offset=36
                  local.get 8
                  local.get 11
                  i32.store offset=12
                  local.get 7
                  local.get 8
                  i32.const 12
                  i32.add
                  call $fn_754
                  block  ;; label = @8
                    local.get 8
                    i32.load offset=12
                    local.tee 11
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 11
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 11
                    local.get 11
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 8
                  i32.const 16
                  i32.add
                  global.set 0
                  block  ;; label = @8
                    local.get 9
                    i32.load offset=36
                    local.tee 8
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 8
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 8
                    local.get 8
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 12
                  local.get 2
                  local.get 4
                  local.get 5
                  local.get 7
                  local.get 15
                  call $fn_6370
                  local.set 11
                  local.get 7
                  call $fn_6216
                  br 2 (;@5;)
                end
                local.get 7
                f32.load
                local.tee 21
                f32.const 0x0p+0 (;=0;)
                f32.eq
                br_if 1 (;@5;)
                local.get 6
                f32.load offset=24
                local.set 22
                local.get 9
                local.get 19
                f32.store offset=32
                local.get 9
                local.get 17
                f32.store offset=28
                local.get 9
                local.get 9
                i64.load offset=28 align=4
                i64.store
                global.get 0
                i32.const 32
                i32.sub
                local.tee 7
                global.set 0
                local.get 7
                local.get 18
                f32.store offset=24
                local.get 7
                local.get 16
                f32.store offset=28
                local.get 7
                f32.const 0x0p+0 (;=0;)
                f32.store offset=20
                local.get 7
                local.get 21
                local.get 16
                f32.div
                f32.store offset=16
                local.get 7
                local.get 20
                local.get 16
                f32.div
                f32.store offset=12
                local.get 7
                local.get 22
                local.get 16
                f32.div
                f32.store offset=8
                global.get 0
                i32.const 48
                i32.sub
                local.tee 8
                global.set 0
                local.get 8
                local.get 2
                v128.load offset=16 align=4
                v128.store offset=24 align=8
                block (result i32)  ;; label = @7
                  local.get 2
                  i32.load8_u offset=12
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    i32.const 172
                    call $allocate_or_abort_207
                    local.get 8
                    local.get 9
                    i64.load align=4
                    local.tee 23
                    i64.store offset=40
                    local.get 7
                    f32.load offset=8
                    local.set 16
                    local.get 7
                    f32.load offset=12
                    local.set 17
                    local.get 7
                    f32.load offset=16
                    local.set 18
                    local.get 7
                    f32.load offset=20
                    local.set 19
                    local.get 7
                    f32.load offset=24
                    local.set 20
                    local.get 7
                    f32.load offset=28
                    local.set 21
                    local.get 8
                    local.get 23
                    i64.store offset=8
                    i32.const 0
                    local.get 8
                    i32.const 24
                    i32.add
                    local.get 4
                    local.get 8
                    i32.const 8
                    i32.add
                    local.get 21
                    local.get 20
                    local.get 19
                    local.get 18
                    local.get 17
                    local.get 16
                    call $fn_6355
                    br 1 (;@7;)
                  end
                  i32.const 188
                  call $allocate_or_abort_207
                  local.tee 11
                  i32.const 172
                  i32.add
                  local.get 2
                  call $fn_488
                  local.set 12
                  local.get 8
                  local.get 9
                  i64.load align=4
                  local.tee 23
                  i64.store offset=40
                  local.get 7
                  f32.load offset=8
                  local.set 16
                  local.get 7
                  f32.load offset=12
                  local.set 17
                  local.get 7
                  f32.load offset=16
                  local.set 18
                  local.get 7
                  f32.load offset=20
                  local.set 19
                  local.get 7
                  f32.load offset=24
                  local.set 20
                  local.get 7
                  f32.load offset=28
                  local.set 21
                  local.get 8
                  local.get 23
                  i64.store offset=16
                  local.get 11
                  local.get 12
                  local.get 8
                  i32.const 24
                  i32.add
                  local.get 4
                  local.get 8
                  i32.const 16
                  i32.add
                  local.get 21
                  local.get 20
                  local.get 19
                  local.get 18
                  local.get 17
                  local.get 16
                  call $fn_6355
                end
                local.set 11
                local.get 8
                i32.const 48
                i32.add
                global.set 0
                local.get 7
                i32.const 32
                i32.add
                global.set 0
                br 1 (;@5;)
              end
              local.get 9
              local.get 19
              f32.store offset=24
              local.get 9
              local.get 17
              f32.store offset=20
              local.get 9
              local.get 9
              i64.load offset=20 align=4
              i64.store offset=8
              local.get 2
              local.get 4
              local.get 9
              i32.const 8
              i32.add
              local.get 16
              local.get 6
              i32.const 0
              call $fn_6369
              local.set 11
            end
            local.get 9
            i32.const 96
            i32.add
            global.set 0
            local.get 11
            local.tee 7
            br_if 1 (;@3;)
          end
          i32.const 0
          local.set 7
          block  ;; label = @4
            local.get 6
            call $fn_263
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 6
            i32.load offset=16
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=4
            local.get 10
            i32.const 56
            i32.add
            local.get 0
            i32.load offset=36
            local.tee 7
            local.get 7
            i32.load
            i32.load offset=20
            call_indirect (type 1)
            call $fn_1067
            local.get 10
            i32.load offset=56
            local.tee 7
            i32.const 4
            i32.add
            local.set 9
            block  ;; label = @5
              local.get 7
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 7
              i32.const 20
              i32.add
              call $fn_438
              drop
              local.get 9
              call $fn_280
              drop
              local.get 7
              call $free
            end
            local.get 10
            i32.const 0
            i32.store offset=104
            local.get 10
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=88 align=8
            local.get 10
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=72 align=8
            local.get 10
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=56 align=8
            local.get 10
            i32.const 56
            i32.add
            local.tee 7
            local.get 5
            call $fn_875
            local.get 9
            local.get 2
            local.get 4
            local.get 7
            local.get 5
            local.get 3
            local.get 13
            i32.or
            i32.const 1
            i32.and
            call $fn_3787
            local.set 7
          end
          block  ;; label = @4
            local.get 7
            br_if 0 (;@4;)
            local.get 14
            local.get 0
            i32.load8_u offset=68
            i32.or
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=4
            local.tee 7
            local.get 2
            local.get 4
            local.get 5
            local.get 6
            local.get 7
            i32.load offset=8
            i32.load offset=120
            i32.load offset=12
            call $fn_6370
            local.set 7
          end
          local.get 7
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 10
        i32.const 0
        i32.store offset=72
        local.get 0
        local.get 1
        local.get 7
        local.get 10
        i32.const 56
        i32.add
        call $fn_454
        br 1 (;@1;)
      end
      local.get 10
      i32.const 0
      i32.store offset=48
      local.get 10
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=32 align=8
      local.get 10
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=8
      local.get 10
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=8
      local.get 10
      local.get 5
      call $fn_875
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 10
      i32.const 56
      i32.add
      local.get 10
      i32.const 2
      local.get 6
      i32.const 0
      call $fn_2760
      local.tee 0
      i32.const 0
      call $fn_2184
      local.get 0
      i32.load offset=176
      if  ;; label = @2
        local.get 0
        i32.load offset=136
        local.tee 1
        local.get 0
        i32.const 140
        i32.add
        i32.ne
        if  ;; label = @3
          local.get 1
          call $free_if_nonzero_208
        end
        local.get 0
        i32.const 0
        i32.store offset=176
        local.get 0
        i32.const 0
        i32.store offset=136
      end
      local.get 0
      i32.load8_u offset=132
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 124
        i32.add
        call $fn_217
        drop
      end
      local.get 0
      i32.load offset=108
      if  ;; label = @2
        local.get 0
        i32.load offset=84
        local.tee 1
        local.get 0
        i32.const 88
        i32.add
        i32.ne
        if  ;; label = @3
          local.get 1
          call $free_if_nonzero_208
        end
        local.get 0
        i32.const 0
        i32.store offset=108
        local.get 0
        i32.const 0
        i32.store offset=84
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=72
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 0
      i32.load8_u offset=52
      i32.const 4
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load8_u offset=4
      i32.const 1
      i32.shr_u
      i32.const 1
      i32.and
      i32.store8 offset=55
      local.get 0
      call $fn_217
      drop
    end
    local.get 10
    i32.const 240
    i32.add
    global.set 0)
  ;; Function 6309
  ;; Public source: skgpu::ganesh::SurfaceDrawContext::drawRegion(GrClip const*, GrPaint&&, GrAA, SkMatrix const&, SkRegion const&, GrStyle const&, GrUserStencilSettings const*) | src/gpu/ganesh/SurfaceDrawContext.cpp | match: close
  (func $fn_6309 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 8
      local.get 8
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      i32.load offset=16
      local.tee 8
      i32.load8_u offset=64
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 8
        i32.const 48
        i32.add
        local.get 9
        i32.const 8
        i32.add
        i32.const 49110
        call $fn_236
        local.tee 8
        call $fn_352
        local.get 8
        call $fn_209
        drop
      end
      i32.const 0
      local.set 8
      block  ;; label = @2
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=36
        local.tee 3
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 4
          local.get 4
          call $fn_252
          local.tee 3
          i32.store offset=36
        end
        i32.const 1
        local.set 8
        local.get 3
        i32.const 14
        i32.and
        br_if 0 (;@2;)
        local.get 4
        f32.load offset=8
        local.tee 10
        local.get 10
        f32.floor
        f32.ne
        br_if 0 (;@2;)
        local.get 4
        f32.load offset=20
        local.tee 10
        local.get 10
        f32.floor
        f32.ne
        local.set 8
      end
      local.get 6
      call $fn_263
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          local.get 8
          br_if 0 (;@3;)
          local.get 3
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=16
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 9
        i32.const 8
        i32.add
        local.tee 3
        local.get 5
        call $fn_3588
        local.get 9
        i32.const 1
        i32.store8 offset=13
        local.get 0
        local.get 1
        local.get 2
        local.get 8
        local.get 4
        local.get 3
        local.get 6
        call $fn_3776
        local.get 3
        call $fn_217
        drop
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=8
      local.tee 3
      if (result i32)  ;; label = @2
        local.get 3
        local.get 3
        i32.load
        i32.load offset=20
        call_indirect (type 1)
      else
        i32.const 0
      end
      local.set 3
      local.get 0
      i32.load offset=4
      drop
      i32.const 2
      i32.const 0
      local.get 3
      i32.load8_s offset=4
      i32.const 2
      i32.ge_s
      select
      local.set 6
      i32.const 0
      local.set 8
      global.get 0
      i32.const 80
      i32.sub
      local.tee 3
      global.set 0
      local.get 6
      i32.const -3
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.get 4
        i64.load offset=32 align=4
        i64.store offset=56
        local.get 3
        local.get 4
        v128.load offset=16 align=4
        v128.store offset=40 align=8
        local.get 3
        local.get 4
        v128.load align=4
        v128.store offset=24 align=8
        local.get 3
        i32.const 4
        i32.add
        local.get 5
        call $fn_2561
        local.set 4
        local.get 3
        local.get 2
        v128.load offset=16 align=4
        v128.store offset=64 align=8
        block (result i32)  ;; label = @3
          local.get 2
          i32.load8_u offset=12
          i32.const 1
          i32.eq
          if  ;; label = @4
            i32.const 148
            call $allocate_or_abort_207
            i32.const 0
            local.get 3
            i32.const -64
            i32.sub
            local.get 3
            i32.const 24
            i32.add
            local.get 4
            local.get 6
            local.get 7
            call $fn_6325
            br 1 (;@3;)
          end
          i32.const 164
          call $allocate_or_abort_207
          local.tee 5
          local.get 5
          i32.const 148
          i32.add
          local.get 2
          call $fn_488
          local.get 3
          i32.const -64
          i32.sub
          local.get 3
          i32.const 24
          i32.add
          local.get 4
          local.get 6
          local.get 7
          call $fn_6325
        end
        local.set 8
        local.get 4
        call $via_picture_recorder_finish_368
      end
      local.get 3
      i32.const 80
      i32.add
      global.set 0
      local.get 9
      i32.const 0
      i32.store offset=24
      local.get 0
      local.get 1
      local.get 8
      local.get 9
      i32.const 8
      i32.add
      call $fn_454
    end
    local.get 9
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6310
  ;; Public source: SkMatrix::mapPoint(SkPoint) const | src/gpu/ganesh/GrBlurUtils.cpp (shared by several files) | match: exact
  (func $fn_6310 (type 4) (param i32 i32 i32)
    (local i32 i32 i64 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=36
    local.tee 4
    i32.const 192
    i32.and
    i32.const 128
    i32.eq
    if  ;; label = @1
      local.get 1
      i32.const 15
      i32.const 15
      i32.const 15
      i32.const 192
      local.get 1
      f32.load offset=32
      f32.const 0x1p+0 (;=1;)
      f32.ne
      select
      local.get 1
      f32.load offset=28
      f32.const 0x0p+0 (;=0;)
      f32.ne
      select
      local.get 1
      f32.load offset=24
      f32.const 0x0p+0 (;=0;)
      f32.ne
      select
      local.tee 4
      i32.store offset=36
    end
    local.get 2
    i64.load align=4
    local.set 5
    block  ;; label = @1
      local.get 4
      i32.const 8
      i32.and
      if  ;; label = @2
        local.get 3
        local.get 5
        i64.store
        local.get 3
        local.get 5
        i64.store offset=8
        local.get 0
        local.get 1
        local.get 3
        call $fn_377
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      f32.load offset=8
      local.get 1
      f32.load
      local.get 5
      i32.wrap_i64
      f32.reinterpret_i32
      local.tee 6
      f32.mul
      local.get 1
      f32.load offset=4
      local.get 5
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      f32.reinterpret_i32
      local.tee 7
      f32.mul
      f32.add
      f32.add
      f32.store
      local.get 0
      local.get 1
      f32.load offset=20
      local.get 1
      f32.load offset=12
      local.get 6
      f32.mul
      local.get 1
      f32.load offset=16
      local.get 7
      f32.mul
      f32.add
      f32.add
      f32.store offset=4
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6311
  (func $fn_6311 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    local.get 0
    i32.load offset=4
    local.tee 8
    local.get 8
    i32.load
    i32.load offset=32
    call_indirect (type 1)
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      i32.load offset=16
      local.tee 8
      i32.load8_u offset=64
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 8
        i32.const 48
        i32.add
        local.get 7
        i32.const 36762
        call $fn_236
        local.tee 8
        call $fn_352
        local.get 8
        call $fn_209
        drop
      end
      i32.const 0
      local.set 8
      block  ;; label = @2
        local.get 6
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=24
        local.tee 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 6
        local.set 8
      end
      i32.const 2
      local.set 6
      local.get 0
      i32.load8_u offset=68
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 6
        if (result i32)  ;; label = @3
          local.get 6
          local.get 6
          i32.load
          i32.load offset=20
          call_indirect (type 1)
        else
          i32.const 0
        end
        local.set 6
        i32.const 2
        i32.const 2
        i32.const 0
        local.get 0
        i32.load8_u offset=68
        i32.const 1
        i32.and
        select
        local.get 6
        i32.load8_s offset=4
        i32.const 1
        i32.gt_s
        select
        local.set 6
      end
      local.get 0
      i32.load offset=4
      drop
      local.get 4
      i32.load
      local.set 9
      local.get 4
      i32.const 0
      i32.store
      local.get 7
      local.get 8
      i32.store offset=24
      local.get 7
      local.get 9
      i32.store offset=28
      global.get 0
      i32.const 32
      i32.sub
      local.tee 4
      global.set 0
      local.get 4
      local.get 2
      v128.load offset=16 align=4
      v128.store offset=8 align=8
      block  ;; label = @2
        local.get 2
        i32.load8_u offset=12
        i32.const 1
        i32.eq
        if  ;; label = @3
          i32.const 200
          call $allocate_or_abort_207
          local.get 7
          i32.load offset=28
          local.set 8
          local.get 7
          i32.const 0
          i32.store offset=28
          local.get 4
          local.get 8
          i32.store offset=28
          local.get 7
          i32.load offset=24
          local.set 8
          local.get 7
          i32.const 0
          i32.store offset=24
          local.get 4
          local.get 8
          i32.store offset=24
          i32.const 0
          local.get 4
          i32.const 8
          i32.add
          local.get 4
          i32.const 28
          i32.add
          local.get 5
          local.get 6
          local.get 4
          i32.const 24
          i32.add
          local.get 3
          call $fn_6336
          local.set 3
          block  ;; label = @4
            local.get 4
            i32.load offset=24
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 4
          i32.load offset=28
          local.tee 2
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 2
          call $free
          br 1 (;@2;)
        end
        i32.const 216
        call $allocate_or_abort_207
        local.tee 8
        i32.const 200
        i32.add
        local.get 2
        call $fn_488
        local.set 2
        local.get 7
        i32.load offset=28
        local.set 9
        local.get 7
        i32.const 0
        i32.store offset=28
        local.get 4
        local.get 9
        i32.store offset=28
        local.get 7
        i32.load offset=24
        local.set 9
        local.get 7
        i32.const 0
        i32.store offset=24
        local.get 4
        local.get 9
        i32.store offset=24
        local.get 8
        local.get 2
        local.get 4
        i32.const 8
        i32.add
        local.get 4
        i32.const 28
        i32.add
        local.get 5
        local.get 6
        local.get 4
        i32.const 24
        i32.add
        local.get 3
        call $fn_6336
        local.set 3
        block  ;; label = @3
          local.get 4
          i32.load offset=24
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
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 4
        i32.load offset=28
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        call $free
      end
      local.get 4
      i32.const 32
      i32.add
      global.set 0
      block  ;; label = @2
        local.get 7
        i32.load offset=24
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 7
        i32.load offset=28
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        call $free
      end
      local.get 7
      i32.const 0
      i32.store offset=16
      local.get 0
      local.get 1
      local.get 3
      local.get 7
      call $fn_454
    end
    local.get 7
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6312
  ;; Public source: skgpu::ganesh::SurfaceDrawContext::drawTexturedQuad(GrClip const*, GrSurfaceProxyView, SkAlphaType, sk_sp<GrColorSpaceXform>, SkFilterMode, SkMipmapMode, SkRGBA4f<(SkAlphaType)2> const&, SkBlendMode, DrawQuad*, SkRect const*) | src/gpu/ganesh/SurfaceDrawContext.cpp | match: likely
  (func $fn_6312 (type 36) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 11
        local.get 11
        i32.load
        i32.load offset=32
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=4
        i32.load offset=16
        local.tee 11
        i32.load8_u offset=64
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 11
          i32.const 48
          i32.add
          local.get 10
          i32.const 8
          i32.add
          i32.const 66552
          call $fn_236
          local.tee 11
          call $fn_352
          local.get 11
          call $fn_209
          drop
        end
        local.get 0
        local.get 1
        i32.const 0
        local.get 8
        i32.const 0
        call $fn_3777
        local.tee 12
        i32.eqz
        br_if 0 (;@2;)
        local.get 8
        i32.load offset=104
        local.set 13
        local.get 0
        i32.load offset=8
        local.tee 11
        if (result i32)  ;; label = @3
          local.get 11
          local.get 11
          i32.load
          i32.load offset=20
          call_indirect (type 1)
        else
          i32.const 0
        end
        local.get 0
        i32.load offset=28
        local.tee 14
        i32.const 37
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=4
        local.set 15
        i32.load8_s offset=4
        local.set 11
        local.get 0
        i32.load8_u offset=68
        local.set 16
        local.get 2
        i32.load
        local.set 17
        local.get 2
        i32.const 0
        i32.store
        local.get 10
        local.get 17
        i32.store offset=36
        local.get 10
        local.get 2
        i32.load16_u offset=8
        i32.store16 offset=44
        local.get 10
        local.get 2
        i32.load offset=4
        i32.store offset=40
        local.get 4
        i32.load
        local.set 2
        local.get 4
        i32.const 0
        i32.store
        local.get 10
        local.get 2
        i32.store offset=32
        local.get 15
        local.get 10
        i32.const 36
        i32.add
        local.get 3
        local.get 10
        i32.const 32
        i32.add
        local.get 5
        local.get 6
        i64.const 1048576
        local.get 14
        i64.extend_i32_u
        i64.shr_u
        i32.wrap_i64
        i32.const 1
        i32.and
        local.get 7
        i32.const 2
        i32.const 2
        local.get 13
        i32.const 0
        i32.ne
        local.get 16
        i32.const 1
        i32.and
        select
        local.get 11
        i32.const 1
        i32.gt_s
        select
        local.get 8
        local.get 9
        call $fn_6351
        local.set 2
        local.get 10
        i32.const 0
        i32.store offset=24
        local.get 0
        local.get 1
        i32.const 0
        local.get 12
        i32.const 2
        i32.ne
        select
        local.get 2
        local.get 10
        i32.const 8
        i32.add
        call $fn_454
        block  ;; label = @3
          local.get 10
          i32.load offset=32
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
        local.get 10
        i32.load offset=36
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 10
      i32.const 48
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 6313
  (func $fn_6313 (type 79) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 f32 f32)
    global.get 0
    i32.const 272
    i32.sub
    local.tee 13
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=52
          i32.const 2
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=4
            i32.load offset=8
            i32.load offset=120
            local.get 9
            i32.eqz
            br_if 2 (;@2;)
            i32.load offset=12
            i32.load8_u offset=79
            i32.const 1
            i32.and
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 9
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 13
        i32.const 48
        i32.add
        local.tee 9
        local.get 8
        local.get 11
        call $fn_446
        local.get 13
        local.get 7
        f32.load
        local.tee 15
        f32.store offset=220
        local.get 13
        local.get 15
        f32.store offset=216
        local.get 13
        local.get 7
        f32.load offset=8
        local.tee 15
        f32.store offset=228
        local.get 13
        local.get 15
        f32.store offset=224
        local.get 13
        local.get 7
        f32.load offset=4
        local.tee 16
        f32.store offset=232
        local.get 7
        f32.load offset=12
        local.set 15
        local.get 13
        i32.const 0
        i32.store offset=264
        local.get 13
        v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
        v128.store offset=248 align=4
        local.get 13
        local.get 15
        f32.store offset=244
        local.get 13
        local.get 16
        f32.store offset=240
        local.get 13
        local.get 15
        f32.store offset=236
        local.get 13
        i32.const 270
        i32.add
        local.get 9
        local.get 13
        i32.const 216
        i32.add
        call $fn_3783
        local.get 13
        i32.load8_u offset=270
        local.set 9
        local.get 13
        i32.const 1
        i32.store8 offset=60
        local.get 13
        i32.const 0
        i32.store offset=56
        local.get 13
        i64.const 0
        i64.store offset=48 align=4
        local.get 13
        local.get 6
        v128.load align=4
        v128.store offset=64 align=4
        local.get 4
        i32.const 0
        local.get 9
        select
        local.set 6
        local.get 2
        i32.load
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            local.get 10
            i32.eqz
            if  ;; label = @5
              local.get 4
              if  ;; label = @6
                local.get 4
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 13
              local.get 4
              i32.store offset=204
              local.get 13
              local.get 2
              i32.load16_u offset=8
              i32.store16 offset=212
              local.get 13
              local.get 2
              i32.load offset=4
              i32.store offset=208
              local.get 13
              i32.const 0
              i32.store offset=196
              local.get 13
              i32.const 1
              i32.store offset=200
              local.get 13
              local.get 6
              i32.store offset=192
              local.get 13
              i32.const 0
              i32.store16 offset=188
              local.get 0
              i32.load offset=4
              i32.load offset=8
              i32.load offset=120
              local.set 2
              local.get 13
              local.get 13
              v128.load offset=188 align=4
              v128.store align=8
              local.get 13
              i32.const 204
              i32.add
              local.get 3
              i32.const 908636
              local.get 13
              local.get 7
              local.get 2
              i32.const 874240
              i32.const 0
              call $fn_1271
              local.set 2
              local.get 13
              i32.load offset=204
              local.tee 9
              i32.eqz
              br_if 2 (;@3;)
              local.get 9
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.eq
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 4
            if  ;; label = @5
              local.get 4
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 13
            local.get 4
            i32.store offset=176
            local.get 13
            local.get 2
            i32.load16_u offset=8
            i32.store16 offset=184
            local.get 13
            local.get 2
            i32.load offset=4
            i32.store offset=180
            local.get 13
            i32.const 0
            i32.store offset=168
            local.get 13
            i32.const 1
            i32.store offset=172
            local.get 13
            local.get 6
            i32.store offset=164
            local.get 13
            i32.const 0
            i32.store16 offset=160
            local.get 0
            i32.load offset=4
            i32.load offset=8
            i32.load offset=120
            local.set 2
            local.get 13
            local.get 13
            v128.load offset=160 align=4
            v128.store offset=16 align=8
            local.get 13
            i32.const 176
            i32.add
            local.get 3
            i32.const 908636
            local.get 13
            i32.const 16
            i32.add
            local.get 2
            i32.const 874240
            call $fn_1074
            local.set 2
            local.get 13
            i32.load offset=176
            local.tee 9
            i32.eqz
            br_if 1 (;@3;)
            local.get 9
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 9
          local.get 9
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 12
          i32.load
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 12
          i32.const 0
          i32.store
          local.get 13
          local.get 3
          i32.store offset=156
          local.get 2
          local.get 13
          i32.const 156
          i32.add
          call $fn_2813
          local.set 2
          local.get 13
          i32.load offset=156
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 2
        i32.const 0
        i32.const 13
        i32.const 0
        call $fn_766
        local.set 3
        local.get 13
        i32.load offset=52
        local.set 2
        local.get 13
        local.get 3
        i32.store offset=52
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 13
        i32.const 0
        i32.store8 offset=60
        local.get 5
        i32.const 3
        i32.ne
        if  ;; label = @3
          local.get 5
          call $fn_1861
          local.set 2
          local.get 13
          i32.const 0
          i32.store8 offset=60
          local.get 13
          local.get 2
          i32.store offset=48
        end
        local.get 0
        local.get 1
        local.get 13
        i32.const 48
        i32.add
        i32.const 1
        local.get 11
        local.get 8
        local.get 7
        call $fn_1599
        local.get 13
        i32.load offset=56
        local.set 0
        local.get 13
        i32.const 0
        i32.store offset=56
        local.get 0
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 13
        i32.load offset=52
        local.set 0
        local.get 13
        i32.const 0
        i32.store offset=52
        local.get 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        br 1 (;@1;)
      end
      local.get 13
      i32.const 48
      i32.add
      local.tee 14
      local.get 8
      local.get 11
      call $fn_446
      local.get 13
      local.get 7
      f32.load
      local.tee 15
      f32.store offset=104
      local.get 13
      local.get 15
      f32.store offset=100
      local.get 13
      local.get 7
      f32.load offset=8
      local.tee 15
      f32.store offset=112
      local.get 13
      local.get 15
      f32.store offset=108
      local.get 13
      local.get 7
      f32.load offset=4
      local.tee 16
      f32.store offset=116
      local.get 7
      f32.load offset=12
      local.set 15
      local.get 13
      local.get 9
      i32.store offset=152
      local.get 13
      i32.const 0
      i32.store offset=148
      local.get 13
      v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
      v128.store offset=132 align=4
      local.get 13
      local.get 15
      f32.store offset=128
      local.get 13
      local.get 16
      f32.store offset=124
      local.get 13
      local.get 15
      f32.store offset=120
      local.get 2
      i32.load
      local.set 8
      local.get 2
      i32.const 0
      i32.store
      local.get 13
      local.get 8
      i32.store offset=36
      local.get 13
      local.get 2
      i32.load16_u offset=8
      i32.store16 offset=44
      local.get 13
      local.get 2
      i32.load offset=4
      i32.store offset=40
      local.get 12
      i32.load
      local.set 2
      local.get 12
      i32.const 0
      i32.store
      local.get 13
      local.get 2
      i32.store offset=32
      local.get 0
      local.get 1
      local.get 13
      i32.const 36
      i32.add
      local.get 3
      local.get 13
      i32.const 32
      i32.add
      local.get 4
      local.get 6
      local.get 5
      local.get 14
      i32.const 0
      local.get 7
      local.get 10
      select
      call $fn_6312
      block  ;; label = @2
        local.get 13
        i32.load offset=32
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 13
      i32.load offset=36
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 13
    i32.const 272
    i32.add
    global.set 0)
  ;; Function 6314
  ;; Public source: skgpu::ganesh::SurfaceDrawContext::setNeedsStencil() | src/gpu/ganesh/SurfaceDrawContext.cpp | match: exact
  (func $fn_6314 (type 0) (param i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load8_u offset=69
    local.set 2
    local.get 0
    i32.const 1
    i32.store8 offset=69
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.tee 2
      if (result i32)  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=20
        call_indirect (type 1)
      else
        i32.const 0
      end
      i32.const 1
      i32.store8 offset=5
      local.get 0
      i32.load offset=4
      i32.load offset=8
      i32.load offset=120
      i32.load offset=16
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 1
        i64.const 0
        i64.store offset=52 align=4
        local.get 1
        i32.const 0
        i32.store8 offset=60
        local.get 1
        i32.const 1845624
        i32.store offset=48
        local.get 1
        i32.const 864388
        v128.load align=4
        v128.store offset=64 align=4
        local.get 1
        i32.const 8
        i32.add
        local.tee 2
        local.get 0
        i32.load offset=8
        call $fn_486
        local.get 1
        i64.const 0
        i64.store offset=32 align=4
        local.get 1
        local.get 1
        i32.load offset=12
        f32.convert_i32_s
        f32.store offset=44
        local.get 1
        local.get 1
        i32.load offset=8
        f32.convert_i32_s
        f32.store offset=40
        local.get 0
        i32.load offset=4
        drop
        local.get 1
        i32.const 48
        i32.add
        i32.const 908636
        local.get 1
        i32.const 32
        i32.add
        i32.const 864360
        call $fn_2783
        local.set 3
        local.get 1
        i32.const 0
        i32.store offset=24
        local.get 0
        i32.const 0
        local.get 3
        local.get 2
        call $fn_454
        local.get 1
        i32.load offset=56
        local.set 0
        local.get 1
        i32.const 0
        i32.store offset=56
        local.get 0
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 1
        i32.load offset=52
        local.set 0
        local.get 1
        i32.const 0
        i32.store offset=52
        local.get 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        br 1 (;@1;)
      end
      local.get 0
      call $fn_1161
      i32.const 1
      i32.store offset=132
    end
    local.get 1
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 6315
  ;; Public source: GrClip::IsPixelAligned(SkRect const&) | src/gpu/ganesh/ClipStack.cpp (shared by several files) | match: exact
  (func $fn_6315 (type 1) (param i32) (result i32)
    (local f32 i32)
    block  ;; label = @1
      local.get 0
      f32.load
      local.tee 1
      f64.promote_f32
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.get 1
      f32.sub
      f32.abs
      f32.const 0x1.0624dep-10 (;=0.001;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=4
      local.tee 1
      f64.promote_f32
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.get 1
      f32.sub
      f32.abs
      f32.const 0x1.0624dep-10 (;=0.001;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=8
      local.tee 1
      f64.promote_f32
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.get 1
      f32.sub
      f32.abs
      f32.const 0x1.0624dep-10 (;=0.001;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=12
      local.tee 1
      f64.promote_f32
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.get 1
      f32.sub
      f32.abs
      f32.const 0x1.0624dep-10 (;=0.001;)
      f32.le
      local.set 2
    end
    local.get 2)
  ;; Function 6316
  ;; Public source: void skgpu::ganesh::SurfaceFillContext::clear<(SkAlphaType)2>(SkRGBA4f<(SkAlphaType)2> const&) | src/gpu/ganesh/GrBlurUtils.cpp (shared by several files) | match: exact
  (func $fn_6316 (type 2) (param i32 i32)
    (local i32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    f32.load
    local.tee 8
    local.set 4
    local.get 1
    f32.load offset=4
    local.tee 9
    local.set 5
    local.get 1
    f32.load offset=8
    local.tee 10
    local.set 6
    local.get 1
    f32.load offset=12
    local.tee 7
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=32
        br_table 1 (;@1;) 0 (;@2;) 1 (;@1;) 0 (;@2;)
      end
      f32.const 0x0p+0 (;=0;)
      local.set 4
      f32.const 0x0p+0 (;=0;)
      local.set 5
      f32.const 0x0p+0 (;=0;)
      local.set 6
      f32.const 0x0p+0 (;=0;)
      local.set 3
      local.get 7
      f32.const 0x0p+0 (;=0;)
      f32.eq
      br_if 0 (;@1;)
      local.get 10
      f32.const 0x1p+0 (;=1;)
      local.get 7
      f32.div
      local.tee 3
      f32.mul
      local.set 6
      local.get 9
      local.get 3
      f32.mul
      local.set 5
      local.get 8
      local.get 3
      f32.mul
      local.set 4
      local.get 7
      local.set 3
    end
    local.get 2
    local.get 6
    f32.store offset=24
    local.get 2
    local.get 3
    f32.store offset=28
    local.get 2
    local.get 5
    f32.store offset=20
    local.get 2
    local.get 4
    f32.store offset=16
    local.get 2
    local.get 2
    v128.load offset=16 align=4
    v128.store align=8
    local.get 0
    i32.const 0
    local.get 2
    i32.const 0
    call $fn_1602
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6317
  ;; Public source: GrQuad::bounds() const | src/gpu/ganesh/SurfaceDrawContext.cpp | match: exact
  (func $fn_6317 (type 2) (param i32 i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32)
    local.get 1
    i32.load offset=48
    i32.const 3
    i32.eq
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_1605
      return
    end
    local.get 0
    local.get 1
    f32.load offset=12
    local.tee 3
    local.get 1
    f32.load offset=8
    local.tee 4
    local.get 3
    local.get 4
    f32.lt
    select
    local.tee 2
    local.get 1
    f32.load offset=4
    local.tee 8
    local.get 1
    f32.load
    local.tee 9
    local.get 8
    local.get 9
    f32.lt
    select
    local.tee 5
    local.get 2
    local.get 5
    f32.lt
    select
    f32.store
    local.get 1
    f32.load offset=16
    local.set 2
    local.get 1
    f32.load offset=20
    local.set 5
    local.get 1
    f32.load offset=24
    local.set 6
    local.get 1
    f32.load offset=28
    local.set 7
    local.get 0
    local.get 3
    local.get 4
    local.get 3
    local.get 4
    f32.gt
    select
    local.tee 3
    local.get 8
    local.get 9
    local.get 8
    local.get 9
    f32.gt
    select
    local.tee 4
    local.get 3
    local.get 4
    f32.gt
    select
    f32.store offset=8
    local.get 0
    local.get 7
    local.get 6
    local.get 6
    local.get 7
    f32.lt
    select
    local.tee 3
    local.get 5
    local.get 2
    local.get 2
    local.get 5
    f32.lt
    select
    local.tee 4
    local.get 3
    local.get 4
    f32.gt
    select
    f32.store offset=12
    local.get 0
    local.get 7
    local.get 6
    local.get 6
    local.get 7
    f32.gt
    select
    local.tee 6
    local.get 5
    local.get 2
    local.get 2
    local.get 5
    f32.gt
    select
    local.tee 2
    local.get 2
    local.get 6
    f32.gt
    select
    f32.store offset=4)
  ;; Function 6318
  ;; Initial table slot: 7739, 7744
  (func $fn_6318 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1842092
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=48
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=36
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 1848112
    i32.store
    local.get 0
    i32.const 20
    i32.add
    call $fn_251
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $free)
  ;; Function 6319
  (func $fn_6319 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 7
    global.set 0
    local.get 2
    i32.load
    local.set 8
    local.get 2
    i32.const 0
    i32.store
    local.get 7
    local.get 8
    i32.store offset=36
    local.get 7
    local.get 2
    i32.load16_u offset=8
    i32.store16 offset=44
    local.get 7
    local.get 2
    i32.load offset=4
    i32.store offset=40
    local.get 3
    i32.load
    local.set 2
    local.get 3
    i32.const 0
    i32.store
    local.get 7
    local.get 2
    i32.store offset=24
    local.get 7
    local.get 3
    i32.load16_u offset=8
    i32.store16 offset=32
    local.get 7
    local.get 3
    i32.load offset=4
    i32.store offset=28
    local.get 5
    i32.load
    local.set 2
    local.get 5
    i32.const 0
    i32.store
    local.get 7
    local.get 2
    i32.store offset=4
    local.get 0
    local.get 1
    local.get 7
    i32.const 36
    i32.add
    local.get 7
    i32.const 24
    i32.add
    local.get 7
    i32.const 8
    i32.add
    local.get 4
    i32.const 2
    local.get 7
    i32.const 4
    i32.add
    call $fn_765
    local.tee 0
    call $fn_2781
    local.set 2
    local.get 0
    call $fn_251
    block  ;; label = @1
      local.get 7
      i32.load offset=4
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      call $free
    end
    block  ;; label = @1
      local.get 7
      i32.load offset=24
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 7
      i32.load offset=36
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 2
    i32.const 1842064
    i32.store
    local.get 2
    local.get 6
    i64.load align=4
    local.tee 12
    i64.store offset=52 align=4
    local.get 2
    local.get 6
    i64.load offset=8 align=4
    i64.store offset=60 align=4
    i32.const 0
    local.set 3
    local.get 12
    i32.wrap_i64
    i32.const 2
    i32.and
    if  ;; label = @1
      local.get 1
      i32.load offset=8
      i32.load offset=120
      local.set 0
      local.get 2
      i32.load offset=8
      local.tee 1
      if (result i32)  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=20
        call_indirect (type 1)
      else
        i32.const 0
      end
      local.set 1
      i32.const 0
      local.set 6
      global.get 0
      i32.const 16
      i32.sub
      local.tee 4
      global.set 0
      local.get 0
      local.get 1
      local.get 1
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 16
      i32.add
      local.get 0
      i32.load
      i32.load offset=24
      call_indirect (type 3)
      local.set 3
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.load offset=60
        local.tee 5
        local.get 3
        local.get 5
        i32.lt_s
        select
        local.tee 10
        i32.const 2
        i32.lt_s
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=22
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 4
          i32.const 8
          i32.add
          local.get 1
          local.get 1
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          call $fn_486
          local.get 1
          local.get 1
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          i32.const 16
          i32.add
          local.set 5
          local.get 4
          i32.load offset=12
          local.set 8
          local.get 4
          i32.load offset=8
          local.set 9
          i32.const 0
          local.set 3
          local.get 0
          i32.load8_u offset=21
          i32.const 2
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load
            i32.load offset=84
            call_indirect (type 1)
            local.set 3
          end
          local.get 5
          i32.load8_u offset=96
          i32.const 1
          i32.eq
          if (result i32)  ;; label = @4
            local.get 5
            local.get 5
            i32.load
            i32.load offset=12
            call_indirect (type 1)
          else
            i32.const 0
          end
          local.set 5
          local.get 9
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 8
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 5
          local.get 3
          local.get 3
          local.get 5
          i32.lt_u
          select
          local.tee 5
          i32.eqz
          br_if 1 (;@2;)
          i32.const 0
          local.set 3
          local.get 5
          i32.const -2147483648
          i32.gt_u
          local.tee 11
          i32.eqz
          if  ;; label = @4
            i32.const 1
            i32.const 0
            local.get 5
            i32.const 1
            i32.sub
            i32.clz
            i32.sub
            i32.shl
            local.set 3
          end
          local.get 11
          br_if 1 (;@2;)
          i32.const 1
          i32.const 0
          local.get 9
          i32.const 1
          i32.sub
          i32.clz
          i32.sub
          i32.shl
          i64.extend_i32_u
          i32.const 1
          i32.const 0
          local.get 8
          i32.const 1
          i32.sub
          i32.clz
          i32.sub
          i32.shl
          i64.extend_i32_u
          i64.mul
          local.tee 12
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          br_if 1 (;@2;)
          local.get 10
          i64.extend_i32_u
          local.get 3
          i64.extend_i32_u
          i64.mul
          local.tee 13
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          br_if 1 (;@2;)
          local.get 13
          i64.const 4294967295
          i64.and
          local.get 12
          i64.const 4294967295
          i64.and
          i64.mul
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 1
        local.get 0
        i32.load
        i32.load offset=80
        call_indirect (type 3)
        local.set 6
      end
      local.get 4
      i32.const 16
      i32.add
      global.set 0
      local.get 6
      local.set 3
    end
    local.get 2
    i32.const 0
    i32.store8 offset=69
    local.get 2
    local.get 3
    i32.store8 offset=68
    local.get 7
    i32.const 48
    i32.add
    global.set 0
    local.get 2)
  ;; Function 6320
  (func $fn_6320 (type 0) (param i32)
    (local i32)
    i32.const 16
    call $fn_357
    local.tee 1
    i32.const 1
    i32.store offset=8
    local.get 1
    i32.const 17
    i32.store offset=4
    local.get 1
    i32.const 0
    i32.store16 offset=12
    local.get 1
    i32.const 1836372
    i32.store
    local.get 1
    i32.const 1841988
    i32.store
    local.get 0
    local.get 1
    i32.store)
  ;; Function 6321
  ;; Initial table slot: 7701
  (func $fn_6321 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=148
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=132
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=124
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=120
      local.tee 1
      local.get 2
      i32.const 76
      i32.mul
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 1
        i32.load offset=40
        local.set 2
        local.get 1
        i32.const 0
        i32.store offset=40
        local.get 2
        if  ;; label = @3
          local.get 2
          call $fn_2759
          call $free
        end
        local.get 1
        i32.const 76
        i32.add
        local.tee 1
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=128
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=120
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 36
    i32.add
    call $fn_487
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 6322
  (func $fn_6322 (type 37) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      i32.const 1869100
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1869100
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1869096
      call $fn_445
      i32.store
      i32.const 1869100
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i32.const 1869096
    i32.load
    i32.store16 offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.const 1839652
    i32.store
    local.get 0
    i32.const 1841816
    i32.store
    local.get 0
    i32.const 0
    i32.store8 offset=40
    local.get 0
    local.get 1
    i32.store offset=36
    local.get 0
    local.get 0
    i32.load8_u offset=41
    i32.const 240
    i32.and
    i32.store8 offset=41
    local.get 0
    i64.const 8589934592
    i64.store offset=124 align=4
    local.get 0
    local.get 0
    i32.const 44
    i32.add
    local.tee 1
    i32.store offset=120
    local.get 4
    i32.load
    local.set 11
    local.get 4
    i32.const 0
    i32.store
    local.get 0
    local.get 11
    i32.store offset=132
    local.get 0
    local.get 4
    i32.load offset=4
    i32.store offset=136
    local.get 0
    local.get 4
    i32.load16_u offset=8
    i32.store16 offset=140
    local.get 0
    local.get 5
    i32.store offset=144
    local.get 6
    i32.load
    local.set 4
    local.get 6
    i32.const 0
    i32.store
    local.get 0
    i64.const 0
    i64.store offset=160 align=4
    local.get 0
    local.get 7
    i32.store offset=152
    local.get 0
    local.get 4
    i32.store offset=148
    i32.const 0
    local.set 4
    local.get 0
    i32.load offset=128
    i32.const 1
    i32.le_u
    if  ;; label = @1
      local.get 10
      i64.const 56512727
      i64.store offset=24
      local.get 10
      i32.const 76
      i32.store offset=16
      local.get 10
      i32.const 8
      i32.add
      local.get 10
      i32.const 16
      i32.add
      i32.const 1
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 10
      i32.load offset=12
      local.set 5
      local.get 10
      i32.load offset=8
      local.set 1
      block  ;; label = @2
        local.get 0
        i32.load offset=124
        i32.const 76
        i32.mul
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        i32.load offset=120
        local.get 4
        memory.copy
      end
      local.get 0
      i32.load8_u offset=128
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load offset=120
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 1
      i32.store offset=120
      local.get 0
      local.get 5
      i32.const 76
      i32.div_u
      i32.const 1
      i32.shl
      i32.const 1
      i32.or
      i32.store offset=128
      local.get 0
      i32.load offset=124
      local.set 4
    end
    local.get 0
    local.get 4
    i32.const 1
    i32.add
    i32.store offset=124
    local.get 1
    local.get 4
    i32.const 76
    i32.mul
    i32.add
    local.tee 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=40 align=4
    local.get 1
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 1
    i32.const 0
    i32.store offset=56
    local.get 1
    i64.const 69784829952
    i64.store offset=32 align=4
    local.get 1
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 1
    local.get 3
    v128.load offset=16 align=4
    v128.store offset=16 align=4
    local.get 1
    local.get 3
    i64.load offset=32 align=4
    i64.store offset=32 align=4
    local.get 1
    local.get 3
    v128.load align=4
    v128.store align=4
    local.get 1
    local.get 2
    v128.load align=4
    v128.store offset=60 align=4
    local.get 1
    local.get 8
    i32.store offset=40
    local.get 1
    local.get 9
    v128.load align=4
    v128.store offset=44 align=4
    local.get 3
    local.get 0
    i32.const 20
    i32.add
    local.get 1
    i32.const 44
    i32.add
    call $fn_259
    drop
    local.get 0
    i32.const 0
    i32.store16 offset=14
    local.get 10
    i32.const 32
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6323
  ;; Public source: skgpu::ganesh::(anonymous namespace)::AAConvexPathOp::programInfo() | src/gpu/ganesh/ops/AAConvexPathRenderer.cpp | match: exact
  ;; Initial table slot: 7697, 8358
  (func $fn_6323 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=144)
  ;; Function 6324
  ;; Public source: skgpu::ganesh::(anonymous namespace)::AAConvexPathOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const | src/gpu/ganesh/ops/AAConvexPathRenderer.cpp | match: exact
  ;; Initial table slot: 7692, 8353
  (func $fn_6324 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=144
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.load offset=124
      local.get 1
      call $fn_546
      return
    end
    local.get 0
    i32.load offset=36
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_596
    end)
  ;; Function 6325
  ;; Public source: skgpu::ganesh::RegionOp::(anonymous namespace)::RegionOpImpl::RegionOpImpl(GrProcessorSet*, SkRGBA4f<(SkAlphaType)2> const&, SkMatrix const&, SkRegion const&, GrAAType, GrUserStencilSettings const*) | src/gpu/ganesh/ops/RegionOp.cpp | match: likely
  (func $fn_6325 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 v128 v128 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      i32.const 1869092
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1869092
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1869088
      call $fn_445
      i32.store
      i32.const 1869092
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i32.const 1869088
    i32.load
    i32.store16 offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.const 1839652
    i32.store
    local.get 0
    i32.const 1841740
    i32.store
    local.get 0
    i32.const 36
    i32.add
    local.get 1
    local.get 5
    local.get 6
    call $fn_1418
    drop
    local.get 3
    v128.load offset=16 align=4
    local.set 8
    local.get 3
    i64.load offset=32 align=4
    local.set 10
    local.get 3
    v128.load align=4
    local.set 9
    local.get 0
    i64.const 0
    i64.store offset=140 align=4
    local.get 0
    local.get 0
    i32.const 88
    i32.add
    i32.store offset=124
    local.get 0
    i64.const 8589934593
    i64.store offset=128 align=4
    local.get 0
    local.get 10
    i64.store offset=80 align=4
    local.get 0
    i32.const -64
    i32.sub
    local.get 8
    v128.store align=4
    local.get 0
    local.get 9
    v128.store offset=48 align=4
    local.get 0
    i32.const 104
    i32.add
    local.tee 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 1
    i32.const -1
    i32.store offset=16
    local.get 0
    local.get 2
    v128.load align=4
    v128.store offset=88 align=4
    local.get 1
    local.get 4
    call $fn_1530
    local.get 7
    local.get 4
    v128.load align=4
    f32x4.convert_i32x4_s
    v128.store
    local.get 3
    local.get 0
    i32.const 20
    i32.add
    local.get 7
    call $fn_259
    drop
    local.get 0
    i32.const 0
    i32.store16 offset=14
    local.get 7
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6326
  ;; Public source: skgpu::ganesh::ShadowRRectOp::Make(GrRecordingContext*, unsigned int, SkMatrix const&, SkRRect const&, float, float) | src/gpu/ganesh/ops/ShadowRRectOp.cpp | match: likely
  (func $fn_6326 (type 251) (param i32 i32 i32 i32 f32 f32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 f32 f32 f32 f32)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      i32.const 1869076
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1869076
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1869072
      call $fn_514
      i32.store16
      i32.const 1869076
      i32.const 257
      i32.store16 align=1
    end
    local.get 6
    i32.const 0
    i32.store offset=196
    local.get 6
    i32.const 0
    i32.store offset=164
    local.get 6
    i32.const 57862
    i32.store offset=200
    local.get 6
    local.get 6
    i32.const 164
    i32.add
    local.tee 11
    i32.store offset=160
    local.get 6
    i32.const 1869072
    i32.load16_u
    i32.store offset=168
    local.get 6
    local.get 6
    i32.const 168
    i32.add
    i32.const 4
    i32.const 0
    call $fn_250
    i32.store offset=164
    local.get 6
    i32.const 148
    i32.add
    local.get 0
    i32.load offset=8
    i32.load offset=128
    local.tee 12
    local.get 6
    i32.const 160
    i32.add
    call $fn_2163
    block  ;; label = @1
      local.get 6
      i32.load offset=148
      local.tee 8
      if  ;; label = @2
        local.get 6
        i32.load16_u offset=156
        local.set 0
        local.get 6
        i32.load offset=152
        local.set 9
        br 1 (;@1;)
      end
      local.get 6
      i32.const 128
      i32.add
      local.tee 9
      i64.const 8589934593
      i64.store offset=4 align=4
      local.get 9
      i32.const 0
      i32.store
      local.get 9
      i64.const 4294967424
      i64.store offset=12 align=4
      local.get 6
      i32.const 96
      i32.add
      local.tee 8
      i32.const 0
      i32.store offset=8
      local.get 8
      i64.const 0
      i64.store align=4
      local.get 8
      i64.const 0
      i64.store offset=16 align=4
      local.get 8
      i32.const 0
      i32.store offset=12
      local.get 8
      i64.const 0
      i64.store offset=24 align=4
      local.get 8
      local.tee 10
      local.get 9
      i32.const 128
      call $via_image_encode_to_bytes_623
      i32.eqz
      if  ;; label = @2
        local.get 9
        local.get 8
        i32.load offset=8
        call $fn_3286
        unreachable
      end
      local.get 10
      i32.load offset=4
      local.set 8
      v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
      local.set 14
      v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
      local.set 16
      v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
      local.set 17
      v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
      local.set 18
      loop  ;; label = @2
        local.get 7
        local.get 8
        i32.add
        v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
        v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
        local.get 18
        f32x4.convert_i32x4_u
        v128.const i32x4 0xc2fe0000 0xc2fe0000 0xc2fe0000 0xc2fe0000
        f32x4.div
        v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
        f32x4.add
        local.tee 13
        local.get 13
        v128.const i32x4 0xc0800000 0xc0800000 0xc0800000 0xc0800000
        f32x4.mul
        f32x4.mul
        local.tee 13
        f32x4.extract_lane 0
        call $via_image_encode_to_bytes_404
        f32x4.splat
        local.get 13
        f32x4.extract_lane 1
        call $via_image_encode_to_bytes_404
        f32x4.replace_lane 1
        local.get 13
        f32x4.extract_lane 2
        call $via_image_encode_to_bytes_404
        f32x4.replace_lane 2
        local.get 13
        f32x4.extract_lane 3
        call $via_image_encode_to_bytes_404
        f32x4.replace_lane 3
        v128.const i32x4 0xbc9374bc 0xbc9374bc 0xbc9374bc 0xbc9374bc
        f32x4.add
        v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
        f32x4.mul
        local.tee 13
        f64x2.promote_low_f32x4
        v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
        f64x2.add
        f64x2.floor
        local.tee 15
        f64x2.extract_lane 0
        f32.demote_f64
        f32x4.splat
        local.get 15
        f64x2.extract_lane 1
        f32.demote_f64
        f32x4.replace_lane 1
        local.get 13
        v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
        f64x2.promote_low_f32x4
        v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
        f64x2.add
        f64x2.floor
        local.tee 13
        f64x2.extract_lane 0
        f32.demote_f64
        f32x4.replace_lane 2
        local.get 13
        f64x2.extract_lane 1
        f32.demote_f64
        f32x4.replace_lane 3
        f32x4.pmin
        f32x4.pmax
        i32x4.trunc_sat_f32x4_s
        v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
        v128.and
        v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
        v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
        local.get 17
        f32x4.convert_i32x4_u
        v128.const i32x4 0xc2fe0000 0xc2fe0000 0xc2fe0000 0xc2fe0000
        f32x4.div
        v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
        f32x4.add
        local.tee 13
        local.get 13
        v128.const i32x4 0xc0800000 0xc0800000 0xc0800000 0xc0800000
        f32x4.mul
        f32x4.mul
        local.tee 13
        f32x4.extract_lane 0
        call $via_image_encode_to_bytes_404
        f32x4.splat
        local.get 13
        f32x4.extract_lane 1
        call $via_image_encode_to_bytes_404
        f32x4.replace_lane 1
        local.get 13
        f32x4.extract_lane 2
        call $via_image_encode_to_bytes_404
        f32x4.replace_lane 2
        local.get 13
        f32x4.extract_lane 3
        call $via_image_encode_to_bytes_404
        f32x4.replace_lane 3
        v128.const i32x4 0xbc9374bc 0xbc9374bc 0xbc9374bc 0xbc9374bc
        f32x4.add
        v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
        f32x4.mul
        local.tee 13
        f64x2.promote_low_f32x4
        v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
        f64x2.add
        f64x2.floor
        local.tee 15
        f64x2.extract_lane 0
        f32.demote_f64
        f32x4.splat
        local.get 15
        f64x2.extract_lane 1
        f32.demote_f64
        f32x4.replace_lane 1
        local.get 13
        v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
        f64x2.promote_low_f32x4
        v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
        f64x2.add
        f64x2.floor
        local.tee 13
        f64x2.extract_lane 0
        f32.demote_f64
        f32x4.replace_lane 2
        local.get 13
        f64x2.extract_lane 1
        f32.demote_f64
        f32x4.replace_lane 3
        f32x4.pmin
        f32x4.pmax
        i32x4.trunc_sat_f32x4_s
        v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
        v128.and
        i16x8.narrow_i32x4_u
        v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
        v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
        local.get 16
        f32x4.convert_i32x4_u
        v128.const i32x4 0xc2fe0000 0xc2fe0000 0xc2fe0000 0xc2fe0000
        f32x4.div
        v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
        f32x4.add
        local.tee 13
        local.get 13
        v128.const i32x4 0xc0800000 0xc0800000 0xc0800000 0xc0800000
        f32x4.mul
        f32x4.mul
        local.tee 13
        f32x4.extract_lane 0
        call $via_image_encode_to_bytes_404
        f32x4.splat
        local.get 13
        f32x4.extract_lane 1
        call $via_image_encode_to_bytes_404
        f32x4.replace_lane 1
        local.get 13
        f32x4.extract_lane 2
        call $via_image_encode_to_bytes_404
        f32x4.replace_lane 2
        local.get 13
        f32x4.extract_lane 3
        call $via_image_encode_to_bytes_404
        f32x4.replace_lane 3
        v128.const i32x4 0xbc9374bc 0xbc9374bc 0xbc9374bc 0xbc9374bc
        f32x4.add
        v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
        f32x4.mul
        local.tee 13
        f64x2.promote_low_f32x4
        v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
        f64x2.add
        f64x2.floor
        local.tee 15
        f64x2.extract_lane 0
        f32.demote_f64
        f32x4.splat
        local.get 15
        f64x2.extract_lane 1
        f32.demote_f64
        f32x4.replace_lane 1
        local.get 13
        v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
        f64x2.promote_low_f32x4
        v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
        f64x2.add
        f64x2.floor
        local.tee 13
        f64x2.extract_lane 0
        f32.demote_f64
        f32x4.replace_lane 2
        local.get 13
        f64x2.extract_lane 1
        f32.demote_f64
        f32x4.replace_lane 3
        f32x4.pmin
        f32x4.pmax
        i32x4.trunc_sat_f32x4_s
        v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
        v128.and
        v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
        v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
        local.get 14
        f32x4.convert_i32x4_u
        v128.const i32x4 0xc2fe0000 0xc2fe0000 0xc2fe0000 0xc2fe0000
        f32x4.div
        v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
        f32x4.add
        local.tee 13
        local.get 13
        v128.const i32x4 0xc0800000 0xc0800000 0xc0800000 0xc0800000
        f32x4.mul
        f32x4.mul
        local.tee 13
        f32x4.extract_lane 0
        call $via_image_encode_to_bytes_404
        f32x4.splat
        local.get 13
        f32x4.extract_lane 1
        call $via_image_encode_to_bytes_404
        f32x4.replace_lane 1
        local.get 13
        f32x4.extract_lane 2
        call $via_image_encode_to_bytes_404
        f32x4.replace_lane 2
        local.get 13
        f32x4.extract_lane 3
        call $via_image_encode_to_bytes_404
        f32x4.replace_lane 3
        v128.const i32x4 0xbc9374bc 0xbc9374bc 0xbc9374bc 0xbc9374bc
        f32x4.add
        v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
        f32x4.mul
        local.tee 13
        f64x2.promote_low_f32x4
        v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
        f64x2.add
        f64x2.floor
        local.tee 15
        f64x2.extract_lane 0
        f32.demote_f64
        f32x4.splat
        local.get 15
        f64x2.extract_lane 1
        f32.demote_f64
        f32x4.replace_lane 1
        local.get 13
        v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
        f64x2.promote_low_f32x4
        v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
        f64x2.add
        f64x2.floor
        local.tee 13
        f64x2.extract_lane 0
        f32.demote_f64
        f32x4.replace_lane 2
        local.get 13
        f64x2.extract_lane 1
        f32.demote_f64
        f32x4.replace_lane 3
        f32x4.pmin
        f32x4.pmax
        i32x4.trunc_sat_f32x4_s
        v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
        v128.and
        i16x8.narrow_i32x4_u
        i8x16.narrow_i16x8_u
        v128.store align=1
        local.get 18
        v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
        i32x4.add
        local.set 18
        local.get 17
        v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
        i32x4.add
        local.set 17
        local.get 16
        v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
        i32x4.add
        local.set 16
        local.get 14
        v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
        i32x4.add
        local.set 14
        local.get 7
        i32.const 16
        i32.add
        local.tee 7
        i32.const 128
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 10
      i32.load
      local.tee 7
      if  ;; label = @2
        local.get 7
        i32.const 2
        i32.store8 offset=85
      end
      local.get 6
      i32.const 44
      i32.add
      local.get 6
      i32.const 12
      i32.add
      local.get 10
      call $fn_320
      local.tee 8
      call $fn_320
      local.tee 7
      i32.const 0
      i32.store offset=32
      local.get 6
      i32.const 80
      i32.add
      local.get 0
      local.get 7
      i32.const 0
      i32.const 1
      call $fn_1158
      local.get 6
      i32.load offset=80
      local.set 9
      local.get 6
      i32.const 0
      i32.store offset=80
      local.get 6
      i32.load offset=148
      local.set 0
      local.get 6
      local.get 9
      i32.store offset=148
      block  ;; label = @2
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 6
      local.get 6
      i32.load offset=84
      i32.store offset=152
      local.get 6
      local.get 6
      i32.load16_u offset=88
      i32.store16 offset=156
      block  ;; label = @2
        local.get 6
        i32.load offset=80
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 7
      i32.load offset=32
      local.tee 0
      if  ;; label = @2
        local.get 0
        i32.const 0
        call $via_image_make_copy_with_default_mipmaps_287
      end
      local.get 7
      call $fn_246
      local.get 8
      call $fn_246
      block (result i32)  ;; label = @2
        local.get 6
        i32.load offset=148
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 9
          i32.const 0
          local.set 8
          i32.const 12816
          br 1 (;@2;)
        end
        local.get 6
        i32.const 44
        i32.add
        local.get 12
        local.get 6
        i32.const 160
        i32.add
        local.get 6
        i32.const 148
        i32.add
        call $fn_2162
        local.get 6
        i32.load offset=44
        local.set 7
        local.get 6
        i32.const 0
        i32.store offset=44
        local.get 6
        i32.load offset=148
        local.set 0
        local.get 6
        local.get 7
        i32.store offset=148
        block  ;; label = @3
          local.get 0
          i32.eqz
          if  ;; label = @4
            local.get 6
            local.get 6
            i32.load offset=48
            i32.store offset=152
            local.get 6
            local.get 6
            i32.load16_u offset=52
            i32.store16 offset=156
            br 1 (;@3;)
          end
          local.get 0
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 6
          local.get 6
          i32.load offset=48
          i32.store offset=152
          local.get 6
          local.get 6
          i32.load16_u offset=52
          i32.store16 offset=156
          local.get 6
          i32.load offset=44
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
        local.get 6
        i32.load offset=148
        local.set 8
        local.get 6
        i32.const 0
        i32.store offset=148
        local.get 6
        i32.load offset=152
        local.set 9
        local.get 6
        i32.load16_u offset=156
      end
      local.set 0
      local.get 10
      call $fn_246
      local.get 6
      i32.const 128
      i32.add
      call $fn_211
      drop
      local.get 6
      i32.load offset=148
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 7
      local.get 7
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 6
      i32.load offset=196
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 7
      i32.load offset=4
      local.tee 10
      if  ;; label = @2
        local.get 7
        i32.load offset=12
        local.get 7
        i32.load offset=8
        local.get 10
        call_indirect (type 2)
      end
      local.get 7
      call $free
    end
    local.get 11
    local.get 6
    i32.load offset=160
    local.tee 7
    i32.ne
    if  ;; label = @1
      local.get 7
      call $free_if_nonzero_208
    end
    i32.const 0
    local.set 7
    block  ;; label = @1
      local.get 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=160 align=8
      local.get 2
      local.get 6
      i32.const 160
      i32.add
      local.get 3
      call $fn_259
      drop
      local.get 5
      local.get 2
      f32.load
      local.get 2
      f32.load offset=4
      f32.add
      local.tee 5
      f32.mul
      local.tee 19
      f32.const 0x0p+0 (;=0;)
      f32.ne
      if  ;; label = @2
        local.get 3
        f32.load offset=16
        local.get 5
        f32.mul
        local.get 3
        i32.load offset=48
        local.set 3
        i32.const 120
        call $allocate_or_abort_207
        local.set 2
        block  ;; label = @3
          i32.const 1869084
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1869084
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1869080
          call $fn_445
          i32.store
          i32.const 1869084
          i32.const 257
          i32.store16 align=1
        end
        local.get 19
        f32.abs
        local.set 19
        f32.abs
        local.set 5
        local.get 2
        i32.const 1869080
        i32.load
        i32.store16 offset=12
        local.get 2
        i64.const 0
        i64.store offset=4 align=4
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=4
        local.get 2
        i32.const 0
        i32.store offset=32
        local.get 2
        i32.const 1837944
        i32.store
        local.get 2
        i32.const 1839652
        i32.store
        local.get 2
        local.tee 7
        i64.const 0
        i64.store offset=112 align=4
        local.get 7
        local.get 0
        i32.store16 offset=108
        local.get 7
        local.get 9
        i32.store offset=104
        local.get 7
        local.get 8
        i32.store offset=100
        local.get 7
        i32.const 2
        i32.store offset=88
        local.get 7
        i32.const 1841652
        i32.store
        local.get 7
        local.get 7
        i32.const 36
        i32.add
        i32.store offset=80
        block (result i32)  ;; label = @3
          local.get 3
          i32.const 2
          i32.eq
          local.tee 2
          if  ;; label = @4
            local.get 5
            local.get 19
            f32.sub
            local.tee 19
            f32.const 0x0p+0 (;=0;)
            f32.gt
            br 1 (;@3;)
          end
          local.get 4
          local.get 5
          local.get 4
          local.get 5
          f32.gt
          select
          local.set 20
          local.get 19
          local.get 6
          f32.load offset=172
          local.get 6
          f32.load offset=164
          f32.sub
          local.tee 21
          local.get 6
          f32.load offset=168
          local.get 6
          f32.load offset=160
          f32.sub
          local.tee 22
          local.get 21
          local.get 22
          f32.lt
          select
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          f32.le
          i32.eqz
          if  ;; label = @4
            f32.const 0x0p+0 (;=0;)
            local.set 19
            i32.const 0
            br 1 (;@3;)
          end
          i32.const 2
          i32.const 1
          f32.const 0x0p+0 (;=0;)
          local.get 19
          local.get 20
          f32.sub
          local.tee 19
          local.get 19
          f32.const 0x0p+0 (;=0;)
          f32.lt
          select
          local.tee 19
          f32.const 0x0p+0 (;=0;)
          f32.gt
          select
        end
        local.set 0
        local.get 6
        v128.load offset=160 align=8
        local.set 14
        local.get 7
        local.get 4
        f32.store offset=52
        local.get 7
        local.get 19
        f32.store offset=48
        local.get 7
        local.get 20
        f32.store offset=44
        local.get 7
        local.get 5
        f32.store offset=40
        local.get 7
        local.get 1
        i32.store offset=36
        local.get 7
        i32.const 0
        i32.store16 offset=14
        local.get 7
        local.get 14
        v128.store offset=20 align=4
        local.get 6
        v128.load offset=160 align=8
        local.set 14
        local.get 7
        i32.const 1
        i32.store offset=84
        local.get 7
        local.get 2
        i32.store8 offset=76
        local.get 7
        local.get 0
        i32.store offset=72
        local.get 7
        local.get 14
        v128.store offset=56 align=4
        block (result i32)  ;; label = @3
          local.get 3
          i32.const 2
          i32.eq
          if  ;; label = @4
            i32.const 48
            i32.const 24
            local.get 0
            i32.const 1
            i32.eq
            local.tee 0
            select
            local.set 8
            i32.const 16
            i32.const 9
            local.get 0
            select
            br 1 (;@3;)
          end
          i32.const 72
          i32.const 78
          local.get 0
          select
          i32.const 96
          local.get 0
          i32.const 2
          i32.lt_u
          local.tee 0
          select
          local.set 8
          i32.const 24
          i32.const 28
          local.get 0
          select
        end
        local.set 0
        local.get 7
        local.get 8
        i32.store offset=96
        local.get 7
        local.get 0
        i32.store offset=92
        br 1 (;@1;)
      end
      local.get 8
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 8
      local.get 8
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 6
    i32.const 208
    i32.add
    global.set 0
    local.get 7)
  ;; Function 6327
  ;; Public source: (anonymous namespace)::DrawAtlasOpImpl::DrawAtlasOpImpl(GrProcessorSet*, SkRGBA4f<(SkAlphaType)2> const&, SkMatrix const&, GrAAType, int, SkRSXform const*, SkRect const*, unsigned int const*) | src/gpu/ganesh/ops/DrawAtlasOp.cpp | match: likely
  (func $fn_6327 (type 33) (param i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64 i64 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      i32.const 1869068
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1869068
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1869064
      call $fn_445
      i32.store
      i32.const 1869068
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i32.const 1869064
    i32.load
    i32.store16 offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.const 1839652
    i32.store
    local.get 0
    i64.const 8589934592
    i64.store offset=68 align=4
    local.get 0
    i32.const 1841520
    i32.store
    local.get 0
    local.get 0
    i32.const 36
    i32.add
    i32.store offset=64
    local.get 0
    i32.const 0
    i32.store8 offset=80
    local.get 0
    local.get 1
    i32.store offset=76
    local.get 0
    local.get 0
    i32.load8_u offset=81
    i32.const 240
    i32.and
    local.get 4
    i32.const 3
    i32.and
    i32.or
    i32.store8 offset=81
    local.get 0
    i64.const 69784829952
    i64.store offset=116 align=4
    local.get 0
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=100 align=4
    local.get 0
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=84 align=4
    local.get 0
    local.get 2
    v128.load align=4
    v128.store offset=124 align=4
    local.get 0
    i64.const 0
    i64.store offset=148 align=4
    local.get 0
    local.get 3
    i64.load offset=16 align=4
    i64.store offset=100 align=4
    local.get 0
    local.get 3
    v128.load align=4
    v128.store offset=84 align=4
    local.get 0
    local.get 3
    v128.load offset=24 align=4
    v128.store offset=108 align=4
    block  ;; label = @1
      local.get 0
      i32.load offset=68
      local.tee 4
      local.get 0
      i32.load offset=72
      i32.const 1
      i32.shr_u
      i32.lt_s
      if  ;; label = @2
        local.get 0
        i32.load offset=64
        local.set 1
        br 1 (;@1;)
      end
      local.get 4
      i32.const 153391689
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=68
        local.set 4
      end
      local.get 9
      i64.const 153391689
      i64.store offset=8
      local.get 9
      i32.const 28
      i32.store
      local.get 9
      i32.const 32
      i32.add
      local.get 9
      local.get 4
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 9
      i32.load offset=36
      local.set 11
      local.get 9
      i32.load offset=32
      local.set 1
      block  ;; label = @2
        local.get 0
        i32.load offset=68
        i32.const 28
        i32.mul
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        i32.load offset=64
        local.get 4
        memory.copy
      end
      local.get 0
      i32.load8_u offset=72
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load offset=64
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 1
      i32.store offset=64
      local.get 0
      local.get 11
      i32.const 28
      i32.div_u
      i32.const 1
      i32.shl
      i32.const 1
      i32.or
      i32.store offset=72
      local.get 0
      i32.load offset=68
      local.set 4
    end
    local.get 0
    local.get 4
    i32.const 1
    i32.add
    i32.store offset=68
    local.get 1
    local.get 4
    i32.const 28
    i32.mul
    i32.add
    local.tee 1
    i32.const 1
    i32.store offset=24
    local.get 1
    i64.const 0
    i64.store offset=16 align=4
    local.get 1
    local.get 2
    v128.load align=4
    v128.store align=4
    i32.const 0
    local.set 2
    local.get 0
    local.get 8
    i32.const 0
    i32.ne
    i32.store8 offset=144
    i32.const 2147483647
    i32.const 20
    i32.const 16
    local.get 8
    select
    local.tee 4
    i32.const 2
    i32.shl
    local.tee 11
    i32.div_u
    local.get 5
    i32.ge_s
    if  ;; label = @1
      local.get 0
      local.get 5
      i32.store offset=140
      local.get 1
      i32.const 0
      i32.store offset=20
      local.get 5
      local.get 11
      i32.mul
      local.tee 11
      local.get 1
      i32.load offset=24
      i32.const 1
      i32.shr_u
      i32.gt_s
      if  ;; label = @2
        local.get 9
        i64.const 2147483647
        i64.store offset=8
        local.get 9
        i32.const 1
        i32.store
        local.get 9
        i32.const 32
        i32.add
        local.get 9
        local.get 11
        f64.const 0x1p+0 (;=1;)
        call $fn_220
        local.get 9
        i32.load offset=36
        local.set 12
        local.get 9
        i32.load offset=32
        local.set 2
        block  ;; label = @3
          local.get 1
          i32.load offset=20
          local.tee 10
          i32.eqz
          br_if 0 (;@3;)
          local.get 10
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 1
          i32.load offset=16
          local.get 10
          memory.copy
        end
        local.get 1
        i32.load8_u offset=24
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 1
          i32.load offset=16
          call $free_if_nonzero_208
        end
        local.get 1
        local.get 2
        i32.store offset=16
        local.get 1
        i32.const 2147483647
        local.get 12
        local.get 12
        i32.const 2147483647
        i32.ge_u
        select
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=24
      end
      local.get 1
      local.get 11
      i32.store offset=20
      local.get 9
      v128.const i32x4 0x7f7fffff 0x7f7fffff 0xff7fffff 0xff7fffff
      v128.store offset=32
      local.get 1
      call $fn_449
      local.set 1
      local.get 5
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        i32.const 12
        i32.const 8
        local.get 8
        select
        local.set 11
        i32.const 0
        local.set 12
        f32.const 0x1.fffffep+127 (;=3.40282e+38;)
        local.set 23
        f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
        local.set 20
        local.get 1
        i32.const 24
        i32.shr_u
        local.tee 14
        i32.const 255
        i32.eq
        local.set 15
        f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
        local.set 21
        loop  ;; label = @3
          local.get 6
          local.get 12
          i32.const 4
          i32.shl
          local.tee 1
          i32.add
          local.set 10
          local.get 1
          local.get 7
          i32.add
          local.tee 1
          f32.load offset=8
          local.get 1
          f32.load
          f32.sub
          local.set 18
          local.get 1
          f32.load offset=12
          local.get 1
          f32.load offset=4
          f32.sub
          local.set 19
          local.get 10
          f32.load
          local.set 22
          local.get 10
          f32.load offset=4
          local.set 24
          local.get 10
          f32.load offset=8
          local.set 16
          local.get 9
          local.get 10
          f32.load offset=12
          local.tee 17
          f32.store offset=4
          local.get 9
          local.get 16
          f32.store
          local.get 9
          local.get 17
          local.get 18
          local.get 24
          f32.mul
          local.tee 25
          f32.add
          f32.store offset=20
          local.get 9
          local.get 16
          local.get 18
          local.get 22
          f32.mul
          local.tee 18
          f32.add
          f32.store offset=16
          local.get 9
          local.get 17
          local.get 19
          local.get 22
          f32.mul
          local.tee 22
          f32.add
          f32.store offset=12
          local.get 9
          local.get 17
          local.get 22
          local.get 25
          f32.add
          f32.add
          f32.store offset=28
          local.get 9
          local.get 16
          local.get 19
          local.get 24
          f32.neg
          f32.mul
          local.tee 17
          f32.add
          f32.store offset=8
          local.get 9
          local.get 16
          local.get 18
          local.get 17
          f32.add
          f32.add
          f32.store offset=24
          local.get 8
          if  ;; label = @4
            local.get 8
            local.get 12
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 10
            local.get 2
            local.get 15
            if (result i32)  ;; label = @5
              local.get 10
            else
              local.get 10
              i32.const 24
              i32.shr_u
              local.get 14
              i32.mul
              i32.const 128
              i32.add
              local.tee 13
              i32.const 8
              i32.shr_u
              local.get 13
              i32.add
              i32.const 16
              i32.shl
              i32.const -16777216
              i32.and
              local.get 10
              i32.const 16777215
              i32.and
              i32.or
            end
            call $fn_1969
            local.tee 10
            i32.store offset=68
            local.get 2
            local.get 10
            i32.store offset=48
            local.get 2
            local.get 10
            i32.store offset=28
            local.get 2
            local.get 10
            i32.store offset=8
          end
          local.get 2
          local.get 9
          i64.load
          local.tee 26
          i64.store align=4
          local.get 2
          local.get 11
          i32.add
          local.get 1
          i64.load align=4
          i64.store align=4
          local.get 9
          f32.load offset=32
          local.set 22
          local.get 2
          local.get 4
          i32.add
          local.tee 2
          local.get 9
          i64.load offset=8
          local.tee 27
          i64.store align=4
          local.get 1
          i32.load
          local.set 10
          local.get 2
          local.get 11
          i32.add
          local.tee 13
          local.get 1
          i32.load offset=12
          i32.store offset=4
          local.get 13
          local.get 10
          i32.store
          local.get 2
          local.get 4
          i32.add
          local.tee 2
          local.get 9
          i64.load offset=16
          local.tee 28
          i64.store align=4
          local.get 2
          local.get 11
          i32.add
          local.get 1
          i64.load offset=4 align=4
          i64.const 32
          i64.rotl
          i64.store align=4
          local.get 2
          local.get 4
          i32.add
          local.tee 2
          local.get 9
          i64.load offset=24
          local.tee 29
          i64.store align=4
          local.get 2
          local.get 11
          i32.add
          local.get 1
          i64.load offset=8 align=4
          i64.store align=4
          local.get 9
          local.get 21
          local.get 26
          i32.wrap_i64
          f32.reinterpret_i32
          local.tee 16
          local.get 16
          local.get 21
          f32.lt
          select
          local.tee 21
          local.get 27
          i32.wrap_i64
          f32.reinterpret_i32
          local.tee 17
          local.get 17
          local.get 21
          f32.lt
          select
          local.tee 21
          local.get 28
          i32.wrap_i64
          f32.reinterpret_i32
          local.tee 18
          local.get 18
          local.get 21
          f32.lt
          select
          local.tee 21
          local.get 29
          i32.wrap_i64
          f32.reinterpret_i32
          local.tee 19
          local.get 19
          local.get 21
          f32.lt
          select
          local.tee 21
          f32.store offset=40
          local.get 9
          local.get 22
          local.get 16
          local.get 16
          local.get 22
          f32.gt
          select
          local.tee 16
          local.get 17
          local.get 16
          local.get 17
          f32.lt
          select
          local.tee 16
          local.get 18
          local.get 16
          local.get 18
          f32.lt
          select
          local.tee 16
          local.get 19
          local.get 16
          local.get 19
          f32.lt
          select
          f32.store offset=32
          local.get 9
          local.get 20
          local.get 26
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          f32.reinterpret_i32
          local.tee 16
          local.get 16
          local.get 20
          f32.lt
          select
          local.tee 20
          local.get 27
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          f32.reinterpret_i32
          local.tee 17
          local.get 17
          local.get 20
          f32.lt
          select
          local.tee 20
          local.get 28
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          f32.reinterpret_i32
          local.tee 18
          local.get 18
          local.get 20
          f32.lt
          select
          local.tee 20
          local.get 29
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          f32.reinterpret_i32
          local.tee 19
          local.get 19
          local.get 20
          f32.lt
          select
          local.tee 20
          f32.store offset=44
          local.get 9
          local.get 23
          local.get 16
          local.get 16
          local.get 23
          f32.gt
          select
          local.tee 16
          local.get 17
          local.get 16
          local.get 17
          f32.lt
          select
          local.tee 16
          local.get 18
          local.get 16
          local.get 18
          f32.lt
          select
          local.tee 16
          local.get 19
          local.get 16
          local.get 19
          f32.lt
          select
          local.tee 23
          f32.store offset=36
          local.get 2
          local.get 4
          i32.add
          local.set 2
          local.get 12
          i32.const 1
          i32.add
          local.tee 12
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      local.get 0
      i32.const 20
      i32.add
      local.get 9
      i32.const 32
      i32.add
      call $fn_259
      drop
      local.get 0
      i32.const 0
      i32.store16 offset=14
    end
    local.get 9
    i32.const 48
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6328
  ;; Public source: SkMeshSpecification::Varying* std::__2::vector<SkMeshSpecification::Varying, std::__2::allocator<SkMeshSpecification::Varying>>::__push_back_slow_path<SkMeshSpecification::Varying>(SkMeshSpecification::Varying&&) | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: likely
  (func $fn_6328 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.get 0
      i32.load
      local.tee 3
      i32.sub
      local.tee 5
      i32.const 3
      i32.shr_s
      i32.const 1
      i32.add
      local.tee 2
      i32.const 536870912
      i32.lt_u
      if  ;; label = @2
        i32.const 536870911
        local.get 0
        i32.load offset=8
        local.get 3
        i32.sub
        local.tee 3
        i32.const 2
        i32.shr_s
        local.tee 4
        local.get 2
        local.get 2
        local.get 4
        i32.lt_u
        select
        local.get 3
        i32.const 2147483640
        i32.ge_u
        select
        local.tee 2
        i32.const 536870912
        i32.ge_u
        br_if 1 (;@1;)
        local.get 2
        i32.const 3
        i32.shl
        local.tee 7
        call $allocate_or_abort_207
        local.tee 8
        local.get 5
        i32.add
        local.tee 4
        local.get 1
        i32.load
        i32.store
        local.get 4
        i32.const 4
        i32.add
        local.get 1
        i32.const 4
        i32.add
        call $fn_234
        drop
        local.get 4
        local.get 0
        i32.load
        local.tee 2
        local.get 0
        i32.load offset=4
        local.tee 6
        i32.sub
        i32.add
        local.set 5
        local.get 2
        local.get 6
        i32.ne
        if  ;; label = @3
          local.get 2
          local.set 3
          local.get 5
          local.set 1
          loop  ;; label = @4
            local.get 1
            local.get 3
            i32.load
            i32.store
            local.get 1
            i32.const 4
            i32.add
            local.get 3
            i32.const 4
            i32.add
            call $fn_234
            drop
            local.get 1
            i32.const 8
            i32.add
            local.set 1
            local.get 3
            i32.const 8
            i32.add
            local.tee 3
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          loop  ;; label = @4
            local.get 2
            i32.const 4
            i32.add
            call $fn_209
            drop
            local.get 2
            i32.const 8
            i32.add
            local.tee 2
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 0
          i32.load
          local.set 2
        end
        local.get 0
        local.get 4
        i32.const 8
        i32.add
        local.tee 1
        i32.store offset=4
        local.get 0
        local.get 5
        i32.store
        local.get 0
        i32.load offset=8
        drop
        local.get 0
        local.get 7
        local.get 8
        i32.add
        i32.store offset=8
        local.get 2
        if  ;; label = @3
          local.get 2
          call $free
        end
        local.get 1
        return
      end
      call $fn_225
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 6329
  ;; Public source: SkMeshSpecification::Attribute* std::__2::vector<SkMeshSpecification::Attribute, std::__2::allocator<SkMeshSpecification::Attribute>>::__push_back_slow_path<SkMeshSpecification::Attribute>(SkMeshSpecification::Attribute&&) | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: likely
  (func $fn_6329 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.get 0
      i32.load
      local.tee 3
      i32.sub
      local.tee 5
      i32.const 12
      i32.div_s
      i32.const 1
      i32.add
      local.tee 2
      i32.const 357913942
      i32.lt_u
      if  ;; label = @2
        i32.const 357913941
        local.get 0
        i32.load offset=8
        local.get 3
        i32.sub
        i32.const 12
        i32.div_s
        local.tee 3
        i32.const 1
        i32.shl
        local.tee 4
        local.get 2
        local.get 2
        local.get 4
        i32.lt_u
        select
        local.get 3
        i32.const 178956970
        i32.ge_u
        select
        local.tee 2
        i32.const 357913942
        i32.ge_u
        br_if 1 (;@1;)
        local.get 2
        i32.const 12
        i32.mul
        local.tee 7
        call $allocate_or_abort_207
        local.tee 8
        local.get 5
        i32.add
        local.tee 4
        local.get 1
        i64.load align=4
        i64.store align=4
        local.get 4
        i32.const 8
        i32.add
        local.get 1
        i32.const 8
        i32.add
        call $fn_234
        drop
        local.get 4
        local.get 0
        i32.load offset=4
        local.tee 6
        local.get 0
        i32.load
        local.tee 2
        i32.sub
        i32.const -12
        i32.div_s
        i32.const 12
        i32.mul
        i32.add
        local.set 5
        local.get 2
        local.get 6
        i32.ne
        if  ;; label = @3
          local.get 2
          local.set 3
          local.get 5
          local.set 1
          loop  ;; label = @4
            local.get 1
            local.get 3
            i64.load align=4
            i64.store align=4
            local.get 1
            i32.const 8
            i32.add
            local.get 3
            i32.const 8
            i32.add
            call $fn_234
            drop
            local.get 1
            i32.const 12
            i32.add
            local.set 1
            local.get 3
            i32.const 12
            i32.add
            local.tee 3
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          loop  ;; label = @4
            local.get 2
            i32.const 8
            i32.add
            call $fn_209
            drop
            local.get 2
            i32.const 12
            i32.add
            local.tee 2
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 0
          i32.load
          local.set 2
        end
        local.get 0
        local.get 4
        i32.const 12
        i32.add
        local.tee 1
        i32.store offset=4
        local.get 0
        local.get 5
        i32.store
        local.get 0
        i32.load offset=8
        drop
        local.get 0
        local.get 7
        local.get 8
        i32.add
        i32.store offset=8
        local.get 2
        if  ;; label = @3
          local.get 2
          call $free
        end
        local.get 1
        return
      end
      call $fn_225
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 6330
  ;; Public source: (anonymous namespace)::MeshGP::Impl::MeshCallbacks::defineStruct(char const*) | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: likely
  ;; Initial table slot: 7643, 7644
  (func $fn_6330 (type 2) (param i32 i32)
    local.get 0
    i32.load offset=12
    local.tee 0
    i32.load offset=88
    i32.const 1
    i32.le_s
    if  ;; label = @1
      unreachable
    end
    local.get 0
    i32.load offset=84
    i32.const 4
    i32.add
    local.get 1
    call $fn_224)
  ;; Function 6331
  ;; Public source: (anonymous namespace)::MeshGP::Impl::~Impl() | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: exact
  ;; Initial table slot: 7628
  (func $fn_6331 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1841360
    i32.store
    local.get 0
    i32.load8_u offset=136
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=128
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=80
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=76
      local.tee 1
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        i32.load
        local.set 3
        local.get 1
        i32.const 0
        i32.store
        local.get 3
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 1
        i32.const 4
        i32.add
        local.tee 1
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=84
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=76
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 1839628
    i32.store
    local.get 0
    i32.load offset=12
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load
        local.get 1
        i32.const 48
        i32.add
        call $fn_209
        drop
        local.get 1
        i32.const 44
        i32.add
        call $fn_209
        drop
        local.get 1
        i32.const 40
        i32.add
        call $fn_209
        drop
        local.get 1
        call $free
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=4
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 2
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      drop
      local.get 2
      call $free
    end
    local.get 0)
  ;; Function 6332
  ;; Initial table slot: 7616
  (func $fn_6332 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1841292
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=140
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=72
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=76
      local.get 0
      i32.load offset=80
      drop
      local.get 1
      call $free
    end
    local.get 0
    i32.load offset=64
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=60
      local.tee 1
      local.get 2
      i32.const 7
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 1
        i32.const 16
        i32.add
        local.tee 2
        i32.load8_u offset=80
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load
          call_indirect (type 1)
          drop
        end
        local.get 2
        i32.const 0
        i32.store8 offset=80
        local.get 1
        i32.const 128
        i32.add
        local.tee 1
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=68
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=60
      call $free_if_nonzero_208
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=48
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=8
        local.get 2
        call_indirect (type 2)
      end
      local.get 1
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=44
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      call $via_picture_recorder_finish_1749
      call $free
    end
    local.get 0)
  ;; Function 6333
  ;; Public source: SkMatrix::isFinite() const | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: exact
  (func $fn_6333 (type 1) (param i32) (result i32)
    (local f32)
    local.get 0
    f32.load
    local.tee 1
    local.get 1
    f32.sub
    local.get 0
    f32.load offset=4
    f32.mul
    local.get 0
    f32.load offset=8
    f32.mul
    local.get 0
    f32.load offset=12
    f32.mul
    local.get 0
    f32.load offset=16
    f32.mul
    local.get 0
    f32.load offset=20
    f32.mul
    local.get 0
    f32.load offset=24
    f32.mul
    local.get 0
    f32.load offset=28
    f32.mul
    local.get 0
    f32.load offset=32
    f32.mul
    local.tee 1
    local.get 1
    f32.eq)
  ;; Function 6334
  ;; Initial table slot: 7593
  (func $fn_6334 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=192
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=188
      local.tee 1
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 1
        i32.load
        local.set 2
        local.get 1
        i32.const 0
        i32.store
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 1
        i32.const 4
        i32.add
        local.tee 1
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=196
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=188
      call $free_if_nonzero_208
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=168
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=8
        local.get 2
        call_indirect (type 2)
      end
      local.get 1
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=108
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=100
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=96
      local.tee 1
      local.get 2
      i32.const 44
      i32.mul
      i32.add
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load
          local.tee 2
          i32.eqz
          if  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=8
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const -1
              i32.atomic.rmw.add offset=8
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.const 4
              i32.add
              local.get 2
              i32.load offset=4
              i32.load offset=8
              call_indirect (type 0)
            end
            block  ;; label = @5
              local.get 1
              i32.load offset=4
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const -1
              i32.atomic.rmw.add offset=8
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.const 4
              i32.add
              local.get 2
              i32.load offset=4
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 1
            i32.load
            local.tee 2
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 2
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          call $free
        end
        local.get 1
        i32.const 44
        i32.add
        local.tee 1
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=104
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=96
      call $free_if_nonzero_208
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=44
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      call $via_picture_recorder_finish_1749
      call $free
    end
    local.get 0
    i32.const 36
    i32.add
    call $fn_487
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 6335
  (func $fn_6335 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 0
    i64.const 0
    i64.store offset=16 align=4
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 0
      i32.load offset=4
      local.set 2
      local.get 0
      local.get 4
      i32.const 4
      i32.sub
      i32.store offset=4
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add offset=8
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.const 4
      i32.add
      local.get 2
      i32.load offset=4
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 0
      i32.load offset=8
      local.set 2
      local.get 0
      local.get 4
      i32.const 4
      i32.sub
      i32.store offset=8
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add offset=8
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.const 4
      i32.add
      local.get 2
      i32.load offset=4
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    local.get 1
    i32.load offset=40
    i32.store offset=12
    local.get 0
    local.get 1
    i32.load offset=36
    i32.store offset=20
    local.get 0
    local.get 1
    i32.load offset=48
    i32.store offset=16
    local.get 0
    local.get 1
    i32.load offset=44
    i32.store offset=24
    local.get 0
    i32.load offset=4
    local.tee 2
    local.get 2
    i32.load
    i32.load offset=8
    call_indirect (type 1)
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 2
      local.get 2
      i32.load
      i32.load offset=8
      call_indirect (type 1)
      local.set 2
      local.get 1
      i32.load
      i32.load offset=60
      local.get 0
      i32.load offset=12
      i32.mul
      local.set 1
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 3
          i32.const 12
          i32.add
          local.get 2
          local.get 0
          i32.load offset=20
          i32.add
          local.get 1
          call $fn_395
          br 1 (;@2;)
        end
        local.get 3
        i32.const 12
        i32.add
        local.get 1
        call $fn_964
      end
      local.get 3
      i32.load offset=12
      local.set 2
      i32.const 16
      call $allocate_or_abort_207
      local.tee 1
      local.get 2
      i32.store offset=12
      local.get 1
      i32.const 1
      i32.store offset=8
      local.get 1
      i32.const 936880
      i32.store offset=4
      local.get 1
      i32.const 936848
      i32.store
      local.get 0
      i32.load offset=4
      local.set 2
      local.get 0
      local.get 1
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add offset=8
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        i32.const 4
        i32.add
        local.get 2
        i32.load offset=4
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 0
      i32.const 0
      i32.store offset=20
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 1)
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.tee 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 1)
      local.set 1
      local.get 0
      i32.load offset=16
      i32.const 1
      i32.shl
      local.set 2
      block  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 3
          i32.const 12
          i32.add
          local.get 1
          local.get 0
          i32.load offset=24
          i32.add
          local.get 2
          call $fn_395
          br 1 (;@2;)
        end
        local.get 3
        i32.const 12
        i32.add
        local.get 2
        call $fn_964
      end
      local.get 3
      i32.load offset=12
      local.set 2
      i32.const 16
      call $allocate_or_abort_207
      local.tee 1
      local.get 2
      i32.store offset=12
      local.get 1
      i32.const 1
      i32.store offset=8
      local.get 1
      i32.const 936820
      i32.store offset=4
      local.get 1
      i32.const 936788
      i32.store
      local.get 0
      i32.load offset=8
      local.set 2
      local.get 0
      local.get 1
      i32.store offset=8
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add offset=8
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        i32.const 4
        i32.add
        local.get 2
        i32.load offset=4
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 0
      i32.const 0
      i32.store offset=24
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6336
  (func $fn_6336 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 v128 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      i32.const 1869028
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1869028
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1869024
      call $fn_445
      i32.store
      i32.const 1869028
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i32.const 1869024
    i32.load
    i32.store16 offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.const 1839652
    i32.store
    local.get 0
    i32.const 1841144
    i32.store
    local.get 0
    i32.const 0
    i32.store8 offset=40
    local.get 0
    local.get 1
    i32.store offset=36
    local.get 0
    local.get 0
    i32.load8_u offset=41
    i32.const 240
    i32.and
    local.get 5
    i32.const 3
    i32.and
    i32.or
    i32.store8 offset=41
    local.get 0
    i64.const 8589934592
    i64.store offset=100 align=4
    local.get 0
    local.get 0
    i32.const 52
    i32.add
    i32.store offset=96
    local.get 0
    i32.const 0
    i32.store8 offset=48
    local.get 0
    i32.const 0
    i32.store offset=44
    local.get 6
    i32.load
    local.set 1
    local.get 6
    i32.const 0
    i32.store
    local.get 0
    local.get 1
    i32.store offset=108
    local.get 0
    local.get 2
    v128.load align=4
    v128.store offset=112 align=4
    local.get 0
    local.get 7
    v128.load offset=8 align=4
    v128.store offset=136 align=4
    local.get 0
    local.get 7
    i64.load align=4
    i64.store offset=128 align=4
    local.get 7
    v128.load offset=24 align=4
    local.set 9
    local.get 0
    i32.const 0
    i32.store offset=168
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=180 align=4
    local.get 0
    i32.const 1
    i32.store offset=196
    local.get 0
    local.get 9
    v128.store offset=152 align=4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                i32.const 2
                i32.const 0
                local.get 3
                i32.load
                local.tee 1
                i32.load offset=16
                select
                local.get 1
                i32.load offset=20
                i32.const 0
                i32.ne
                i32.or
                i32.const 1
                i32.sub
                br_table 1 (;@5;) 2 (;@4;) 3 (;@3;) 0 (;@6;)
              end
              block  ;; label = @6
                i32.const 1869036
                i32.atomic.load8_u
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                i32.const 1869036
                call $fn_215
                i32.eqz
                br_if 0 (;@6;)
                i32.const 1869032
                i32.const 0
                i32.const 0
                call $fn_2777
                i32.store
                i32.const 1869036
                i32.const 257
                i32.store16 align=1
              end
              i32.const 1869032
              i32.load
              local.tee 1
              if  ;; label = @6
                local.get 1
                i32.const 1
                i32.atomic.rmw.add
                drop
              end
              local.get 0
              i32.load offset=44
              local.set 7
              local.get 0
              local.get 1
              i32.store offset=44
              local.get 7
              i32.eqz
              br_if 4 (;@1;)
              local.get 7
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.eq
              br_if 3 (;@2;)
              br 4 (;@1;)
            end
            block  ;; label = @5
              i32.const 1869044
              i32.atomic.load8_u
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              i32.const 1869044
              call $fn_215
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1869040
              i32.const 1
              i32.const 0
              call $fn_2777
              i32.store
              i32.const 1869044
              i32.const 257
              i32.store16 align=1
            end
            i32.const 1869040
            i32.load
            local.tee 1
            if  ;; label = @5
              local.get 1
              i32.const 1
              i32.atomic.rmw.add
              drop
            end
            local.get 0
            i32.load offset=44
            local.set 7
            local.get 0
            local.get 1
            i32.store offset=44
            local.get 7
            i32.eqz
            br_if 3 (;@1;)
            local.get 7
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.eq
            br_if 2 (;@2;)
            br 3 (;@1;)
          end
          block  ;; label = @4
            i32.const 1869052
            i32.atomic.load8_u
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            i32.const 1869052
            call $fn_215
            i32.eqz
            br_if 0 (;@4;)
            i32.const 1869048
            i32.const 0
            i32.const 1
            call $fn_2777
            i32.store
            i32.const 1869052
            i32.const 257
            i32.store16 align=1
          end
          i32.const 1869048
          i32.load
          local.tee 1
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 0
          i32.load offset=44
          local.set 7
          local.get 0
          local.get 1
          i32.store offset=44
          local.get 7
          i32.eqz
          br_if 2 (;@1;)
          local.get 7
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.eq
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        block  ;; label = @3
          i32.const 1869060
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1869060
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1869056
          i32.const 1
          i32.const 1
          call $fn_2777
          i32.store
          i32.const 1869060
          i32.const 257
          i32.store16 align=1
        end
        i32.const 1869056
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 0
        i32.load offset=44
        local.set 7
        local.get 0
        local.get 1
        i32.store offset=44
        local.get 7
        i32.eqz
        br_if 1 (;@1;)
        local.get 7
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 7
      call $via_picture_recorder_finish_1749
      call $free
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 0
            local.get 4
            i32.load8_u
            local.tee 4
            i32.store8 offset=49
            local.get 3
            i32.load
            local.set 6
            br 1 (;@3;)
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.load
                local.tee 6
                i32.load offset=48
                br_table 0 (;@6;) 1 (;@5;) 4 (;@2;) 2 (;@4;)
              end
              i32.const 0
              local.set 4
              local.get 0
              i32.const 0
              i32.store8 offset=49
              br 2 (;@3;)
            end
            i32.const 1
            local.set 4
            local.get 0
            i32.const 1
            i32.store8 offset=49
            br 1 (;@3;)
          end
          local.get 0
          i32.load8_u offset=49
          local.set 4
        end
        local.get 0
        i32.const 128
        i32.add
        local.get 0
        i32.const 20
        i32.add
        local.get 6
        i32.const 24
        i32.add
        call $fn_259
        drop
        local.get 0
        i32.const 2
        i32.const 0
        local.get 4
        i32.const 2
        i32.sub
        i32.const 255
        i32.and
        i32.const 3
        i32.lt_u
        select
        i32.store16 offset=14
        block  ;; label = @3
          local.get 0
          i32.load offset=100
          local.tee 6
          local.get 0
          i32.load offset=104
          i32.const 1
          i32.shr_u
          i32.lt_s
          if  ;; label = @4
            local.get 3
            i32.load
            local.set 2
            local.get 0
            i32.load offset=96
            local.get 3
            i32.const 0
            i32.store
            local.get 6
            i32.const 44
            i32.mul
            i32.add
            local.tee 1
            local.get 2
            i32.store
            local.get 1
            local.get 0
            i64.load offset=128 align=4
            i64.store offset=4 align=4
            local.get 1
            local.get 0
            v128.load offset=136 align=4
            v128.store offset=12 align=4
            local.get 1
            local.get 0
            v128.load offset=152 align=4
            v128.store offset=28 align=4
            br 1 (;@3;)
          end
          local.get 6
          i32.const 97612893
          i32.ge_u
          if  ;; label = @4
            call $fn_230
            local.get 0
            i32.load offset=100
            local.set 6
          end
          local.get 8
          i64.const 97612893
          i64.store offset=24
          local.get 8
          i32.const 44
          i32.store offset=16
          local.get 8
          i32.const 8
          i32.add
          local.get 8
          i32.const 16
          i32.add
          local.get 6
          i32.const 1
          i32.add
          f64.const 0x1.8p+0 (;=1.5;)
          call $fn_220
          local.get 3
          i32.load
          local.set 2
          local.get 0
          i32.load offset=100
          local.set 1
          local.get 8
          i32.load offset=8
          local.get 3
          i32.const 0
          i32.store
          local.get 1
          i32.const 44
          i32.mul
          i32.add
          local.tee 1
          local.get 2
          i32.store
          local.get 1
          local.get 0
          v128.load offset=152 align=4
          v128.store offset=28 align=4
          local.get 1
          local.get 0
          v128.load offset=136 align=4
          v128.store offset=12 align=4
          local.get 1
          local.get 0
          i64.load offset=128 align=4
          i64.store offset=4 align=4
          local.get 8
          i64.load offset=8
          local.tee 10
          i64.const 32
          i64.shr_u
          local.set 11
          local.get 10
          i32.wrap_i64
          local.set 1
          block  ;; label = @4
            local.get 0
            i32.load offset=100
            i32.const 44
            i32.mul
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            local.get 0
            i32.load offset=96
            local.get 2
            memory.copy
          end
          local.get 0
          i32.load8_u offset=104
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            i32.load offset=96
            call $free_if_nonzero_208
          end
          local.get 0
          local.get 1
          i32.store offset=96
          local.get 0
          local.get 11
          i32.wrap_i64
          i32.const 44
          i32.div_u
          i32.const 1
          i32.shl
          i32.const 1
          i32.or
          i32.store offset=104
        end
        local.get 0
        local.get 0
        i32.load offset=100
        i32.const 1
        i32.add
        local.tee 1
        i32.store offset=100
        local.get 1
        br_if 1 (;@1;)
      end
      unreachable
    end
    local.get 0
    local.get 0
    i32.load offset=96
    local.get 1
    i32.const 44
    i32.mul
    i32.add
    local.tee 2
    i32.const 44
    i32.sub
    i32.load
    local.tee 1
    i32.const 40
    i32.add
    local.get 2
    i32.const 32
    i32.sub
    local.get 1
    select
    i32.load
    i32.store offset=172
    local.get 0
    local.get 1
    i32.const 44
    i32.add
    local.get 2
    i32.const 28
    i32.sub
    local.get 1
    select
    i32.load
    i32.store offset=176
    local.get 8
    i32.const 32
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6337
  (func $fn_6337 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 v128 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      i32.const 1869028
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1869028
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1869024
      call $fn_445
      i32.store
      i32.const 1869028
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i32.const 1869024
    i32.load
    i32.store16 offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.const 1839652
    i32.store
    local.get 0
    i32.const 1841144
    i32.store
    local.get 0
    i32.const 0
    i32.store8 offset=40
    local.get 0
    local.get 1
    i32.store offset=36
    local.get 0
    local.get 0
    i32.load8_u offset=41
    i32.const 240
    i32.and
    local.get 5
    i32.const 3
    i32.and
    i32.or
    i32.store8 offset=41
    local.get 0
    i32.const 0
    i32.store8 offset=48
    local.get 0
    i32.const 0
    i32.store offset=44
    i32.const 0
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load offset=52
            br_table 1 (;@3;) 0 (;@4;) 2 (;@2;)
          end
          i32.const 1
          local.set 5
        end
        local.get 0
        i64.const 8589934592
        i64.store offset=100 align=4
        local.get 0
        local.get 5
        i32.store8 offset=49
        local.get 0
        local.get 0
        i32.const 52
        i32.add
        local.tee 1
        i32.store offset=96
        local.get 6
        i32.load
        local.set 5
        local.get 6
        i32.const 0
        i32.store
        local.get 0
        local.get 5
        i32.store offset=108
        local.get 0
        local.get 2
        v128.load align=4
        v128.store offset=112 align=4
        local.get 0
        local.get 7
        v128.load offset=8 align=4
        v128.store offset=136 align=4
        local.get 0
        local.get 7
        i64.load align=4
        i64.store offset=128 align=4
        local.get 7
        v128.load offset=24 align=4
        local.set 9
        local.get 0
        i32.const 0
        i32.store offset=168
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=180 align=4
        local.get 0
        i32.const 1
        i32.store offset=196
        local.get 0
        local.get 9
        v128.store offset=152 align=4
        block  ;; label = @3
          local.get 0
          i32.load offset=104
          i32.const 2
          i32.ge_u
          if  ;; label = @4
            local.get 1
            local.get 3
            call $fn_6335
            br 1 (;@3;)
          end
          local.get 8
          i64.const 97612893
          i64.store offset=40
          local.get 8
          i32.const 44
          i32.store offset=32
          local.get 8
          i32.const 24
          i32.add
          local.get 8
          i32.const 32
          i32.add
          i32.const 1
          f64.const 0x1.8p+0 (;=1.5;)
          call $fn_220
          local.get 8
          i32.load offset=24
          local.get 0
          i32.load offset=100
          i32.const 44
          i32.mul
          i32.add
          local.get 3
          call $fn_6335
          local.get 8
          i64.load offset=24
          local.tee 10
          i64.const 32
          i64.shr_u
          local.set 11
          local.get 10
          i32.wrap_i64
          local.set 1
          block  ;; label = @4
            local.get 0
            i32.load offset=100
            i32.const 44
            i32.mul
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            local.get 0
            i32.load offset=96
            local.get 2
            memory.copy
          end
          local.get 0
          i32.load8_u offset=104
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            i32.load offset=96
            call $free_if_nonzero_208
          end
          local.get 0
          local.get 1
          i32.store offset=96
          local.get 0
          local.get 11
          i32.wrap_i64
          i32.const 44
          i32.div_u
          i32.const 1
          i32.shl
          i32.const 1
          i32.or
          i32.store offset=104
        end
        local.get 0
        local.get 0
        i32.load offset=100
        i32.const 1
        i32.add
        i32.store offset=100
        local.get 3
        i32.load
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 0
        i32.load offset=44
        local.set 1
        local.get 0
        local.get 2
        i32.store offset=44
        block  ;; label = @3
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          call $via_picture_recorder_finish_1749
          call $free
        end
        local.get 3
        i32.load
        local.tee 7
        i32.load offset=32
        local.set 1
        local.get 8
        local.get 7
        i32.load offset=28
        local.tee 2
        i32.store offset=16
        local.get 8
        local.get 1
        local.get 2
        i32.sub
        i32.const 24
        i32.div_s
        i32.store offset=20
        local.get 3
        i32.load offset=12
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add
          drop
          local.get 3
          i32.load
          local.set 7
        end
        local.get 8
        local.get 1
        i32.store offset=12
        local.get 7
        i32.load offset=80
        local.set 1
        local.get 8
        local.get 8
        i64.load offset=16 align=4
        i64.store
        local.get 8
        i32.const 32
        i32.add
        local.get 8
        local.get 8
        i32.const 12
        i32.add
        local.get 1
        call $fn_2528
        local.get 8
        i32.load offset=32
        local.set 2
        local.get 8
        i32.const 0
        i32.store offset=32
        local.get 0
        i32.load offset=168
        local.set 1
        local.get 0
        local.get 2
        i32.store offset=168
        block  ;; label = @3
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 2
            if  ;; label = @5
              local.get 1
              i32.load offset=12
              local.get 1
              i32.load offset=8
              local.get 2
              call_indirect (type 2)
            end
            local.get 1
            call $free
          end
          local.get 8
          i32.load offset=32
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          local.tee 2
          if  ;; label = @4
            local.get 1
            i32.load offset=12
            local.get 1
            i32.load offset=8
            local.get 2
            call_indirect (type 2)
          end
          local.get 1
          call $free
        end
        local.get 0
        i32.const 188
        i32.add
        block  ;; label = @3
          local.get 8
          i32.load offset=12
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          local.tee 5
          if  ;; label = @4
            local.get 1
            i32.load offset=12
            local.get 1
            i32.load offset=8
            local.get 5
            call_indirect (type 2)
          end
          local.get 1
          call $free
        end
        local.get 4
        call $fn_342
        local.get 0
        i32.load offset=100
        local.tee 1
        br_if 1 (;@1;)
      end
      unreachable
    end
    local.get 0
    local.get 0
    i32.load offset=96
    local.get 1
    i32.const 44
    i32.mul
    i32.add
    local.tee 2
    i32.const 44
    i32.sub
    i32.load
    local.tee 1
    i32.const 40
    i32.add
    local.get 2
    i32.const 32
    i32.sub
    local.get 1
    select
    i32.load
    i32.store offset=172
    local.get 0
    local.get 1
    i32.const 44
    i32.add
    local.get 2
    i32.const 28
    i32.sub
    local.get 1
    select
    i32.load
    i32.store offset=176
    local.get 8
    local.get 3
    v128.load offset=56 align=4
    v128.store offset=32 align=8
    local.get 0
    i32.const 128
    i32.add
    local.get 0
    i32.const 20
    i32.add
    local.get 8
    i32.const 32
    i32.add
    call $fn_259
    drop
    local.get 0
    i32.const 0
    i32.store16 offset=14
    local.get 8
    i32.const 48
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6338
  ;; Public source: SkConic::computeQuadPOW2(float) const | src/core/SkGeometry.cpp | match: exact
  (func $fn_6338 (type 60) (param i32 f32) (result i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 i32)
    block  ;; label = @1
      local.get 1
      f32.const 0x0p+0 (;=0;)
      f32.lt
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      f32.sub
      local.tee 2
      local.get 2
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load
      local.tee 3
      local.get 3
      f32.sub
      local.get 0
      f32.load offset=4
      local.tee 6
      f32.mul
      local.get 0
      f32.load offset=8
      local.tee 4
      f32.mul
      local.get 0
      f32.load offset=12
      local.tee 5
      f32.mul
      local.get 0
      f32.load offset=16
      local.tee 7
      f32.mul
      local.get 0
      f32.load offset=20
      local.tee 8
      f32.mul
      local.tee 2
      local.get 2
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=24
      local.tee 2
      f32.const 0x0p+0 (;=0;)
      f32.lt
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      f32.sub
      local.tee 9
      local.get 9
      f32.ne
      br_if 0 (;@1;)
      local.get 2
      f32.const -0x1p+0 (;=-1;)
      f32.add
      local.tee 2
      local.get 2
      f32.const 0x1p+1 (;=2;)
      f32.add
      f32.const 0x1p+2 (;=4;)
      f32.mul
      f32.div
      local.tee 2
      local.get 7
      local.get 3
      local.get 4
      local.get 4
      f32.add
      f32.sub
      f32.add
      f32.mul
      local.tee 3
      local.get 3
      f32.mul
      local.get 2
      local.get 8
      local.get 6
      local.get 5
      local.get 5
      f32.add
      f32.sub
      f32.add
      f32.mul
      local.tee 2
      local.get 2
      f32.mul
      f32.add
      f32.sqrt
      local.tee 2
      local.get 1
      f32.le
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      f32.const 0x1p-2 (;=0.25;)
      f32.mul
      local.tee 2
      f32.ge
      if  ;; label = @2
        i32.const 1
        return
      end
      local.get 1
      local.get 2
      f32.const 0x1p-2 (;=0.25;)
      f32.mul
      local.tee 2
      f32.ge
      if  ;; label = @2
        i32.const 2
        return
      end
      local.get 1
      local.get 2
      f32.const 0x1p-2 (;=0.25;)
      f32.mul
      local.tee 2
      f32.ge
      if  ;; label = @2
        i32.const 3
        return
      end
      local.get 1
      local.get 2
      f32.const 0x1p-2 (;=0.25;)
      f32.mul
      f32.ge
      if  ;; label = @2
        i32.const 4
        return
      end
      i32.const 5
      local.set 10
    end
    local.get 10)
  ;; Function 6339
  ;; Public source: skgpu::ganesh::DashOp::(anonymous namespace)::DashOpImpl::programInfo() | src/gpu/ganesh/ops/DashOp.cpp | match: exact
  ;; Initial table slot: 7560, 8321
  (func $fn_6339 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=176)
  ;; Function 6340
  ;; Public source: skgpu::ganesh::DashOp::(anonymous namespace)::DashOpImpl::onExecute(GrOpFlushState*, SkRect const&) | src/gpu/ganesh/ops/DashOp.cpp | match: exact
  ;; Initial table slot: 7557, 8318
  (func $fn_6340 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=172
    i32.eqz
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    i32.load offset=176
    local.tee 3
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 1
    i32.load offset=216
    local.get 3
    local.get 2
    call $fn_481
    local.get 3
    i32.load offset=124
    i32.load8_u offset=64
    i32.const 32
    i32.and
    if  ;; label = @1
      local.get 1
      i32.load offset=196
      i32.load offset=16
      i32.const 8
      i32.add
      local.set 3
      local.get 1
      i32.load offset=216
      local.tee 2
      i32.load offset=24
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.get 3
        local.get 2
        i32.load
        i32.load offset=28
        call_indirect (type 2)
      end
    end
    local.get 0
    i32.load offset=176
    local.tee 2
    i32.load offset=132
    local.set 3
    local.get 2
    i32.load offset=124
    local.set 4
    block  ;; label = @1
      local.get 1
      i32.load offset=216
      local.tee 2
      i32.load offset=24
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.const 0
      local.get 4
      local.get 2
      i32.load
      i32.load offset=32
      call_indirect (type 8)
      br_if 0 (;@1;)
      local.get 2
      i32.const 2
      i32.store offset=24
    end
    local.get 1
    local.get 0
    i32.load offset=172
    call $fn_704)
  ;; Function 6341
  (func $fn_6341 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 v128 v128 v128 v128 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 7
    global.set 0
    block  ;; label = @1
      i32.const 1868896
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1868896
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1868892
      call $fn_445
      i32.store
      i32.const 1868896
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i32.const 1868892
    i32.load
    i32.store16 offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.const 1839652
    i32.store
    local.get 0
    i32.const 1840856
    i32.store
    local.get 0
    i32.const 0
    i32.store8 offset=40
    local.get 0
    local.get 1
    i32.store offset=36
    local.get 0
    local.get 0
    i32.load8_u offset=41
    i32.const 240
    i32.and
    i32.const 1
    i32.or
    i32.store8 offset=41
    local.get 0
    i64.const 8589934592
    i64.store offset=124 align=4
    local.get 0
    local.get 0
    i32.const 44
    i32.add
    i32.store offset=120
    local.get 0
    local.get 3
    i64.load align=4
    i64.store offset=132 align=4
    local.get 0
    local.get 3
    v128.load offset=8 align=4
    v128.store offset=140 align=4
    local.get 0
    local.get 3
    v128.load offset=24 align=4
    v128.store offset=156 align=4
    local.get 0
    i64.const 0
    i64.store offset=172 align=4
    local.get 7
    local.get 2
    v128.load align=4
    local.tee 8
    v128.store align=8
    local.get 7
    local.get 4
    v128.load align=4
    local.tee 9
    v128.store offset=16 align=8
    local.get 7
    local.get 4
    v128.load align=4
    local.tee 10
    v128.store offset=32 align=8
    local.get 7
    local.get 5
    v128.load align=4
    local.tee 11
    v128.store offset=48 align=8
    local.get 6
    i64.load align=4
    local.set 12
    local.get 0
    i32.const 1
    i32.store offset=124
    local.get 0
    i32.const 0
    i32.store8 offset=116
    local.get 0
    local.get 12
    i64.store offset=108 align=4
    local.get 0
    local.get 10
    v128.store offset=76 align=4
    local.get 0
    local.get 11
    v128.store offset=92 align=4
    local.get 0
    local.get 9
    v128.store offset=60 align=4
    local.get 0
    local.get 8
    v128.store offset=44 align=4
    local.get 4
    v128.load align=4
    local.set 8
    local.get 0
    i32.const 1
    i32.store8 offset=180
    local.get 0
    i32.const 1
    i32.store16 offset=14
    local.get 0
    local.get 8
    v128.store offset=20 align=4
    local.get 7
    i32.const -64
    i32.sub
    global.set 0
    local.get 0)
  ;; Function 6342
  ;; Public source: skgpu::ganesh::StrokeRectOp::(anonymous namespace)::NonAAStrokeRectOp::NonAAStrokeRectOp(GrProcessorSet*, SkRGBA4f<(SkAlphaType)2> const&, GrSimpleMeshDrawOpHelper::InputFlags, SkMatrix const&, SkRect const&, SkStrokeRec const&, GrAAType) | src/gpu/ganesh/ops/StrokeRectOp.cpp | match: likely
  (func $fn_6342 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      i32.const 1869020
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1869020
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1869016
      call $fn_445
      i32.store
      i32.const 1869020
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i32.const 1869016
    i32.load
    i32.store16 offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.const 1839652
    i32.store
    local.get 0
    i32.const 1840932
    i32.store
    local.get 0
    local.get 3
    i32.store8 offset=40
    local.get 0
    local.get 1
    i32.store offset=36
    local.get 0
    local.get 0
    i32.load8_u offset=41
    i32.const 240
    i32.and
    local.get 7
    i32.const 3
    i32.and
    i32.or
    i32.store8 offset=41
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=100 align=4
    local.get 0
    i64.const 69784829952
    i64.store offset=92 align=4
    local.get 0
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=76 align=4
    local.get 0
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=60 align=4
    local.get 0
    i64.const 0
    i64.store offset=120 align=4
    local.get 0
    local.get 2
    v128.load align=4
    v128.store offset=44 align=4
    local.get 0
    local.get 4
    i64.load offset=32 align=4
    i64.store offset=92 align=4
    local.get 0
    local.get 4
    v128.load align=4
    v128.store offset=60 align=4
    local.get 0
    local.get 4
    v128.load offset=16 align=4
    v128.store offset=76 align=4
    local.get 0
    local.get 5
    v128.load align=4
    v128.store offset=100 align=4
    local.get 0
    f32.load offset=100
    local.tee 9
    local.get 0
    f32.load offset=108
    local.tee 10
    f32.gt
    if  ;; label = @1
      local.get 0
      local.get 9
      f32.store offset=108
      local.get 0
      local.get 10
      f32.store offset=100
    end
    local.get 0
    f32.load offset=104
    local.tee 9
    local.get 0
    f32.load offset=112
    local.tee 10
    f32.gt
    if  ;; label = @1
      local.get 0
      local.get 9
      f32.store offset=112
      local.get 0
      local.get 10
      f32.store offset=104
    end
    local.get 0
    local.get 6
    f32.load offset=4
    local.tee 10
    f32.store offset=116
    local.get 8
    local.get 5
    v128.load align=4
    v128.store
    local.get 8
    local.get 8
    f32.load
    local.get 10
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    local.tee 9
    f32.sub
    f32.store
    local.get 8
    local.get 8
    f32.load offset=4
    local.get 9
    f32.sub
    f32.store offset=4
    local.get 8
    local.get 9
    local.get 8
    f32.load offset=8
    f32.add
    f32.store offset=8
    local.get 8
    local.get 9
    local.get 8
    f32.load offset=12
    f32.add
    f32.store offset=12
    local.get 0
    block (result i32)  ;; label = @1
      local.get 3
      i32.const 8
      i32.and
      if  ;; label = @2
        local.get 4
        local.get 8
        local.get 8
        call $fn_259
        drop
        local.get 8
        local.get 8
        v128.load
        f32x4.floor
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.add
        v128.store
        local.get 0
        local.get 8
        v128.load
        v128.store offset=20 align=4
        i32.const 0
        br 1 (;@1;)
      end
      local.get 0
      i32.const 60
      i32.add
      local.get 0
      i32.const 20
      i32.add
      local.get 8
      call $fn_259
      drop
      local.get 7
      i32.const 0
      i32.ne
      i32.const 2
      i32.const 0
      local.get 10
      f32.const 0x0p+0 (;=0;)
      f32.eq
      select
      i32.or
    end
    i32.store16 offset=14
    local.get 8
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6343
  ;; Public source: skgpu::ganesh::StrokeRectOp::(anonymous namespace)::AAStrokeRectOp::AAStrokeRectOp(GrProcessorSet*, SkRGBA4f<(SkAlphaType)2> const&, SkMatrix const&, skgpu::ganesh::StrokeRectOp::(anonymous namespace)::AAStrokeRectOp::RectInfo const&, bool) | src/gpu/ganesh/ops/StrokeRectOp.cpp | match: likely
  (func $fn_6343 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local f32 f32 v128 v128)
    block  ;; label = @1
      i32.const 1868896
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1868896
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1868892
      call $fn_445
      i32.store
      i32.const 1868896
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i32.const 1868892
    i32.load
    i32.store16 offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.const 1839652
    i32.store
    local.get 0
    i32.const 1840856
    i32.store
    local.get 0
    i32.const 0
    i32.store8 offset=40
    local.get 0
    local.get 1
    i32.store offset=36
    local.get 0
    local.get 0
    i32.load8_u offset=41
    i32.const 240
    i32.and
    i32.const 1
    i32.or
    i32.store8 offset=41
    local.get 0
    i64.const 8589934592
    i64.store offset=124 align=4
    local.get 0
    local.get 0
    i32.const 44
    i32.add
    local.tee 1
    i32.store offset=120
    local.get 0
    local.get 3
    i64.load align=4
    i64.store offset=132 align=4
    local.get 3
    v128.load offset=24 align=4
    local.set 8
    local.get 3
    v128.load offset=8 align=4
    local.set 9
    local.get 0
    local.get 5
    i32.store8 offset=180
    local.get 0
    i64.const 0
    i64.store offset=172 align=4
    local.get 0
    local.get 9
    v128.store offset=140 align=4
    local.get 0
    local.get 8
    v128.store offset=156 align=4
    local.get 1
    local.get 4
    i32.const 76
    memory.copy
    local.get 0
    i32.const 1
    i32.store offset=124
    local.get 0
    local.get 2
    v128.load align=4
    v128.store offset=44 align=4
    block  ;; label = @1
      local.get 5
      if  ;; label = @2
        local.get 0
        local.get 0
        v128.load offset=60 align=4
        v128.store offset=20 align=4
        br 1 (;@1;)
      end
      local.get 0
      local.get 0
      f32.load offset=88
      local.tee 6
      local.get 0
      f32.load offset=72
      local.tee 7
      local.get 6
      local.get 7
      f32.gt
      select
      f32.store offset=32
      local.get 0
      local.get 0
      f32.load offset=84
      local.tee 6
      local.get 0
      f32.load offset=68
      local.tee 7
      local.get 6
      local.get 7
      f32.gt
      select
      f32.store offset=28
      local.get 0
      local.get 0
      f32.load offset=80
      local.tee 6
      local.get 0
      f32.load offset=64
      local.tee 7
      local.get 6
      local.get 7
      f32.lt
      select
      f32.store offset=24
      local.get 0
      local.get 0
      f32.load offset=76
      local.tee 6
      local.get 0
      f32.load offset=60
      local.tee 7
      local.get 6
      local.get 7
      f32.lt
      select
      f32.store offset=20
    end
    local.get 0
    i32.const 1
    i32.store16 offset=14
    local.get 0)
  ;; Function 6344
  ;; Public source: decltype(fp(nullptr)) SkArenaAlloc::make<DefaultGeoProc::Make(SkArenaAlloc*, unsigned int, SkRGBA4f<(SkAlphaType)2> const&, SkMatrix const&, SkMatrix const&, bool, unsigned char)::'lambda'(void*)>(DefaultGeoProc::Make(SkArenaAlloc*, unsigned int, SkRGBA4f<(SkAlphaType)2> const&, SkMatrix const&, SkMatrix const&, bool, unsigned char)::'lambda'(void*)&&) | src/gpu/ganesh/GrDefaultGeoProcFactory.cpp | match: close
  (func $fn_6344 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 221
    i32.const 4
    call $fn_261
    local.set 2
    local.get 0
    i32.load offset=4
    local.set 4
    local.get 0
    local.get 2
    i32.const 216
    i32.add
    i32.store offset=4
    local.get 0
    i32.const 7544
    local.get 2
    local.get 4
    i32.sub
    call $fn_262
    local.get 1
    i32.load offset=16
    i32.load8_u
    local.set 7
    local.get 1
    i32.load offset=20
    i32.load8_u
    local.set 4
    local.get 1
    i32.load
    i32.load
    local.set 3
    local.get 1
    i32.load offset=12
    local.set 5
    local.get 1
    i32.load offset=8
    local.set 6
    local.get 1
    i32.load offset=4
    local.set 0
    local.get 2
    i32.const 14
    i32.store offset=4
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=4
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=4
    local.get 2
    i32.const 0
    i32.store offset=40
    local.get 2
    i32.const 1835588
    i32.store
    local.get 2
    local.tee 1
    i64.const 0
    i64.store offset=44 align=4
    local.get 1
    i32.const 1840800
    i32.store
    local.get 1
    i64.const 0
    i64.store offset=60 align=4
    local.get 1
    i32.const 1
    i32.store offset=56
    local.get 1
    i64.const 0
    i64.store offset=76 align=4
    local.get 1
    i32.const 1
    i32.store offset=72
    local.get 1
    i64.const 0
    i64.store offset=92 align=4
    local.get 1
    i32.const 1
    i32.store offset=88
    local.get 1
    i32.const 1
    i32.store offset=104
    local.get 1
    i32.const 0
    i32.store8 offset=52
    local.get 1
    i32.const 0
    i32.store8 offset=68
    local.get 1
    i32.const 0
    i32.store8 offset=84
    local.get 1
    i32.const 0
    i32.store8 offset=100
    local.get 1
    local.get 0
    v128.load align=4
    v128.store offset=108 align=4
    local.get 1
    local.get 6
    i64.load offset=32 align=4
    i64.store offset=156 align=4
    local.get 1
    local.get 6
    v128.load offset=16 align=4
    v128.store offset=140 align=4
    local.get 1
    local.get 6
    v128.load align=4
    v128.store offset=124 align=4
    local.get 1
    local.get 5
    v128.load offset=16 align=4
    v128.store offset=180 align=4
    local.get 1
    local.get 5
    v128.load align=4
    v128.store offset=164 align=4
    local.get 1
    local.get 5
    i64.load offset=32 align=4
    i64.store offset=196 align=4
    local.get 1
    local.get 3
    i32.store offset=208
    local.get 1
    local.get 4
    i32.store8 offset=212
    local.get 1
    local.get 7
    i32.store8 offset=204
    local.get 1
    i32.const 1
    i32.store offset=56
    local.get 1
    i32.const 1
    i32.store offset=48
    local.get 1
    i32.const 47239
    i32.store offset=44
    local.get 1
    i32.const 14
    i32.store8 offset=52
    local.get 3
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.store offset=72
      local.get 1
      i32.const 23
      i32.store8 offset=68
      local.get 1
      i32.const 39275
      i32.store offset=60
      local.get 1
      i32.const 3
      i32.const 17
      local.get 3
      i32.const 2
      i32.and
      select
      i32.store offset=64
    end
    local.get 3
    i32.const 4
    i32.and
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.store offset=88
      local.get 1
      i32.const 14
      i32.store8 offset=84
      local.get 1
      i32.const 1
      i32.store offset=80
      local.get 1
      i32.const 63868
      i32.store offset=76
    end
    local.get 3
    i32.const 8
    i32.and
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.store offset=104
      local.get 1
      i32.const 20
      i32.store8 offset=100
      local.get 1
      i32.const 0
      i32.store offset=96
      local.get 1
      i32.const 61987
      i32.store offset=92
    end
    local.get 1
    i32.const 8
    i32.add
    local.get 1
    i32.const 44
    i32.add
    i32.const 4
    call $fn_501
    local.get 1)
  ;; Function 6345
  ;; Public source: (anonymous namespace)::TextureOpImpl::FillInVertices(GrCaps const&, (anonymous namespace)::TextureOpImpl*, (anonymous namespace)::TextureOpImpl::Desc*, char*) | src/gpu/ganesh/ops/TextureOp.cpp | match: exact
  (func $fn_6345 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 480
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 60
    i32.add
    local.set 4
    local.get 3
    i32.const 128
    i32.add
    local.get 1
    local.get 2
    call $fn_6391
    local.set 8
    loop  ;; label = @1
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=24 align=8
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=8 align=8
      local.get 3
      v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
      v128.store offset=40 align=8
      local.get 3
      i32.const 0
      i32.store offset=88
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=72 align=4
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=56 align=4
      local.get 3
      local.get 0
      i32.const 36
      i32.add
      i32.store offset=112
      local.get 3
      i32.const 0
      i32.store offset=108
      local.get 3
      v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
      v128.store offset=92 align=4
      local.get 3
      local.get 0
      i32.load offset=40
      i32.store offset=120
      local.get 0
      i32.load16_u offset=74
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.const 84
        i32.add
        local.set 9
        i32.const 0
        local.set 6
        loop  ;; label = @3
          i32.const 0
          local.set 7
          local.get 9
          local.get 6
          i32.const 3
          i32.shl
          i32.add
          i32.load
          local.tee 10
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 3
              i32.load offset=120
              local.tee 2
              local.get 3
              i32.load offset=112
              local.tee 1
              i32.load offset=4
              local.get 1
              i32.load offset=12
              i32.add
              i32.lt_u
              if  ;; label = @6
                local.get 3
                local.get 2
                i32.store offset=116
                block  ;; label = @7
                  local.get 2
                  i32.load8_u
                  i32.const 3
                  i32.and
                  local.tee 5
                  i32.const 3
                  i32.eq
                  if  ;; label = @8
                    local.get 3
                    local.get 2
                    v128.load offset=72 align=4
                    v128.store offset=40 align=8
                    local.get 3
                    local.get 2
                    v128.load offset=56 align=4
                    v128.store offset=24 align=8
                    local.get 3
                    local.get 2
                    v128.load offset=40 align=4
                    v128.store offset=8 align=8
                    local.get 2
                    i32.const 88
                    i32.add
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 3
                  local.get 2
                  v128.load offset=56 align=4
                  v128.store offset=24 align=8
                  local.get 3
                  local.get 2
                  v128.load offset=40 align=4
                  v128.store offset=8 align=8
                  local.get 2
                  i32.const 72
                  i32.add
                  local.set 1
                  local.get 3
                  i32.load offset=56
                  i32.const 3
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 3
                  v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
                  v128.store offset=40 align=8
                end
                local.get 3
                local.get 5
                i32.store offset=56
                local.get 2
                i32.load8_u
                local.tee 5
                i32.const 16
                i32.and
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    i32.const 2
                    i32.shr_u
                    i32.const 3
                    i32.and
                    local.tee 5
                    i32.const 3
                    i32.eq
                    if  ;; label = @9
                      local.get 4
                      local.get 1
                      v128.load align=4
                      v128.store align=4
                      local.get 4
                      local.get 1
                      v128.load offset=32 align=4
                      v128.store offset=32 align=4
                      local.get 4
                      local.get 1
                      v128.load offset=16 align=4
                      v128.store offset=16 align=4
                      local.get 1
                      i32.const 48
                      i32.add
                      local.set 1
                      br 1 (;@8;)
                    end
                    local.get 4
                    local.get 1
                    v128.load align=4
                    v128.store align=4
                    local.get 4
                    local.get 1
                    v128.load offset=16 align=4
                    v128.store offset=16 align=4
                    local.get 1
                    i32.const 32
                    i32.add
                    local.set 1
                    local.get 3
                    i32.load offset=108
                    i32.const 3
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 3
                    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
                    v128.store offset=92 align=4
                  end
                  local.get 3
                  local.get 5
                  i32.store offset=108
                end
                local.get 3
                local.get 1
                i32.store offset=120
                local.get 8
                local.get 3
                i32.const 8
                i32.add
                local.get 2
                i32.load8_u
                i32.const 27
                i32.shl
                i32.const 31
                i32.shr_s
                local.get 4
                i32.and
                local.get 2
                i32.const 4
                i32.add
                local.get 2
                i32.const 20
                i32.add
                local.get 2
                i32.load8_u offset=36
                i32.const 15
                i32.and
                call $fn_6390
                local.get 7
                i32.const 1
                i32.add
                local.tee 7
                local.get 10
                i32.ne
                br_if 1 (;@5;)
              end
            end
            local.get 0
            i32.load16_u offset=74
            local.set 2
          end
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 2
          i32.const 65535
          i32.and
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=4
      local.tee 0
      br_if 0 (;@1;)
    end
    local.get 3
    i32.const 480
    i32.add
    global.set 0)
  ;; Function 6346
  (func $fn_6346 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load16_u offset=78
    local.get 1
    i64.const 0
    i64.store offset=4 align=4
    i32.const 4
    i32.shr_u
    i32.const 3
    i32.and
    local.set 5
    i32.const 0
    local.set 2
    loop  ;; label = @1
      local.get 0
      i32.load16_u offset=78
      local.set 10
      local.get 0
      i32.load offset=56
      local.set 11
      local.get 0
      i32.load offset=60
      local.set 12
      local.get 1
      local.get 15
      local.get 0
      i32.load16_u offset=74
      local.tee 4
      i32.add
      local.tee 15
      i32.store offset=4
      local.get 7
      local.get 10
      i32.const 6
      i32.shr_u
      i32.const 3
      i32.and
      local.tee 16
      i32.gt_u
      local.set 17
      local.get 4
      if  ;; label = @2
        local.get 0
        i32.const 84
        i32.add
        local.set 13
        i32.const 0
        local.set 3
        local.get 4
        i32.const 5
        i32.ge_u
        if  ;; label = @3
          local.get 4
          local.get 4
          i32.const 3
          i32.and
          local.tee 3
          i32.const 4
          local.get 3
          select
          i32.sub
          local.set 3
          local.get 2
          i32x4.splat
          local.set 19
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 13
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            local.tee 8
            v128.load align=4
            local.get 8
            v128.load offset=16 align=4
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            local.get 19
            i32x4.max_s
            local.set 19
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 19
          local.get 19
          local.get 19
          i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
          i32x4.max_s
          local.tee 19
          local.get 19
          local.get 19
          i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
          i32x4.max_s
          i32x4.extract_lane 0
          local.set 2
        end
        loop  ;; label = @3
          local.get 13
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          i32.load
          local.tee 8
          local.get 2
          local.get 2
          local.get 8
          i32.lt_s
          select
          local.set 2
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 12
      local.get 9
      local.get 9
      local.get 12
      i32.lt_s
      select
      local.set 9
      local.get 11
      local.get 6
      local.get 6
      local.get 11
      i32.lt_s
      select
      local.set 6
      local.get 7
      local.get 16
      local.get 17
      select
      local.set 7
      local.get 10
      i32.const 256
      i32.and
      i32.const 8
      i32.shr_u
      local.get 14
      i32.or
      local.set 14
      local.get 1
      local.get 18
      local.get 0
      i32.load16_u offset=76
      i32.add
      local.tee 18
      i32.store offset=8
      i32.const 1
      local.get 5
      local.get 0
      i32.load16_u offset=78
      i32.const 48
      i32.and
      i32.const 16
      i32.eq
      select
      local.set 5
      local.get 0
      i32.load offset=4
      local.tee 0
      br_if 0 (;@1;)
    end
    local.get 1
    i32.const 1
    i32.const 2
    local.get 2
    i32.const 1
    i32.gt_s
    select
    i32.const 0
    local.get 5
    i32.const 1
    i32.ne
    select
    i32.const 4
    i32.shl
    i32.const 48
    i32.and
    local.get 9
    i32.const 2
    i32.shl
    i32.const 12
    i32.and
    local.get 6
    i32.const 3
    i32.and
    local.get 7
    i32.const 7
    i32.shl
    i32.const 384
    i32.and
    i32.const 512
    i32.const 0
    local.get 14
    i32.const 1
    i32.and
    select
    i32.or
    i32.const 1024
    i32.const 0
    local.get 5
    i32.const 1
    i32.eq
    local.tee 0
    select
    i32.or
    i32.or
    i32.or
    i32.const 4096
    i32.const 0
    local.get 6
    i32.const 1
    i32.gt_s
    select
    i32.const 0
    local.get 0
    select
    i32.or
    i32.or
    i32.const 2112
    i32.or
    i32.store16)
  ;; Function 6347
  (func $fn_6347 (type 0) (param i32)
    (local i32)
    local.get 0
    local.get 0
    i32.load16_u offset=78
    i32.const 65487
    i32.and
    i32.const 16
    i32.or
    i32.store16 offset=78
    local.get 0
    i32.load offset=8
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        local.get 1
        i32.load16_u offset=78
        i32.const 65487
        i32.and
        i32.const 16
        i32.or
        i32.store16 offset=78
        local.get 1
        i32.load offset=8
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        local.get 1
        i32.load16_u offset=78
        i32.const 65487
        i32.and
        i32.const 16
        i32.or
        i32.store16 offset=78
        local.get 1
        i32.load offset=4
        local.tee 1
        br_if 0 (;@2;)
      end
    end)
  ;; Function 6348
  (func $fn_6348 (type 37) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 v128 v128 v128 v128 i64)
    global.get 0
    i32.const 320
    i32.sub
    local.tee 10
    global.set 0
    local.get 2
    i32.const 3
    i32.shl
    i32.const 80
    i32.add
    call $allocate_or_abort_207
    local.set 11
    local.get 9
    i32.load
    local.set 13
    local.get 9
    i32.const 0
    i32.store
    block  ;; label = @1
      i32.const 1868888
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1868888
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1868884
      call $fn_445
      i32.store
      i32.const 1868888
      i32.const 257
      i32.store16 align=1
    end
    local.get 11
    i32.const 1868884
    i32.load
    i32.store16 offset=12
    local.get 11
    i64.const 0
    i64.store offset=4 align=4
    local.get 11
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 11
    i32.const 0
    i32.store offset=32
    local.get 11
    i32.const 1837944
    i32.store
    local.get 11
    i32.const 1839652
    i32.store
    local.get 11
    local.tee 12
    i32.const 1840724
    i32.store
    local.get 12
    i32.const 36
    i32.add
    local.tee 9
    i32.const 0
    i32.store offset=12
    local.get 9
    i64.const 0
    i64.store offset=4 align=4
    local.get 9
    i32.const 1
    i32.store
    local.get 12
    i32.const 0
    i32.store offset=60
    local.get 12
    i64.const 0
    i64.store offset=52 align=4
    local.get 9
    local.get 1
    i32.const 104
    i32.mul
    call $fn_444
    local.get 12
    i32.const 0
    i32.store offset=68
    local.get 12
    local.get 13
    i32.store offset=64
    local.get 12
    local.get 0
    i32.load16_u offset=8
    i32.store16 offset=72
    local.get 12
    i32.const 0
    i32.store offset=80
    local.get 12
    local.get 1
    i32.store16 offset=76
    local.get 12
    local.get 2
    i32.store16 offset=74
    local.get 12
    local.get 12
    i32.load16_u offset=78
    i32.const -1024
    i32.and
    i32.const 512
    i32.const 0
    local.get 5
    select
    i32.or
    local.tee 2
    i32.store16 offset=78
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 0
      i32.le_s
      if  ;; label = @2
        f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
        local.set 37
        f32.const 0x1.fffffep+127 (;=3.40282e+38;)
        local.set 38
        f32.const 0x1.fffffep+127 (;=3.40282e+38;)
        local.set 39
        f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
        local.set 40
        i32.const 0
        local.set 5
        i32.const 0
        br 1 (;@1;)
      end
      local.get 12
      i32.const 84
      i32.add
      local.set 22
      local.get 12
      i32.const 80
      i32.add
      local.set 19
      local.get 10
      i32.const 216
      i32.add
      local.set 26
      local.get 10
      i32.const 164
      i32.add
      local.set 18
      f32.const 0x1.fffffep+127 (;=3.40282e+38;)
      local.set 39
      f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
      local.set 40
      i32.const 0
      local.set 5
      i32.const 0
      local.set 9
      i32.const 0
      local.set 11
      f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
      local.set 37
      f32.const 0x1.fffffep+127 (;=3.40282e+38;)
      local.set 38
      loop  ;; label = @2
        block  ;; label = @3
          local.get 17
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load
            local.set 2
            local.get 0
            i32.const 0
            i32.store
            local.get 19
            i32.load
            local.set 9
            local.get 19
            local.get 2
            i32.store
            block  ;; label = @5
              local.get 9
              i32.eqz
              br_if 0 (;@5;)
              local.get 9
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 9
              local.get 9
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 22
            i32.const 0
            i32.store
            local.get 19
            i32.load
            local.set 9
            br 1 (;@3;)
          end
          local.get 0
          local.get 17
          i32.const 76
          i32.mul
          i32.add
          local.tee 13
          i32.load
          local.tee 2
          local.get 9
          i32.eq
          br_if 0 (;@3;)
          local.get 13
          i32.const 0
          i32.store
          local.get 19
          local.get 23
          i32.const 1
          i32.add
          local.tee 23
          i32.const 3
          i32.shl
          i32.add
          local.tee 9
          i32.const 0
          i32.store offset=4
          local.get 9
          local.get 2
          i32.store
          local.get 2
          local.set 9
        end
        local.get 10
        local.get 8
        i64.load offset=32 align=4
        i64.store offset=256
        local.get 10
        local.get 8
        v128.load offset=16 align=4
        v128.store offset=240 align=8
        local.get 10
        local.get 8
        v128.load align=4
        v128.store offset=224 align=8
        local.get 0
        local.get 17
        i32.const 76
        i32.mul
        i32.add
        local.tee 14
        i32.load offset=52
        local.tee 2
        if  ;; label = @3
          local.get 10
          i32.const 224
          i32.add
          local.get 2
          call $via_picture_recorder_finish_589
        end
        local.get 10
        i32.const 0
        i32.store offset=212
        local.get 10
        v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
        local.tee 46
        v128.store offset=196 align=4
        local.get 10
        i32.const 0
        i32.store offset=160
        local.get 10
        v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
        v128.store offset=144 align=4
        block  ;; label = @3
          local.get 14
          i32.load offset=48
          local.tee 2
          if  ;; label = @4
            local.get 10
            i32.const 56
            i32.add
            local.tee 16
            local.get 2
            local.get 10
            i32.const 224
            i32.add
            call $fn_881
            local.get 10
            local.get 10
            i32.load offset=104
            i32.store offset=160
            local.get 10
            local.get 10
            v128.load offset=88 align=4
            v128.store offset=144 align=8
            local.get 10
            local.get 10
            v128.load offset=72 align=4
            v128.store offset=128 align=8
            local.get 10
            local.get 10
            v128.load offset=56 align=4
            v128.store offset=112 align=8
            local.get 14
            i32.load offset=48
            local.set 2
            local.get 16
            local.get 14
            i32.const 32
            i32.add
            local.get 14
            i32.const 16
            i32.add
            call $via_image_filter_make_image_495
            local.get 10
            local.get 16
            i32.const 908636
            local.get 10
            i32.load8_u offset=96
            select
            local.tee 13
            v128.load offset=8 align=4
            v128.store offset=288 align=8
            local.get 10
            local.get 13
            v128.load offset=24 align=4
            v128.store offset=304 align=8
            local.get 13
            i64.load align=4
            local.set 50
            local.get 10
            local.get 2
            i32.store offset=264
            local.get 10
            i32.const 4
            i32.store offset=268
            local.get 10
            i32.const 4
            i32.store offset=276
            local.get 10
            local.get 50
            i64.store offset=280
            local.get 10
            local.get 10
            i64.load offset=264 align=4
            i64.store
            local.get 10
            local.get 10
            i32.const 16
            i32.add
            local.tee 2
            i32.store offset=272
            local.get 10
            local.get 10
            i64.load offset=272 align=4
            i64.store offset=8
            local.get 10
            i32.const 280
            i32.add
            local.get 10
            i32.const 8
            i32.add
            local.get 10
            call $fn_362
            local.get 16
            local.get 2
            i32.const 908636
            call $fn_881
            local.get 18
            local.get 10
            i32.load offset=104
            i32.store offset=48
            local.get 18
            local.get 10
            v128.load offset=88 align=4
            v128.store offset=32 align=4
            local.get 18
            local.get 10
            v128.load offset=72 align=4
            v128.store offset=16 align=4
            local.get 18
            local.get 10
            v128.load offset=56 align=4
            v128.store align=4
            br 1 (;@3;)
          end
          local.get 10
          i32.const 56
          i32.add
          local.get 14
          i32.const 32
          i32.add
          local.get 10
          i32.const 224
          i32.add
          call $fn_446
          local.get 10
          local.get 10
          i32.load offset=104
          i32.store offset=160
          local.get 10
          local.get 10
          v128.load offset=88 align=4
          v128.store offset=144 align=8
          local.get 10
          local.get 10
          v128.load offset=72 align=4
          v128.store offset=128 align=8
          local.get 10
          local.get 10
          v128.load offset=56 align=4
          v128.store offset=112 align=8
          local.get 14
          f32.load offset=16
          local.set 33
          local.get 14
          f32.load offset=24
          local.set 32
          local.get 14
          f32.load offset=20
          local.set 31
          local.get 14
          f32.load offset=28
          local.set 30
          local.get 10
          i32.const 0
          i32.store offset=212
          local.get 10
          v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
          v128.store offset=196 align=4
          local.get 10
          local.get 30
          f32.store offset=192
          local.get 10
          local.get 31
          f32.store offset=188
          local.get 10
          local.get 30
          f32.store offset=184
          local.get 10
          local.get 31
          f32.store offset=180
          local.get 10
          local.get 32
          f32.store offset=176
          local.get 10
          local.get 32
          f32.store offset=172
          local.get 10
          local.get 33
          f32.store offset=168
          local.get 10
          local.get 33
          f32.store offset=164
        end
        block (result i32)  ;; label = @3
          local.get 3
          local.get 11
          i32.eq
          if  ;; label = @4
            local.get 3
            local.tee 2
            local.set 20
            local.get 4
            local.get 4
            local.get 21
            i32.eq
            br_if 1 (;@3;)
            drop
          end
          local.get 10
          i32.const 56
          i32.add
          local.get 18
          local.get 10
          i32.const 112
          i32.add
          call $fn_3783
          local.get 3
          i32.const 0
          local.get 10
          i32.load8_u offset=56
          i32.const 1
          i32.and
          local.tee 2
          select
          i32.const 0
          local.get 3
          select
          local.set 20
          local.get 3
          local.get 11
          local.get 2
          select
          local.get 11
          local.get 3
          select
          local.set 2
          local.get 4
          local.get 21
          local.get 10
          i32.load8_u offset=57
          select
          local.get 21
          local.get 4
          select
        end
        local.set 21
        local.get 6
        local.get 14
        i32.load offset=72
        local.get 10
        i32.const 112
        i32.add
        local.tee 11
        local.get 10
        i32.const 16
        i32.add
        local.get 26
        call $fn_2788
        block (result f32)  ;; label = @3
          local.get 10
          i32.load offset=160
          i32.const 3
          i32.eq
          if  ;; label = @4
            local.get 10
            i32.const 56
            i32.add
            local.get 11
            call $fn_1605
            local.get 10
            f32.load offset=68
            local.set 41
            local.get 10
            f32.load offset=64
            local.set 42
            local.get 10
            f32.load offset=60
            local.set 34
            local.get 10
            f32.load offset=56
            br 1 (;@3;)
          end
          local.get 10
          f32.load offset=140
          local.tee 43
          local.get 10
          f32.load offset=136
          local.tee 44
          local.get 43
          local.get 44
          f32.gt
          select
          local.tee 31
          local.get 10
          f32.load offset=132
          local.tee 45
          local.get 10
          f32.load offset=128
          local.tee 34
          local.get 34
          local.get 45
          f32.lt
          select
          local.tee 30
          local.get 30
          local.get 31
          f32.lt
          select
          local.set 41
          local.get 10
          f32.load offset=124
          local.tee 35
          local.get 10
          f32.load offset=120
          local.tee 36
          local.get 35
          local.get 36
          f32.gt
          select
          local.tee 31
          local.get 10
          f32.load offset=116
          local.tee 33
          local.get 10
          f32.load offset=112
          local.tee 32
          local.get 32
          local.get 33
          f32.lt
          select
          local.tee 30
          local.get 30
          local.get 31
          f32.lt
          select
          local.set 42
          local.get 43
          local.get 44
          local.get 43
          local.get 44
          f32.lt
          select
          local.tee 31
          local.get 45
          local.get 34
          local.get 34
          local.get 45
          f32.gt
          select
          local.tee 30
          local.get 30
          local.get 31
          f32.gt
          select
          local.set 34
          local.get 35
          local.get 36
          local.get 35
          local.get 36
          f32.lt
          select
          local.tee 31
          local.get 33
          local.get 32
          local.get 32
          local.get 33
          f32.gt
          select
          local.tee 30
          local.get 30
          local.get 31
          f32.gt
          select
        end
        local.set 36
        local.get 10
        i32.const 112
        i32.add
        local.get 10
        i32.load offset=16
        local.get 10
        i32.load offset=216
        call $fn_2192
        local.set 27
        local.get 10
        i32.load offset=16
        local.set 16
        local.get 10
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=56 align=8
        block  ;; label = @3
          local.get 7
          if (result i32)  ;; label = @4
            local.get 9
            call $fn_1588
            if  ;; label = @5
              i32.const 0
              local.set 11
              br 2 (;@3;)
            end
            local.get 9
            i64.load offset=120
            local.set 50
            local.get 10
            i64.const 0
            i64.store offset=56
            local.get 10
            local.get 50
            i32.wrap_i64
            f32.convert_i32_s
            f32.store offset=64
            local.get 10
            local.get 50
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            f32.convert_i32_s
            f32.store offset=68
            local.get 10
            i32.const 56
            i32.add
          else
            local.get 14
            i32.const 16
            i32.add
          end
          local.set 15
          local.get 10
          i32.const 280
          i32.add
          local.get 9
          call $fn_486
          block  ;; label = @4
            local.get 10
            i32.load offset=280
            local.tee 13
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 10
            i32.load offset=284
            local.tee 11
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 15
            f32.load offset=8
            local.tee 31
            local.get 13
            f32.convert_i32_u
            f32.ge
            i32.eqz
            br_if 0 (;@4;)
            local.get 15
            f32.load
            local.tee 30
            f32.const 0x0p+0 (;=0;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 30
            local.get 31
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 15
            f32.load offset=4
            local.tee 31
            local.get 15
            f32.load offset=12
            local.tee 30
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 31
            f32.const 0x0p+0 (;=0;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 30
            local.get 11
            f32.convert_i32_u
            f32.ge
            i32.eqz
            br_if 0 (;@4;)
            i32.const 0
            local.set 11
            br 1 (;@3;)
          end
          i32.const 0
          local.get 15
          local.get 10
          i32.load offset=16
          local.get 20
          local.get 10
          i32.const 112
          i32.add
          local.get 15
          call $fn_6350
          local.tee 13
          select
          local.set 11
          local.get 13
          i32.const 1
          i32.xor
          local.get 24
          i32.or
          local.set 24
        end
        local.get 14
        i32.load offset=4
        local.set 13
        local.get 10
        i32.const 280
        i32.add
        local.get 9
        call $fn_486
        block (result f32)  ;; label = @3
          local.get 9
          i32.load offset=108
          i32.const 2
          i32.eq
          if  ;; label = @4
            local.get 10
            i32.load offset=284
            f32.convert_i32_s
            br 1 (;@3;)
          end
          v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
          local.get 10
          v128.load64_zero offset=280
          f32x4.convert_i32x4_s
          f32x4.div
          local.set 46
          f32.const 0x1p+0 (;=1;)
        end
        local.set 30
        local.get 6
        local.get 5
        local.get 16
        select
        local.set 28
        local.get 40
        local.get 41
        f32.lt
        local.set 29
        local.get 37
        local.get 42
        f32.lt
        local.set 15
        local.get 34
        local.get 39
        f32.lt
        local.set 20
        local.get 36
        local.get 38
        f32.lt
        local.set 16
        local.get 10
        local.get 46
        local.get 46
        i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
        local.get 10
        v128.load offset=164 align=4
        f32x4.mul
        v128.store offset=164 align=4
        local.get 10
        local.get 30
        f32.const 0x0p+0 (;=0;)
        local.get 13
        i32.const 1
        i32.eq
        local.tee 13
        select
        local.tee 33
        f32x4.splat
        local.get 46
        f32x4.extract_lane 1
        local.tee 30
        f32.neg
        local.get 30
        local.get 13
        select
        local.tee 35
        f32x4.splat
        local.get 10
        v128.load offset=180 align=4
        f32x4.mul
        f32x4.add
        v128.store offset=180 align=4
        block  ;; label = @3
          local.get 11
          i32.eqz
          if  ;; label = @4
            local.get 10
            i32.const 863468
            v128.load align=4
            v128.store offset=280 align=8
            br 1 (;@3;)
          end
          local.get 10
          local.get 46
          f32x4.extract_lane 0
          local.tee 31
          local.get 11
          v128.load64_zero align=1
          local.tee 46
          local.get 46
          f32x4.floor
          local.get 3
          select
          v128.const i32x4 0x3f008000 0x3f008000 0x3f008000 0x3f008000
          f32x4.add
          local.tee 48
          local.get 11
          v128.load64_zero offset=8 align=1
          local.tee 46
          local.get 46
          f32x4.neg
          f32x4.floor
          f32x4.neg
          local.get 3
          select
          v128.const i32x4 0xbf008000 0xbf008000 0xbf008000 0xbf008000
          f32x4.add
          local.tee 47
          f32x4.add
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.mul
          local.tee 49
          f32x4.extract_lane 0
          local.tee 32
          local.get 48
          f32x4.extract_lane 0
          local.tee 30
          local.get 30
          local.get 32
          f32.gt
          select
          f32.mul
          f32.const 0x0p+0 (;=0;)
          f32.add
          f32.store offset=280
          local.get 10
          local.get 31
          local.get 32
          local.get 47
          f32x4.extract_lane 0
          local.get 49
          local.get 47
          f32x4.gt
          local.tee 46
          i32x4.extract_lane 0
          i32.const 1
          i32.and
          select
          f32.mul
          f32.const 0x0p+0 (;=0;)
          f32.add
          f32.store offset=288
          local.get 10
          local.get 33
          local.get 35
          local.get 49
          f32x4.extract_lane 1
          local.tee 32
          local.get 48
          f32x4.extract_lane 1
          local.tee 30
          local.get 30
          local.get 32
          f32.gt
          select
          f32.mul
          f32.add
          local.tee 31
          local.get 33
          local.get 35
          local.get 32
          local.get 47
          f32x4.extract_lane 1
          local.get 46
          i64x2.extend_low_i32x4_s
          i32x4.extract_lane 2
          i32.const 1
          i32.and
          select
          f32.mul
          f32.add
          local.tee 30
          local.get 35
          f32.const 0x0p+0 (;=0;)
          f32.lt
          local.tee 11
          select
          f32.store offset=292
          local.get 10
          local.get 30
          local.get 31
          local.get 11
          select
          f32.store offset=284
        end
        local.get 5
        local.get 28
        local.get 5
        select
        local.set 5
        local.get 41
        local.get 40
        local.get 29
        select
        local.set 40
        local.get 42
        local.get 37
        local.get 15
        select
        local.set 37
        local.get 34
        local.get 39
        local.get 20
        select
        local.set 39
        local.get 36
        local.get 38
        local.get 16
        select
        local.set 38
        local.get 25
        local.get 27
        i32.or
        local.set 25
        local.get 22
        local.get 23
        i32.const 3
        i32.shl
        i32.add
        local.tee 11
        local.get 12
        local.get 10
        i32.const 112
        i32.add
        local.get 14
        i32.const 56
        i32.add
        local.get 10
        i32.const 280
        i32.add
        call $fn_6349
        local.get 11
        i32.load
        i32.add
        i32.store
        local.get 2
        local.set 11
        local.get 17
        i32.const 1
        i32.add
        local.tee 17
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
      i32.const 2
      i32.const 0
      local.get 25
      i32.const 1
      i32.and
      select
      local.set 17
      local.get 12
      i32.load16_u offset=78
      i32.const -308
      i32.and
      local.set 2
      local.get 11
      i32.const 3
      i32.and
      i32.const 256
      i32.const 0
      local.get 24
      i32.const 1
      i32.and
      select
      i32.or
    end
    local.set 0
    local.get 12
    local.get 40
    f32.store offset=32
    local.get 12
    local.get 37
    f32.store offset=28
    local.get 12
    local.get 39
    f32.store offset=24
    local.get 12
    local.get 38
    f32.store offset=20
    local.get 12
    local.get 17
    local.get 5
    i32.const 1
    i32.eq
    i32.or
    i32.store16 offset=14
    local.get 12
    local.get 5
    i32.const 4
    i32.shl
    i32.const 48
    i32.and
    local.get 0
    local.get 2
    i32.or
    i32.or
    i32.store16 offset=78
    local.get 10
    i32.const 320
    i32.add
    global.set 0
    local.get 12)
  ;; Function 6349
  ;; Public source: (anonymous namespace)::TextureOpImpl::appendQuad(DrawQuad*, SkRGBA4f<(SkAlphaType)2> const&, SkRect const&) | src/gpu/ganesh/ops/TextureOp.cpp | match: exact
  (func $fn_6349 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 0
    i32.store offset=136
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.store offset=120 align=4
    local.get 4
    i32.const 0
    i32.store offset=84
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.store offset=68 align=4
    block  ;; label = @1
      local.get 1
      local.get 4
      i32.const 36
      i32.add
      call $fn_6398
      local.tee 7
      if  ;; label = @2
        local.get 1
        i32.load offset=104
        i32.const 15
        i32.and
        local.set 6
        br 1 (;@1;)
      end
      local.get 1
      i32.const 0
      i32.store offset=104
      i32.const 1
      local.set 7
    end
    local.get 4
    local.get 2
    v128.load align=4
    v128.store align=8
    local.get 4
    local.get 3
    v128.load align=4
    v128.store offset=16 align=8
    i32.const 48
    local.set 8
    local.get 0
    i32.const 36
    i32.add
    local.tee 9
    i32.const 88
    i32.const 72
    local.get 1
    i32.load offset=48
    i32.const 3
    i32.eq
    select
    i32.const 48
    i32.const 32
    local.get 1
    i32.load offset=100
    i32.const 3
    i32.eq
    select
    i32.add
    local.tee 5
    call $fn_499
    local.get 0
    i32.load offset=40
    local.get 0
    i32.load offset=48
    i32.add
    local.get 5
    i32.sub
    local.tee 5
    local.get 5
    i32.load8_u
    i32.const -20
    i32.and
    local.get 1
    i32.load8_u offset=48
    i32.const 3
    i32.and
    i32.or
    i32.const 16
    i32.or
    local.tee 10
    i32.store8
    local.get 5
    local.get 1
    i32.load8_u offset=100
    i32.const 2
    i32.shl
    i32.const 12
    i32.and
    local.get 10
    i32.const 243
    i32.and
    i32.or
    i32.store8
    local.get 5
    local.get 4
    v128.load align=8
    v128.store offset=4 align=4
    local.get 5
    local.get 4
    v128.load offset=16 align=8
    v128.store offset=20 align=4
    local.get 5
    local.get 6
    i32.store8 offset=36
    local.get 5
    i32.const 40
    i32.add
    local.set 5
    block  ;; label = @1
      local.get 1
      i32.load offset=48
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 5
        local.get 1
        v128.load align=4
        v128.store align=4
        local.get 5
        local.get 1
        v128.load offset=32 align=4
        v128.store offset=32 align=4
        local.get 5
        local.get 1
        v128.load offset=16 align=4
        v128.store offset=16 align=4
        br 1 (;@1;)
      end
      local.get 5
      local.get 1
      v128.load align=4
      v128.store align=4
      local.get 5
      local.get 1
      v128.load offset=16 align=4
      v128.store offset=16 align=4
      i32.const 32
      local.set 8
    end
    local.get 5
    local.get 8
    i32.add
    local.set 5
    block  ;; label = @1
      local.get 1
      i32.load offset=100
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 5
        local.get 1
        v128.load offset=52 align=4
        v128.store align=4
        local.get 5
        local.get 1
        v128.load offset=84 align=4
        v128.store offset=32 align=4
        br 1 (;@1;)
      end
      local.get 5
      local.get 1
      v128.load offset=52 align=4
      v128.store align=4
    end
    local.get 5
    local.get 1
    v128.load offset=68 align=4
    v128.store offset=16 align=4
    local.get 0
    local.get 0
    i32.load offset=52
    i32.const 1
    i32.add
    i32.store offset=52
    local.get 1
    i32.load offset=48
    local.tee 5
    local.get 0
    i32.load offset=56
    i32.gt_s
    if  ;; label = @1
      local.get 0
      local.get 5
      i32.store offset=56
    end
    local.get 1
    i32.load offset=100
    local.tee 1
    local.get 0
    i32.load offset=60
    i32.gt_s
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=60
    end
    local.get 7
    i32.const 2
    i32.ge_s
    if  ;; label = @1
      local.get 4
      local.get 2
      v128.load align=4
      v128.store align=8
      local.get 4
      local.get 3
      v128.load align=4
      v128.store offset=16 align=8
      i32.const 48
      local.set 6
      local.get 4
      i32.load8_u offset=140
      local.set 2
      local.get 9
      i32.const 88
      i32.const 72
      local.get 4
      i32.load offset=84
      i32.const 3
      i32.eq
      select
      i32.const 48
      i32.const 32
      local.get 4
      i32.load offset=136
      i32.const 3
      i32.eq
      select
      i32.add
      local.tee 1
      call $fn_499
      local.get 0
      i32.load offset=40
      local.get 0
      i32.load offset=48
      i32.add
      local.get 1
      i32.sub
      local.tee 1
      local.get 1
      i32.load8_u
      i32.const -20
      i32.and
      local.get 4
      i32.load8_u offset=84
      i32.const 3
      i32.and
      i32.or
      i32.const 16
      i32.or
      local.tee 3
      i32.store8
      local.get 1
      local.get 4
      i32.load8_u offset=136
      i32.const 2
      i32.shl
      i32.const 12
      i32.and
      local.get 3
      i32.const 243
      i32.and
      i32.or
      i32.store8
      local.get 1
      local.get 4
      v128.load align=8
      v128.store offset=4 align=4
      local.get 1
      local.get 4
      v128.load offset=16 align=8
      v128.store offset=20 align=4
      local.get 1
      local.get 2
      i32.const 15
      i32.and
      i32.store8 offset=36
      local.get 1
      i32.const 40
      i32.add
      local.set 1
      block  ;; label = @2
        local.get 4
        i32.load offset=84
        i32.const 3
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 4
          v128.load offset=36 align=4
          v128.store align=4
          local.get 1
          local.get 4
          v128.load offset=68 align=4
          v128.store offset=32 align=4
          local.get 1
          local.get 4
          v128.load offset=52 align=4
          v128.store offset=16 align=4
          br 1 (;@2;)
        end
        local.get 1
        local.get 4
        v128.load offset=36 align=4
        v128.store align=4
        local.get 1
        local.get 4
        v128.load offset=52 align=4
        v128.store offset=16 align=4
        i32.const 32
        local.set 6
      end
      local.get 1
      local.get 6
      i32.add
      local.set 1
      block  ;; label = @2
        local.get 4
        i32.load offset=136
        i32.const 3
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 4
          v128.load offset=88 align=4
          v128.store align=4
          local.get 1
          local.get 4
          v128.load offset=120 align=4
          v128.store offset=32 align=4
          br 1 (;@2;)
        end
        local.get 1
        local.get 4
        v128.load offset=88 align=4
        v128.store align=4
      end
      local.get 1
      local.get 4
      v128.load offset=104 align=4
      v128.store offset=16 align=4
      local.get 0
      local.get 0
      i32.load offset=52
      i32.const 1
      i32.add
      i32.store offset=52
      local.get 4
      i32.load offset=84
      local.tee 1
      local.get 0
      i32.load offset=56
      i32.gt_s
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.store offset=56
      end
      local.get 4
      i32.load offset=136
      local.tee 1
      local.get 0
      i32.load offset=60
      i32.gt_s
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.store offset=60
      end
      local.get 0
      local.get 0
      i32.load16_u offset=76
      i32.const 1
      i32.add
      i32.store16 offset=76
    end
    local.get 4
    i32.const 144
    i32.add
    global.set 0
    local.get 7)
  ;; Function 6350
  ;; Public source: (anonymous namespace)::safe_to_ignore_subset_rect(GrAAType, SkFilterMode, DrawQuad const&, SkRect const&) | src/gpu/ganesh/ops/TextureOp.cpp | match: exact
  (func $fn_6350 (type 8) (param i32 i32 i32 i32) (result i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i32 i32 i32 v128 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 14
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.load offset=100
      local.tee 15
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 14
        local.get 2
        i32.const 52
        i32.add
        call $fn_1605
        local.get 2
        i32.load offset=100
        local.set 15
        br 1 (;@1;)
      end
      local.get 14
      local.get 2
      f32.load offset=64
      local.tee 7
      local.get 2
      f32.load offset=60
      local.tee 9
      local.get 7
      local.get 9
      f32.lt
      select
      local.tee 4
      local.get 2
      f32.load offset=56
      local.tee 11
      local.get 2
      f32.load offset=52
      local.tee 10
      local.get 10
      local.get 11
      f32.gt
      select
      local.tee 5
      local.get 4
      local.get 5
      f32.lt
      select
      f32.store
      local.get 2
      f32.load offset=68
      local.set 4
      local.get 2
      f32.load offset=72
      local.set 5
      local.get 2
      f32.load offset=76
      local.set 6
      local.get 2
      f32.load offset=80
      local.set 8
      local.get 14
      local.get 7
      local.get 9
      local.get 7
      local.get 9
      f32.gt
      select
      local.tee 7
      local.get 11
      local.get 10
      local.get 10
      local.get 11
      f32.lt
      select
      local.tee 9
      local.get 7
      local.get 9
      f32.gt
      select
      f32.store offset=8
      local.get 14
      local.get 8
      local.get 6
      local.get 6
      local.get 8
      f32.lt
      select
      local.tee 7
      local.get 5
      local.get 4
      local.get 4
      local.get 5
      f32.lt
      select
      local.tee 9
      local.get 7
      local.get 9
      f32.gt
      select
      f32.store offset=12
      local.get 14
      local.get 8
      local.get 6
      local.get 6
      local.get 8
      f32.gt
      select
      local.tee 6
      local.get 5
      local.get 4
      local.get 4
      local.get 5
      f32.gt
      select
      local.tee 4
      local.get 4
      local.get 6
      f32.gt
      select
      f32.store offset=4
    end
    local.get 2
    i32.load offset=48
    local.set 16
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 1
        i32.or
        br_if 0 (;@2;)
        local.get 16
        br_if 0 (;@2;)
        local.get 15
        br_if 0 (;@2;)
        local.get 14
        f32.load
        local.tee 4
        local.get 14
        f32.load offset=8
        local.tee 5
        f32.lt
        i32.eqz
        br_if 0 (;@2;)
        local.get 14
        f32.load offset=4
        local.tee 6
        local.get 14
        f32.load offset=12
        local.tee 8
        f32.lt
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 3
        f32.load offset=8
        local.tee 5
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 3
        f32.load
        local.tee 4
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 5
        f32.lt
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        f32.load offset=4
        local.tee 4
        local.get 3
        f32.load offset=12
        local.tee 5
        f32.lt
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 6
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 8
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=60
        local.get 2
        f32.load offset=52
        local.tee 6
        f32.sub
        local.tee 8
        f32.const 0x0p+0 (;=0;)
        f32.eq
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=72
        local.get 2
        f32.load offset=68
        local.tee 7
        f32.sub
        local.tee 9
        f32.const 0x0p+0 (;=0;)
        f32.eq
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=16
        local.set 4
        block  ;; label = @3
          local.get 2
          f32.load offset=8
          local.get 2
          f32.load
          local.tee 5
          f32.sub
          local.tee 11
          f32.const 0x0p+0 (;=0;)
          f32.eq
          br_if 0 (;@3;)
          local.get 2
          f32.load offset=20
          local.get 4
          f32.sub
          local.tee 10
          f32.const 0x0p+0 (;=0;)
          f32.eq
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 8
            local.get 11
            f32.eq
            if  ;; label = @5
              local.get 5
              local.get 6
              f32.sub
              local.tee 12
              local.get 12
              f32.floor
              f32.eq
              br_if 1 (;@4;)
            end
            local.get 8
            local.get 11
            f32.neg
            f32.ne
            br_if 2 (;@2;)
            local.get 6
            local.get 5
            f32.add
            local.tee 5
            local.get 5
            f32.floor
            f32.ne
            br_if 2 (;@2;)
          end
          block  ;; label = @4
            local.get 9
            local.get 10
            f32.ne
            br_if 0 (;@4;)
            local.get 4
            local.get 7
            f32.sub
            local.tee 5
            local.get 5
            f32.floor
            f32.ne
            br_if 0 (;@4;)
            i32.const 1
            local.set 1
            br 3 (;@1;)
          end
          local.get 9
          local.get 10
          f32.neg
          f32.ne
          br_if 1 (;@2;)
          local.get 7
          local.get 4
          f32.add
          local.tee 4
          local.get 4
          f32.floor
          f32.ne
          br_if 1 (;@2;)
          i32.const 1
          local.set 1
          br 2 (;@1;)
        end
        local.get 2
        f32.load offset=4
        local.get 5
        f32.sub
        local.tee 11
        f32.const 0x0p+0 (;=0;)
        f32.eq
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=24
        local.get 4
        f32.sub
        local.tee 10
        f32.const 0x0p+0 (;=0;)
        f32.eq
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 8
          local.get 10
          f32.eq
          if  ;; label = @4
            local.get 4
            local.get 6
            f32.sub
            local.tee 12
            local.get 12
            f32.floor
            f32.eq
            br_if 1 (;@3;)
          end
          local.get 8
          local.get 10
          f32.neg
          f32.ne
          br_if 1 (;@2;)
          local.get 6
          local.get 4
          f32.add
          local.tee 4
          local.get 4
          f32.floor
          f32.ne
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 9
          local.get 11
          f32.ne
          br_if 0 (;@3;)
          local.get 5
          local.get 7
          f32.sub
          local.tee 4
          local.get 4
          f32.floor
          f32.ne
          br_if 0 (;@3;)
          i32.const 1
          local.set 1
          br 2 (;@1;)
        end
        local.get 9
        local.get 11
        f32.neg
        f32.ne
        br_if 0 (;@2;)
        local.get 7
        local.get 5
        f32.add
        local.tee 4
        local.get 4
        f32.floor
        f32.ne
        br_if 0 (;@2;)
        i32.const 1
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 1
        local.get 14
        v128.load
        local.tee 17
        f32x4.extract_lane 0
        local.get 17
        f32x4.extract_lane 2
        f32.lt
        i32.eqz
        br_if 1 (;@1;)
        local.get 17
        f32x4.extract_lane 1
        local.get 17
        f32x4.extract_lane 3
        f32.lt
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        v128.load align=4
        v128.const i32x4 0x3f008000 0x3f008000 0xbf008000 0xbf008000
        f32x4.add
        local.tee 18
        f32x4.extract_lane 0
        local.get 18
        f32x4.extract_lane 2
        f32.lt
        local.get 18
        local.get 17
        f32x4.le
        local.get 18
        local.get 17
        f32x4.ge
        i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
        i32x4.all_true
        i32.and
        local.get 18
        f32x4.extract_lane 1
        local.get 18
        f32x4.extract_lane 3
        f32.lt
        i32.and
        local.set 1
        br 1 (;@1;)
      end
      i32.const 0
      local.set 1
      local.get 15
      local.get 16
      i32.or
      br_if 0 (;@1;)
      local.get 2
      v128.load64_zero align=4
      local.tee 17
      local.get 2
      v128.load offset=8 align=4
      local.get 17
      i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
      f32x4.sub
      f32x4.abs
      local.get 2
      v128.load64_zero offset=16 align=4
      local.tee 17
      local.get 2
      v128.load offset=24 align=4
      local.get 17
      i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
      f32x4.sub
      f32x4.abs
      f32x4.add
      local.tee 17
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      f32x4.gt
      v128.not
      local.tee 18
      i64x2.extract_lane 0
      local.get 18
      i64x2.extend_low_i32x4_s
      i64x2.extract_lane 1
      i64.or
      i32.wrap_i64
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 2
      f32.load offset=76
      local.set 6
      local.get 2
      f32.load offset=60
      local.set 8
      local.get 2
      f32.load offset=68
      local.set 4
      local.get 2
      f32.load offset=72
      local.set 7
      local.get 2
      f32.load offset=52
      local.set 5
      local.get 2
      f32.load offset=56
      local.set 9
      local.get 2
      local.get 0
      local.get 2
      i32.load offset=104
      call $fn_2192
      local.set 0
      local.get 14
      f32.load
      local.tee 11
      local.get 14
      f32.load offset=8
      local.tee 10
      f32.lt
      i32.eqz
      br_if 0 (;@1;)
      local.get 14
      f32.load offset=4
      local.tee 12
      local.get 14
      f32.load offset=12
      local.tee 13
      f32.lt
      i32.eqz
      br_if 0 (;@1;)
      local.get 10
      local.get 3
      f32.load offset=8
      f32.const 0x1p+0 (;=1;)
      f32.const 0x1p-1 (;=0.5;)
      local.get 0
      select
      local.tee 10
      local.get 9
      local.get 5
      f32.sub
      f32.abs
      local.get 7
      local.get 4
      f32.sub
      f32.abs
      f32.add
      local.get 17
      f32x4.extract_lane 1
      f32.div
      local.tee 7
      local.get 8
      local.get 5
      f32.sub
      f32.abs
      local.get 6
      local.get 4
      f32.sub
      f32.abs
      f32.add
      local.get 17
      f32x4.extract_lane 0
      f32.div
      local.tee 4
      local.get 2
      f32.load offset=60
      local.get 2
      f32.load offset=52
      f32.eq
      local.tee 0
      select
      f32.mul
      f32.const 0x1.01p-1 (;=0.501953;)
      f32.add
      local.tee 5
      f32.sub
      local.tee 6
      f32.le
      local.get 3
      f32.load
      local.get 5
      f32.add
      local.tee 5
      local.get 11
      f32.le
      local.get 3
      f32.load offset=4
      local.get 10
      local.get 4
      local.get 7
      local.get 0
      select
      f32.mul
      f32.const 0x1.01p-1 (;=0.501953;)
      f32.add
      local.tee 4
      f32.add
      local.tee 8
      local.get 3
      f32.load offset=12
      local.get 4
      f32.sub
      local.tee 4
      f32.lt
      local.get 5
      local.get 6
      f32.lt
      i32.and
      i32.and
      local.get 8
      local.get 12
      f32.le
      i32.and
      i32.and
      local.get 4
      local.get 13
      f32.ge
      i32.and
      local.set 1
    end
    local.get 14
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 6351
  ;; Public source: skgpu::ganesh::TextureOp::Make(GrRecordingContext*, GrSurfaceProxyView, SkAlphaType, sk_sp<GrColorSpaceXform>, SkFilterMode, SkMipmapMode, SkRGBA4f<(SkAlphaType)2> const&, skgpu::ganesh::TextureOp::Saturate, SkBlendMode, GrAAType, DrawQuad*, SkRect const*) | src/gpu/ganesh/ops/TextureOp.cpp | match: likely
  (func $fn_6351 (type 57) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 v128 v128 v128 v128 i64)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 11
    global.set 0
    local.get 11
    local.get 8
    i32.store offset=196
    local.get 11
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=176 align=8
    local.get 1
    i32.load
    local.set 8
    block  ;; label = @1
      local.get 10
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 10
        local.get 8
        call $fn_1588
        br_if 1 (;@1;)
        local.get 1
        i32.load
        local.tee 8
        i64.load offset=120
        local.set 26
        local.get 11
        i64.const 0
        i64.store offset=176
        local.get 11
        local.get 26
        i32.wrap_i64
        f32.convert_i32_s
        f32.store offset=184
        local.get 11
        local.get 26
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        f32.convert_i32_s
        f32.store offset=188
        local.get 11
        i32.const 176
        i32.add
        local.set 10
      end
      local.get 11
      i32.const 144
      i32.add
      local.get 8
      call $fn_486
      local.get 11
      i32.load offset=144
      local.tee 8
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 11
      i32.load offset=148
      local.tee 12
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.get 10
      local.get 10
      f32.load offset=12
      local.tee 14
      local.get 12
      f32.convert_i32_u
      f32.ge
      select
      local.get 10
      local.get 10
      f32.load offset=8
      local.tee 16
      local.get 8
      f32.convert_i32_u
      f32.ge
      local.get 10
      f32.load
      local.tee 15
      f32.const 0x0p+0 (;=0;)
      f32.le
      local.get 15
      local.get 16
      f32.lt
      local.get 14
      local.get 10
      f32.load offset=4
      local.tee 17
      f32.gt
      i32.and
      i32.and
      local.get 17
      f32.const 0x0p+0 (;=0;)
      f32.le
      i32.and
      i32.and
      select
      local.set 10
    end
    i32.const 0
    local.set 8
    i32.const 0
    local.set 12
    local.get 4
    if  ;; label = @1
      local.get 11
      i32.const 144
      i32.add
      local.get 9
      i32.const 52
      i32.add
      local.get 9
      call $fn_3783
      local.get 11
      i32.load8_u offset=145
      drop
      local.get 4
      i32.const 0
      local.get 11
      i32.load8_u offset=144
      select
      local.set 12
    end
    local.get 11
    i32.load offset=196
    local.get 9
    i32.load offset=104
    local.get 9
    local.get 11
    i32.const 196
    i32.add
    local.get 9
    i32.const 104
    i32.add
    local.tee 4
    call $fn_2788
    local.get 10
    if  ;; label = @1
      i32.const 0
      local.get 10
      local.get 11
      i32.load offset=196
      local.get 12
      local.get 9
      local.get 10
      call $fn_6350
      select
      local.set 8
    end
    block  ;; label = @1
      local.get 7
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.load
        local.set 2
        local.get 1
        i32.const 0
        i32.store
        local.get 1
        i32.load offset=4
        local.set 7
        local.get 1
        i32.load16_u offset=8
        local.set 1
        local.get 3
        i32.load
        local.set 13
        local.get 3
        i32.const 0
        i32.store
        local.get 11
        i32.load offset=196
        local.set 3
        i32.const 88
        call $allocate_or_abort_207
        local.set 0
        local.get 11
        local.get 3
        i32.store offset=220
        block  ;; label = @3
          i32.const 1868888
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1868888
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1868884
          call $fn_445
          i32.store
          i32.const 1868888
          i32.const 257
          i32.store16 align=1
        end
        local.get 0
        i32.const 1868884
        i32.load
        i32.store16 offset=12
        local.get 0
        i64.const 0
        i64.store offset=4 align=4
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=4
        local.get 0
        i32.const 0
        i32.store offset=32
        local.get 0
        i32.const 1837944
        i32.store
        local.get 0
        i32.const 1839652
        i32.store
        local.get 0
        local.tee 10
        i32.const 1840724
        i32.store
        local.get 0
        i32.const 36
        i32.add
        local.tee 0
        i32.const 0
        i32.store offset=12
        local.get 0
        i64.const 0
        i64.store offset=4 align=4
        local.get 0
        i32.const 1
        i32.store
        local.get 10
        i32.const 0
        i32.store offset=60
        local.get 10
        i64.const 0
        i64.store offset=52 align=4
        local.get 0
        i32.const 104
        call $fn_444
        local.get 10
        i32.const 65537
        i32.store offset=74 align=2
        local.get 10
        local.get 1
        i32.store16 offset=72
        local.get 10
        i32.const 0
        i32.store offset=68
        local.get 10
        local.get 13
        i32.store offset=64
        local.get 10
        i32.const 0
        i32.store offset=80
        local.get 10
        local.get 10
        i32.load16_u offset=78
        i32.const 64512
        i32.and
        local.get 12
        i32.const 3
        i32.and
        i32.const 512
        i32.const 0
        local.get 6
        select
        i32.or
        i32.const 256
        i32.const 0
        local.get 8
        select
        i32.or
        i32.or
        i32.store16 offset=78
        local.get 11
        i32.load offset=220
        local.get 9
        i32.load offset=104
        local.get 9
        local.get 11
        i32.const 220
        i32.add
        local.get 4
        call $fn_2788
        local.get 10
        local.get 11
        i32.load16_u offset=220
        i32.const 4
        i32.shl
        i32.const 48
        i32.and
        local.get 10
        i32.load16_u offset=78
        i32.const 65487
        i32.and
        i32.or
        i32.store16 offset=78
        local.get 11
        i32.const 144
        i32.add
        local.get 2
        call $fn_486
        local.get 9
        block (result v128)  ;; label = @3
          local.get 2
          i32.load offset=108
          i32.const 2
          i32.eq
          if  ;; label = @4
            local.get 11
            i32.load offset=148
            f32.convert_i32_s
            local.set 14
            v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
            br 1 (;@3;)
          end
          f32.const 0x1p+0 (;=1;)
          local.set 14
          v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
          local.get 11
          v128.load64_zero offset=144
          f32x4.convert_i32x4_s
          f32x4.div
        end
        local.tee 22
        local.get 22
        i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
        local.get 9
        v128.load offset=52 align=4
        f32x4.mul
        v128.store offset=52 align=1
        local.get 9
        local.get 14
        f32.const 0x0p+0 (;=0;)
        local.get 7
        i32.const 1
        i32.eq
        local.tee 0
        select
        local.tee 16
        f32x4.splat
        local.get 22
        f32x4.extract_lane 1
        local.tee 14
        f32.neg
        local.get 14
        local.get 0
        select
        local.tee 14
        f32x4.splat
        local.get 9
        v128.load offset=68 align=4
        f32x4.mul
        f32x4.add
        v128.store offset=68 align=1
        block  ;; label = @3
          local.get 8
          i32.eqz
          if  ;; label = @4
            local.get 11
            i32.const 863468
            v128.load align=4
            v128.store offset=144 align=8
            br 1 (;@3;)
          end
          local.get 11
          local.get 22
          f32x4.extract_lane 0
          local.tee 17
          local.get 8
          v128.load64_zero align=1
          local.tee 22
          local.get 22
          f32x4.floor
          local.get 12
          select
          v128.const i32x4 0x3f008000 0x3f008000 0x3f008000 0x3f008000
          f32x4.add
          local.tee 23
          local.get 8
          v128.load64_zero offset=8 align=1
          local.tee 22
          local.get 22
          f32x4.neg
          f32x4.floor
          f32x4.neg
          local.get 12
          select
          v128.const i32x4 0xbf008000 0xbf008000 0xbf008000 0xbf008000
          f32x4.add
          local.tee 22
          f32x4.add
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.mul
          local.tee 24
          f32x4.extract_lane 0
          local.tee 15
          local.get 23
          f32x4.extract_lane 0
          local.tee 18
          local.get 15
          local.get 18
          f32.lt
          select
          f32.mul
          f32.const 0x0p+0 (;=0;)
          f32.add
          f32.store offset=144
          local.get 11
          local.get 17
          local.get 15
          local.get 22
          f32x4.extract_lane 0
          local.get 24
          local.get 22
          f32x4.gt
          local.tee 25
          i32x4.extract_lane 0
          i32.const 1
          i32.and
          select
          f32.mul
          f32.const 0x0p+0 (;=0;)
          f32.add
          f32.store offset=152
          local.get 11
          local.get 16
          local.get 14
          local.get 24
          f32x4.extract_lane 1
          local.tee 15
          local.get 23
          f32x4.extract_lane 1
          local.tee 17
          local.get 15
          local.get 17
          f32.lt
          select
          f32.mul
          f32.add
          local.tee 17
          local.get 16
          local.get 14
          local.get 15
          local.get 22
          f32x4.extract_lane 1
          local.get 25
          i64x2.extend_low_i32x4_s
          i32x4.extract_lane 2
          i32.const 1
          i32.and
          select
          f32.mul
          f32.add
          local.tee 16
          local.get 14
          f32.const 0x0p+0 (;=0;)
          f32.lt
          local.tee 0
          select
          f32.store offset=156
          local.get 11
          local.get 16
          local.get 17
          local.get 0
          select
          f32.store offset=148
        end
        local.get 9
        local.get 11
        i32.load offset=220
        local.get 9
        i32.load offset=104
        call $fn_2192
        local.set 0
        block  ;; label = @3
          local.get 9
          i32.load offset=48
          i32.const 3
          i32.eq
          if  ;; label = @4
            local.get 11
            i32.const 200
            i32.add
            local.get 9
            call $fn_1605
            br 1 (;@3;)
          end
          local.get 11
          local.get 9
          f32.load offset=12
          local.tee 18
          local.get 9
          f32.load offset=8
          local.tee 19
          local.get 18
          local.get 19
          f32.lt
          select
          local.tee 14
          local.get 9
          f32.load offset=4
          local.tee 20
          local.get 9
          f32.load
          local.tee 21
          local.get 20
          local.get 21
          f32.lt
          select
          local.tee 16
          local.get 14
          local.get 16
          f32.lt
          select
          f32.store offset=200
          local.get 9
          f32.load offset=16
          local.set 14
          local.get 9
          f32.load offset=20
          local.set 16
          local.get 9
          f32.load offset=24
          local.set 15
          local.get 9
          f32.load offset=28
          local.set 17
          local.get 11
          local.get 18
          local.get 19
          local.get 18
          local.get 19
          f32.gt
          select
          local.tee 18
          local.get 20
          local.get 21
          local.get 20
          local.get 21
          f32.gt
          select
          local.tee 19
          local.get 18
          local.get 19
          f32.gt
          select
          f32.store offset=208
          local.get 11
          local.get 17
          local.get 15
          local.get 15
          local.get 17
          f32.lt
          select
          local.tee 18
          local.get 16
          local.get 14
          local.get 14
          local.get 16
          f32.lt
          select
          local.tee 19
          local.get 18
          local.get 19
          f32.gt
          select
          f32.store offset=212
          local.get 11
          local.get 17
          local.get 15
          local.get 15
          local.get 17
          f32.gt
          select
          local.tee 15
          local.get 16
          local.get 14
          local.get 14
          local.get 16
          f32.gt
          select
          local.tee 14
          local.get 14
          local.get 15
          f32.gt
          select
          f32.store offset=204
        end
        local.get 11
        i32.load offset=220
        local.set 1
        local.get 10
        local.get 11
        v128.load offset=200 align=4
        v128.store offset=20 align=4
        local.get 10
        local.get 1
        i32.const 1
        i32.eq
        i32.const 2
        i32.const 0
        local.get 0
        select
        i32.or
        i32.store16 offset=14
        local.get 10
        local.get 9
        local.get 5
        local.get 11
        i32.const 144
        i32.add
        call $fn_6349
        local.set 1
        local.get 10
        i32.load offset=80
        local.set 0
        local.get 10
        local.get 2
        i32.store offset=80
        block  ;; label = @3
          local.get 0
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
        local.get 10
        local.get 1
        i32.store offset=84
        br 1 (;@1;)
      end
      local.get 11
      i64.const 0
      i64.store offset=148 align=4
      local.get 11
      local.get 5
      v128.load align=4
      v128.store offset=160 align=4
      local.get 11
      local.get 7
      call $fn_1861
      local.tee 4
      i32.store offset=144
      local.get 11
      local.get 4
      i32.eqz
      i32.store8 offset=156
      local.get 0
      i32.load offset=8
      i32.load offset=120
      local.set 0
      block  ;; label = @2
        local.get 8
        if  ;; label = @3
          local.get 11
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=200 align=8
          block  ;; label = @4
            block  ;; label = @5
              local.get 11
              i32.load offset=196
              br_if 0 (;@5;)
              local.get 9
              i32.const 52
              i32.add
              local.get 11
              i32.const 200
              i32.add
              local.tee 4
              call $fn_2193
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load
              local.set 5
              local.get 1
              i32.const 0
              i32.store
              local.get 11
              local.get 5
              i32.store offset=132
              local.get 11
              local.get 1
              i32.load16_u offset=8
              i32.store16 offset=140
              local.get 11
              local.get 1
              i32.load offset=4
              i32.store offset=136
              local.get 11
              i32.const 0
              i32.store offset=124
              local.get 11
              i32.const 1
              i32.store offset=128
              local.get 11
              local.get 12
              i32.store offset=120
              local.get 11
              i32.const 0
              i32.store16 offset=116
              local.get 11
              local.get 11
              v128.load offset=116 align=4
              v128.store offset=24 align=8
              local.get 11
              i32.const 132
              i32.add
              local.get 2
              i32.const 908636
              local.get 11
              i32.const 24
              i32.add
              local.get 8
              local.get 4
              local.get 0
              i32.const 874240
              call $fn_1073
              local.set 10
              local.get 11
              i32.load offset=132
              local.tee 1
              i32.eqz
              br_if 3 (;@2;)
              local.get 1
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.eq
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
            local.get 1
            i32.load
            local.set 4
            local.get 1
            i32.const 0
            i32.store
            local.get 11
            local.get 4
            i32.store offset=104
            local.get 11
            local.get 1
            i32.load16_u offset=8
            i32.store16 offset=112
            local.get 11
            local.get 1
            i32.load offset=4
            i32.store offset=108
            local.get 11
            i32.const 0
            i32.store offset=96
            local.get 11
            i32.const 1
            i32.store offset=100
            local.get 11
            local.get 12
            i32.store offset=92
            local.get 11
            i32.const 0
            i32.store16 offset=88
            local.get 11
            local.get 11
            v128.load offset=88 align=4
            v128.store offset=40 align=8
            local.get 11
            i32.const 104
            i32.add
            local.get 2
            i32.const 908636
            local.get 11
            i32.const 40
            i32.add
            local.get 8
            local.get 0
            i32.const 874240
            i32.const 0
            call $fn_1271
            local.set 10
            local.get 11
            i32.load offset=104
            local.tee 1
            i32.eqz
            br_if 2 (;@2;)
            local.get 1
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 2 (;@2;)
          end
          local.get 1
          local.get 1
          i32.load
          i32.load offset=4
          call_indirect (type 0)
          br 1 (;@2;)
        end
        local.get 1
        i32.load
        local.set 4
        local.get 1
        i32.const 0
        i32.store
        local.get 11
        local.get 4
        i32.store offset=76
        local.get 11
        local.get 1
        i32.load16_u offset=8
        i32.store16 offset=84
        local.get 11
        local.get 1
        i32.load offset=4
        i32.store offset=80
        local.get 11
        i32.const 0
        i32.store offset=68
        local.get 11
        i32.const 1
        i32.store offset=72
        local.get 11
        local.get 12
        i32.store offset=64
        local.get 11
        i32.const 0
        i32.store16 offset=60
        local.get 11
        local.get 11
        v128.load offset=60 align=4
        v128.store offset=8 align=8
        local.get 11
        i32.const 76
        i32.add
        local.get 2
        i32.const 908636
        local.get 11
        i32.const 8
        i32.add
        local.get 0
        i32.const 874240
        call $fn_1074
        local.set 10
        local.get 11
        i32.load offset=76
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 3
      i32.load
      local.set 0
      local.get 3
      i32.const 0
      i32.store
      local.get 11
      local.get 0
      i32.store offset=56
      local.get 10
      local.get 11
      i32.const 56
      i32.add
      call $fn_2813
      block  ;; label = @2
        local.get 11
        i32.load offset=56
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      i32.const 0
      i32.const 13
      i32.const 0
      call $fn_766
      local.set 1
      local.get 6
      if  ;; label = @2
        local.get 1
        call $fn_3875
        local.set 1
      end
      local.get 11
      i32.load offset=148
      local.set 0
      local.get 11
      local.get 1
      i32.store offset=148
      local.get 0
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 11
      i32.const 0
      i32.store8 offset=156
      local.get 11
      i32.const 144
      i32.add
      local.get 11
      i32.load offset=196
      local.get 9
      i32.const 0
      call $fn_2187
      local.set 10
      local.get 11
      i32.load offset=152
      local.set 0
      local.get 11
      i32.const 0
      i32.store offset=152
      local.get 0
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 11
      i32.load offset=148
      local.set 0
      local.get 11
      i32.const 0
      i32.store offset=148
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 11
    i32.const 224
    i32.add
    global.set 0
    local.get 10)
  ;; Function 6352
  ;; Initial table slot: 7521, 7709
  (func $fn_6352 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=164)
  ;; Function 6353
  ;; Public source: GrOpFlushState::tokenTracker() | src/gpu/ganesh/GrOpFlushState.cpp | match: exact
  ;; Initial table slot: 7499, 8217
  (func $fn_6353 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=212)
  ;; Function 6354
  ;; Initial table slot: 7435, 7592
  (func $fn_6354 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 153
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 6355
  ;; Public source: ButtCapDashedCircleOp::ButtCapDashedCircleOp(GrProcessorSet*, SkRGBA4f<(SkAlphaType)2> const&, SkMatrix const&, SkPoint, float, float, float, float, float, float) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: close
  (func $fn_6355 (type 252) (param i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32) (result i32)
    (local i32 i64 i64 f32 f32 f32 f32 f32 v128)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 11
    global.set 0
    block  ;; label = @1
      i32.const 1868856
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1868856
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1868852
      call $fn_445
      i32.store
      i32.const 1868856
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i32.const 1868852
    i32.load
    i32.store16 offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.const 1839652
    i32.store
    local.get 0
    i64.const 69784829952
    i64.store offset=68 align=4
    local.get 0
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=52 align=4
    local.get 0
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=36 align=4
    local.get 0
    i32.const 1840296
    i32.store
    local.get 0
    i32.const 0
    i32.store8 offset=80
    local.get 0
    local.get 1
    i32.store offset=76
    local.get 0
    local.get 0
    i32.load8_u offset=81
    i32.const 240
    i32.and
    i32.const 1
    i32.or
    i32.store8 offset=81
    local.get 0
    local.get 0
    i32.const 84
    i32.add
    i32.store offset=140
    local.get 0
    i64.const 0
    i64.store offset=164 align=4
    local.get 0
    i64.const 8589934592
    i64.store offset=144 align=4
    local.get 4
    i64.load align=4
    local.set 12
    local.get 3
    i32.load offset=36
    local.tee 4
    i32.const 192
    i32.and
    i32.const 128
    i32.eq
    if  ;; label = @1
      local.get 3
      i32.const 15
      i32.const 15
      i32.const 15
      i32.const 192
      local.get 3
      f32.load offset=32
      f32.const 0x1p+0 (;=1;)
      f32.ne
      select
      local.get 3
      f32.load offset=28
      f32.const 0x0p+0 (;=0;)
      f32.ne
      select
      local.get 3
      f32.load offset=24
      f32.const 0x0p+0 (;=0;)
      f32.ne
      select
      local.tee 4
      i32.store offset=36
    end
    block  ;; label = @1
      local.get 4
      i32.const 8
      i32.and
      if  ;; label = @2
        local.get 11
        local.get 12
        i64.store offset=16
        local.get 11
        local.get 12
        i64.store offset=24
        local.get 11
        i32.const 88
        i32.add
        local.get 3
        local.get 11
        i32.const 16
        i32.add
        call $fn_377
        br 1 (;@1;)
      end
      local.get 11
      local.get 3
      f32.load offset=8
      local.get 3
      f32.load
      local.get 12
      i32.wrap_i64
      f32.reinterpret_i32
      local.tee 14
      f32.mul
      local.get 3
      f32.load offset=4
      local.get 12
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      f32.reinterpret_i32
      local.tee 15
      f32.mul
      f32.add
      f32.add
      f32.store offset=88
      local.get 11
      local.get 3
      f32.load offset=20
      local.get 3
      f32.load offset=12
      local.get 14
      f32.mul
      local.get 3
      f32.load offset=16
      local.get 15
      f32.mul
      f32.add
      f32.add
      f32.store offset=92
    end
    f32.const 0x0p+0 (;=0;)
    local.set 14
    local.get 11
    i64.load offset=88
    local.set 12
    local.get 3
    local.get 5
    call $fn_692
    local.set 5
    local.get 3
    local.get 6
    call $fn_692
    local.set 6
    block  ;; label = @1
      local.get 7
      f32.const 0x0p+0 (;=0;)
      f32.eq
      if  ;; label = @2
        f32.const 0x1p+0 (;=1;)
        local.set 15
        br 1 (;@1;)
      end
      local.get 7
      call $cos_f32_551
      local.set 15
      local.get 7
      call $sin_f32_738
      local.set 14
    end
    local.get 11
    local.get 14
    f32.store offset=84
    local.get 11
    local.get 15
    f32.store offset=80
    local.get 11
    i32.const 1
    i32.store offset=92
    local.get 11
    local.get 11
    i32.const 80
    i32.add
    local.tee 1
    i64.extend_i32_u
    i64.const 4294967296
    i64.or
    local.tee 13
    i64.store offset=8
    local.get 11
    local.get 13
    i64.store offset=24
    local.get 11
    local.get 1
    i32.store offset=88
    local.get 11
    local.get 11
    i64.load offset=88 align=4
    i64.store
    local.get 3
    local.get 11
    i32.const 8
    i32.add
    local.get 11
    call $via_picture_recorder_finish_587
    local.get 11
    f32.load offset=80
    local.set 7
    local.get 11
    f32.load offset=84
    local.set 14
    local.get 3
    f32.load offset=16
    local.set 15
    local.get 3
    f32.load
    local.set 16
    local.get 3
    f32.load offset=12
    local.set 17
    local.get 3
    f32.load offset=4
    local.set 18
    local.get 0
    local.get 3
    i64.load offset=32 align=4
    i64.store offset=68 align=4
    local.get 0
    local.get 3
    v128.load offset=16 align=4
    v128.store offset=52 align=4
    local.get 0
    local.get 3
    v128.load align=4
    v128.store offset=36 align=4
    local.get 2
    v128.load align=4
    local.set 19
    local.get 11
    local.get 14
    local.get 7
    call $fn_1402
    f32.store offset=56
    local.get 11
    local.get 5
    f32.const 0x1p-1 (;=0.5;)
    local.get 6
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    local.get 6
    f32.abs
    f32.const 0x1p-12 (;=0.000244141;)
    f32.le
    select
    local.tee 6
    f32.sub
    f32.const -0x1p-1 (;=-0.5;)
    f32.add
    f32.store offset=44
    local.get 11
    local.get 19
    v128.store offset=24 align=8
    local.get 11
    local.get 5
    local.get 6
    f32.add
    local.tee 5
    f32.const 0x1p-1 (;=0.5;)
    f32.add
    local.tee 6
    f32.store offset=40
    local.get 11
    local.get 6
    local.get 12
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    f32.reinterpret_i32
    local.tee 7
    f32.add
    f32.store offset=76
    local.get 11
    local.get 6
    local.get 12
    i32.wrap_i64
    f32.reinterpret_i32
    local.tee 14
    f32.add
    f32.store offset=72
    local.get 11
    local.get 7
    local.get 6
    f32.sub
    f32.store offset=68
    local.get 11
    local.get 14
    local.get 6
    f32.sub
    f32.store offset=64
    local.get 11
    local.get 8
    f32.store offset=48
    local.get 11
    local.get 8
    local.get 9
    f32.add
    local.tee 6
    f32.neg
    local.get 6
    local.get 16
    local.get 15
    f32.mul
    local.get 18
    local.get 17
    f32.mul
    f32.lt
    select
    f32.store offset=52
    local.get 11
    local.get 10
    local.get 6
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    local.tee 8
    f32.add
    local.get 6
    call $fn_614
    local.get 8
    f32.sub
    f32.store offset=60
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=144
      local.tee 2
      local.get 0
      i32.load offset=148
      i32.const 1
      i32.shr_u
      i32.lt_s
      if  ;; label = @2
        local.get 0
        i32.load offset=140
        local.get 2
        i32.const 56
        i32.mul
        i32.add
        local.tee 2
        local.get 11
        v128.load offset=24 align=4
        v128.store align=4
        local.get 2
        local.get 11
        i64.load offset=72 align=4
        i64.store offset=48 align=4
        local.get 2
        local.get 11
        v128.load offset=56 align=4
        v128.store offset=32 align=4
        local.get 2
        local.get 11
        v128.load offset=40 align=4
        v128.store offset=16 align=4
        br 1 (;@1;)
      end
      local.get 2
      i32.const 76695844
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=144
        local.set 2
      end
      local.get 1
      i64.const 76695844
      i64.store offset=24
      local.get 1
      i32.const 56
      i32.store offset=16
      local.get 1
      i32.const 8
      i32.add
      local.get 1
      i32.const 16
      i32.add
      local.get 2
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 1
      i32.load offset=8
      local.get 0
      i32.load offset=144
      i32.const 56
      i32.mul
      i32.add
      local.tee 2
      local.get 11
      v128.load offset=24 align=4
      v128.store align=4
      local.get 2
      local.get 11
      i64.load offset=72 align=4
      i64.store offset=48 align=4
      local.get 2
      local.get 11
      v128.load offset=56 align=4
      v128.store offset=32 align=4
      local.get 2
      local.get 11
      v128.load offset=40 align=4
      v128.store offset=16 align=4
      local.get 1
      i64.load offset=8
      local.set 12
      block  ;; label = @2
        local.get 0
        i32.load offset=144
        i32.const 56
        i32.mul
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 12
        i32.wrap_i64
        local.get 0
        i32.load offset=140
        local.get 2
        memory.copy
      end
      local.get 0
      i32.load8_u offset=148
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load offset=140
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 12
      i64.store32 offset=140
      local.get 0
      local.get 12
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 56
      i32.div_u
      i32.const 1
      i32.shl
      i32.const 1
      i32.or
      i32.store offset=148
    end
    local.get 0
    local.get 0
    i32.load offset=144
    i32.const 1
    i32.add
    i32.store offset=144
    local.get 1
    i32.const 32
    i32.add
    global.set 0
    local.get 0
    local.get 5
    local.get 7
    f32.add
    f32.store offset=32
    local.get 0
    local.get 5
    local.get 14
    f32.add
    f32.store offset=28
    local.get 0
    local.get 7
    local.get 5
    f32.sub
    f32.store offset=24
    local.get 0
    local.get 14
    local.get 5
    f32.sub
    f32.store offset=20
    local.get 0
    i64.const 206158430224
    i64.store offset=152 align=4
    local.get 0
    i32.const 1
    i32.store16 offset=14
    local.get 11
    i32.const 96
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6356
  ;; Public source: EllipseGeometryProcessor::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7471, 7529
  (func $fn_6356 (type 6) (param i32 i32 i32 i32)
    local.get 1
    local.get 2
    local.get 0
    i32.const 68
    i32.add
    local.get 3
    i32.const 108
    i32.add
    local.get 0
    i32.const 24
    i32.add
    call $fn_767)
  ;; Function 6357
  ;; Public source: EllipticalRRectOp::onCreateProgramInfo(GrCaps const*, SkArenaAlloc*, GrSurfaceProxyView const&, bool, GrAppliedClip&&, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: close
  ;; Initial table slot: 7464, 7511
  (func $fn_6357 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 v128 v128 f32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 10
    global.set 0
    local.get 10
    local.get 0
    i32.const 36
    i32.add
    call $fn_303
    local.get 10
    i32.load8_u offset=40
    if  ;; label = @1
      local.get 10
      v128.load
      local.set 16
      local.get 10
      v128.load offset=16
      local.set 17
      local.get 10
      f32.load offset=32
      local.set 18
      local.get 10
      i32.load offset=36
      local.set 12
      local.get 0
      i32.load8_u offset=85
      local.set 13
      local.get 0
      i32.load8_u offset=84
      local.set 14
      local.get 0
      i32.load8_u offset=86
      local.set 11
      local.get 2
      i32.const 157
      i32.const 4
      call $fn_261
      local.set 9
      local.get 2
      i32.load offset=4
      local.set 15
      local.get 2
      local.get 9
      i32.const 152
      i32.add
      i32.store offset=4
      local.get 2
      i32.const 7434
      local.get 9
      local.get 15
      i32.sub
      call $fn_262
      local.get 9
      i32.const 19
      i32.store offset=4
      local.get 9
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=8 align=4
      local.get 9
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=24 align=4
      local.get 9
      i32.const 0
      i32.store offset=40
      local.get 9
      i32.const 1835588
      i32.store
      local.get 9
      local.get 11
      i32.store8 offset=149
      local.get 9
      local.get 14
      i32.store8 offset=148
      local.get 9
      local.get 12
      i32.store offset=144
      local.get 9
      local.get 18
      f32.store offset=140
      local.get 9
      local.get 17
      v128.store offset=124 align=4
      local.get 9
      local.get 16
      v128.store offset=108 align=4
      local.get 9
      i32.const 1840240
      i32.store
      local.get 9
      i32.const 1
      i32.store offset=104
      local.get 9
      i32.const 16
      i32.store8 offset=100
      local.get 9
      i32.const 3
      i32.store offset=96
      local.get 9
      i32.const 54054
      i32.store offset=92
      local.get 9
      i32.const 1
      i32.store offset=88
      local.get 9
      local.get 11
      i32.const 14
      i32.or
      i32.store8 offset=84
      local.get 9
      i32.const 2
      i32.const 1
      local.get 11
      select
      i32.store offset=80
      local.get 9
      i32.const 30912
      i32.store offset=76
      local.get 9
      i32.const 1
      i32.store offset=72
      local.get 9
      i32.const 23
      i32.store8 offset=68
      local.get 9
      i32.const 3
      i32.const 17
      local.get 13
      select
      i32.store offset=64
      local.get 9
      i32.const 39275
      i32.store offset=60
      local.get 9
      i32.const 1
      i32.store offset=56
      local.get 9
      i32.const 14
      i32.store8 offset=52
      local.get 9
      i32.const 1
      i32.store offset=48
      local.get 9
      i32.const 47239
      i32.store offset=44
      local.get 9
      i32.const 8
      i32.add
      local.get 9
      i32.const 44
      i32.add
      i32.const 4
      call $fn_501
      local.get 0
      local.get 0
      i32.const 76
      i32.add
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      local.get 6
      local.get 9
      i32.const 0
      local.get 7
      local.get 8
      call $fn_1162
      i32.store offset=152
    end
    local.get 10
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 6358
  ;; Public source: skia_private::TArray<EllipticalRRectOp::RRect, true>::push_back_n(int, EllipticalRRectOp::RRect const*) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  (func $fn_6358 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=8
      i32.const 1
      i32.shr_u
      local.get 0
      i32.load offset=4
      local.tee 4
      i32.sub
      i32.le_s
      if  ;; label = @2
        local.get 0
        i32.load
        local.set 8
        br 1 (;@1;)
      end
      i32.const 89478485
      local.get 4
      i32.sub
      local.get 1
      i32.lt_s
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=4
        local.set 4
      end
      local.get 7
      i64.const 89478485
      i64.store offset=24
      local.get 7
      i32.const 48
      i32.store offset=16
      local.get 7
      i32.const 8
      i32.add
      local.get 7
      i32.const 16
      i32.add
      local.get 1
      local.get 4
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 7
      i32.load offset=12
      local.set 6
      local.get 7
      i32.load offset=8
      local.set 8
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.const 48
        i32.mul
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 8
        local.get 0
        i32.load
        local.get 4
        memory.copy
      end
      local.get 0
      i32.load8_u offset=8
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 8
      i32.store
      local.get 0
      local.get 6
      i32.const 48
      i32.div_u
      i32.const 1
      i32.shl
      i32.const 1
      i32.or
      i32.store offset=8
      local.get 0
      i32.load offset=4
      local.set 4
    end
    local.get 0
    local.get 1
    local.get 4
    i32.add
    i32.store offset=4
    local.get 8
    local.get 4
    i32.const 48
    i32.mul
    i32.add
    local.set 4
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 8
      i32.const 0
      local.set 0
      local.get 1
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 1
        i32.const 2147483644
        i32.and
        local.set 9
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 4
          local.get 0
          i32.const 48
          i32.mul
          local.tee 3
          i32.add
          local.tee 5
          local.get 2
          local.get 3
          i32.add
          local.tee 3
          v128.load align=4
          v128.store align=4
          local.get 5
          local.get 3
          v128.load offset=32 align=4
          v128.store offset=32 align=4
          local.get 5
          local.get 3
          v128.load offset=16 align=4
          v128.store offset=16 align=4
          local.get 4
          local.get 0
          i32.const 1
          i32.or
          i32.const 48
          i32.mul
          local.tee 3
          i32.add
          local.tee 5
          local.get 2
          local.get 3
          i32.add
          local.tee 3
          v128.load offset=32 align=4
          v128.store offset=32 align=4
          local.get 5
          local.get 3
          v128.load offset=16 align=4
          v128.store offset=16 align=4
          local.get 5
          local.get 3
          v128.load align=4
          v128.store align=4
          local.get 4
          local.get 0
          i32.const 2
          i32.or
          i32.const 48
          i32.mul
          local.tee 3
          i32.add
          local.tee 5
          local.get 2
          local.get 3
          i32.add
          local.tee 3
          v128.load offset=32 align=4
          v128.store offset=32 align=4
          local.get 5
          local.get 3
          v128.load offset=16 align=4
          v128.store offset=16 align=4
          local.get 5
          local.get 3
          v128.load align=4
          v128.store align=4
          local.get 4
          local.get 0
          i32.const 3
          i32.or
          i32.const 48
          i32.mul
          local.tee 3
          i32.add
          local.tee 5
          local.get 2
          local.get 3
          i32.add
          local.tee 3
          v128.load offset=32 align=4
          v128.store offset=32 align=4
          local.get 5
          local.get 3
          v128.load offset=16 align=4
          v128.store offset=16 align=4
          local.get 5
          local.get 3
          v128.load align=4
          v128.store align=4
          local.get 0
          i32.const 4
          i32.add
          local.set 0
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.const 3
      i32.and
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 4
        local.get 0
        i32.const 48
        i32.mul
        local.tee 6
        i32.add
        local.tee 1
        local.get 2
        local.get 6
        i32.add
        local.tee 6
        v128.load align=4
        v128.store align=4
        local.get 1
        local.get 6
        v128.load offset=32 align=4
        v128.store offset=32 align=4
        local.get 1
        local.get 6
        v128.load offset=16 align=4
        v128.store offset=16 align=4
        local.get 0
        i32.const 1
        i32.add
        local.set 0
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 5
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 7
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6359
  ;; Public source: EllipticalRRectOp::~EllipticalRRectOp() | match: likely
  ;; Initial table slot: 7456, 7503
  (func $fn_6359 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load8_u offset=144
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=136
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 76
    i32.add
    call $fn_487
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $free)
  ;; Function 6360
  ;; Public source: EllipticalRRectOp::~EllipticalRRectOp() | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7455, 7502
  (func $fn_6360 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load8_u offset=144
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=136
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 76
    i32.add
    call $fn_487
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 6361
  ;; Public source: EllipticalRRectOp::RRect& skia_private::TArray<EllipticalRRectOp::RRect, true>::emplace_back<EllipticalRRectOp::RRect>(EllipticalRRectOp::RRect&&) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  (func $fn_6361 (type 2) (param i32 i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 2
      local.get 0
      i32.load offset=8
      i32.const 1
      i32.shr_u
      i32.lt_s
      if  ;; label = @2
        local.get 0
        i32.load
        local.get 2
        i32.const 48
        i32.mul
        i32.add
        local.tee 2
        local.get 1
        v128.load align=4
        v128.store align=4
        local.get 2
        local.get 1
        v128.load offset=32 align=4
        v128.store offset=32 align=4
        local.get 2
        local.get 1
        v128.load offset=16 align=4
        v128.store offset=16 align=4
        br 1 (;@1;)
      end
      local.get 2
      i32.const 89478485
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=4
        local.set 2
      end
      local.get 3
      i64.const 89478485
      i64.store offset=24
      local.get 3
      i32.const 48
      i32.store offset=16
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      i32.const 16
      i32.add
      local.get 2
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 3
      i32.load offset=8
      local.get 0
      i32.load offset=4
      i32.const 48
      i32.mul
      i32.add
      local.tee 2
      local.get 1
      v128.load align=4
      v128.store align=4
      local.get 2
      local.get 1
      v128.load offset=32 align=4
      v128.store offset=32 align=4
      local.get 2
      local.get 1
      v128.load offset=16 align=4
      v128.store offset=16 align=4
      local.get 3
      i64.load offset=8
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.const 48
        i32.mul
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.wrap_i64
        local.get 0
        i32.load
        local.get 1
        memory.copy
      end
      local.get 0
      i32.load8_u offset=8
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 4
      i64.store32
      local.get 0
      local.get 4
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 48
      i32.div_u
      i32.const 1
      i32.shl
      i32.const 1
      i32.or
      i32.store offset=8
    end
    local.get 0
    local.get 0
    i32.load offset=4
    i32.const 1
    i32.add
    i32.store offset=4
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6362
  ;; Public source: CircleGeometryProcessor::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7453, 7489
  (func $fn_6362 (type 6) (param i32 i32 i32 i32)
    local.get 1
    local.get 2
    local.get 0
    i32.const 68
    i32.add
    local.get 3
    i32.const 44
    i32.add
    local.get 0
    i32.const 24
    i32.add
    call $fn_767)
  ;; Function 6363
  ;; Initial table slot: 7433, 7808
  (func $fn_6363 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 205
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 6364
  ;; Public source: CircularRRectOp::~CircularRRectOp() | match: likely
  ;; Initial table slot: 7438, 7474
  (func $fn_6364 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load8_u offset=148
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=140
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 76
    i32.add
    call $fn_487
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $free)
  ;; Function 6365
  ;; Public source: CircularRRectOp::~CircularRRectOp() | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7437, 7473
  (func $fn_6365 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load8_u offset=148
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=140
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 76
    i32.add
    call $fn_487
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 6366
  ;; Public source: DIEllipseOp::DIEllipseOp(GrProcessorSet*, SkRGBA4f<(SkAlphaType)2> const&, DIEllipseOp::DeviceSpaceParams const&, SkMatrix const&) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: close
  (func $fn_6366 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 f32 f32 f32 f32 i64 v128)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      i32.const 1868880
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1868880
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1868876
      call $fn_445
      i32.store
      i32.const 1868880
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i32.const 1868876
    i32.load
    i32.store16 offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.const 1839652
    i32.store
    local.get 0
    i32.const 1840580
    i32.store
    local.get 0
    i32.const 0
    i32.store8 offset=40
    local.get 0
    local.get 1
    i32.store offset=36
    local.get 0
    local.get 0
    i32.load8_u offset=41
    i32.const 240
    i32.and
    i32.const 1
    i32.or
    i32.store8 offset=41
    local.get 0
    local.get 0
    i32.const 48
    i32.add
    i32.store offset=148
    local.get 0
    i32.const 0
    i32.store8 offset=45
    local.get 0
    i64.const 0
    i64.store offset=160 align=4
    local.get 0
    i64.const 8589934592
    i64.store offset=152 align=4
    local.get 4
    f32.load offset=16
    local.set 6
    local.get 4
    f32.load
    local.set 7
    local.get 4
    f32.load offset=12
    local.set 8
    local.get 4
    f32.load offset=4
    local.set 9
    local.get 5
    local.get 4
    i64.load offset=32 align=4
    i64.store offset=40
    local.get 5
    local.get 4
    v128.load offset=16 align=4
    v128.store offset=24 align=8
    local.get 5
    local.get 4
    v128.load align=4
    v128.store offset=8 align=8
    local.get 5
    local.get 2
    v128.load align=4
    v128.store offset=48 align=8
    local.get 5
    local.get 3
    v128.load offset=8 align=4
    local.tee 11
    v128.store offset=64 align=8
    local.get 5
    f32.const 0x1p+0 (;=1;)
    local.get 9
    local.get 9
    f32.mul
    local.get 6
    local.get 6
    f32.mul
    f32.add
    f32.sqrt
    f32.div
    f32.store offset=84
    local.get 5
    f32.const 0x1p+0 (;=1;)
    local.get 7
    local.get 7
    f32.mul
    local.get 8
    local.get 8
    f32.mul
    f32.add
    f32.sqrt
    f32.div
    f32.store offset=80
    local.get 5
    local.get 3
    i32.load offset=24
    i32.store offset=88
    local.get 3
    f32.load
    local.set 6
    local.get 5
    local.get 11
    f32x4.extract_lane 1
    local.tee 7
    local.get 3
    f32.load offset=4
    local.tee 8
    f32.add
    f32.store offset=104
    local.get 5
    local.get 6
    local.get 11
    f32x4.extract_lane 0
    local.tee 9
    f32.add
    f32.store offset=100
    local.get 5
    local.get 8
    local.get 7
    f32.sub
    f32.store offset=96
    local.get 5
    local.get 6
    local.get 9
    f32.sub
    f32.store offset=92
    local.get 5
    i32.const 8
    i32.add
    local.set 3
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=152
      local.tee 2
      local.get 0
      i32.load offset=156
      i32.const 1
      i32.shr_u
      i32.lt_s
      if  ;; label = @2
        local.get 0
        i32.load offset=148
        local.get 2
        i32.const 100
        i32.mul
        i32.add
        local.get 3
        i32.const 100
        memory.copy
        br 1 (;@1;)
      end
      local.get 2
      i32.const 42949672
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=152
        local.set 2
      end
      local.get 1
      i64.const 42949672
      i64.store offset=24
      local.get 1
      i32.const 100
      i32.store offset=16
      local.get 1
      i32.const 8
      i32.add
      local.get 1
      i32.const 16
      i32.add
      local.get 2
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 1
      i32.load offset=8
      local.get 0
      i32.load offset=152
      i32.const 100
      i32.mul
      i32.add
      local.get 3
      i32.const 100
      memory.copy
      local.get 1
      i64.load offset=8
      local.set 10
      block  ;; label = @2
        local.get 0
        i32.load offset=152
        i32.const 100
        i32.mul
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 10
        i32.wrap_i64
        local.get 0
        i32.load offset=148
        local.get 2
        memory.copy
      end
      local.get 0
      i32.load8_u offset=156
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load offset=148
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 10
      i64.store32 offset=148
      local.get 0
      local.get 10
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 100
      i32.div_u
      i32.const 1
      i32.shl
      i32.const 1
      i32.or
      i32.store offset=156
    end
    local.get 0
    local.get 0
    i32.load offset=152
    i32.const 1
    i32.add
    i32.store offset=152
    local.get 1
    i32.const 32
    i32.add
    global.set 0
    local.get 0
    i32.load offset=152
    i32.const 0
    i32.le_s
    if  ;; label = @1
      unreachable
    end
    local.get 4
    local.get 0
    i32.const 20
    i32.add
    local.get 0
    i32.load offset=148
    i32.const 84
    i32.add
    call $fn_259
    drop
    local.get 0
    i32.const 1
    i32.store16 offset=14
    local.get 5
    i32.const 112
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6367
  ;; Public source: EllipseOp::EllipseOp(GrProcessorSet*, SkRGBA4f<(SkAlphaType)2> const&, SkMatrix const&, EllipseOp::DeviceSpaceParams const&, SkStrokeRec const&) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: likely
  (func $fn_6367 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 v128 f32 f32 f32 f32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      i32.const 1868872
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1868872
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1868868
      call $fn_445
      i32.store
      i32.const 1868872
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i32.const 1868868
    i32.load
    i32.store16 offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.const 1839652
    i32.store
    local.get 0
    i64.const 69784829952
    i64.store offset=68 align=4
    local.get 0
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=52 align=4
    local.get 0
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=36 align=4
    local.get 0
    i32.const 1840504
    i32.store
    local.get 0
    i32.const 0
    i32.store8 offset=80
    local.get 0
    local.get 1
    i32.store offset=76
    local.get 0
    local.get 0
    i32.load8_u offset=81
    i32.const 240
    i32.and
    i32.const 1
    i32.or
    i32.store8 offset=81
    local.get 0
    local.get 0
    i32.const 88
    i32.add
    i32.store offset=136
    local.get 0
    i32.const 0
    i32.store8 offset=86
    local.get 0
    i64.const 0
    i64.store offset=148 align=4
    local.get 0
    i64.const 8589934592
    i64.store offset=140 align=4
    local.get 5
    call $fn_263
    local.set 1
    local.get 6
    local.get 2
    v128.load align=4
    v128.store align=8
    local.get 6
    local.get 4
    v128.load offset=8 align=4
    local.tee 8
    v128.store offset=16 align=8
    local.get 4
    f32.load
    local.set 9
    local.get 6
    local.get 8
    f32x4.extract_lane 1
    local.tee 10
    local.get 4
    f32.load offset=4
    local.tee 11
    f32.add
    f32.store offset=44
    local.get 6
    local.get 9
    local.get 8
    f32x4.extract_lane 0
    local.tee 12
    f32.add
    f32.store offset=40
    local.get 6
    local.get 11
    local.get 10
    f32.sub
    f32.store offset=36
    local.get 6
    local.get 9
    local.get 12
    f32.sub
    f32.store offset=32
    local.get 0
    i32.const 136
    i32.add
    local.get 6
    call $fn_6361
    local.get 0
    i32.load offset=140
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=136
      local.get 2
      i32.const 48
      i32.mul
      i32.add
      i32.const 16
      i32.sub
      v128.load align=4
      local.set 8
      local.get 0
      i32.const 1
      i32.store16 offset=14
      local.get 0
      local.get 8
      v128.store offset=20 align=4
      block  ;; label = @2
        local.get 1
        i32.const -3
        i32.and
        br_if 0 (;@2;)
        local.get 4
        f32.load offset=16
        f32.const 0x0p+0 (;=0;)
        f32.gt
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        f32.load offset=20
        f32.const 0x0p+0 (;=0;)
        f32.gt
        local.set 7
      end
      local.get 0
      local.get 7
      i32.store8 offset=84
      local.get 0
      local.get 3
      i64.load offset=32 align=4
      i64.store offset=68 align=4
      local.get 0
      local.get 3
      v128.load offset=16 align=4
      v128.store offset=52 align=4
      local.get 0
      local.get 3
      v128.load align=4
      v128.store offset=36 align=4
      local.get 6
      i32.const 48
      i32.add
      global.set 0
      local.get 0
      return
    end
    unreachable)
  ;; Function 6368
  ;; Public source: CircleOp::CircleOp(GrProcessorSet*, SkRGBA4f<(SkAlphaType)2> const&, SkMatrix const&, SkPoint, float, GrStyle const&, CircleOp::ArcParams const*) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: close
  (func $fn_6368 (type 132) (param i32 i32 i32 i32 i32 f32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i64 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 v128 v128 v128)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      i32.const 1868864
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1868864
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1868860
      call $fn_445
      i32.store
      i32.const 1868864
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i32.const 1868860
    i32.load
    i32.store16 offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.const 1839652
    i32.store
    local.get 0
    i64.const 69784829952
    i64.store offset=68 align=4
    local.get 0
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=52 align=4
    local.get 0
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=36 align=4
    local.get 0
    i32.const 1840428
    i32.store
    local.get 0
    i32.const 0
    i32.store8 offset=80
    local.get 0
    local.get 1
    i32.store offset=76
    local.get 0
    local.get 0
    i32.load8_u offset=81
    i32.const 240
    i32.and
    i32.const 1
    i32.or
    i32.store8 offset=81
    local.get 0
    local.get 0
    i32.const 84
    i32.add
    i32.store offset=180
    local.get 0
    i64.const 0
    i64.store offset=208 align=4
    local.get 0
    i64.const 8589934592
    i64.store offset=184 align=4
    local.get 6
    call $fn_263
    local.set 9
    local.get 0
    i32.const 0
    i32.store8 offset=204
    local.get 4
    i64.load align=4
    local.set 12
    local.get 3
    i32.load offset=36
    local.tee 1
    i32.const 192
    i32.and
    i32.const 128
    i32.eq
    if  ;; label = @1
      local.get 3
      i32.const 15
      i32.const 15
      i32.const 15
      i32.const 192
      local.get 3
      f32.load offset=32
      f32.const 0x1p+0 (;=1;)
      f32.ne
      select
      local.get 3
      f32.load offset=28
      f32.const 0x0p+0 (;=0;)
      f32.ne
      select
      local.get 3
      f32.load offset=24
      f32.const 0x0p+0 (;=0;)
      f32.ne
      select
      local.tee 1
      i32.store offset=36
    end
    block  ;; label = @1
      local.get 1
      i32.const 8
      i32.and
      if  ;; label = @2
        local.get 8
        local.get 12
        i64.store offset=40
        local.get 8
        local.get 12
        i64.store offset=48
        local.get 8
        i32.const 168
        i32.add
        local.get 3
        local.get 8
        i32.const 40
        i32.add
        call $fn_377
        br 1 (;@1;)
      end
      local.get 8
      local.get 3
      f32.load offset=8
      local.get 3
      f32.load
      local.get 12
      i32.wrap_i64
      f32.reinterpret_i32
      local.tee 13
      f32.mul
      local.get 3
      f32.load offset=4
      local.get 12
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      f32.reinterpret_i32
      local.tee 14
      f32.mul
      f32.add
      f32.add
      f32.store offset=168
      local.get 8
      local.get 3
      f32.load offset=20
      local.get 3
      f32.load offset=12
      local.get 13
      f32.mul
      local.get 3
      f32.load offset=16
      local.get 14
      f32.mul
      f32.add
      f32.add
      f32.store offset=172
    end
    local.get 4
    local.get 8
    i64.load offset=168
    local.tee 12
    i64.store align=4
    local.get 9
    i32.const -3
    i32.and
    local.set 10
    local.get 12
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    f32.reinterpret_i32
    local.set 19
    local.get 12
    i32.wrap_i64
    f32.reinterpret_i32
    local.set 20
    local.get 3
    local.get 5
    call $fn_692
    local.set 16
    f32.const -0x1p+0 (;=-1;)
    local.set 17
    local.get 3
    local.get 6
    f32.load offset=4
    call $fn_692
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        local.get 9
        i32.const 3
        i32.gt_u
        br_if 0 (;@2;)
        local.get 9
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        local.get 16
        f32.const 0x1p-1 (;=0.5;)
        local.get 5
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        local.get 5
        f32.abs
        f32.const 0x1p-12 (;=0.000244141;)
        f32.le
        select
        local.tee 25
        f32.add
        local.set 5
        local.get 10
        br_if 1 (;@1;)
        local.get 16
        local.get 25
        f32.sub
        f32.const -0x1p-1 (;=-0.5;)
        f32.add
        local.set 17
        br 1 (;@1;)
      end
      local.get 16
      local.set 5
    end
    local.get 0
    i32.const 180
    i32.add
    local.set 4
    local.get 0
    local.get 3
    v128.load align=4
    v128.store offset=36 align=4
    local.get 0
    local.get 3
    i64.load offset=32 align=4
    i64.store offset=68 align=4
    local.get 0
    local.get 3
    v128.load offset=16 align=4
    v128.store offset=52 align=4
    local.get 5
    f32.const 0x1p-1 (;=0.5;)
    f32.add
    local.tee 15
    local.get 19
    f32.add
    local.set 21
    local.get 15
    local.get 20
    f32.add
    local.set 22
    local.get 19
    local.get 15
    f32.sub
    local.set 23
    local.get 20
    local.get 15
    f32.sub
    local.set 24
    local.get 10
    i32.eqz
    local.get 17
    f32.const 0x0p+0 (;=0;)
    f32.gt
    i32.and
    local.set 1
    block  ;; label = @1
      local.get 7
      if  ;; label = @2
        local.get 8
        local.get 7
        f32.load
        local.tee 5
        call $cos_f32_551
        f32.store offset=152
        local.get 8
        local.get 5
        call $sin_f32_738
        f32.store offset=156
        local.get 8
        local.get 5
        local.get 7
        f32.load offset=4
        f32.add
        local.tee 5
        call $cos_f32_551
        f32.store offset=144
        local.get 8
        local.get 5
        call $sin_f32_738
        f32.store offset=148
        local.get 8
        local.get 8
        i64.load offset=152
        i64.store offset=160
        local.get 8
        i32.const 1
        i32.store offset=172
        local.get 8
        local.get 8
        i32.const 160
        i32.add
        local.tee 11
        i64.extend_i32_u
        i64.const 4294967296
        i64.or
        local.tee 12
        i64.store offset=32
        local.get 8
        local.get 12
        i64.store offset=48
        local.get 8
        local.get 11
        i32.store offset=168
        local.get 8
        local.get 8
        i64.load offset=168 align=4
        i64.store offset=24
        local.get 3
        local.get 8
        i32.const 32
        i32.add
        local.get 8
        i32.const 24
        i32.add
        call $via_picture_recorder_finish_587
        local.get 8
        local.get 8
        i64.load offset=160
        i64.store offset=152
        local.get 8
        local.get 8
        i64.load offset=144
        i64.store offset=160
        local.get 8
        i32.const 1
        i32.store offset=172
        local.get 8
        local.get 12
        i64.store offset=16
        local.get 8
        local.get 12
        i64.store offset=48
        local.get 8
        local.get 11
        i32.store offset=168
        local.get 8
        local.get 8
        i64.load offset=168 align=4
        i64.store offset=8
        local.get 3
        local.get 8
        i32.const 16
        i32.add
        local.get 8
        i32.const 8
        i32.add
        call $via_picture_recorder_finish_587
        local.get 8
        local.get 8
        i64.load offset=160
        i64.store offset=144
        local.get 8
        i32.const 152
        i32.add
        call $fn_412
        drop
        local.get 8
        i32.const 144
        i32.add
        call $fn_412
        drop
        local.get 3
        f32.load
        local.get 3
        f32.load offset=16
        f32.mul
        local.get 3
        f32.load offset=4
        local.get 3
        f32.load offset=12
        f32.mul
        f32.lt
        if  ;; label = @3
          local.get 8
          i64.load offset=152
          local.set 12
          local.get 8
          local.get 8
          i64.load offset=144
          i64.store offset=152
          local.get 8
          local.get 12
          i64.store offset=144
        end
        block (result v128)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 9
              i32.const 3
              i32.gt_u
              br_if 0 (;@5;)
              local.get 9
              i32.const 1
              i32.eq
              br_if 0 (;@5;)
              local.get 6
              f32.load offset=4
              f32.const 0x0p+0 (;=0;)
              f32.gt
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 6
              i32.load16_u offset=12
              local.tee 3
              i32.const 1
              i32.eq
              i32.store8 offset=204
              local.get 3
              i32.const 1
              i32.ne
              br_if 1 (;@4;)
              local.get 17
              local.get 15
              f32.add
              local.get 15
              local.get 15
              f32.add
              f32.div
              f32x4.splat
              local.tee 29
              local.get 8
              v128.load64_zero offset=152
              local.tee 30
              local.get 8
              v128.load64_zero offset=144
              local.tee 31
              i8x16.shuffle 4 5 6 7 0 1 2 3 20 21 22 23 0 1 2 3
              f32x4.mul
              i32.const 32
              i64x2.shl
              local.get 29
              local.get 30
              local.get 31
              i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
              f32x4.mul
              i64x2.extend_low_i32x4_u
              v128.or
              br 2 (;@3;)
            end
            local.get 0
            i32.const 0
            i32.store8 offset=204
          end
          v128.const i32x4 0x501502f9 0x501502f9 0x501502f9 0x501502f9
        end
        local.set 29
        local.get 7
        f32.load offset=4
        local.set 5
        block  ;; label = @3
          local.get 10
          if  ;; label = @4
            local.get 7
            i32.load8_u offset=8
            i32.const 1
            i32.and
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 5
          f32.abs
          local.tee 28
          f32.const -0x1.921fb6p+1 (;=-3.14159;)
          f32.add
          f32.abs
          f32.const 0x1p-12 (;=0.000244141;)
          f32.le
          br_if 0 (;@3;)
          local.get 8
          f32.load offset=144
          f32.neg
          local.set 13
          local.get 8
          f32.load offset=152
          f32.neg
          local.set 26
          local.get 8
          f32.load offset=148
          local.set 14
          local.get 8
          f32.load offset=156
          local.set 27
          block  ;; label = @4
            local.get 5
            f32.const 0x0p+0 (;=0;)
            f32.lt
            i32.eqz
            if  ;; label = @5
              local.get 13
              local.set 5
              local.get 14
              local.set 18
              local.get 27
              local.set 14
              local.get 26
              local.set 13
              br 1 (;@4;)
            end
            local.get 26
            local.set 5
            local.get 27
            local.set 18
          end
          local.get 0
          i32.const 1
          i32.store8 offset=201
          local.get 13
          f32.neg
          local.set 13
          local.get 14
          f32.neg
          local.set 14
          local.get 28
          f32.const 0x1.921fb6p+1 (;=3.14159;)
          f32.gt
          if  ;; label = @4
            local.get 2
            v128.load align=4
            local.set 30
            local.get 8
            local.get 1
            i32.store8 offset=140
            local.get 8
            local.get 21
            f32.store offset=136
            local.get 8
            local.get 22
            f32.store offset=132
            local.get 8
            local.get 23
            f32.store offset=128
            local.get 8
            local.get 24
            f32.store offset=124
            local.get 8
            local.get 29
            v128.store offset=108 align=4
            local.get 8
            i32.const 1056964608
            i32.store offset=104
            local.get 8
            local.get 5
            f32.store offset=100
            local.get 8
            local.get 18
            f32.store offset=96
            local.get 8
            v128.const i32x4 0x3f000000 0x00000000 0x00000000 0x3f800000
            v128.store offset=80 align=8
            local.get 8
            local.get 13
            f32.store offset=76
            local.get 8
            local.get 14
            f32.store offset=72
            local.get 8
            local.get 15
            f32.store offset=68
            local.get 8
            local.get 17
            f32.store offset=64
            local.get 8
            local.get 30
            v128.store offset=48 align=8
            local.get 4
            local.get 8
            i32.const 48
            i32.add
            call $fn_2778
            local.get 0
            i32.const 256
            i32.store16 offset=202
            br 3 (;@1;)
          end
          local.get 2
          v128.load align=4
          local.set 30
          local.get 8
          local.get 1
          i32.store8 offset=140
          local.get 8
          local.get 21
          f32.store offset=136
          local.get 8
          local.get 22
          f32.store offset=132
          local.get 8
          local.get 23
          f32.store offset=128
          local.get 8
          local.get 24
          f32.store offset=124
          local.get 8
          local.get 29
          v128.store offset=108 align=4
          local.get 8
          v128.const i32x4 0x3f000000 0x00000000 0x00000000 0x00000000
          v128.store offset=92 align=4
          local.get 8
          local.get 5
          f32.store offset=88
          local.get 8
          local.get 18
          f32.store offset=84
          local.get 8
          i32.const 1056964608
          i32.store offset=80
          local.get 8
          local.get 13
          f32.store offset=76
          local.get 8
          local.get 14
          f32.store offset=72
          local.get 8
          local.get 15
          f32.store offset=68
          local.get 8
          local.get 17
          f32.store offset=64
          local.get 8
          local.get 30
          v128.store offset=48 align=8
          local.get 4
          local.get 8
          i32.const 48
          i32.add
          call $fn_2778
          local.get 0
          i32.const 1
          i32.store16 offset=202
          br 2 (;@1;)
        end
        local.get 8
        f32.load offset=152
        local.set 5
        local.get 8
        local.get 16
        local.get 8
        f32.load offset=156
        f32.mul
        f32.store offset=156
        local.get 8
        local.get 16
        local.get 5
        f32.mul
        f32.store offset=152
        local.get 8
        f32.load offset=144
        local.set 5
        local.get 8
        local.get 16
        local.get 8
        f32.load offset=148
        f32.mul
        f32.store offset=148
        local.get 8
        local.get 16
        local.get 5
        f32.mul
        f32.store offset=144
        local.get 8
        local.get 8
        f32.load offset=156
        local.get 8
        f32.load offset=148
        f32.sub
        f32.store offset=168
        local.get 8
        local.get 8
        f32.load offset=144
        local.get 8
        f32.load offset=152
        f32.sub
        f32.store offset=172
        local.get 8
        i32.const 168
        i32.add
        call $fn_412
        drop
        local.get 8
        f32.load offset=172
        local.set 5
        local.get 8
        f32.load offset=168
        local.set 13
        local.get 7
        f32.load offset=4
        f32.const 0x0p+0 (;=0;)
        f32.gt
        if  ;; label = @3
          local.get 8
          local.get 5
          f32.neg
          local.tee 5
          f32.store offset=172
          local.get 8
          local.get 13
          f32.neg
          local.tee 13
          f32.store offset=168
        end
        local.get 8
        f32.load offset=152
        local.set 14
        local.get 8
        f32.load offset=156
        local.set 18
        local.get 2
        v128.load align=4
        local.set 30
        local.get 8
        local.get 1
        i32.store8 offset=140
        local.get 8
        local.get 21
        f32.store offset=136
        local.get 8
        local.get 22
        f32.store offset=132
        local.get 8
        local.get 23
        f32.store offset=128
        local.get 8
        local.get 24
        f32.store offset=124
        local.get 8
        local.get 29
        v128.store offset=108 align=4
        local.get 8
        i64.const 0
        i64.store offset=100 align=4
        local.get 8
        v128.const i32x4 0x00000000 0x00000000 0x3f800000 0x00000000
        v128.store offset=84 align=4
        local.get 8
        local.get 15
        f32.store offset=68
        local.get 8
        local.get 17
        f32.store offset=64
        local.get 8
        local.get 30
        v128.store offset=48 align=8
        local.get 8
        local.get 5
        f32.store offset=76
        local.get 8
        local.get 13
        f32.store offset=72
        local.get 8
        f32.const 0x1p-1 (;=0.5;)
        local.get 13
        local.get 14
        f32.mul
        local.get 5
        local.get 18
        f32.mul
        f32.add
        f32.sub
        f32.store offset=80
        local.get 4
        local.get 8
        i32.const 48
        i32.add
        call $fn_2778
        local.get 0
        i32.const 0
        i32.store8 offset=203
        local.get 0
        i32.const 1
        i32.store16 offset=201 align=1
        br 1 (;@1;)
      end
      local.get 2
      v128.load align=4
      local.set 29
      local.get 8
      local.get 1
      i32.store8 offset=140
      local.get 8
      local.get 21
      f32.store offset=136
      local.get 8
      local.get 22
      f32.store offset=132
      local.get 8
      local.get 23
      f32.store offset=128
      local.get 8
      local.get 24
      f32.store offset=124
      local.get 8
      v128.const i32x4 0x501502f9 0x501502f9 0x501502f9 0x501502f9
      v128.store offset=108 align=4
      local.get 8
      i32.const 0
      i32.store offset=104
      local.get 8
      v128.const i32x4 0x00000000 0x3f800000 0x00000000 0x00000000
      v128.store offset=88 align=8
      local.get 8
      v128.const i32x4 0x00000000 0x00000000 0x3f800000 0x00000000
      v128.store offset=72 align=8
      local.get 8
      local.get 15
      f32.store offset=68
      local.get 8
      local.get 17
      f32.store offset=64
      local.get 8
      local.get 29
      v128.store offset=48 align=8
      local.get 4
      local.get 8
      i32.const 48
      i32.add
      call $fn_2778
      local.get 0
      i32.const 0
      i32.store8 offset=203
      local.get 0
      i32.const 0
      i32.store16 offset=201 align=1
    end
    local.get 0
    i32.const 1
    i32.store16 offset=14
    local.get 0
    local.get 1
    i32.eqz
    i32.store8 offset=200
    local.get 0
    i32.const 48
    i32.const 24
    local.get 1
    select
    i32.store offset=196
    local.get 0
    i32.const 16
    i32.const 9
    local.get 1
    select
    i32.store offset=192
    local.get 0
    local.get 16
    local.get 25
    f32.add
    local.tee 5
    local.get 19
    f32.add
    f32.store offset=32
    local.get 0
    local.get 5
    local.get 20
    f32.add
    f32.store offset=28
    local.get 0
    local.get 19
    local.get 5
    f32.sub
    f32.store offset=24
    local.get 0
    local.get 20
    local.get 5
    f32.sub
    f32.store offset=20
    local.get 8
    i32.const 176
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6369
  ;; Public source: CircleOp::Make(GrRecordingContext*, GrPaint&&, SkMatrix const&, SkPoint, float, GrStyle const&, CircleOp::ArcParams const*) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  (func $fn_6369 (type 111) (param i32 i32 i32 f32 i32 i32) (result i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 4
      i32.load offset=16
      br_if 0 (;@1;)
      local.get 4
      call $fn_263
      local.set 8
      block  ;; label = @2
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 8
            br_table 1 (;@3;) 2 (;@2;) 0 (;@4;) 3 (;@1;) 2 (;@2;)
          end
          local.get 5
          i32.load8_u offset=8
          br_if 2 (;@1;)
          local.get 4
          i32.load16_u offset=12
          i32.const 2
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 5
        i32.load8_u offset=8
        br_if 1 (;@1;)
        local.get 4
        i32.load16_u offset=12
        br_if 1 (;@1;)
      end
      local.get 6
      local.get 0
      v128.load offset=16 align=4
      v128.store offset=24 align=8
      local.get 0
      i32.load8_u offset=12
      i32.const 1
      i32.eq
      if  ;; label = @2
        i32.const 216
        call $allocate_or_abort_207
        local.get 6
        local.get 2
        i64.load align=4
        local.tee 9
        i64.store offset=8
        local.get 6
        local.get 9
        i64.store offset=40
        i32.const 0
        local.get 6
        i32.const 24
        i32.add
        local.get 1
        local.get 6
        i32.const 8
        i32.add
        local.get 3
        local.get 4
        local.get 5
        call $fn_6368
        local.set 7
        br 1 (;@1;)
      end
      i32.const 232
      call $allocate_or_abort_207
      local.tee 7
      i32.const 216
      i32.add
      local.get 0
      call $fn_488
      local.set 0
      local.get 6
      local.get 2
      i64.load align=4
      local.tee 9
      i64.store offset=16
      local.get 6
      local.get 9
      i64.store offset=40
      local.get 7
      local.get 0
      local.get 6
      i32.const 24
      i32.add
      local.get 1
      local.get 6
      i32.const 16
      i32.add
      local.get 3
      local.get 4
      local.get 5
      call $fn_6368
      local.set 7
    end
    local.get 6
    i32.const 48
    i32.add
    global.set 0
    local.get 7)
  ;; Function 6370
  ;; Public source: GrOvalOpFactory::MakeOvalOp(GrRecordingContext*, GrPaint&&, SkMatrix const&, SkRect const&, GrStyle const&, GrShaderCaps const*) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  (func $fn_6370 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local f32 i32 i32)
    block  ;; label = @1
      local.get 4
      i32.load offset=16
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=36
      local.tee 8
      i32.const 128
      i32.and
      if  ;; label = @2
        local.get 2
        local.get 2
        call $fn_252
        local.tee 8
        i32.store offset=36
      end
      local.get 8
      i32.const 16
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        call $fn_6372
        return
      end
      local.get 5
      i32.load8_u offset=11
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      f32.load
      local.tee 6
      local.get 6
      f32.mul
      local.get 2
      f32.load offset=12
      local.tee 6
      local.get 6
      f32.mul
      f32.add
      f32.const 0x1p-12 (;=0.000244141;)
      f32.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      f32.load offset=16
      local.tee 6
      local.get 6
      f32.mul
      local.get 2
      f32.load offset=4
      local.tee 6
      local.get 6
      f32.mul
      f32.add
      f32.const 0x1p-12 (;=0.000244141;)
      f32.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      call $fn_6371
      local.set 7
    end
    local.get 7)
  ;; Function 6371
  ;; Public source: DIEllipseOp::Make(GrRecordingContext*, GrPaint&&, SkMatrix const&, SkRect const&, SkStrokeRec const&) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  (func $fn_6371 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    local.get 3
    f32.load offset=8
    local.set 7
    local.get 3
    f32.load
    local.set 10
    local.get 5
    local.get 3
    f32.load offset=12
    local.tee 11
    local.get 3
    f32.load offset=4
    local.tee 12
    f32.sub
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    local.tee 8
    f32.store offset=16
    local.get 5
    local.get 7
    local.get 10
    f32.sub
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    local.tee 9
    f32.store offset=12
    local.get 5
    local.get 12
    f64.promote_f32
    local.get 11
    f64.promote_f32
    f64.add
    f64.const 0x1p-1 (;=0.5;)
    f64.mul
    f32.demote_f64
    f32.store offset=8
    local.get 5
    local.get 10
    f64.promote_f32
    local.get 7
    f64.promote_f32
    f64.add
    f64.const 0x1p-1 (;=0.5;)
    f64.mul
    f32.demote_f64
    f32.store offset=4
    local.get 4
    call $fn_263
    local.set 3
    local.get 5
    i64.const 0
    i64.store offset=20 align=4
    local.get 5
    i32.const 2
    i32.const 1
    local.get 3
    select
    i32.const 0
    local.get 3
    i32.const 2
    i32.ne
    select
    i32.store offset=28
    block  ;; label = @1
      local.get 3
      i32.const 2
      i32.ge_u
      if  ;; label = @2
        f32.const 0x1p-1 (;=0.5;)
        local.get 4
        f32.load offset=4
        local.tee 7
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        local.get 7
        f32.abs
        f32.const 0x1p-12 (;=0.000244141;)
        f32.le
        select
        local.tee 7
        f32.const 0x1p-1 (;=0.5;)
        f32.gt
        if  ;; label = @3
          i32.const 0
          local.set 4
          local.get 9
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          local.get 8
          f32.gt
          br_if 2 (;@1;)
          local.get 8
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          local.get 9
          f32.gt
          br_if 2 (;@1;)
        end
        i32.const 0
        local.set 4
        local.get 7
        local.get 8
        local.get 8
        f32.mul
        f32.mul
        local.get 7
        local.get 7
        f32.mul
        local.tee 10
        local.get 9
        f32.mul
        f32.lt
        br_if 1 (;@1;)
        local.get 7
        local.get 9
        local.get 9
        f32.mul
        f32.mul
        local.get 10
        local.get 8
        f32.mul
        f32.lt
        br_if 1 (;@1;)
        local.get 3
        i32.const 2
        i32.eq
        if  ;; label = @3
          local.get 5
          local.get 9
          local.get 7
          f32.sub
          local.tee 10
          f32.store offset=20
          local.get 5
          local.get 8
          local.get 7
          f32.sub
          local.tee 11
          f32.store offset=24
          local.get 11
          f32.const 0x0p+0 (;=0;)
          f32.le
          i32.eqz
          local.get 10
          f32.const 0x0p+0 (;=0;)
          f32.le
          i32.const -1
          i32.xor
          i32.and
          local.set 6
        end
        local.get 5
        local.get 7
        local.get 8
        f32.add
        local.tee 8
        f32.store offset=16
        local.get 5
        local.get 7
        local.get 9
        f32.add
        local.tee 9
        f32.store offset=12
      end
      local.get 0
      i32.load offset=8
      i32.load offset=120
      i32.load offset=12
      i32.load8_u
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 4
        local.get 9
        f32.const 0x1p+14 (;=16384;)
        f32.ge
        br_if 1 (;@1;)
        local.get 8
        f32.const 0x1p+14 (;=16384;)
        f32.ge
        br_if 1 (;@1;)
      end
      local.get 6
      local.get 3
      i32.const 2
      i32.ne
      i32.or
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const 2
        i32.store offset=28
      end
      local.get 5
      local.get 1
      v128.load offset=16 align=4
      v128.store offset=32 align=8
      local.get 1
      i32.load8_u offset=12
      i32.const 1
      i32.eq
      if  ;; label = @2
        i32.const 168
        call $allocate_or_abort_207
        i32.const 0
        local.get 5
        i32.const 32
        i32.add
        local.get 5
        i32.const 4
        i32.add
        local.get 2
        call $fn_6366
        local.set 4
        br 1 (;@1;)
      end
      i32.const 184
      call $allocate_or_abort_207
      local.tee 0
      local.get 0
      i32.const 168
      i32.add
      local.get 1
      call $fn_488
      local.get 5
      i32.const 32
      i32.add
      local.get 5
      i32.const 4
      i32.add
      local.get 2
      call $fn_6366
      local.set 4
    end
    local.get 5
    i32.const 48
    i32.add
    global.set 0
    local.get 4)
  ;; Function 6372
  ;; Public source: EllipseOp::Make(GrRecordingContext*, GrPaint&&, SkMatrix const&, SkRect const&, SkStrokeRec const&) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  (func $fn_6372 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f64 f64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    local.get 3
    f32.load offset=4
    f64.promote_f32
    local.get 3
    f32.load offset=12
    f64.promote_f32
    f64.add
    f64.const 0x1p-1 (;=0.5;)
    f64.mul
    local.get 3
    f32.load
    f64.promote_f32
    local.get 3
    f32.load offset=8
    f64.promote_f32
    f64.add
    f64.const 0x1p-1 (;=0.5;)
    f64.mul
    local.set 16
    local.get 2
    i32.load offset=36
    local.tee 6
    i32.const 192
    i32.and
    i32.const 128
    i32.eq
    if  ;; label = @1
      local.get 2
      i32.const 15
      i32.const 15
      i32.const 15
      i32.const 192
      local.get 2
      f32.load offset=32
      f32.const 0x1p+0 (;=1;)
      f32.ne
      select
      local.get 2
      f32.load offset=28
      f32.const 0x0p+0 (;=0;)
      f32.ne
      select
      local.get 2
      f32.load offset=24
      f32.const 0x0p+0 (;=0;)
      f32.ne
      select
      local.tee 6
      i32.store offset=36
    end
    f32.demote_f64
    local.set 10
    local.get 16
    f32.demote_f64
    local.set 8
    block  ;; label = @1
      local.get 6
      i32.const 8
      i32.and
      if  ;; label = @2
        local.get 5
        local.get 8
        i32.reinterpret_f32
        i64.extend_i32_u
        local.get 10
        i32.reinterpret_f32
        i64.extend_i32_u
        i64.const 32
        i64.shl
        i64.or
        local.tee 17
        i64.store offset=8
        local.get 5
        local.get 17
        i64.store offset=48
        local.get 5
        i32.const 16
        i32.add
        local.get 2
        local.get 5
        i32.const 8
        i32.add
        call $fn_377
        local.get 2
        f32.load offset=16
        local.set 9
        local.get 2
        f32.load offset=12
        local.set 7
        local.get 2
        f32.load offset=4
        local.set 12
        local.get 2
        f32.load
        local.set 13
        br 1 (;@1;)
      end
      local.get 5
      local.get 2
      f32.load offset=8
      local.get 2
      f32.load
      local.tee 13
      local.get 8
      f32.mul
      local.get 2
      f32.load offset=4
      local.tee 12
      local.get 10
      f32.mul
      f32.add
      f32.add
      f32.store offset=16
      local.get 5
      local.get 2
      f32.load offset=20
      local.get 2
      f32.load offset=12
      local.tee 7
      local.get 8
      f32.mul
      local.get 2
      f32.load offset=16
      local.tee 9
      local.get 10
      f32.mul
      f32.add
      f32.add
      f32.store offset=20
    end
    local.get 5
    local.get 5
    i64.load offset=16
    i64.store offset=24
    local.get 5
    local.get 3
    f32.load offset=8
    local.get 3
    f32.load
    f32.sub
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    local.tee 8
    local.get 7
    f32.mul
    local.get 3
    f32.load offset=12
    local.get 3
    f32.load offset=4
    f32.sub
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    local.tee 11
    local.get 9
    f32.mul
    f32.add
    local.tee 14
    f32.abs
    local.tee 10
    f32.store offset=36
    local.get 5
    local.get 8
    local.get 13
    f32.mul
    local.get 12
    local.get 11
    f32.mul
    f32.add
    local.tee 11
    f32.abs
    local.tee 8
    f32.store offset=32
    local.get 5
    local.get 7
    local.get 9
    f32.add
    local.get 4
    f32.load offset=4
    local.tee 7
    f32.mul
    f32.abs
    local.tee 9
    f32.store offset=20
    local.get 5
    local.get 7
    local.get 13
    local.get 12
    f32.add
    f32.mul
    f32.abs
    local.tee 7
    f32.store offset=16
    local.get 4
    call $fn_263
    local.set 3
    local.get 5
    i64.const 0
    i64.store offset=40
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 3
        i32.gt_u
        br_if 0 (;@2;)
        local.get 3
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        block (result f32)  ;; label = @3
          local.get 7
          local.get 9
          call $fn_330
          f32.abs
          f32.const 0x1p-12 (;=0.000244141;)
          f32.le
          if  ;; label = @4
            local.get 5
            i64.const 4539628425446424576
            i64.store offset=16 align=4
            f32.const 0x1p-1 (;=0.5;)
            local.set 7
            f32.const 0x1p-1 (;=0.5;)
            br 1 (;@3;)
          end
          local.get 5
          i32.const 16
          i32.add
          local.tee 6
          f32.load
          local.set 7
          local.get 6
          local.get 6
          f32.load offset=4
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          f32.store offset=4
          local.get 6
          local.get 7
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          f32.store
          local.get 5
          f32.load offset=16
          local.set 7
          local.get 5
          f32.load offset=20
        end
        local.set 9
        local.get 7
        local.get 9
        call $fn_330
        f32.const 0x1p-1 (;=0.5;)
        f32.gt
        if  ;; label = @3
          i32.const 0
          local.set 6
          local.get 8
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          local.get 10
          f32.gt
          br_if 2 (;@1;)
          local.get 10
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          local.get 8
          f32.gt
          br_if 2 (;@1;)
        end
        i32.const 0
        local.set 6
        local.get 5
        f32.load offset=16
        local.tee 7
        local.get 14
        local.get 14
        f32.mul
        f32.mul
        local.get 5
        f32.load offset=20
        local.tee 9
        local.get 9
        f32.mul
        local.get 8
        f32.mul
        f32.lt
        br_if 1 (;@1;)
        local.get 9
        local.get 11
        local.get 11
        f32.mul
        f32.mul
        local.get 7
        local.get 7
        f32.mul
        local.get 10
        f32.mul
        f32.lt
        br_if 1 (;@1;)
        local.get 3
        i32.const -3
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 5
          local.get 10
          local.get 9
          f32.sub
          f32.store offset=44
          local.get 5
          local.get 8
          local.get 7
          f32.sub
          f32.store offset=40
        end
        local.get 5
        local.get 10
        local.get 9
        f32.add
        local.tee 10
        f32.store offset=36
        local.get 5
        local.get 7
        local.get 8
        f32.add
        local.tee 8
        f32.store offset=32
      end
      local.get 0
      i32.load offset=8
      i32.load offset=120
      i32.load offset=12
      i32.load8_u
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 6
        local.get 8
        f32.const 0x1p+14 (;=16384;)
        f32.ge
        br_if 1 (;@1;)
        local.get 10
        f32.const 0x1p+14 (;=16384;)
        f32.ge
        br_if 1 (;@1;)
      end
      local.get 5
      local.get 1
      v128.load offset=16 align=4
      v128.store offset=48 align=8
      local.get 1
      i32.load8_u offset=12
      i32.const 1
      i32.eq
      if  ;; label = @2
        i32.const 156
        call $allocate_or_abort_207
        i32.const 0
        local.get 5
        i32.const 48
        i32.add
        local.get 2
        local.get 5
        i32.const 24
        i32.add
        local.get 4
        call $fn_6367
        local.set 6
        br 1 (;@1;)
      end
      i32.const 172
      call $allocate_or_abort_207
      local.tee 0
      local.get 0
      i32.const 156
      i32.add
      local.get 1
      call $fn_488
      local.get 5
      i32.const 48
      i32.add
      local.get 2
      local.get 5
      i32.const 24
      i32.add
      local.get 4
      call $fn_6367
      local.set 6
    end
    local.get 5
    i32.const -64
    i32.sub
    global.set 0
    local.get 6)
  ;; Function 6373
  ;; Public source: EllipticalRRectOp::EllipticalRRectOp(GrProcessorSet*, SkRGBA4f<(SkAlphaType)2> const&, SkMatrix const&, SkRect const&, float, float, SkPoint, bool) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: likely
  (func $fn_6373 (type 253) (param i32 i32 i32 i32 i32 f32 f32 i32 i32) (result i32)
    (local i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 v128)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      i32.const 1868732
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1868732
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1868728
      call $fn_445
      i32.store
      i32.const 1868732
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i32.const 1868728
    i32.load
    i32.store16 offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.const 1839652
    i32.store
    local.get 0
    i64.const 69784829952
    i64.store offset=68 align=4
    local.get 0
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=52 align=4
    local.get 0
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=36 align=4
    local.get 0
    i32.const 1840164
    i32.store
    local.get 0
    i32.const 0
    i32.store8 offset=80
    local.get 0
    local.get 1
    i32.store offset=76
    local.get 0
    local.get 0
    i32.load8_u offset=81
    i32.const 240
    i32.and
    i32.const 1
    i32.or
    i32.store8 offset=81
    local.get 0
    local.get 0
    i32.const 88
    i32.add
    i32.store offset=136
    local.get 0
    i32.const 0
    i32.store8 offset=86
    local.get 0
    i64.const 0
    i64.store offset=148 align=4
    local.get 0
    i64.const 8589934592
    i64.store offset=140 align=4
    local.get 4
    f32.load offset=12
    local.set 11
    local.get 4
    f32.load offset=8
    local.set 12
    local.get 4
    f32.load offset=4
    local.set 13
    local.get 4
    f32.load
    local.set 14
    local.get 7
    f32.load
    local.tee 15
    f32.const 0x0p+0 (;=0;)
    f32.gt
    if  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 8
        i32.eqz
        if  ;; label = @3
          local.get 7
          f32.load offset=4
          local.set 16
          i32.const 0
          br 1 (;@2;)
        end
        local.get 5
        local.get 15
        f32.sub
        local.tee 17
        f32.const 0x0p+0 (;=0;)
        f32.ge
        local.get 6
        local.get 7
        f32.load offset=4
        local.tee 16
        f32.sub
        local.tee 18
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
      end
      local.set 10
      local.get 11
      local.get 16
      f32.add
      local.set 11
      local.get 12
      local.get 15
      f32.add
      local.set 12
      local.get 13
      local.get 16
      f32.sub
      local.set 13
      local.get 14
      local.get 15
      f32.sub
      local.set 14
      local.get 6
      local.get 16
      f32.add
      local.set 6
      local.get 5
      local.get 15
      f32.add
      local.set 5
    end
    local.get 0
    local.get 10
    i32.store8 offset=84
    local.get 0
    local.get 3
    i64.load offset=32 align=4
    i64.store offset=68 align=4
    local.get 0
    local.get 3
    v128.load offset=16 align=4
    v128.store offset=52 align=4
    local.get 0
    local.get 3
    v128.load align=4
    v128.store offset=36 align=4
    local.get 0
    local.get 11
    f32.store offset=32
    local.get 0
    local.get 12
    f32.store offset=28
    local.get 0
    local.get 13
    f32.store offset=24
    local.get 0
    local.get 14
    f32.store offset=20
    local.get 0
    i32.const 1
    i32.store16 offset=14
    local.get 2
    v128.load align=4
    local.set 19
    local.get 9
    local.get 11
    f32.store offset=44
    local.get 9
    local.get 12
    f32.store offset=40
    local.get 9
    local.get 13
    f32.store offset=36
    local.get 9
    local.get 14
    f32.store offset=32
    local.get 9
    local.get 18
    f32.store offset=28
    local.get 9
    local.get 17
    f32.store offset=24
    local.get 9
    local.get 6
    f32.store offset=20
    local.get 9
    local.get 5
    f32.store offset=16
    local.get 9
    local.get 19
    v128.store align=8
    local.get 0
    i32.const 136
    i32.add
    local.get 9
    call $fn_6361
    local.get 9
    i32.const 48
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6374
  ;; Public source: CircularRRectOp::CircularRRectOp(GrProcessorSet*, SkRGBA4f<(SkAlphaType)2> const&, SkMatrix const&, SkRect const&, float, float, bool) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: close
  (func $fn_6374 (type 254) (param i32 i32 i32 i32 i32 f32 f32 i32) (result i32)
    (local i32 f32 f32 f32 f32 f32 f32 i64 v128)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      i32.const 1868724
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1868724
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1868720
      call $fn_445
      i32.store
      i32.const 1868724
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i32.const 1868720
    i32.load
    i32.store16 offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.const 1839652
    i32.store
    local.get 0
    i32.const 1840032
    i32.store
    local.get 0
    local.get 3
    i64.load align=4
    i64.store offset=36 align=4
    local.get 0
    local.get 3
    v128.load offset=8 align=4
    v128.store offset=44 align=4
    local.get 0
    local.get 3
    v128.load offset=24 align=4
    v128.store offset=60 align=4
    i32.const 0
    local.set 3
    local.get 0
    i32.const 0
    i32.store8 offset=80
    local.get 0
    local.get 1
    i32.store offset=76
    local.get 0
    local.get 0
    i32.load8_u offset=81
    i32.const 240
    i32.and
    i32.const 1
    i32.or
    i32.store8 offset=81
    local.get 0
    local.get 0
    i32.const 96
    i32.add
    i32.store offset=140
    local.get 0
    i64.const 0
    i64.store offset=152 align=4
    local.get 0
    i64.const 8589934592
    i64.store offset=144 align=4
    local.get 4
    f32.load offset=12
    local.set 10
    local.get 4
    f32.load offset=8
    local.set 11
    local.get 4
    f32.load offset=4
    local.set 12
    local.get 4
    f32.load
    local.set 13
    block  ;; label = @1
      local.get 6
      f32.const 0x0p+0 (;=0;)
      f32.gt
      i32.eqz
      if  ;; label = @2
        f32.const -0x1p-1 (;=-0.5;)
        local.set 14
        br 1 (;@1;)
      end
      f32.const 0x1p-1 (;=0.5;)
      local.get 6
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      local.get 6
      f32.const 0x1p-12 (;=0.000244141;)
      f32.le
      select
      local.set 9
      f32.const -0x1p-1 (;=-0.5;)
      local.set 14
      block  ;; label = @2
        local.get 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        f32.const 0x1p-2 (;=0.25;)
        f32.add
        local.tee 6
        local.get 11
        local.get 13
        f32.sub
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        local.get 10
        local.get 12
        f32.sub
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1
        i32.const 2
        local.get 5
        local.get 9
        f32.sub
        local.tee 6
        f32.const 0x0p+0 (;=0;)
        f32.ge
        select
        local.set 3
        local.get 6
        f32.const -0x1p-1 (;=-0.5;)
        f32.add
        local.set 14
      end
      local.get 9
      local.get 10
      f32.add
      local.set 10
      local.get 9
      local.get 11
      f32.add
      local.set 11
      local.get 12
      local.get 9
      f32.sub
      local.set 12
      local.get 13
      local.get 9
      f32.sub
      local.set 13
      local.get 5
      local.get 9
      f32.add
      local.set 5
    end
    local.get 0
    local.get 10
    f32.store offset=32
    local.get 0
    local.get 11
    f32.store offset=28
    local.get 0
    local.get 12
    f32.store offset=24
    local.get 0
    local.get 13
    f32.store offset=20
    local.get 0
    i32.const 1
    i32.store16 offset=14
    local.get 2
    v128.load align=4
    local.set 16
    local.get 8
    local.get 10
    f32.const 0x1p-1 (;=0.5;)
    f32.add
    f32.store offset=36
    local.get 8
    local.get 11
    f32.const 0x1p-1 (;=0.5;)
    f32.add
    f32.store offset=32
    local.get 8
    local.get 12
    f32.const -0x1p-1 (;=-0.5;)
    f32.add
    f32.store offset=28
    local.get 8
    local.get 13
    f32.const -0x1p-1 (;=-0.5;)
    f32.add
    f32.store offset=24
    local.get 8
    local.get 5
    f32.const 0x1p-1 (;=0.5;)
    f32.add
    f32.store offset=20
    local.get 8
    local.get 14
    f32.store offset=16
    local.get 8
    local.get 16
    v128.store align=8
    local.get 8
    local.get 3
    i32.store offset=40
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=144
      local.tee 2
      local.get 0
      i32.load offset=148
      i32.const 1
      i32.shr_u
      i32.lt_s
      if  ;; label = @2
        local.get 0
        i32.load offset=140
        local.get 2
        i32.const 44
        i32.mul
        i32.add
        local.tee 2
        local.get 8
        v128.load align=4
        v128.store align=4
        local.get 2
        local.get 8
        i32.load offset=40
        i32.store offset=40
        local.get 2
        local.get 8
        i64.load offset=32 align=4
        i64.store offset=32 align=4
        local.get 2
        local.get 8
        v128.load offset=16 align=4
        v128.store offset=16 align=4
        br 1 (;@1;)
      end
      local.get 2
      i32.const 97612893
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=144
        local.set 2
      end
      local.get 1
      i64.const 97612893
      i64.store offset=24
      local.get 1
      i32.const 44
      i32.store offset=16
      local.get 1
      i32.const 8
      i32.add
      local.get 1
      i32.const 16
      i32.add
      local.get 2
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 1
      i32.load offset=8
      local.get 0
      i32.load offset=144
      i32.const 44
      i32.mul
      i32.add
      local.tee 2
      local.get 8
      v128.load align=4
      v128.store align=4
      local.get 2
      local.get 8
      i32.load offset=40
      i32.store offset=40
      local.get 2
      local.get 8
      i64.load offset=32 align=4
      i64.store offset=32 align=4
      local.get 2
      local.get 8
      v128.load offset=16 align=4
      v128.store offset=16 align=4
      local.get 1
      i64.load offset=8
      local.set 15
      block  ;; label = @2
        local.get 0
        i32.load offset=144
        i32.const 44
        i32.mul
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 15
        i32.wrap_i64
        local.get 0
        i32.load offset=140
        local.get 2
        memory.copy
      end
      local.get 0
      i32.load8_u offset=148
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load offset=140
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 15
      i64.store32 offset=140
      local.get 0
      local.get 15
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 44
      i32.div_u
      i32.const 1
      i32.shl
      i32.const 1
      i32.or
      i32.store offset=148
    end
    local.get 0
    local.get 0
    i32.load offset=144
    i32.const 1
    i32.add
    i32.store offset=144
    local.get 1
    i32.const 32
    i32.add
    global.set 0
    local.get 0
    local.get 3
    i32.eqz
    i32.store8 offset=92
    local.get 0
    i32.const 48
    i32.const 54
    local.get 3
    select
    i32.const 72
    local.get 3
    i32.const 2
    i32.lt_u
    local.tee 1
    select
    i32.store offset=88
    local.get 0
    i32.const 16
    i32.const 24
    local.get 1
    select
    i32.store offset=84
    local.get 8
    i32.const 48
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6375
  ;; Public source: skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::programInfo() | src/gpu/ganesh/ops/FillRRectOp.cpp | match: exact
  ;; Initial table slot: 7422, 8948
  (func $fn_6375 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=76)
  ;; Function 6376
  ;; Public source: skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::FillRRectOpImpl(GrProcessorSet*, SkRGBA4f<(SkAlphaType)2> const&, SkArenaAlloc*, SkMatrix const&, SkRRect const&, skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::LocalCoords const&, skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::ProcessorFlags) | src/gpu/ganesh/ops/FillRRectOp.cpp | match: likely
  (func $fn_6376 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      i32.const 1868600
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1868600
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1868596
      call $fn_445
      i32.store
      i32.const 1868600
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i32.const 1868596
    i32.load
    i32.store16 offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.const 1839652
    i32.store
    local.get 0
    local.tee 8
    i32.const 1839844
    i32.store
    local.get 0
    i32.const 0
    i32.store8 offset=40
    local.get 0
    local.get 1
    i32.store offset=36
    local.get 0
    local.get 7
    i32.const 16
    i32.and
    local.tee 1
    i32.const 4
    i32.shr_u
    i32.eqz
    local.get 0
    i32.load8_u offset=41
    i32.const 240
    i32.and
    i32.or
    i32.store8 offset=41
    local.get 0
    local.get 7
    i32.const -15
    i32.and
    i32.store offset=44
    local.get 3
    i32.const 0
    local.get 3
    i32.load offset=4
    local.tee 7
    i32.sub
    i32.const 3
    i32.and
    local.tee 0
    i32.const 156
    i32.or
    local.get 3
    i32.load offset=8
    local.get 7
    i32.sub
    i32.gt_u
    if (result i32)  ;; label = @1
      local.get 3
      i32.const 156
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 3
      i32.load offset=4
      local.tee 7
      i32.sub
      i32.const 3
      i32.and
    else
      local.get 0
    end
    local.get 7
    i32.add
    local.tee 0
    i32.const 156
    i32.add
    i32.store offset=4
    local.get 0
    local.get 4
    i64.load offset=32 align=4
    i64.store offset=32 align=4
    local.get 0
    local.get 4
    v128.load offset=16 align=4
    v128.store offset=16 align=4
    local.get 0
    local.get 4
    v128.load align=4
    v128.store align=4
    local.get 0
    local.get 5
    i32.load offset=48
    i32.store offset=88
    local.get 0
    local.get 5
    v128.load align=4
    v128.store offset=40 align=4
    local.get 0
    local.get 5
    v128.load offset=16 align=4
    v128.store offset=56 align=4
    local.get 0
    local.get 5
    v128.load offset=32 align=4
    v128.store offset=72 align=4
    local.get 0
    local.get 6
    i32.load offset=40
    i32.store offset=132
    local.get 0
    local.get 6
    v128.load offset=24 align=4
    v128.store offset=116 align=4
    local.get 0
    local.get 6
    v128.load offset=8 align=4
    v128.store offset=100 align=4
    local.get 0
    local.get 6
    i64.load align=4
    i64.store offset=92 align=4
    local.get 2
    v128.load align=4
    local.set 10
    local.get 0
    i32.const 0
    i32.store offset=152
    local.get 0
    local.get 10
    v128.store offset=136 align=4
    local.get 8
    i32.const 1
    i32.store offset=56
    local.get 8
    local.get 0
    i32.const 152
    i32.add
    i32.store offset=52
    local.get 8
    local.get 0
    i32.store offset=48
    local.get 8
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=60 align=4
    local.get 8
    i32.const 0
    i32.store offset=76
    local.get 9
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 4
    local.get 9
    local.get 5
    call $fn_259
    drop
    local.get 8
    local.get 9
    v128.load align=8
    v128.store offset=20 align=4
    local.get 8
    local.get 1
    i32.eqz
    i32.store16 offset=14
    local.get 9
    i32.const 16
    i32.add
    global.set 0
    local.get 8)
  ;; Function 6377
  ;; Public source: skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::Make(GrRecordingContext*, SkArenaAlloc*, GrPaint&&, SkMatrix const&, SkRRect const&, skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::LocalCoords const&, GrAA) | src/gpu/ganesh/ops/FillRRectOp.cpp | match: close
  (func $fn_6377 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32 v128 v128 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 18
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        i32.load offset=120
        local.tee 20
        i32.load8_u offset=17
        i32.const 2
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        f32.load offset=8
        local.get 4
        f32.load
        f32.sub
        local.tee 8
        local.get 4
        f32.load offset=12
        local.get 4
        f32.load offset=4
        f32.sub
        local.tee 9
        local.get 8
        local.get 9
        f32.gt
        select
        f32.const 0x1.e848p+19 (;=1e+06;)
        f32.ge
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=36
        local.tee 0
        i32.const 192
        i32.and
        i32.const 128
        i32.eq
        if  ;; label = @3
          local.get 3
          i32.const 15
          i32.const 15
          i32.const 15
          i32.const 192
          local.get 3
          f32.load offset=32
          f32.const 0x1p+0 (;=1;)
          f32.ne
          select
          local.get 3
          f32.load offset=28
          f32.const 0x0p+0 (;=0;)
          f32.ne
          select
          local.get 3
          f32.load offset=24
          f32.const 0x0p+0 (;=0;)
          f32.ne
          select
          local.tee 0
          i32.store offset=36
        end
        local.get 0
        i32.const 8
        i32.and
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 20
          i32.load offset=12
          i32.load8_u offset=11
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          v128.load64_zero align=4
          local.tee 16
          local.get 16
          f32x4.mul
          local.get 3
          v128.load64_zero offset=12 align=4
          local.tee 16
          local.get 16
          f32x4.mul
          f32x4.add
          f32x4.sqrt
          local.set 16
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  i32.load offset=48
                  br_table 3 (;@4;) 3 (;@4;) 1 (;@6;) 1 (;@6;) 2 (;@5;) 0 (;@7;) 6 (;@1;)
                end
                f32.const 0x1p+0 (;=1;)
                local.get 16
                local.get 4
                v128.load64_zero offset=16 align=4
                f32x4.mul
                local.tee 17
                f32x4.extract_lane 1
                local.tee 8
                local.get 17
                f32x4.extract_lane 0
                local.tee 9
                local.get 8
                local.get 9
                f32.lt
                local.tee 0
                select
                local.tee 7
                local.get 7
                f32.const 0x1p+0 (;=1;)
                f32.lt
                select
                local.tee 7
                local.get 7
                f32.mul
                f32.const 0x1.4p+2 (;=5;)
                f32.mul
                local.get 9
                local.get 8
                local.get 0
                select
                f32.gt
                i32.eqz
                br_if 3 (;@3;)
                f32.const 0x1p+0 (;=1;)
                local.get 16
                local.get 4
                v128.load64_zero offset=24 align=4
                f32x4.mul
                local.tee 17
                f32x4.extract_lane 1
                local.tee 8
                local.get 17
                f32x4.extract_lane 0
                local.tee 9
                local.get 8
                local.get 9
                f32.lt
                local.tee 0
                select
                local.tee 7
                local.get 7
                f32.const 0x1p+0 (;=1;)
                f32.lt
                select
                local.tee 7
                local.get 7
                f32.mul
                f32.const 0x1.4p+2 (;=5;)
                f32.mul
                local.get 9
                local.get 8
                local.get 0
                select
                f32.gt
                i32.eqz
                br_if 3 (;@3;)
                f32.const 0x1p+0 (;=1;)
                local.get 16
                local.get 4
                v128.load64_zero offset=32 align=4
                f32x4.mul
                local.tee 17
                f32x4.extract_lane 1
                local.tee 8
                local.get 17
                f32x4.extract_lane 0
                local.tee 9
                local.get 8
                local.get 9
                f32.lt
                local.tee 0
                select
                local.tee 7
                local.get 7
                f32.const 0x1p+0 (;=1;)
                f32.lt
                select
                local.tee 7
                local.get 7
                f32.mul
                f32.const 0x1.4p+2 (;=5;)
                f32.mul
                local.get 9
                local.get 8
                local.get 0
                select
                f32.gt
                i32.eqz
                br_if 3 (;@3;)
                f32.const 0x1p+0 (;=1;)
                local.get 16
                local.get 4
                v128.load64_zero offset=40 align=4
                f32x4.mul
                local.tee 16
                f32x4.extract_lane 1
                local.tee 8
                local.get 16
                f32x4.extract_lane 0
                local.tee 9
                local.get 8
                local.get 9
                f32.lt
                local.tee 0
                select
                local.tee 7
                local.get 7
                f32.const 0x1p+0 (;=1;)
                f32.lt
                select
                local.tee 7
                local.get 7
                f32.mul
                f32.const 0x1.4p+2 (;=5;)
                f32.mul
                local.get 9
                local.get 8
                local.get 0
                select
                f32.gt
                br_if 2 (;@4;)
                br 3 (;@3;)
              end
              f32.const 0x1p+0 (;=1;)
              local.get 16
              local.get 4
              v128.load64_zero offset=16 align=4
              f32x4.mul
              local.tee 16
              f32x4.extract_lane 1
              local.tee 8
              local.get 16
              f32x4.extract_lane 0
              local.tee 9
              local.get 8
              local.get 9
              f32.lt
              local.tee 0
              select
              local.tee 7
              local.get 7
              f32.const 0x1p+0 (;=1;)
              f32.lt
              select
              local.tee 7
              local.get 7
              f32.mul
              f32.const 0x1.4p+2 (;=5;)
              f32.mul
              local.get 9
              local.get 8
              local.get 0
              select
              f32.gt
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            f32.const 0x1p+0 (;=1;)
            local.get 16
            f32x4.extract_lane 1
            local.tee 7
            local.get 4
            i32.load offset=36
            local.tee 0
            local.get 4
            i32.load offset=20
            local.tee 20
            local.get 20
            f32.reinterpret_i32
            local.tee 11
            local.get 0
            f32.reinterpret_i32
            local.tee 12
            f32.lt
            select
            f32.reinterpret_i32
            f32.mul
            local.tee 8
            local.get 16
            f32x4.extract_lane 0
            local.tee 13
            local.get 4
            i32.load offset=32
            local.tee 21
            local.get 4
            i32.load offset=16
            local.tee 22
            local.get 21
            f32.reinterpret_i32
            local.tee 14
            local.get 22
            f32.reinterpret_i32
            local.tee 15
            f32.lt
            select
            f32.reinterpret_i32
            f32.mul
            local.tee 9
            local.get 8
            local.get 9
            f32.lt
            local.tee 23
            select
            local.tee 10
            local.get 10
            f32.const 0x1p+0 (;=1;)
            f32.lt
            select
            local.tee 10
            local.get 10
            f32.mul
            f32.const 0x1.4p+2 (;=5;)
            f32.mul
            local.get 9
            local.get 8
            local.get 23
            select
            f32.gt
            i32.eqz
            br_if 1 (;@3;)
            f32.const 0x1p+0 (;=1;)
            local.get 7
            local.get 0
            local.get 20
            local.get 11
            local.get 12
            f32.gt
            select
            f32.reinterpret_i32
            f32.mul
            local.tee 8
            local.get 13
            local.get 21
            local.get 22
            local.get 14
            local.get 15
            f32.gt
            select
            f32.reinterpret_i32
            f32.mul
            local.tee 9
            local.get 8
            local.get 9
            f32.lt
            local.tee 0
            select
            local.tee 7
            local.get 7
            f32.const 0x1p+0 (;=1;)
            f32.lt
            select
            local.tee 7
            local.get 7
            f32.mul
            f32.const 0x1.4p+2 (;=5;)
            f32.mul
            local.get 9
            local.get 8
            local.get 0
            select
            f32.gt
            i32.eqz
            br_if 1 (;@3;)
          end
          i32.const 1
          local.set 19
        end
        local.get 18
        local.get 2
        v128.load offset=16 align=4
        v128.store offset=16 align=8
        local.get 19
        local.get 19
        i32.const 16
        i32.or
        local.get 6
        select
        local.set 0
        local.get 2
        i32.load8_u offset=12
        i32.const 1
        i32.eq
        if  ;; label = @3
          i32.const 80
          call $allocate_or_abort_207
          i32.const 0
          local.get 18
          i32.const 16
          i32.add
          local.get 1
          local.get 3
          local.get 4
          local.get 5
          local.get 0
          call $fn_6376
          local.set 19
          br 1 (;@2;)
        end
        i32.const 96
        call $allocate_or_abort_207
        local.tee 6
        local.get 6
        i32.const 80
        i32.add
        local.get 2
        call $fn_488
        local.get 18
        i32.const 16
        i32.add
        local.get 1
        local.get 3
        local.get 4
        local.get 5
        local.get 0
        call $fn_6376
        local.set 19
      end
      local.get 18
      i32.const 32
      i32.add
      global.set 0
      local.get 19
      return
    end
    local.get 18
    i32.const 1003
    i32.store offset=4
    local.get 18
    i32.const 44082
    i32.store
    i32.const 124832
    local.get 18
    call $fn_231
    unreachable)
  ;; Function 6378
  ;; Public source: skgpu::ganesh::SurfaceFillContext::addOp(std::__2::unique_ptr<GrOp, std::__2::default_delete<GrOp>>) | src/gpu/ganesh/SurfaceFillContext.cpp | match: exact
  (func $fn_6378 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    i32.load offset=4
    i32.load offset=36
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load offset=48
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.load8_u offset=52
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      call $fn_1160
      drop
      local.get 0
      i32.load offset=48
      local.set 2
    end
    local.get 2
    local.get 3
    local.get 1
    local.get 3
    local.get 0
    i32.load offset=4
    i32.load offset=8
    i32.load offset=120
    call $fn_6405)
  ;; Function 6379
  (func $fn_6379 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 v128 v128 v128 v128 v128)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=8
    v128.load64_zero offset=120
    local.tee 17
    local.get 3
    i64.load align=4
    local.tee 13
    i32.wrap_i64
    i32x4.splat
    local.get 13
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32x4.replace_lane 1
    local.get 2
    v128.load64_zero align=4
    local.tee 14
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.min_s
    i32x4.sub
    local.tee 15
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.max_s
    local.tee 16
    i32x4.sub
    local.get 14
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.max_s
    local.get 15
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.min_s
    i32x4.sub
    local.tee 14
    i32x4.add
    local.get 2
    v128.load64_zero offset=8 align=4
    local.get 1
    i32.load
    local.tee 2
    v128.load64_zero offset=120
    i32x4.min_s
    local.tee 15
    local.get 15
    local.get 16
    local.get 14
    i32x4.sub
    i32x4.add
    local.get 17
    i32x4.gt_s
    v128.bitselect
    local.tee 17
    i64x2.extend_low_i32x4_s
    local.get 14
    i64x2.extend_low_i32x4_u
    i64x2.sub
    local.tee 15
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i64x2.gt_s
    local.tee 18
    i64x2.extract_lane 0
    local.get 18
    i64x2.extract_lane 1
    i64.and
    i32.wrap_i64
    local.get 15
    i64x2.extract_lane 1
    local.get 15
    i64x2.extract_lane 0
    i64.or
    i64.const 2147483648
    i64.lt_u
    i32.and
    local.tee 3
    if  ;; label = @1
      local.get 4
      local.get 16
      v128.store32_lane offset=44 1
      local.get 4
      local.get 16
      v128.store32_lane offset=40 0
      local.get 4
      i64.const -2147483647
      i64.const 2147483647
      local.get 17
      i32x4.extract_lane 1
      local.tee 5
      local.get 14
      i32x4.extract_lane 1
      local.tee 6
      i32.sub
      i64.extend_i32_s
      local.get 16
      i32x4.extract_lane 1
      local.tee 7
      i64.extend_i32_u
      i64.add
      local.tee 13
      local.get 13
      i64.const 2147483647
      i64.ge_s
      select
      local.tee 13
      local.get 13
      i64.const -2147483647
      i64.le_s
      select
      i32.wrap_i64
      local.tee 8
      i32.store offset=52
      local.get 4
      i64.const -2147483647
      i64.const 2147483647
      local.get 17
      i32x4.extract_lane 0
      local.tee 9
      local.get 14
      i32x4.extract_lane 0
      local.tee 10
      i32.sub
      i64.extend_i32_s
      local.get 16
      i32x4.extract_lane 0
      local.tee 11
      i64.extend_i32_u
      i64.add
      local.tee 13
      local.get 13
      i64.const 2147483647
      i64.ge_s
      select
      local.tee 13
      local.get 13
      i64.const -2147483647
      i64.le_s
      select
      i32.wrap_i64
      local.tee 12
      i32.store offset=48
      local.get 1
      i32.const 0
      i32.store
      local.get 4
      local.get 2
      i32.store offset=28
      local.get 4
      local.get 1
      i32.load16_u offset=8
      i32.store16 offset=36
      local.get 4
      local.get 1
      i32.load offset=4
      i32.store offset=32
      local.get 4
      i32.const 28
      i32.add
      i32.const 0
      i32.const 908636
      i32.const 0
      call $fn_535
      local.set 2
      block  ;; label = @2
        local.get 4
        i32.load offset=28
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 4
      local.get 5
      f32.convert_i32_s
      f32.store offset=24
      local.get 4
      local.get 9
      f32.convert_i32_s
      f32.store offset=20
      local.get 4
      local.get 6
      f32.convert_i32_u
      f32.store offset=16
      local.get 4
      local.get 10
      f32.convert_i32_u
      f32.store offset=12
      local.get 4
      local.get 8
      f32.convert_i32_s
      f32.store offset=68
      local.get 4
      local.get 12
      f32.convert_i32_s
      f32.store offset=64
      local.get 4
      local.get 7
      f32.convert_i32_u
      f32.store offset=60
      local.get 4
      local.get 11
      f32.convert_i32_u
      f32.store offset=56
      local.get 4
      i32.const 116
      i32.add
      local.tee 1
      local.get 4
      i32.const 56
      i32.add
      local.get 4
      i32.const 12
      i32.add
      call $via_image_filter_make_image_495
      local.get 4
      local.get 1
      i32.const 908636
      local.get 4
      i32.load8_u offset=156
      select
      local.tee 1
      v128.load offset=8 align=4
      v128.store offset=80 align=8
      local.get 4
      local.get 1
      v128.load offset=24 align=4
      v128.store offset=96 align=8
      local.get 4
      local.get 1
      i64.load align=4
      i64.store offset=72
      local.get 0
      local.get 4
      i32.const 40
      i32.add
      local.get 4
      i32.const 72
      i32.add
      local.get 2
      call $fn_675
      call $fn_1267
    end
    local.get 4
    i32.const 160
    i32.add
    global.set 0
    local.get 3)
  ;; Function 6380
  ;; Public source: skgpu::ganesh::SurfaceFillContext::addDrawOp(std::__2::unique_ptr<GrOp, std::__2::default_delete<GrOp>>) | src/gpu/ganesh/SurfaceFillContext.cpp | match: likely
  (func $fn_6380 (type 2) (param i32 i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=28
    local.tee 3
    i32.const 37
    i32.lt_u
    if  ;; label = @1
      local.get 2
      i64.const 0
      i64.store offset=120
      local.get 2
      i32.const 0
      i32.store offset=100
      local.get 2
      i32.const 0
      i32.store8 offset=96
      local.get 2
      v128.const i32x4 0x00000000 0x00000000 0x20000000 0x20000000
      v128.store offset=80 align=8
      local.get 2
      i64.const 2305843009750564864
      i64.store offset=72
      local.get 2
      i32.const 68
      i32.add
      local.get 1
      local.get 0
      i32.load offset=4
      i32.load offset=8
      i32.load offset=120
      local.tee 4
      local.get 2
      i32.const 72
      i32.add
      local.get 3
      i32.const 2
      i32.shl
      i32.const 860736
      i32.add
      i32.load
      local.get 1
      i32.load
      i32.load offset=40
      call_indirect (type 9)
      local.get 2
      local.get 1
      v128.load offset=20 align=4
      v128.store offset=48 align=8
      local.get 0
      i32.load offset=8
      i64.load offset=120
      local.set 5
      local.get 2
      i64.const 0
      i64.store offset=8 align=4
      local.get 2
      local.get 5
      i32.wrap_i64
      f32.convert_i32_s
      f32.store offset=16
      local.get 2
      local.get 5
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      f32.convert_i32_s
      f32.store offset=20
      local.get 2
      i32.const 48
      i32.add
      local.get 2
      i32.const 8
      i32.add
      call $fn_329
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store16 offset=14
        local.get 2
        i32.const 0
        i32.store offset=44
        local.get 2
        i64.const 2305843009750564864
        i64.store offset=36 align=4
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0xe0000000 0xe0000000
        v128.store offset=20 align=4
        local.get 2
        i32.const 12816
        i32.store16 offset=16
        local.get 2
        i64.const 0
        i64.store offset=8 align=4
        block  ;; label = @3
          local.get 0
          i32.load offset=48
          local.tee 3
          if  ;; label = @4
            local.get 3
            i32.load8_u offset=52
            i32.const 1
            i32.and
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 0
          call $fn_1160
          drop
          local.get 0
          i32.load offset=48
          local.set 3
        end
        local.get 3
        local.get 0
        i32.load offset=4
        i32.load offset=36
        local.get 1
        local.get 1
        local.get 1
        i32.load
        i32.load offset=32
        call_indirect (type 1)
        local.get 2
        i32.const 68
        i32.add
        local.get 2
        i32.const 72
        i32.add
        local.get 2
        i32.const 8
        i32.add
        local.get 0
        i32.load offset=4
        i32.load offset=36
        local.get 4
        call $fn_6404
        block  ;; label = @3
          local.get 2
          i32.load offset=8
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
        i32.const 0
        local.set 1
      end
      local.get 2
      i32.load offset=124
      local.set 0
      local.get 2
      i32.const 0
      i32.store offset=124
      local.get 0
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 2
        i32.load offset=100
        i32.const 2
        i32.lt_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=104
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.const 1
        i32.sub
        local.tee 3
        i32.store
        local.get 3
        br_if 0 (;@2;)
        local.get 0
        call $free
      end
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 2
      i32.const 128
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 6381
  ;; Public source: std::__2::unique_ptr<GrOp, std::__2::default_delete<GrOp>> GrOp::Make<skgpu::ganesh::ClearOp, skgpu::ganesh::ClearOp::Buffer, GrScissorState const&, std::__2::array<float, 4ul>&, bool>(GrRecordingContext*, skgpu::ganesh::ClearOp::Buffer&&, GrScissorState const&, std::__2::array<float, 4ul>&, bool&&) | match: close
  (func $fn_6381 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    i32.const 84
    call $allocate_or_abort_207
    local.set 4
    local.get 0
    i32.load
    local.set 6
    local.get 5
    local.get 2
    v128.load align=4
    v128.store align=8
    local.get 3
    i32.load8_u
    local.set 0
    block  ;; label = @1
      i32.const 1868592
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1868592
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1868588
      call $fn_445
      i32.store
      i32.const 1868592
      i32.const 257
      i32.store16 align=1
    end
    local.get 4
    i32.const 1868588
    i32.load
    i32.store16 offset=12
    local.get 4
    i64.const 0
    i64.store offset=4 align=4
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 4
    i32.const 0
    i32.store offset=32
    local.get 4
    i32.const 1837944
    i32.store
    local.get 4
    local.tee 2
    i32.const 1839804
    i32.store
    local.get 2
    local.get 1
    i64.load align=4
    i64.store offset=36 align=4
    local.get 2
    local.get 1
    v128.load offset=8 align=4
    v128.store offset=44 align=4
    local.get 5
    v128.load align=8
    local.set 7
    local.get 2
    local.get 6
    i32.store offset=80
    local.get 2
    local.get 0
    i32.store8 offset=76
    local.get 2
    local.get 7
    v128.store offset=60 align=4
    local.get 1
    v128.load offset=8 align=4
    local.set 7
    local.get 2
    i32.const 0
    i32.store16 offset=14
    local.get 2
    local.get 7
    f32x4.convert_i32x4_s
    v128.store offset=20 align=4
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 6382
  ;; Public source: (anonymous namespace)::FillRectOpImpl::tessellate(skgpu::ganesh::QuadPerEdgeAA::VertexSpec const&, char*) const | src/gpu/ganesh/ops/FillRectOp.cpp | match: exact
  (func $fn_6382 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 496
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 144
    i32.add
    local.get 1
    local.get 2
    call $fn_6391
    local.set 5
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=40 align=8
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=88 align=8
    local.get 3
    i32.const 0
    i32.store offset=104
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=8
    local.get 3
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.store offset=56 align=8
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=72 align=8
    local.get 3
    local.get 0
    i32.const 48
    i32.add
    i32.store offset=128
    local.get 3
    i32.const 0
    i32.store offset=124
    local.get 3
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.store offset=108 align=4
    local.get 3
    local.get 0
    i32.load offset=52
    local.tee 2
    i32.store offset=136
    local.get 0
    i32.load offset=60
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 3
      i32.const 76
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 3
        local.get 2
        i32.store offset=132
        block  ;; label = @3
          local.get 2
          i32.load8_u
          i32.const 3
          i32.and
          local.tee 4
          i32.const 3
          i32.eq
          if  ;; label = @4
            local.get 3
            local.get 2
            v128.load offset=56 align=4
            v128.store offset=56 align=8
            local.get 3
            local.get 2
            v128.load offset=40 align=4
            v128.store offset=40 align=8
            local.get 3
            local.get 2
            v128.load offset=24 align=4
            v128.store offset=24 align=8
            local.get 2
            i32.const 72
            i32.add
            local.set 0
            br 1 (;@3;)
          end
          local.get 3
          local.get 2
          v128.load offset=40 align=4
          v128.store offset=40 align=8
          local.get 3
          local.get 2
          v128.load offset=24 align=4
          v128.store offset=24 align=8
          local.get 2
          i32.const 56
          i32.add
          local.set 0
          local.get 3
          i32.load offset=72
          i32.const 3
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
          v128.store offset=56 align=8
        end
        local.get 3
        local.get 4
        i32.store offset=72
        local.get 2
        i32.load8_u
        local.tee 4
        i32.const 16
        i32.and
        if  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.const 2
            i32.shr_u
            i32.const 3
            i32.and
            local.tee 4
            i32.const 3
            i32.eq
            if  ;; label = @5
              local.get 1
              local.get 0
              v128.load align=4
              v128.store align=4
              local.get 1
              local.get 0
              v128.load offset=32 align=4
              v128.store offset=32 align=4
              local.get 1
              local.get 0
              v128.load offset=16 align=4
              v128.store offset=16 align=4
              local.get 0
              i32.const 48
              i32.add
              local.set 0
              br 1 (;@4;)
            end
            local.get 1
            local.get 0
            v128.load align=4
            v128.store align=4
            local.get 1
            local.get 0
            v128.load offset=16 align=4
            v128.store offset=16 align=4
            local.get 0
            i32.const 32
            i32.add
            local.set 0
            local.get 3
            i32.load offset=124
            i32.const 3
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
            v128.store offset=108 align=4
          end
          local.get 3
          local.get 4
          i32.store offset=124
        end
        local.get 3
        local.get 0
        i32.store offset=136
        local.get 3
        local.get 2
        i32.load offset=20
        local.tee 0
        i32.store offset=16
        local.get 3
        local.get 2
        v128.load offset=4 align=4
        v128.store align=8
        local.get 5
        local.get 3
        i32.const 24
        i32.add
        local.get 2
        i32.load8_u
        i32.const 27
        i32.shl
        i32.const 31
        i32.shr_s
        local.get 1
        i32.and
        local.get 3
        i32.const 860704
        local.get 0
        call $fn_6390
        local.get 3
        i32.load offset=136
        local.tee 2
        local.get 3
        i32.load offset=128
        local.tee 0
        i32.load offset=4
        local.get 0
        i32.load offset=12
        i32.add
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 496
    i32.add
    global.set 0)
  ;; Function 6383
  ;; Public source: (anonymous namespace)::FillRectOpImpl::FillRectOpImpl(GrProcessorSet*, SkRGBA4f<(SkAlphaType)2>, GrAAType, DrawQuad*, GrUserStencilSettings const*, GrSimpleMeshDrawOpHelper::InputFlags) | src/gpu/ganesh/ops/FillRectOp.cpp | match: close
  (func $fn_6383 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      i32.const 1868584
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1868584
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1868580
      call $fn_445
      i32.store
      i32.const 1868584
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i32.const 1868580
    i32.load
    i32.store16 offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.const 1839652
    i32.store
    local.get 0
    i32.const 1839728
    i32.store
    local.get 0
    i32.const 36
    i32.add
    local.get 1
    local.get 3
    local.get 5
    call $fn_1418
    local.tee 5
    i32.load
    local.set 7
    local.get 0
    i32.const 48
    i32.add
    local.tee 1
    i32.const 0
    i32.store offset=12
    local.get 1
    i64.const 0
    i64.store offset=4 align=4
    local.get 1
    i32.const 1
    i32.store
    local.get 0
    i32.const 0
    i32.store offset=72
    local.get 0
    i64.const 0
    i64.store offset=64 align=4
    local.get 1
    i32.const 88
    i32.const 56
    local.get 7
    select
    call $fn_444
    local.get 0
    i64.const 0
    i64.store offset=88 align=4
    local.get 0
    i64.const 0
    i64.store offset=76 align=4
    local.get 4
    local.get 3
    local.get 4
    i32.load offset=104
    call $fn_2192
    local.set 7
    block  ;; label = @1
      local.get 4
      i32.load offset=48
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 6
        i32.const 20
        i32.add
        local.get 4
        call $fn_1605
        br 1 (;@1;)
      end
      local.get 6
      local.get 4
      f32.load offset=12
      local.tee 10
      local.get 4
      f32.load offset=8
      local.tee 11
      local.get 10
      local.get 11
      f32.lt
      select
      local.tee 9
      local.get 4
      f32.load offset=4
      local.tee 15
      local.get 4
      f32.load
      local.tee 16
      local.get 15
      local.get 16
      f32.lt
      select
      local.tee 12
      local.get 9
      local.get 12
      f32.lt
      select
      f32.store offset=20
      local.get 4
      f32.load offset=16
      local.set 9
      local.get 4
      f32.load offset=20
      local.set 12
      local.get 4
      f32.load offset=24
      local.set 13
      local.get 4
      f32.load offset=28
      local.set 14
      local.get 6
      local.get 10
      local.get 11
      local.get 10
      local.get 11
      f32.gt
      select
      local.tee 10
      local.get 15
      local.get 16
      local.get 15
      local.get 16
      f32.gt
      select
      local.tee 11
      local.get 10
      local.get 11
      f32.gt
      select
      f32.store offset=28
      local.get 6
      local.get 14
      local.get 13
      local.get 13
      local.get 14
      f32.lt
      select
      local.tee 10
      local.get 12
      local.get 9
      local.get 9
      local.get 12
      f32.lt
      select
      local.tee 11
      local.get 10
      local.get 11
      f32.gt
      select
      f32.store offset=32
      local.get 6
      local.get 14
      local.get 13
      local.get 13
      local.get 14
      f32.gt
      select
      local.tee 13
      local.get 12
      local.get 9
      local.get 9
      local.get 12
      f32.gt
      select
      local.tee 9
      local.get 9
      local.get 13
      f32.gt
      select
      f32.store offset=24
    end
    local.get 0
    local.get 6
    v128.load offset=20 align=4
    v128.store offset=20 align=4
    local.get 0
    local.get 3
    i32.const 1
    i32.eq
    i32.const 2
    i32.const 0
    local.get 7
    select
    i32.or
    i32.store16 offset=14
    local.get 6
    i32.const 0
    i32.store offset=120
    local.get 6
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.store offset=104 align=4
    local.get 6
    i32.const 0
    i32.store offset=68
    local.get 6
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.store offset=52 align=4
    block  ;; label = @1
      local.get 4
      local.get 6
      i32.const 20
      i32.add
      local.tee 3
      call $fn_6398
      local.tee 7
      if  ;; label = @2
        local.get 4
        i32.load offset=104
        local.set 8
        local.get 6
        local.get 2
        v128.load align=4
        v128.store align=8
        local.get 6
        local.get 8
        i32.store offset=16
        local.get 1
        local.get 4
        local.get 6
        local.get 4
        i32.const 52
        i32.add
        i32.const 0
        local.get 5
        i32.load
        select
        call $fn_3790
        local.get 7
        i32.const 1
        i32.le_s
        br_if 1 (;@1;)
        local.get 6
        local.get 2
        v128.load align=4
        v128.store align=8
        local.get 6
        local.get 6
        i32.load offset=124
        i32.store offset=16
        local.get 1
        local.get 3
        local.get 6
        local.get 6
        i32.const 72
        i32.add
        i32.const 0
        local.get 5
        i32.load
        select
        call $fn_3790
        br 1 (;@1;)
      end
      local.get 4
      i32.const 0
      i32.store offset=104
      local.get 6
      local.get 2
      v128.load align=4
      v128.store align=8
      local.get 6
      i32.const 0
      i32.store offset=16
      local.get 1
      local.get 4
      local.get 6
      local.get 4
      i32.const 52
      i32.add
      i32.const 0
      local.get 5
      i32.load
      select
      call $fn_3790
    end
    local.get 6
    i32.const 128
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6384
  ;; Initial table slot: 7392, 7810
  (func $fn_6384 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.const 37
    i32.sub
    local.tee 4
    i32.load
    local.set 1
    local.get 0
    i32.const 17
    i32.sub
    local.tee 5
    i32.load
    local.tee 2
    i32.const 0
    i32.gt_s
    if (result i32)  ;; label = @1
      local.get 1
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 2
        i32.const 4
        i32.sub
        local.tee 2
        i32.load
        local.set 3
        local.get 2
        i32.const 0
        i32.store
        local.get 3
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 1
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
      local.get 4
      i32.load
      local.set 1
      local.get 5
      i32.load
    else
      local.get 2
    end
    if  ;; label = @1
      local.get 0
      i32.const 33
      i32.sub
      local.get 1
      i32.ne
      if  ;; label = @2
        local.get 1
        call $free_if_nonzero_208
      end
      local.get 4
      i32.const 0
      i32.store
      local.get 5
      i32.const 0
      i32.store
    end
    block  ;; label = @1
      local.get 0
      i32.const 41
      i32.sub
      i32.load
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=8
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=8
      local.get 2
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 109
    i32.sub
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.const 65
      i32.sub
      i32.load
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 61
      i32.sub
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.const 1
      i32.sub
      local.tee 2
      i32.store
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      call $free
    end
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 1)
  ;; Function 6385
  (func $fn_6385 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      local.get 6
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      i32.load
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 2147483647
      local.get 4
      i32.div_s
      i32.gt_s
      br_if 0 (;@1;)
      local.get 8
      i32.const 0
      i32.store offset=12
      local.get 0
      local.get 1
      local.get 2
      local.get 4
      local.get 6
      i32.mul
      local.get 8
      i32.const 12
      i32.add
      local.get 8
      i32.const 8
      i32.add
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 10)
      local.tee 2
      i32.store
      block  ;; label = @2
        local.get 2
        i32.eqz
        if  ;; label = @3
          i32.const 107534
          i32.const 0
          call $fn_423
          br 1 (;@2;)
        end
        local.get 1
        local.get 1
        i32.load
        i32.load offset=116
        call_indirect (type 1)
        local.tee 2
        i32.const 45
        i32.const 4
        call $fn_261
        local.set 1
        local.get 2
        i32.load offset=4
        local.set 9
        local.get 2
        local.get 1
        i32.const 40
        i32.add
        i32.store offset=4
        local.get 2
        i32.const 7383
        local.get 1
        local.get 9
        i32.sub
        call $fn_262
        local.get 1
        i64.const 0
        i64.store offset=32 align=4
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=4
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 0
        i32.const 0
        i32.store8 offset=8
        local.get 0
        local.get 1
        i32.store offset=4
        local.get 3
        i32.load
        local.set 2
        local.get 3
        i32.const 0
        i32.store
        local.get 8
        i32.load offset=12
        local.set 3
        local.get 8
        i32.const 0
        i32.store offset=12
        local.get 1
        i32.load
        local.set 0
        local.get 8
        i32.load offset=8
        local.set 9
        local.get 1
        local.get 2
        i32.store
        local.get 0
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 1
        local.get 4
        i32.store offset=32
        local.get 1
        local.get 6
        i32.store offset=8
        local.get 1
        local.get 5
        i32.store offset=4
        local.get 1
        i32.const 0
        i32.store8 offset=24
        local.get 1
        local.get 7
        i32.store offset=12
        local.get 1
        i32.load offset=28
        local.set 0
        local.get 1
        local.get 3
        i32.store offset=28
        local.get 0
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 1
        local.get 9
        i32.store offset=36
      end
      local.get 8
      i32.load offset=12
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 8
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6386
  ;; Public source: skgpu::ganesh::QuadPerEdgeAA::QuadPerEdgeAAGeometryProcessor::initializeAttrs(skgpu::ganesh::QuadPerEdgeAA::VertexSpec const&) | src/gpu/ganesh/ops/QuadPerEdgeAA.cpp | match: close
  (func $fn_6386 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 0
    local.get 1
    i32.load16_u
    i32.const 3
    i32.and
    local.tee 2
    i32.const 3
    i32.eq
    i32.store8 offset=140
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 1
          i32.load16_u
          local.tee 3
          i32.const 1024
          i32.and
          if (result i32)  ;; label = @4
            local.get 3
            i32.const 6144
            i32.and
            i32.const 2048
            i32.ne
            br_if 1 (;@3;)
            local.get 3
            i32.const 384
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            i32.const 2
          else
            i32.const 0
          end
          i32.store offset=144
          local.get 0
          i32.const 47230
          i32.store offset=44
          local.get 2
          i32.const 3
          i32.ne
          br_if 1 (;@2;)
          local.get 0
          i32.const 1
          i32.store offset=56
          local.get 0
          i32.const 15
          i32.store8 offset=52
          local.get 0
          i32.const 2
          i32.store offset=48
          br 2 (;@1;)
        end
        local.get 0
        i32.const 1
        i32.store offset=144
        local.get 2
        i32.const 3
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store offset=56
          local.get 0
          i32.const 16
          i32.store8 offset=52
          local.get 0
          i32.const 3
          i32.store offset=48
          local.get 0
          i32.const 61998
          i32.store offset=44
          br 2 (;@1;)
        end
        local.get 0
        i32.const 1
        i32.store offset=72
        local.get 0
        i32.const 13
        i32.store8 offset=68
        local.get 0
        i32.const 0
        i32.store offset=64
        local.get 0
        i32.const 1
        i32.store offset=56
        local.get 0
        i32.const 14
        i32.store8 offset=52
        local.get 0
        i32.const 1
        i32.store offset=48
        local.get 0
        i32.const 61963
        i32.store offset=60
        local.get 0
        i32.const 47230
        i32.store offset=44
        br 1 (;@1;)
      end
      local.get 0
      i32.const 1
      i32.store offset=56
      local.get 0
      i32.const 14
      i32.store8 offset=52
      local.get 0
      i32.const 1
      i32.store offset=48
    end
    i32.const 2
    local.set 3
    i32.const 15
    local.set 4
    local.get 1
    i32.load16_u
    local.tee 2
    i32.const 4096
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.store offset=120
      local.get 0
      i32.const 16
      i32.store8 offset=116
      local.get 0
      i32.const 3
      i32.store offset=112
      local.get 0
      i32.const 30990
      i32.store offset=108
      local.get 1
      i32.load16_u
      local.set 2
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 25
          i32.shl
          i32.const 31
          i32.shr_s
          i32.const 3
          i32.const 2
          local.get 2
          i32.const 12
          i32.and
          i32.const 12
          i32.eq
          select
          i32.and
          i32.const 2
          i32.sub
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        i32.const 14
        local.set 4
        i32.const 1
        local.set 3
      end
      local.get 0
      i32.const 1
      i32.store offset=104
      local.get 0
      local.get 4
      i32.store8 offset=100
      local.get 0
      local.get 3
      i32.store offset=96
      local.get 0
      i32.const 63857
      i32.store offset=92
    end
    local.get 1
    i32.load16_u
    local.tee 2
    i32.const 384
    i32.and
    local.tee 3
    if (result i32)  ;; label = @1
      local.get 0
      i32.const 1
      i32.store offset=88
      local.get 0
      i32.const 23
      i32.store8 offset=84
      local.get 0
      i32.const 39168
      i32.store offset=76
      local.get 0
      i32.const 3
      i32.const 17
      local.get 3
      i32.const 256
      i32.eq
      select
      i32.store offset=80
      local.get 1
      i32.load16_u
    else
      local.get 2
    end
    i32.const 512
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.store offset=136
      local.get 0
      i32.const 16
      i32.store8 offset=132
      local.get 0
      i32.const 3
      i32.store offset=128
      local.get 0
      i32.const 30970
      i32.store offset=124
    end
    local.get 0
    i32.const 8
    i32.add
    local.get 0
    i32.const 44
    i32.add
    i32.const 6
    call $fn_501)
  ;; Function 6387
  ;; Initial table slot: 7370, 7371
  (func $fn_6387 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 285
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 6388
  (func $fn_6388 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load16_u
            i32.const 4
            i32.shr_u
            i32.const 3
            i32.and
            br_table 1 (;@3;) 2 (;@2;) 0 (;@4;) 2 (;@2;)
          end
          local.get 1
          i32.const 4
          local.get 3
          i32.const 2
          i32.shl
          local.get 5
          i32.add
          call $fn_2198
          return
        end
        i32.const 512
        local.set 7
        i32.const 30
        local.set 2
        i32.const 8
        br 1 (;@1;)
      end
      i32.const 4096
      local.set 7
      i32.const 6
      local.set 2
      i32.const 4
    end
    local.set 6
    local.get 0
    i32.load8_u offset=19
    i32.const 64
    i32.and
    if  ;; label = @1
      local.get 1
      local.get 2
      local.get 4
      local.get 7
      local.get 6
      local.get 3
      local.get 6
      i32.mul
      local.get 5
      i32.add
      call $fn_3822
      return
    end
    local.get 1
    local.get 2
    local.get 4
    i32.mul
    local.get 2
    local.get 3
    i32.mul
    local.get 3
    local.get 6
    i32.mul
    i32.const 65535
    i32.and
    local.get 6
    local.get 3
    local.get 4
    i32.add
    i32.mul
    i32.const 1
    i32.sub
    i32.const 65535
    i32.and
    local.get 5
    call $fn_3824)
  ;; Function 6389
  (func $fn_6389 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    local.get 1
    i32.load
    i32.load offset=88
    call_indirect (type 1)
    local.set 1
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        block  ;; label = @3
          local.get 1
          i32.load offset=16
          local.tee 3
          i32.eqz
          if  ;; label = @4
            local.get 4
            i32.const 8
            i32.add
            local.get 1
            i32.const 859888
            i32.const 30
            i32.const 512
            i32.const 8
            i32.const 0
            call $fn_992
            local.get 4
            i32.load offset=8
            local.set 3
            i32.const 0
            local.set 2
            local.get 4
            i32.const 0
            i32.store offset=8
            local.get 1
            i32.load offset=16
            local.set 5
            local.get 1
            local.get 3
            i32.store offset=16
            local.get 5
            if  ;; label = @5
              local.get 5
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 5
                call $fn_241
              end
              block  ;; label = @6
                local.get 4
                i32.load offset=8
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 3
                call $fn_241
              end
              local.get 1
              i32.load offset=16
              local.set 3
            end
            local.get 3
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 3
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 3
          local.set 2
        end
        local.get 2
        i32.const 140
        i32.add
        i32.const 0
        local.get 2
        select
        local.set 3
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 1
        i32.load offset=12
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.const 12
          i32.add
          local.get 1
          i32.const 859868
          i32.const 6
          i32.const 4096
          i32.const 4
          i32.const 0
          call $fn_992
          local.get 4
          i32.load offset=12
          local.set 3
          i32.const 0
          local.set 2
          local.get 4
          i32.const 0
          i32.store offset=12
          local.get 1
          i32.load offset=12
          local.set 5
          local.get 1
          local.get 3
          i32.store offset=12
          local.get 5
          if  ;; label = @4
            local.get 5
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 5
              call $fn_241
            end
            block  ;; label = @5
              local.get 4
              i32.load offset=12
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              call $fn_241
            end
            local.get 1
            i32.load offset=12
            local.set 3
          end
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 3
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 3
        local.set 2
      end
      local.get 2
      i32.const 140
      i32.add
      i32.const 0
      local.get 2
      select
      local.set 3
    end
    local.get 0
    local.get 3
    i32.store
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6390
  ;; Public source: skgpu::ganesh::QuadPerEdgeAA::Tessellator::append(GrQuad*, GrQuad*, SkRGBA4f<(SkAlphaType)2> const&, SkRect const&, GrQuadAAFlags) | src/gpu/ganesh/ops/QuadPerEdgeAA.cpp | match: close
  (func $fn_6390 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 v128 v128 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 8
    global.set 0
    local.get 0
    i32.const 336
    i32.add
    local.set 10
    block  ;; label = @1
      local.get 0
      i32.load16_u offset=336
      local.tee 6
      i32.const 1024
      i32.and
      if  ;; label = @2
        local.get 8
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=48 align=8
        local.get 6
        i32.const 4096
        i32.and
        if  ;; label = @3
          f32.const 0x1p-1 (;=0.5;)
          f32.const 0x1p+0 (;=1;)
          local.get 5
          i32.const 15
          i32.eq
          select
          local.set 20
          block (result f32)  ;; label = @4
            local.get 1
            i32.load offset=48
            i32.const 3
            i32.eq
            if  ;; label = @5
              local.get 8
              i32.const 32
              i32.add
              local.get 1
              call $fn_1605
              local.get 8
              f32.load offset=44
              local.set 25
              local.get 8
              f32.load offset=40
              local.set 21
              local.get 8
              f32.load offset=36
              local.set 16
              local.get 8
              f32.load offset=32
              br 1 (;@4;)
            end
            local.get 1
            f32.load offset=28
            local.tee 16
            local.get 1
            f32.load offset=24
            local.tee 15
            local.get 15
            local.get 16
            f32.lt
            select
            local.tee 17
            local.get 1
            f32.load offset=20
            local.tee 18
            local.get 1
            f32.load offset=16
            local.tee 22
            local.get 18
            local.get 22
            f32.gt
            select
            local.tee 19
            local.get 17
            local.get 19
            f32.gt
            select
            local.set 25
            local.get 1
            f32.load offset=12
            local.tee 17
            local.get 1
            f32.load offset=8
            local.tee 19
            local.get 17
            local.get 19
            f32.gt
            select
            local.tee 21
            local.get 1
            f32.load offset=4
            local.tee 23
            local.get 1
            f32.load
            local.tee 24
            local.get 23
            local.get 24
            f32.gt
            select
            local.tee 26
            local.get 21
            local.get 26
            f32.gt
            select
            local.set 21
            local.get 16
            local.get 15
            local.get 15
            local.get 16
            f32.gt
            select
            local.tee 16
            local.get 18
            local.get 22
            local.get 18
            local.get 22
            f32.lt
            select
            local.tee 15
            local.get 15
            local.get 16
            f32.gt
            select
            local.set 16
            local.get 17
            local.get 19
            local.get 17
            local.get 19
            f32.lt
            select
            local.tee 15
            local.get 23
            local.get 24
            local.get 23
            local.get 24
            f32.lt
            select
            local.tee 18
            local.get 15
            local.get 18
            f32.lt
            select
          end
          local.set 15
          local.get 8
          local.get 20
          local.get 25
          f32.add
          f32.store offset=60
          local.get 8
          local.get 20
          local.get 21
          f32.add
          f32.store offset=56
          local.get 8
          local.get 16
          local.get 20
          f32.sub
          f32.store offset=52
          local.get 8
          local.get 15
          local.get 20
          f32.sub
          f32.store offset=48
        end
        local.get 5
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 340
          i32.add
          local.tee 5
          local.get 10
          local.get 1
          local.get 2
          i32.const 860656
          local.get 3
          local.get 8
          i32.const 48
          i32.add
          local.tee 6
          local.get 4
          local.get 0
          i32.load offset=344
          call_indirect (type 18)
          local.get 5
          local.get 10
          local.get 1
          local.get 2
          i32.const 860672
          local.get 3
          local.get 6
          local.get 4
          local.get 0
          i32.load offset=344
          call_indirect (type 18)
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        local.get 2
        call $fn_6395
        local.get 8
        local.get 5
        i32.const 15
        i32.eq
        if (result v128)  ;; label = @3
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        else
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          local.get 5
          i32x4.splat
          v128.const i32x4 0x00000001 0x00000008 0x00000002 0x00000004
          v128.and
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i32x4.eq
          v128.bitselect
        end
        v128.store offset=32
        local.get 8
        i32.const 16
        i32.add
        local.set 11
        local.get 8
        i32.const 32
        i32.add
        local.set 7
        global.get 0
        i32.const 256
        i32.sub
        local.tee 6
        global.set 0
        local.get 6
        i32.const 16
        i32.add
        local.get 0
        i32.const 112
        memory.copy
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=321
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 7
            f32.load
            local.get 0
            f32.load offset=240
            f32.ne
            br_if 0 (;@4;)
            local.get 7
            f32.load offset=4
            local.get 0
            f32.load offset=244
            f32.ne
            br_if 0 (;@4;)
            local.get 7
            f32.load offset=8
            local.get 0
            f32.load offset=248
            f32.ne
            br_if 0 (;@4;)
            local.get 7
            f32.load offset=12
            local.get 0
            f32.load offset=252
            f32.eq
            br_if 1 (;@3;)
          end
          local.get 0
          i32.const 240
          i32.add
          local.get 0
          i32.const 112
          i32.add
          local.get 0
          i32.load offset=224
          local.get 7
          call $fn_6394
          local.get 0
          i32.const 1
          i32.store8 offset=321
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=256
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 6
              local.get 0
              v128.load offset=240
              f32x4.neg
              v128.store offset=144
              local.get 0
              local.get 6
              i32.const 144
              i32.add
              local.get 6
              i32.const 16
              i32.add
              call $fn_6393
              local.get 0
              i32.load offset=228
              local.set 7
              local.get 0
              i32.load offset=224
              local.set 9
              local.get 1
              local.get 6
              v128.load offset=16
              v128.store align=1
              local.get 1
              local.get 6
              v128.load offset=32
              v128.store offset=16 align=1
              block  ;; label = @6
                local.get 9
                i32.const 3
                i32.ne
                if  ;; label = @7
                  local.get 1
                  i32.load offset=48
                  i32.const 3
                  i32.eq
                  if  ;; label = @8
                    local.get 1
                    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
                    v128.store offset=32 align=4
                  end
                  local.get 1
                  local.get 9
                  i32.store offset=48
                  br 1 (;@6;)
                end
                local.get 1
                local.get 6
                v128.load offset=48
                v128.store offset=32 align=1
                local.get 1
                i32.const 3
                i32.store offset=48
              end
              local.get 6
              i32.load offset=112
              local.tee 9
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                local.get 2
                local.get 6
                v128.load offset=64
                v128.store align=1
                local.get 2
                local.get 6
                v128.load offset=80
                v128.store offset=16 align=1
                local.get 9
                i32.const 3
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 6
                  v128.load offset=96
                  v128.store offset=32 align=1
                end
                block  ;; label = @7
                  local.get 7
                  i32.const 3
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=48
                  i32.const 3
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
                  v128.store offset=32 align=4
                end
                local.get 2
                local.get 7
                i32.store offset=48
              end
              i32.const 3
              i32.ge_u
              br_if 1 (;@4;)
              local.get 0
              i32.load8_u offset=322
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.const 272
                i32.add
                local.get 0
                i32.const 112
                i32.add
                call $fn_3795
                local.get 0
                i32.const 1
                i32.store8 offset=322
              end
              local.get 6
              local.get 6
              v128.load offset=16
              local.get 6
              v128.load offset=48
              local.tee 13
              f32x4.div
              v128.store offset=144
              local.get 6
              local.get 6
              v128.load offset=32
              local.get 13
              f32x4.div
              v128.store offset=128
              local.get 11
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
              local.get 6
              v128.load offset=144
              local.tee 13
              local.get 0
              i32.const 272
              i32.add
              local.tee 7
              v128.load offset=4 align=4
              local.get 13
              i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
              f32x4.mul
              local.get 7
              v128.load32_splat offset=36
              local.get 6
              v128.load offset=128
              local.tee 14
              local.get 7
              v128.load offset=20 align=4
              local.get 13
              i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
              f32x4.mul
              f32x4.add
              f32x4.add
              local.get 13
              local.get 7
              v128.load offset=8 align=8
              local.get 13
              i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
              f32x4.mul
              local.get 7
              v128.load32_splat offset=40
              local.get 14
              local.get 7
              v128.load offset=24 align=8
              local.get 13
              i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
              f32x4.mul
              f32x4.add
              f32x4.add
              f32x4.add
              f32x4.pmin
              f32x4.pmax
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
              local.get 7
              v128.load
              local.get 13
              i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
              local.get 13
              f32x4.mul
              local.get 7
              v128.load offset=32
              local.get 13
              i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
              local.get 7
              v128.load offset=16
              local.get 13
              i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
              local.get 14
              f32x4.mul
              f32x4.add
              f32x4.add
              local.get 13
              local.get 7
              v128.load offset=12 align=4
              local.get 13
              i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
              f32x4.mul
              local.get 7
              v128.load32_splat offset=44
              local.get 14
              local.get 7
              v128.load offset=28 align=4
              local.get 13
              i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
              f32x4.mul
              f32x4.add
              f32x4.add
              f32x4.add
              f32x4.pmin
              f32x4.pmax
              f32x4.mul
              v128.store
              br 2 (;@3;)
            end
            local.get 6
            local.get 0
            v128.load offset=240
            local.tee 13
            f32x4.neg
            v128.store
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=224
                  local.tee 9
                  i32.const 2
                  i32.le_s
                  if  ;; label = @8
                    local.get 6
                    i32.const 16
                    i32.add
                    local.get 0
                    i32.const 112
                    i32.add
                    local.get 6
                    call $fn_2191
                    local.get 0
                    i32.load offset=228
                    local.set 7
                    local.get 1
                    local.get 6
                    v128.load offset=16
                    v128.store align=1
                    local.get 1
                    local.get 6
                    v128.load offset=32
                    v128.store offset=16 align=1
                    br 1 (;@7;)
                  end
                  local.get 6
                  local.get 0
                  v128.load offset=112
                  v128.store offset=144
                  local.get 0
                  v128.load offset=128
                  local.set 14
                  local.get 6
                  i64.const 0
                  i64.store offset=208
                  local.get 6
                  i64.const 0
                  i64.store offset=224
                  local.get 6
                  i32.const 0
                  i32.store offset=240
                  local.get 6
                  i64.const 0
                  i64.store offset=232
                  local.get 6
                  i64.const 0
                  i64.store offset=216
                  local.get 6
                  i64.const 0
                  i64.store offset=200
                  local.get 6
                  i64.const 0
                  i64.store offset=192
                  local.get 6
                  v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
                  v128.store offset=176
                  local.get 6
                  local.get 14
                  v128.store offset=160
                  local.get 6
                  i32.const 144
                  i32.add
                  local.tee 7
                  local.get 0
                  i32.const 112
                  i32.add
                  local.get 6
                  call $fn_2191
                  local.get 6
                  i64.const -4294967296
                  i64.const 0
                  local.get 13
                  f32x4.extract_lane 3
                  f32.const 0x0p+0 (;=0;)
                  f32.ne
                  select
                  i64.const 4294967295
                  i64.const 0
                  local.get 13
                  f32x4.extract_lane 2
                  f32.const 0x0p+0 (;=0;)
                  f32.ne
                  select
                  i64.or
                  i64.store offset=136
                  local.get 6
                  i64.const -4294967296
                  i64.const 0
                  local.get 13
                  f32x4.extract_lane 1
                  f32.const 0x0p+0 (;=0;)
                  f32.ne
                  select
                  i64.const 4294967295
                  i64.const 0
                  local.get 13
                  f32x4.extract_lane 0
                  f32.const 0x0p+0 (;=0;)
                  f32.ne
                  select
                  i64.or
                  i64.store offset=128
                  local.get 6
                  i32.const 16
                  i32.add
                  local.get 7
                  local.get 6
                  i32.const 160
                  i32.add
                  local.get 6
                  i32.const 128
                  i32.add
                  call $fn_3794
                  local.get 0
                  i32.load offset=228
                  local.set 7
                  local.get 1
                  local.get 6
                  v128.load offset=16
                  v128.store align=1
                  local.get 1
                  local.get 6
                  v128.load offset=32
                  v128.store offset=16 align=1
                  local.get 9
                  i32.const 3
                  i32.eq
                  br_if 1 (;@6;)
                end
                local.get 1
                i32.load offset=48
                i32.const 3
                i32.eq
                if  ;; label = @7
                  local.get 1
                  v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
                  v128.store offset=32 align=4
                end
                local.get 1
                local.get 9
                i32.store offset=48
                br 1 (;@5;)
              end
              local.get 1
              local.get 6
              v128.load offset=48
              v128.store offset=32 align=1
              local.get 1
              i32.const 3
              i32.store offset=48
            end
            local.get 6
            i32.load offset=112
            local.tee 9
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 2
            local.get 6
            v128.load offset=64
            v128.store align=1
            local.get 2
            local.get 6
            v128.load offset=80
            v128.store offset=16 align=1
            local.get 9
            i32.const 3
            i32.eq
            if  ;; label = @5
              local.get 2
              local.get 6
              v128.load offset=96
              v128.store offset=32 align=1
            end
            block  ;; label = @5
              local.get 7
              i32.const 3
              i32.eq
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=48
              i32.const 3
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
              v128.store offset=32 align=4
            end
            local.get 2
            local.get 7
            i32.store offset=48
          end
          local.get 11
          v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
          v128.store
        end
        local.get 6
        i32.const 256
        i32.add
        global.set 0
        local.get 0
        i32.const 340
        i32.add
        local.tee 6
        local.get 10
        local.get 1
        local.get 2
        local.get 11
        local.get 3
        local.get 8
        i32.const 48
        i32.add
        local.get 4
        local.get 0
        i32.load offset=344
        call_indirect (type 18)
        block  ;; label = @3
          local.get 5
          i32.const 15
          i32.ne
          br_if 0 (;@3;)
          local.get 8
          v128.load offset=16
          v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
          f32x4.lt
          v128.not
          i32x4.bitmask
          br_if 0 (;@3;)
          local.get 8
          v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
          local.get 0
          v128.load offset=176
          f32x4.div
          v128.store
          local.get 8
          local.get 8
          v128.load offset=32
          v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
          v128.const i32x4 0x40000000 0x40000000 0x40000000 0x40000000
          local.get 8
          v128.load
          local.tee 13
          local.get 13
          v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
          i8x16.shuffle 12 13 14 15 8 9 10 11 4 5 6 7 0 1 2 3
          f32x4.pmax
          f32x4.sub
          f32x4.pmax
          v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
          i8x16.shuffle 4 5 6 7 0 1 2 3 12 13 14 15 8 9 10 11
          f32x4.mul
          v128.store offset=32
        end
        local.get 0
        local.get 8
        i32.const 32
        i32.add
        local.get 1
        local.get 2
        call $fn_6392
        local.get 6
        local.get 10
        local.get 1
        local.get 2
        i32.const 860672
        local.get 3
        local.get 8
        i32.const 48
        i32.add
        local.get 4
        local.get 0
        i32.load offset=344
        call_indirect (type 18)
        br 1 (;@1;)
      end
      local.get 0
      i32.const 340
      i32.add
      local.get 10
      local.get 1
      local.get 2
      i32.const 860656
      local.get 3
      i32.const 860688
      local.get 4
      local.get 0
      i32.load offset=344
      call_indirect (type 18)
    end
    local.get 8
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 6391
  ;; Public source: skgpu::ganesh::QuadPerEdgeAA::Tessellator::Tessellator(skgpu::ganesh::QuadPerEdgeAA::VertexSpec const&, char*) | src/gpu/ganesh/ops/QuadPerEdgeAA.cpp | match: likely
  (func $fn_6391 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.const 0
    i32.const 96
    memory.fill
    local.get 0
    i32.const 112
    i32.add
    i32.const 0
    i32.const 112
    memory.fill
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=240
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=272
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=288
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=304
    local.get 0
    i32.const 0
    i32.store offset=319 align=1
    local.get 1
    i32.load
    local.set 3
    local.get 0
    local.get 2
    i32.store offset=340
    local.get 0
    local.get 3
    i32.store offset=336
    i32.const 7362
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.load16_u
      local.tee 1
      i32.const 3
      i32.and
      i32.const 3
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.const 4096
      i32.and
      br_if 0 (;@1;)
      local.get 1
      i32.const 384
      i32.and
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.const 1024
            i32.and
            if  ;; label = @5
              local.get 2
              i32.eqz
              br_if 2 (;@3;)
              local.get 1
              i32.const 2048
              i32.and
              br_if 1 (;@4;)
              local.get 0
              i32.const 7362
              i32.store offset=344
              local.get 0
              return
            end
            local.get 2
            i32.eqz
            br_if 2 (;@2;)
          end
          local.get 1
          i32.const 64
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 7363
            i32.store offset=344
            local.get 0
            return
          end
          local.get 1
          i32.const 12
          i32.and
          i32.const 12
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.const 7362
            i32.store offset=344
            local.get 0
            return
          end
          local.get 0
          i32.const 7364
          i32.const 7365
          local.get 1
          i32.const 512
          i32.and
          select
          i32.store offset=344
          local.get 0
          return
        end
        i32.const 7362
        local.set 2
        local.get 1
        i32.const 64
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.const 12
        i32.and
        i32.const 12
        i32.eq
        br_if 1 (;@1;)
        local.get 0
        i32.const 7366
        i32.const 7367
        local.get 1
        i32.const 512
        i32.and
        select
        i32.store offset=344
        local.get 0
        return
      end
      i32.const 7362
      local.set 2
      local.get 1
      i32.const 64
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 12
      i32.and
      i32.const 12
      i32.eq
      br_if 0 (;@1;)
      i32.const 7368
      i32.const 7369
      local.get 1
      i32.const 512
      i32.and
      select
      local.set 2
    end
    local.get 0
    local.get 2
    i32.store offset=344
    local.get 0)
  ;; Function 6392
  ;; Public source: GrQuadUtils::TessellationHelper::outset(skvx::Vec<4, float> const&, GrQuad*, GrQuad*) | src/gpu/ganesh/geometry/GrQuadUtils.cpp | match: exact
  (func $fn_6392 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 v128)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 0
    i32.const 112
    memory.copy
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=321
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        f32.load
        local.get 0
        f32.load offset=240
        f32.ne
        br_if 0 (;@2;)
        local.get 1
        f32.load offset=4
        local.get 0
        f32.load offset=244
        f32.ne
        br_if 0 (;@2;)
        local.get 1
        f32.load offset=8
        local.get 0
        f32.load offset=248
        f32.ne
        br_if 0 (;@2;)
        local.get 1
        f32.load offset=12
        local.get 0
        f32.load offset=252
        f32.eq
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 240
      i32.add
      local.get 0
      i32.const 112
      i32.add
      local.get 0
      i32.load offset=224
      local.get 1
      call $fn_6394
      local.get 0
      i32.const 1
      i32.store8 offset=321
    end
    local.get 0
    i32.const 240
    i32.add
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=257
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 5
              local.get 4
              call $fn_6393
              drop
              local.get 0
              i32.load offset=224
              local.set 1
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=224
            local.tee 1
            i32.const 2
            i32.le_s
            if  ;; label = @5
              local.get 4
              local.get 0
              i32.const 112
              i32.add
              local.get 5
              call $fn_2191
              local.get 0
              i32.load offset=228
              local.set 0
              local.get 2
              local.get 4
              v128.load
              v128.store align=1
              local.get 2
              local.get 4
              v128.load offset=16
              v128.store offset=16 align=1
              br 2 (;@3;)
            end
            local.get 4
            local.get 0
            v128.load offset=112
            v128.store offset=128
            local.get 0
            v128.load offset=128
            local.set 7
            local.get 4
            i64.const 0
            i64.store offset=192
            local.get 4
            i64.const 0
            i64.store offset=208
            local.get 4
            i32.const 0
            i32.store offset=224
            local.get 4
            i64.const 0
            i64.store offset=216
            local.get 4
            i64.const 0
            i64.store offset=200
            local.get 4
            i64.const 0
            i64.store offset=184
            local.get 4
            i64.const 0
            i64.store offset=176
            local.get 4
            v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
            v128.store offset=160
            local.get 4
            local.get 7
            v128.store offset=144
            local.get 4
            i32.const 128
            i32.add
            local.tee 6
            local.get 0
            i32.const 112
            i32.add
            local.get 5
            call $fn_2191
            local.get 4
            v128.const i32x4 0x00000000 0xffffffff 0x00000000 0xffffffff
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 0
            v128.load offset=240
            local.tee 7
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            f32x4.ne
            i64x2.extend_low_i32x4_s
            v128.bitselect
            v128.const i32x4 0xffffffff 0x00000000 0xffffffff 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 7
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            f32x4.ne
            i64x2.extend_low_i32x4_s
            v128.bitselect
            v128.or
            v128.store offset=112
            local.get 4
            local.get 6
            local.get 4
            i32.const 144
            i32.add
            local.get 4
            i32.const 112
            i32.add
            call $fn_3794
          end
          local.get 0
          i32.load offset=228
          local.set 0
          local.get 2
          local.get 4
          v128.load
          v128.store align=1
          local.get 2
          local.get 4
          v128.load offset=16
          v128.store offset=16 align=1
          local.get 1
          i32.const 3
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 2
        i32.load offset=48
        i32.const 3
        i32.eq
        if  ;; label = @3
          local.get 2
          v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
          v128.store offset=32 align=4
        end
        local.get 2
        local.get 1
        i32.store offset=48
        br 1 (;@1;)
      end
      local.get 2
      local.get 4
      v128.load offset=32
      v128.store offset=32 align=1
      local.get 2
      i32.const 3
      i32.store offset=48
    end
    local.get 4
    i32.load offset=96
    local.tee 1
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 3
      local.get 4
      v128.load offset=48
      v128.store align=1
      local.get 3
      local.get 4
      v128.load offset=64
      v128.store offset=16 align=1
      local.get 1
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 3
        local.get 4
        v128.load offset=80
        v128.store offset=32 align=1
      end
      block  ;; label = @2
        local.get 0
        i32.const 3
        i32.eq
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=48
        i32.const 3
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
        v128.store offset=32 align=4
      end
      local.get 3
      local.get 0
      i32.store offset=48
    end
    local.get 4
    i32.const 240
    i32.add
    global.set 0)
  ;; Function 6393
  ;; Public source: GrQuadUtils::TessellationHelper::adjustDegenerateVertices(skvx::Vec<4, float> const&, GrQuadUtils::TessellationHelper::Vertices*) | src/gpu/ganesh/geometry/GrQuadUtils.cpp | match: exact
  (func $fn_6393 (type 5) (param i32 i32 i32) (result i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 27
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=224
      i32.const 1
      i32.le_s
      if  ;; label = @2
        local.get 27
        local.get 1
        v128.load
        local.tee 35
        local.get 35
        i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
        local.tee 42
        v128.const i32x4 0xbf000000 0xbf000000 0xbf000000 0xbf000000
        local.get 0
        v128.load offset=176
        f32x4.div
        local.tee 40
        f32x4.pmax
        local.get 35
        i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 0 1 2 3
        i32.const 32
        i64x2.shl
        local.get 35
        local.get 35
        i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
        local.tee 39
        v128.const i32x4 0xbf000000 0xbf000000 0xbf000000 0xbf000000
        local.get 0
        v128.load64_zero offset=184
        f32x4.div
        local.tee 35
        f32x4.pmax
        i64x2.extend_low_i32x4_u
        v128.or
        v128.store offset=32
        local.get 2
        local.get 0
        i32.const 112
        i32.add
        local.get 27
        i32.const 32
        i32.add
        call $fn_2191
        i32.const 1
        i32.const 2
        local.get 40
        local.get 42
        f32x4.gt
        local.tee 40
        i64x2.extend_low_i32x4_s
        i32x4.extract_lane 2
        i32.const 1
        i32.and
        select
        i32.const 2
        local.get 35
        local.get 39
        f32x4.gt
        local.tee 35
        i64x2.extend_low_i32x4_s
        i32x4.extract_lane 2
        i32.const 1
        i32.and
        select
        i32.const 2
        local.get 40
        i32x4.extract_lane 0
        i32.const 1
        i32.and
        select
        i32.const 2
        local.get 35
        i32x4.extract_lane 0
        i32.const 1
        i32.and
        select
        local.set 0
        br 1 (;@1;)
      end
      local.get 27
      local.get 0
      v128.load offset=112
      v128.store offset=32
      local.get 27
      local.get 0
      v128.load offset=128
      v128.store offset=16
      local.get 0
      i32.load8_u offset=322
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 272
        i32.add
        local.get 0
        i32.const 112
        i32.add
        call $fn_3795
        local.get 0
        i32.const 1
        i32.store8 offset=322
      end
      block (result i32)  ;; label = @2
        local.get 27
        i32.const 16
        i32.add
        local.tee 25
        f32.load offset=4
        local.set 13
        local.get 27
        i32.const 32
        i32.add
        local.tee 26
        f32.load offset=4
        local.set 9
        local.get 25
        f32.load offset=12
        local.set 10
        local.get 25
        f32.load offset=8
        local.set 11
        local.get 26
        f32.load offset=12
        local.set 12
        local.get 26
        f32.load offset=8
        local.set 6
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.const 272
            i32.add
            local.tee 0
            f32.load
            local.tee 5
            local.get 26
            f32.load
            local.tee 7
            f32.mul
            local.get 0
            f32.load offset=16
            local.tee 4
            local.get 25
            f32.load
            local.tee 8
            f32.mul
            f32.add
            local.get 0
            f32.load offset=32
            local.tee 3
            f32.add
            f32.abs
            f32.const 0x1.47ae14p-7 (;=0.01;)
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 9
            f32.mul
            local.get 4
            local.get 13
            f32.mul
            f32.add
            local.get 3
            f32.add
            f32.abs
            f32.const 0x1.47ae14p-7 (;=0.01;)
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 6
            f32.mul
            local.get 4
            local.get 11
            f32.mul
            f32.add
            local.get 3
            f32.add
            f32.abs
            f32.const 0x1.47ae14p-7 (;=0.01;)
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 12
            f32.mul
            local.get 4
            local.get 10
            f32.mul
            f32.add
            local.get 3
            f32.add
            f32.abs
            f32.const 0x1.47ae14p-7 (;=0.01;)
            f32.lt
            br_if 1 (;@3;)
          end
          block  ;; label = @4
            local.get 0
            f32.load offset=4
            local.tee 5
            local.get 7
            f32.mul
            local.get 0
            f32.load offset=20
            local.tee 4
            local.get 8
            f32.mul
            f32.add
            local.get 0
            f32.load offset=36
            local.tee 3
            f32.add
            f32.abs
            f32.const 0x1.47ae14p-7 (;=0.01;)
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 9
            f32.mul
            local.get 4
            local.get 13
            f32.mul
            f32.add
            local.get 3
            f32.add
            f32.abs
            f32.const 0x1.47ae14p-7 (;=0.01;)
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 6
            f32.mul
            local.get 4
            local.get 11
            f32.mul
            f32.add
            local.get 3
            f32.add
            f32.abs
            f32.const 0x1.47ae14p-7 (;=0.01;)
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 12
            f32.mul
            local.get 4
            local.get 10
            f32.mul
            f32.add
            local.get 3
            f32.add
            f32.abs
            f32.const 0x1.47ae14p-7 (;=0.01;)
            f32.lt
            br_if 1 (;@3;)
          end
          block  ;; label = @4
            local.get 0
            f32.load offset=8
            local.tee 5
            local.get 7
            f32.mul
            local.get 0
            f32.load offset=24
            local.tee 4
            local.get 8
            f32.mul
            f32.add
            local.get 0
            f32.load offset=40
            local.tee 3
            f32.add
            f32.abs
            f32.const 0x1.47ae14p-7 (;=0.01;)
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 9
            f32.mul
            local.get 4
            local.get 13
            f32.mul
            f32.add
            local.get 3
            f32.add
            f32.abs
            f32.const 0x1.47ae14p-7 (;=0.01;)
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 6
            f32.mul
            local.get 4
            local.get 11
            f32.mul
            f32.add
            local.get 3
            f32.add
            f32.abs
            f32.const 0x1.47ae14p-7 (;=0.01;)
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 12
            f32.mul
            local.get 4
            local.get 10
            f32.mul
            f32.add
            local.get 3
            f32.add
            f32.abs
            f32.const 0x1.47ae14p-7 (;=0.01;)
            f32.lt
            br_if 1 (;@3;)
          end
          block  ;; label = @4
            local.get 0
            f32.load offset=12
            local.tee 5
            local.get 7
            f32.mul
            local.get 0
            f32.load offset=28
            local.tee 4
            local.get 8
            f32.mul
            f32.add
            local.get 0
            f32.load offset=44
            local.tee 3
            f32.add
            f32.abs
            f32.const 0x1.47ae14p-7 (;=0.01;)
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 9
            f32.mul
            local.get 4
            local.get 13
            f32.mul
            f32.add
            local.get 3
            f32.add
            f32.abs
            f32.const 0x1.47ae14p-7 (;=0.01;)
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 6
            f32.mul
            local.get 4
            local.get 11
            f32.mul
            f32.add
            local.get 3
            f32.add
            f32.abs
            f32.const 0x1.47ae14p-7 (;=0.01;)
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 12
            f32.mul
            local.get 4
            local.get 10
            f32.mul
            f32.add
            local.get 3
            f32.add
            f32.abs
            f32.const 0x1.47ae14p-7 (;=0.01;)
            f32.lt
            br_if 1 (;@3;)
          end
          local.get 1
          f32.load
          local.set 7
          local.get 27
          i64.const -4294967296
          i64.const 0
          local.get 1
          f32.load offset=12
          f32.const 0x0p+0 (;=0;)
          f32.ne
          select
          local.tee 51
          v128.const i32x4 0x00000000 0xffffffff 0xffffffff 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 1
          v128.load64_zero offset=4 align=4
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          f32x4.ne
          i64x2.extend_low_i32x4_s
          v128.bitselect
          local.tee 45
          i64x2.extract_lane 1
          local.tee 50
          i64.or
          local.tee 47
          i64.store offset=8
          local.get 27
          local.get 45
          i64x2.extract_lane 0
          local.tee 48
          i64.const 4294967295
          i64.const 0
          local.get 7
          f32.const 0x0p+0 (;=0;)
          f32.ne
          select
          local.tee 49
          i64.or
          i64.store
          local.get 0
          v128.load offset=32
          local.get 1
          v128.load
          f32x4.add
          local.tee 43
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i8x16.shuffle 4 5 6 7 8 9 10 11 4 5 6 7 8 9 10 11
          local.tee 35
          local.get 0
          v128.load64_zero offset=4 align=4
          local.tee 46
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
          local.tee 41
          local.get 43
          local.get 0
          v128.load offset=16
          local.tee 36
          local.get 36
          i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 8 9 10 11
          f32x4.mul
          local.get 35
          local.get 43
          i8x16.shuffle 0 1 2 3 28 29 30 31 16 17 18 19 4 5 6 7
          local.tee 42
          local.get 36
          f32x4.mul
          f32x4.sub
          local.get 36
          local.get 36
          i8x16.shuffle 8 9 10 11 0 1 2 3 12 13 14 15 4 5 6 7
          local.get 0
          v128.load
          local.tee 44
          f32x4.mul
          local.get 36
          local.get 44
          i8x16.shuffle 0 1 2 3 4 5 6 7 28 29 30 31 0 1 2 3
          local.get 41
          i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 11 16 17 18 19
          local.get 41
          local.get 44
          i8x16.shuffle 4 5 6 7 16 17 18 19 0 1 2 3 0 1 2 3
          local.get 36
          i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
          f32x4.mul
          f32x4.sub
          local.tee 39
          local.get 36
          i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 8 9 10 11
          local.tee 40
          f32x4.div
          local.tee 35
          local.get 35
          local.get 36
          i8x16.shuffle 8 9 10 11 0 1 2 3 12 13 14 15 4 5 6 7
          local.tee 35
          local.get 39
          f32x4.abs
          v128.const i32x4 0x3089705f 0x3089705f 0x3089705f 0x3089705f
          f32x4.lt
          local.tee 39
          v128.bitselect
          local.get 35
          local.get 39
          v128.any_true
          local.tee 0
          select
          local.tee 37
          f32x4.mul
          local.get 42
          local.get 44
          f32x4.mul
          local.get 43
          local.get 41
          local.get 44
          i8x16.shuffle 0 1 2 3 28 29 30 31 16 17 18 19 4 5 6 7
          f32x4.mul
          f32x4.sub
          local.get 40
          f32x4.div
          local.tee 35
          local.get 35
          local.get 36
          i8x16.shuffle 8 9 10 11 0 1 2 3 12 13 14 15 4 5 6 7
          local.tee 35
          local.get 39
          v128.bitselect
          local.get 35
          local.get 0
          select
          local.tee 38
          local.get 36
          local.get 36
          i8x16.shuffle 4 5 6 7 8 9 10 11 4 5 6 7 8 9 10 11
          f32x4.mul
          f32x4.add
          f32x4.add
          local.tee 42
          v128.const i32x4 0x3c23d70a 0x3c23d70a 0x3c23d70a 0x3c23d70a
          f32x4.lt
          local.tee 39
          local.get 43
          local.get 36
          i8x16.shuffle 12 13 14 15 12 13 14 15 0 1 2 3 0 1 2 3
          local.get 44
          local.get 36
          i8x16.shuffle 12 13 14 15 12 13 14 15 0 1 2 3 0 1 2 3
          local.get 37
          f32x4.mul
          local.get 36
          local.get 36
          i8x16.shuffle 12 13 14 15 12 13 14 15 0 1 2 3 0 1 2 3
          local.get 38
          f32x4.mul
          f32x4.add
          f32x4.add
          local.tee 40
          v128.const i32x4 0x3c23d70a 0x3c23d70a 0x3c23d70a 0x3c23d70a
          f32x4.lt
          local.tee 35
          v128.or
          local.tee 41
          i32.const 31
          i32x4.shl
          i32.const 31
          i32x4.shr_s
          v128.any_true
          i32.eqz
          if  ;; label = @4
            local.get 26
            local.get 37
            v128.store
            local.get 25
            local.get 38
            v128.store
            i32.const 4
            br 2 (;@2;)
          end
          i32.const 1
          local.set 29
          block  ;; label = @4
            block  ;; label = @5
              local.get 39
              i32x4.extract_lane 0
              local.tee 33
              local.get 35
              i32x4.extract_lane 0
              local.tee 30
              i32.and
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              local.get 39
              i32x4.extract_lane 1
              local.tee 34
              local.get 35
              i32x4.extract_lane 1
              local.tee 28
              i32.and
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              local.get 39
              i32x4.extract_lane 2
              local.tee 1
              local.get 35
              i32x4.extract_lane 2
              local.tee 31
              i32.and
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              local.get 39
              i32x4.extract_lane 3
              local.tee 0
              local.get 35
              i32x4.extract_lane 3
              local.tee 32
              i32.and
              i32.const 1
              i32.and
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 25
            f32.load offset=12
            local.set 8
            local.get 25
            f32.load offset=8
            local.set 5
            local.get 25
            f32.load offset=4
            local.set 4
            local.get 25
            f32.load
            local.set 3
            local.get 26
            local.get 26
            f32.load
            local.get 26
            f32.load offset=4
            f32.add
            local.get 26
            f32.load offset=8
            f32.add
            local.get 26
            f32.load offset=12
            f32.add
            f32.const 0x1p-2 (;=0.25;)
            f32.mul
            local.tee 6
            f32.store offset=12
            local.get 26
            local.get 6
            f32.store offset=8
            local.get 26
            local.get 6
            f32.store offset=4
            local.get 26
            local.get 6
            f32.store
            local.get 25
            local.get 8
            local.get 5
            local.get 3
            local.get 4
            f32.add
            f32.add
            f32.add
            f32.const 0x1p-2 (;=0.25;)
            f32.mul
            local.tee 3
            f32.store offset=12
            local.get 25
            local.get 3
            f32.store offset=8
            local.get 25
            local.get 3
            f32.store offset=4
            local.get 25
            local.get 3
            f32.store
            block  ;; label = @5
              local.get 7
              f32.const 0x0p+0 (;=0;)
              f32.ne
              br_if 0 (;@5;)
              local.get 27
              i32.load offset=4
              br_if 0 (;@5;)
              local.get 27
              i32.load offset=8
              local.get 27
              i32.load offset=12
              i32.or
              i32.const 0
              i32.ne
              local.set 29
            end
            local.get 27
            local.get 29
            i32.store offset=12
            local.get 27
            local.get 29
            i32.store offset=8
            local.get 27
            local.get 29
            i32.store offset=4
            local.get 27
            local.get 29
            i32.store
            i32.const 1
            br 2 (;@2;)
          end
          local.get 41
          i32.const 31
          i32x4.shl
          i32.const 31
          i32x4.shr_s
          i32x4.all_true
          if  ;; label = @4
            local.get 31
            local.get 32
            i32.and
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 26
              local.get 37
              f32x4.extract_lane 1
              local.get 37
              f32x4.extract_lane 3
              f32.add
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              local.tee 4
              f32.store offset=12
              local.get 26
              local.get 37
              f32x4.extract_lane 0
              local.get 37
              f32x4.extract_lane 2
              f32.add
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              local.tee 3
              f32.store offset=8
              local.get 26
              local.get 4
              f32.store offset=4
              local.get 26
              local.get 3
              f32.store
              local.get 25
              local.get 38
              f32x4.extract_lane 1
              local.get 38
              f32x4.extract_lane 3
              f32.add
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              local.tee 4
              f32.store offset=12
              local.get 25
              local.get 38
              f32x4.extract_lane 0
              local.get 38
              f32x4.extract_lane 2
              f32.add
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              local.tee 3
              f32.store offset=8
              local.get 25
              local.get 4
              f32.store offset=4
              local.get 25
              local.get 3
              f32.store
              local.get 27
              local.get 47
              i64.const 4294967296
              i64.or
              i64.store offset=8
              local.get 27
              local.get 49
              local.get 27
              i64.load32_u offset=4
              i64.const 32
              i64.shl
              i64.or
              i64.const 1
              i64.or
              i64.store
              i32.const 2
              br 3 (;@2;)
            end
            local.get 26
            local.get 37
            f32x4.extract_lane 2
            local.get 37
            f32x4.extract_lane 3
            f32.add
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.tee 3
            f32.store offset=12
            local.get 26
            local.get 3
            f32.store offset=8
            local.get 26
            local.get 37
            f32x4.extract_lane 0
            local.get 37
            f32x4.extract_lane 1
            f32.add
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.tee 3
            f32.store offset=4
            local.get 26
            local.get 3
            f32.store
            local.get 25
            local.get 38
            f32x4.extract_lane 2
            local.get 38
            f32x4.extract_lane 3
            f32.add
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.tee 3
            f32.store offset=12
            local.get 25
            local.get 3
            f32.store offset=8
            local.get 25
            local.get 38
            f32x4.extract_lane 0
            local.get 38
            f32x4.extract_lane 1
            f32.add
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.tee 3
            f32.store offset=4
            local.get 25
            local.get 3
            f32.store
            local.get 27
            v128.const i32x4 0x00000000 0x00000000 0x00000001 0x00000000
            local.get 49
            i64x2.replace_lane 0
            v128.const i32x4 0x00000000 0x00000001 0x00000000 0x00000000
            local.get 51
            i64x2.replace_lane 1
            v128.or
            local.get 45
            v128.or
            v128.store
            i32.const 2
            br 2 (;@2;)
          end
          local.get 43
          f32x4.extract_lane 1
          local.tee 10
          local.get 46
          f32x4.extract_lane 1
          local.tee 4
          f32.mul
          local.get 43
          f32x4.extract_lane 2
          local.tee 11
          local.get 46
          f32x4.extract_lane 0
          local.tee 3
          f32.mul
          f32.sub
          local.get 3
          local.get 36
          f32x4.extract_lane 2
          local.tee 12
          f32.mul
          local.get 4
          local.get 36
          f32x4.extract_lane 1
          local.tee 6
          f32.mul
          f32.sub
          local.tee 13
          f32.div
          local.set 14
          local.get 43
          f32x4.extract_lane 0
          local.tee 7
          local.get 44
          f32x4.extract_lane 3
          local.tee 4
          f32.mul
          local.get 43
          f32x4.extract_lane 3
          local.tee 8
          local.get 44
          f32x4.extract_lane 0
          local.tee 3
          f32.mul
          f32.sub
          local.get 3
          local.get 36
          f32x4.extract_lane 3
          local.tee 5
          f32.mul
          local.get 4
          local.get 36
          f32x4.extract_lane 0
          local.tee 3
          f32.mul
          f32.sub
          local.tee 9
          f32.div
          local.set 4
          local.get 11
          local.get 6
          f32.mul
          local.get 10
          local.get 12
          f32.mul
          f32.sub
          local.get 13
          f32.div
          local.set 15
          local.get 8
          local.get 3
          f32.mul
          local.get 7
          local.get 5
          f32.mul
          f32.sub
          local.get 9
          f32.div
          local.set 3
          local.get 13
          f32.abs
          local.set 16
          local.get 9
          f32.abs
          local.set 17
          local.get 38
          f32x4.extract_lane 3
          local.set 18
          local.get 38
          f32x4.extract_lane 0
          local.tee 6
          local.get 38
          f32x4.extract_lane 1
          local.tee 9
          f32.add
          local.set 10
          local.get 6
          local.get 38
          f32x4.extract_lane 2
          local.tee 20
          f32.add
          local.set 21
          local.get 37
          f32x4.extract_lane 3
          local.set 19
          local.get 37
          f32x4.extract_lane 0
          local.tee 7
          local.get 37
          f32x4.extract_lane 1
          local.tee 8
          f32.add
          local.set 5
          local.get 7
          local.get 37
          f32x4.extract_lane 2
          local.tee 22
          f32.add
          local.set 23
          block  ;; label = @4
            local.get 40
            f32x4.extract_lane 0
            f32.const -0x1.47ae14p-7 (;=-0.01;)
            f32.lt
            if  ;; label = @5
              local.get 4
              local.set 11
              local.get 3
              local.set 12
              local.get 17
              f32.const 0x1.12e0bep-30 (;=1e-09;)
              f32.gt
              br_if 1 (;@4;)
            end
            local.get 30
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 21
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              local.set 11
              local.get 23
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              local.set 12
              br 1 (;@4;)
            end
            local.get 15
            local.get 7
            local.get 42
            f32x4.extract_lane 0
            f32.const -0x1.47ae14p-7 (;=-0.01;)
            f32.lt
            local.get 16
            f32.const 0x1.12e0bep-30 (;=1e-09;)
            f32.gt
            i32.and
            local.tee 30
            select
            local.set 12
            local.get 14
            local.get 6
            local.get 30
            select
            local.set 11
            local.get 30
            br_if 0 (;@4;)
            local.get 33
            i32.const 1
            i32.xor
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            local.get 10
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.set 11
            local.get 5
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.set 12
          end
          local.get 9
          local.get 18
          f32.add
          local.set 24
          local.get 8
          local.get 19
          f32.add
          local.set 13
          block  ;; label = @4
            local.get 40
            f32x4.extract_lane 1
            f32.const -0x1.47ae14p-7 (;=-0.01;)
            f32.lt
            if  ;; label = @5
              local.get 4
              local.set 6
              local.get 3
              local.set 7
              local.get 17
              f32.const 0x1.12e0bep-30 (;=1e-09;)
              f32.gt
              br_if 1 (;@4;)
            end
            local.get 28
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 24
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              local.set 6
              local.get 13
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              local.set 7
              br 1 (;@4;)
            end
            local.get 15
            local.get 8
            local.get 42
            f32x4.extract_lane 1
            f32.const -0x1.47ae14p-7 (;=-0.01;)
            f32.lt
            local.get 16
            f32.const 0x1.12e0bep-30 (;=1e-09;)
            f32.gt
            i32.and
            local.tee 28
            select
            local.set 7
            local.get 14
            local.get 9
            local.get 28
            select
            local.set 6
            local.get 28
            br_if 0 (;@4;)
            local.get 34
            i32.const 1
            i32.xor
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            local.get 10
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.set 6
            local.get 5
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.set 7
          end
          local.get 20
          local.get 18
          f32.add
          local.set 9
          local.get 22
          local.get 19
          f32.add
          local.set 10
          block  ;; label = @4
            local.get 40
            f32x4.extract_lane 2
            f32.const -0x1.47ae14p-7 (;=-0.01;)
            f32.lt
            if  ;; label = @5
              local.get 4
              local.set 8
              local.get 3
              local.set 5
              local.get 17
              f32.const 0x1.12e0bep-30 (;=1e-09;)
              f32.gt
              br_if 1 (;@4;)
            end
            local.get 31
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 21
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              local.set 8
              local.get 23
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              local.set 5
              br 1 (;@4;)
            end
            local.get 15
            local.get 22
            local.get 42
            f32x4.extract_lane 2
            f32.const -0x1.47ae14p-7 (;=-0.01;)
            f32.lt
            local.get 16
            f32.const 0x1.12e0bep-30 (;=1e-09;)
            f32.gt
            i32.and
            local.tee 28
            select
            local.set 5
            local.get 14
            local.get 20
            local.get 28
            select
            local.set 8
            local.get 28
            br_if 0 (;@4;)
            local.get 1
            i32.const 1
            i32.xor
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            local.get 9
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.set 8
            local.get 10
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.set 5
          end
          local.get 51
          i64.const 32
          i64.shr_u
          local.set 47
          local.get 48
          i64.const 32
          i64.shr_u
          local.set 48
          block  ;; label = @4
            local.get 40
            f32x4.extract_lane 3
            f32.const -0x1.47ae14p-7 (;=-0.01;)
            f32.lt
            local.get 17
            f32.const 0x1.12e0bep-30 (;=1e-09;)
            f32.gt
            i32.and
            br_if 0 (;@4;)
            local.get 32
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 24
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              local.set 4
              local.get 13
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              local.set 3
              br 1 (;@4;)
            end
            local.get 15
            local.get 19
            local.get 42
            f32x4.extract_lane 3
            f32.const -0x1.47ae14p-7 (;=-0.01;)
            f32.lt
            local.get 16
            f32.const 0x1.12e0bep-30 (;=1e-09;)
            f32.gt
            i32.and
            local.tee 1
            select
            local.set 3
            local.get 14
            local.get 18
            local.get 1
            select
            local.set 4
            local.get 1
            br_if 0 (;@4;)
            local.get 0
            i32.const 1
            i32.xor
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            local.get 9
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.set 4
            local.get 10
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.set 3
          end
          local.get 27
          local.get 49
          i64.const 0
          local.get 41
          i32x4.extract_lane 0
          i32.const 1
          i32.and
          local.tee 28
          select
          local.get 47
          i64.const 0
          local.get 41
          i32x4.extract_lane 2
          i32.const 1
          i32.and
          local.tee 0
          select
          i64.or
          local.get 50
          i64.const 0
          local.get 0
          select
          local.get 48
          i64.const 0
          local.get 41
          i32x4.extract_lane 3
          i32.const 1
          i32.and
          local.tee 1
          select
          i64.or
          local.get 47
          i64.or
          i64.const 32
          i64.shl
          i64.or
          local.get 50
          i64.or
          i64.store offset=8
          local.get 27
          local.get 50
          i64.const 0
          local.get 28
          select
          local.get 48
          i64.const 0
          local.get 41
          i32x4.extract_lane 1
          i32.const 1
          i32.and
          local.tee 0
          select
          i64.or
          local.get 47
          i64.const 0
          local.get 1
          select
          local.get 49
          i64.const 0
          local.get 0
          select
          i64.or
          local.get 48
          i64.or
          i64.const 32
          i64.shl
          i64.or
          local.get 49
          i64.or
          i64.store
          local.get 26
          local.get 3
          f32.store offset=12
          local.get 26
          local.get 5
          f32.store offset=8
          local.get 26
          local.get 7
          f32.store offset=4
          local.get 26
          local.get 12
          f32.store
          local.get 25
          local.get 4
          f32.store offset=12
          local.get 25
          local.get 8
          f32.store offset=8
          local.get 25
          local.get 6
          f32.store offset=4
          local.get 25
          local.get 11
          f32.store
          i32.const 3
          br 1 (;@2;)
        end
        local.get 27
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store
        i32.const 4
      end
      local.set 0
      local.get 2
      local.get 26
      local.get 25
      local.get 27
      call $fn_3794
    end
    local.get 27
    i32.const 48
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6394
  ;; Public source: GrQuadUtils::TessellationHelper::OutsetRequest::reset(GrQuadUtils::TessellationHelper::EdgeVectors const&, GrQuad::Type, skvx::Vec<4, float> const&) | src/gpu/ganesh/geometry/GrQuadUtils.cpp | match: exact
  (func $fn_6394 (type 6) (param i32 i32 i32 i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    local.get 0
    local.get 3
    v128.load
    v128.store
    local.get 2
    i32.const 1
    i32.le_s
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store8 offset=17
      local.get 3
      f32.load offset=8
      local.set 4
      local.get 3
      f32.load offset=4
      local.set 5
      local.get 0
      block (result i32)  ;; label = @2
        local.get 3
        f32.load
        local.get 3
        f32.load offset=12
        f32.add
        local.tee 6
        f32.const 0x0p+0 (;=0;)
        f32.gt
        if  ;; label = @3
          i32.const 1
          local.get 1
          f32.load offset=68
          f32.const 0x1p+0 (;=1;)
          local.get 6
          f32.div
          f32.gt
          br_if 1 (;@2;)
          drop
        end
        i32.const 0
        local.get 5
        local.get 4
        f32.add
        local.tee 4
        f32.const 0x0p+0 (;=0;)
        f32.gt
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 1
        f32.load offset=64
        f32.const 0x1p+0 (;=1;)
        local.get 4
        f32.div
        f32.gt
      end
      i32.store8 offset=16
      return
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        f32.load offset=64
        local.tee 16
        f32.const 0x1.9p+6 (;=100;)
        f32.ge
        br_if 0 (;@2;)
        local.get 1
        f32.load offset=68
        local.tee 7
        f32.const 0x1.9p+6 (;=100;)
        f32.ge
        br_if 0 (;@2;)
        local.get 1
        f32.load offset=72
        local.tee 8
        f32.const 0x1.9p+6 (;=100;)
        f32.ge
        br_if 0 (;@2;)
        local.get 1
        f32.load offset=76
        local.tee 17
        f32.const 0x1.9p+6 (;=100;)
        f32.ge
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 257
      i32.store16 offset=16
      return
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        f32.load offset=80
        local.tee 9
        f32.abs
        f32.const 0x1.ccccccp-1 (;=0.9;)
        f32.ge
        br_if 0 (;@2;)
        local.get 1
        f32.load offset=84
        local.tee 13
        f32.abs
        f32.const 0x1.ccccccp-1 (;=0.9;)
        f32.ge
        br_if 0 (;@2;)
        local.get 1
        f32.load offset=88
        local.tee 5
        f32.abs
        f32.const 0x1.ccccccp-1 (;=0.9;)
        f32.ge
        br_if 0 (;@2;)
        local.get 1
        f32.load offset=92
        local.tee 6
        f32.abs
        f32.const 0x1.ccccccp-1 (;=0.9;)
        f32.ge
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 257
      i32.store16 offset=16
      return
    end
    local.get 1
    f32.load offset=104
    local.tee 4
    local.get 5
    f32.neg
    f32.mul
    local.tee 10
    local.get 1
    f32.load offset=108
    local.tee 5
    local.get 6
    f32.neg
    f32.mul
    local.tee 18
    f32.add
    local.get 3
    f32.load offset=12
    local.tee 6
    f32.mul
    local.get 3
    f32.load offset=8
    local.tee 11
    local.get 4
    f32.mul
    f32.add
    local.get 3
    f32.load offset=4
    local.tee 12
    local.get 5
    f32.mul
    f32.add
    local.set 14
    local.get 1
    f32.load offset=96
    local.tee 15
    local.get 9
    f32.neg
    f32.mul
    local.tee 19
    local.get 10
    f32.add
    local.get 11
    f32.mul
    local.get 3
    f32.load
    local.tee 9
    local.get 15
    f32.mul
    f32.add
    local.get 6
    local.get 4
    f32.mul
    f32.add
    local.set 4
    local.get 12
    local.get 1
    f32.load offset=100
    local.tee 10
    local.get 13
    f32.neg
    f32.mul
    local.tee 13
    local.get 18
    f32.add
    f32.mul
    local.get 6
    local.get 5
    f32.mul
    f32.add
    local.get 9
    local.get 10
    f32.mul
    f32.add
    local.set 5
    f32.const 0x1.99999ap-4 (;=0.1;)
    f32.const 0x1p+0 (;=1;)
    local.get 17
    f32.div
    f32.sub
    local.set 6
    f32.const 0x1.99999ap-4 (;=0.1;)
    f32.const 0x1p+0 (;=1;)
    local.get 8
    f32.div
    f32.sub
    local.set 8
    f32.const 0x1.99999ap-4 (;=0.1;)
    f32.const 0x1p+0 (;=1;)
    local.get 7
    f32.div
    f32.sub
    local.set 7
    i32.const 1
    local.set 1
    local.get 0
    block (result i32)  ;; label = @1
      i32.const 1
      local.get 19
      local.get 13
      f32.add
      local.get 9
      f32.mul
      local.get 12
      local.get 10
      f32.mul
      f32.add
      local.get 11
      local.get 15
      f32.mul
      f32.add
      local.tee 11
      f32.const 0x1.99999ap-4 (;=0.1;)
      f32.const 0x1p+0 (;=1;)
      local.get 16
      f32.div
      f32.sub
      local.tee 12
      f32.lt
      br_if 0 (;@1;)
      drop
      i32.const 1
      local.get 5
      local.get 7
      f32.lt
      br_if 0 (;@1;)
      drop
      local.get 4
      local.get 8
      f32.lt
      local.get 6
      local.get 14
      f32.gt
      i32.or
    end
    i32.store8 offset=17
    block  ;; label = @1
      local.get 11
      local.get 12
      f32.neg
      f32.gt
      br_if 0 (;@1;)
      local.get 5
      local.get 7
      f32.neg
      f32.gt
      br_if 0 (;@1;)
      local.get 4
      local.get 8
      f32.neg
      f32.gt
      local.get 14
      local.get 6
      f32.neg
      f32.gt
      i32.or
      local.set 1
    end
    local.get 0
    local.get 1
    i32.store8 offset=16)
  ;; Function 6395
  ;; Public source: GrQuadUtils::TessellationHelper::reset(GrQuad const&, GrQuad const*) | src/gpu/ganesh/geometry/GrQuadUtils.cpp | match: exact
  (func $fn_6395 (type 4) (param i32 i32 i32)
    (local i32 i32)
    local.get 0
    local.get 1
    i32.load offset=48
    local.tee 3
    i32.store offset=224
    local.get 0
    block (result i32)  ;; label = @1
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store16 offset=321 align=1
        local.get 0
        i32.const 0
        i32.store offset=228
        local.get 0
        local.get 1
        v128.load align=4
        v128.store align=4
        local.get 0
        local.get 1
        v128.load offset=16 align=4
        v128.store offset=16 align=4
        local.get 0
        local.get 1
        v128.load offset=32 align=4
        v128.store offset=32 align=4
        i32.const 0
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=48
      local.set 4
      local.get 0
      i32.const 0
      i32.store16 offset=321 align=1
      local.get 0
      local.get 4
      i32.store offset=228
      local.get 0
      local.get 1
      v128.load align=4
      v128.store align=4
      local.get 0
      local.get 1
      v128.load offset=16 align=4
      v128.store offset=16 align=4
      local.get 0
      local.get 1
      v128.load offset=32 align=4
      v128.store offset=32 align=4
      local.get 0
      local.get 2
      v128.load align=4
      v128.store offset=48 align=4
      local.get 0
      local.get 2
      v128.load offset=16 align=4
      v128.store offset=64 align=4
      local.get 0
      local.get 2
      v128.load offset=32 align=4
      v128.store offset=80 align=4
      i32.const 3
      i32.const 2
      local.get 2
      i32.load offset=48
      i32.const 3
      i32.eq
      select
    end
    i32.store offset=96
    local.get 0
    i32.const 112
    i32.add
    local.get 0
    local.get 0
    i32.const 16
    i32.add
    local.get 0
    i32.const 32
    i32.add
    local.get 3
    call $fn_6396
    local.get 0
    i32.const 1
    i32.store8 offset=320)
  ;; Function 6396
  ;; Public source: GrQuadUtils::TessellationHelper::EdgeVectors::reset(skvx::Vec<4, float> const&, skvx::Vec<4, float> const&, skvx::Vec<4, float> const&, GrQuad::Type) | src/gpu/ganesh/geometry/GrQuadUtils.cpp | match: exact
  (func $fn_6396 (type 9) (param i32 i32 i32 i32 i32)
    (local v128 v128 v128 f32 f32 f32 f32 f32 f32 f32)
    block  ;; label = @1
      local.get 4
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 0
        v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
        local.get 3
        v128.load
        f32x4.div
        local.tee 6
        local.get 1
        v128.load
        f32x4.mul
        local.tee 5
        v128.store
        local.get 0
        local.get 6
        local.get 2
        v128.load
        f32x4.mul
        local.tee 6
        v128.store offset=16
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      v128.load
      v128.store
      local.get 0
      local.get 2
      v128.load
      v128.store offset=16
      local.get 0
      v128.load
      local.set 5
      local.get 0
      v128.load offset=16
      local.set 6
    end
    local.get 0
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 5
    local.get 5
    local.get 5
    i8x16.shuffle 8 9 10 11 0 1 2 3 12 13 14 15 4 5 6 7
    f32x4.sub
    local.tee 5
    local.get 5
    f32x4.mul
    local.get 6
    local.get 6
    local.get 5
    i8x16.shuffle 8 9 10 11 0 1 2 3 12 13 14 15 4 5 6 7
    f32x4.sub
    local.tee 6
    local.get 6
    f32x4.mul
    f32x4.add
    f32x4.sqrt
    f32x4.div
    local.tee 7
    local.get 5
    i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 8 9 10 11
    v128.store offset=64
    local.get 0
    local.get 6
    local.get 7
    f32x4.mul
    local.tee 6
    local.get 5
    i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 8 9 10 11
    v128.store offset=48
    local.get 0
    local.get 5
    local.get 7
    f32x4.mul
    local.tee 5
    local.get 5
    i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 8 9 10 11
    v128.store offset=32
    block (result f32)  ;; label = @1
      local.get 4
      i32.const 1
      i32.le_s
      if  ;; label = @2
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=80
        f32.const 0x1p+0 (;=1;)
        local.set 8
        f32.const 0x1p+0 (;=1;)
        local.set 9
        f32.const 0x1p+0 (;=1;)
        local.set 10
        f32.const 0x1p+0 (;=1;)
        br 1 (;@1;)
      end
      local.get 0
      local.get 5
      f32x4.extract_lane 2
      local.tee 8
      local.get 5
      f32x4.extract_lane 3
      local.tee 9
      f32.mul
      local.get 6
      f32x4.extract_lane 2
      local.tee 10
      local.get 6
      f32x4.extract_lane 3
      local.tee 11
      f32.mul
      f32.add
      local.tee 12
      f32.store offset=92
      local.get 0
      local.get 5
      f32x4.extract_lane 0
      local.tee 13
      local.get 8
      f32.mul
      local.get 6
      f32x4.extract_lane 0
      local.tee 14
      local.get 10
      f32.mul
      f32.add
      local.tee 8
      f32.store offset=88
      local.get 0
      local.get 5
      f32x4.extract_lane 1
      local.tee 10
      local.get 9
      f32.mul
      local.get 6
      f32x4.extract_lane 1
      local.tee 9
      local.get 11
      f32.mul
      f32.add
      local.tee 11
      f32.store offset=84
      local.get 0
      local.get 13
      local.get 10
      f32.mul
      local.get 14
      local.get 9
      f32.mul
      f32.add
      local.tee 13
      f32.store offset=80
      f32.const 0x1p+0 (;=1;)
      f32.const 0x1p+0 (;=1;)
      local.get 12
      local.get 12
      f32.mul
      f32.sub
      f32.sqrt
      f32.div
      local.set 10
      f32.const 0x1p+0 (;=1;)
      f32.const 0x1p+0 (;=1;)
      local.get 8
      local.get 8
      f32.mul
      f32.sub
      f32.sqrt
      f32.div
      local.set 9
      f32.const 0x1p+0 (;=1;)
      f32.const 0x1p+0 (;=1;)
      local.get 11
      local.get 11
      f32.mul
      f32.sub
      f32.sqrt
      f32.div
      local.set 8
      f32.const 0x1p+0 (;=1;)
      f32.const 0x1p+0 (;=1;)
      local.get 13
      local.get 13
      f32.mul
      f32.sub
      f32.sqrt
      f32.div
    end
    local.set 12
    local.get 0
    local.get 10
    f32.store offset=108
    local.get 0
    local.get 9
    f32.store offset=104
    local.get 0
    local.get 8
    f32.store offset=100
    local.get 0
    local.get 12
    f32.store offset=96)
  ;; Function 6397
  ;; Public source: barycentric_coords(float, float, float, float, float, float, skvx::Vec<4, float> const&, skvx::Vec<4, float> const&, skvx::Vec<4, float>*, skvx::Vec<4, float>*, skvx::Vec<4, float>*) | src/gpu/ganesh/geometry/GrQuadUtils.cpp | match: exact
  (func $fn_6397 (type 255) (param f32 f32 f32 f32 f32 f32 i32 i32 i32 i32 i32) (result i32)
    (local v128 v128 v128 v128 v128 v128 v128 f32 f32 f32 f32 i32)
    local.get 5
    local.get 3
    local.get 1
    local.get 1
    local.get 3
    f32.lt
    select
    local.tee 19
    local.get 5
    local.get 19
    f32.gt
    select
    local.get 5
    local.get 3
    local.get 1
    local.get 1
    local.get 3
    f32.gt
    select
    local.tee 19
    local.get 5
    local.get 19
    f32.lt
    select
    f32.sub
    local.set 20
    f32.const 0x1p+0 (;=1;)
    local.set 19
    block  ;; label = @1
      local.get 4
      local.get 2
      local.get 0
      local.get 0
      local.get 2
      f32.lt
      select
      local.tee 18
      local.get 4
      local.get 18
      f32.gt
      select
      local.get 4
      local.get 2
      local.get 0
      local.get 0
      local.get 2
      f32.gt
      select
      local.tee 18
      local.get 4
      local.get 18
      f32.lt
      select
      f32.sub
      local.tee 18
      f32.const 0x1.312dp+23 (;=1e+07;)
      f32.gt
      i32.eqz
      if  ;; label = @2
        f32.const 0x1p+0 (;=1;)
        local.set 18
        br 1 (;@1;)
      end
      local.get 4
      f32.const 0x1.312dp+23 (;=1e+07;)
      local.get 18
      f32.div
      local.tee 18
      f32.mul
      local.set 4
      local.get 2
      local.get 18
      f32.mul
      local.set 2
      local.get 0
      local.get 18
      f32.mul
      local.set 0
    end
    local.get 20
    f32.const 0x1.312dp+23 (;=1e+07;)
    f32.gt
    if  ;; label = @1
      local.get 5
      f32.const 0x1.312dp+23 (;=1e+07;)
      local.get 20
      f32.div
      local.tee 19
      f32.mul
      local.set 5
      local.get 3
      local.get 19
      f32.mul
      local.set 3
      local.get 1
      local.get 19
      f32.mul
      local.set 1
    end
    local.get 5
    f32x4.splat
    local.get 4
    f32x4.replace_lane 1
    local.get 1
    f32x4.splat
    local.get 0
    f32x4.replace_lane 1
    local.tee 12
    f32x4.sub
    local.tee 11
    f32x4.extract_lane 1
    local.tee 4
    local.get 4
    f32.mul
    local.get 11
    f32x4.extract_lane 0
    local.tee 5
    local.get 5
    f32.mul
    f32.add
    local.tee 20
    local.get 3
    f32x4.splat
    local.get 2
    f32x4.replace_lane 1
    local.get 12
    f32x4.sub
    local.tee 13
    f32x4.extract_lane 1
    local.tee 2
    local.get 2
    f32.mul
    local.get 13
    f32x4.extract_lane 0
    local.tee 3
    local.get 3
    f32.mul
    f32.add
    local.tee 21
    f32.mul
    local.get 4
    local.get 2
    f32.mul
    local.get 5
    local.get 3
    f32.mul
    f32.add
    local.tee 2
    local.get 2
    f32.mul
    f32.sub
    local.tee 3
    f32.abs
    f32.const 0x1p-5 (;=0.03125;)
    f32.le
    local.tee 22
    i32.eqz
    if  ;; label = @1
      local.get 8
      f32.const 0x1p+0 (;=1;)
      local.get 3
      f32.div
      f32x4.splat
      local.tee 15
      local.get 21
      f32x4.splat
      local.get 11
      local.get 11
      i8x16.shuffle 4 5 6 7 0 1 2 3 4 5 6 7 0 1 2 3
      local.get 18
      f32x4.splat
      local.get 19
      f32x4.replace_lane 1
      local.get 11
      i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
      local.get 6
      v128.load
      local.tee 14
      local.get 7
      v128.load
      local.tee 16
      i8x16.shuffle 4 5 6 7 16 17 18 19 12 13 14 15 24 25 26 27
      f32x4.mul
      local.get 0
      f32x4.splat
      local.get 1
      f32x4.replace_lane 1
      local.get 11
      i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
      f32x4.sub
      local.tee 17
      f32x4.mul
      local.get 11
      local.get 11
      i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
      local.get 19
      f32x4.splat
      local.get 18
      f32x4.replace_lane 1
      local.get 11
      i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
      local.get 16
      local.get 14
      i8x16.shuffle 4 5 6 7 16 17 18 19 12 13 14 15 24 25 26 27
      f32x4.mul
      local.get 12
      local.get 11
      i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
      f32x4.sub
      local.tee 11
      f32x4.mul
      f32x4.add
      local.tee 12
      f32x4.mul
      local.get 2
      f32x4.splat
      local.tee 14
      local.get 13
      local.get 11
      i8x16.shuffle 4 5 6 7 0 1 2 3 4 5 6 7 0 1 2 3
      local.get 17
      f32x4.mul
      local.get 13
      local.get 11
      i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
      local.get 11
      f32x4.mul
      f32x4.add
      local.tee 11
      f32x4.mul
      f32x4.sub
      f32x4.mul
      local.get 11
      i8x16.shuffle 4 5 6 7 0 1 2 3 12 13 14 15 8 9 10 11
      v128.store
      local.get 9
      local.get 15
      local.get 20
      f32x4.splat
      local.get 11
      f32x4.mul
      local.get 14
      local.get 12
      f32x4.mul
      f32x4.sub
      f32x4.mul
      local.get 11
      i8x16.shuffle 4 5 6 7 0 1 2 3 12 13 14 15 8 9 10 11
      local.tee 11
      v128.store
      local.get 10
      v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
      local.get 8
      v128.load align=4
      f32x4.sub
      local.get 11
      f32x4.sub
      v128.store
    end
    local.get 22
    i32.eqz)
  ;; Function 6398
  ;; Public source: GrQuadUtils::ClipToW0(DrawQuad*, DrawQuad*) | src/gpu/ganesh/geometry/GrQuadUtils.cpp | match: exact
  (func $fn_6398 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    local.get 0
    i32.load offset=48
    i32.const 3
    i32.lt_s
    if  ;; label = @1
      i32.const 1
      return
    end
    i32.const 1
    local.set 5
    local.get 0
    v128.load offset=32 align=4
    local.tee 69
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i8x16.shuffle 0 1 2 3 12 13 14 15 4 5 6 7 8 9 10 11
    local.tee 70
    v128.const i32x4 0x38800000 0x38800000 0x38800000 0x38800000
    f32x4.ge
    local.tee 64
    i32x4.extract_lane 3
    local.set 27
    block  ;; label = @1
      block  ;; label = @2
        local.get 64
        i32x4.extract_lane 0
        local.tee 37
        local.get 64
        i32x4.extract_lane 2
        local.tee 38
        i32.and
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 27
          local.get 64
          i32x4.extract_lane 1
          i32.and
          i32.const 1
          i32.and
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 64
        v128.any_true
        br_if 0 (;@2;)
        i32.const 0
        return
      end
      i64.const 4294967295
      i64.const 0
      local.get 27
      i32.const 1
      i32.and
      local.tee 11
      select
      local.set 106
      v128.const i32x4 0x38800000 0x38800000 0x38800000 0x38800000
      local.get 70
      f32x4.sub
      local.get 69
      local.get 64
      i8x16.shuffle 4 5 6 7 8 9 10 11 12 13 14 15 0 1 2 3
      local.get 69
      local.get 64
      i8x16.shuffle 0 1 2 3 12 13 14 15 4 5 6 7 8 9 10 11
      f32x4.sub
      f32x4.div
      local.tee 65
      local.get 0
      v128.load offset=56 align=4
      local.tee 66
      f32x4.mul
      v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
      local.get 65
      f32x4.sub
      local.tee 68
      local.get 0
      f32.load offset=52
      local.tee 79
      f32x4.splat
      local.get 66
      i8x16.shuffle 0 1 2 3 24 25 26 27 16 17 18 19 0 1 2 3
      local.get 0
      v128.load64_zero offset=72 align=4
      local.tee 69
      i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 11 20 21 22 23
      f32x4.mul
      f32x4.add
      local.set 71
      local.get 65
      local.get 0
      v128.load offset=4 align=4
      local.tee 67
      f32x4.mul
      local.get 68
      local.get 0
      f32.load
      local.tee 80
      f32x4.splat
      local.get 67
      i8x16.shuffle 0 1 2 3 24 25 26 27 16 17 18 19 0 1 2 3
      local.get 0
      v128.load64_zero offset=20 align=4
      local.tee 73
      i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 11 20 21 22 23
      f32x4.mul
      f32x4.add
      local.set 72
      local.get 65
      f32x4.extract_lane 1
      local.tee 74
      local.get 0
      f32.load offset=92
      local.tee 81
      f32.mul
      local.get 68
      f32x4.extract_lane 1
      local.tee 75
      local.get 0
      f32.load offset=96
      local.tee 82
      f32.mul
      f32.add
      local.set 94
      local.get 65
      f32x4.extract_lane 3
      local.tee 76
      local.get 0
      f32.load offset=84
      local.tee 83
      f32.mul
      local.get 68
      f32x4.extract_lane 3
      local.tee 77
      local.get 81
      f32.mul
      f32.add
      local.set 95
      local.get 68
      f32x4.extract_lane 2
      local.tee 78
      local.get 0
      f32.load offset=88
      local.tee 84
      f32.mul
      local.get 65
      f32x4.extract_lane 2
      local.tee 85
      local.get 82
      f32.mul
      f32.add
      local.set 96
      local.get 68
      f32x4.extract_lane 0
      local.tee 86
      local.get 83
      f32.mul
      local.get 65
      f32x4.extract_lane 0
      local.tee 87
      local.get 84
      f32.mul
      f32.add
      local.set 97
      local.get 74
      local.get 0
      f32.load offset=76
      local.tee 90
      f32.mul
      local.get 75
      local.get 0
      f32.load offset=80
      local.tee 88
      f32.mul
      f32.add
      local.set 98
      local.get 78
      local.get 0
      f32.load offset=72
      local.tee 91
      f32.mul
      local.get 85
      local.get 88
      f32.mul
      f32.add
      local.set 99
      local.get 86
      local.get 66
      f32x4.extract_lane 3
      local.tee 105
      f32.mul
      local.get 87
      local.get 91
      f32.mul
      f32.add
      local.set 100
      local.get 76
      local.get 79
      f32.mul
      local.get 77
      local.get 66
      f32x4.extract_lane 1
      f32.mul
      f32.add
      local.set 101
      local.get 74
      local.get 0
      f32.load offset=24
      local.tee 92
      f32.mul
      local.get 75
      local.get 0
      f32.load offset=28
      local.tee 89
      f32.mul
      f32.add
      local.set 102
      local.get 78
      local.get 0
      f32.load offset=20
      local.tee 93
      f32.mul
      local.get 85
      local.get 89
      f32.mul
      f32.add
      local.set 103
      local.get 86
      local.get 67
      f32x4.extract_lane 3
      local.tee 85
      f32.mul
      local.get 87
      local.get 93
      f32.mul
      f32.add
      local.set 104
      local.get 76
      local.get 80
      f32.mul
      local.get 77
      local.get 67
      f32x4.extract_lane 1
      f32.mul
      f32.add
      local.set 74
      i32.const 2
      local.get 0
      i32.load offset=100
      local.tee 28
      local.get 28
      i32.const 2
      i32.le_s
      select
      local.set 51
      local.get 81
      i32.reinterpret_f32
      local.set 52
      local.get 83
      i32.reinterpret_f32
      local.set 53
      local.get 82
      i32.reinterpret_f32
      local.set 54
      local.get 84
      i32.reinterpret_f32
      local.set 55
      local.get 90
      i32.reinterpret_f32
      local.set 56
      local.get 91
      i32.reinterpret_f32
      local.set 57
      local.get 88
      i32.reinterpret_f32
      local.set 58
      local.get 79
      i32.reinterpret_f32
      local.set 59
      local.get 92
      i32.reinterpret_f32
      local.set 60
      local.get 93
      i32.reinterpret_f32
      local.set 61
      local.get 89
      i32.reinterpret_f32
      local.set 62
      local.get 80
      i32.reinterpret_f32
      local.set 63
      local.get 70
      f32x4.extract_lane 3
      local.tee 75
      i32.reinterpret_f32
      local.set 12
      local.get 70
      f32x4.extract_lane 0
      local.tee 76
      i32.reinterpret_f32
      local.set 2
      local.get 70
      f32x4.extract_lane 1
      local.tee 77
      i32.reinterpret_f32
      local.set 3
      local.get 70
      f32x4.extract_lane 2
      local.tee 78
      i32.reinterpret_f32
      local.set 4
      v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
      local.get 64
      v128.andnot
      local.tee 65
      i32x4.extract_lane 2
      local.tee 14
      local.get 65
      i32x4.extract_lane 0
      local.tee 15
      i32.add
      local.get 65
      i32x4.extract_lane 3
      local.tee 16
      i32.add
      local.get 65
      i32x4.extract_lane 1
      local.tee 17
      i32.add
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 3
        i32.store offset=48
        local.get 0
        local.get 4
        i32.const 947912704
        local.get 38
        i32.const 1
        i32.and
        local.tee 6
        select
        i32.store offset=36 align=1
        local.get 0
        local.get 2
        i32.const 947912704
        local.get 37
        i32.const 1
        i32.and
        local.tee 7
        select
        i32.store offset=32 align=1
        local.get 0
        local.get 3
        i32.const 947912704
        local.get 64
        i32x4.extract_lane 1
        local.tee 39
        i32.const 1
        i32.and
        local.tee 9
        select
        i32.store offset=44 align=1
        local.get 0
        local.get 106
        i32.wrap_i64
        local.tee 13
        i32.const -1
        i32.xor
        local.tee 18
        i32.const 947912704
        i32.and
        local.get 12
        local.get 13
        i32.and
        i32.or
        i32.store offset=40 align=1
        local.get 0
        local.get 58
        local.get 27
        local.get 38
        i32.or
        i32.const -1
        i32.xor
        i32.const 1
        i32.and
        local.tee 2
        i32.const -1
        i32.xor
        local.tee 4
        local.get 98
        i32.reinterpret_f32
        local.tee 40
        local.get 99
        i32.reinterpret_f32
        local.tee 41
        local.get 11
        local.tee 1
        select
        i32.and
        local.get 71
        i32x4.extract_lane 3
        local.tee 42
        local.get 2
        i32.and
        i32.or
        local.get 9
        select
        i32.store offset=80 align=1
        local.get 0
        local.get 66
        i32x4.extract_lane 3
        local.get 100
        i32.reinterpret_f32
        local.tee 43
        local.get 42
        local.get 6
        select
        local.get 4
        i32.and
        local.get 2
        local.get 41
        i32.and
        i32.or
        local.get 7
        select
        i32.store offset=68 align=1
        local.get 0
        local.get 66
        i32x4.extract_lane 2
        local.get 71
        i32x4.extract_lane 1
        local.tee 44
        local.get 71
        i32x4.extract_lane 2
        local.tee 45
        local.get 1
        select
        local.get 4
        i32.and
        local.get 101
        i32.reinterpret_f32
        local.tee 46
        local.get 2
        i32.and
        i32.or
        local.get 9
        select
        i32.store offset=64 align=1
        local.get 0
        local.get 59
        local.get 71
        i32x4.extract_lane 0
        local.tee 47
        local.get 46
        local.get 6
        select
        local.get 4
        i32.and
        local.get 2
        local.get 45
        i32.and
        i32.or
        local.get 7
        select
        i32.store offset=52 align=1
        local.get 0
        local.get 62
        local.get 102
        i32.reinterpret_f32
        local.tee 48
        local.get 103
        i32.reinterpret_f32
        local.tee 49
        local.get 1
        select
        local.get 4
        i32.and
        local.get 72
        i32x4.extract_lane 3
        local.tee 50
        local.get 2
        i32.and
        i32.or
        local.get 9
        select
        i32.store offset=28 align=1
        local.get 0
        local.get 67
        i32x4.extract_lane 3
        local.get 104
        i32.reinterpret_f32
        local.tee 19
        local.get 50
        local.get 6
        select
        local.get 4
        i32.and
        local.get 2
        local.get 49
        i32.and
        i32.or
        local.get 7
        select
        i32.store offset=16 align=1
        local.get 0
        local.get 67
        i32x4.extract_lane 2
        local.get 72
        i32x4.extract_lane 1
        local.tee 20
        local.get 72
        i32x4.extract_lane 2
        local.tee 10
        local.get 1
        select
        local.get 4
        i32.and
        local.get 74
        i32.reinterpret_f32
        local.tee 5
        local.get 2
        i32.and
        i32.or
        local.get 9
        select
        i32.store offset=12 align=1
        local.get 0
        local.get 63
        local.get 72
        i32x4.extract_lane 0
        local.tee 1
        local.get 5
        local.get 6
        select
        local.get 4
        i32.and
        local.get 2
        local.get 10
        i32.and
        i32.or
        local.get 7
        select
        i32.store align=1
        local.get 0
        local.get 57
        local.get 37
        local.get 39
        i32.or
        i32.const -1
        i32.xor
        i32.const 1
        i32.and
        local.tee 3
        i32.const -1
        i32.xor
        local.tee 8
        local.get 41
        local.get 43
        local.get 9
        select
        i32.and
        local.get 3
        local.get 40
        i32.and
        i32.or
        local.get 6
        select
        i32.store offset=72 align=1
        local.get 0
        local.get 66
        i32x4.extract_lane 0
        local.get 45
        local.get 47
        local.get 9
        select
        local.get 8
        i32.and
        local.get 3
        local.get 44
        i32.and
        i32.or
        local.get 6
        select
        i32.store offset=56 align=1
        local.get 0
        local.get 61
        local.get 49
        local.get 19
        local.get 9
        select
        local.get 8
        i32.and
        local.get 3
        local.get 48
        i32.and
        i32.or
        local.get 6
        select
        i32.store offset=20 align=1
        local.get 0
        local.get 67
        i32x4.extract_lane 0
        local.get 10
        local.get 1
        local.get 9
        select
        local.get 8
        i32.and
        local.get 3
        local.get 20
        i32.and
        i32.or
        local.get 6
        select
        i32.store offset=4 align=1
        local.get 0
        local.get 42
        local.get 40
        local.get 7
        select
        local.get 8
        i32.and
        local.get 3
        local.get 43
        i32.and
        i32.or
        local.get 18
        i32.and
        local.get 13
        local.get 56
        i32.and
        i32.or
        i32.store offset=76 align=1
        local.get 0
        local.get 46
        local.get 44
        local.get 7
        select
        local.get 8
        i32.and
        local.get 3
        local.get 47
        i32.and
        i32.or
        local.get 18
        i32.and
        local.get 66
        i32x4.extract_lane 1
        local.get 13
        i32.and
        i32.or
        i32.store offset=60 align=1
        local.get 0
        local.get 50
        local.get 48
        local.get 7
        select
        local.get 8
        i32.and
        local.get 3
        local.get 19
        i32.and
        i32.or
        local.get 18
        i32.and
        local.get 13
        local.get 60
        i32.and
        i32.or
        i32.store offset=24 align=1
        local.get 0
        local.get 5
        local.get 20
        local.get 7
        select
        local.get 8
        i32.and
        local.get 1
        local.get 3
        i32.and
        i32.or
        local.get 18
        i32.and
        local.get 67
        i32x4.extract_lane 1
        local.get 13
        i32.and
        i32.or
        i32.store offset=8 align=1
        block  ;; label = @3
          local.get 28
          i32.const 3
          i32.eq
          if  ;; label = @4
            local.get 0
            local.get 54
            local.get 94
            i32.reinterpret_f32
            local.tee 19
            local.get 96
            i32.reinterpret_f32
            local.tee 20
            local.get 11
            select
            local.get 4
            i32.and
            local.get 95
            i32.reinterpret_f32
            local.tee 10
            local.get 2
            i32.and
            i32.or
            local.get 39
            i32.const 1
            i32.and
            local.tee 1
            select
            i32.store offset=96 align=1
            local.get 0
            local.get 55
            local.get 20
            local.get 97
            i32.reinterpret_f32
            local.tee 5
            local.get 1
            select
            local.get 8
            i32.and
            local.get 3
            local.get 19
            i32.and
            i32.or
            local.get 6
            local.tee 1
            select
            i32.store offset=88 align=1
            local.get 0
            local.get 53
            local.get 5
            local.get 10
            local.get 1
            select
            local.get 4
            i32.and
            local.get 2
            local.get 20
            i32.and
            i32.or
            local.get 7
            local.tee 1
            select
            i32.store offset=84 align=1
            local.get 0
            local.get 10
            local.get 19
            local.get 1
            select
            local.get 8
            i32.and
            local.get 3
            local.get 5
            i32.and
            i32.or
            local.get 18
            i32.and
            local.get 13
            local.get 52
            i32.and
            i32.or
            i32.store offset=92 align=1
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=100
          i32.const 3
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
          v128.store offset=84 align=4
        end
        local.get 0
        local.get 51
        i32.store offset=100
        i32.const 1
        return
      end
      local.get 0
      f32.load offset=4
      local.set 86
      local.get 0
      f32.load offset=56
      local.set 87
      local.get 1
      local.get 0
      i32.load offset=104
      i32.const -2
      i32.const -9
      local.get 27
      i32.const 1
      i32.and
      select
      i32.const -3
      local.get 38
      i32.const 1
      i32.and
      local.tee 24
      select
      i32.const -5
      local.get 37
      i32.const 1
      i32.and
      local.tee 25
      select
      i32.and
      i32.store offset=104
      local.get 0
      i32.const 3
      i32.store offset=48
      local.get 0
      local.get 14
      local.get 75
      local.get 77
      f32.add
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      i32.reinterpret_f32
      local.tee 8
      i32.and
      local.get 65
      v128.not
      local.tee 68
      i32x4.extract_lane 2
      local.tee 11
      local.get 3
      i32.and
      i32.or
      local.get 68
      i32x4.extract_lane 1
      local.tee 21
      i32.and
      i32.store offset=44 align=1
      local.get 0
      local.get 68
      i32x4.extract_lane 3
      local.tee 22
      local.get 12
      local.get 21
      i32.and
      local.get 17
      local.get 76
      local.get 75
      f32.add
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      i32.reinterpret_f32
      local.tee 6
      i32.and
      i32.or
      i32.and
      i32.store offset=40 align=1
      local.get 0
      local.get 15
      local.get 78
      local.get 77
      f32.add
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      i32.reinterpret_f32
      local.tee 7
      i32.and
      local.get 68
      i32x4.extract_lane 0
      local.tee 23
      local.get 4
      i32.and
      i32.or
      local.get 11
      i32.and
      i32.store offset=36 align=1
      local.get 0
      local.get 2
      local.get 22
      i32.and
      local.get 16
      local.get 76
      local.get 78
      f32.add
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      i32.reinterpret_f32
      local.tee 9
      i32.and
      i32.or
      local.get 23
      i32.and
      i32.store offset=32 align=1
      local.get 0
      local.get 14
      local.get 90
      local.get 88
      f32.add
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      i32.reinterpret_f32
      local.tee 13
      i32.and
      local.get 11
      local.get 58
      i32.and
      i32.or
      local.get 21
      i32.and
      local.get 17
      local.get 99
      i32.reinterpret_f32
      local.tee 18
      i32.and
      i32.or
      i32.store offset=80 align=1
      local.get 0
      local.get 17
      local.get 105
      local.get 90
      f32.add
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      i32.reinterpret_f32
      local.tee 39
      i32.and
      local.get 21
      local.get 56
      i32.and
      i32.or
      local.get 22
      i32.and
      local.get 16
      local.get 98
      i32.reinterpret_f32
      local.tee 40
      i32.and
      i32.or
      i32.store offset=76 align=1
      local.get 0
      local.get 15
      local.get 91
      local.get 88
      f32.add
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      i32.reinterpret_f32
      local.tee 41
      i32.and
      local.get 23
      local.get 57
      i32.and
      i32.or
      local.get 11
      i32.and
      local.get 14
      local.get 100
      i32.reinterpret_f32
      local.tee 42
      i32.and
      i32.or
      i32.store offset=72 align=1
      local.get 0
      local.get 66
      local.get 64
      i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 12 13 14 15
      local.get 79
      f32x4.replace_lane 1
      local.get 66
      local.get 69
      i8x16.shuffle 8 9 10 11 4 5 6 7 8 9 10 11 16 17 18 19
      f32x4.add
      v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
      f32x4.mul
      local.tee 70
      local.get 66
      local.get 65
      v128.bitselect
      local.get 68
      local.get 64
      i8x16.shuffle 8 9 10 11 12 13 14 15 4 5 6 7 0 1 2 3
      local.tee 68
      v128.and
      local.get 65
      local.get 64
      i8x16.shuffle 8 9 10 11 12 13 14 15 4 5 6 7 0 1 2 3
      local.tee 69
      local.get 71
      v128.and
      v128.or
      v128.store offset=56 align=1
      local.get 0
      local.get 14
      local.get 92
      local.get 89
      f32.add
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      i32.reinterpret_f32
      local.tee 43
      i32.and
      local.get 11
      local.get 62
      i32.and
      i32.or
      local.get 21
      i32.and
      local.get 17
      local.get 103
      i32.reinterpret_f32
      local.tee 44
      i32.and
      i32.or
      i32.store offset=28 align=1
      local.get 0
      local.get 17
      local.get 85
      local.get 92
      f32.add
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      i32.reinterpret_f32
      local.tee 45
      i32.and
      local.get 21
      local.get 60
      i32.and
      i32.or
      local.get 22
      i32.and
      local.get 16
      local.get 102
      i32.reinterpret_f32
      local.tee 46
      i32.and
      i32.or
      i32.store offset=24 align=1
      local.get 0
      local.get 15
      local.get 93
      local.get 89
      f32.add
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      i32.reinterpret_f32
      local.tee 47
      i32.and
      local.get 23
      local.get 61
      i32.and
      i32.or
      local.get 11
      i32.and
      local.get 14
      local.get 104
      i32.reinterpret_f32
      local.tee 48
      i32.and
      i32.or
      i32.store offset=20 align=1
      local.get 0
      local.get 67
      local.get 64
      i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 12 13 14 15
      local.get 80
      f32x4.replace_lane 1
      local.get 67
      local.get 73
      i8x16.shuffle 8 9 10 11 4 5 6 7 8 9 10 11 16 17 18 19
      f32x4.add
      v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
      f32x4.mul
      local.tee 73
      local.get 67
      local.get 65
      v128.bitselect
      local.get 68
      v128.and
      local.get 69
      local.get 72
      v128.and
      v128.or
      v128.store offset=4 align=1
      local.get 0
      local.get 16
      local.get 79
      local.get 87
      f32.add
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      i32.reinterpret_f32
      local.tee 49
      i32.and
      local.get 22
      local.get 59
      i32.and
      i32.or
      local.get 23
      i32.and
      local.get 15
      local.get 101
      i32.reinterpret_f32
      local.tee 50
      i32.and
      i32.or
      i32.store offset=52 align=1
      local.get 0
      local.get 16
      local.get 80
      local.get 86
      f32.add
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      i32.reinterpret_f32
      local.tee 19
      i32.and
      local.get 22
      local.get 63
      i32.and
      i32.or
      local.get 23
      i32.and
      local.get 15
      local.get 74
      i32.reinterpret_f32
      local.tee 20
      i32.and
      i32.or
      i32.store align=1
      local.get 64
      v128.not
      local.tee 69
      i32x4.extract_lane 3
      local.tee 10
      local.get 69
      i32x4.extract_lane 1
      local.tee 5
      i32.or
      i32.const 1
      i32.and
      local.tee 29
      i32.const -1
      i32.xor
      local.tee 30
      local.get 7
      local.get 3
      local.get 24
      select
      i32.and
      i64.extend_i32_u
      i64.const 32
      i64.shl
      local.get 10
      local.get 69
      i32x4.extract_lane 0
      local.tee 10
      i32.or
      i32.const 1
      i32.and
      local.tee 31
      i32.const -1
      i32.xor
      local.tee 32
      local.get 8
      local.get 12
      local.get 64
      i32x4.extract_lane 1
      i32.const 1
      i32.and
      local.tee 33
      select
      i32.and
      i64.extend_i32_u
      i64.or
      local.set 107
      local.get 5
      local.get 69
      i32x4.extract_lane 2
      local.tee 5
      i32.or
      i32.const 1
      i32.and
      local.tee 34
      i32.const -1
      i32.xor
      local.tee 35
      local.get 9
      local.get 4
      local.get 25
      select
      i32.and
      i64.extend_i32_u
      i64.const 32
      i64.shl
      local.get 5
      local.get 10
      i32.or
      i32.const 1
      i32.and
      local.tee 36
      i32.const -1
      i32.xor
      local.tee 12
      local.get 2
      local.get 106
      i32.wrap_i64
      local.tee 26
      i32.const -1
      i32.xor
      local.tee 2
      i32.and
      local.get 6
      local.get 26
      i32.and
      i32.or
      i32.and
      i64.extend_i32_u
      i64.or
      local.set 108
      local.get 84
      local.get 82
      f32.add
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      i32.reinterpret_f32
      local.set 3
      local.get 94
      i32.reinterpret_f32
      local.set 4
      local.get 81
      local.get 82
      f32.add
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      i32.reinterpret_f32
      local.set 8
      local.get 95
      i32.reinterpret_f32
      local.set 6
      local.get 83
      local.get 84
      f32.add
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      i32.reinterpret_f32
      local.set 7
      local.get 96
      i32.reinterpret_f32
      local.set 9
      local.get 83
      local.get 81
      f32.add
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      i32.reinterpret_f32
      local.set 10
      local.get 97
      i32.reinterpret_f32
      local.set 5
      local.get 13
      local.get 56
      local.get 33
      select
      local.get 32
      i32.and
      local.get 71
      i32x4.extract_lane 3
      local.get 31
      i32.and
      i32.or
      i64.extend_i32_u
      local.get 41
      local.get 58
      local.get 24
      select
      local.get 30
      i32.and
      local.get 29
      local.get 40
      i32.and
      i32.or
      i64.extend_i32_u
      i64.const 32
      i64.shl
      i64.or
      local.set 109
      local.get 43
      local.get 60
      local.get 33
      select
      local.get 32
      i32.and
      local.get 72
      i32x4.extract_lane 3
      local.get 31
      i32.and
      i32.or
      i64.extend_i32_u
      local.get 47
      local.get 62
      local.get 24
      select
      local.get 30
      i32.and
      local.get 29
      local.get 46
      i32.and
      i32.or
      i64.extend_i32_u
      i64.const 32
      i64.shl
      i64.or
      local.set 110
      local.get 26
      local.get 39
      i32.and
      local.get 66
      i32x4.extract_lane 3
      local.get 2
      i32.and
      i32.or
      local.get 12
      i32.and
      local.get 36
      local.get 42
      i32.and
      i32.or
      i64.extend_i32_u
      local.get 18
      local.get 34
      i32.and
      local.get 70
      i32x4.extract_lane 3
      local.get 57
      local.get 25
      select
      local.get 35
      i32.and
      i32.or
      i64.extend_i32_u
      i64.const 32
      i64.shl
      i64.or
      local.set 111
      local.get 70
      i32x4.extract_lane 2
      local.get 66
      i32x4.extract_lane 1
      local.get 33
      select
      local.get 32
      i32.and
      local.get 31
      local.get 50
      i32.and
      i32.or
      i64.extend_i32_u
      local.get 70
      i32x4.extract_lane 0
      local.get 66
      i32x4.extract_lane 2
      local.get 24
      select
      local.get 30
      i32.and
      local.get 71
      i32x4.extract_lane 1
      local.get 29
      i32.and
      i32.or
      i64.extend_i32_u
      i64.const 32
      i64.shl
      i64.or
      local.set 112
      local.get 70
      i32x4.extract_lane 1
      local.get 26
      i32.and
      local.get 2
      local.get 59
      i32.and
      i32.or
      local.get 12
      i32.and
      local.get 71
      i32x4.extract_lane 0
      local.get 36
      i32.and
      i32.or
      i64.extend_i32_u
      local.get 71
      i32x4.extract_lane 2
      local.get 34
      i32.and
      local.get 49
      local.get 66
      i32x4.extract_lane 0
      local.get 25
      select
      local.get 35
      i32.and
      i32.or
      i64.extend_i32_u
      i64.const 32
      i64.shl
      i64.or
      local.set 113
      local.get 26
      local.get 45
      i32.and
      local.get 67
      i32x4.extract_lane 3
      local.get 2
      i32.and
      i32.or
      local.get 12
      i32.and
      local.get 36
      local.get 48
      i32.and
      i32.or
      i64.extend_i32_u
      local.get 34
      local.get 44
      i32.and
      local.get 73
      i32x4.extract_lane 3
      local.get 61
      local.get 25
      select
      local.get 35
      i32.and
      i32.or
      i64.extend_i32_u
      i64.const 32
      i64.shl
      i64.or
      local.set 114
      local.get 73
      i32x4.extract_lane 2
      local.get 67
      i32x4.extract_lane 1
      local.get 33
      select
      local.get 32
      i32.and
      local.get 20
      local.get 31
      i32.and
      i32.or
      i64.extend_i32_u
      local.get 73
      i32x4.extract_lane 0
      local.get 67
      i32x4.extract_lane 2
      local.get 24
      select
      local.get 30
      i32.and
      local.get 72
      i32x4.extract_lane 1
      local.get 29
      i32.and
      i32.or
      i64.extend_i32_u
      i64.const 32
      i64.shl
      i64.or
      local.set 115
      local.get 73
      i32x4.extract_lane 1
      local.get 26
      i32.and
      local.get 2
      local.get 63
      i32.and
      i32.or
      local.get 12
      i32.and
      local.get 72
      i32x4.extract_lane 0
      local.get 36
      i32.and
      i32.or
      i64.extend_i32_u
      local.get 72
      i32x4.extract_lane 2
      local.get 34
      i32.and
      local.get 19
      local.get 67
      i32x4.extract_lane 0
      local.get 25
      select
      local.get 35
      i32.and
      i32.or
      i64.extend_i32_u
      i64.const 32
      i64.shl
      i64.or
      local.set 106
      block  ;; label = @2
        local.get 28
        i32.const 3
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 8
          local.get 14
          i32.and
          local.get 11
          local.get 54
          i32.and
          i32.or
          local.get 21
          i32.and
          local.get 9
          local.get 17
          i32.and
          i32.or
          i32.store offset=96 align=1
          local.get 0
          local.get 10
          local.get 17
          i32.and
          local.get 21
          local.get 52
          i32.and
          i32.or
          local.get 22
          i32.and
          local.get 4
          local.get 16
          i32.and
          i32.or
          i32.store offset=92 align=1
          local.get 0
          local.get 3
          local.get 15
          i32.and
          local.get 23
          local.get 55
          i32.and
          i32.or
          local.get 11
          i32.and
          local.get 5
          local.get 14
          i32.and
          i32.or
          i32.store offset=88 align=1
          local.get 0
          local.get 7
          local.get 16
          i32.and
          local.get 22
          local.get 53
          i32.and
          i32.or
          local.get 23
          i32.and
          local.get 6
          local.get 15
          i32.and
          i32.or
          i32.store offset=84 align=1
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=100
        i32.const 3
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
        v128.store offset=84 align=4
      end
      local.get 0
      local.get 51
      i32.store offset=100
      local.get 0
      local.get 0
      i32.load offset=104
      i32.const -5
      i32.const -3
      local.get 27
      i32.const 1
      i32.and
      select
      i32.const -9
      local.get 38
      i32.const 1
      i32.and
      select
      i32.const -2
      local.get 37
      i32.const 1
      i32.and
      select
      i32.and
      i32.store offset=104
      local.get 1
      local.get 109
      i64.store offset=76 align=1
      local.get 1
      local.get 111
      i64.store offset=68 align=1
      local.get 1
      local.get 112
      i64.store offset=60 align=1
      local.get 1
      local.get 113
      i64.store offset=52 align=1
      local.get 1
      i32.const 3
      i32.store offset=48
      local.get 1
      local.get 107
      i64.store offset=40 align=1
      local.get 1
      local.get 108
      i64.store offset=32 align=1
      local.get 1
      local.get 110
      i64.store offset=24 align=1
      local.get 1
      local.get 114
      i64.store offset=16 align=1
      local.get 1
      local.get 115
      i64.store offset=8 align=1
      local.get 1
      local.get 106
      i64.store align=1
      local.get 28
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 1
        local.get 8
        local.get 52
        local.get 33
        select
        local.get 32
        i32.and
        local.get 6
        local.get 31
        i32.and
        i32.or
        i64.extend_i32_u
        local.get 3
        local.get 54
        local.get 24
        select
        local.get 30
        i32.and
        local.get 4
        local.get 29
        i32.and
        i32.or
        i64.extend_i32_u
        i64.const 32
        i64.shl
        i64.or
        i64.store offset=92 align=1
        local.get 1
        local.get 10
        local.get 26
        i32.and
        local.get 2
        local.get 53
        i32.and
        i32.or
        local.get 12
        i32.and
        local.get 5
        local.get 36
        i32.and
        i32.or
        i64.extend_i32_u
        local.get 9
        local.get 34
        i32.and
        local.get 7
        local.get 55
        local.get 25
        select
        local.get 35
        i32.and
        i32.or
        i64.extend_i32_u
        i64.const 32
        i64.shl
        i64.or
        i64.store offset=84 align=1
      end
      block  ;; label = @2
        local.get 28
        i32.const 3
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=100
        i32.const 3
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
        v128.store offset=84 align=4
      end
      local.get 1
      local.get 51
      i32.store offset=100
      i32.const 2
      local.set 5
    end
    local.get 5)
  ;; Function 6399
  ;; Public source: map_quad_general(skvx::Vec<4, float> const&, skvx::Vec<4, float> const&, SkMatrix const&, skvx::Vec<4, float>*, skvx::Vec<4, float>*, skvx::Vec<4, float>*) | src/gpu/ganesh/geometry/GrQuad.cpp | match: exact
  (func $fn_6399 (type 11) (param i32 i32 i32 i32 i32 i32)
    local.get 3
    local.get 2
    v128.load align=4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    local.get 0
    v128.load
    f32x4.mul
    local.get 2
    v128.load offset=8 align=4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    local.get 2
    v128.load offset=4 align=4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    local.get 1
    v128.load
    f32x4.mul
    f32x4.add
    f32x4.add
    v128.store
    local.get 4
    local.get 2
    v128.load offset=12 align=4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    local.get 0
    v128.load
    f32x4.mul
    local.get 2
    v128.load offset=20 align=4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    local.get 2
    v128.load offset=16 align=4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    local.get 1
    v128.load
    f32x4.mul
    f32x4.add
    f32x4.add
    v128.store
    local.get 2
    i32.load offset=36
    local.tee 3
    i32.const 192
    i32.and
    i32.const 128
    i32.eq
    if  ;; label = @1
      local.get 2
      i32.const 15
      i32.const 15
      i32.const 15
      i32.const 192
      local.get 2
      f32.load offset=32
      f32.const 0x1p+0 (;=1;)
      f32.ne
      select
      local.get 2
      f32.load offset=28
      f32.const 0x0p+0 (;=0;)
      f32.ne
      select
      local.get 2
      f32.load offset=24
      f32.const 0x0p+0 (;=0;)
      f32.ne
      select
      local.tee 3
      i32.store offset=36
    end
    local.get 3
    i32.const 8
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 5
      v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
      v128.store
      return
    end
    local.get 5
    local.get 2
    v128.load offset=24 align=4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    local.get 0
    v128.load
    f32x4.mul
    local.get 2
    v128.load32_splat offset=32
    local.get 2
    v128.load32_splat offset=28
    local.get 1
    v128.load
    f32x4.mul
    f32x4.add
    f32x4.add
    v128.store)
