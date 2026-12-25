  ;; Function 1119
  ;; Public source: SkSL::InlineCandidateAnalyzer::visitExpression(std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>*) | src/sksl/SkSLInliner.cpp | match: exact
  (func $fn_1119 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        i32.const 16
        local.set 3
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        i32.load offset=8
                        i32.const 25
                        i32.sub
                        br_table 0 (;@10;) 1 (;@9;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 6 (;@4;) 9 (;@1;) 9 (;@1;) 3 (;@7;) 4 (;@6;) 9 (;@1;) 9 (;@1;) 6 (;@4;) 7 (;@3;) 5 (;@5;) 9 (;@1;) 7 (;@3;) 7 (;@3;) 9 (;@1;) 9 (;@1;) 6 (;@4;)
                      end
                      local.get 0
                      local.get 2
                      i32.const 16
                      i32.add
                      call $fn_1119
                      i32.const 24
                      local.set 3
                      local.get 2
                      i32.load8_u offset=20
                      i32.const 254
                      i32.and
                      i32.const 8
                      i32.eq
                      br_if 8 (;@1;)
                      br 6 (;@3;)
                    end
                    local.get 2
                    i32.load offset=32
                    local.tee 1
                    i32.eqz
                    br_if 7 (;@1;)
                    local.get 2
                    i32.load offset=28
                    local.tee 2
                    local.get 1
                    i32.const 2
                    i32.shl
                    i32.add
                    local.set 1
                    loop  ;; label = @9
                      local.get 0
                      local.get 2
                      call $fn_1119
                      local.get 2
                      i32.const 4
                      i32.add
                      local.tee 2
                      local.get 1
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    br 7 (;@1;)
                  end
                  local.get 6
                  i32.const 8
                  i32.add
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=32
                  call_indirect (type 2)
                  local.get 6
                  i32.load offset=12
                  local.tee 1
                  i32.eqz
                  br_if 6 (;@1;)
                  local.get 6
                  i32.load offset=8
                  local.tee 2
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  local.set 1
                  loop  ;; label = @8
                    local.get 0
                    local.get 2
                    call $fn_1119
                    local.get 2
                    i32.const 4
                    i32.add
                    local.tee 2
                    local.get 1
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  br 6 (;@1;)
                end
                local.get 2
                i32.load offset=32
                local.tee 3
                if  ;; label = @7
                  local.get 2
                  i32.load offset=28
                  local.tee 2
                  local.get 3
                  i32.const 2
                  i32.shl
                  i32.add
                  local.set 3
                  loop  ;; label = @8
                    local.get 0
                    local.get 2
                    call $fn_1119
                    local.get 2
                    i32.const 4
                    i32.add
                    local.tee 2
                    local.get 3
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 0
                i32.load offset=8
                i32.const 4
                i32.sub
                i32.load
                local.set 10
                local.get 0
                i32.load offset=16
                local.set 5
                local.get 0
                i32.load
                local.set 2
                local.get 0
                i32.load offset=20
                i32.const 4
                i32.sub
                local.tee 4
                local.set 3
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 3
                    local.get 5
                    i32.eq
                    if  ;; label = @9
                      i32.const 0
                      local.set 8
                      br 1 (;@8;)
                    end
                    local.get 3
                    i32.const 4
                    i32.sub
                    local.tee 3
                    i32.load
                    local.tee 8
                    i32.load
                    local.tee 7
                    i32.load offset=8
                    i32.const 12
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 7
                    i32.load offset=36
                    i32.const 1
                    i32.ne
                    br_if 1 (;@7;)
                  end
                end
                local.get 0
                i32.load offset=28
                local.set 7
                local.get 4
                i32.load
                local.set 11
                block  ;; label = @7
                  local.get 2
                  i32.load offset=4
                  local.tee 0
                  local.get 2
                  i32.load offset=8
                  local.tee 4
                  i32.lt_u
                  if  ;; label = @8
                    local.get 0
                    local.get 7
                    i32.store offset=16
                    local.get 0
                    local.get 1
                    i32.store offset=12
                    local.get 0
                    local.get 11
                    i32.store offset=8
                    local.get 0
                    local.get 8
                    i32.store offset=4
                    local.get 0
                    local.get 10
                    i32.store
                    local.get 2
                    local.get 0
                    i32.const 20
                    i32.add
                    i32.store offset=4
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 0
                    local.get 2
                    i32.load
                    local.tee 3
                    i32.sub
                    local.tee 5
                    i32.const 20
                    i32.div_s
                    i32.const 1
                    i32.add
                    local.tee 0
                    i32.const 214748365
                    i32.lt_u
                    if  ;; label = @9
                      local.get 5
                      i32.const 214748364
                      local.get 4
                      local.get 3
                      i32.sub
                      i32.const 20
                      i32.div_s
                      local.tee 4
                      i32.const 1
                      i32.shl
                      local.tee 9
                      local.get 0
                      local.get 0
                      local.get 9
                      i32.lt_u
                      select
                      local.get 4
                      i32.const 107374182
                      i32.ge_u
                      select
                      local.tee 4
                      if (result i32)  ;; label = @10
                        local.get 4
                        i32.const 214748365
                        i32.ge_u
                        br_if 2 (;@8;)
                        local.get 4
                        i32.const 20
                        i32.mul
                        call $allocate_or_abort_207
                      else
                        i32.const 0
                      end
                      local.tee 9
                      i32.add
                      local.tee 0
                      local.get 7
                      i32.store offset=16
                      local.get 0
                      local.get 1
                      i32.store offset=12
                      local.get 0
                      local.get 11
                      i32.store offset=8
                      local.get 0
                      local.get 8
                      i32.store offset=4
                      local.get 0
                      local.get 10
                      i32.store
                      local.get 0
                      local.get 5
                      i32.const -20
                      i32.div_s
                      i32.const 20
                      i32.mul
                      i32.add
                      local.set 1
                      local.get 5
                      if  ;; label = @10
                        local.get 1
                        local.get 3
                        local.get 5
                        memory.copy
                      end
                      local.get 2
                      local.get 9
                      local.get 4
                      i32.const 20
                      i32.mul
                      i32.add
                      i32.store offset=8
                      local.get 2
                      local.get 0
                      i32.const 20
                      i32.add
                      local.tee 0
                      i32.store offset=4
                      local.get 2
                      local.get 1
                      i32.store
                      local.get 3
                      if  ;; label = @10
                        local.get 3
                        call $free
                      end
                      local.get 2
                      local.get 0
                      i32.store offset=4
                      br 2 (;@7;)
                    end
                    call $fn_225
                    unreachable
                  end
                  call $fn_237
                  unreachable
                end
                br 5 (;@1;)
              end
              local.get 0
              local.get 2
              i32.const 16
              i32.add
              call $fn_1119
            end
            i32.const 20
            local.set 3
            br 1 (;@3;)
          end
          unreachable
        end
        local.get 2
        local.get 3
        i32.add
        local.tee 1
        i32.load
        local.tee 2
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1120
  ;; Public source: SkSL::Inliner::inlineStatement(SkSL::Position, skia_private::THashMap<SkSL::Variable const*, std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>, SkGoodHash>*, SkSL::SymbolTable*, SkSL::SymbolTable*, std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>*, SkSL::Analysis::ReturnComplexity, SkSL::Statement const&, SkSL::ProgramUsage const&, bool) | src/sksl/SkSLInliner.cpp | match: close
  (func $fn_1120 (type 37) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 304
    i32.sub
    local.tee 10
    global.set 0
    local.get 0
    local.get 0
    i32.load offset=8
    i32.const 1
    i32.add
    i32.store offset=8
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
                                  local.get 7
                                  i32.load offset=8
                                  i32.const 12
                                  i32.sub
                                  br_table 0 (;@15;) 1 (;@14;) 2 (;@13;) 3 (;@12;) 4 (;@11;) 5 (;@10;) 6 (;@9;) 7 (;@8;) 8 (;@7;) 9 (;@6;) 10 (;@5;) 11 (;@4;) 12 (;@3;) 14 (;@1;)
                                end
                                block  ;; label = @15
                                  local.get 7
                                  i32.load offset=36
                                  i32.const 1
                                  i32.ne
                                  if  ;; label = @16
                                    local.get 3
                                    local.set 12
                                    br 1 (;@15;)
                                  end
                                  local.get 7
                                  i32.load offset=12
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 3
                                    local.set 12
                                    br 1 (;@15;)
                                  end
                                  i32.const 36
                                  call $allocate_or_abort_207
                                  local.tee 12
                                  i32.const 0
                                  i32.store8 offset=17
                                  local.get 12
                                  local.get 9
                                  i32.store8 offset=16
                                  local.get 12
                                  i32.const 0
                                  i32.store offset=12
                                  local.get 12
                                  i64.const 0
                                  i64.store offset=4 align=4
                                  local.get 12
                                  local.get 3
                                  i32.store
                                  local.get 12
                                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                  v128.store offset=20 align=4
                                  local.get 12
                                  local.set 14
                                end
                                local.get 10
                                i64.const 17179869184
                                i64.store offset=288 align=4
                                local.get 10
                                local.get 10
                                i32.const 276
                                i32.add
                                i32.store offset=284
                                block  ;; label = @15
                                  local.get 7
                                  i32.load offset=28
                                  local.tee 3
                                  i32.const 0
                                  i32.le_s
                                  br_if 0 (;@15;)
                                  local.get 3
                                  i32.const 3
                                  i32.lt_u
                                  br_if 0 (;@15;)
                                  local.get 3
                                  i32.const 1073741824
                                  i32.ge_u
                                  if  ;; label = @16
                                    call $fn_230
                                    local.get 10
                                    i32.load offset=288
                                    local.set 11
                                  end
                                  local.get 10
                                  i64.const 1073741823
                                  i64.store offset=264
                                  local.get 10
                                  i32.const 4
                                  i32.store offset=256
                                  local.get 10
                                  i32.const 296
                                  i32.add
                                  local.get 10
                                  i32.const 256
                                  i32.add
                                  local.get 3
                                  local.get 11
                                  i32.add
                                  f64.const 0x1p+0 (;=1;)
                                  call $fn_220
                                  local.get 10
                                  i32.load offset=300
                                  local.set 13
                                  local.get 10
                                  i32.load offset=296
                                  local.set 3
                                  block  ;; label = @16
                                    local.get 10
                                    i32.load offset=288
                                    i32.const 2
                                    i32.shl
                                    local.tee 11
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 11
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 3
                                    local.get 10
                                    i32.load offset=284
                                    local.get 11
                                    memory.copy
                                  end
                                  local.get 10
                                  i32.load8_u offset=292
                                  i32.const 1
                                  i32.and
                                  if  ;; label = @16
                                    local.get 10
                                    i32.load offset=284
                                    call $free_if_nonzero_208
                                  end
                                  local.get 10
                                  local.get 3
                                  i32.store offset=284
                                  local.get 10
                                  local.get 13
                                  i32.const 1
                                  i32.shr_u
                                  i32.const 1
                                  i32.or
                                  i32.store offset=292
                                  local.get 7
                                  i32.load offset=28
                                  local.set 3
                                end
                                local.get 10
                                i32.const 284
                                i32.add
                                local.set 17
                                local.get 1
                                i32.load
                                local.set 1
                                local.get 3
                                i32.eqz
                                br_if 12 (;@2;)
                                local.get 7
                                i32.load offset=24
                                local.tee 11
                                local.get 3
                                i32.const 2
                                i32.shl
                                i32.add
                                local.set 15
                                loop  ;; label = @15
                                  local.get 11
                                  i32.load
                                  local.tee 3
                                  if (result i32)  ;; label = @16
                                    local.get 10
                                    local.get 1
                                    i32.store offset=8
                                    local.get 10
                                    local.get 1
                                    i32.store offset=256
                                    local.get 0
                                    local.get 10
                                    i32.const 8
                                    i32.add
                                    local.get 2
                                    local.get 12
                                    local.get 4
                                    local.get 5
                                    local.get 6
                                    local.get 3
                                    local.get 8
                                    local.get 9
                                    call $fn_1120
                                  else
                                    i32.const 0
                                  end
                                  local.set 13
                                  block  ;; label = @16
                                    local.get 10
                                    i32.load offset=288
                                    local.tee 3
                                    local.get 10
                                    i32.load offset=292
                                    i32.const 1
                                    i32.shr_u
                                    i32.lt_s
                                    if  ;; label = @17
                                      local.get 10
                                      i32.load offset=284
                                      local.get 3
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      local.get 13
                                      i32.store
                                      br 1 (;@16;)
                                    end
                                    local.get 3
                                    i32.const 1073741823
                                    i32.ge_u
                                    if  ;; label = @17
                                      call $fn_230
                                      local.get 10
                                      i32.load offset=288
                                      local.set 3
                                    end
                                    local.get 10
                                    i64.const 1073741823
                                    i64.store offset=264
                                    local.get 10
                                    i32.const 4
                                    i32.store offset=256
                                    local.get 10
                                    i32.const 296
                                    i32.add
                                    local.get 10
                                    i32.const 256
                                    i32.add
                                    local.get 3
                                    i32.const 1
                                    i32.add
                                    f64.const 0x1.8p+0 (;=1.5;)
                                    call $fn_220
                                    local.get 10
                                    i32.load offset=288
                                    i32.const 2
                                    i32.shl
                                    local.tee 3
                                    local.get 10
                                    i32.load offset=296
                                    i32.add
                                    local.get 13
                                    i32.store
                                    local.get 10
                                    i64.load offset=296
                                    local.set 18
                                    block  ;; label = @17
                                      local.get 3
                                      i32.eqz
                                      local.tee 13
                                      br_if 0 (;@17;)
                                      local.get 13
                                      br_if 0 (;@17;)
                                      local.get 18
                                      i32.wrap_i64
                                      local.get 10
                                      i32.load offset=284
                                      local.get 3
                                      memory.copy
                                    end
                                    local.get 10
                                    i32.load8_u offset=292
                                    i32.const 1
                                    i32.and
                                    if  ;; label = @17
                                      local.get 10
                                      i32.load offset=284
                                      call $free_if_nonzero_208
                                    end
                                    local.get 10
                                    local.get 18
                                    i64.store32 offset=284
                                    local.get 10
                                    local.get 18
                                    i64.const 33
                                    i64.shr_u
                                    i32.wrap_i64
                                    i32.const 1
                                    i32.or
                                    i32.store offset=292
                                    local.get 10
                                    i32.load offset=288
                                    local.set 3
                                  end
                                  local.get 10
                                  local.get 3
                                  i32.const 1
                                  i32.add
                                  i32.store offset=288
                                  local.get 11
                                  i32.const 4
                                  i32.add
                                  local.tee 11
                                  local.get 15
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                                br 12 (;@2;)
                              end
                              local.get 1
                              i32.load
                              local.set 0
                              i32.const 12
                              call $fn_245
                              local.tee 11
                              i32.const 13
                              i32.store offset=8
                              local.get 11
                              local.get 0
                              i32.store offset=4
                              local.get 11
                              i32.const 935488
                              i32.store
                              br 12 (;@1;)
                            end
                            local.get 1
                            i32.load
                            local.set 0
                            i32.const 12
                            call $fn_245
                            local.tee 11
                            i32.const 14
                            i32.store offset=8
                            local.get 11
                            local.get 0
                            i32.store offset=4
                            local.get 11
                            i32.const 935512
                            i32.store
                            br 11 (;@1;)
                          end
                          local.get 0
                          i32.load
                          drop
                          local.get 10
                          local.get 1
                          i32.load
                          local.tee 0
                          i32.store offset=12
                          local.get 10
                          local.get 0
                          i32.store offset=252
                          i32.const 12
                          call $fn_245
                          local.set 11
                          local.get 10
                          i32.load offset=12
                          local.set 0
                          local.get 11
                          i32.const 15
                          i32.store offset=8
                          local.get 11
                          local.get 0
                          i32.store offset=4
                          local.get 11
                          i32.const 934920
                          i32.store
                          br 10 (;@1;)
                        end
                        local.get 0
                        i32.load
                        drop
                        local.get 10
                        local.get 1
                        i32.load
                        local.tee 11
                        i32.store offset=248
                        i32.const 0
                        local.set 1
                        local.get 7
                        i32.load offset=12
                        local.tee 12
                        if  ;; label = @11
                          local.get 10
                          local.get 11
                          i32.store offset=24
                          local.get 10
                          local.get 11
                          i32.store offset=276
                          local.get 0
                          local.get 10
                          i32.const 24
                          i32.add
                          local.get 2
                          local.get 3
                          local.get 4
                          local.get 5
                          local.get 6
                          local.get 12
                          local.get 8
                          local.get 9
                          call $fn_1120
                          local.set 13
                        end
                        local.get 7
                        i32.load offset=16
                        local.tee 4
                        if  ;; label = @11
                          local.get 10
                          local.get 11
                          i32.store offset=20
                          local.get 10
                          local.get 11
                          i32.store offset=276
                          local.get 0
                          local.get 10
                          i32.const 20
                          i32.add
                          local.get 2
                          local.get 3
                          local.get 4
                          call $fn_493
                          local.set 1
                        end
                        local.get 10
                        local.get 10
                        i32.load offset=248
                        i32.store offset=16
                        i32.const 20
                        call $fn_245
                        local.set 11
                        local.get 10
                        i32.load offset=16
                        local.set 0
                        local.get 11
                        i32.const 16
                        i32.store offset=8
                        local.get 11
                        local.get 0
                        i32.store offset=4
                        local.get 11
                        local.get 1
                        i32.store offset=16
                        local.get 11
                        local.get 13
                        i32.store offset=12
                        local.get 11
                        i32.const 934740
                        i32.store
                        br 9 (;@1;)
                      end
                      local.get 0
                      i32.load
                      local.set 4
                      local.get 7
                      i32.load offset=12
                      local.tee 5
                      i32.eqz
                      if  ;; label = @10
                        local.get 4
                        i32.const 0
                        call $fn_1361
                        local.set 11
                        br 9 (;@1;)
                      end
                      local.get 10
                      local.get 1
                      i32.load
                      local.tee 1
                      i32.store offset=28
                      local.get 10
                      local.get 1
                      i32.store offset=276
                      local.get 4
                      local.get 0
                      local.get 10
                      i32.const 28
                      i32.add
                      local.get 2
                      local.get 3
                      local.get 5
                      call $fn_493
                      call $fn_1361
                      local.set 11
                      br 8 (;@1;)
                    end
                    block (result i32)  ;; label = @9
                      local.get 7
                      i32.load offset=24
                      i32.eqz
                      if  ;; label = @10
                        local.get 3
                        local.set 11
                        i32.const 0
                        br 1 (;@9;)
                      end
                      i32.const 36
                      call $allocate_or_abort_207
                      local.tee 11
                      i32.const 0
                      i32.store8 offset=17
                      local.get 11
                      local.get 9
                      i32.store8 offset=16
                      local.get 11
                      i32.const 0
                      i32.store offset=12
                      local.get 11
                      i64.const 0
                      i64.store offset=4 align=4
                      local.get 11
                      local.get 3
                      i32.store
                      local.get 11
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=20 align=4
                      local.get 11
                    end
                    local.set 17
                    local.get 7
                    i32.load offset=28
                    local.tee 3
                    if  ;; label = @9
                      local.get 10
                      local.get 1
                      i32.load
                      local.tee 12
                      i32.store offset=64
                      local.get 10
                      local.get 12
                      i32.store offset=276
                      local.get 0
                      local.get 10
                      i32.const -64
                      i32.sub
                      local.get 2
                      local.get 11
                      local.get 4
                      local.get 5
                      local.get 6
                      local.get 3
                      local.get 8
                      local.get 9
                      call $fn_1120
                      local.set 15
                    end
                    i32.const 0
                    local.set 12
                    local.get 7
                    i32.load offset=32
                    local.tee 3
                    if  ;; label = @9
                      local.get 10
                      local.get 1
                      i32.load
                      local.tee 14
                      i32.store offset=60
                      local.get 10
                      local.get 14
                      i32.store offset=276
                      local.get 0
                      local.get 10
                      i32.const 60
                      i32.add
                      local.get 2
                      local.get 11
                      local.get 3
                      call $fn_493
                      local.set 14
                    end
                    local.get 7
                    i32.load offset=36
                    local.tee 3
                    if  ;; label = @9
                      local.get 10
                      local.get 1
                      i32.load
                      local.tee 12
                      i32.store offset=56
                      local.get 10
                      local.get 12
                      i32.store offset=276
                      local.get 0
                      local.get 10
                      i32.const 56
                      i32.add
                      local.get 2
                      local.get 11
                      local.get 3
                      call $fn_493
                      local.set 12
                    end
                    local.get 7
                    i32.load offset=40
                    local.tee 3
                    if  ;; label = @9
                      local.get 10
                      local.get 1
                      i32.load
                      local.tee 16
                      i32.store offset=52
                      local.get 10
                      local.get 16
                      i32.store offset=276
                      local.get 0
                      local.get 10
                      i32.const 52
                      i32.add
                      local.get 2
                      local.get 11
                      local.get 4
                      local.get 5
                      local.get 6
                      local.get 3
                      local.get 8
                      local.get 9
                      call $fn_1120
                      local.set 16
                    end
                    local.get 7
                    i32.load offset=44
                    local.tee 3
                    if  ;; label = @9
                      i32.const 32
                      call $allocate_or_abort_207
                      local.tee 13
                      local.get 3
                      i64.load offset=24
                      i64.store offset=24
                      local.get 13
                      local.get 3
                      v128.load offset=8 align=8
                      v128.store offset=8 align=8
                      local.get 13
                      local.get 3
                      i64.load
                      local.tee 18
                      i64.store
                      local.get 18
                      i32.wrap_i64
                      local.set 6
                      block  ;; label = @10
                        local.get 2
                        i32.load offset=4
                        local.tee 4
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        i32.const 1
                        local.get 6
                        i32.const 16
                        i32.shr_u
                        local.get 6
                        i32.xor
                        i32.const -2048144789
                        i32.mul
                        local.tee 3
                        i32.const 13
                        i32.shr_u
                        local.get 3
                        i32.xor
                        i32.const -1028477387
                        i32.mul
                        local.tee 3
                        i32.const 16
                        i32.shr_u
                        local.get 3
                        i32.xor
                        local.tee 3
                        local.get 3
                        i32.const 1
                        i32.le_u
                        select
                        local.tee 5
                        local.get 4
                        i32.const 1
                        i32.sub
                        i32.and
                        local.set 3
                        local.get 2
                        i32.load offset=8
                        local.set 8
                        i32.const 0
                        local.set 7
                        loop  ;; label = @11
                          local.get 8
                          local.get 3
                          i32.const 12
                          i32.mul
                          i32.add
                          local.tee 2
                          i32.load
                          local.tee 9
                          i32.eqz
                          br_if 1 (;@10;)
                          block  ;; label = @12
                            local.get 5
                            local.get 9
                            i32.eq
                            if  ;; label = @13
                              local.get 2
                              i32.load offset=4
                              local.get 6
                              i32.eq
                              br_if 1 (;@12;)
                            end
                            local.get 3
                            local.get 4
                            i32.const 0
                            local.get 3
                            i32.const 0
                            i32.le_s
                            select
                            i32.add
                            i32.const 1
                            i32.sub
                            local.set 3
                            local.get 7
                            i32.const 1
                            i32.add
                            local.tee 7
                            local.get 4
                            i32.ne
                            br_if 1 (;@11;)
                            br 2 (;@10;)
                          end
                        end
                        local.get 2
                        i32.load offset=8
                        local.tee 2
                        i32.load offset=8
                        i32.const 50
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 2
                        i32.load offset=16
                        local.set 6
                      end
                      local.get 13
                      local.get 6
                      i32.store
                    end
                    local.get 0
                    i32.load
                    drop
                    local.get 1
                    i32.load
                    local.set 0
                    local.get 10
                    i32.const 16777215
                    i32.store offset=284
                    local.get 10
                    i32.const 16777215
                    i32.store offset=40
                    local.get 10
                    local.get 0
                    i32.store offset=256
                    local.get 10
                    i64.const 72057589759737855
                    i64.store offset=276 align=4
                    local.get 10
                    local.get 0
                    i32.store offset=48
                    local.get 10
                    i64.const 72057589759737855
                    i64.store offset=32
                    local.get 10
                    i32.const 48
                    i32.add
                    local.get 10
                    i32.const 32
                    i32.add
                    local.get 15
                    local.get 14
                    local.get 12
                    local.get 16
                    local.get 13
                    local.get 17
                    call $fn_3397
                    local.set 11
                    br 7 (;@1;)
                  end
                  local.get 0
                  i32.load
                  local.get 10
                  local.get 1
                  i32.load
                  local.tee 11
                  i32.store offset=244
                  i32.const 0
                  local.set 1
                  local.get 7
                  i32.load offset=12
                  local.tee 14
                  if  ;; label = @8
                    local.get 10
                    local.get 11
                    i32.store offset=80
                    local.get 10
                    local.get 11
                    i32.store offset=276
                    local.get 0
                    local.get 10
                    i32.const 80
                    i32.add
                    local.get 2
                    local.get 3
                    local.get 14
                    call $fn_493
                    local.set 13
                  end
                  local.get 7
                  i32.load offset=16
                  local.tee 14
                  if  ;; label = @8
                    local.get 10
                    local.get 11
                    i32.store offset=76
                    local.get 10
                    local.get 11
                    i32.store offset=276
                    local.get 0
                    local.get 10
                    i32.const 76
                    i32.add
                    local.get 2
                    local.get 3
                    local.get 4
                    local.get 5
                    local.get 6
                    local.get 14
                    local.get 8
                    local.get 9
                    call $fn_1120
                    local.set 1
                  end
                  local.get 7
                  i32.load offset=20
                  local.tee 7
                  if (result i32)  ;; label = @8
                    local.get 10
                    local.get 11
                    i32.store offset=72
                    local.get 10
                    local.get 11
                    i32.store offset=276
                    local.get 0
                    local.get 10
                    i32.const 72
                    i32.add
                    local.get 2
                    local.get 3
                    local.get 4
                    local.get 5
                    local.get 6
                    local.get 7
                    local.get 8
                    local.get 9
                    call $fn_1120
                  else
                    i32.const 0
                  end
                  local.set 0
                  local.get 10
                  local.get 10
                  i32.load offset=244
                  i32.store offset=68
                  local.get 10
                  i32.const 68
                  i32.add
                  local.get 13
                  local.get 1
                  local.get 0
                  call $fn_5405
                  local.set 11
                  br 6 (;@1;)
                end
                i32.const 12
                call $fn_245
                local.tee 11
                i64.const 85916123135
                i64.store offset=4 align=4
                local.get 11
                i32.const 935440
                i32.store
                br 5 (;@1;)
              end
              local.get 7
              i32.load offset=12
              local.tee 8
              i32.eqz
              if  ;; label = @6
                i32.const 12
                call $fn_245
                local.tee 11
                i64.const 85916123135
                i64.store offset=4 align=4
                local.get 11
                i32.const 935440
                i32.store
                br 5 (;@1;)
              end
              i32.const 0
              local.set 9
              local.get 6
              i32.const 0
              i32.le_s
              if  ;; label = @6
                local.get 10
                local.get 1
                i32.load
                local.tee 1
                i32.store offset=84
                local.get 10
                local.get 1
                i32.store offset=240
                local.get 0
                local.get 10
                i32.const 84
                i32.add
                local.get 2
                local.get 4
                local.get 8
                call $fn_493
                local.set 1
                local.get 5
                i32.load
                local.set 0
                local.get 5
                local.get 1
                i32.store
                local.get 0
                if  ;; label = @7
                  local.get 0
                  local.get 0
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                end
                i32.const 12
                call $fn_245
                local.tee 11
                i64.const 85916123135
                i64.store offset=4 align=4
                local.get 11
                i32.const 935440
                i32.store
                br 5 (;@1;)
              end
              local.get 0
              i32.load
              local.set 4
              local.get 10
              local.get 1
              i32.load
              local.tee 1
              i32.store offset=236
              local.get 5
              i32.load
              local.set 5
              local.get 10
              local.get 1
              i32.store offset=276
              local.get 5
              i32.load
              i32.load offset=24
              local.set 6
              local.get 10
              local.get 1
              i32.store offset=96
              local.get 5
              local.get 10
              i32.const 96
              i32.add
              local.get 6
              call_indirect (type 3)
              local.tee 5
              i32.const 1
              i32.const 0
              call $fn_1036
              drop
              local.get 7
              i32.load offset=12
              local.tee 6
              if  ;; label = @6
                local.get 10
                local.get 1
                i32.store offset=92
                local.get 10
                local.get 1
                i32.store offset=276
                local.get 0
                local.get 10
                i32.const 92
                i32.add
                local.get 2
                local.get 3
                local.get 6
                call $fn_493
                local.set 9
              end
              local.get 10
              local.get 10
              i32.load offset=236
              i32.store offset=88
              local.get 4
              local.get 4
              local.get 10
              i32.const 88
              i32.add
              local.get 5
              i32.const 15
              local.get 9
              call $fn_828
              call $fn_1361
              local.set 11
              br 4 (;@1;)
            end
            local.get 0
            i32.load
            local.get 10
            local.get 1
            i32.load
            local.tee 11
            i32.store offset=232
            i32.const 0
            local.set 1
            local.get 7
            i32.load offset=12
            local.tee 14
            if  ;; label = @5
              local.get 10
              local.get 11
              i32.store offset=108
              local.get 10
              local.get 11
              i32.store offset=276
              local.get 0
              local.get 10
              i32.const 108
              i32.add
              local.get 2
              local.get 3
              local.get 14
              call $fn_493
              local.set 13
            end
            local.get 7
            i32.load offset=16
            local.tee 7
            if  ;; label = @5
              local.get 10
              local.get 11
              i32.store offset=104
              local.get 10
              local.get 11
              i32.store offset=276
              local.get 0
              local.get 10
              i32.const 104
              i32.add
              local.get 2
              local.get 3
              local.get 4
              local.get 5
              local.get 6
              local.get 7
              local.get 8
              local.get 9
              call $fn_1120
              local.set 1
            end
            local.get 10
            local.get 10
            i32.load offset=232
            i32.store offset=100
            local.get 10
            i32.const 100
            i32.add
            local.get 13
            local.get 1
            call $fn_5397
            local.set 11
            br 3 (;@1;)
          end
          local.get 1
          i32.load
          local.set 1
          local.get 7
          i32.load8_u offset=12
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 10
            local.get 1
            i32.store offset=228
            local.get 7
            i32.load offset=24
            local.tee 7
            if (result i32)  ;; label = @5
              local.get 10
              local.get 1
              i32.store offset=116
              local.get 10
              local.get 1
              i32.store offset=276
              local.get 0
              local.get 10
              i32.const 116
              i32.add
              local.get 2
              local.get 3
              local.get 4
              local.get 5
              local.get 6
              local.get 7
              local.get 8
              local.get 9
              call $fn_1120
            else
              i32.const 0
            end
            local.set 0
            local.get 10
            local.get 10
            i32.load offset=228
            i32.store offset=112
            local.get 10
            i32.const 112
            i32.add
            local.get 0
            call $fn_5399
            local.set 11
            br 3 (;@1;)
          end
          local.get 10
          local.get 1
          i32.store offset=224
          local.get 7
          i64.load offset=16
          local.set 18
          local.get 7
          i32.load offset=24
          local.tee 7
          if (result i32)  ;; label = @4
            local.get 10
            local.get 1
            i32.store offset=124
            local.get 10
            local.get 1
            i32.store offset=276
            local.get 0
            local.get 10
            i32.const 124
            i32.add
            local.get 2
            local.get 3
            local.get 4
            local.get 5
            local.get 6
            local.get 7
            local.get 8
            local.get 9
            call $fn_1120
          else
            i32.const 0
          end
          local.set 0
          local.get 10
          local.get 10
          i32.load offset=224
          i32.store offset=120
          local.get 10
          i32.const 120
          i32.add
          local.get 18
          local.get 0
          call $fn_5400
          local.set 11
          br 2 (;@1;)
        end
        local.get 7
        i32.load offset=24
        local.tee 4
        if (result i32)  ;; label = @3
          local.get 10
          local.get 1
          i32.load
          local.tee 5
          i32.store offset=168
          local.get 10
          local.get 5
          i32.store offset=276
          local.get 0
          local.get 10
          i32.const 168
          i32.add
          local.get 2
          local.get 3
          local.get 4
          call $fn_493
        else
          i32.const 0
        end
        local.set 5
        local.get 10
        local.get 7
        i32.load offset=12
        local.tee 4
        i64.load offset=12 align=4
        local.tee 18
        i64.store offset=160
        local.get 10
        local.get 18
        i64.store offset=200
        local.get 10
        i32.const 212
        i32.add
        local.tee 6
        local.get 0
        i32.const 4
        i32.add
        local.get 10
        i32.const 160
        i32.add
        local.get 3
        call $fn_3430
        local.get 3
        local.get 6
        call $fn_2555
        local.set 6
        local.get 10
        i32.load8_s offset=223
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 10
          i32.load offset=220
          drop
          local.get 10
          i32.load offset=212
          call $free
        end
        local.get 10
        local.get 1
        i32.load
        local.tee 12
        i32.store offset=196
        local.get 10
        local.get 4
        i32.load offset=32
        i32.store offset=192
        local.get 4
        local.get 4
        i32.load
        i32.load offset=12
        call_indirect (type 1)
        local.set 14
        global.get 0
        i32.const 16
        i32.sub
        local.tee 11
        global.set 0
        local.get 4
        i32.load offset=28
        local.set 1
        block  ;; label = @3
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 4
          i32.and
          br_if 0 (;@3;)
          local.get 5
          call $fn_785
          i32.eqz
          br_if 0 (;@3;)
          local.get 11
          i32.const 4
          i32.add
          local.get 8
          local.get 4
          call $fn_1123
          local.get 1
          i32.const 4
          i32.or
          local.get 1
          local.get 11
          i32.load offset=12
          i32.const 1
          i32.eq
          select
          local.set 1
        end
        local.get 11
        i32.const 16
        i32.add
        global.set 0
        local.get 4
        i32.load offset=20
        local.get 0
        i32.load
        local.get 3
        call $fn_922
        local.set 8
        local.get 10
        local.get 6
        i32.load
        local.get 6
        local.get 6
        i32.load8_s offset=11
        i32.const 0
        i32.lt_s
        select
        local.tee 6
        i32.store offset=184
        local.get 6
        call $fn_218
        local.set 6
        local.get 10
        i32.const 0
        i32.store8 offset=183
        local.get 10
        local.get 6
        i32.store offset=188
        local.get 10
        i32.const 0
        i32.store8 offset=172
        local.get 4
        i32.load8_s offset=36
        local.set 6
        local.get 10
        local.get 10
        i32.load offset=196
        i32.store offset=156
        local.get 10
        local.get 10
        i32.load offset=192
        i32.store offset=152
        local.get 10
        local.get 10
        i64.load offset=184 align=4
        i64.store offset=144
        local.get 10
        i32.const 156
        i32.add
        local.get 10
        i32.const 152
        i32.add
        local.get 14
        local.get 1
        local.get 8
        local.get 10
        i32.const 144
        i32.add
        local.get 10
        i32.const 172
        i32.add
        local.get 9
        local.get 6
        call $fn_5467
        local.set 1
        local.get 10
        i32.load8_s offset=183
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 10
          i32.load offset=180
          drop
          local.get 10
          i32.load offset=172
          call $free
        end
        i32.const 24
        call $fn_245
        local.set 6
        local.get 10
        local.get 12
        i32.store offset=140
        local.get 10
        local.get 12
        i32.store offset=276
        local.get 10
        local.get 6
        local.get 10
        i32.const 140
        i32.add
        local.get 1
        call $fn_1127
        i32.store offset=280
        local.get 10
        local.get 4
        i32.store offset=276
        local.get 10
        local.get 10
        i64.load offset=276 align=4
        i64.store offset=128
        local.get 2
        local.get 10
        i32.const 128
        i32.add
        call $fn_3389
        local.get 1
        local.get 7
        i32.load offset=16
        local.get 0
        i32.load
        local.get 3
        call $fn_922
        local.get 7
        i32.load offset=20
        local.get 5
        call $fn_5468
        local.set 11
        local.get 3
        local.get 0
        i32.load
        local.get 3
        local.get 1
        call $fn_531
        call $fn_969
        br 1 (;@1;)
      end
      local.get 10
      local.get 1
      i32.store offset=296
      local.get 10
      i64.const 17179869184
      i64.store offset=268 align=4
      local.get 10
      local.get 10
      i32.const 256
      i32.add
      local.tee 0
      i32.store offset=264
      local.get 10
      i32.const 264
      i32.add
      local.get 17
      call $fn_342
      local.get 7
      i32.load offset=36
      local.set 1
      local.get 10
      local.get 10
      i32.load offset=296
      i32.store offset=4
      local.get 10
      i32.const 4
      i32.add
      local.get 0
      local.get 1
      local.get 14
      call $fn_2547
      local.set 11
      local.get 10
      i32.load offset=268
      local.tee 0
      if  ;; label = @2
        local.get 10
        i32.load offset=264
        local.tee 3
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 3
          i32.load
          local.set 0
          local.get 3
          i32.const 0
          i32.store
          local.get 0
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 1
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 10
      i32.load8_u offset=272
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 10
        i32.load offset=264
        call $free_if_nonzero_208
      end
      local.get 10
      i32.load offset=288
      local.tee 0
      if  ;; label = @2
        local.get 10
        i32.load offset=284
        local.tee 3
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 3
          i32.load
          local.set 0
          local.get 3
          i32.const 0
          i32.store
          local.get 0
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 1
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 10
      i32.load8_u offset=292
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 10
      i32.load offset=284
      call $free_if_nonzero_208
    end
    local.get 10
    i32.const 304
    i32.add
    global.set 0
    local.get 11)
  ;; Function 1121
  ;; Public source: SkSL::compile_and_shrink(SkSL::Compiler*, SkSL::ProgramKind, SkSL::ModuleType, std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>, SkSL::Module const*) | src/sksl/SkSLModuleLoader.cpp | match: close
  (func $fn_1121 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 14
    global.set 0
    local.get 14
    local.get 3
    i32.load offset=8
    i32.store offset=24
    local.get 14
    local.get 3
    i64.load align=4
    i64.store offset=16
    local.get 3
    i64.const 0
    i64.store align=4
    local.get 3
    i32.const 0
    i32.store offset=8
    global.get 0
    i32.const 224
    i32.sub
    local.tee 6
    global.set 0
    i32.const 12
    call $allocate_or_abort_207
    local.tee 3
    local.get 14
    i32.load offset=24
    i32.store offset=8
    local.get 3
    local.get 14
    i64.load offset=16 align=4
    i64.store align=4
    local.get 14
    i64.const 0
    i64.store offset=16 align=4
    local.get 14
    i32.const 0
    i32.store offset=24
    local.get 6
    i64.const 0
    i64.store offset=192
    local.get 6
    i32.const 257
    i32.store16 offset=200
    local.get 6
    i64.const 65536
    i64.store offset=208
    local.get 6
    i32.const 0
    i32.store8 offset=216
    local.get 6
    v128.const i32x4 0x00000000 0xffffffff 0xffffffff 0xffffffff
    v128.store offset=176
    local.get 6
    i32.const 50
    i32.store offset=204
    local.get 6
    i32.const 1
    i32.store8 offset=202
    local.get 3
    i32.load
    local.set 5
    local.get 3
    i32.load offset=4
    local.set 7
    local.get 3
    i32.load8_s offset=11
    local.set 8
    local.get 6
    i64.const 0
    i64.store offset=32
    local.get 6
    local.get 6
    i64.load offset=200
    i64.store offset=40
    local.get 6
    i64.const 65536
    i64.store offset=48
    local.get 6
    local.get 6
    i32.load offset=216
    i32.store offset=56
    local.get 6
    local.get 7
    local.get 8
    local.get 8
    i32.const 0
    i32.lt_s
    local.tee 8
    select
    i32.store offset=172
    local.get 6
    local.get 5
    local.get 3
    local.get 8
    select
    i32.store offset=168
    local.get 6
    local.get 6
    v128.load offset=176
    v128.store offset=16 align=8
    local.get 6
    local.get 6
    i64.load offset=168 align=4
    i64.store offset=8
    local.get 0
    local.tee 8
    local.get 4
    local.get 1
    local.get 6
    i32.const 16
    i32.add
    local.get 6
    i32.const 8
    i32.add
    local.get 2
    call $fn_5336
    local.get 6
    i32.const -64
    i32.sub
    local.get 0
    local.get 6
    i32.const 176
    i32.add
    local.get 1
    local.get 3
    call $fn_5380
    local.set 0
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    call $fn_5377
    local.get 0
    i32.load
    i32.load offset=20
    i32.load offset=16
    local.get 5
    local.get 0
    i32.load offset=56
    local.tee 3
    i32.load offset=8
    i32.store offset=8
    local.get 5
    local.get 3
    i64.load align=4
    i64.store
    local.get 3
    i64.const 0
    i64.store align=4
    local.get 3
    i32.const 0
    i32.store offset=8
    local.get 5
    call $fn_2555
    drop
    local.get 5
    i32.load8_s offset=11
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 5
      i32.load offset=8
      drop
      local.get 5
      i32.load
      call $free
    end
    i32.const 24
    call $allocate_or_abort_207
    local.tee 3
    local.get 4
    i32.store
    local.get 3
    i32.const 0
    i32.store offset=20
    local.get 0
    i32.load
    local.tee 4
    i32.load offset=28
    local.set 7
    local.get 4
    i32.const 0
    i32.store offset=28
    local.get 3
    local.get 7
    i32.store offset=4
    local.get 4
    i32.load offset=20
    i32.load offset=4
    i32.load8_u
    local.set 4
    local.get 0
    i64.load offset=60 align=4
    local.set 34
    local.get 3
    local.get 0
    i32.load offset=68
    i32.store offset=16
    local.get 3
    local.get 34
    i64.store offset=8 align=4
    local.get 0
    i32.const 0
    i32.store offset=68
    local.get 0
    i64.const 0
    i64.store offset=60 align=4
    local.get 3
    local.get 4
    i32.store8 offset=20
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 0
    call $fn_5379
    local.get 8
    call $fn_5335
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 8
          i32.load offset=20
          i32.load offset=8
          i32.load offset=12
          if  ;; label = @4
            local.get 2
            i32.const 2
            i32.sub
            i32.const 255
            i32.and
            local.tee 0
            i32.const 8
            i32.gt_u
            if (result i32)  ;; label = @5
              i32.const 46881
            else
              local.get 0
              i32.const 2
              i32.shl
              i32.const 934312
              i32.add
              i32.load
            end
            local.set 1
            local.get 8
            call $fn_5334
            local.get 8
            i32.load8_s offset=51
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 6
              local.get 8
              i32.load offset=48
              i32.store offset=72
              local.get 6
              local.get 8
              i64.load offset=40 align=4
              i64.store offset=64
              br 2 (;@3;)
            end
            local.get 6
            i32.const -64
            i32.sub
            local.get 8
            i32.load offset=40
            local.get 8
            i32.load offset=44
            call $fn_612
            local.get 8
            i32.load8_s offset=51
            i32.const 0
            i32.ge_s
            br_if 1 (;@3;)
            local.get 8
            i32.load offset=40
            i32.const 0
            i32.store8
            local.get 8
            i32.const 0
            i32.store offset=44
            br 2 (;@2;)
          end
          global.get 0
          i32.const -64
          i32.add
          local.tee 11
          global.set 0
          local.get 11
          i32.const 0
          i32.store offset=60
          local.get 11
          i32.const 1
          i32.store8 offset=56
          local.get 11
          i32.const 0
          i32.store offset=52
          local.get 11
          i64.const 281474976710706
          i64.store offset=44 align=4
          local.get 11
          i32.const 1
          i32.store8 offset=42
          local.get 11
          i32.const 257
          i32.store16 offset=40
          local.get 11
          i64.const 0
          i64.store offset=32 align=4
          local.get 11
          v128.const i32x4 0x00000000 0xffffffff 0xffffffff 0xffffffff
          v128.store offset=16 align=4
          local.get 3
          local.tee 0
          i32.load8_u offset=20
          local.set 3
          local.get 11
          local.get 1
          i32.store8 offset=13
          local.get 11
          local.get 3
          i32.store8 offset=12
          local.get 8
          i32.load offset=20
          local.tee 28
          i32.load offset=4
          local.set 29
          local.get 28
          local.get 11
          i32.const 12
          i32.add
          i32.store offset=4
          local.get 0
          local.set 3
          global.get 0
          i32.const 32
          i32.sub
          local.tee 15
          global.set 0
          i32.const 36
          call $allocate_or_abort_207
          local.tee 25
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 25
          i32.const 0
          i32.store offset=32
          local.get 25
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=4
          local.get 15
          i32.const 1
          i32.store offset=20
          local.get 15
          local.get 25
          i32.store offset=16
          local.get 15
          i32.const 933968
          i32.store offset=12
          loop  ;; label = @4
            local.get 3
            i32.load offset=8
            local.tee 27
            local.get 3
            i32.load offset=12
            local.tee 30
            i32.ne
            if  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 27
                        i32.load
                        local.tee 26
                        i32.load offset=8
                        i32.const 1
                        i32.sub
                        br_table 0 (;@10;) 3 (;@7;) 3 (;@7;) 2 (;@8;) 3 (;@7;) 1 (;@9;) 3 (;@7;)
                      end
                      local.get 26
                      i32.load offset=12
                      local.tee 1
                      i32.load offset=36
                      local.tee 4
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 1
                      i32.load offset=32
                      local.tee 18
                      local.get 4
                      i32.const 2
                      i32.shl
                      i32.add
                      local.set 22
                      loop  ;; label = @10
                        i32.const 1
                        local.get 18
                        i32.load
                        local.tee 19
                        i32.const 16
                        i32.shr_u
                        local.get 19
                        i32.xor
                        i32.const -2048144789
                        i32.mul
                        local.tee 1
                        i32.const 13
                        i32.shr_u
                        local.get 1
                        i32.xor
                        i32.const -1028477387
                        i32.mul
                        local.tee 1
                        i32.const 16
                        i32.shr_u
                        local.get 1
                        i32.xor
                        local.tee 1
                        local.get 1
                        i32.const 1
                        i32.le_u
                        select
                        local.set 16
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 15
                                  i32.load offset=16
                                  local.tee 9
                                  i32.load offset=28
                                  local.tee 7
                                  i32.const 0
                                  i32.le_s
                                  br_if 0 (;@15;)
                                  local.get 16
                                  local.get 7
                                  i32.const 1
                                  i32.sub
                                  i32.and
                                  local.set 1
                                  local.get 9
                                  i32.load offset=32
                                  local.set 10
                                  i32.const 0
                                  local.set 5
                                  loop  ;; label = @16
                                    local.get 10
                                    local.get 1
                                    i32.const 20
                                    i32.mul
                                    i32.add
                                    local.tee 4
                                    i32.load
                                    local.tee 12
                                    i32.eqz
                                    br_if 1 (;@15;)
                                    local.get 12
                                    local.get 16
                                    i32.eq
                                    if  ;; label = @17
                                      local.get 4
                                      i32.load offset=4
                                      local.get 19
                                      i32.eq
                                      br_if 3 (;@14;)
                                    end
                                    local.get 1
                                    local.get 7
                                    i32.const 0
                                    local.get 1
                                    i32.const 0
                                    i32.le_s
                                    select
                                    i32.add
                                    i32.const 1
                                    i32.sub
                                    local.set 1
                                    local.get 5
                                    i32.const 1
                                    i32.add
                                    local.tee 5
                                    local.get 7
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 7
                                i32.const 3
                                i32.mul
                                local.get 9
                                i32.load offset=24
                                i32.const 2
                                i32.shl
                                i32.gt_s
                                br_if 2 (;@12;)
                                local.get 9
                                i32.const 0
                                i32.store offset=24
                                local.get 9
                                i32.const 4
                                local.get 7
                                i32.const 1
                                i32.shl
                                local.get 7
                                i32.const 0
                                i32.le_s
                                select
                                local.tee 5
                                i32.store offset=28
                                local.get 9
                                i32.load offset=32
                                local.set 12
                                i32.const -1
                                local.get 5
                                i64.extend_i32_u
                                i64.const 20
                                i64.mul
                                local.tee 34
                                i32.wrap_i64
                                i32.const 4
                                i32.or
                                local.get 34
                                i64.const 32
                                i64.shr_u
                                i32.wrap_i64
                                select
                                call $allocate_or_abort_207
                                local.tee 1
                                local.get 5
                                i32.store
                                local.get 1
                                i32.const 4
                                i32.add
                                local.set 4
                                block  ;; label = @15
                                  local.get 5
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 4
                                  local.set 1
                                  local.get 5
                                  i32.const 20
                                  i32.mul
                                  local.tee 10
                                  i32.const 20
                                  i32.sub
                                  local.tee 13
                                  i32.const 20
                                  i32.div_u
                                  local.tee 5
                                  i32.const 7
                                  i32.and
                                  i32.const 7
                                  i32.ne
                                  if  ;; label = @16
                                    local.get 5
                                    i32.const 1
                                    i32.add
                                    i32.const 7
                                    i32.and
                                    local.set 17
                                    i32.const 0
                                    local.set 5
                                    loop  ;; label = @17
                                      local.get 1
                                      i32.const 0
                                      i32.store
                                      local.get 1
                                      i32.const 20
                                      i32.add
                                      local.set 1
                                      local.get 5
                                      i32.const 1
                                      i32.add
                                      local.tee 5
                                      local.get 17
                                      i32.ne
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  local.get 13
                                  i32.const 140
                                  i32.lt_u
                                  br_if 0 (;@15;)
                                  local.get 4
                                  local.get 10
                                  i32.add
                                  local.set 5
                                  loop  ;; label = @16
                                    local.get 1
                                    i32.const 0
                                    i32.store offset=140
                                    local.get 1
                                    i32.const 0
                                    i32.store offset=120
                                    local.get 1
                                    i32.const 0
                                    i32.store offset=100
                                    local.get 1
                                    i32.const 0
                                    i32.store offset=80
                                    local.get 1
                                    i32.const 0
                                    i32.store offset=60
                                    local.get 1
                                    i32.const 0
                                    i32.store offset=40
                                    local.get 1
                                    i32.const 0
                                    i32.store offset=20
                                    local.get 1
                                    i32.const 0
                                    i32.store
                                    local.get 1
                                    i32.const 160
                                    i32.add
                                    local.tee 1
                                    local.get 5
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 9
                                local.get 4
                                i32.store offset=32
                                i32.const 0
                                local.set 5
                                local.get 7
                                i32.const 0
                                i32.le_s
                                br_if 1 (;@13;)
                                loop  ;; label = @15
                                  block  ;; label = @16
                                    local.get 12
                                    local.get 5
                                    i32.const 20
                                    i32.mul
                                    i32.add
                                    local.tee 13
                                    i32.load
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 9
                                    i32.load offset=28
                                    local.tee 17
                                    i32.const 0
                                    i32.le_s
                                    br_if 0 (;@16;)
                                    i32.const 1
                                    local.get 13
                                    i32.load offset=4
                                    local.tee 21
                                    i32.const 16
                                    i32.shr_u
                                    local.get 21
                                    i32.xor
                                    i32.const -2048144789
                                    i32.mul
                                    local.tee 1
                                    i32.const 13
                                    i32.shr_u
                                    local.get 1
                                    i32.xor
                                    i32.const -1028477387
                                    i32.mul
                                    local.tee 1
                                    i32.const 16
                                    i32.shr_u
                                    local.get 1
                                    i32.xor
                                    local.tee 1
                                    local.get 1
                                    i32.const 1
                                    i32.le_u
                                    select
                                    local.tee 20
                                    local.get 17
                                    i32.const 1
                                    i32.sub
                                    i32.and
                                    local.set 1
                                    local.get 9
                                    i32.load offset=32
                                    local.set 23
                                    i32.const 0
                                    local.set 4
                                    loop  ;; label = @17
                                      local.get 23
                                      local.get 1
                                      i32.const 20
                                      i32.mul
                                      i32.add
                                      local.tee 10
                                      i32.load
                                      local.tee 24
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 10
                                        local.get 13
                                        v128.load offset=4 align=4
                                        v128.store offset=4 align=4
                                        local.get 10
                                        local.get 20
                                        i32.store
                                        local.get 9
                                        local.get 9
                                        i32.load offset=24
                                        i32.const 1
                                        i32.add
                                        i32.store offset=24
                                        br 2 (;@16;)
                                      end
                                      block  ;; label = @18
                                        local.get 20
                                        local.get 24
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 10
                                        i32.load offset=4
                                        local.get 21
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 10
                                        i32.const 0
                                        i32.store
                                        local.get 10
                                        local.get 13
                                        v128.load offset=4 align=4
                                        v128.store offset=4 align=4
                                        local.get 10
                                        local.get 20
                                        i32.store
                                        br 2 (;@16;)
                                      end
                                      local.get 1
                                      local.get 17
                                      i32.const 0
                                      local.get 1
                                      i32.const 0
                                      i32.le_s
                                      select
                                      i32.add
                                      i32.const 1
                                      i32.sub
                                      local.set 1
                                      local.get 4
                                      i32.const 1
                                      i32.add
                                      local.tee 4
                                      local.get 17
                                      i32.ne
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  local.get 7
                                  local.get 5
                                  i32.const 1
                                  i32.add
                                  local.tee 5
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                                br 1 (;@13;)
                              end
                              local.get 4
                              i32.const 4
                              i32.add
                              local.set 1
                              br 2 (;@11;)
                            end
                            local.get 12
                            if  ;; label = @13
                              block  ;; label = @14
                                local.get 12
                                i32.const 4
                                i32.sub
                                local.tee 10
                                i32.load
                                local.tee 1
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 12
                                local.get 1
                                i32.const 20
                                i32.mul
                                local.tee 4
                                i32.add
                                local.set 1
                                local.get 4
                                i32.const 20
                                i32.sub
                                local.tee 4
                                i32.const 20
                                i32.div_u
                                local.set 5
                                local.get 4
                                i32.const 60
                                i32.ge_u
                                if  ;; label = @15
                                  local.get 1
                                  i32.const 80
                                  i32.sub
                                  local.set 13
                                  local.get 1
                                  i32.const 60
                                  i32.sub
                                  local.set 17
                                  local.get 1
                                  i32.const 40
                                  i32.sub
                                  local.set 20
                                  local.get 1
                                  i32.const 20
                                  i32.sub
                                  local.set 21
                                  local.get 1
                                  local.get 5
                                  i32.const 1
                                  i32.add
                                  local.tee 23
                                  i32.const 536870908
                                  i32.and
                                  local.tee 7
                                  i32.const -20
                                  i32.mul
                                  i32.add
                                  local.set 1
                                  i32.const 0
                                  local.set 4
                                  loop  ;; label = @16
                                    local.get 13
                                    local.get 4
                                    i32.const -20
                                    i32.mul
                                    local.tee 5
                                    i32.add
                                    local.tee 24
                                    local.get 5
                                    local.get 17
                                    i32.add
                                    local.tee 31
                                    local.get 5
                                    local.get 20
                                    i32.add
                                    local.tee 32
                                    local.get 5
                                    local.get 21
                                    i32.add
                                    local.tee 5
                                    v128.load32_zero
                                    v128.load32_lane 1
                                    v128.load32_lane 2
                                    v128.load32_lane 3
                                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                    i32x4.ne
                                    local.tee 33
                                    i32x4.extract_lane 0
                                    i32.const 1
                                    i32.and
                                    if  ;; label = @17
                                      local.get 5
                                      i32.const 0
                                      i32.store
                                    end
                                    local.get 33
                                    i32x4.extract_lane 1
                                    i32.const 1
                                    i32.and
                                    if  ;; label = @17
                                      local.get 32
                                      i32.const 0
                                      i32.store
                                    end
                                    local.get 33
                                    i32x4.extract_lane 2
                                    i32.const 1
                                    i32.and
                                    if  ;; label = @17
                                      local.get 31
                                      i32.const 0
                                      i32.store
                                    end
                                    local.get 33
                                    i32x4.extract_lane 3
                                    i32.const 1
                                    i32.and
                                    if  ;; label = @17
                                      local.get 24
                                      i32.const 0
                                      i32.store
                                    end
                                    local.get 4
                                    i32.const 4
                                    i32.add
                                    local.tee 4
                                    local.get 7
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                  local.get 7
                                  local.get 23
                                  i32.eq
                                  br_if 1 (;@14;)
                                end
                                loop  ;; label = @15
                                  local.get 1
                                  i32.const 20
                                  i32.sub
                                  local.tee 1
                                  i32.load
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const 0
                                    i32.store
                                  end
                                  local.get 1
                                  local.get 12
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 10
                              call $free
                            end
                            local.get 9
                            i32.load offset=28
                            local.set 7
                          end
                          local.get 9
                          i32.load offset=32
                          local.tee 4
                          local.get 7
                          i32.const 1
                          i32.sub
                          local.get 16
                          i32.and
                          local.tee 1
                          i32.const 20
                          i32.mul
                          i32.add
                          local.set 5
                          loop  ;; label = @12
                            local.get 5
                            i32.load
                            local.tee 10
                            i32.eqz
                            if  ;; label = @13
                              local.get 5
                              i32.const 0
                              i32.store offset=16
                              local.get 5
                              i64.const 0
                              i64.store offset=8 align=4
                              local.get 5
                              local.get 19
                              i32.store offset=4
                              local.get 5
                              local.get 16
                              i32.store
                              local.get 9
                              local.get 9
                              i32.load offset=24
                              i32.const 1
                              i32.add
                              i32.store offset=24
                              local.get 5
                              i32.const 4
                              i32.add
                              local.set 1
                              br 2 (;@11;)
                            end
                            block  ;; label = @13
                              local.get 10
                              local.get 16
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 5
                              i32.load offset=4
                              local.get 19
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 5
                              i32.const 0
                              i32.store offset=16
                              local.get 5
                              i64.const 0
                              i64.store offset=8 align=4
                              local.get 5
                              local.get 16
                              i32.store
                              local.get 5
                              i32.const 4
                              i32.add
                              local.set 1
                              br 2 (;@11;)
                            end
                            local.get 4
                            local.get 1
                            local.get 7
                            i32.const 0
                            local.get 1
                            i32.const 0
                            i32.le_s
                            select
                            i32.add
                            i32.const 1
                            i32.sub
                            local.tee 1
                            i32.const 20
                            i32.mul
                            i32.add
                            local.set 5
                            br 0 (;@12;)
                          end
                          unreachable
                        end
                        local.get 1
                        local.get 1
                        i32.load offset=4
                        local.get 15
                        i32.load offset=20
                        i32.add
                        i32.store offset=4
                        local.get 15
                        i32.const 12
                        i32.add
                        local.get 19
                        i32.load offset=20
                        call $fn_1037
                        local.get 18
                        i32.const 4
                        i32.add
                        local.tee 18
                        local.get 22
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      br 2 (;@7;)
                    end
                    local.get 15
                    i32.const 24
                    i32.add
                    local.get 26
                    i32.load offset=12
                    local.tee 1
                    local.get 1
                    i32.load
                    i32.load offset=72
                    call_indirect (type 2)
                    local.get 15
                    i32.load offset=28
                    local.tee 4
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 15
                    i32.load offset=24
                    local.tee 1
                    local.get 4
                    i32.const 72
                    i32.mul
                    i32.add
                    local.set 4
                    loop  ;; label = @9
                      local.get 15
                      i32.const 12
                      i32.add
                      local.get 1
                      i32.load offset=68
                      call $fn_1037
                      local.get 1
                      i32.const 72
                      i32.add
                      local.tee 1
                      local.get 4
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    br 1 (;@7;)
                  end
                  i32.const 1
                  local.get 26
                  i32.load offset=12
                  local.tee 19
                  i32.const 16
                  i32.shr_u
                  local.get 19
                  i32.xor
                  i32.const -2048144789
                  i32.mul
                  local.tee 1
                  i32.const 13
                  i32.shr_u
                  local.get 1
                  i32.xor
                  i32.const -1028477387
                  i32.mul
                  local.tee 1
                  i32.const 16
                  i32.shr_u
                  local.get 1
                  i32.xor
                  local.tee 1
                  local.get 1
                  i32.const 1
                  i32.le_u
                  select
                  local.set 16
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 15
                      i32.load offset=16
                      local.tee 9
                      i32.load offset=28
                      local.tee 7
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      local.get 16
                      local.get 7
                      i32.const 1
                      i32.sub
                      i32.and
                      local.set 1
                      local.get 9
                      i32.load offset=32
                      local.set 4
                      i32.const 0
                      local.set 5
                      loop  ;; label = @10
                        local.get 4
                        local.get 1
                        i32.const 20
                        i32.mul
                        i32.add
                        local.tee 10
                        i32.load
                        local.tee 12
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 12
                        local.get 16
                        i32.eq
                        if  ;; label = @11
                          local.get 10
                          i32.load offset=4
                          local.get 19
                          i32.eq
                          br_if 3 (;@8;)
                        end
                        local.get 1
                        local.get 7
                        i32.const 0
                        local.get 1
                        i32.const 0
                        i32.le_s
                        select
                        i32.add
                        i32.const 1
                        i32.sub
                        local.set 1
                        local.get 5
                        i32.const 1
                        i32.add
                        local.tee 5
                        local.get 7
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 7
                    i32.const 3
                    i32.mul
                    local.get 9
                    i32.load offset=24
                    i32.const 2
                    i32.shl
                    i32.le_s
                    if  ;; label = @9
                      local.get 9
                      i32.const 0
                      i32.store offset=24
                      local.get 9
                      i32.const 4
                      local.get 7
                      i32.const 1
                      i32.shl
                      local.get 7
                      i32.const 0
                      i32.le_s
                      select
                      local.tee 5
                      i32.store offset=28
                      local.get 9
                      i32.load offset=32
                      local.set 12
                      i32.const -1
                      local.get 5
                      i64.extend_i32_u
                      i64.const 20
                      i64.mul
                      local.tee 34
                      i32.wrap_i64
                      i32.const 4
                      i32.or
                      local.get 34
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      select
                      call $allocate_or_abort_207
                      local.tee 1
                      local.get 5
                      i32.store
                      local.get 1
                      i32.const 4
                      i32.add
                      local.set 4
                      block  ;; label = @10
                        local.get 5
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 4
                        local.set 1
                        local.get 5
                        i32.const 20
                        i32.mul
                        local.tee 10
                        i32.const 20
                        i32.sub
                        local.tee 18
                        i32.const 20
                        i32.div_u
                        local.tee 5
                        i32.const 7
                        i32.and
                        i32.const 7
                        i32.ne
                        if  ;; label = @11
                          local.get 5
                          i32.const 1
                          i32.add
                          i32.const 7
                          i32.and
                          local.set 13
                          i32.const 0
                          local.set 5
                          loop  ;; label = @12
                            local.get 1
                            i32.const 0
                            i32.store
                            local.get 1
                            i32.const 20
                            i32.add
                            local.set 1
                            local.get 5
                            i32.const 1
                            i32.add
                            local.tee 5
                            local.get 13
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 18
                        i32.const 140
                        i32.lt_u
                        br_if 0 (;@10;)
                        local.get 4
                        local.get 10
                        i32.add
                        local.set 5
                        loop  ;; label = @11
                          local.get 1
                          i32.const 0
                          i32.store offset=140
                          local.get 1
                          i32.const 0
                          i32.store offset=120
                          local.get 1
                          i32.const 0
                          i32.store offset=100
                          local.get 1
                          i32.const 0
                          i32.store offset=80
                          local.get 1
                          i32.const 0
                          i32.store offset=60
                          local.get 1
                          i32.const 0
                          i32.store offset=40
                          local.get 1
                          i32.const 0
                          i32.store offset=20
                          local.get 1
                          i32.const 0
                          i32.store
                          local.get 1
                          i32.const 160
                          i32.add
                          local.tee 1
                          local.get 5
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 9
                      local.get 4
                      i32.store offset=32
                      i32.const 0
                      local.set 5
                      local.get 7
                      i32.const 0
                      i32.gt_s
                      if  ;; label = @10
                        loop  ;; label = @11
                          block  ;; label = @12
                            local.get 12
                            local.get 5
                            i32.const 20
                            i32.mul
                            i32.add
                            local.tee 18
                            i32.load
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 9
                            i32.load offset=28
                            local.tee 13
                            i32.const 0
                            i32.le_s
                            br_if 0 (;@12;)
                            i32.const 1
                            local.get 18
                            i32.load offset=4
                            local.tee 20
                            i32.const 16
                            i32.shr_u
                            local.get 20
                            i32.xor
                            i32.const -2048144789
                            i32.mul
                            local.tee 1
                            i32.const 13
                            i32.shr_u
                            local.get 1
                            i32.xor
                            i32.const -1028477387
                            i32.mul
                            local.tee 1
                            i32.const 16
                            i32.shr_u
                            local.get 1
                            i32.xor
                            local.tee 1
                            local.get 1
                            i32.const 1
                            i32.le_u
                            select
                            local.tee 17
                            local.get 13
                            i32.const 1
                            i32.sub
                            i32.and
                            local.set 1
                            local.get 9
                            i32.load offset=32
                            local.set 21
                            i32.const 0
                            local.set 4
                            loop  ;; label = @13
                              local.get 21
                              local.get 1
                              i32.const 20
                              i32.mul
                              i32.add
                              local.tee 10
                              i32.load
                              local.tee 22
                              i32.eqz
                              if  ;; label = @14
                                local.get 10
                                local.get 18
                                v128.load offset=4 align=4
                                v128.store offset=4 align=4
                                local.get 10
                                local.get 17
                                i32.store
                                local.get 9
                                local.get 9
                                i32.load offset=24
                                i32.const 1
                                i32.add
                                i32.store offset=24
                                br 2 (;@12;)
                              end
                              block  ;; label = @14
                                local.get 17
                                local.get 22
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 10
                                i32.load offset=4
                                local.get 20
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 10
                                i32.const 0
                                i32.store
                                local.get 10
                                local.get 18
                                v128.load offset=4 align=4
                                v128.store offset=4 align=4
                                local.get 10
                                local.get 17
                                i32.store
                                br 2 (;@12;)
                              end
                              local.get 1
                              local.get 13
                              i32.const 0
                              local.get 1
                              i32.const 0
                              i32.le_s
                              select
                              i32.add
                              i32.const 1
                              i32.sub
                              local.set 1
                              local.get 4
                              i32.const 1
                              i32.add
                              local.tee 4
                              local.get 13
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 5
                          i32.const 1
                          i32.add
                          local.tee 5
                          local.get 7
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 12
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 12
                          i32.const 4
                          i32.sub
                          local.tee 10
                          i32.load
                          local.tee 1
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 12
                          local.get 1
                          i32.const 20
                          i32.mul
                          local.tee 4
                          i32.add
                          local.set 1
                          local.get 4
                          i32.const 20
                          i32.sub
                          local.tee 4
                          i32.const 20
                          i32.div_u
                          local.set 5
                          local.get 4
                          i32.const 60
                          i32.ge_u
                          if  ;; label = @12
                            local.get 1
                            i32.const 80
                            i32.sub
                            local.set 18
                            local.get 1
                            i32.const 60
                            i32.sub
                            local.set 13
                            local.get 1
                            i32.const 40
                            i32.sub
                            local.set 17
                            local.get 1
                            i32.const 20
                            i32.sub
                            local.set 20
                            local.get 1
                            local.get 5
                            i32.const 1
                            i32.add
                            local.tee 21
                            i32.const 536870908
                            i32.and
                            local.tee 7
                            i32.const -20
                            i32.mul
                            i32.add
                            local.set 1
                            i32.const 0
                            local.set 4
                            loop  ;; label = @13
                              local.get 18
                              local.get 4
                              i32.const -20
                              i32.mul
                              local.tee 5
                              i32.add
                              local.tee 22
                              local.get 5
                              local.get 13
                              i32.add
                              local.tee 23
                              local.get 5
                              local.get 17
                              i32.add
                              local.tee 24
                              local.get 5
                              local.get 20
                              i32.add
                              local.tee 5
                              v128.load32_zero
                              v128.load32_lane 1
                              v128.load32_lane 2
                              v128.load32_lane 3
                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                              i32x4.ne
                              local.tee 33
                              i32x4.extract_lane 0
                              i32.const 1
                              i32.and
                              if  ;; label = @14
                                local.get 5
                                i32.const 0
                                i32.store
                              end
                              local.get 33
                              i32x4.extract_lane 1
                              i32.const 1
                              i32.and
                              if  ;; label = @14
                                local.get 24
                                i32.const 0
                                i32.store
                              end
                              local.get 33
                              i32x4.extract_lane 2
                              i32.const 1
                              i32.and
                              if  ;; label = @14
                                local.get 23
                                i32.const 0
                                i32.store
                              end
                              local.get 33
                              i32x4.extract_lane 3
                              i32.const 1
                              i32.and
                              if  ;; label = @14
                                local.get 22
                                i32.const 0
                                i32.store
                              end
                              local.get 4
                              i32.const 4
                              i32.add
                              local.tee 4
                              local.get 7
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            local.get 7
                            local.get 21
                            i32.eq
                            br_if 1 (;@11;)
                          end
                          loop  ;; label = @12
                            local.get 1
                            i32.const 20
                            i32.sub
                            local.tee 1
                            i32.load
                            if  ;; label = @13
                              local.get 1
                              i32.const 0
                              i32.store
                            end
                            local.get 1
                            local.get 12
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 10
                        call $free
                      end
                      local.get 9
                      i32.load offset=28
                      local.set 7
                    end
                    local.get 9
                    i32.load offset=32
                    local.tee 4
                    local.get 7
                    i32.const 1
                    i32.sub
                    local.get 16
                    i32.and
                    local.tee 1
                    i32.const 20
                    i32.mul
                    i32.add
                    local.set 5
                    loop  ;; label = @9
                      local.get 5
                      i32.load
                      local.tee 10
                      i32.eqz
                      if  ;; label = @10
                        local.get 5
                        i32.const 0
                        i32.store offset=16
                        local.get 5
                        i64.const 0
                        i64.store offset=8 align=4
                        local.get 5
                        local.get 19
                        i32.store offset=4
                        local.get 5
                        local.get 16
                        i32.store
                        local.get 9
                        local.get 9
                        i32.load offset=24
                        i32.const 1
                        i32.add
                        i32.store offset=24
                        br 2 (;@8;)
                      end
                      block  ;; label = @10
                        local.get 10
                        local.get 16
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 5
                        i32.load offset=4
                        local.get 19
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 5
                        i32.const 0
                        i32.store offset=16
                        local.get 5
                        i64.const 0
                        i64.store offset=8 align=4
                        local.get 5
                        local.get 16
                        i32.store
                        br 2 (;@8;)
                      end
                      local.get 4
                      local.get 1
                      local.get 7
                      i32.const 0
                      local.get 1
                      i32.const 0
                      i32.le_s
                      select
                      i32.add
                      i32.const 1
                      i32.sub
                      local.tee 1
                      i32.const 20
                      i32.mul
                      i32.add
                      local.set 5
                      br 0 (;@9;)
                    end
                    unreachable
                  end
                  local.get 15
                  i32.const 12
                  i32.add
                  local.get 19
                  i32.load offset=20
                  call $fn_1037
                end
                local.get 15
                i32.const 12
                i32.add
                local.get 26
                call $fn_786
                drop
                local.get 27
                i32.const 4
                i32.add
                local.tee 27
                local.get 30
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 3
            i32.load
            local.tee 3
            br_if 0 (;@4;)
          end
          local.get 15
          i32.const 32
          i32.add
          global.set 0
          local.get 25
          local.set 3
          local.get 8
          i32.load offset=20
          local.set 1
          local.get 11
          i64.const 0
          i64.store offset=4 align=4
          local.get 11
          local.get 1
          i32.store
          local.get 0
          i32.const 8
          i32.add
          local.set 4
          block  ;; label = @4
            loop  ;; label = @5
              local.get 1
              i32.load offset=8
              i32.load offset=12
              br_if 1 (;@4;)
              local.get 1
              local.get 0
              i32.load offset=4
              local.tee 1
              i32.store offset=16
              local.get 11
              local.get 4
              local.get 1
              local.get 3
              call $fn_5352
              local.get 8
              i32.load offset=20
              local.tee 1
              i32.const 0
              i32.store offset=16
              br_if 0 (;@5;)
            end
            local.get 1
            i32.load offset=8
            i32.load offset=12
            drop
          end
          local.get 3
          if  ;; label = @4
            local.get 3
            call $fn_3385
            call $free
          end
          local.get 28
          local.get 29
          i32.store offset=4
          local.get 11
          i32.const -64
          i32.sub
          global.set 0
          br 2 (;@1;)
        end
        local.get 8
        i32.const 0
        i32.store8 offset=51
        local.get 8
        i32.const 0
        i32.store8 offset=40
      end
      i32.const 0
      local.set 0
      local.get 8
      i32.load offset=20
      i32.load offset=8
      i32.const 0
      i32.store offset=12
      local.get 6
      local.get 1
      i32.store
      local.get 6
      local.get 6
      i32.load offset=64
      local.get 6
      i32.const -64
      i32.sub
      local.get 6
      i32.load8_s offset=75
      i32.const 0
      i32.lt_s
      select
      i32.store offset=4
      i32.const 116779
      local.get 6
      call $fn_423
      local.get 6
      i32.load8_s offset=75
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 6
        i32.load offset=72
        drop
        local.get 6
        i32.load offset=64
        call $free
      end
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=8
      local.tee 1
      if  ;; label = @2
        local.get 1
        local.tee 0
        local.get 3
        i32.load offset=12
        local.tee 4
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            i32.const 4
            i32.sub
            local.tee 4
            i32.load
            local.set 0
            local.get 4
            i32.const 0
            i32.store
            local.get 0
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 1
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          i32.load offset=8
          local.set 0
        end
        local.get 3
        local.get 1
        i32.store offset=12
        local.get 3
        i32.load offset=16
        drop
        local.get 0
        call $free
      end
      local.get 3
      i32.load offset=4
      local.set 1
      i32.const 0
      local.set 0
      local.get 3
      i32.const 0
      i32.store offset=4
      local.get 1
      if  ;; label = @2
        local.get 1
        call $fn_646
        call $free
      end
      local.get 3
      call $free
    end
    local.get 6
    i32.const 224
    i32.add
    global.set 0
    local.get 14
    i32.load8_s offset=27
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 14
      i32.load offset=24
      drop
      local.get 14
      i32.load offset=16
      call $free
    end
    block  ;; label = @1
      local.get 0
      if  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 2
        local.set 4
        block  ;; label = @3
          local.get 2
          local.get 0
          i32.load offset=12
          local.tee 1
          i32.eq
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 4
            i32.load
            i32.load offset=8
            i32.const 2
            i32.eq
            br_if 1 (;@3;)
            local.get 4
            i32.const 4
            i32.add
            local.tee 4
            local.get 1
            i32.ne
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          local.get 1
          local.get 4
          i32.eq
          br_if 0 (;@3;)
          local.get 4
          i32.const 4
          i32.add
          local.tee 3
          local.get 1
          i32.eq
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 3
            i32.load
            local.tee 8
            i32.load offset=8
            i32.const 2
            i32.ne
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store
              local.get 4
              i32.load
              local.set 2
              local.get 4
              local.get 8
              i32.store
              local.get 2
              if  ;; label = @6
                local.get 2
                local.get 2
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 4
              i32.const 4
              i32.add
              local.set 4
            end
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
            local.get 1
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 0
          i32.load offset=8
          local.set 2
          local.get 0
          i32.load offset=12
          local.set 1
        end
        local.get 1
        local.get 4
        i32.ne
        if  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 1
            local.get 4
            local.get 1
            local.get 4
            i32.sub
            i32.add
            local.tee 2
            i32.eq
            if  ;; label = @5
              local.get 4
              local.set 3
              local.get 1
              br 1 (;@4;)
            end
            local.get 4
            local.set 3
            loop  ;; label = @5
              local.get 2
              i32.load
              local.set 5
              local.get 2
              i32.const 0
              i32.store
              local.get 3
              i32.load
              local.set 8
              local.get 3
              local.get 5
              i32.store
              local.get 8
              if  ;; label = @6
                local.get 8
                local.get 8
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 2
              i32.load offset=4
              local.set 5
              local.get 2
              i32.const 0
              i32.store offset=4
              local.get 3
              i32.load offset=4
              local.set 8
              local.get 3
              local.get 5
              i32.store offset=4
              local.get 8
              if  ;; label = @6
                local.get 8
                local.get 8
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 3
              i32.const 8
              i32.add
              local.set 3
              local.get 2
              i32.const 8
              i32.add
              local.tee 2
              local.get 1
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 0
            i32.load offset=12
          end
          local.set 2
          local.get 2
          local.get 4
          local.get 3
          local.get 4
          i32.sub
          i32.add
          local.tee 1
          i32.ne
          if  ;; label = @4
            loop  ;; label = @5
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
              if  ;; label = @6
                local.get 3
                local.get 3
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 1
              local.get 2
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 0
          local.get 1
          i32.store offset=12
          local.get 0
          i32.load offset=8
          local.set 2
        end
        block  ;; label = @3
          local.get 1
          local.get 2
          i32.sub
          local.tee 3
          local.get 0
          i32.load offset=16
          local.get 2
          i32.sub
          i32.ge_u
          br_if 0 (;@3;)
          local.get 3
          i32.const 2
          i32.shr_s
          local.set 4
          local.get 1
          local.get 2
          i32.eq
          if (result i32)  ;; label = @4
            i32.const 0
          else
            local.get 4
            i32.const 1073741824
            i32.ge_u
            br_if 3 (;@1;)
            local.get 3
            call $allocate_or_abort_207
          end
          local.get 3
          i32.add
          local.tee 1
          local.get 4
          i32.const 2
          i32.shl
          i32.sub
          local.set 4
          local.get 3
          if  ;; label = @4
            local.get 4
            local.get 2
            local.get 3
            memory.copy
          end
          local.get 0
          local.get 1
          i32.store offset=16
          local.get 0
          local.get 1
          i32.store offset=12
          local.get 0
          local.get 4
          i32.store offset=8
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          call $free
        end
        local.get 14
        i32.const 32
        i32.add
        global.set 0
        local.get 0
        return
      end
      local.get 14
      local.get 2
      i32.const 2
      i32.sub
      i32.const 255
      i32.and
      local.tee 0
      i32.const 8
      i32.gt_u
      if (result i32)  ;; label = @2
        i32.const 46881
      else
        local.get 0
        i32.const 2
        i32.shl
        i32.const 934312
        i32.add
        i32.load
      end
      i32.store offset=8
      local.get 14
      i32.const 152
      i32.store offset=4
      local.get 14
      i32.const 43841
      i32.store
      i32.const 121734
      local.get 14
      call $fn_231
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 1122
  (func $fn_1122 (type 2) (param i32 i32)
    (local i32 i32 i32)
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
                              local.get 1
                              i32.const 2
                              i32.sub
                              br_table 0 (;@13;) 1 (;@12;) 2 (;@11;) 3 (;@10;) 4 (;@9;) 5 (;@8;) 6 (;@7;) 7 (;@6;) 8 (;@5;) 9 (;@4;)
                            end
                            local.get 0
                            i32.const 12344
                            call $allocate_or_abort_207
                            local.tee 1
                            i32.store
                            local.get 0
                            i64.const -9223319019778461644
                            i64.store offset=4 align=4
                            local.get 1
                            i32.const 316592
                            i32.const 12340
                            memory.copy
                            local.get 1
                            i32.const 0
                            i32.store8 offset=12340
                            return
                          end
                          local.get 0
                          i32.const 2424
                          call $allocate_or_abort_207
                          local.tee 1
                          i32.store
                          local.get 0
                          i64.const -9223361625854047881
                          i64.store offset=4 align=4
                          local.get 1
                          i32.const 328944
                          i32.const 2423
                          memory.copy
                          local.get 1
                          i32.const 0
                          i32.store8 offset=2423
                          return
                        end
                        local.get 0
                        i32.const 352
                        call $allocate_or_abort_207
                        local.tee 1
                        i32.store
                        local.get 0
                        i64.const -9223370525026287268
                        i64.store offset=4 align=4
                        local.get 1
                        i32.const 331376
                        i32.const 348
                        memory.copy
                        local.get 1
                        i32.const 0
                        i32.store8 offset=348
                        return
                      end
                      local.get 0
                      i32.const 6584
                      call $allocate_or_abort_207
                      local.tee 1
                      i32.store
                      local.get 0
                      i64.const -9223343758790092361
                      i64.store offset=4 align=4
                      local.get 1
                      i32.const 331728
                      i32.const 6583
                      memory.copy
                      local.get 1
                      i32.const 0
                      i32.store8 offset=6583
                      return
                    end
                    local.get 0
                    i32.const 160
                    call $allocate_or_abort_207
                    local.tee 1
                    i32.store
                    local.get 0
                    i64.const -9223371349660008291
                    i64.store offset=4 align=4
                    local.get 1
                    i32.const 338320
                    i32.const 157
                    memory.copy
                    local.get 1
                    i32.const 0
                    i32.store8 offset=157
                    return
                  end
                  local.get 0
                  i32.const 3392
                  call $allocate_or_abort_207
                  local.tee 1
                  i32.store
                  local.get 0
                  i64.const -9223357468325704385
                  i64.store offset=4 align=4
                  local.get 1
                  i32.const 338480
                  i32.const 3391
                  memory.copy
                  local.get 1
                  i32.const 0
                  i32.store8 offset=3391
                  return
                end
                local.get 0
                i32.const 168
                call $allocate_or_abort_207
                local.tee 1
                i32.store
                local.get 0
                i64.const -9223371315300269913
                i64.store offset=4 align=4
                local.get 1
                i32.const 341872
                i32.const 167
                memory.copy
                local.get 1
                i32.const 0
                i32.store8 offset=167
                return
              end
              i32.const 934304
              i32.load
              local.tee 3
              i32.eqz
              br_if 4 (;@1;)
              local.get 3
              call $fn_218
              local.tee 2
              i32.const 2147483640
              i32.ge_u
              br_if 2 (;@3;)
              br 3 (;@2;)
            end
            i32.const 934308
            i32.load
            local.tee 3
            if  ;; label = @5
              local.get 3
              call $fn_218
              local.tee 2
              i32.const 2147483640
              i32.ge_u
              br_if 2 (;@3;)
              br 3 (;@2;)
            end
            br 3 (;@1;)
          end
          unreachable
        end
        call $fn_225
        unreachable
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 11
          i32.ge_u
          if  ;; label = @4
            local.get 2
            i32.const 7
            i32.or
            local.tee 4
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 1
            local.get 0
            local.get 4
            i32.const 2147483647
            i32.sub
            i32.store offset=8
            local.get 0
            local.get 1
            i32.store
            local.get 0
            local.get 2
            i32.store offset=4
            local.get 1
            local.set 0
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          i32.store8 offset=11
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        local.get 2
        memory.copy
      end
      local.get 0
      local.get 2
      i32.add
      i32.const 0
      i32.store8
      return
    end
    local.get 0
    i32.const 0
    i32.store8
    local.get 0
    i32.const 0
    i32.store8 offset=11)
  ;; Function 1123
  ;; Public source: SkSL::ProgramUsage::get(SkSL::Variable const&) const | src/sksl/analysis/SkSLProgramUsage.cpp | match: exact
  (func $fn_1123 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    i32.const 1
    local.get 2
    i32.const 16
    i32.shr_u
    local.get 2
    i32.xor
    i32.const -2048144789
    i32.mul
    local.tee 3
    i32.const 13
    i32.shr_u
    local.get 3
    i32.xor
    i32.const -1028477387
    i32.mul
    local.tee 3
    i32.const 16
    i32.shr_u
    local.get 3
    i32.xor
    local.tee 3
    local.get 3
    i32.const 1
    i32.le_u
    select
    local.tee 4
    local.get 1
    i32.load offset=28
    local.tee 5
    i32.const 1
    i32.sub
    i32.and
    local.set 3
    local.get 1
    i32.load offset=32
    local.set 6
    loop  ;; label = @1
      block  ;; label = @2
        local.get 6
        local.get 3
        i32.const 20
        i32.mul
        i32.add
        local.tee 1
        i32.load
        local.get 4
        i32.eq
        if  ;; label = @3
          local.get 1
          i32.load offset=4
          local.get 2
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 3
        local.get 5
        i32.const 0
        local.get 3
        i32.const 0
        i32.le_s
        select
        i32.add
        i32.const 1
        i32.sub
        local.set 3
        br 1 (;@1;)
      end
    end
    local.get 0
    local.get 1
    i64.load offset=8 align=4
    i64.store align=4
    local.get 0
    local.get 1
    i32.load offset=16
    i32.store offset=8)
  ;; Function 1124
  ;; Public source: std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>> std::__2::operator+[abi:nn190106]<char, std::__2::char_traits<char>, std::__2::allocator<char>>(std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>&&, char const*) | src/sksl/codegen/SkSLMetalCodeGenerator.cpp (shared by several files) | match: exact
  (func $fn_1124 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 2
    call $fn_218
    call $fn_212
    local.tee 1
    i64.load align=4
    i64.store align=4
    local.get 0
    local.get 1
    i32.load offset=8
    i32.store offset=8
    local.get 1
    i64.const 0
    i64.store align=4
    local.get 1
    i32.const 0
    i32.store offset=8)
  ;; Function 1125
  ;; Public source: SkSL::SymbolTable::lookup(SkSL::SymbolTable::SymbolKey const&) const | src/sksl/ir/SkSLSymbolTable.cpp | match: exact
  (func $fn_1125 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    i32.const 1
    local.get 1
    i32.load offset=8
    local.tee 2
    local.get 2
    i32.const 1
    i32.le_u
    select
    local.set 3
    local.get 1
    i64.load align=4
    local.tee 10
    i64.const 32
    i64.shr_u
    local.tee 11
    i32.wrap_i64
    local.set 6
    local.get 10
    i32.wrap_i64
    local.set 7
    block  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=28
          local.tee 2
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 2
          i32.const 1
          i32.sub
          local.get 3
          i32.and
          local.set 1
          local.get 0
          i32.load offset=32
          local.set 8
          i32.const 0
          local.set 4
          loop  ;; label = @4
            local.get 8
            local.get 1
            i32.const 20
            i32.mul
            i32.add
            local.tee 5
            i32.load
            local.tee 9
            i32.eqz
            br_if 1 (;@3;)
            block  ;; label = @5
              local.get 3
              local.get 9
              i32.ne
              br_if 0 (;@5;)
              local.get 11
              local.get 5
              i64.load offset=4 align=4
              local.tee 10
              i64.const 32
              i64.shr_u
              i64.ne
              br_if 0 (;@5;)
              local.get 7
              local.get 10
              i32.wrap_i64
              local.get 6
              call $fn_219
              i32.eqz
              br_if 4 (;@1;)
            end
            local.get 1
            local.get 2
            i32.const 0
            local.get 1
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 1
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load
        local.tee 0
        br_if 0 (;@2;)
      end
      i32.const 0
      return
    end
    local.get 5
    i32.load offset=16)
  ;; Function 1126
  ;; Public source: SkRegion::SkRegion(SkIRect const&) | src/core/SkRegion.cpp | match: exact
  (func $fn_1126 (type 3) (param i32 i32) (result i32)
    (local i64 i64 i32)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    i32.const -1
    i32.store offset=16
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i64.load32_s offset=12
        local.tee 2
        i64.const 2147483647
        i64.eq
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=8
        local.tee 4
        i32.const 2147483647
        i32.eq
        br_if 0 (;@2;)
        local.get 4
        i64.extend_i32_s
        local.get 1
        i64.load32_s
        i64.sub
        local.tee 3
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 2
        local.get 1
        i64.load32_s offset=4
        i64.sub
        local.tee 2
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 2
        local.get 3
        i64.or
        i64.const 2147483648
        i64.lt_u
        br_if 1 (;@1;)
      end
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 0
      i32.const -1
      i32.store offset=16
      local.get 0
      return
    end
    local.get 0
    local.get 1
    v128.load align=4
    v128.store align=4
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 0)
  ;; Function 1127
  (func $fn_1127 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    i32.load
    local.set 1
    local.get 0
    local.get 2
    i32.load offset=20
    i32.store offset=12
    local.get 0
    i32.const 50
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 0
    i32.store8 offset=20
    local.get 0
    local.get 2
    i32.store offset=16
    local.get 0
    i32.const 929008
    i32.store
    local.get 0)
  ;; Function 1128
  ;; Public source: SkFont::textToGlyphs(void const*, unsigned long, SkTextEncoding, SkSpan<unsigned short, 4294967295ul>) const | src/core/SkFont.cpp | match: exact
  ;; Direct callers in the API: pencil_canvas_draw_simple_text, pencil_font_count_text, pencil_font_get_glyphs, pencil_text_blob_make_from_rsxform
  (func $fn_1128 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load
    local.get 5
    local.get 4
    i64.load align=4
    local.tee 6
    i64.store
    local.get 5
    local.get 6
    i64.store offset=8
    local.get 1
    local.get 2
    local.get 3
    local.get 5
    call $fn_3438
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1129
  ;; Public source: (anonymous namespace)::colrv1_transform(FT_FaceRec_*, FT_COLR_Paint_ const&, SkCanvas*, SkMatrix*) | src/ports/SkFontHost_FreeType_common.cpp | match: likely
  (func $fn_1129 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 f32 f32 f32 f32 v128)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i64.const 69784829952
    i64.store offset=80
    local.get 3
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=64
    local.get 3
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=48
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load
                i32.const 12
                i32.sub
                i32.const 31
                i32.rotl
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 3 (;@3;) 5 (;@1;) 4 (;@2;) 5 (;@1;)
              end
              local.get 0
              v128.load offset=12 align=4
              local.set 10
              local.get 0
              i32.load offset=28
              local.set 4
              local.get 0
              i32.load offset=32
              local.set 0
              local.get 3
              i64.const 550821167104
              i64.store offset=80
              local.get 3
              i64.const 0
              i64.store offset=72
              local.get 3
              local.get 0
              f32.convert_i32_s
              f32.const -0x1p-16 (;=-1.52588e-05;)
              f32.mul
              f32.store offset=68
              local.get 3
              local.get 4
              f32.convert_i32_s
              f32.const 0x1p-16 (;=1.52588e-05;)
              f32.mul
              f32.store offset=64
              local.get 3
              local.get 10
              f32x4.convert_i32x4_s
              v128.const i32x4 0x37800000 0xb7800000 0x37800000 0xb7800000
              f32x4.mul
              v128.store offset=48
              br 4 (;@1;)
            end
            local.get 0
            i32.load offset=12
            local.set 4
            local.get 0
            i32.load offset=16
            local.set 0
            local.get 3
            i64.const 69784829952
            i64.store offset=32
            local.get 3
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=16
            local.get 3
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store
            local.get 3
            local.get 4
            f32.convert_i32_s
            f32.const 0x1p-16 (;=1.52588e-05;)
            f32.mul
            local.get 0
            f32.convert_i32_s
            f32.const -0x1p-16 (;=-1.52588e-05;)
            f32.mul
            call $fn_292
            local.get 3
            local.get 3
            i64.load offset=32
            i64.store offset=80
            local.get 3
            i32.const -64
            i32.sub
            local.get 3
            v128.load offset=16
            v128.store
            local.get 3
            local.get 3
            v128.load
            v128.store offset=48
            br 3 (;@1;)
          end
          local.get 0
          i32.load offset=16
          f32.convert_i32_s
          f32.const 0x1p-16 (;=1.52588e-05;)
          f32.mul
          local.set 6
          local.get 0
          i32.load offset=20
          f32.convert_i32_s
          f32.const 0x1p-16 (;=1.52588e-05;)
          f32.mul
          local.set 8
          local.get 0
          i32.load offset=24
          f32.convert_i32_s
          f32.const -0x1p-16 (;=-1.52588e-05;)
          f32.mul
          local.set 9
          local.get 3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=12
              f32.convert_i32_s
              f32.const 0x1p-16 (;=1.52588e-05;)
              f32.mul
              local.tee 7
              f32.const 0x1p+0 (;=1;)
              f32.ne
              br_if 0 (;@5;)
              local.get 6
              f32.const 0x1p+0 (;=1;)
              f32.ne
              br_if 0 (;@5;)
              f32.const 0x0p+0 (;=0;)
              local.set 8
              f32.const 0x1p+0 (;=1;)
              local.set 7
              f32.const 0x1p+0 (;=1;)
              local.set 6
              f32.const 0x0p+0 (;=0;)
              local.set 9
              i32.const 16
              br 1 (;@4;)
            end
            local.get 8
            local.get 7
            local.get 8
            f32.mul
            f32.sub
            local.tee 8
            f32.const 0x0p+0 (;=0;)
            f32.ne
            local.get 9
            local.get 6
            local.get 9
            f32.mul
            f32.sub
            local.tee 9
            f32.const 0x0p+0 (;=0;)
            f32.ne
            i32.or
            i32.const 2
            i32.const 2
            i32.const 0
            local.get 6
            f32.const 0x1p+0 (;=1;)
            f32.ne
            select
            local.get 7
            f32.const 0x1p+0 (;=1;)
            f32.ne
            select
            i32.or
            local.tee 0
            i32.const 16
            i32.or
            local.get 0
            local.get 6
            f32.const 0x0p+0 (;=0;)
            f32.ne
            select
            local.get 0
            local.get 7
            f32.const 0x0p+0 (;=0;)
            f32.ne
            select
          end
          i32.store offset=84
          local.get 3
          i32.const 1065353216
          i32.store offset=80
          local.get 3
          i64.const 0
          i64.store offset=72 align=4
          local.get 3
          local.get 9
          f32.store offset=68
          local.get 3
          local.get 6
          f32.store offset=64
          local.get 3
          i32.const 0
          i32.store offset=60
          local.get 3
          local.get 8
          f32.store offset=56
          local.get 3
          i32.const 0
          i32.store offset=52
          local.get 3
          local.get 7
          f32.store offset=48
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=12
        local.set 4
        local.get 0
        i32.load offset=16
        local.set 5
        local.get 0
        i32.load offset=20
        local.set 0
        local.get 3
        i64.const 69784829952
        i64.store offset=32
        local.get 3
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=16
        local.get 3
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store
        local.get 3
        local.get 4
        f32.convert_i32_s
        f32.const -0x1p-16 (;=-1.52588e-05;)
        f32.mul
        f32.const 0x1.68p+7 (;=180;)
        f32.mul
        local.get 5
        f32.convert_i32_s
        f32.const 0x1p-16 (;=1.52588e-05;)
        f32.mul
        local.get 0
        f32.convert_i32_s
        f32.const -0x1p-16 (;=-1.52588e-05;)
        f32.mul
        call $set_rotation_matrix_5545
        local.get 3
        local.get 3
        i64.load offset=32
        i64.store offset=80
        local.get 3
        i32.const -64
        i32.sub
        local.get 3
        v128.load offset=16
        v128.store
        local.get 3
        local.get 3
        v128.load
        v128.store offset=48
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=16
      f32.convert_i32_s
      f32.const 0x1p-16 (;=1.52588e-05;)
      f32.mul
      f32.const -0x1.68p+7 (;=-180;)
      f32.mul
      f32.const 0x1.1df46ap-6 (;=0.0174533;)
      f32.mul
      call $fn_1056
      local.set 6
      f32.const 0x0p+0 (;=0;)
      local.get 0
      i32.load offset=12
      f32.convert_i32_s
      f32.const 0x1p-16 (;=1.52588e-05;)
      f32.mul
      f32.const 0x1.68p+7 (;=180;)
      f32.mul
      f32.const 0x1.1df46ap-6 (;=0.0174533;)
      f32.mul
      call $fn_1056
      local.tee 7
      local.get 7
      f32.abs
      f32.const 0x1p-12 (;=0.000244141;)
      f32.le
      select
      local.set 7
      local.get 0
      i32.load offset=20
      f32.convert_i32_s
      f32.const 0x1p-16 (;=1.52588e-05;)
      f32.mul
      local.set 8
      local.get 0
      i32.load offset=24
      f32.convert_i32_s
      f32.const -0x1p-16 (;=-1.52588e-05;)
      f32.mul
      local.set 9
      local.get 3
      i64.const 825699074048
      i64.store offset=80 align=4
      local.get 3
      i64.const 0
      i64.store offset=72 align=4
      local.get 3
      i32.const 1065353216
      i32.store offset=64
      local.get 3
      f32.const 0x0p+0 (;=0;)
      local.get 6
      local.get 6
      f32.abs
      f32.const 0x1p-12 (;=0.000244141;)
      f32.le
      select
      local.tee 6
      f32.store offset=60
      local.get 3
      local.get 7
      f32.store offset=52
      local.get 3
      i32.const 1065353216
      i32.store offset=48
      local.get 3
      local.get 8
      local.get 6
      f32.neg
      f32.mul
      f32.store offset=68
      local.get 3
      local.get 9
      local.get 7
      f32.neg
      f32.mul
      f32.store offset=56
    end
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 3
      i32.const 48
      i32.add
      call $canvas_concat_matrix_469
    end
    local.get 2
    if  ;; label = @1
      local.get 2
      local.get 3
      v128.load offset=48
      v128.store align=4
      local.get 2
      local.get 3
      i64.load offset=80
      i64.store offset=32 align=4
      local.get 2
      local.get 3
      i32.const -64
      i32.sub
      v128.load
      v128.store offset=16 align=4
    end
    local.get 3
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 1130
  (func $fn_1130 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 400
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 4
    i32.store offset=384
    local.get 5
    local.get 0
    i32.store offset=388
    local.get 3
    i32.load
    local.set 6
    local.get 3
    i32.const 4
    i32.add
    i32.const 1
    i32.const 0
    call $fn_250
    local.set 8
    block  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.load offset=4
        local.tee 9
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 1
        local.get 8
        local.get 6
        i32.const 16
        i32.shr_u
        local.get 6
        i32.xor
        i32.const -2048144789
        i32.mul
        local.tee 6
        i32.const 13
        i32.shr_u
        local.get 6
        i32.xor
        i32.const -1028477387
        i32.mul
        local.tee 6
        i32.const 16
        i32.shr_u
        i32.xor
        local.get 6
        i32.xor
        local.tee 6
        local.get 6
        i32.const 1
        i32.le_u
        select
        local.tee 11
        local.get 9
        i32.const 1
        i32.sub
        i32.and
        local.set 6
        local.get 3
        i32.load
        local.set 12
        local.get 4
        i32.load offset=8
        local.set 13
        local.get 3
        i32.load8_u offset=4
        local.set 14
        i32.const 0
        local.set 8
        loop  ;; label = @3
          local.get 13
          local.get 6
          i32.const 12
          i32.mul
          i32.add
          local.tee 10
          i32.load
          local.tee 15
          i32.eqz
          br_if 1 (;@2;)
          block  ;; label = @4
            local.get 11
            local.get 15
            i32.ne
            br_if 0 (;@4;)
            local.get 12
            local.get 10
            i32.load offset=4
            i32.ne
            br_if 0 (;@4;)
            local.get 14
            local.get 10
            i32.load8_u offset=8
            i32.ne
            br_if 0 (;@4;)
            br 3 (;@1;)
          end
          local.get 6
          local.get 9
          i32.const 0
          local.get 6
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.set 6
          local.get 8
          i32.const 1
          i32.add
          local.tee 8
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      local.get 3
      i64.load align=4
      call $fn_5519
      local.get 5
      local.get 3
      i32.store offset=344
      local.get 5
      i32.const 925032
      i32.store offset=336
      local.get 5
      i32.const 925032
      i32.store offset=360
      local.get 5
      local.get 5
      i32.const 384
      i32.add
      i32.store offset=340
      local.get 5
      local.get 5
      i64.load offset=340 align=4
      i64.store offset=364 align=4
      local.get 5
      local.get 5
      i32.const 336
      i32.add
      i32.store offset=352
      local.get 5
      local.get 5
      i32.const 360
      i32.add
      i32.store offset=376
      local.get 5
      local.get 3
      i64.load align=4
      local.tee 16
      i64.store offset=80
      local.get 5
      local.get 16
      i64.store offset=280
      block  ;; label = @2
        local.get 2
        local.get 5
        i32.const 80
        i32.add
        local.get 5
        i32.const 288
        i32.add
        call $fn_3523
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 0
        i64.load offset=32 align=4
        i64.store offset=272
        local.get 5
        local.get 0
        v128.load offset=16 align=4
        v128.store offset=256 align=8
        local.get 5
        local.get 0
        v128.load align=4
        v128.store offset=240 align=8
        local.get 5
        i32.const 925068
        i32.store offset=192
        local.get 5
        i32.const 925068
        i32.store offset=216
        local.get 5
        local.get 5
        i32.const 388
        i32.add
        i32.store offset=196
        local.get 5
        local.get 5
        i32.const 240
        i32.add
        i32.store offset=200
        local.get 5
        local.get 5
        i64.load offset=196 align=4
        i64.store offset=220 align=4
        local.get 5
        local.get 5
        i32.const 192
        i32.add
        i32.store offset=208
        local.get 5
        local.get 5
        i32.const 216
        i32.add
        i32.store offset=232
        i32.const 1
        local.set 7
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
                              local.get 5
                              i32.load offset=288
                              i32.const 1
                              i32.sub
                              br_table 0 (;@13;) 10 (;@3;) 9 (;@4;) 10 (;@3;) 9 (;@4;) 10 (;@3;) 9 (;@4;) 10 (;@3;) 9 (;@4;) 1 (;@12;) 2 (;@11;) 3 (;@10;) 9 (;@4;) 4 (;@9;) 9 (;@4;) 5 (;@8;) 9 (;@4;) 9 (;@4;) 9 (;@4;) 9 (;@4;) 9 (;@4;) 9 (;@4;) 9 (;@4;) 6 (;@7;) 9 (;@4;) 9 (;@4;) 9 (;@4;) 7 (;@6;) 9 (;@4;) 9 (;@4;) 9 (;@4;) 8 (;@5;) 9 (;@4;)
                            end
                            local.get 5
                            i32.const 316048
                            i64.load
                            i64.store offset=144
                            local.get 5
                            i32.const 292
                            i32.add
                            local.set 0
                            loop  ;; label = @13
                              local.get 2
                              local.get 0
                              local.get 5
                              i32.const 144
                              i32.add
                              call $fn_5706
                              local.tee 3
                              if  ;; label = @14
                                local.get 5
                                local.get 5
                                i64.load offset=144
                                local.tee 16
                                i64.store offset=184
                                local.get 5
                                local.get 16
                                i64.store offset=8
                                local.get 5
                                i32.load offset=388
                                local.get 1
                                local.get 2
                                local.get 5
                                i32.const 8
                                i32.add
                                local.get 5
                                i32.load offset=384
                                call $fn_1130
                                br_if 1 (;@13;)
                              end
                            end
                            local.get 3
                            i32.eqz
                            local.set 7
                            br 9 (;@3;)
                          end
                          local.get 5
                          i32.const 144
                          i32.add
                          local.tee 3
                          local.get 2
                          local.get 5
                          i32.load16_u offset=300
                          local.get 0
                          call $fn_3446
                          local.get 5
                          i32.load8_u offset=152
                          local.tee 7
                          i32.const 1
                          i32.ne
                          br_if 8 (;@3;)
                          local.get 1
                          local.get 3
                          i32.load
                          i32.const 60
                          i32.add
                          call $fn_338
                          local.get 5
                          i32.load8_u offset=152
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 8 (;@3;)
                          local.get 3
                          call $fn_217
                          drop
                          br 8 (;@3;)
                        end
                        local.get 5
                        i32.load offset=384
                        local.set 3
                        local.get 5
                        i32.load16_u offset=292
                        local.set 4
                        local.get 5
                        i32.const 316048
                        i64.load
                        i64.store offset=144
                        local.get 2
                        local.get 4
                        i32.const 1
                        local.get 5
                        i32.const 144
                        i32.add
                        call $fn_2616
                        i32.eqz
                        br_if 6 (;@4;)
                        local.get 5
                        local.get 5
                        i64.load offset=144
                        local.tee 16
                        i64.store offset=392
                        local.get 5
                        local.get 16
                        i64.store offset=16
                        local.get 0
                        local.get 1
                        local.get 2
                        local.get 5
                        i32.const 16
                        i32.add
                        local.get 3
                        call $fn_1130
                        local.set 7
                        br 7 (;@3;)
                      end
                      local.get 5
                      i64.const 69784829952
                      i64.store offset=176
                      local.get 5
                      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                      v128.store offset=160
                      local.get 5
                      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                      v128.store offset=144
                      local.get 5
                      i32.const 288
                      i32.add
                      i32.const 0
                      local.get 5
                      i32.const 144
                      i32.add
                      local.tee 0
                      call $fn_1129
                      local.get 5
                      i32.load offset=388
                      local.get 0
                      call $via_picture_recorder_finish_589
                      local.get 5
                      local.get 5
                      i64.load offset=292 align=4
                      local.tee 16
                      i64.store offset=136
                      local.get 5
                      local.get 16
                      i64.store offset=24
                      local.get 5
                      i32.load offset=388
                      local.get 1
                      local.get 2
                      local.get 5
                      i32.const 24
                      i32.add
                      local.get 5
                      i32.load offset=384
                      call $fn_1130
                      local.set 7
                      br 6 (;@3;)
                    end
                    local.get 5
                    i64.const 69784829952
                    i64.store offset=176
                    local.get 5
                    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                    v128.store offset=160
                    local.get 5
                    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                    v128.store offset=144
                    local.get 5
                    i32.const 288
                    i32.add
                    i32.const 0
                    local.get 5
                    i32.const 144
                    i32.add
                    local.tee 0
                    call $fn_1129
                    local.get 5
                    i32.load offset=388
                    local.get 0
                    call $via_picture_recorder_finish_589
                    local.get 5
                    local.get 5
                    i64.load offset=292 align=4
                    local.tee 16
                    i64.store offset=128
                    local.get 5
                    local.get 16
                    i64.store offset=32
                    local.get 5
                    i32.load offset=388
                    local.get 1
                    local.get 2
                    local.get 5
                    i32.const 32
                    i32.add
                    local.get 5
                    i32.load offset=384
                    call $fn_1130
                    local.set 7
                    br 5 (;@3;)
                  end
                  local.get 5
                  i64.const 69784829952
                  i64.store offset=176
                  local.get 5
                  v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                  v128.store offset=160
                  local.get 5
                  v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                  v128.store offset=144
                  local.get 5
                  i32.const 288
                  i32.add
                  i32.const 0
                  local.get 5
                  i32.const 144
                  i32.add
                  local.tee 0
                  call $fn_1129
                  local.get 5
                  i32.load offset=388
                  local.get 0
                  call $via_picture_recorder_finish_589
                  local.get 5
                  local.get 5
                  i64.load offset=292 align=4
                  local.tee 16
                  i64.store offset=120
                  local.get 5
                  local.get 16
                  i64.store offset=40
                  local.get 5
                  i32.load offset=388
                  local.get 1
                  local.get 2
                  local.get 5
                  i32.const 40
                  i32.add
                  local.get 5
                  i32.load offset=384
                  call $fn_1130
                  local.set 7
                  br 4 (;@3;)
                end
                local.get 5
                i64.const 69784829952
                i64.store offset=176
                local.get 5
                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                v128.store offset=160
                local.get 5
                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                v128.store offset=144
                local.get 5
                i32.const 288
                i32.add
                i32.const 0
                local.get 5
                i32.const 144
                i32.add
                local.tee 0
                call $fn_1129
                local.get 5
                i32.load offset=388
                local.get 0
                call $via_picture_recorder_finish_589
                local.get 5
                local.get 5
                i64.load offset=292 align=4
                local.tee 16
                i64.store offset=112
                local.get 5
                local.get 16
                i64.store offset=48
                local.get 5
                i32.load offset=388
                local.get 1
                local.get 2
                local.get 5
                i32.const 48
                i32.add
                local.get 5
                i32.load offset=384
                call $fn_1130
                local.set 7
                br 3 (;@3;)
              end
              local.get 5
              i64.const 69784829952
              i64.store offset=176
              local.get 5
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=160
              local.get 5
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=144
              local.get 5
              i32.const 288
              i32.add
              i32.const 0
              local.get 5
              i32.const 144
              i32.add
              local.tee 0
              call $fn_1129
              local.get 5
              i32.load offset=388
              local.get 0
              call $via_picture_recorder_finish_589
              local.get 5
              local.get 5
              i64.load offset=292 align=4
              local.tee 16
              i64.store offset=104
              local.get 5
              local.get 16
              i64.store offset=56
              local.get 5
              i32.load offset=388
              local.get 1
              local.get 2
              local.get 5
              i32.const 56
              i32.add
              local.get 5
              i32.load offset=384
              call $fn_1130
              local.set 7
              br 2 (;@3;)
            end
            local.get 5
            local.get 5
            i64.load offset=304 align=4
            local.tee 16
            i64.store offset=96
            local.get 5
            local.get 16
            i64.store offset=72
            local.get 0
            local.get 1
            local.get 2
            local.get 5
            i32.const 72
            i32.add
            local.get 5
            i32.load offset=384
            call $fn_1130
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 5
            i64.load offset=292 align=4
            local.tee 16
            i64.store offset=88
            local.get 5
            local.get 16
            i64.store offset=64
            local.get 5
            i32.load offset=388
            local.get 1
            local.get 2
            local.get 5
            i32.const -64
            i32.sub
            local.get 5
            i32.load offset=384
            call $fn_1130
            local.set 7
            br 1 (;@3;)
          end
          i32.const 0
          local.set 7
        end
        local.get 5
        i32.load offset=232
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=24
        call_indirect (type 0)
        local.get 5
        i32.load offset=232
        local.tee 0
        local.get 5
        i32.const 216
        i32.add
        i32.eq
        if (result i32)  ;; label = @3
          i32.const 16
        else
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
          i32.const 20
        end
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.get 1
        i32.add
        i32.load
        call_indirect (type 0)
      end
      local.get 5
      i32.load offset=376
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=24
      call_indirect (type 0)
      local.get 5
      i32.load offset=376
      local.tee 0
      local.get 5
      i32.const 360
      i32.add
      i32.eq
      if (result i32)  ;; label = @2
        i32.const 16
      else
        local.get 0
        i32.eqz
        br_if 1 (;@1;)
        i32.const 20
      end
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.get 1
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 5
    i32.const 400
    i32.add
    global.set 0
    local.get 7)
  ;; Function 1131
  ;; Public source: (anonymous namespace)::colrv1_traverse_paint(SkCanvas*, SkSpan<unsigned int, 4294967295ul> const&, unsigned int, FT_FaceRec_*, FT_Opaque_Paint_, skia_private::THashSet<FT_Opaque_Paint_, (anonymous namespace)::OpaquePaintHasher>*) | src/ports/SkFontHost_FreeType_common.cpp | match: exact
  (func $fn_1131 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 384
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 5
    i32.store offset=380
    local.get 4
    i32.load
    local.set 7
    local.get 4
    i32.const 4
    i32.add
    i32.const 1
    i32.const 0
    call $fn_250
    local.set 9
    block  ;; label = @1
      block  ;; label = @2
        local.get 5
        i32.load offset=4
        local.tee 10
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 1
        local.get 9
        local.get 7
        i32.const 16
        i32.shr_u
        local.get 7
        i32.xor
        i32.const -2048144789
        i32.mul
        local.tee 7
        i32.const 13
        i32.shr_u
        local.get 7
        i32.xor
        i32.const -1028477387
        i32.mul
        local.tee 7
        i32.const 16
        i32.shr_u
        i32.xor
        local.get 7
        i32.xor
        local.tee 7
        local.get 7
        i32.const 1
        i32.le_u
        select
        local.tee 12
        local.get 10
        i32.const 1
        i32.sub
        i32.and
        local.set 7
        local.get 4
        i32.load
        local.set 13
        local.get 5
        i32.load offset=8
        local.set 14
        local.get 4
        i32.load8_u offset=4
        local.set 15
        i32.const 0
        local.set 9
        loop  ;; label = @3
          local.get 14
          local.get 7
          i32.const 12
          i32.mul
          i32.add
          local.tee 11
          i32.load
          local.tee 16
          i32.eqz
          br_if 1 (;@2;)
          block  ;; label = @4
            local.get 12
            local.get 16
            i32.ne
            br_if 0 (;@4;)
            local.get 13
            local.get 11
            i32.load offset=4
            i32.ne
            br_if 0 (;@4;)
            local.get 15
            local.get 11
            i32.load8_u offset=8
            i32.ne
            br_if 0 (;@4;)
            i32.const 1
            local.set 8
            br 3 (;@1;)
          end
          local.get 7
          local.get 10
          i32.const 0
          local.get 7
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.set 7
          local.get 9
          i32.const 1
          i32.add
          local.tee 9
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      local.get 4
      i64.load align=4
      call $fn_5519
      local.get 6
      local.get 4
      i32.store offset=336
      local.get 6
      i32.const 924972
      i32.store offset=328
      local.get 6
      i32.const 924972
      i32.store offset=352
      local.get 6
      local.get 6
      i32.const 380
      i32.add
      i32.store offset=332
      local.get 6
      local.get 6
      i64.load offset=332 align=4
      i64.store offset=356 align=4
      local.get 6
      local.get 6
      i32.const 328
      i32.add
      i32.store offset=344
      local.get 6
      local.get 6
      i32.const 352
      i32.add
      i32.store offset=368
      local.get 6
      local.get 4
      i64.load align=4
      local.tee 17
      i64.store offset=80
      local.get 6
      local.get 17
      i64.store offset=272
      block  ;; label = @2
        local.get 3
        local.get 6
        i32.const 80
        i32.add
        local.get 6
        i32.const 280
        i32.add
        call $fn_3523
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.set 7
        local.get 0
        if  ;; label = @3
          local.get 0
          i32.load offset=2620
          local.tee 4
          local.set 7
          local.get 0
          local.get 4
          i32.const 1
          i32.add
          i32.store offset=2620
          local.get 0
          i32.load offset=2596
          local.tee 4
          local.get 4
          i32.load offset=76
          i32.const 1
          i32.add
          i32.store offset=76
        end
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
                                local.get 6
                                i32.load offset=280
                                i32.const 1
                                i32.sub
                                br_table 0 (;@14;) 9 (;@5;) 10 (;@4;) 9 (;@5;) 10 (;@4;) 9 (;@5;) 10 (;@4;) 9 (;@5;) 10 (;@4;) 1 (;@13;) 2 (;@12;) 3 (;@11;) 10 (;@4;) 4 (;@10;) 10 (;@4;) 5 (;@9;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 6 (;@8;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 7 (;@7;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 8 (;@6;) 10 (;@4;)
                              end
                              local.get 6
                              i32.const 316048
                              i64.load
                              i64.store offset=96
                              local.get 6
                              i32.const 284
                              i32.add
                              local.set 4
                              loop  ;; label = @14
                                local.get 3
                                local.get 4
                                local.get 6
                                i32.const 96
                                i32.add
                                call $fn_5706
                                local.tee 5
                                if  ;; label = @15
                                  local.get 6
                                  local.get 6
                                  i64.load offset=96
                                  local.tee 17
                                  i64.store offset=264
                                  local.get 6
                                  local.get 17
                                  i64.store
                                  local.get 0
                                  local.get 1
                                  local.get 2
                                  local.get 3
                                  local.get 6
                                  local.get 6
                                  i32.load offset=380
                                  call $fn_1131
                                  br_if 1 (;@14;)
                                end
                              end
                              local.get 5
                              i32.eqz
                              local.set 8
                              br 9 (;@4;)
                            end
                            local.get 6
                            local.get 6
                            i64.load offset=284 align=4
                            local.tee 17
                            i64.store offset=208
                            local.get 6
                            local.get 17
                            i64.store offset=16
                            local.get 3
                            local.get 6
                            i32.const 16
                            i32.add
                            local.get 6
                            i32.const 216
                            i32.add
                            local.tee 10
                            call $fn_3523
                            i32.eqz
                            br_if 8 (;@4;)
                            block  ;; label = @13
                              local.get 6
                              i32.load offset=216
                              local.tee 4
                              i32.const 8
                              i32.gt_u
                              br_if 0 (;@13;)
                              i32.const 1
                              local.get 4
                              i32.shl
                              i32.const 340
                              i32.and
                              i32.eqz
                              br_if 0 (;@13;)
                              global.get 0
                              i32.const -64
                              i32.add
                              local.tee 5
                              global.set 0
                              local.get 5
                              i32.const 12
                              i32.add
                              local.tee 4
                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                              v128.store align=4
                              local.get 4
                              i32.const 0
                              i32.store offset=48
                              local.get 4
                              i64.const 4647714815446351872
                              i64.store offset=40 align=4
                              local.get 4
                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                              v128.store offset=16 align=4
                              local.get 4
                              i64.const 4575657221408423936
                              i64.store offset=32 align=4
                              local.get 4
                              local.tee 9
                              local.get 4
                              i32.load offset=48
                              i32.const 1
                              i32.or
                              i32.store offset=48
                              block  ;; label = @14
                                local.get 3
                                local.get 1
                                local.get 2
                                local.get 10
                                local.get 4
                                call $fn_5516
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 5
                                local.get 3
                                local.get 6
                                i32.load16_u offset=292
                                i32.const 0
                                call $fn_3446
                                local.get 5
                                i32.load8_u offset=8
                                local.tee 8
                                i32.const 1
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 0
                                local.get 5
                                local.get 4
                                local.get 0
                                i32.load
                                i32.load offset=116
                                call_indirect (type 4)
                                local.get 5
                                i32.load8_u offset=8
                                i32.const 1
                                i32.and
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 5
                                call $fn_217
                                drop
                              end
                              local.get 9
                              call $fn_249
                              drop
                              local.get 5
                              i32.const -64
                              i32.sub
                              global.set 0
                              br 9 (;@4;)
                            end
                            local.get 0
                            local.get 1
                            local.get 2
                            local.get 3
                            local.get 6
                            i32.const 280
                            i32.add
                            call $fn_5518
                            i32.eqz
                            br_if 8 (;@4;)
                            local.get 6
                            local.get 6
                            i64.load offset=284 align=4
                            local.tee 17
                            i64.store offset=200
                            local.get 6
                            local.get 17
                            i64.store offset=8
                            local.get 0
                            local.get 1
                            local.get 2
                            local.get 3
                            local.get 6
                            i32.const 8
                            i32.add
                            local.get 6
                            i32.load offset=380
                            call $fn_1131
                            local.set 8
                            br 8 (;@4;)
                          end
                          local.get 0
                          local.get 1
                          local.get 2
                          local.get 3
                          local.get 6
                          i32.load16_u offset=284
                          i32.const 1
                          local.get 6
                          i32.load offset=380
                          call $fn_5523
                          local.set 8
                          br 7 (;@4;)
                        end
                        local.get 6
                        i32.const 280
                        i32.add
                        local.get 0
                        i32.const 0
                        call $fn_1129
                        local.get 6
                        local.get 6
                        i64.load offset=284 align=4
                        local.tee 17
                        i64.store offset=192
                        local.get 6
                        local.get 17
                        i64.store offset=24
                        local.get 0
                        local.get 1
                        local.get 2
                        local.get 3
                        local.get 6
                        i32.const 24
                        i32.add
                        local.get 6
                        i32.load offset=380
                        call $fn_1131
                        local.set 8
                        br 6 (;@4;)
                      end
                      local.get 6
                      i32.const 280
                      i32.add
                      local.get 0
                      i32.const 0
                      call $fn_1129
                      local.get 6
                      local.get 6
                      i64.load offset=284 align=4
                      local.tee 17
                      i64.store offset=184
                      local.get 6
                      local.get 17
                      i64.store offset=32
                      local.get 0
                      local.get 1
                      local.get 2
                      local.get 3
                      local.get 6
                      i32.const 32
                      i32.add
                      local.get 6
                      i32.load offset=380
                      call $fn_1131
                      local.set 8
                      br 5 (;@4;)
                    end
                    local.get 6
                    i32.const 280
                    i32.add
                    local.get 0
                    i32.const 0
                    call $fn_1129
                    local.get 6
                    local.get 6
                    i64.load offset=284 align=4
                    local.tee 17
                    i64.store offset=176
                    local.get 6
                    local.get 17
                    i64.store offset=40
                    local.get 0
                    local.get 1
                    local.get 2
                    local.get 3
                    local.get 6
                    i32.const 40
                    i32.add
                    local.get 6
                    i32.load offset=380
                    call $fn_1131
                    local.set 8
                    br 4 (;@4;)
                  end
                  local.get 6
                  i32.const 280
                  i32.add
                  local.get 0
                  i32.const 0
                  call $fn_1129
                  local.get 6
                  local.get 6
                  i64.load offset=284 align=4
                  local.tee 17
                  i64.store offset=168
                  local.get 6
                  local.get 17
                  i64.store offset=48
                  local.get 0
                  local.get 1
                  local.get 2
                  local.get 3
                  local.get 6
                  i32.const 48
                  i32.add
                  local.get 6
                  i32.load offset=380
                  call $fn_1131
                  local.set 8
                  br 3 (;@4;)
                end
                local.get 6
                i32.const 280
                i32.add
                local.get 0
                i32.const 0
                call $fn_1129
                local.get 6
                local.get 6
                i64.load offset=284 align=4
                local.tee 17
                i64.store offset=160
                local.get 6
                local.get 17
                i64.store offset=56
                local.get 0
                local.get 1
                local.get 2
                local.get 3
                local.get 6
                i32.const 56
                i32.add
                local.get 6
                i32.load offset=380
                call $fn_1131
                local.set 8
                br 2 (;@4;)
              end
              i32.const 0
              local.set 4
              local.get 0
              if  ;; label = @6
                local.get 0
                i32.load offset=2620
                local.set 4
              end
              local.get 0
              i32.const 0
              i32.const 0
              call $fn_1344
              drop
              local.get 6
              local.get 6
              i64.load offset=296 align=4
              local.tee 17
              i64.store offset=152
              local.get 6
              local.get 17
              i64.store offset=72
              local.get 0
              local.get 1
              local.get 2
              local.get 3
              local.get 6
              i32.const 72
              i32.add
              local.get 6
              i32.load offset=380
              call $fn_1131
              if  ;; label = @6
                local.get 6
                i32.const 96
                i32.add
                local.tee 5
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=4
                local.get 5
                i32.const 0
                i32.store offset=48
                local.get 5
                i64.const 4647714815446351872
                i64.store offset=40 align=4
                local.get 5
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=16 align=4
                local.get 5
                i64.const 4575657221408423936
                i64.store offset=32 align=4
                local.get 5
                local.get 6
                i32.load offset=292
                local.tee 8
                i32.const 27
                i32.le_u
                if (result i32)  ;; label = @7
                  local.get 8
                  i32.const 2
                  i32.shl
                  i32.const 316056
                  i32.add
                  i32.load
                else
                  i32.const 2
                end
                call $fn_519
                local.get 0
                i32.const 0
                local.get 5
                call $fn_1344
                drop
                local.get 6
                local.get 6
                i64.load offset=284 align=4
                local.tee 17
                i64.store offset=88
                local.get 6
                local.get 17
                i64.store offset=64
                local.get 0
                local.get 1
                local.get 2
                local.get 3
                local.get 6
                i32.const -64
                i32.sub
                local.get 6
                i32.load offset=380
                call $fn_1131
                local.set 8
                local.get 5
                call $fn_249
                drop
              end
              local.get 0
              local.get 4
              call $fn_578
              br 2 (;@3;)
            end
            local.get 0
            local.get 1
            local.get 2
            local.get 3
            local.get 6
            i32.const 280
            i32.add
            call $fn_5518
            local.set 8
          end
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 7
        call $fn_578
      end
      local.get 6
      i32.load offset=368
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=24
      call_indirect (type 0)
      local.get 6
      i32.load offset=368
      local.tee 0
      local.get 6
      i32.const 352
      i32.add
      i32.eq
      if (result i32)  ;; label = @2
        i32.const 16
      else
        local.get 0
        i32.eqz
        br_if 1 (;@1;)
        i32.const 20
      end
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.get 1
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 6
    i32.const 384
    i32.add
    global.set 0
    local.get 8)
  ;; Function 1132
  ;; Public source: afm_parser_read_vals | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  (func $fn_1132 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    i32.load offset=4
    local.set 7
    block  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          local.get 10
          i32.const 3
          i32.shl
          i32.add
          local.tee 8
          i32.load
          i32.eqz
          if  ;; label = @4
            local.get 7
            call $fn_1233
            local.get 7
            i32.load offset=12
            i32.const 1
            i32.gt_s
            br_if 3 (;@1;)
            local.get 7
            i32.load
            local.tee 3
            i32.const 1
            i32.sub
            local.set 5
            local.get 7
            i32.load offset=8
            local.set 11
            block  ;; label = @5
              loop  ;; label = @6
                i32.const 3
                local.set 9
                local.get 3
                local.get 11
                i32.ge_u
                if  ;; label = @7
                  local.get 3
                  local.set 4
                  br 2 (;@5;)
                end
                local.get 7
                local.get 3
                i32.const 1
                i32.add
                local.tee 4
                i32.store
                local.get 3
                i32.load8_u
                local.set 12
                local.get 4
                local.set 3
                block  ;; label = @7
                  local.get 12
                  i32.const 10
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 1 (;@6;) 0 (;@7;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 2 (;@5;) 1 (;@6;)
                end
              end
              i32.const 2
              local.set 9
            end
            local.get 7
            local.get 9
            i32.store offset=12
            local.get 6
            local.get 5
            i32.store offset=8
            br 1 (;@3;)
          end
          local.get 6
          local.get 7
          call $fn_2083
          local.tee 5
          i32.store offset=8
          local.get 5
          i32.eqz
          br_if 2 (;@1;)
          local.get 7
          i32.load
          local.set 4
        end
        local.get 4
        local.get 5
        i32.sub
        local.tee 4
        i32.const 1
        i32.sub
        local.set 3
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 8
                    i32.load
                    br_table 0 (;@8;) 0 (;@8;) 1 (;@7;) 2 (;@6;) 3 (;@5;) 4 (;@4;) 5 (;@3;)
                  end
                  local.get 8
                  local.get 0
                  i32.load
                  local.get 4
                  local.get 6
                  i32.const 4
                  i32.add
                  call $fn_565
                  local.tee 4
                  i32.store offset=4
                  local.get 6
                  i32.load offset=4
                  br_if 4 (;@3;)
                  local.get 3
                  if  ;; label = @8
                    local.get 4
                    local.get 5
                    local.get 3
                    memory.copy
                  end
                  local.get 8
                  i32.load offset=4
                  local.get 3
                  i32.add
                  i32.const 0
                  i32.store8
                  br 4 (;@3;)
                end
                local.get 8
                local.get 6
                i32.const 8
                i32.add
                local.get 3
                local.get 5
                i32.add
                i32.const 0
                call $fn_976
                i32.store offset=4
                br 3 (;@3;)
              end
              local.get 6
              local.get 5
              i32.store offset=12
              local.get 6
              i32.const 12
              i32.add
              local.tee 12
              local.get 3
              local.get 5
              i32.add
              local.tee 11
              i32.const 10
              call $fn_1133
              local.set 9
              i32.const 0
              local.set 4
              block  ;; label = @6
                local.get 6
                i32.load offset=12
                local.tee 3
                local.get 5
                i32.eq
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 3
                  local.get 11
                  i32.ge_u
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load8_u
                  i32.const 35
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 6
                  local.get 3
                  i32.const 1
                  i32.add
                  local.tee 5
                  i32.store offset=12
                  local.get 12
                  local.get 11
                  local.get 9
                  call $fn_1133
                  local.set 9
                  local.get 5
                  local.get 6
                  i32.load offset=12
                  local.tee 3
                  i32.eq
                  br_if 1 (;@6;)
                end
                local.get 6
                local.get 3
                i32.store offset=8
                local.get 9
                local.set 4
              end
              local.get 8
              local.get 4
              i32.store offset=4
              br 2 (;@3;)
            end
            i32.const 0
            local.set 4
            local.get 8
            local.get 3
            i32.const 4
            i32.eq
            if (result i32)  ;; label = @5
              local.get 5
              i32.const 58527
              i32.const 4
              call $fn_273
            else
              i32.const 1
            end
            i32.eqz
            i32.store8 offset=4
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=12
          local.tee 4
          if  ;; label = @4
            local.get 8
            local.get 5
            local.get 3
            local.get 0
            i32.load offset=16
            local.get 4
            call_indirect (type 5)
            i32.store offset=4
            br 1 (;@3;)
          end
          local.get 8
          i32.const 0
          i32.store offset=4
        end
        local.get 10
        i32.const 1
        i32.add
        local.tee 10
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 2
      local.set 10
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 10)
  ;; Function 1133
  ;; Public source: PS_Conv_Strtol | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  (func $fn_1133 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 37
      i32.sub
      i32.const -35
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 4
      local.get 1
      i32.ge_u
      br_if 0 (;@1;)
      i32.const 1
      local.set 9
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.load8_u
          local.tee 3
          i32.const 43
          i32.sub
          br_table 0 (;@3;) 1 (;@2;) 0 (;@3;) 1 (;@2;)
        end
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 1
        i32.eq
        br_if 1 (;@1;)
        local.get 3
        i32.const 45
        i32.ne
        local.set 9
        local.get 4
        i32.load8_u
        i32.const 43
        i32.sub
        br_table 1 (;@1;) 0 (;@2;) 1 (;@1;) 0 (;@2;)
      end
      i32.const 2147483647
      local.get 2
      i32.div_u
      local.set 6
      local.get 1
      local.get 4
      i32.le_u
      if (result i32)  ;; label = @2
        i32.const 0
      else
        local.get 2
        local.get 6
        i32.mul
        i32.const 2147483647
        i32.xor
        local.set 10
        i32.const 0
        local.set 3
        block  ;; label = @3
          loop  ;; label = @4
            local.get 7
            local.set 8
            local.get 3
            local.set 5
            block  ;; label = @5
              local.get 4
              i32.load8_u
              local.tee 3
              br_table 2 (;@3;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 2 (;@3;) 2 (;@3;) 0 (;@5;) 2 (;@3;) 2 (;@3;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 2 (;@3;) 0 (;@5;)
            end
            local.get 3
            i32.extend8_s
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            local.get 2
            local.get 3
            i32.const 161184
            i32.add
            i32.load8_s
            local.tee 3
            i32.le_u
            br_if 1 (;@3;)
            i32.const 1
            local.set 7
            block (result i32)  ;; label = @5
              local.get 5
              local.get 5
              local.get 6
              i32.gt_s
              br_if 0 (;@5;)
              drop
              local.get 5
              local.get 6
              i32.eq
              if  ;; label = @6
                local.get 6
                local.get 3
                local.get 10
                i32.gt_s
                br_if 1 (;@5;)
                drop
              end
              local.get 8
              local.set 7
              local.get 2
              local.get 5
              i32.mul
              local.get 3
              i32.add
            end
            local.set 3
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            local.get 1
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 7
          local.set 8
          local.get 3
          local.set 5
          local.get 1
          local.set 4
        end
        i32.const 2147483647
        local.get 5
        local.get 8
        i32.const 255
        i32.and
        select
      end
      local.set 1
      local.get 0
      local.get 4
      i32.store
      local.get 1
      i32.const 0
      local.get 1
      i32.sub
      local.get 9
      select
      local.set 5
    end
    local.get 5)
  ;; Function 1134
  ;; Public source: SkPath::isConvex() const | src/core/SkPath.cpp | match: exact
  ;; Direct callers in the API: pencil_path_make_as_winding
  (func $fn_1134 (type 1) (param i32) (result i32)
    local.get 0
    call $fn_5725
    i32.const 3
    i32.lt_u)
  ;; Function 1135
  ;; Public source: FT_Load_Glyph | third_party/externals/freetype/src/base/ftbase.c | match: close
  (func $fn_1135 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 v128)
    i32.const 35
    local.set 7
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=88
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load offset=156
          local.tee 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=4
          local.tee 5
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=88
          local.tee 4
          if  ;; label = @4
            local.get 3
            i32.load offset=4
            i32.load offset=100
            local.tee 5
            local.get 4
            local.get 5
            i32.load offset=8
            call_indirect (type 2)
            local.get 3
            i32.load offset=156
            local.tee 7
            i32.load offset=4
            local.set 5
          end
          local.get 3
          i32.const 0
          i32.store offset=88
          local.get 7
          local.get 5
          i32.const -2
          i32.and
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 3
        i32.const 0
        i32.store offset=88
      end
      local.get 3
      i32.const 0
      i32.store offset=12
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=24 align=4
      local.get 3
      i64.const 0
      i64.store offset=100 align=4
      local.get 3
      i32.const 0
      i32.store8 offset=94
      local.get 3
      i32.const 0
      i32.store offset=84
      local.get 3
      i64.const 0
      i64.store offset=76 align=4
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=40 align=4
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=108 align=4
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=124 align=4
      local.get 3
      i32.const 0
      i32.store offset=140
      block  ;; label = @2
        local.get 3
        i32.load offset=4
        local.tee 4
        i32.load8_u offset=10
        i32.const 1
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.store offset=152
          br 1 (;@2;)
        end
        local.get 7
        i32.load offset=4
        local.tee 8
        i32.const 2
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=152
        local.tee 5
        i32.load
        local.tee 6
        if  ;; label = @3
          local.get 4
          i32.load offset=100
          local.tee 4
          local.get 6
          local.get 4
          i32.load offset=8
          call_indirect (type 2)
          local.get 3
          i32.load offset=156
          local.tee 7
          i32.load offset=4
          local.set 8
        end
        local.get 5
        i32.const 0
        i32.store
        local.get 7
        local.get 8
        i32.const -3
        i32.and
        i32.store offset=4
      end
      local.get 3
      i64.const 0
      i64.store offset=144 align=4
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=56 align=4
      local.get 3
      i32.const 0
      i32.store offset=72
      local.get 0
      i32.load offset=96
      local.tee 4
      i32.load offset=4
      i32.load offset=160
      local.set 5
      block  ;; label = @2
        local.get 0
        i32.load offset=88
        local.tee 6
        i32.load16_u offset=12
        if  ;; label = @3
          local.get 6
          i32.load16_u offset=14
          br_if 1 (;@2;)
        end
        local.get 2
        i32.const 1
        i32.or
        local.set 2
      end
      local.get 2
      i32.const 2049
      i32.or
      local.get 2
      local.get 2
      i32.const 1024
      i32.and
      select
      local.tee 2
      i32.const -15
      i32.and
      i32.const 10
      i32.or
      local.get 2
      local.get 2
      i32.const 1
      i32.and
      select
      local.tee 2
      i32.const -5
      i32.and
      local.get 2
      local.get 2
      i32.const 4194304
      i32.and
      select
      local.set 6
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.const 32770
            i32.and
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=8
            i32.const 8193
            i32.and
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 6
            i32.const 2048
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=128
              local.tee 2
              i32.load offset=8
              i32.eqz
              local.get 2
              i32.load
              i32.eqz
              i32.eq
              br_if 1 (;@4;)
            end
            block  ;; label = @5
              local.get 6
              i32.const 32
              i32.and
              br_if 0 (;@5;)
              local.get 4
              i32.load
              local.tee 2
              i32.load8_u offset=1
              i32.const 4
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.const 32044
              local.get 2
              i32.load offset=32
              call_indirect (type 3)
              i32.const 106448
              call $via_make_webgl_gr_context_315
              if (result i32)  ;; label = @6
                local.get 4
                i32.load offset=28
                i32.const 1
                i32.eq
              else
                i32.const 0
              end
              local.set 2
              local.get 6
              i32.const 983040
              i32.and
              i32.const 65536
              i32.eq
              if  ;; label = @6
                local.get 4
                i32.load
                i32.load8_u offset=1
                i32.const 3
                i32.shr_u
                local.get 2
                i32.or
                i32.const 1
                i32.and
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 0
              i32.load8_u offset=8
              i32.const 8
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              local.get 0
              i32.load offset=808
              i32.eqz
              br_if 1 (;@4;)
              local.get 0
              i32.load offset=728
              br_if 1 (;@4;)
              local.get 0
              i32.load offset=736
              i32.const 7
              i32.gt_u
              br_if 1 (;@4;)
            end
            block  ;; label = @5
              local.get 6
              i32.const 16777216
              i32.and
              br_if 0 (;@5;)
              local.get 0
              i32.load8_u offset=10
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              local.get 0
              i32.load offset=88
              local.get 1
              local.get 6
              i32.const 8388608
              i32.or
              local.get 4
              i32.load offset=12
              i32.load offset=72
              call_indirect (type 8)
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=72
              i32.const 1398163232
              i32.eq
              br_if 2 (;@3;)
            end
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=8
              i32.const 2
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              i32.const 8
              i32.and
              br_if 0 (;@5;)
              local.get 3
              local.get 0
              i32.load offset=88
              local.get 1
              local.get 6
              i32.const 16384
              i32.or
              local.get 4
              i32.load offset=12
              i32.load offset=72
              call_indirect (type 8)
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=72
              i32.const 1651078259
              i32.eq
              br_if 2 (;@3;)
            end
            local.get 0
            i32.load offset=128
            local.tee 2
            i32.load offset=24
            local.set 4
            local.get 2
            i32.const 0
            i32.store offset=24
            local.get 5
            local.get 3
            local.get 0
            i32.load offset=88
            local.get 1
            local.get 6
            local.get 5
            i32.load
            i32.load offset=20
            i32.load offset=12
            call_indirect (type 10)
            local.set 7
            local.get 2
            local.get 4
            i32.store offset=24
            br 2 (;@2;)
          end
          local.get 3
          local.get 0
          i32.load offset=88
          local.get 1
          local.get 6
          local.get 4
          i32.load offset=12
          i32.load offset=72
          call_indirect (type 8)
          local.tee 7
          br_if 2 (;@1;)
          local.get 3
          i32.load offset=72
          i32.const 1869968492
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.load16_u offset=110
          local.tee 8
          local.get 3
          i32.load16_u offset=108
          local.tee 9
          i32.or
          if  ;; label = @4
            i32.const 20
            local.set 7
            local.get 8
            i32.eqz
            br_if 3 (;@1;)
            local.get 9
            i32.eqz
            br_if 3 (;@1;)
            local.get 3
            i32.load offset=120
            local.set 10
            i32.const -1
            local.set 4
            i32.const 0
            local.set 5
            loop  ;; label = @5
              local.get 10
              local.get 5
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              local.tee 2
              local.get 8
              i32.ge_u
              br_if 4 (;@1;)
              local.get 2
              local.get 4
              i32.le_s
              br_if 4 (;@1;)
              local.get 2
              local.set 4
              local.get 5
              i32.const 1
              i32.add
              local.tee 5
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 8
            i32.const 1
            i32.sub
            local.get 4
            i32.ne
            br_if 3 (;@1;)
          end
          local.get 6
          i32.const 2
          i32.and
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 6
            i32.const 4
            i32.shr_u
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              local.get 3
              i32.load offset=32
              i32.const -64
              i32.and
              i32.store offset=32
              local.get 3
              local.get 3
              i32.load offset=44
              local.tee 2
              i32.const -64
              i32.and
              local.tee 4
              i32.store offset=44
              local.get 3
              local.get 3
              i32.load offset=48
              local.tee 5
              i32.const -64
              i32.and
              local.tee 7
              i32.store offset=48
              local.get 3
              local.get 3
              i32.load offset=36
              i32.const 63
              i32.add
              i32.const -64
              i32.and
              i32.store offset=36
              local.get 3
              local.get 2
              local.get 3
              i32.load offset=24
              i32.add
              i32.const 63
              i32.add
              i32.const -64
              i32.and
              local.get 4
              i32.sub
              i32.store offset=24
              local.get 3
              local.get 5
              local.get 3
              i32.load offset=28
              i32.add
              i32.const 63
              i32.add
              i32.const -64
              i32.and
              local.get 7
              i32.sub
              i32.store offset=28
              br 1 (;@4;)
            end
            local.get 3
            local.get 3
            i32.load offset=44
            i32.const -64
            i32.and
            i32.store offset=44
            local.get 3
            local.get 3
            i32.load offset=48
            i32.const -64
            i32.and
            i32.store offset=48
            local.get 3
            local.get 3
            i32.load offset=32
            local.tee 2
            i32.const -64
            i32.and
            local.tee 4
            i32.store offset=32
            local.get 3
            local.get 3
            i32.load offset=36
            local.tee 5
            i32.const 63
            i32.add
            i32.const -64
            i32.and
            local.tee 7
            i32.store offset=36
            local.get 3
            local.get 7
            local.get 5
            local.get 3
            i32.load offset=28
            i32.sub
            i32.const -64
            i32.and
            i32.sub
            i32.store offset=28
            local.get 3
            local.get 2
            local.get 3
            i32.load offset=24
            i32.add
            i32.const 63
            i32.add
            i32.const -64
            i32.and
            local.get 4
            i32.sub
            i32.store offset=24
          end
          local.get 3
          local.get 3
          i32.load offset=40
          i32.const 32
          i32.add
          i32.const -64
          i32.and
          i32.store offset=40
          local.get 3
          local.get 3
          i32.load offset=52
          i32.const 32
          i32.add
          i32.const -64
          i32.and
          i32.store offset=52
        end
        i32.const 0
        local.set 7
      end
      block (result i32)  ;; label = @2
        local.get 6
        i32.const 16
        i32.and
        if  ;; label = @3
          local.get 3
          i32.load offset=52
          local.set 5
          i32.const 0
          br 1 (;@2;)
        end
        i32.const 0
        local.set 5
        local.get 3
        i32.load offset=40
      end
      local.set 2
      local.get 3
      local.get 5
      i32.store offset=68
      local.get 3
      local.get 2
      i32.store offset=64
      block  ;; label = @2
        local.get 6
        i32.const 8192
        i32.and
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=8
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const 0
        i32.const -1
        i32.const 1
        local.get 3
        i64.load32_s offset=56
        local.tee 13
        i64.const 0
        i64.lt_s
        local.tee 2
        select
        local.tee 4
        i32.sub
        local.get 4
        local.get 0
        i32.load offset=88
        local.tee 4
        i64.load32_s offset=16
        local.tee 14
        i64.const 0
        i64.lt_s
        local.tee 5
        select
        i64.const 0
        local.get 14
        i64.sub
        local.get 14
        local.get 5
        select
        i64.const 0
        local.get 13
        i64.sub
        local.get 13
        local.get 2
        select
        i64.mul
        i64.const 32
        i64.add
        i64.const 6
        i64.shr_u
        i32.wrap_i64
        i32.mul
        i32.store offset=56
        local.get 3
        i32.const 0
        i32.const -1
        i32.const 1
        local.get 3
        i64.load32_s offset=60
        local.tee 13
        i64.const 0
        i64.lt_s
        local.tee 2
        select
        local.tee 5
        i32.sub
        local.get 5
        local.get 4
        i64.load32_s offset=20
        local.tee 14
        i64.const 0
        i64.lt_s
        local.tee 4
        select
        i64.const 0
        local.get 14
        i64.sub
        local.get 14
        local.get 4
        select
        i64.const 0
        local.get 13
        i64.sub
        local.get 13
        local.get 2
        select
        i64.mul
        i64.const 32
        i64.add
        i64.const 6
        i64.shr_u
        i32.wrap_i64
        i32.mul
        i32.store offset=60
      end
      block  ;; label = @2
        local.get 6
        i32.const 2048
        i32.and
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=128
        local.tee 4
        i32.load offset=24
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.load offset=4
              i32.load offset=96
              i32.load offset=4
              local.tee 0
              i32.load offset=156
              local.tee 5
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.load offset=72
                local.set 8
                br 1 (;@5;)
              end
              local.get 3
              i32.load offset=72
              local.tee 8
              local.get 5
              i32.load offset=16
              i32.eq
              br_if 1 (;@4;)
            end
            local.get 0
            i32.load offset=148
            local.tee 0
            if  ;; label = @5
              loop  ;; label = @6
                local.get 0
                i32.load offset=8
                local.tee 5
                i32.load offset=16
                local.get 8
                i32.eq
                br_if 2 (;@4;)
                local.get 0
                i32.load offset=4
                local.tee 0
                br_if 0 (;@6;)
              end
            end
            local.get 8
            i32.const 1869968492
            i32.eq
            if  ;; label = @5
              local.get 2
              i32.const 1
              i32.and
              if (result i32)  ;; label = @6
                local.get 3
                i32.const 108
                i32.add
                local.get 4
                call $fn_1554
                local.get 4
                i32.load offset=24
              else
                local.get 2
              end
              i32.const 2
              i32.and
              i32.eqz
              br_if 2 (;@3;)
              local.get 3
              i32.load16_u offset=110
              local.tee 8
              i32.eqz
              br_if 2 (;@3;)
              local.get 4
              i32.load offset=20
              local.set 11
              local.get 4
              i32.load offset=16
              local.set 12
              local.get 3
              i32.load offset=112
              local.set 2
              i32.const 0
              local.set 5
              block  ;; label = @6
                local.get 8
                i32.const 4
                i32.lt_u
                if  ;; label = @7
                  local.get 2
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 12
                i32x4.splat
                local.get 11
                i32x4.splat
                i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 16 17 18 19
                local.set 18
                local.get 2
                local.get 8
                i32.const 65532
                i32.and
                local.tee 5
                i32.const 3
                i32.shl
                i32.add
                local.set 0
                i32.const 0
                local.set 9
                loop  ;; label = @7
                  local.get 2
                  local.get 9
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 10
                  local.get 10
                  v128.load align=4
                  local.get 18
                  i32x4.add
                  v128.store align=4
                  local.get 10
                  local.get 10
                  v128.load offset=16 align=4
                  local.get 18
                  i32x4.add
                  v128.store offset=16 align=4
                  local.get 9
                  i32.const 4
                  i32.add
                  local.tee 9
                  local.get 5
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 5
                local.get 8
                i32.eq
                br_if 3 (;@3;)
              end
              loop  ;; label = @6
                local.get 0
                local.get 0
                i32.load
                local.get 12
                i32.add
                i32.store
                local.get 0
                local.get 0
                i32.load offset=4
                local.get 11
                i32.add
                i32.store offset=4
                local.get 0
                i32.const 8
                i32.add
                local.set 0
                local.get 5
                i32.const 1
                i32.add
                local.tee 5
                i32.const 65535
                i32.and
                local.get 8
                i32.lt_u
                br_if 0 (;@6;)
              end
              br 2 (;@3;)
            end
            local.get 4
            i32.eqz
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 5
          local.get 3
          local.get 4
          local.get 4
          i32.const 16
          i32.add
          local.get 5
          i32.load offset=12
          i32.load offset=44
          call_indirect (type 8)
          local.set 7
        end
        local.get 4
        i64.load32_s offset=4
        local.set 13
        local.get 4
        i64.load32_s
        local.set 14
        local.get 3
        local.get 3
        i64.load32_s offset=68
        local.tee 16
        local.get 4
        i64.load32_s offset=12
        i64.mul
        local.tee 15
        local.get 15
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.get 3
        i64.load32_s offset=64
        local.tee 15
        local.get 4
        i64.load32_s offset=8
        i64.mul
        local.tee 17
        local.get 17
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        i32.add
        i32.store offset=68
        local.get 3
        local.get 13
        local.get 16
        i64.mul
        local.tee 13
        local.get 13
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.get 14
        local.get 15
        i64.mul
        local.tee 13
        local.get 13
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        i32.add
        i32.store offset=64
      end
      local.get 3
      local.get 1
      i32.store offset=12
      local.get 3
      i32.load offset=156
      local.get 6
      i32.store offset=40
      local.get 7
      br_if 0 (;@1;)
      i32.const 0
      local.set 7
      local.get 6
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=72
      local.tee 0
      i32.const 1651078259
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 1668246896
      i32.eq
      br_if 0 (;@1;)
      local.get 6
      i32.const 16
      i32.shr_u
      i32.const 15
      i32.and
      local.tee 0
      local.get 6
      i32.const 11
      i32.shr_u
      i32.const 2
      i32.and
      local.get 0
      select
      local.set 0
      local.get 6
      i32.const 4
      i32.and
      if  ;; label = @2
        local.get 3
        i32.load offset=4
        local.tee 1
        i32.eqz
        if  ;; label = @3
          i32.const 6
          return
        end
        local.get 1
        i32.load offset=96
        i32.load offset=4
        local.get 3
        local.get 0
        call $fn_5717
        return
      end
      local.get 3
      local.get 0
      i32.const 0
      call $fn_3531
      drop
    end
    local.get 7)
  ;; Function 1136
  ;; Public source: SkPictureData::optionalPaint(SkReadBuffer*) const | src/core/SkPictureData.cpp | match: exact
  (func $fn_1136 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        call $fn_269
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 2
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 2
            local.get 0
            i32.load offset=4
            i32.le_s
            br_if 1 (;@3;)
          end
          local.get 1
          i32.load8_u offset=97
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.store8 offset=97
            local.get 1
            local.get 1
            i32.load offset=4
            i32.store
          end
        end
        local.get 1
        i32.load8_u offset=97
        br_if 0 (;@2;)
        local.get 2
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.load offset=4
        i32.gt_s
        br_if 1 (;@1;)
        local.get 0
        i32.load
        local.get 2
        i32.const 52
        i32.mul
        i32.add
        i32.const 52
        i32.sub
        local.set 3
      end
      local.get 3
      return
    end
    unreachable)
  ;; Function 1137
  ;; Public source: SkAAClip::setEmpty() | src/core/SkAAClip.cpp | match: likely
  (func $fn_1137 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 1
      i32.atomic.rmw.sub
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      call $free_if_nonzero_208
    end
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    i32.const 0
    i32.store offset=16)
  ;; Function 1138
  ;; Public source: SkString::Rec::Make(char const*, unsigned long)::$_0::operator()() const | src/core/SkString.cpp | match: likely
  ;; Direct callers in the API: pencil_path_to_svg
  (func $fn_1138 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 231
    i32.store offset=4
    local.get 0
    i32.const 111160
    i32.store offset=8
    local.get 0
    i32.const 44507
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 1139
  ;; Initial table slot: 914, 2892, 2904, 3341, 3462, 3471, 3491, 3512, 3522, 3531
  (func $fn_1139 (type 0) (param i32)
    local.get 0
    call $fn_1113
    call $free)
  ;; Function 1140
  ;; Public source: SkShaderMaskFilterImpl::type() const | src/effects/SkShaderMaskFilterImpl.cpp | match: exact
  ;; Initial table slot: 871, 1267, 3130, 3371, 5818, 6014, 6309, 6336, 6357, 7272
  (func $fn_1140 (type 1) (param i32) (result i32)
    i32.const 3)
  ;; Function 1141
  ;; Public source: SkRBuffer::read(void*, unsigned long) | src/core/SkBuffer.cpp | match: exact
  (func $fn_1141 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=12
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 2
        local.get 0
        i32.load offset=8
        local.get 0
        i32.load offset=4
        local.tee 3
        i32.sub
        i32.le_u
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store8 offset=12
      i32.const 0
      return
    end
    local.get 0
    local.get 2
    local.get 3
    i32.add
    i32.store offset=4
    local.get 3
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    block  ;; label = @1
      local.get 2
      i32.eqz
      local.tee 0
      br_if 0 (;@1;)
      local.get 0
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      local.get 2
      memory.copy
    end
    i32.const 1)
  ;; Function 1142
  (func $fn_1142 (type 41) (param i32 i64)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.set 3
    local.get 1
    i64.const 0
    i64.lt_s
    if  ;; label = @1
      local.get 2
      i32.const 45
      i32.store8
      local.get 2
      i32.const 1
      i32.or
      local.set 3
      i64.const 0
      local.get 1
      i64.sub
      local.set 1
    end
    local.get 2
    i32.const 24
    i32.add
    local.get 3
    local.get 2
    i32.const 20
    i32.add
    local.get 1
    call $fn_5954
    local.get 0
    local.get 2
    local.get 2
    i32.load offset=24
    call $fn_2699
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 1143
  ;; Public source: convert_pixels_common(SkImageInfo const&, void const*, unsigned long, SkColorMatrix const*, SkImageInfo const&, void*, unsigned long, SkColorMatrix const*) | src/core/SkConvertPixels.cpp | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Initial table slot: 5120
  (func $via_image_encode_to_bytes_1143 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 640
    i32.sub
    local.tee 13
    global.set 0
    local.get 3
    i32.load offset=4
    local.tee 7
    i32.const 30
    i32.ge_u
    if  ;; label = @1
      unreachable
    end
    local.get 7
    i32.const 2
    i32.shl
    i32.const 129996
    i32.add
    i32.load
    local.set 11
    local.get 0
    i32.load offset=4
    local.tee 7
    i32.const 30
    i32.ge_u
    if  ;; label = @1
      unreachable
    end
    local.get 2
    local.get 7
    i32.const 2
    i32.shl
    i32.const 129996
    i32.add
    i32.load
    i32.div_u
    local.set 14
    local.get 3
    i32.load offset=4
    local.tee 7
    i32.const 30
    i32.ge_u
    if  ;; label = @1
      unreachable
    end
    block  ;; label = @1
      local.get 5
      local.get 11
      i32.div_u
      local.tee 15
      local.get 7
      i32.const 2
      i32.shl
      i32.const 129996
      i32.add
      i32.load
      i32.mul
      local.get 5
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.tee 7
      i32.const 30
      i32.ge_u
      if  ;; label = @2
        unreachable
      end
      local.get 14
      local.get 7
      i32.const 2
      i32.shl
      i32.const 129996
      i32.add
      i32.load
      i32.mul
      local.get 2
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 4
      i32.eq
      if  ;; label = @2
        local.get 3
        i32.load offset=4
        local.tee 7
        i32.const 30
        i32.ge_u
        if  ;; label = @3
          unreachable
        end
        local.get 7
        i32.const 2
        i32.shl
        i32.const 129996
        i32.add
        i32.load
        local.get 0
        i32.load offset=4
        local.tee 7
        i32.const 30
        i32.ge_u
        if  ;; label = @3
          unreachable
        end
        local.get 7
        i32.const 2
        i32.shl
        i32.const 129996
        i32.add
        i32.load
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 13
      i32.const 4
      i32.add
      local.get 3
      i32.load
      local.get 3
      i32.load offset=8
      local.get 0
      i32.load
      local.get 0
      i32.load offset=8
      call $fn_428
      local.set 11
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          local.tee 8
          local.get 3
          i32.load offset=4
          i32.ne
          br_if 0 (;@3;)
          local.get 8
          i32.const 1
          i32.ne
          if  ;; label = @4
            local.get 11
            i32.load8_u
            local.get 11
            i32.load8_u offset=1
            i32.const 1
            i32.shl
            i32.or
            local.get 11
            i32.load8_u offset=2
            i32.const 5
            i32.shl
            i32.or
            local.get 11
            i32.load8_u offset=3
            i32.const 2
            i32.shl
            i32.or
            local.get 11
            i32.load8_u offset=4
            i32.const 6
            i32.shl
            i32.or
            local.get 11
            i32.load8_u offset=5
            i32.const 3
            i32.shl
            i32.or
            local.get 11
            i32.load8_u offset=6
            i32.const 4
            i32.shl
            i32.or
            i32.const 255
            i32.and
            br_if 1 (;@3;)
          end
          local.get 1
          local.get 4
          i32.eq
          br_if 1 (;@2;)
          local.get 0
          i64.load32_s offset=12
          local.set 16
          local.get 0
          i32.load offset=16
          local.set 11
          local.get 0
          i32.load offset=4
          local.tee 0
          i32.const 30
          i32.ge_u
          if  ;; label = @4
            unreachable
          end
          local.get 2
          local.get 16
          local.get 0
          i32.const 2
          i32.shl
          i32.const 129996
          i32.add
          i64.load32_s
          i64.mul
          local.tee 16
          i32.wrap_i64
          i32.const 0
          local.get 16
          i64.const 2147483648
          i64.lt_u
          select
          local.tee 10
          i32.eq
          local.get 5
          local.get 10
          i32.eq
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 11
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            local.get 11
            i32.const 4
            i32.ge_u
            if  ;; label = @5
              local.get 11
              i32.const 2147483644
              i32.and
              local.set 0
              i32.const 0
              local.set 8
              loop  ;; label = @6
                local.get 10
                i32.eqz
                local.tee 7
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  local.get 4
                  local.get 10
                  memory.copy
                end
                local.get 4
                local.get 5
                i32.add
                local.set 3
                local.get 1
                local.get 2
                i32.add
                local.set 1
                local.get 7
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  local.get 3
                  local.get 10
                  memory.copy
                end
                local.get 3
                local.get 5
                i32.add
                local.set 3
                local.get 1
                local.get 2
                i32.add
                local.set 1
                local.get 7
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  local.get 3
                  local.get 10
                  memory.copy
                end
                local.get 3
                local.get 5
                i32.add
                local.set 3
                local.get 1
                local.get 2
                i32.add
                local.set 1
                local.get 7
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  local.get 3
                  local.get 10
                  memory.copy
                end
                local.get 3
                local.get 5
                i32.add
                local.set 4
                local.get 1
                local.get 2
                i32.add
                local.set 1
                local.get 8
                i32.const 4
                i32.add
                local.tee 8
                local.get 0
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 11
            i32.const 3
            i32.and
            local.tee 0
            i32.eqz
            br_if 2 (;@2;)
            i32.const 0
            local.set 3
            loop  ;; label = @5
              local.get 10
              if  ;; label = @6
                local.get 1
                local.get 4
                local.get 10
                memory.copy
              end
              local.get 4
              local.get 5
              i32.add
              local.set 4
              local.get 1
              local.get 2
              i32.add
              local.set 1
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              local.get 0
              i32.ne
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          local.get 5
          local.get 11
          i32.mul
          local.tee 0
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          local.get 4
          local.get 0
          memory.copy
          br 1 (;@2;)
        end
        local.get 1
        local.set 7
        local.get 4
        local.set 8
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          local.tee 12
          i32.const -3
          i32.and
          i32.const 4
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=4
          local.tee 10
          i32.const -3
          i32.and
          i32.const 4
          i32.ne
          br_if 0 (;@3;)
          local.get 11
          i32.load8_u offset=1
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          local.get 11
          i32.load8_u offset=3
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          local.get 11
          i32.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          local.get 11
          i32.load8_u offset=5
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1
          local.set 9
          local.get 11
          i32.load8_u offset=6
          local.set 11
          local.get 0
          i32.load offset=16
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 909816
          i32.const 909820
          local.get 10
          local.get 12
          i32.eq
          select
          i32.const 909812
          local.get 11
          select
          i32.load
          local.set 11
          i32.const 0
          local.set 10
          loop  ;; label = @4
            local.get 7
            local.get 8
            local.get 0
            i32.load offset=12
            local.get 11
            call_indirect (type 4)
            local.get 5
            local.get 8
            i32.add
            local.set 8
            local.get 2
            local.get 7
            i32.add
            local.set 7
            local.get 10
            i32.const 1
            i32.add
            local.tee 10
            local.get 0
            i32.load offset=16
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 9
        br_if 0 (;@2;)
        local.get 1
        local.set 8
        local.get 3
        local.set 7
        local.get 4
        local.set 3
        i32.const 0
        local.set 9
        i32.const 0
        local.set 10
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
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
                                  local.get 7
                                  i32.load offset=4
                                  i32.const 2
                                  i32.sub
                                  br_table 5 (;@10;) 3 (;@12;) 6 (;@9;) 5 (;@10;) 6 (;@9;) 7 (;@8;) 7 (;@8;) 5 (;@10;) 5 (;@10;) 5 (;@10;) 0 (;@15;) 10 (;@5;) 5 (;@10;) 8 (;@7;) 8 (;@7;) 5 (;@10;) 2 (;@13;) 5 (;@10;) 1 (;@14;) 5 (;@10;) 5 (;@10;) 4 (;@11;) 5 (;@10;) 5 (;@10;) 10 (;@5;) 6 (;@9;) 5 (;@10;) 5 (;@10;) 12 (;@3;)
                                end
                                i32.const 1
                                local.set 6
                                local.get 7
                                i32.load offset=16
                                local.tee 9
                                i32.const 0
                                i32.le_s
                                br_if 11 (;@3;)
                                local.get 7
                                i32.load offset=12
                                local.tee 12
                                i32.const 0
                                i32.le_s
                                br_if 11 (;@3;)
                                br 10 (;@4;)
                              end
                              i32.const 1
                              local.set 6
                              local.get 7
                              i32.load offset=16
                              local.tee 9
                              i32.const 0
                              i32.le_s
                              br_if 10 (;@3;)
                              local.get 7
                              i32.load offset=12
                              local.tee 12
                              i32.const 0
                              i32.le_s
                              br_if 10 (;@3;)
                              br 7 (;@6;)
                            end
                            i32.const 1
                            local.set 6
                            local.get 7
                            i32.load offset=16
                            local.tee 10
                            i32.const 0
                            i32.le_s
                            br_if 9 (;@3;)
                            local.get 7
                            i32.load offset=12
                            local.set 12
                            loop  ;; label = @13
                              local.get 12
                              i32.const 0
                              i32.gt_s
                              if  ;; label = @14
                                local.get 3
                                i32.const 12
                                i32.add
                                local.set 11
                                i32.const 0
                                local.set 6
                                loop  ;; label = @15
                                  local.get 6
                                  local.get 8
                                  i32.add
                                  local.get 11
                                  local.get 6
                                  i32.const 4
                                  i32.shl
                                  i32.add
                                  f32.load
                                  f32.const 0x1.fep+7 (;=255;)
                                  f32.mul
                                  i32.trunc_sat_f32_u
                                  i32.store8
                                  local.get 6
                                  i32.const 1
                                  i32.add
                                  local.tee 6
                                  local.get 7
                                  i32.load offset=12
                                  local.tee 12
                                  i32.lt_s
                                  br_if 0 (;@15;)
                                end
                                local.get 7
                                i32.load offset=16
                                local.set 10
                              end
                              local.get 3
                              local.get 5
                              i32.add
                              local.set 3
                              local.get 2
                              local.get 8
                              i32.add
                              local.set 8
                              i32.const 1
                              local.set 6
                              local.get 9
                              i32.const 1
                              i32.add
                              local.tee 9
                              local.get 10
                              i32.lt_s
                              br_if 0 (;@13;)
                            end
                            br 9 (;@3;)
                          end
                          i32.const 1
                          local.set 6
                          local.get 7
                          i32.load offset=16
                          local.tee 9
                          i32.const 0
                          i32.le_s
                          br_if 8 (;@3;)
                          local.get 7
                          i32.load offset=12
                          local.set 12
                          loop  ;; label = @12
                            i32.const 0
                            local.set 6
                            local.get 12
                            i32.const 0
                            i32.gt_s
                            if  ;; label = @13
                              loop  ;; label = @14
                                local.get 6
                                local.get 8
                                i32.add
                                local.get 3
                                local.get 6
                                i32.const 1
                                i32.shl
                                i32.add
                                i32.load8_u
                                i32.const 15
                                i32.and
                                i32.const 17
                                i32.mul
                                i32.store8
                                local.get 6
                                i32.const 1
                                i32.add
                                local.tee 6
                                local.get 7
                                i32.load offset=12
                                local.tee 12
                                i32.lt_s
                                br_if 0 (;@14;)
                              end
                              local.get 7
                              i32.load offset=16
                              local.set 9
                            end
                            local.get 3
                            local.get 5
                            i32.add
                            local.set 3
                            local.get 2
                            local.get 8
                            i32.add
                            local.set 8
                            i32.const 1
                            local.set 6
                            local.get 10
                            i32.const 1
                            i32.add
                            local.tee 10
                            local.get 9
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                          br 8 (;@3;)
                        end
                        i32.const 1
                        local.set 6
                        local.get 7
                        i32.load offset=16
                        local.tee 9
                        i32.const 0
                        i32.le_s
                        br_if 7 (;@3;)
                        local.get 7
                        i32.load offset=12
                        local.set 12
                        loop  ;; label = @11
                          i32.const 0
                          local.set 6
                          local.get 12
                          i32.const 0
                          i32.gt_s
                          if  ;; label = @12
                            loop  ;; label = @13
                              local.get 6
                              local.get 8
                              i32.add
                              local.get 3
                              local.get 6
                              i32.const 1
                              i32.shl
                              i32.add
                              i32.load8_u offset=1
                              i32.store8
                              local.get 6
                              i32.const 1
                              i32.add
                              local.tee 6
                              local.get 7
                              i32.load offset=12
                              local.tee 12
                              i32.lt_s
                              br_if 0 (;@13;)
                            end
                            local.get 7
                            i32.load offset=16
                            local.set 9
                          end
                          local.get 3
                          local.get 5
                          i32.add
                          local.set 3
                          local.get 2
                          local.get 8
                          i32.add
                          local.set 8
                          i32.const 1
                          local.set 6
                          local.get 10
                          i32.const 1
                          i32.add
                          local.tee 10
                          local.get 9
                          i32.lt_s
                          br_if 0 (;@11;)
                        end
                        br 7 (;@3;)
                      end
                      i32.const 1
                      local.set 6
                      local.get 7
                      i32.load offset=16
                      i32.const 0
                      i32.le_s
                      br_if 6 (;@3;)
                      i32.const 0
                      local.set 3
                      loop  ;; label = @10
                        local.get 7
                        i32.load offset=12
                        local.tee 5
                        if  ;; label = @11
                          local.get 8
                          i32.const 255
                          local.get 5
                          memory.fill
                        end
                        local.get 2
                        local.get 8
                        i32.add
                        local.set 8
                        local.get 3
                        i32.const 1
                        i32.add
                        local.tee 3
                        local.get 7
                        i32.load offset=16
                        i32.lt_s
                        br_if 0 (;@10;)
                      end
                      br 6 (;@3;)
                    end
                    i32.const 1
                    local.set 6
                    local.get 7
                    i32.load offset=16
                    local.tee 9
                    i32.const 0
                    i32.le_s
                    br_if 5 (;@3;)
                    local.get 7
                    i32.load offset=12
                    local.set 12
                    loop  ;; label = @9
                      i32.const 0
                      local.set 6
                      local.get 12
                      i32.const 0
                      i32.gt_s
                      if  ;; label = @10
                        loop  ;; label = @11
                          local.get 6
                          local.get 8
                          i32.add
                          local.get 3
                          local.get 6
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load8_u offset=3
                          i32.store8
                          local.get 6
                          i32.const 1
                          i32.add
                          local.tee 6
                          local.get 7
                          i32.load offset=12
                          local.tee 12
                          i32.lt_s
                          br_if 0 (;@11;)
                        end
                        local.get 7
                        i32.load offset=16
                        local.set 9
                      end
                      local.get 3
                      local.get 5
                      i32.add
                      local.set 3
                      local.get 2
                      local.get 8
                      i32.add
                      local.set 8
                      i32.const 1
                      local.set 6
                      local.get 10
                      i32.const 1
                      i32.add
                      local.tee 10
                      local.get 9
                      i32.lt_s
                      br_if 0 (;@9;)
                    end
                    br 5 (;@3;)
                  end
                  i32.const 1
                  local.set 6
                  local.get 7
                  i32.load offset=16
                  local.tee 9
                  i32.const 0
                  i32.le_s
                  br_if 4 (;@3;)
                  local.get 7
                  i32.load offset=12
                  local.set 12
                  loop  ;; label = @8
                    i32.const 0
                    local.set 6
                    local.get 12
                    i32.const 0
                    i32.gt_s
                    if  ;; label = @9
                      loop  ;; label = @10
                        local.get 6
                        local.get 8
                        i32.add
                        local.get 3
                        local.get 6
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        i32.const 30
                        i32.shr_u
                        i32.const 85
                        i32.mul
                        i32.store8
                        local.get 6
                        i32.const 1
                        i32.add
                        local.tee 6
                        local.get 7
                        i32.load offset=12
                        local.tee 12
                        i32.lt_s
                        br_if 0 (;@10;)
                      end
                      local.get 7
                      i32.load offset=16
                      local.set 9
                    end
                    local.get 3
                    local.get 5
                    i32.add
                    local.set 3
                    local.get 2
                    local.get 8
                    i32.add
                    local.set 8
                    i32.const 1
                    local.set 6
                    local.get 10
                    i32.const 1
                    i32.add
                    local.tee 10
                    local.get 9
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                  br 4 (;@3;)
                end
                i32.const 1
                local.set 6
                local.get 7
                i32.load offset=16
                local.tee 9
                i32.const 0
                i32.le_s
                br_if 3 (;@3;)
                local.get 7
                i32.load offset=12
                local.set 12
                loop  ;; label = @7
                  i32.const 0
                  local.set 6
                  local.get 12
                  i32.const 0
                  i32.gt_s
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 6
                      local.get 8
                      i32.add
                      local.get 3
                      local.get 6
                      i32.const 3
                      i32.shl
                      i32.add
                      i32.load16_u offset=6
                      call $fn_1017
                      f32.const 0x1.fep+7 (;=255;)
                      f32.mul
                      i32.trunc_sat_f32_u
                      i32.store8
                      local.get 6
                      i32.const 1
                      i32.add
                      local.tee 6
                      local.get 7
                      i32.load offset=12
                      local.tee 12
                      i32.lt_s
                      br_if 0 (;@9;)
                    end
                    local.get 7
                    i32.load offset=16
                    local.set 9
                  end
                  local.get 3
                  local.get 5
                  i32.add
                  local.set 3
                  local.get 2
                  local.get 8
                  i32.add
                  local.set 8
                  i32.const 1
                  local.set 6
                  local.get 10
                  i32.const 1
                  i32.add
                  local.tee 10
                  local.get 9
                  i32.lt_s
                  br_if 0 (;@7;)
                end
                br 3 (;@3;)
              end
              loop  ;; label = @6
                i32.const 0
                local.set 6
                local.get 12
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 6
                    local.get 8
                    i32.add
                    local.get 3
                    local.get 6
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    call $fn_1017
                    f32.const 0x1.fep+7 (;=255;)
                    f32.mul
                    i32.trunc_sat_f32_u
                    i32.store8
                    local.get 6
                    i32.const 1
                    i32.add
                    local.tee 6
                    local.get 7
                    i32.load offset=12
                    local.tee 12
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                  local.get 7
                  i32.load offset=16
                  local.set 9
                end
                local.get 3
                local.get 5
                i32.add
                local.set 3
                local.get 2
                local.get 8
                i32.add
                local.set 8
                i32.const 1
                local.set 6
                local.get 9
                local.get 10
                i32.const 1
                i32.add
                local.tee 10
                i32.gt_s
                br_if 0 (;@6;)
              end
              br 2 (;@3;)
            end
            i32.const 1
            local.set 6
            local.get 7
            i32.load offset=16
            local.tee 9
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            local.get 7
            i32.load offset=12
            local.set 12
            loop  ;; label = @5
              i32.const 0
              local.set 6
              local.get 12
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 6
                  local.get 8
                  i32.add
                  local.get 3
                  local.get 6
                  i32.const 3
                  i32.shl
                  i32.add
                  i64.load8_u offset=7
                  i64.store8
                  local.get 6
                  i32.const 1
                  i32.add
                  local.tee 6
                  local.get 7
                  i32.load offset=12
                  local.tee 12
                  i32.lt_s
                  br_if 0 (;@7;)
                end
                local.get 7
                i32.load offset=16
                local.set 9
              end
              local.get 3
              local.get 5
              i32.add
              local.set 3
              local.get 2
              local.get 8
              i32.add
              local.set 8
              i32.const 1
              local.set 6
              local.get 10
              i32.const 1
              i32.add
              local.tee 10
              local.get 9
              i32.lt_s
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          loop  ;; label = @4
            i32.const 0
            local.set 6
            local.get 12
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              loop  ;; label = @6
                local.get 6
                local.get 8
                i32.add
                i32.const -1
                local.get 3
                local.get 6
                i32.const 3
                i32.shl
                i32.add
                i64.load
                local.tee 16
                i64.const 54
                i64.shr_u
                i32.wrap_i64
                i32.const 384
                i32.sub
                i32.const 2
                i32.div_s
                i32.extend16_s
                local.tee 11
                i32.const 0
                local.get 11
                i32.const 0
                i32.gt_s
                select
                local.get 16
                i64.const -2305843009213693953
                i64.gt_u
                select
                i32.store8
                local.get 6
                i32.const 1
                i32.add
                local.tee 6
                local.get 7
                i32.load offset=12
                local.tee 12
                i32.lt_s
                br_if 0 (;@6;)
              end
              local.get 7
              i32.load offset=16
              local.set 9
            end
            local.get 3
            local.get 5
            i32.add
            local.set 3
            local.get 2
            local.get 8
            i32.add
            local.set 8
            i32.const 1
            local.set 6
            local.get 10
            i32.const 1
            i32.add
            local.tee 10
            local.get 9
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 6
        br_if 0 (;@2;)
        local.get 13
        local.get 15
        i32.store offset=636
        local.get 13
        local.get 4
        i32.store offset=632
        local.get 13
        local.get 14
        i32.store offset=628
        local.get 13
        local.get 1
        i32.store offset=624
        local.get 13
        i32.const 136
        i32.add
        local.tee 2
        local.get 13
        i32.const 448
        i32.add
        local.tee 1
        i32.store
        local.get 2
        i64.const 17179869184
        i64.store offset=48 align=4
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=4 align=4
        local.get 2
        local.get 2
        i32.const 20
        i32.add
        i32.store offset=44
        local.get 1
        local.get 13
        i32.const 192
        i32.add
        i32.const 256
        i32.const 256
        call $fn_375
        local.get 2
        local.get 7
        i32.load offset=4
        local.get 13
        i32.const 632
        i32.add
        call $via_image_encode_to_bytes_3634
        local.get 13
        i32.const 4
        i32.add
        local.get 2
        call $via_image_encode_to_bytes_983
        local.get 2
        local.get 0
        i32.load offset=4
        local.get 13
        i32.const 624
        i32.add
        call $via_image_encode_to_bytes_1252
        local.get 2
        local.get 7
        i32.load offset=12
        local.get 7
        i32.load offset=16
        call $via_image_encode_to_bytes_1054
        call $fn_280
        drop
        local.get 2
        i32.load8_u offset=52
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=44
        call $free_if_nonzero_208
      end
      i32.const 1
      local.set 8
    end
    local.get 13
    i32.const 640
    i32.add
    global.set 0
    local.get 8)
  ;; Function 1144
  (func $fn_1144 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 1
    i32.store offset=12
    i32.const 0
    local.set 1
    block  ;; label = @1
      local.get 2
      block (result i32)  ;; label = @2
        i32.const 6
        local.get 0
        local.get 6
        i32.const 12
        i32.add
        call $fn_426
        br_if 0 (;@2;)
        drop
        i32.const 4
        local.get 3
        i32.const 64
        block (result i32)  ;; label = @3
          local.get 0
          i32.load
          local.tee 5
          i32.load offset=12
          local.tee 7
          local.get 5
          i32.load offset=16
          i32.eq
          if  ;; label = @4
            local.get 5
            local.get 5
            i32.load
            i32.load offset=36
            call_indirect (type 1)
            br 1 (;@3;)
          end
          local.get 7
          i32.load
        end
        local.tee 5
        local.get 3
        i32.load
        i32.load offset=12
        call_indirect (type 5)
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 3
        local.get 5
        i32.const 0
        local.get 3
        i32.load
        i32.load offset=52
        call_indirect (type 5)
        local.set 1
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.const 48
            i32.sub
            local.set 1
            local.get 0
            call $fn_1398
            local.tee 5
            local.get 6
            i32.const 12
            i32.add
            call $fn_426
            br_if 0 (;@4;)
            local.get 4
            i32.const 2
            i32.lt_s
            br_if 0 (;@4;)
            local.get 3
            i32.const 64
            block (result i32)  ;; label = @5
              local.get 5
              i32.load
              local.tee 5
              i32.load offset=12
              local.tee 7
              local.get 5
              i32.load offset=16
              i32.eq
              if  ;; label = @6
                local.get 5
                local.get 5
                i32.load
                i32.load offset=36
                call_indirect (type 1)
                br 1 (;@5;)
              end
              local.get 7
              i32.load
            end
            local.tee 5
            local.get 3
            i32.load
            i32.load offset=12
            call_indirect (type 5)
            i32.eqz
            br_if 3 (;@1;)
            local.get 4
            i32.const 1
            i32.sub
            local.set 4
            local.get 3
            local.get 5
            i32.const 0
            local.get 3
            i32.load
            i32.load offset=52
            call_indirect (type 5)
            local.get 1
            i32.const 10
            i32.mul
            i32.add
            local.set 1
            br 1 (;@3;)
          end
        end
        local.get 5
        local.get 6
        i32.const 12
        i32.add
        call $fn_426
        i32.eqz
        br_if 1 (;@1;)
        i32.const 2
      end
      local.get 2
      i32.load
      i32.or
      i32.store
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1145
  (func $fn_1145 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    local.get 1
    i32.store offset=12
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 7
        i32.const 12
        i32.add
        call $fn_411
        if  ;; label = @3
          i32.const 0
          local.set 1
          i32.const 6
          local.set 5
          br 1 (;@2;)
        end
        i32.const 0
        local.set 1
        i32.const 4
        local.set 5
        block (result i32)  ;; label = @3
          local.get 0
          i32.load
          local.tee 6
          i32.load offset=12
          local.tee 8
          local.get 6
          i32.load offset=16
          i32.eq
          if  ;; label = @4
            local.get 6
            local.get 6
            i32.load
            i32.load offset=36
            call_indirect (type 1)
            br 1 (;@3;)
          end
          local.get 8
          i32.load8_u
        end
        local.tee 6
        i32.extend8_s
        local.tee 8
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=8
        local.get 6
        i32.const 127
        i32.and
        i32.const 2
        i32.shl
        i32.add
        i32.load8_u
        i32.const 64
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 8
        i32.const 0
        local.get 3
        i32.load
        i32.load offset=36
        call_indirect (type 5)
        local.set 1
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.const 48
            i32.sub
            local.set 1
            local.get 0
            call $fn_1399
            local.tee 5
            local.get 7
            i32.const 12
            i32.add
            call $fn_411
            br_if 0 (;@4;)
            local.get 4
            i32.const 2
            i32.lt_s
            br_if 0 (;@4;)
            block (result i32)  ;; label = @5
              local.get 5
              i32.load
              local.tee 5
              i32.load offset=12
              local.tee 6
              local.get 5
              i32.load offset=16
              i32.eq
              if  ;; label = @6
                local.get 5
                local.get 5
                i32.load
                i32.load offset=36
                call_indirect (type 1)
                br 1 (;@5;)
              end
              local.get 6
              i32.load8_u
            end
            local.tee 5
            i32.extend8_s
            local.tee 6
            i32.const 0
            i32.lt_s
            br_if 3 (;@1;)
            local.get 3
            i32.load offset=8
            local.get 5
            i32.const 127
            i32.and
            i32.const 2
            i32.shl
            i32.add
            i32.load8_u
            i32.const 64
            i32.and
            i32.eqz
            br_if 3 (;@1;)
            local.get 4
            i32.const 1
            i32.sub
            local.set 4
            local.get 3
            local.get 6
            i32.const 0
            local.get 3
            i32.load
            i32.load offset=36
            call_indirect (type 5)
            local.get 1
            i32.const 10
            i32.mul
            i32.add
            local.set 1
            br 1 (;@3;)
          end
        end
        local.get 5
        local.get 7
        i32.const 12
        i32.add
        call $fn_411
        i32.eqz
        br_if 1 (;@1;)
        i32.const 2
        local.set 5
      end
      local.get 2
      local.get 2
      i32.load
      local.get 5
      i32.or
      i32.store
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1146
  (func $fn_1146 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 3
    i32.store offset=12
    i32.const 1853172
    i32.load
    local.set 3
    local.get 1
    if  ;; label = @1
      i32.const 1853172
      i32.const 1871736
      local.get 1
      local.get 1
      i32.const -1
      i32.eq
      select
      i32.store
    end
    i32.const -1
    local.get 3
    local.get 3
    i32.const 1871736
    i32.eq
    select
    local.set 1
    local.get 5
    i32.load offset=12
    local.set 4
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 4
    i32.store offset=12
    local.get 3
    local.get 4
    i32.store offset=8
    i32.const -1
    local.set 6
    block  ;; label = @1
      i32.const 0
      i32.const 0
      local.get 2
      local.get 4
      call $fn_1256
      local.tee 4
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 4
      i32.const 1
      i32.add
      local.tee 4
      call $malloc
      local.tee 0
      i32.store
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 4
      local.get 2
      local.get 3
      i32.load offset=12
      call $fn_1256
      local.set 6
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 6
    local.get 1
    if  ;; label = @1
      i32.const 1853172
      i32.load
      drop
      local.get 1
      if  ;; label = @2
        i32.const 1853172
        i32.const 1871736
        local.get 1
        local.get 1
        i32.const -1
        i32.eq
        select
        i32.store
      end
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1147
  (func $fn_1147 (type 1) (param i32) (result i32)
    block  ;; label = @1
      local.get 0
      i32.const 74
      i32.and
      local.tee 0
      if  ;; label = @2
        local.get 0
        i32.const 64
        i32.eq
        if  ;; label = @3
          i32.const 8
          return
        end
        local.get 0
        i32.const 8
        i32.ne
        br_if 1 (;@1;)
        i32.const 16
        return
      end
      i32.const 0
      return
    end
    i32.const 10)
  ;; Function 1148
  ;; Public source: powf | match: close
  (func $fn_1148 (type 83) (param f32 f32) (result f32)
    (local i32 i32 i32 i32 f64 f64 f32 i64)
    local.get 1
    i32.reinterpret_f32
    local.tee 3
    i32.const 1
    i32.shl
    i32.const 16777216
    i32.add
    i32.const 16777217
    i32.lt_u
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.reinterpret_f32
            local.tee 2
            i32.const 2139095040
            i32.sub
            i32.const -2130706432
            i32.ge_u
            if  ;; label = @5
              local.get 5
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
            local.get 5
            i32.eqz
            br_if 1 (;@3;)
          end
          f32.const 0x1p+0 (;=1;)
          local.set 8
          local.get 2
          i32.const 1065353216
          i32.eq
          br_if 2 (;@1;)
          local.get 3
          i32.const 1
          i32.shl
          local.tee 4
          i32.eqz
          br_if 2 (;@1;)
          local.get 4
          i32.const -16777215
          i32.lt_u
          local.get 2
          i32.const 1
          i32.shl
          local.tee 2
          i32.const -16777216
          i32.le_u
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 1
            f32.add
            return
          end
          local.get 2
          i32.const 2130706432
          i32.eq
          br_if 2 (;@1;)
          f32.const 0x0p+0 (;=0;)
          local.get 1
          local.get 1
          f32.mul
          local.get 3
          i32.const 0
          i32.lt_s
          local.get 2
          i32.const 2130706432
          i32.lt_u
          i32.xor
          select
          return
        end
        local.get 2
        i32.const 1
        i32.shl
        i32.const 16777216
        i32.add
        i32.const 16777217
        i32.lt_u
        if  ;; label = @3
          local.get 0
          local.get 0
          f32.mul
          local.set 8
          local.get 2
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 8
            f32.neg
            local.get 8
            local.get 3
            call $fn_6007
            i32.const 1
            i32.eq
            select
            local.set 8
          end
          local.get 3
          i32.const 0
          i32.ge_s
          br_if 2 (;@1;)
          global.get 0
          i32.const 16
          i32.sub
          local.tee 2
          f32.const 0x1p+0 (;=1;)
          local.get 8
          f32.div
          f32.store offset=12
          local.get 2
          f32.load offset=12
          return
        end
        local.get 2
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 3
          call $fn_6007
          local.tee 2
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 0
            f32.sub
            local.tee 0
            local.get 0
            f32.div
            return
          end
          i32.const 65536
          i32.const 0
          local.get 2
          i32.const 1
          i32.eq
          select
          local.set 4
          local.get 0
          i32.reinterpret_f32
          i32.const 2147483647
          i32.and
          local.set 2
        end
        local.get 2
        i32.const 8388607
        i32.gt_u
        br_if 0 (;@2;)
        local.get 0
        f32.const 0x1p+23 (;=8.38861e+06;)
        f32.mul
        i32.reinterpret_f32
        i32.const 2147483647
        i32.and
        i32.const 192937984
        i32.sub
        local.set 2
      end
      block  ;; label = @2
        local.get 2
        local.get 2
        i32.const 1060306944
        i32.sub
        local.tee 2
        i32.const -8388608
        i32.and
        i32.sub
        f32.reinterpret_i32
        f64.promote_f32
        local.get 2
        i32.const 15
        i32.shr_u
        i32.const 240
        i32.and
        local.tee 3
        f64.load offset=896792
        f64.mul
        f64.const -0x1p+0 (;=-1;)
        f64.add
        local.tee 6
        f64.const 0x1.27616c9496e0bp-2 (;=0.288458;)
        f64.mul
        f64.const -0x1.71969a075c67ap-2 (;=-0.360926;)
        f64.add
        local.get 6
        local.get 6
        f64.mul
        local.tee 7
        local.get 7
        f64.mul
        f64.mul
        local.get 6
        f64.const 0x1.ec70a6ca7baddp-2 (;=0.480898;)
        f64.mul
        f64.const -0x1.7154748bef6c8p-1 (;=-0.721347;)
        f64.add
        local.get 7
        f64.mul
        local.get 6
        f64.const 0x1.71547652ab82bp+0 (;=1.4427;)
        f64.mul
        local.get 3
        f64.load offset=896800
        local.get 2
        i32.const 23
        i32.shr_s
        f64.convert_i32_s
        f64.add
        f64.add
        f64.add
        f64.add
        local.get 1
        f64.promote_f32
        f64.mul
        local.tee 6
        i64.reinterpret_f64
        i64.const 9223231299366420480
        i64.and
        i64.const 4638426141214900225
        i64.lt_u
        br_if 0 (;@2;)
        local.get 6
        f64.const 0x1.fffffffd1d571p+6 (;=128;)
        f64.gt
        if  ;; label = @3
          global.get 0
          i32.const 16
          i32.sub
          local.tee 2
          f32.const -0x1p+97 (;=-1.58456e+29;)
          f32.const 0x1p+97 (;=1.58456e+29;)
          local.get 4
          select
          f32.store offset=12
          local.get 2
          f32.load offset=12
          f32.const 0x1p+97 (;=1.58456e+29;)
          f32.mul
          return
        end
        local.get 6
        f64.const -0x1.2cp+7 (;=-150;)
        f64.le
        i32.eqz
        br_if 0 (;@2;)
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        f32.const -0x1p-95 (;=-2.52435e-29;)
        f32.const 0x1p-95 (;=2.52435e-29;)
        local.get 4
        select
        f32.store offset=12
        local.get 2
        f32.load offset=12
        f32.const 0x1p-95 (;=2.52435e-29;)
        f32.mul
        return
      end
      i32.const 879520
      f64.load
      local.get 6
      local.get 6
      i32.const 879512
      f64.load
      local.tee 6
      f64.add
      local.tee 7
      local.get 6
      f64.sub
      f64.sub
      local.tee 6
      f64.mul
      i32.const 879528
      f64.load
      f64.add
      local.get 6
      local.get 6
      f64.mul
      f64.mul
      i32.const 879536
      f64.load
      local.get 6
      f64.mul
      f64.const 0x1p+0 (;=1;)
      f64.add
      f64.add
      local.get 7
      i64.reinterpret_f64
      local.tee 9
      local.get 4
      i64.extend_i32_u
      i64.add
      i64.const 47
      i64.shl
      local.get 9
      i32.wrap_i64
      i32.const 31
      i32.and
      i32.const 3
      i32.shl
      i64.load offset=879256
      i64.add
      f64.reinterpret_i64
      f64.mul
      f32.demote_f64
      local.set 8
    end
    local.get 8)
  ;; Function 1149
  ;; Public source: __extenddftf2 | match: close
  (func $fn_1149 (type 106) (param i32 f64)
    (local i64 i64 i64 i64 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    i64.reinterpret_f64
    local.tee 5
    i64.const 4503599627370495
    i64.and
    local.set 2
    local.get 0
    block (result i64)  ;; label = @1
      local.get 5
      i64.const 52
      i64.shr_u
      i64.const 2047
      i64.and
      local.tee 3
      i64.const 0
      i64.ne
      if  ;; label = @2
        local.get 3
        i64.const 2047
        i64.ne
        if  ;; label = @3
          local.get 2
          i64.const 4
          i64.shr_u
          local.set 4
          local.get 3
          i64.const 15360
          i64.add
          local.set 3
          local.get 2
          i64.const 60
          i64.shl
          br 2 (;@1;)
        end
        local.get 2
        i64.const 4
        i64.shr_u
        local.set 4
        i64.const 32767
        local.set 3
        local.get 2
        i64.const 60
        i64.shl
        br 1 (;@1;)
      end
      local.get 2
      i64.eqz
      if  ;; label = @2
        i64.const 0
        local.set 3
        i64.const 0
        br 1 (;@1;)
      end
      local.get 6
      local.get 2
      i64.const 0
      local.get 2
      i64.clz
      i32.wrap_i64
      local.tee 7
      i32.const 49
      i32.add
      call $fn_739
      local.get 6
      i64.load offset=8
      i64.const 281474976710656
      i64.xor
      local.set 4
      i32.const 15372
      local.get 7
      i32.sub
      i64.extend_i32_u
      local.set 3
      local.get 6
      i64.load
    end
    i64.store
    local.get 0
    local.get 5
    i64.const -9223372036854775808
    i64.and
    local.get 3
    i64.const 48
    i64.shl
    i64.or
    local.get 4
    i64.or
    i64.store offset=8
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1150
  ;; Public source: GrGLAttribArrayState::set(GrGLGpu*, int, GrBuffer const*, GrVertexAttribType, SkSLType, int, unsigned long, int) | src/gpu/ganesh/gl/GrGLVertexArray.cpp | match: close
  (func $fn_1150 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 11
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 2
        local.get 0
        i32.load offset=452
        i32.ge_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=448
        local.get 3
        local.get 3
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        local.set 9
        local.get 2
        i32.const 28
        i32.mul
        i32.add
        local.tee 0
        i32.load8_u offset=4
        local.set 10
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 9
                if  ;; label = @7
                  local.get 10
                  i32.const 1
                  i32.and
                  br_if 1 (;@6;)
                  local.get 0
                  i32.const 1
                  i32.store8 offset=4
                  local.get 3
                  i32.load offset=8
                  local.get 7
                  i32.add
                  local.set 7
                  br 3 (;@4;)
                end
                local.get 3
                i32.const 16
                i32.sub
                i32.load
                local.set 9
                local.get 10
                i32.const 1
                i32.and
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.load
                  local.get 9
                  i32.eq
                  br_if 2 (;@5;)
                end
                local.get 0
                local.get 9
                i32.store
                local.get 0
                i32.const 0
                i32.store8 offset=4
                br 2 (;@4;)
              end
              local.get 3
              i32.load offset=8
              local.get 7
              i32.add
              local.set 7
            end
            local.get 0
            i32.load offset=8
            local.get 4
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=12
            local.get 5
            i32.const 255
            i32.and
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=16
            local.get 6
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=20
            local.get 7
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 1
          i32.const 0
          local.get 3
          call $fn_1065
          drop
          local.get 4
          i32.const 26
          i32.ge_u
          br_if 2 (;@1;)
          local.get 4
          i32.const 2
          i32.shl
          local.tee 10
          i32.const 878244
          i32.add
          i32.load
          local.set 3
          local.get 10
          i32.const 878140
          i32.add
          i32.load
          local.set 10
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                br_table 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 4 (;@2;)
              end
              local.get 1
              i32.load offset=72
              i32.load offset=4
              local.tee 9
              i32.const 3772
              i32.add
              local.get 2
              local.get 10
              local.get 3
              local.get 4
              i32.const 878111
              i32.add
              i32.load8_u
              local.get 6
              local.get 7
              local.get 9
              i32.load offset=3768
              call_indirect (type 13)
              br 1 (;@4;)
            end
            local.get 1
            i32.load offset=72
            i32.load offset=4
            local.tee 9
            i32.const 3752
            i32.add
            local.get 2
            local.get 10
            local.get 3
            local.get 6
            local.get 7
            local.get 9
            i32.load offset=3748
            call_indirect (type 11)
          end
          local.get 0
          local.get 7
          i32.store offset=20
          local.get 0
          local.get 6
          i32.store offset=16
          local.get 0
          local.get 5
          i32.store8 offset=12
          local.get 0
          local.get 4
          i32.store offset=8
        end
        block  ;; label = @3
          local.get 1
          i32.load offset=8
          i32.load8_u offset=17
          i32.const 2
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=24
          local.get 8
          i32.eq
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=72
          i32.load offset=4
          local.tee 1
          i32.const 3732
          i32.add
          local.get 2
          local.get 8
          local.get 1
          i32.load offset=3728
          call_indirect (type 4)
          local.get 0
          local.get 8
          i32.store offset=24
        end
        local.get 11
        i32.const 16
        i32.add
        global.set 0
        return
      end
      unreachable
    end
    local.get 11
    i32.const 88
    i32.store offset=4
    local.get 11
    i32.const 43030
    i32.store
    i32.const 122851
    local.get 11
    call $fn_231
    unreachable)
  ;; Function 1151
  ;; Public source: SkSL::GLSLCodeGenerator::writeStatement(SkSL::Statement const&) | src/sksl/codegen/SkSLGLSLCodeGenerator.cpp | match: exact
  (func $fn_1151 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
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
                                local.get 1
                                i32.load offset=8
                                i32.const 12
                                i32.sub
                                br_table 0 (;@14;) 8 (;@6;) 9 (;@5;) 10 (;@4;) 6 (;@8;) 1 (;@13;) 5 (;@9;) 4 (;@10;) 11 (;@3;) 2 (;@12;) 7 (;@7;) 12 (;@2;) 3 (;@11;) 12 (;@2;)
                              end
                              block (result i32)  ;; label = @14
                                block  ;; label = @15
                                  local.get 1
                                  i32.load offset=36
                                  i32.const 1
                                  i32.eq
                                  br_if 0 (;@15;)
                                  local.get 1
                                  i32.load offset=28
                                  local.tee 3
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 1
                                  i32.load offset=24
                                  local.tee 2
                                  local.get 3
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  local.set 3
                                  loop  ;; label = @16
                                    local.get 2
                                    i32.load
                                    local.tee 4
                                    local.get 4
                                    i32.load
                                    i32.load offset=12
                                    call_indirect (type 1)
                                    if  ;; label = @17
                                      local.get 3
                                      local.get 2
                                      i32.const 4
                                      i32.add
                                      local.tee 2
                                      i32.ne
                                      br_if 1 (;@16;)
                                      br 2 (;@15;)
                                    end
                                  end
                                  i32.const 0
                                  br 1 (;@14;)
                                end
                                block  ;; label = @15
                                  local.get 0
                                  i32.load8_u offset=152
                                  i32.const 1
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 0
                                  i32.load8_u offset=166
                                  i32.const 1
                                  i32.and
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 0
                                  i32.load offset=148
                                  i32.const 0
                                  i32.le_s
                                  br_if 0 (;@15;)
                                  i32.const 0
                                  local.set 2
                                  loop  ;; label = @16
                                    local.get 0
                                    i32.load offset=32
                                    local.tee 3
                                    i32.const 115965
                                    local.get 3
                                    i32.load
                                    i32.load offset=8
                                    call_indirect (type 2)
                                    local.get 2
                                    i32.const 1
                                    i32.add
                                    local.tee 2
                                    local.get 0
                                    i32.load offset=148
                                    i32.lt_s
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 0
                                i32.load offset=32
                                local.tee 2
                                i32.const 24235
                                i32.const 1
                                local.get 2
                                i32.load
                                i32.load offset=12
                                call_indirect (type 4)
                                local.get 0
                                i32.const 0
                                i32.store8 offset=152
                                local.get 0
                                i32.load offset=32
                                local.tee 2
                                i32.const 126299
                                local.get 2
                                i32.load
                                i32.load offset=8
                                call_indirect (type 2)
                                local.get 0
                                i32.const 1
                                i32.store8 offset=152
                                local.get 0
                                local.get 0
                                i32.load offset=148
                                i32.const 1
                                i32.add
                                i32.store offset=148
                                i32.const 1
                              end
                              local.get 1
                              i32.load offset=28
                              local.tee 4
                              if  ;; label = @14
                                local.get 1
                                i32.load offset=24
                                local.tee 2
                                local.get 4
                                i32.const 2
                                i32.shl
                                i32.add
                                local.set 1
                                loop  ;; label = @15
                                  block  ;; label = @16
                                    local.get 2
                                    i32.load
                                    local.tee 4
                                    local.get 4
                                    i32.load
                                    i32.load offset=12
                                    call_indirect (type 1)
                                    br_if 0 (;@16;)
                                    local.get 0
                                    local.get 2
                                    i32.load
                                    call $fn_1151
                                    local.get 0
                                    i32.load8_u offset=152
                                    br_if 0 (;@16;)
                                    local.get 0
                                    i32.load offset=32
                                    local.tee 4
                                    i32.const 126299
                                    local.get 4
                                    i32.load
                                    i32.load offset=8
                                    call_indirect (type 2)
                                    local.get 0
                                    i32.const 1
                                    i32.store8 offset=152
                                  end
                                  local.get 2
                                  i32.const 4
                                  i32.add
                                  local.tee 2
                                  local.get 1
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                              end
                              if  ;; label = @14
                                local.get 0
                                local.get 0
                                i32.load offset=148
                                local.tee 1
                                i32.const 1
                                i32.sub
                                i32.store offset=148
                                block  ;; label = @15
                                  local.get 0
                                  i32.load8_u offset=152
                                  i32.const 1
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 0
                                  i32.load8_u offset=166
                                  i32.const 1
                                  i32.and
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 1
                                  i32.const 2
                                  i32.lt_s
                                  br_if 0 (;@15;)
                                  i32.const 0
                                  local.set 2
                                  loop  ;; label = @16
                                    local.get 0
                                    i32.load offset=32
                                    local.tee 1
                                    i32.const 115965
                                    local.get 1
                                    i32.load
                                    i32.load offset=8
                                    call_indirect (type 2)
                                    local.get 2
                                    i32.const 1
                                    i32.add
                                    local.tee 2
                                    local.get 0
                                    i32.load offset=148
                                    i32.lt_s
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 0
                                i32.load offset=32
                                local.tee 1
                                i32.const 23794
                                i32.const 1
                                local.get 1
                                i32.load
                                i32.load offset=12
                                call_indirect (type 4)
                                local.get 0
                                i32.const 0
                                i32.store8 offset=152
                              end
                              return
                            end
                            local.get 0
                            i32.load offset=4
                            i32.load offset=4
                            i32.load8_u offset=28
                            i32.const 1
                            i32.eq
                            if  ;; label = @13
                              local.get 1
                              i32.load offset=12
                              call $fn_691
                              i32.eqz
                              br_if 11 (;@2;)
                            end
                            local.get 0
                            local.get 1
                            i32.load offset=12
                            i32.const 18
                            call $fn_369
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=152
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 0
                              i32.load8_u offset=166
                              i32.const 1
                              i32.and
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 0
                              i32.load offset=148
                              i32.const 0
                              i32.le_s
                              br_if 0 (;@13;)
                              i32.const 0
                              local.set 1
                              loop  ;; label = @14
                                local.get 0
                                i32.load offset=32
                                local.tee 2
                                i32.const 115965
                                local.get 2
                                i32.load
                                i32.load offset=8
                                call_indirect (type 2)
                                local.get 1
                                i32.const 1
                                i32.add
                                local.tee 1
                                local.get 0
                                i32.load offset=148
                                i32.lt_s
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 0
                            i32.load offset=32
                            local.tee 1
                            i32.const 104767
                            i32.const 1
                            local.get 1
                            i32.load
                            i32.load offset=12
                            call_indirect (type 4)
                            br 11 (;@1;)
                          end
                          block  ;; label = @12
                            local.get 0
                            i32.load8_u offset=152
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load8_u offset=166
                            i32.const 1
                            i32.and
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load offset=148
                            i32.const 0
                            i32.le_s
                            br_if 0 (;@12;)
                            loop  ;; label = @13
                              local.get 0
                              i32.load offset=32
                              local.tee 3
                              i32.const 115965
                              local.get 3
                              i32.load
                              i32.load offset=8
                              call_indirect (type 2)
                              local.get 2
                              i32.const 1
                              i32.add
                              local.tee 2
                              local.get 0
                              i32.load offset=148
                              i32.lt_s
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 0
                          i32.load offset=32
                          local.tee 2
                          i32.const 47003
                          i32.const 6
                          local.get 2
                          i32.load
                          i32.load offset=12
                          call_indirect (type 4)
                          local.get 0
                          i32.const 0
                          i32.store8 offset=152
                          block  ;; label = @12
                            local.get 1
                            i32.load offset=12
                            i32.eqz
                            if  ;; label = @13
                              local.get 0
                              i32.load offset=156
                              local.tee 1
                              i32.eqz
                              br_if 1 (;@12;)
                              local.get 1
                              i32.load8_u offset=54
                              br_if 1 (;@12;)
                              local.get 1
                              i32.load offset=44
                              i32.load8_u offset=28
                              i32.const 12
                              i32.ne
                              br_if 1 (;@12;)
                              local.get 0
                              i32.load offset=28
                              i32.load8_u offset=26
                              br_if 1 (;@12;)
                              local.get 0
                              i32.load offset=32
                              local.tee 1
                              i32.const 106703
                              i32.const 4
                              local.get 1
                              i32.load
                              i32.load offset=12
                              call_indirect (type 4)
                              local.get 0
                              i32.const 0
                              i32.store8 offset=152
                              br 1 (;@12;)
                            end
                            local.get 0
                            i32.load offset=32
                            local.tee 2
                            i32.const 115968
                            i32.const 1
                            local.get 2
                            i32.load
                            i32.load offset=12
                            call_indirect (type 4)
                            local.get 0
                            i32.const 0
                            i32.store8 offset=152
                            local.get 0
                            local.get 1
                            i32.load offset=12
                            i32.const 17
                            call $fn_369
                            local.get 0
                            i32.load8_u offset=152
                            i32.const 1
                            i32.and
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load8_u offset=166
                            i32.const 1
                            i32.and
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load offset=148
                            i32.const 0
                            i32.le_s
                            br_if 0 (;@12;)
                            i32.const 0
                            local.set 2
                            loop  ;; label = @13
                              local.get 0
                              i32.load offset=32
                              local.tee 1
                              i32.const 115965
                              local.get 1
                              i32.load
                              i32.load offset=8
                              call_indirect (type 2)
                              local.get 2
                              i32.const 1
                              i32.add
                              local.tee 2
                              local.get 0
                              i32.load offset=148
                              i32.lt_s
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 0
                          i32.load offset=32
                          local.tee 1
                          i32.const 104767
                          i32.const 1
                          local.get 1
                          i32.load
                          i32.load offset=12
                          call_indirect (type 4)
                          local.get 0
                          i32.const 0
                          i32.store8 offset=152
                          return
                        end
                        local.get 0
                        local.get 1
                        i32.const 0
                        call $fn_6072
                        return
                      end
                      block  ;; label = @10
                        local.get 0
                        i32.load8_u offset=152
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load8_u offset=166
                        i32.const 1
                        i32.and
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load offset=148
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        loop  ;; label = @11
                          local.get 0
                          i32.load offset=32
                          local.tee 3
                          i32.const 115965
                          local.get 3
                          i32.load
                          i32.load offset=8
                          call_indirect (type 2)
                          local.get 2
                          i32.const 1
                          i32.add
                          local.tee 2
                          local.get 0
                          i32.load offset=148
                          i32.lt_s
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 0
                      i32.load offset=32
                      local.tee 2
                      i32.const 111554
                      i32.const 4
                      local.get 2
                      i32.load
                      i32.load offset=12
                      call_indirect (type 4)
                      local.get 0
                      i32.const 0
                      i32.store8 offset=152
                      local.get 0
                      local.get 1
                      i32.load offset=12
                      i32.const 17
                      call $fn_369
                      block  ;; label = @10
                        local.get 0
                        i32.load8_u offset=152
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load8_u offset=166
                        i32.const 1
                        i32.and
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load offset=148
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        i32.const 0
                        local.set 2
                        loop  ;; label = @11
                          local.get 0
                          i32.load offset=32
                          local.tee 3
                          i32.const 115965
                          local.get 3
                          i32.load
                          i32.load offset=8
                          call_indirect (type 2)
                          local.get 2
                          i32.const 1
                          i32.add
                          local.tee 2
                          local.get 0
                          i32.load offset=148
                          i32.lt_s
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 0
                      i32.load offset=32
                      local.tee 2
                      i32.const 115947
                      i32.const 2
                      local.get 2
                      i32.load
                      i32.load offset=12
                      call_indirect (type 4)
                      local.get 0
                      i32.const 0
                      i32.store8 offset=152
                      local.get 0
                      local.get 1
                      i32.load offset=16
                      call $fn_1151
                      local.get 1
                      i32.load offset=20
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 0
                          i32.load8_u offset=152
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load8_u offset=166
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load offset=148
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          i32.const 0
                          local.set 2
                          loop  ;; label = @12
                            local.get 0
                            i32.load offset=32
                            local.tee 3
                            i32.const 115965
                            local.get 3
                            i32.load
                            i32.load offset=8
                            call_indirect (type 2)
                            local.get 2
                            i32.const 1
                            i32.add
                            local.tee 2
                            local.get 0
                            i32.load offset=148
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 0
                        i32.load offset=32
                        local.tee 2
                        i32.const 114695
                        i32.const 6
                        local.get 2
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        local.get 0
                        i32.const 0
                        i32.store8 offset=152
                        local.get 0
                        local.get 1
                        i32.load offset=20
                        call $fn_1151
                      end
                      return
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=28
                        br_if 0 (;@10;)
                        local.get 1
                        i32.load offset=32
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 1
                        i32.load offset=36
                        br_if 0 (;@10;)
                        block  ;; label = @11
                          local.get 0
                          i32.load8_u offset=152
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load8_u offset=166
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load offset=148
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          loop  ;; label = @12
                            local.get 0
                            i32.load offset=32
                            local.tee 3
                            i32.const 115965
                            local.get 3
                            i32.load
                            i32.load offset=8
                            call_indirect (type 2)
                            local.get 2
                            i32.const 1
                            i32.add
                            local.tee 2
                            local.get 0
                            i32.load offset=148
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 0
                        i32.load offset=32
                        local.tee 2
                        i32.const 111560
                        i32.const 7
                        local.get 2
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        local.get 0
                        i32.const 0
                        i32.store8 offset=152
                        local.get 0
                        local.get 1
                        i32.load offset=32
                        i32.const 17
                        call $fn_369
                        block  ;; label = @11
                          local.get 0
                          i32.load8_u offset=152
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load8_u offset=166
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load offset=148
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          i32.const 0
                          local.set 2
                          loop  ;; label = @12
                            local.get 0
                            i32.load offset=32
                            local.tee 3
                            i32.const 115965
                            local.get 3
                            i32.load
                            i32.load offset=8
                            call_indirect (type 2)
                            local.get 2
                            i32.const 1
                            i32.add
                            local.tee 2
                            local.get 0
                            i32.load offset=148
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                        end
                        br 1 (;@9;)
                      end
                      block  ;; label = @10
                        local.get 0
                        i32.load8_u offset=152
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load8_u offset=166
                        i32.const 1
                        i32.and
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load offset=148
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        loop  ;; label = @11
                          local.get 0
                          i32.load offset=32
                          local.tee 3
                          i32.const 115965
                          local.get 3
                          i32.load
                          i32.load offset=8
                          call_indirect (type 2)
                          local.get 2
                          i32.const 1
                          i32.add
                          local.tee 2
                          local.get 0
                          i32.load offset=148
                          i32.lt_s
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 0
                      i32.load offset=32
                      local.tee 2
                      i32.const 111539
                      i32.const 5
                      local.get 2
                      i32.load
                      i32.load offset=12
                      call_indirect (type 4)
                      local.get 0
                      i32.const 0
                      i32.store8 offset=152
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.load offset=28
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          local.get 2
                          i32.load
                          i32.load offset=12
                          call_indirect (type 1)
                          i32.eqz
                          if  ;; label = @12
                            local.get 0
                            local.get 1
                            i32.load offset=28
                            call $fn_1151
                            br 2 (;@10;)
                          end
                          local.get 0
                          i32.load8_u offset=152
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load8_u offset=166
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load offset=148
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          i32.const 0
                          local.set 2
                          loop  ;; label = @12
                            local.get 0
                            i32.load offset=32
                            local.tee 3
                            i32.const 115965
                            local.get 3
                            i32.load
                            i32.load offset=8
                            call_indirect (type 2)
                            local.get 2
                            i32.const 1
                            i32.add
                            local.tee 2
                            local.get 0
                            i32.load offset=148
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 0
                        i32.load offset=32
                        local.tee 2
                        i32.const 115514
                        i32.const 2
                        local.get 2
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        local.get 0
                        i32.const 0
                        i32.store8 offset=152
                      end
                      local.get 1
                      i32.load offset=32
                      local.tee 2
                      if  ;; label = @10
                        local.get 0
                        local.get 2
                        i32.const 17
                        call $fn_369
                      end
                      block  ;; label = @10
                        local.get 0
                        i32.load8_u offset=152
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load8_u offset=166
                        i32.const 1
                        i32.and
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load offset=148
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        i32.const 0
                        local.set 2
                        loop  ;; label = @11
                          local.get 0
                          i32.load offset=32
                          local.tee 3
                          i32.const 115965
                          local.get 3
                          i32.load
                          i32.load offset=8
                          call_indirect (type 2)
                          local.get 2
                          i32.const 1
                          i32.add
                          local.tee 2
                          local.get 0
                          i32.load offset=148
                          i32.lt_s
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 0
                      i32.load offset=32
                      local.tee 2
                      i32.const 115514
                      i32.const 2
                      local.get 2
                      i32.load
                      i32.load offset=12
                      call_indirect (type 4)
                      local.get 0
                      i32.const 0
                      i32.store8 offset=152
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=36
                        local.tee 2
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        local.get 2
                        i32.const 17
                        call $fn_369
                        local.get 0
                        i32.load8_u offset=152
                        i32.const 1
                        i32.and
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load8_u offset=166
                        i32.const 1
                        i32.and
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load offset=148
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        i32.const 0
                        local.set 2
                        loop  ;; label = @11
                          local.get 0
                          i32.load offset=32
                          local.tee 3
                          i32.const 115965
                          local.get 3
                          i32.load
                          i32.load offset=8
                          call_indirect (type 2)
                          local.get 2
                          i32.const 1
                          i32.add
                          local.tee 2
                          local.get 0
                          i32.load offset=148
                          i32.lt_s
                          br_if 0 (;@11;)
                        end
                      end
                    end
                    local.get 0
                    i32.load offset=32
                    local.tee 2
                    i32.const 115947
                    i32.const 2
                    local.get 2
                    i32.load
                    i32.load offset=12
                    call_indirect (type 4)
                    local.get 0
                    i32.const 0
                    i32.store8 offset=152
                    local.get 0
                    local.get 1
                    i32.load offset=40
                    call $fn_1151
                    return
                  end
                  block  ;; label = @8
                    local.get 0
                    i32.load8_u offset=152
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load8_u offset=166
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=148
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      local.get 0
                      i32.load offset=32
                      local.tee 3
                      i32.const 115965
                      local.get 3
                      i32.load
                      i32.load offset=8
                      call_indirect (type 2)
                      local.get 2
                      i32.const 1
                      i32.add
                      local.tee 2
                      local.get 0
                      i32.load offset=148
                      i32.lt_s
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 0
                  i32.load offset=32
                  local.tee 2
                  i32.const 114346
                  i32.const 3
                  local.get 2
                  i32.load
                  i32.load offset=12
                  call_indirect (type 4)
                  local.get 0
                  i32.const 0
                  i32.store8 offset=152
                  local.get 0
                  local.get 1
                  i32.load offset=12
                  call $fn_1151
                  block  ;; label = @8
                    local.get 0
                    i32.load8_u offset=152
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load8_u offset=166
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=148
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 2
                    loop  ;; label = @9
                      local.get 0
                      i32.load offset=32
                      local.tee 3
                      i32.const 115965
                      local.get 3
                      i32.load
                      i32.load offset=8
                      call_indirect (type 2)
                      local.get 2
                      i32.const 1
                      i32.add
                      local.tee 2
                      local.get 0
                      i32.load offset=148
                      i32.lt_s
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 0
                  i32.load offset=32
                  local.tee 2
                  i32.const 111559
                  i32.const 8
                  local.get 2
                  i32.load
                  i32.load offset=12
                  call_indirect (type 4)
                  local.get 0
                  i32.const 0
                  i32.store8 offset=152
                  local.get 0
                  local.get 1
                  i32.load offset=16
                  i32.const 17
                  call $fn_369
                  block  ;; label = @8
                    local.get 0
                    i32.load8_u offset=152
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load8_u offset=166
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=148
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 2
                    loop  ;; label = @9
                      local.get 0
                      i32.load offset=32
                      local.tee 1
                      i32.const 115965
                      local.get 1
                      i32.load
                      i32.load offset=8
                      call_indirect (type 2)
                      local.get 2
                      i32.const 1
                      i32.add
                      local.tee 2
                      local.get 0
                      i32.load offset=148
                      i32.lt_s
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 0
                  i32.load offset=32
                  local.tee 1
                  i32.const 104737
                  i32.const 2
                  local.get 1
                  i32.load
                  i32.load offset=12
                  call_indirect (type 4)
                  local.get 0
                  i32.const 0
                  i32.store8 offset=152
                  return
                end
                global.get 0
                i32.const -64
                i32.add
                local.tee 3
                global.set 0
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i32.load offset=28
                      i32.load8_u offset=35
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        local.get 0
                        local.get 0
                        i32.load offset=144
                        local.tee 2
                        i32.const 1
                        i32.add
                        i32.store offset=144
                        local.get 3
                        i32.const 32
                        i32.add
                        local.tee 4
                        local.get 2
                        call $fn_383
                        local.get 3
                        local.get 4
                        i32.const 55516
                        i32.const 21
                        call $fn_260
                        local.tee 2
                        i32.load offset=8
                        i32.store offset=56
                        local.get 3
                        local.get 2
                        i64.load align=4
                        i64.store offset=48
                        local.get 2
                        i64.const 0
                        i64.store align=4
                        local.get 2
                        i32.const 0
                        i32.store offset=8
                        local.get 3
                        i32.load8_s offset=43
                        i32.const 0
                        i32.lt_s
                        if  ;; label = @11
                          local.get 3
                          i32.load offset=40
                          drop
                          local.get 3
                          i32.load offset=32
                          call $free
                        end
                        local.get 0
                        local.get 0
                        i32.load offset=144
                        local.tee 2
                        i32.const 1
                        i32.add
                        i32.store offset=144
                        local.get 3
                        i32.const 16
                        i32.add
                        local.tee 4
                        local.get 2
                        call $fn_383
                        local.get 3
                        local.get 4
                        i32.const 58627
                        i32.const 15
                        call $fn_260
                        local.tee 2
                        i32.load offset=8
                        i32.store offset=40
                        local.get 3
                        local.get 2
                        i64.load align=4
                        i64.store offset=32
                        local.get 2
                        i64.const 0
                        i64.store align=4
                        local.get 2
                        i32.const 0
                        i32.store offset=8
                        local.get 3
                        i32.load8_s offset=27
                        i32.const 0
                        i32.lt_s
                        if  ;; label = @11
                          local.get 3
                          i32.load offset=24
                          drop
                          local.get 3
                          i32.load offset=16
                          call $free
                        end
                        local.get 0
                        local.get 0
                        i32.load offset=144
                        local.tee 2
                        i32.const 1
                        i32.add
                        i32.store offset=144
                        local.get 3
                        i32.const 4
                        i32.add
                        local.tee 4
                        local.get 2
                        call $fn_383
                        local.get 3
                        local.get 4
                        i32.const 45349
                        i32.const 14
                        call $fn_260
                        local.tee 2
                        i32.load offset=8
                        i32.store offset=24
                        local.get 3
                        local.get 2
                        i64.load align=4
                        i64.store offset=16
                        local.get 2
                        i64.const 0
                        i64.store align=4
                        local.get 2
                        i32.const 0
                        i32.store offset=8
                        local.get 3
                        i32.load8_s offset=15
                        i32.const 0
                        i32.lt_s
                        if  ;; label = @11
                          local.get 3
                          i32.load offset=12
                          drop
                          local.get 3
                          i32.load offset=4
                          call $free
                        end
                        block  ;; label = @11
                          local.get 0
                          i32.load8_u offset=152
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load8_u offset=166
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load offset=148
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          i32.const 0
                          local.set 2
                          loop  ;; label = @12
                            local.get 0
                            i32.load offset=32
                            local.tee 4
                            i32.const 115965
                            local.get 4
                            i32.load
                            i32.load offset=8
                            call_indirect (type 2)
                            local.get 2
                            i32.const 1
                            i32.add
                            local.tee 2
                            local.get 0
                            i32.load offset=148
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 0
                        i32.load offset=32
                        local.tee 2
                        i32.const 114188
                        i32.const 4
                        local.get 2
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        local.get 0
                        i32.const 0
                        i32.store8 offset=152
                        local.get 3
                        i32.load offset=36
                        local.get 3
                        i32.load8_s offset=43
                        local.tee 2
                        local.get 2
                        i32.const 0
                        i32.lt_s
                        local.tee 2
                        select
                        local.tee 4
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=32
                          local.tee 5
                          local.get 3
                          i32.load offset=32
                          local.get 3
                          i32.const 32
                          i32.add
                          local.get 2
                          select
                          local.get 4
                          local.get 5
                          i32.load
                          i32.load offset=12
                          call_indirect (type 4)
                          local.get 0
                          i32.const 0
                          i32.store8 offset=152
                        end
                        local.get 0
                        i32.load offset=32
                        local.tee 2
                        i32.const 115490
                        i32.const 3
                        local.get 2
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        local.get 0
                        i32.const 0
                        i32.store8 offset=152
                        local.get 0
                        local.get 1
                        i32.load offset=12
                        i32.const 16
                        call $fn_369
                        block  ;; label = @11
                          local.get 0
                          i32.load8_u offset=152
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load8_u offset=166
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load offset=148
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          i32.const 0
                          local.set 2
                          loop  ;; label = @12
                            local.get 0
                            i32.load offset=32
                            local.tee 4
                            i32.const 115965
                            local.get 4
                            i32.load
                            i32.load offset=8
                            call_indirect (type 2)
                            local.get 2
                            i32.const 1
                            i32.add
                            local.tee 2
                            local.get 0
                            i32.load offset=148
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 0
                        i32.load offset=32
                        local.tee 2
                        i32.const 115773
                        i32.const 2
                        local.get 2
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        local.get 0
                        i32.const 0
                        i32.store8 offset=152
                        local.get 3
                        i32.load offset=52
                        local.get 3
                        i32.load8_s offset=59
                        local.tee 2
                        local.get 2
                        i32.const 0
                        i32.lt_s
                        local.tee 2
                        select
                        local.tee 4
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=32
                          local.tee 5
                          local.get 3
                          i32.load offset=48
                          local.get 3
                          i32.const 48
                          i32.add
                          local.get 2
                          select
                          local.get 4
                          local.get 5
                          i32.load
                          i32.load offset=12
                          call_indirect (type 4)
                          local.get 0
                          i32.const 0
                          i32.store8 offset=152
                        end
                        local.get 0
                        i32.load offset=32
                        local.tee 2
                        i32.const 91463
                        i32.const 5
                        local.get 2
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        local.get 0
                        i32.const 0
                        i32.store8 offset=152
                        local.get 0
                        i32.load offset=32
                        local.tee 2
                        i32.const 126299
                        local.get 2
                        i32.load
                        i32.load offset=8
                        call_indirect (type 2)
                        local.get 0
                        i32.const 1
                        i32.store8 offset=152
                        block  ;; label = @11
                          local.get 0
                          i32.load8_u offset=166
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load offset=148
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          i32.const 0
                          local.set 2
                          loop  ;; label = @12
                            local.get 0
                            i32.load offset=32
                            local.tee 4
                            i32.const 115965
                            local.get 4
                            i32.load
                            i32.load offset=8
                            call_indirect (type 2)
                            local.get 2
                            i32.const 1
                            i32.add
                            local.tee 2
                            local.get 0
                            i32.load offset=148
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 0
                        i32.load offset=32
                        local.tee 2
                        i32.const 114183
                        i32.const 9
                        local.get 2
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        local.get 0
                        i32.const 0
                        i32.store8 offset=152
                        local.get 3
                        i32.load offset=20
                        local.get 3
                        i32.load8_s offset=27
                        local.tee 2
                        local.get 2
                        i32.const 0
                        i32.lt_s
                        local.tee 2
                        select
                        local.tee 4
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=32
                          local.tee 5
                          local.get 3
                          i32.load offset=16
                          local.get 3
                          i32.const 16
                          i32.add
                          local.get 2
                          select
                          local.get 4
                          local.get 5
                          i32.load
                          i32.load offset=12
                          call_indirect (type 4)
                          local.get 0
                          i32.const 0
                          i32.store8 offset=152
                        end
                        local.get 0
                        i32.load offset=32
                        local.tee 2
                        i32.const 115510
                        i32.const 6
                        local.get 2
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        local.get 0
                        i32.const 0
                        i32.store8 offset=152
                        local.get 3
                        i32.load offset=20
                        local.get 3
                        i32.load8_s offset=27
                        local.tee 2
                        local.get 2
                        i32.const 0
                        i32.lt_s
                        local.tee 2
                        select
                        local.tee 4
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=32
                          local.tee 5
                          local.get 3
                          i32.load offset=16
                          local.get 3
                          i32.const 16
                          i32.add
                          local.get 2
                          select
                          local.get 4
                          local.get 5
                          i32.load
                          i32.load offset=12
                          call_indirect (type 4)
                          local.get 0
                          i32.const 0
                          i32.store8 offset=152
                        end
                        local.get 0
                        i32.load offset=32
                        local.tee 2
                        i32.const 115503
                        i32.const 6
                        local.get 2
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        local.get 0
                        i32.const 0
                        i32.store8 offset=152
                        local.get 3
                        i32.load offset=20
                        local.get 3
                        i32.load8_s offset=27
                        local.tee 2
                        local.get 2
                        i32.const 0
                        i32.lt_s
                        local.tee 2
                        select
                        local.tee 4
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=32
                          local.tee 5
                          local.get 3
                          i32.load offset=16
                          local.get 3
                          i32.const 16
                          i32.add
                          local.get 2
                          select
                          local.get 4
                          local.get 5
                          i32.load
                          i32.load offset=12
                          call_indirect (type 4)
                          local.get 0
                          i32.const 0
                          i32.store8 offset=152
                        end
                        local.get 0
                        i32.load offset=32
                        local.tee 2
                        i32.const 24116
                        i32.const 5
                        local.get 2
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        local.get 0
                        i32.const 0
                        i32.store8 offset=152
                        local.get 0
                        i32.load offset=32
                        local.tee 2
                        i32.const 126299
                        local.get 2
                        i32.load
                        i32.load offset=8
                        call_indirect (type 2)
                        local.get 0
                        i32.const 1
                        i32.store8 offset=152
                        local.get 0
                        local.get 0
                        i32.load offset=148
                        i32.const 1
                        i32.add
                        local.tee 2
                        i32.store offset=148
                        local.get 1
                        i32.load offset=16
                        local.tee 1
                        i32.load offset=28
                        local.tee 4
                        i32.eqz
                        br_if 2 (;@8;)
                        local.get 1
                        i32.load offset=24
                        local.tee 1
                        local.get 4
                        i32.const 2
                        i32.shl
                        i32.add
                        local.set 7
                        i32.const 1
                        local.set 5
                        loop  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 1
                              i32.load
                              local.tee 4
                              i32.load8_u offset=12
                              i32.eqz
                              if  ;; label = @14
                                block  ;; label = @15
                                  local.get 0
                                  i32.load8_u offset=166
                                  i32.const 1
                                  i32.and
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  i32.const 0
                                  local.set 2
                                  local.get 0
                                  i32.load offset=148
                                  i32.const 0
                                  i32.le_s
                                  br_if 0 (;@15;)
                                  loop  ;; label = @16
                                    local.get 0
                                    i32.load offset=32
                                    local.tee 6
                                    i32.const 115965
                                    local.get 6
                                    i32.load
                                    i32.load offset=8
                                    call_indirect (type 2)
                                    local.get 2
                                    i32.const 1
                                    i32.add
                                    local.tee 2
                                    local.get 0
                                    i32.load offset=148
                                    i32.lt_s
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 0
                                i32.load offset=32
                                local.tee 2
                                i32.const 111522
                                i32.const 5
                                local.get 2
                                i32.load
                                i32.load offset=12
                                call_indirect (type 4)
                                local.get 0
                                i32.const 0
                                i32.store8 offset=152
                                local.get 5
                                i32.eqz
                                if  ;; label = @15
                                  local.get 3
                                  i32.load offset=52
                                  local.get 3
                                  i32.load8_s offset=59
                                  local.tee 2
                                  local.get 2
                                  i32.const 0
                                  i32.lt_s
                                  local.tee 2
                                  select
                                  local.tee 5
                                  if  ;; label = @16
                                    local.get 0
                                    i32.load offset=32
                                    local.tee 6
                                    local.get 3
                                    i32.load offset=48
                                    local.get 3
                                    i32.const 48
                                    i32.add
                                    local.get 2
                                    select
                                    local.get 5
                                    local.get 6
                                    i32.load
                                    i32.load offset=12
                                    call_indirect (type 4)
                                    local.get 0
                                    i32.const 0
                                    i32.store8 offset=152
                                  end
                                  local.get 0
                                  i32.load offset=32
                                  local.tee 2
                                  i32.const 111528
                                  i32.const 10
                                  local.get 2
                                  i32.load
                                  i32.load offset=12
                                  call_indirect (type 4)
                                  local.get 0
                                  i32.const 0
                                  i32.store8 offset=152
                                end
                                local.get 3
                                i32.load offset=36
                                local.get 3
                                i32.load8_s offset=43
                                local.tee 2
                                local.get 2
                                i32.const 0
                                i32.lt_s
                                local.tee 2
                                select
                                local.tee 5
                                if  ;; label = @15
                                  local.get 0
                                  i32.load offset=32
                                  local.tee 6
                                  local.get 3
                                  i32.load offset=32
                                  local.get 3
                                  i32.const 32
                                  i32.add
                                  local.get 2
                                  select
                                  local.get 5
                                  local.get 6
                                  i32.load
                                  i32.load offset=12
                                  call_indirect (type 4)
                                  local.get 0
                                  i32.const 0
                                  i32.store8 offset=152
                                end
                                local.get 0
                                i32.load offset=32
                                local.tee 2
                                i32.const 114994
                                i32.const 4
                                local.get 2
                                i32.load
                                i32.load offset=12
                                call_indirect (type 4)
                                local.get 0
                                i32.const 0
                                i32.store8 offset=152
                                local.get 3
                                i32.const 4
                                i32.add
                                local.tee 5
                                local.get 4
                                i64.load offset=16
                                call $fn_1142
                                local.get 3
                                i32.load offset=8
                                local.get 3
                                i32.load8_s offset=15
                                local.tee 2
                                local.get 2
                                i32.const 0
                                i32.lt_s
                                local.tee 6
                                select
                                local.tee 8
                                if (result i32)  ;; label = @15
                                  local.get 3
                                  i32.load offset=4
                                  local.get 5
                                  local.get 6
                                  select
                                  local.set 5
                                  block  ;; label = @16
                                    local.get 0
                                    i32.load8_u offset=152
                                    i32.const 1
                                    i32.ne
                                    br_if 0 (;@16;)
                                    local.get 0
                                    i32.load8_u offset=166
                                    i32.const 1
                                    i32.and
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    i32.const 0
                                    local.set 2
                                    local.get 0
                                    i32.load offset=148
                                    i32.const 0
                                    i32.le_s
                                    br_if 0 (;@16;)
                                    loop  ;; label = @17
                                      local.get 0
                                      i32.load offset=32
                                      local.tee 6
                                      i32.const 115965
                                      local.get 6
                                      i32.load
                                      i32.load offset=8
                                      call_indirect (type 2)
                                      local.get 2
                                      i32.const 1
                                      i32.add
                                      local.tee 2
                                      local.get 0
                                      i32.load offset=148
                                      i32.lt_s
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  local.get 0
                                  i32.load offset=32
                                  local.tee 2
                                  local.get 5
                                  local.get 8
                                  local.get 2
                                  i32.load
                                  i32.load offset=12
                                  call_indirect (type 4)
                                  local.get 0
                                  i32.const 0
                                  i32.store8 offset=152
                                  local.get 3
                                  i32.load8_u offset=15
                                else
                                  local.get 2
                                end
                                i32.extend8_s
                                i32.const 0
                                i32.lt_s
                                if  ;; label = @15
                                  local.get 3
                                  i32.load offset=12
                                  drop
                                  local.get 3
                                  i32.load offset=4
                                  call $free
                                end
                                block  ;; label = @15
                                  local.get 0
                                  i32.load8_u offset=152
                                  i32.const 1
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 0
                                  i32.load8_u offset=166
                                  i32.const 1
                                  i32.and
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  i32.const 0
                                  local.set 2
                                  local.get 0
                                  i32.load offset=148
                                  i32.const 0
                                  i32.le_s
                                  br_if 0 (;@15;)
                                  loop  ;; label = @16
                                    local.get 0
                                    i32.load offset=32
                                    local.tee 5
                                    i32.const 115965
                                    local.get 5
                                    i32.load
                                    i32.load offset=8
                                    call_indirect (type 2)
                                    local.get 2
                                    i32.const 1
                                    i32.add
                                    local.tee 2
                                    local.get 0
                                    i32.load offset=148
                                    i32.lt_s
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 0
                                i32.load offset=32
                                local.tee 2
                                i32.const 24218
                                i32.const 4
                                local.get 2
                                i32.load
                                i32.load offset=12
                                call_indirect (type 4)
                                local.get 0
                                i32.const 0
                                i32.store8 offset=152
                                local.get 0
                                i32.load offset=32
                                local.tee 2
                                i32.const 126299
                                local.get 2
                                i32.load
                                i32.load offset=8
                                call_indirect (type 2)
                                local.get 0
                                i32.const 1
                                i32.store8 offset=152
                                local.get 0
                                local.get 0
                                i32.load offset=148
                                i32.const 1
                                i32.add
                                i32.store offset=148
                                local.get 0
                                local.get 4
                                i32.load offset=24
                                call $fn_1151
                                local.get 0
                                i32.load8_u offset=152
                                i32.eqz
                                if  ;; label = @15
                                  local.get 0
                                  i32.load offset=32
                                  local.tee 2
                                  i32.const 126299
                                  local.get 2
                                  i32.load
                                  i32.load offset=8
                                  call_indirect (type 2)
                                  local.get 0
                                  i32.const 1
                                  i32.store8 offset=152
                                end
                                local.get 0
                                i32.load8_u offset=166
                                local.get 0
                                i32.load offset=148
                                i32.const 0
                                i32.gt_s
                                i32.and
                                local.set 4
                                block  ;; label = @15
                                  local.get 3
                                  i32.load offset=52
                                  local.get 3
                                  i32.load8_s offset=59
                                  local.tee 2
                                  local.get 2
                                  i32.const 0
                                  i32.lt_s
                                  local.tee 2
                                  select
                                  local.tee 5
                                  if  ;; label = @16
                                    local.get 3
                                    i32.load offset=48
                                    local.get 3
                                    i32.const 48
                                    i32.add
                                    local.get 2
                                    select
                                    local.set 6
                                    i32.const 0
                                    local.set 2
                                    local.get 4
                                    if  ;; label = @17
                                      loop  ;; label = @18
                                        local.get 0
                                        i32.load offset=32
                                        local.tee 4
                                        i32.const 115965
                                        local.get 4
                                        i32.load
                                        i32.load offset=8
                                        call_indirect (type 2)
                                        local.get 2
                                        i32.const 1
                                        i32.add
                                        local.tee 2
                                        local.get 0
                                        i32.load offset=148
                                        i32.lt_s
                                        br_if 0 (;@18;)
                                      end
                                    end
                                    local.get 0
                                    i32.load offset=32
                                    local.tee 2
                                    local.get 6
                                    local.get 5
                                    local.get 2
                                    i32.load
                                    i32.load offset=12
                                    call_indirect (type 4)
                                    local.get 0
                                    i32.const 0
                                    i32.store8 offset=152
                                    br 1 (;@15;)
                                  end
                                  i32.const 0
                                  local.set 2
                                  local.get 4
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  loop  ;; label = @16
                                    local.get 0
                                    i32.load offset=32
                                    local.tee 4
                                    i32.const 115965
                                    local.get 4
                                    i32.load
                                    i32.load offset=8
                                    call_indirect (type 2)
                                    local.get 2
                                    i32.const 1
                                    i32.add
                                    local.tee 2
                                    local.get 0
                                    i32.load offset=148
                                    i32.lt_s
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 0
                                i32.load offset=32
                                local.tee 2
                                i32.const 90051
                                i32.const 5
                                local.get 2
                                i32.load
                                i32.load offset=12
                                call_indirect (type 4)
                                i32.const 0
                                local.set 2
                                local.get 0
                                i32.const 0
                                i32.store8 offset=152
                                local.get 0
                                i32.load offset=32
                                local.tee 4
                                i32.const 126299
                                local.get 4
                                i32.load
                                i32.load offset=8
                                call_indirect (type 2)
                                local.get 0
                                i32.const 1
                                i32.store8 offset=152
                                local.get 0
                                local.get 0
                                i32.load offset=148
                                local.tee 4
                                i32.const 1
                                i32.sub
                                i32.store offset=148
                                block  ;; label = @15
                                  local.get 0
                                  i32.load8_u offset=166
                                  i32.const 1
                                  i32.and
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 4
                                  i32.const 2
                                  i32.lt_s
                                  br_if 0 (;@15;)
                                  loop  ;; label = @16
                                    local.get 0
                                    i32.load offset=32
                                    local.tee 4
                                    i32.const 115965
                                    local.get 4
                                    i32.load
                                    i32.load offset=8
                                    call_indirect (type 2)
                                    local.get 2
                                    i32.const 1
                                    i32.add
                                    local.tee 2
                                    local.get 0
                                    i32.load offset=148
                                    i32.lt_s
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 0
                                i32.load offset=32
                                local.tee 2
                                i32.const 23794
                                i32.const 1
                                local.get 2
                                i32.load
                                i32.load offset=12
                                call_indirect (type 4)
                                i32.const 0
                                local.set 5
                                local.get 0
                                i32.const 0
                                i32.store8 offset=152
                                br 1 (;@13;)
                              end
                              local.get 0
                              local.get 4
                              i32.load offset=24
                              call $fn_1151
                              local.get 0
                              i32.load8_u offset=152
                              br_if 1 (;@12;)
                            end
                            local.get 0
                            i32.load offset=32
                            local.tee 2
                            i32.const 126299
                            local.get 2
                            i32.load
                            i32.load offset=8
                            call_indirect (type 2)
                            local.get 0
                            i32.const 1
                            i32.store8 offset=152
                          end
                          local.get 7
                          local.get 1
                          i32.const 4
                          i32.add
                          local.tee 1
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        br 1 (;@9;)
                      end
                      block  ;; label = @10
                        local.get 0
                        i32.load8_u offset=152
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load8_u offset=166
                        i32.const 1
                        i32.and
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load offset=148
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        loop  ;; label = @11
                          local.get 0
                          i32.load offset=32
                          local.tee 4
                          i32.const 115965
                          local.get 4
                          i32.load
                          i32.load offset=8
                          call_indirect (type 2)
                          local.get 2
                          i32.const 1
                          i32.add
                          local.tee 2
                          local.get 0
                          i32.load offset=148
                          i32.lt_s
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 0
                      i32.load offset=32
                      local.tee 2
                      i32.const 111545
                      i32.const 8
                      local.get 2
                      i32.load
                      i32.load offset=12
                      call_indirect (type 4)
                      local.get 0
                      i32.const 0
                      i32.store8 offset=152
                      local.get 0
                      local.get 1
                      i32.load offset=12
                      i32.const 17
                      call $fn_369
                      block  ;; label = @10
                        local.get 0
                        i32.load8_u offset=152
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load8_u offset=166
                        i32.const 1
                        i32.and
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load offset=148
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        i32.const 0
                        local.set 2
                        loop  ;; label = @11
                          local.get 0
                          i32.load offset=32
                          local.tee 4
                          i32.const 115965
                          local.get 4
                          i32.load
                          i32.load offset=8
                          call_indirect (type 2)
                          local.get 2
                          i32.const 1
                          i32.add
                          local.tee 2
                          local.get 0
                          i32.load offset=148
                          i32.lt_s
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 0
                      i32.load offset=32
                      local.tee 2
                      i32.const 24233
                      i32.const 3
                      local.get 2
                      i32.load
                      i32.load offset=12
                      call_indirect (type 4)
                      local.get 0
                      i32.const 0
                      i32.store8 offset=152
                      local.get 0
                      i32.load offset=32
                      local.tee 2
                      i32.const 126299
                      local.get 2
                      i32.load
                      i32.load offset=8
                      call_indirect (type 2)
                      local.get 0
                      i32.const 1
                      i32.store8 offset=152
                      local.get 0
                      local.get 0
                      i32.load offset=148
                      local.tee 5
                      i32.const 1
                      i32.add
                      i32.store offset=148
                      block  ;; label = @10
                        local.get 0
                        block (result i32)  ;; label = @11
                          block  ;; label = @12
                            block (result i32)  ;; label = @13
                              local.get 1
                              i32.load offset=16
                              local.tee 2
                              i32.load offset=28
                              local.tee 4
                              i32.const 1
                              i32.eq
                              if  ;; label = @14
                                local.get 2
                                i32.load offset=24
                                local.tee 2
                                i32.load
                                i32.load8_u offset=12
                                i32.eqz
                                if  ;; label = @15
                                  local.get 2
                                  local.tee 1
                                  i32.const 4
                                  i32.add
                                  br 2 (;@13;)
                                end
                                block  ;; label = @15
                                  local.get 0
                                  i32.load8_u offset=166
                                  i32.const 1
                                  i32.and
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 5
                                  i32.const 0
                                  i32.lt_s
                                  br_if 0 (;@15;)
                                  i32.const 0
                                  local.set 2
                                  loop  ;; label = @16
                                    local.get 0
                                    i32.load offset=32
                                    local.tee 4
                                    i32.const 115965
                                    local.get 4
                                    i32.load
                                    i32.load offset=8
                                    call_indirect (type 2)
                                    local.get 2
                                    i32.const 1
                                    i32.add
                                    local.tee 2
                                    local.get 0
                                    i32.load offset=148
                                    i32.lt_s
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 0
                                i32.load offset=32
                                local.tee 2
                                i32.const 104903
                                i32.const 7
                                local.get 2
                                i32.load
                                i32.load offset=12
                                call_indirect (type 4)
                                local.get 0
                                i32.const 0
                                i32.store8 offset=152
                                local.get 0
                                i32.load offset=32
                                local.tee 2
                                i32.const 126299
                                local.get 2
                                i32.load
                                i32.load offset=8
                                call_indirect (type 2)
                                local.get 0
                                i32.const 1
                                i32.store8 offset=152
                                local.get 1
                                i32.load offset=16
                                local.tee 2
                                i32.load offset=28
                                local.set 4
                              end
                              local.get 4
                              i32.eqz
                              br_if 1 (;@12;)
                              local.get 2
                              i32.load offset=24
                              local.tee 1
                              local.get 4
                              i32.const 2
                              i32.shl
                              i32.add
                            end
                            local.set 5
                            loop  ;; label = @13
                              local.get 0
                              i32.load8_u offset=152
                              local.get 0
                              i32.load8_u offset=166
                              i32.and
                              local.get 0
                              i32.load offset=148
                              i32.const 0
                              i32.gt_s
                              i32.and
                              local.set 7
                              block  ;; label = @14
                                local.get 1
                                i32.load
                                local.tee 4
                                i32.load8_u offset=12
                                i32.const 1
                                i32.eq
                                if  ;; label = @15
                                  i32.const 0
                                  local.set 2
                                  local.get 7
                                  if  ;; label = @16
                                    loop  ;; label = @17
                                      local.get 0
                                      i32.load offset=32
                                      local.tee 7
                                      i32.const 115965
                                      local.get 7
                                      i32.load
                                      i32.load offset=8
                                      call_indirect (type 2)
                                      local.get 2
                                      i32.const 1
                                      i32.add
                                      local.tee 2
                                      local.get 0
                                      i32.load offset=148
                                      i32.lt_s
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  local.get 0
                                  i32.load offset=32
                                  local.tee 2
                                  i32.const 104780
                                  i32.const 8
                                  local.get 2
                                  i32.load
                                  i32.load offset=12
                                  call_indirect (type 4)
                                  br 1 (;@14;)
                                end
                                i32.const 0
                                local.set 2
                                local.get 7
                                if  ;; label = @15
                                  loop  ;; label = @16
                                    local.get 0
                                    i32.load offset=32
                                    local.tee 7
                                    i32.const 115965
                                    local.get 7
                                    i32.load
                                    i32.load offset=8
                                    call_indirect (type 2)
                                    local.get 2
                                    i32.const 1
                                    i32.add
                                    local.tee 2
                                    local.get 0
                                    i32.load offset=148
                                    i32.lt_s
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 0
                                i32.load offset=32
                                local.tee 2
                                i32.const 114702
                                i32.const 5
                                local.get 2
                                i32.load
                                i32.load offset=12
                                call_indirect (type 4)
                                local.get 0
                                i32.const 0
                                i32.store8 offset=152
                                local.get 3
                                i32.const 48
                                i32.add
                                local.tee 7
                                local.get 4
                                i64.load offset=16
                                call $fn_1142
                                local.get 3
                                i32.load offset=52
                                local.get 3
                                i32.load8_s offset=59
                                local.tee 2
                                local.get 2
                                i32.const 0
                                i32.lt_s
                                local.tee 6
                                select
                                local.tee 8
                                if (result i32)  ;; label = @15
                                  local.get 3
                                  i32.load offset=48
                                  local.get 7
                                  local.get 6
                                  select
                                  local.set 7
                                  block  ;; label = @16
                                    local.get 0
                                    i32.load8_u offset=152
                                    i32.const 1
                                    i32.ne
                                    br_if 0 (;@16;)
                                    local.get 0
                                    i32.load8_u offset=166
                                    i32.const 1
                                    i32.and
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    i32.const 0
                                    local.set 2
                                    local.get 0
                                    i32.load offset=148
                                    i32.const 0
                                    i32.le_s
                                    br_if 0 (;@16;)
                                    loop  ;; label = @17
                                      local.get 0
                                      i32.load offset=32
                                      local.tee 6
                                      i32.const 115965
                                      local.get 6
                                      i32.load
                                      i32.load offset=8
                                      call_indirect (type 2)
                                      local.get 2
                                      i32.const 1
                                      i32.add
                                      local.tee 2
                                      local.get 0
                                      i32.load offset=148
                                      i32.lt_s
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  local.get 0
                                  i32.load offset=32
                                  local.tee 2
                                  local.get 7
                                  local.get 8
                                  local.get 2
                                  i32.load
                                  i32.load offset=12
                                  call_indirect (type 4)
                                  local.get 0
                                  i32.const 0
                                  i32.store8 offset=152
                                  local.get 3
                                  i32.load8_u offset=59
                                else
                                  local.get 2
                                end
                                i32.extend8_s
                                i32.const 0
                                i32.lt_s
                                if  ;; label = @15
                                  local.get 3
                                  i32.load offset=56
                                  drop
                                  local.get 3
                                  i32.load offset=48
                                  call $free
                                end
                                block  ;; label = @15
                                  local.get 0
                                  i32.load8_u offset=152
                                  i32.const 1
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 0
                                  i32.load8_u offset=166
                                  i32.const 1
                                  i32.and
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  i32.const 0
                                  local.set 2
                                  local.get 0
                                  i32.load offset=148
                                  i32.const 0
                                  i32.le_s
                                  br_if 0 (;@15;)
                                  loop  ;; label = @16
                                    local.get 0
                                    i32.load offset=32
                                    local.tee 7
                                    i32.const 115965
                                    local.get 7
                                    i32.load
                                    i32.load offset=8
                                    call_indirect (type 2)
                                    local.get 2
                                    i32.const 1
                                    i32.add
                                    local.tee 2
                                    local.get 0
                                    i32.load offset=148
                                    i32.lt_s
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 0
                                i32.load offset=32
                                local.tee 2
                                i32.const 104914
                                i32.const 1
                                local.get 2
                                i32.load
                                i32.load offset=12
                                call_indirect (type 4)
                              end
                              local.get 0
                              i32.const 0
                              i32.store8 offset=152
                              local.get 0
                              i32.load offset=32
                              local.tee 2
                              i32.const 126299
                              local.get 2
                              i32.load
                              i32.load offset=8
                              call_indirect (type 2)
                              local.get 0
                              i32.const 1
                              i32.store8 offset=152
                              local.get 4
                              i32.load offset=24
                              local.tee 2
                              local.get 2
                              i32.load
                              i32.load offset=12
                              call_indirect (type 1)
                              i32.eqz
                              if  ;; label = @14
                                local.get 0
                                local.get 0
                                i32.load offset=148
                                i32.const 1
                                i32.add
                                i32.store offset=148
                                local.get 0
                                local.get 4
                                i32.load offset=24
                                call $fn_1151
                                local.get 0
                                i32.load8_u offset=152
                                i32.eqz
                                if  ;; label = @15
                                  local.get 0
                                  i32.load offset=32
                                  local.tee 2
                                  i32.const 126299
                                  local.get 2
                                  i32.load
                                  i32.load offset=8
                                  call_indirect (type 2)
                                  local.get 0
                                  i32.const 1
                                  i32.store8 offset=152
                                end
                                local.get 0
                                local.get 0
                                i32.load offset=148
                                i32.const 1
                                i32.sub
                                i32.store offset=148
                                local.get 1
                                i32.const 4
                                i32.add
                                local.tee 1
                                local.get 5
                                i32.ne
                                br_if 1 (;@13;)
                                local.get 0
                                local.get 0
                                i32.load offset=148
                                i32.const 1
                                i32.sub
                                local.tee 2
                                i32.store offset=148
                                local.get 0
                                i32.load8_u offset=152
                                i32.const 1
                                i32.and
                                br_if 4 (;@10;)
                                local.get 0
                                i32.load offset=32
                                local.tee 1
                                i32.const 126299
                                local.get 1
                                i32.load
                                i32.load offset=8
                                call_indirect (type 2)
                                local.get 0
                                i32.const 1
                                i32.store8 offset=152
                                local.get 0
                                i32.load offset=148
                                local.set 2
                                br 4 (;@10;)
                              end
                              local.get 1
                              i32.const 4
                              i32.add
                              local.tee 1
                              local.get 5
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            local.get 0
                            local.get 0
                            i32.load offset=148
                            local.tee 1
                            i32.const 1
                            i32.add
                            i32.store offset=148
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=152
                              i32.const 1
                              i32.and
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 0
                              i32.load8_u offset=166
                              i32.const 1
                              i32.and
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 1
                              i32.const 0
                              i32.lt_s
                              br_if 0 (;@13;)
                              i32.const 0
                              local.set 2
                              loop  ;; label = @14
                                local.get 0
                                i32.load offset=32
                                local.tee 1
                                i32.const 115965
                                local.get 1
                                i32.load
                                i32.load offset=8
                                call_indirect (type 2)
                                local.get 2
                                i32.const 1
                                i32.add
                                local.tee 2
                                local.get 0
                                i32.load offset=148
                                i32.lt_s
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 0
                            i32.load offset=32
                            local.tee 1
                            i32.const 85107
                            i32.const 6
                            local.get 1
                            i32.load
                            i32.load offset=12
                            call_indirect (type 4)
                            local.get 0
                            i32.const 0
                            i32.store8 offset=152
                            local.get 0
                            i32.load offset=32
                            local.tee 1
                            i32.const 126299
                            local.get 1
                            i32.load
                            i32.load offset=8
                            call_indirect (type 2)
                            local.get 0
                            i32.const 1
                            i32.store8 offset=152
                            local.get 0
                            i32.load offset=148
                            i32.const 1
                            i32.sub
                            br 1 (;@11;)
                          end
                          local.get 0
                          i32.load offset=148
                        end
                        i32.const 1
                        i32.sub
                        local.tee 2
                        i32.store offset=148
                      end
                      block  ;; label = @10
                        local.get 0
                        i32.load8_u offset=166
                        i32.const 1
                        i32.and
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 2
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        i32.const 0
                        local.set 2
                        loop  ;; label = @11
                          local.get 0
                          i32.load offset=32
                          local.tee 1
                          i32.const 115965
                          local.get 1
                          i32.load
                          i32.load offset=8
                          call_indirect (type 2)
                          local.get 2
                          i32.const 1
                          i32.add
                          local.tee 2
                          local.get 0
                          i32.load offset=148
                          i32.lt_s
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 0
                      i32.load offset=32
                      local.tee 1
                      i32.const 23794
                      i32.const 1
                      local.get 1
                      i32.load
                      i32.load offset=12
                      call_indirect (type 4)
                      local.get 0
                      i32.const 0
                      i32.store8 offset=152
                      br 2 (;@7;)
                    end
                    local.get 0
                    i32.load offset=148
                    local.set 2
                  end
                  local.get 0
                  local.get 2
                  i32.const 1
                  i32.sub
                  i32.store offset=148
                  block  ;; label = @8
                    local.get 0
                    i32.load8_u offset=166
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const 2
                    i32.lt_s
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 2
                    loop  ;; label = @9
                      local.get 0
                      i32.load offset=32
                      local.tee 1
                      i32.const 115965
                      local.get 1
                      i32.load
                      i32.load offset=8
                      call_indirect (type 2)
                      local.get 2
                      i32.const 1
                      i32.add
                      local.tee 2
                      local.get 0
                      i32.load offset=148
                      i32.lt_s
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 0
                  i32.load offset=32
                  local.tee 1
                  i32.const 23794
                  i32.const 1
                  local.get 1
                  i32.load
                  i32.load offset=12
                  call_indirect (type 4)
                  local.get 0
                  i32.const 0
                  i32.store8 offset=152
                  local.get 0
                  i32.load offset=32
                  local.tee 1
                  i32.const 126299
                  local.get 1
                  i32.load
                  i32.load offset=8
                  call_indirect (type 2)
                  local.get 0
                  i32.const 1
                  i32.store8 offset=152
                  local.get 3
                  i32.load8_s offset=27
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 3
                    i32.load offset=24
                    drop
                    local.get 3
                    i32.load offset=16
                    call $free
                  end
                  local.get 3
                  i32.load8_s offset=43
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 3
                    i32.load offset=40
                    drop
                    local.get 3
                    i32.load offset=32
                    call $free
                  end
                  local.get 3
                  i32.load8_s offset=59
                  i32.const 0
                  i32.ge_s
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load offset=56
                  drop
                  local.get 3
                  i32.load offset=48
                  call $free
                end
                local.get 3
                i32.const -64
                i32.sub
                global.set 0
                return
              end
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=152
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                i32.load8_u offset=166
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=148
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                i32.const 0
                local.set 1
                loop  ;; label = @7
                  local.get 0
                  i32.load offset=32
                  local.tee 2
                  i32.const 115965
                  local.get 2
                  i32.load
                  i32.load offset=8
                  call_indirect (type 2)
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  local.get 0
                  i32.load offset=148
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              i32.load offset=32
              local.tee 1
              i32.const 85107
              i32.const 6
              local.get 1
              i32.load
              i32.load offset=12
              call_indirect (type 4)
              br 4 (;@1;)
            end
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=152
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              i32.load8_u offset=166
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=148
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              i32.const 0
              local.set 1
              loop  ;; label = @6
                local.get 0
                i32.load offset=32
                local.tee 2
                i32.const 115965
                local.get 2
                i32.load
                i32.load offset=8
                call_indirect (type 2)
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                local.get 0
                i32.load offset=148
                i32.lt_s
                br_if 0 (;@6;)
              end
            end
            local.get 0
            i32.load offset=32
            local.tee 1
            i32.const 85363
            i32.const 9
            local.get 1
            i32.load
            i32.load offset=12
            call_indirect (type 4)
            br 3 (;@1;)
          end
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=152
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=166
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=148
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            i32.const 0
            local.set 1
            loop  ;; label = @5
              local.get 0
              i32.load offset=32
              local.tee 2
              i32.const 115965
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 2)
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 0
              i32.load offset=148
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.load offset=32
          local.tee 1
          i32.const 86221
          i32.const 8
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 4)
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=152
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=166
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=148
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 0
            i32.load offset=32
            local.tee 2
            i32.const 115965
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 2)
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 0
            i32.load offset=148
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=32
        local.tee 1
        i32.const 104767
        i32.const 1
        local.get 1
        i32.load
        i32.load offset=12
        call_indirect (type 4)
        local.get 0
        i32.const 0
        i32.store8 offset=152
      end
      return
    end
    local.get 0
    i32.const 0
    i32.store8 offset=152)
  ;; Function 1152
  ;; Public source: SkSL::GLSLCodeGenerator::getTypePrecision(SkSL::Type const&) | src/sksl/codegen/SkSLGLSLCodeGenerator.cpp | match: exact
  (func $fn_1152 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=28
    i32.load8_u offset=9
    i32.const 1
    i32.ne
    if  ;; label = @1
      i32.const 126303
      return
    end
    loop  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load8_u offset=28
            br_table 1 (;@3;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 1 (;@3;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 0 (;@4;) 2 (;@2;) 2 (;@2;) 1 (;@3;) 2 (;@2;)
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              local.get 0
              i32.load offset=8
              i32.load offset=64
              local.get 1
              i32.load
              i32.load offset=28
              call_indirect (type 3)
              br_if 0 (;@5;)
              local.get 1
              local.get 0
              i32.load offset=8
              i32.load offset=80
              local.get 1
              i32.load
              i32.load offset=28
              call_indirect (type 3)
              br_if 0 (;@5;)
              local.get 1
              local.get 0
              i32.load offset=8
              i32.load offset=16
              local.get 1
              i32.load
              i32.load offset=28
              call_indirect (type 3)
              i32.eqz
              br_if 1 (;@4;)
            end
            i32.const 114339
            i32.const 114330
            local.get 0
            i32.load offset=4
            i32.load offset=4
            i32.load8_u offset=5
            select
            return
          end
          local.get 1
          local.get 0
          i32.load offset=8
          i32.load
          local.get 1
          i32.load
          i32.load offset=28
          call_indirect (type 3)
          if  ;; label = @4
            i32.const 114339
            return
          end
          local.get 1
          local.get 0
          i32.load offset=8
          i32.load offset=32
          local.get 1
          i32.load
          i32.load offset=28
          call_indirect (type 3)
          if  ;; label = @4
            i32.const 114339
            return
          end
          i32.const 114339
          i32.const 126303
          local.get 1
          local.get 0
          i32.load offset=8
          i32.load offset=48
          local.get 1
          i32.load
          i32.load offset=28
          call_indirect (type 3)
          select
          return
        end
        local.get 1
        local.get 1
        i32.load
        i32.load offset=40
        call_indirect (type 1)
        local.set 1
        local.get 0
        i32.load offset=28
        i32.load8_u offset=9
        br_if 1 (;@1;)
      end
    end
    i32.const 126303)
  ;; Function 1153
  ;; Public source: GrGLFormatFromGLEnum(unsigned int) | src/gpu/ganesh/gl/GrGLBackendSurface.cpp (shared by several files) | match: likely
  (func $fn_1153 (type 1) (param i32) (result i32)
    (local i32)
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
                                                        i32.const 33775
                                                        i32.le_s
                                                        if  ;; label = @27
                                                          i32.const 1
                                                          local.set 1
                                                          block  ;; label = @28
                                                            local.get 0
                                                            i32.const 32828
                                                            i32.sub
                                                            br_table 3 (;@25;) 26 (;@2;) 26 (;@2;) 26 (;@2;) 4 (;@24;) 26 (;@2;) 26 (;@2;) 26 (;@2;) 26 (;@2;) 5 (;@23;) 26 (;@2;) 26 (;@2;) 26 (;@2;) 26 (;@2;) 26 (;@2;) 26 (;@2;) 26 (;@2;) 26 (;@2;) 26 (;@2;) 26 (;@2;) 26 (;@2;) 11 (;@17;) 26 (;@2;) 26 (;@2;) 26 (;@2;) 26 (;@2;) 14 (;@14;) 26 (;@2;) 27 (;@1;) 13 (;@15;) 26 (;@2;) 21 (;@7;) 0 (;@28;)
                                                          end
                                                          local.get 0
                                                          i32.const 33321
                                                          i32.sub
                                                          br_table 1 (;@26;) 18 (;@9;) 11 (;@16;) 19 (;@8;) 9 (;@18;) 25 (;@2;) 21 (;@6;) 25 (;@2;)
                                                        end
                                                        local.get 0
                                                        i32.const 36167
                                                        i32.le_s
                                                        if  ;; label = @27
                                                          local.get 0
                                                          i32.const 35055
                                                          i32.le_s
                                                          if  ;; label = @28
                                                            block  ;; label = @29
                                                              local.get 0
                                                              i32.const 33776
                                                              i32.sub
                                                              br_table 18 (;@11;) 19 (;@10;) 0 (;@29;)
                                                            end
                                                            local.get 0
                                                            i32.const 34842
                                                            i32.sub
                                                            br_table 8 (;@20;) 26 (;@2;) 26 (;@2;) 26 (;@2;) 9 (;@19;) 26 (;@2;)
                                                          end
                                                          local.get 0
                                                          i32.const 35056
                                                          i32.eq
                                                          br_if 24 (;@3;)
                                                          local.get 0
                                                          i32.const 35907
                                                          i32.ne
                                                          br_if 25 (;@2;)
                                                          i32.const 15
                                                          return
                                                        end
                                                        local.get 0
                                                        i32.const 37491
                                                        i32.le_s
                                                        if  ;; label = @27
                                                          local.get 0
                                                          i32.const 36168
                                                          i32.sub
                                                          br_table 22 (;@5;) 23 (;@4;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 6 (;@21;) 25 (;@2;) 14 (;@13;) 25 (;@2;)
                                                        end
                                                        local.get 0
                                                        i32.const 37492
                                                        i32.eq
                                                        br_if 14 (;@12;)
                                                        local.get 0
                                                        i32.const 37793
                                                        i32.eq
                                                        br_if 4 (;@22;)
                                                        local.get 0
                                                        i32.const 38586
                                                        i32.ne
                                                        br_if 24 (;@2;)
                                                        i32.const 11
                                                        return
                                                      end
                                                      i32.const 2
                                                      return
                                                    end
                                                    i32.const 3
                                                    return
                                                  end
                                                  i32.const 4
                                                  return
                                                end
                                                i32.const 5
                                                return
                                              end
                                              i32.const 6
                                              return
                                            end
                                            i32.const 7
                                            return
                                          end
                                          i32.const 8
                                          return
                                        end
                                        i32.const 24
                                        return
                                      end
                                      i32.const 9
                                      return
                                    end
                                    i32.const 10
                                    return
                                  end
                                  i32.const 12
                                  return
                                end
                                i32.const 13
                                return
                              end
                              i32.const 14
                              return
                            end
                            i32.const 16
                            return
                          end
                          i32.const 17
                          return
                        end
                        i32.const 18
                        return
                      end
                      i32.const 19
                      return
                    end
                    i32.const 20
                    return
                  end
                  i32.const 21
                  return
                end
                i32.const 22
                return
              end
              i32.const 23
              return
            end
            i32.const 25
            return
          end
          i32.const 26
          return
        end
        i32.const 27
        return
      end
      i32.const 0
      local.set 1
    end
    local.get 1)
  ;; Function 1154
  ;; Public source: GrBackendFormats::MakeGL(unsigned int, unsigned int) | src/gpu/ganesh/gl/GrGLBackendSurface.cpp | match: likely
  (func $fn_1154 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 34036
          i32.le_s
          if  ;; label = @4
            local.get 2
            i32.eqz
            br_if 3 (;@1;)
            local.get 2
            i32.const 3553
            i32.ne
            br_if 1 (;@3;)
            i32.const 1
            local.set 2
            br 3 (;@1;)
          end
          local.get 2
          i32.const 34037
          i32.eq
          br_if 1 (;@2;)
          local.get 2
          i32.const 36197
          i32.ne
          br_if 0 (;@3;)
          i32.const 3
          local.set 2
          br 2 (;@1;)
        end
        unreachable
      end
      i32.const 2
      local.set 2
    end
    local.get 3
    local.get 1
    i32.store offset=12
    local.get 3
    i32.const 1849508
    i32.store offset=8
    local.get 0
    i32.const 1
    i32.store8 offset=96
    local.get 0
    local.get 2
    i32.store offset=92
    local.get 0
    i32.const 0
    i32.store offset=88
    local.get 0
    i32.const 1
    i32.store8 offset=80
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 1849508
    i32.store
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1155
  ;; Public source: GrGpuResource::release() | src/gpu/ganesh/GrGpuResource.cpp | match: exact
  (func $fn_1155 (type 0) (param i32)
    local.get 0
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 0)
    local.get 0
    i32.load offset=112
    i32.load offset=16
    i32.load offset=64
    local.get 0
    call $fn_6112
    local.get 0
    i64.const 0
    i64.store offset=112)
  ;; Function 1156
  ;; Public source: GrTextureProxy::~GrTextureProxy() | src/gpu/ganesh/GrTextureProxy.cpp | match: likely
  (func $fn_1156 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    local.get 1
    i32.load
    local.tee 2
    i32.store
    local.get 0
    local.get 2
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.get 1
    i32.load offset=4
    i32.store
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.tee 2
    i32.load offset=8
    local.set 1
    local.get 2
    i32.const 0
    i32.store offset=8
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      call $fn_241
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      i32.load16_u offset=4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=60
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 1
      i32.atomic.rmw8.xchg_u offset=8
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        i32.const 8
        i32.add
        call $fn_435
      end
      local.get 1
      i32.const 12
      i32.add
      local.get 0
      i32.const 16
      i32.add
      call $fn_6117
      local.get 1
      i32.const 0
      i32.atomic.store8 offset=8
      local.get 0
      i32.load offset=16
      local.tee 1
      local.get 0
      i32.const 20
      i32.add
      local.tee 2
      i32.ne
      if  ;; label = @2
        local.get 1
        call $free_if_nonzero_208
      end
      local.get 0
      i64.const 0
      i64.store offset=20 align=4
      local.get 0
      local.get 2
      i32.store offset=16
      local.get 0
      i32.load offset=60
      local.set 1
      local.get 0
      i32.const 0
      i32.store offset=60
      local.get 1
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
    i32.load offset=64
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=64
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=60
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
      i32.load offset=52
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
    local.get 0
    i32.load offset=16
    local.tee 1
    local.get 0
    i32.const 20
    i32.add
    i32.ne
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 1157
  (func $fn_1157 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load
    local.set 6
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      i32.const 1
      i32.sub
      i32.const 1
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.load offset=8
        local.set 7
        local.get 5
        i32.const 204
        i32.add
        local.set 8
        local.get 1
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
        local.get 5
        local.get 1
        i64.load offset=16 align=4
        i64.store offset=192
        local.get 5
        i32.const 80
        i32.add
        local.tee 0
        i64.const 1056964608
        i64.store offset=8 align=4
        local.get 0
        i64.const 0
        i64.store align=4
        local.get 5
        local.get 5
        i64.load offset=192
        i64.store offset=8
        local.get 6
        local.get 7
        local.get 8
        local.get 2
        local.get 5
        i32.const 8
        i32.add
        local.get 0
        i32.const 1
        local.get 3
        local.get 4
        call $fn_2775
        local.set 1
        local.get 5
        i32.load offset=204
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        call $free
        br 1 (;@1;)
      end
      local.get 5
      i32.const 80
      i32.add
      local.get 6
      i32.load offset=8
      i32.load offset=120
      local.get 1
      i32.load offset=8
      i32.const 1
      call $fn_2225
      block  ;; label = @2
        local.get 5
        i32.load offset=80
        local.tee 7
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 1
          br 1 (;@2;)
        end
        local.get 5
        i32.const 56
        i32.add
        local.tee 6
        local.get 1
        local.get 7
        call $fn_1273
        local.get 1
        local.get 6
        call $fn_1422
        local.get 6
        call $fn_251
        local.get 5
        i32.const 32
        i32.add
        local.get 1
        call $fn_347
        local.set 6
        local.get 5
        i32.const 30
        i32.store offset=28
        local.get 5
        i32.const 53767
        i32.store offset=24
        local.get 5
        local.get 5
        i64.load offset=24 align=4
        i64.store offset=16
        local.get 0
        local.get 6
        local.get 5
        i32.const 16
        i32.add
        local.get 2
        local.get 3
        local.get 4
        call $fn_1832
        local.set 1
        local.get 6
        call $fn_251
      end
      local.get 5
      i32.const 88
      i32.add
      local.tee 0
      i32.load8_u offset=80
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load
        call_indirect (type 1)
        drop
      end
      local.get 0
      i32.const 0
      i32.store8 offset=80
    end
    local.get 5
    i32.const 208
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1158
  (func $fn_1158 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 5
    global.set 0
    local.get 1
    i32.load offset=32
    local.set 9
    local.get 1
    i32.load offset=8
    i32.load offset=120
    local.set 6
    local.get 5
    i32.const 40
    i32.add
    local.get 2
    call $fn_320
    local.set 1
    local.get 6
    i32.load8_u offset=16
    i32.const 2
    i32.and
    if  ;; label = @1
      local.get 3
      local.get 1
      i64.load offset=24 align=4
      local.tee 11
      i64.extend32_s
      local.get 11
      i64.const 32
      i64.shr_s
      i64.mul
      i64.const 1
      i64.gt_s
      i32.and
      local.set 8
    end
    local.get 1
    call $fn_246
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          i32.const 8
          i32.add
          local.get 2
          call $fn_320
          local.tee 3
          i32.load offset=16
          local.tee 7
          i32.const 30
          i32.lt_u
          if  ;; label = @4
            local.get 5
            i32.const 40
            i32.add
            local.tee 1
            local.get 6
            local.get 7
            i32.const 2
            i32.shl
            i32.const 874256
            i32.add
            i32.load
            local.tee 7
            i32.const 0
            call $fn_553
            local.get 5
            i32.load8_u offset=136
            local.set 10
            local.get 1
            i32.load8_u offset=80
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 1
              local.get 1
              i32.load
              i32.load
              call_indirect (type 1)
              drop
            end
            local.get 1
            i32.const 0
            i32.store8 offset=80
            local.get 3
            call $fn_246
            local.get 1
            local.get 9
            local.get 2
            local.get 7
            i32.const 5
            local.get 10
            select
            local.tee 2
            local.get 8
            local.get 4
            call $fn_6133
            local.get 5
            i32.load offset=40
            local.tee 1
            if  ;; label = @5
              local.get 1
              local.get 1
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
              i32.const 16
              i32.add
              local.tee 1
              i32.load8_u offset=96
              i32.const 1
              i32.eq
              if (result i32)  ;; label = @6
                local.get 1
                local.get 1
                i32.load
                i32.load offset=8
                call_indirect (type 1)
              else
                i32.const 0
              end
              if (result i32)  ;; label = @6
                i32.const 12816
              else
                local.get 6
                local.get 1
                local.get 2
                local.get 6
                i32.load
                i32.load offset=120
                call_indirect (type 5)
              end
              local.set 3
              local.get 5
              i32.load offset=40
              local.set 1
              local.get 5
              i32.const 0
              i32.store offset=40
              local.get 1
              i32.eqz
              br_if 2 (;@3;)
              local.get 1
              local.get 1
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
              local.tee 1
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
              local.get 0
              local.get 2
              i32.store offset=12
              local.get 0
              local.get 3
              i32.store16 offset=8
              local.get 0
              i32.const 0
              i32.store offset=4
              local.get 0
              local.get 1
              i32.store
              local.get 1
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 3 (;@2;)
              local.get 1
              local.get 1
              i32.load
              i32.load offset=4
              call_indirect (type 0)
              br 3 (;@2;)
            end
            local.get 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            local.get 0
            i32.const 12816
            i32.store16 offset=8
            br 3 (;@1;)
          end
          unreachable
        end
        local.get 0
        local.get 2
        i32.store offset=12
        local.get 0
        local.get 3
        i32.store16 offset=8
        local.get 0
        i64.const 0
        i64.store align=4
      end
      local.get 5
      i32.load offset=40
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 0
      i32.const 4
      i32.add
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 5
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 1159
  ;; Public source: GrTriangulator::makeConnectingEdge(GrTriangulator::Vertex*, GrTriangulator::Vertex*, GrTriangulator::EdgeType, GrTriangulator::Comparator const&, int) | src/gpu/ganesh/geometry/GrTriangulator.cpp | match: exact
  (func $fn_1159 (type 11) (param i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      f32.load
      local.get 2
      f32.load
      f32.eq
      if  ;; label = @2
        local.get 1
        f32.load offset=4
        local.get 2
        f32.load offset=4
        f32.eq
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      call $fn_6290
      local.tee 1
      local.get 1
      i32.load offset=4
      local.get 4
      call $fn_3765
      local.get 1
      local.get 1
      i32.load offset=8
      local.get 4
      call $fn_3766
      local.get 1
      local.get 1
      i32.load
      local.get 5
      i32.mul
      i32.store
      local.get 0
      i32.const 0
      i32.store offset=24
      block  ;; label = @2
        local.get 0
        local.get 1
        i32.const 0
        i32.const 0
        local.get 4
        call $fn_2182
        if  ;; label = @3
          local.get 1
          i32.load offset=8
          local.set 2
          local.get 1
          i32.load offset=4
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
          return
        end
        local.get 1
        i32.load offset=8
        local.set 2
      end
      local.get 2
      if  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=24
          local.tee 0
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.load offset=28
            local.tee 0
            i32.store offset=28
            br 1 (;@3;)
          end
          local.get 2
          local.get 1
          i32.load offset=28
          local.tee 0
          i32.store offset=16
        end
        local.get 1
        i32.load offset=24
        local.set 3
        block  ;; label = @3
          local.get 0
          if  ;; label = @4
            local.get 0
            local.get 3
            i32.store offset=24
            br 1 (;@3;)
          end
          local.get 2
          local.get 3
          i32.store offset=20
        end
        local.get 1
        i64.const 0
        i64.store offset=24 align=4
      end
      local.get 1
      i32.load offset=4
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.load offset=32
        local.tee 2
        if  ;; label = @3
          local.get 2
          local.get 1
          i32.load offset=36
          local.tee 2
          i32.store offset=36
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.load offset=36
        local.tee 2
        i32.store offset=24
      end
      local.get 1
      i32.load offset=32
      local.set 3
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 3
          i32.store offset=32
          br 1 (;@2;)
        end
        local.get 0
        local.get 3
        i32.store offset=28
      end
      local.get 1
      i64.const 0
      i64.store offset=32 align=4
    end)
  ;; Function 1160
  (func $fn_1160 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=4
    i32.load offset=36
    local.set 4
    local.get 0
    i32.load offset=36
    local.tee 2
    i32.const 1
    i32.atomic.rmw.add offset=4
    drop
    local.get 0
    i32.load offset=36
    local.set 1
    local.get 3
    local.get 2
    i32.store offset=16
    local.get 3
    local.get 0
    i32.load16_u offset=44
    i32.store16 offset=24
    local.get 3
    local.get 0
    i32.load offset=40
    i32.store offset=20
    local.get 3
    i32.const 12
    i32.add
    local.get 1
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 1)
    call $fn_1067
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    local.get 4
    i32.load offset=32
    local.tee 2
    if  ;; label = @1
      local.get 2
      local.get 4
      i32.load
      call $fn_799
      local.get 4
      i32.const 0
      i32.store offset=32
    end
    i32.const 2028
    call $allocate_or_abort_207
    local.set 2
    local.get 3
    i32.load offset=16
    local.set 5
    local.get 3
    i32.const 0
    i32.store offset=16
    local.get 1
    local.get 5
    i32.store offset=20
    local.get 1
    local.get 3
    i32.load16_u offset=24
    i32.store16 offset=28
    local.get 1
    local.get 3
    i32.load offset=20
    i32.store offset=24
    local.get 4
    i32.load
    i32.load offset=16
    local.set 5
    local.get 3
    i32.load offset=12
    local.set 6
    local.get 3
    i32.const 0
    i32.store offset=12
    local.get 1
    local.get 6
    i32.store offset=16
    local.get 3
    local.get 2
    local.get 4
    local.get 1
    i32.const 20
    i32.add
    local.get 5
    local.get 1
    i32.const 16
    i32.add
    call $fn_6406
    i32.store offset=28
    block  ;; label = @1
      local.get 1
      i32.load offset=16
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.const 20
      i32.add
      call $fn_438
      drop
      local.get 2
      i32.const 4
      i32.add
      call $fn_280
      drop
      local.get 2
      call $free
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=20
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 3
    i32.load offset=28
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 1
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 1
    i32.const 12
    i32.add
    call $fn_2173
    drop
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 4
    local.get 3
    i32.load offset=28
    i32.store offset=32
    local.get 1
    i32.const 32
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 3
      i32.load offset=12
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
      i32.const 20
      i32.add
      call $fn_438
      drop
      local.get 1
      i32.const 4
      i32.add
      call $fn_280
      drop
      local.get 1
      call $free
    end
    block  ;; label = @1
      local.get 3
      i32.load offset=16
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
    local.get 0
    i32.load offset=48
    local.get 3
    i32.load offset=28
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 4)
    local.get 3
    i32.load offset=28
    local.set 4
    local.get 3
    i32.const 0
    i32.store offset=28
    local.get 0
    i32.load offset=48
    local.set 1
    local.get 0
    local.get 4
    i32.store offset=48
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=48
      local.set 4
      local.get 3
      i32.load offset=28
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
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    local.get 4)
  ;; Function 1161
  ;; Public source: skgpu::ganesh::SurfaceFillContext::getOpsTask() | src/gpu/ganesh/SurfaceFillContext.cpp | match: exact
  (func $fn_1161 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=48
      local.tee 1
      if  ;; label = @2
        local.get 1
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
      local.set 1
    end
    local.get 1)
  ;; Function 1162
  ;; Public source: GrSimpleMeshDrawOpHelper::createProgramInfo(GrCaps const*, SkArenaAlloc*, GrSurfaceProxyView const&, bool, GrAppliedClip&&, GrDstProxyView const&, GrGeometryProcessor*, GrPrimitiveType, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/GrSimpleMeshDrawOpHelper.cpp | match: exact
  (func $fn_1162 (type 57) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 11
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 12
      if  ;; label = @2
        local.get 11
        local.get 12
        call $fn_2190
        br 1 (;@1;)
      end
      local.get 11
      i32.const 1
      i32.store8 offset=12
      local.get 11
      i32.const 0
      i32.store offset=8
      local.get 11
      i64.const 0
      i64.store align=4
    end
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 11
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load8_u offset=4
    i32.const 1838316
    i32.load
    call $fn_1846
    local.get 11
    call $fn_633
    local.get 11
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1163
  ;; Public source: GrBufferAllocPool::reset() | src/gpu/ganesh/GrBufferAllocPool.cpp | match: exact
  (func $fn_1163 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 0
    i32.store offset=4
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=12
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 0
          i32.load offset=8
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          i32.load
          local.tee 1
          local.get 1
          i32.load
          i32.load offset=20
          call_indirect (type 1)
          br_if 0 (;@3;)
          local.get 1
          i32.const 140
          i32.sub
          i32.load offset=144
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=12
          local.tee 1
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=8
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          i32.load
          i32.const 140
          i32.sub
          local.tee 1
          i32.load offset=112
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.load offset=156
            i32.const 4
            i32.ne
            local.get 1
            i32.load
            i32.load offset=64
            call_indirect (type 2)
            local.get 1
            i32.const 0
            i32.store offset=144
          end
        end
        local.get 0
        i32.load offset=12
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 0
          i32.load offset=8
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          i32.load
          local.tee 2
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=12
            call_indirect (type 0)
            local.get 0
            i32.load offset=12
            local.set 1
          end
          local.get 0
          i32.const 0
          i32.store offset=36
          local.get 0
          local.get 1
          i32.const 1
          i32.sub
          local.tee 1
          i32.store offset=12
          local.get 1
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=24
      local.set 1
      local.get 0
      i32.const 0
      i32.store offset=24
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load offset=4
        i32.const 1
        i32.sub
        local.tee 0
        i32.store offset=4
        local.get 0
        br_if 0 (;@2;)
        local.get 1
        call $free_if_nonzero_208
      end
      return
    end
    unreachable)
  ;; Function 1164
  ;; Public source: GrSkSLFP::setInput(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>) | src/gpu/ganesh/effects/GrSkSLFP.cpp | match: exact
  (func $fn_1164 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 0
    i32.load offset=20
    i32.store offset=56
    local.get 0
    local.get 1
    if (result i32)  ;; label = @1
      local.get 1
      i32.load offset=32
      i32.const -8
      i32.or
    else
      i32.const -1
    end
    local.get 0
    i32.load offset=32
    i32.and
    i32.store offset=32
    local.get 2
    i32.const 0
    i32.store8 offset=12
    local.get 2
    i32.const 1
    i32.store offset=8
    local.get 2
    local.get 2
    i64.load offset=8 align=4
    i64.store
    local.get 0
    local.get 1
    local.get 2
    call $fn_465
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1165
  ;; Public source: GrGeometryProcessor::AttributeSet::Iter::operator++() | src/gpu/ganesh/GrGeometryProcessor.cpp | match: close
  (func $fn_1165 (type 0) (param i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.const 1
        i32.sub
        local.tee 4
        i32.store offset=4
        local.get 0
        i32.load
        local.tee 3
        i32.load offset=4
        local.tee 5
        i32.const 26
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        local.get 3
        i32.const 16
        i32.add
        local.tee 1
        i32.store
        local.get 0
        local.get 0
        i32.load offset=8
        local.get 5
        i32.const 2
        i32.shl
        i32.const 858624
        i32.add
        i32.load
        i32.add
        i32.store offset=8
        block  ;; label = @3
          local.get 4
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 1
            br 1 (;@3;)
          end
          local.get 3
          i32.load8_u offset=24
          br_if 1 (;@2;)
          loop  ;; label = @4
            local.get 1
            i32.load8_u offset=24
            local.get 1
            i32.const 16
            i32.add
            local.set 1
            i32.eqz
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 1
        i32.store
      end
      local.get 2
      i32.const 16
      i32.add
      global.set 0
      return
    end
    local.get 2
    i32.const 578
    i32.store offset=4
    local.get 2
    i32.const 56431
    i32.store
    i32.const 122005
    local.get 2
    call $fn_231
    unreachable)
  ;; Function 1166
  ;; Public source: GrGeometryProcessor::AttributeSet::Iter::operator*() const | src/gpu/ganesh/GrGeometryProcessor.cpp | match: exact
  (func $fn_1166 (type 2) (param i32 i32)
    (local i32 i64)
    local.get 1
    i32.load
    local.tee 2
    i32.load offset=12
    i32.const 1
    i32.ne
    if  ;; label = @1
      local.get 0
      local.get 2
      v128.load align=4
      v128.store align=4
      return
    end
    local.get 2
    i64.load align=4
    local.set 3
    local.get 2
    i32.load8_u offset=8
    local.set 2
    local.get 0
    local.get 1
    i32.load offset=8
    i32.store offset=12
    local.get 0
    local.get 2
    i32.store8 offset=8
    local.get 0
    local.get 3
    i64.store align=4)
  ;; Function 1167
  ;; Public source: GrGeometryProcessor::TextureSampler::reset(GrSamplerState, GrBackendFormat const&, skgpu::Swizzle const&) | src/gpu/ganesh/GrGeometryProcessor.cpp | match: close
  (func $fn_1167 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load offset=92
        local.tee 5
        i32.const 2
        i32.sub
        i32.const 2
        i32.ge_u
        if  ;; label = @3
          local.get 5
          i32.const 1
          i32.eq
          br_if 1 (;@2;)
          local.get 4
          i32.const 302
          i32.store offset=4
          local.get 4
          i32.const 56099
          i32.store
          i32.const 122730
          local.get 4
          call $fn_231
          unreachable
        end
        local.get 1
        i32.load offset=4
        local.set 1
        local.get 0
        i64.const 4294967296
        i64.store offset=8
        local.get 0
        local.get 1
        i32.store offset=4
        local.get 0
        i32.const 0
        i32.store16
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      v128.load align=4
      v128.store align=4
    end
    local.get 0
    i32.const 16
    i32.add
    local.get 2
    call $fn_1428
    local.get 3
    i32.load16_u
    local.set 1
    local.get 0
    i32.const 1
    i32.store8 offset=122
    local.get 0
    local.get 1
    i32.store16 offset=120
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1168
  ;; Public source: hb_alloc_pool_t::alloc(unsigned long, unsigned int) | third_party/externals/harfbuzz/src/hb-subset-table-color.cc (shared by several files) | match: exact
  (func $fn_1168 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 4
      i32.add
      local.set 7
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load
                i32.const 2
                i32.shr_u
                local.get 1
                i32.lt_u
                if  ;; label = @7
                  i32.const 0
                  local.set 2
                  local.get 1
                  i32.const 0
                  local.get 1
                  i32.const 0
                  i32.gt_s
                  local.tee 1
                  select
                  local.set 4
                  local.get 1
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 4
                      local.get 2
                      local.get 2
                      i32.const 1
                      i32.shr_u
                      i32.add
                      i32.const 8
                      i32.add
                      local.tee 2
                      i32.gt_u
                      br_if 0 (;@9;)
                    end
                    i32.const 0
                    local.get 2
                    call $fn_229
                    local.tee 5
                    i32.eqz
                    br_if 7 (;@1;)
                  end
                  block  ;; label = @8
                    local.get 4
                    i32.eqz
                    local.tee 1
                    br_if 0 (;@8;)
                    local.get 1
                    br_if 0 (;@8;)
                    local.get 5
                    i32.const 0
                    local.get 4
                    memory.fill
                  end
                  local.get 0
                  i32.load offset=8
                  local.tee 1
                  local.get 0
                  i32.load offset=4
                  i32.ge_s
                  if  ;; label = @8
                    local.get 7
                    local.get 1
                    i32.const 1
                    i32.add
                    i32.const 0
                    call $fn_223
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 0
                    i32.load offset=8
                    local.set 1
                  end
                  local.get 0
                  local.get 1
                  i32.const 1
                  i32.add
                  i32.store offset=8
                  local.get 0
                  i32.load offset=12
                  local.get 1
                  i32.const 12
                  i32.mul
                  i32.add
                  local.tee 1
                  local.get 5
                  i32.store offset=8
                  local.get 1
                  local.get 4
                  i32.store offset=4
                  local.get 1
                  local.get 2
                  i32.store
                  i32.const 0
                  local.set 1
                  i32.const 0
                  local.set 4
                  br 5 (;@2;)
                end
                local.get 0
                i32.load offset=20
                local.tee 5
                local.get 2
                local.get 2
                i32.const 1
                i32.sub
                local.tee 9
                local.get 0
                i32.load offset=16
                local.tee 3
                i32.and
                i32.sub
                local.get 9
                i32.and
                local.tee 4
                local.get 1
                i32.add
                i32.ge_u
                br_if 3 (;@3;)
                local.get 7
                local.get 0
                i32.load offset=8
                i32.const 1
                i32.add
                local.tee 3
                i32.const 0
                local.get 3
                i32.const 0
                i32.gt_s
                select
                local.tee 6
                i32.const 0
                call $fn_223
                i32.eqz
                br_if 1 (;@5;)
                block  ;; label = @7
                  local.get 0
                  i32.load offset=8
                  local.tee 3
                  local.get 6
                  i32.lt_u
                  if  ;; label = @8
                    local.get 6
                    local.get 3
                    i32.sub
                    i32.const 12
                    i32.mul
                    local.tee 5
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 5
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 0
                    i32.load offset=12
                    local.get 3
                    i32.const 12
                    i32.mul
                    i32.add
                    i32.const 0
                    local.get 5
                    memory.fill
                    br 1 (;@7;)
                  end
                  local.get 3
                  local.get 6
                  i32.le_u
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 6
                  i32.sub
                  local.set 5
                  local.get 0
                  i32.load offset=12
                  local.get 3
                  i32.const 12
                  i32.mul
                  i32.add
                  local.set 3
                  loop  ;; label = @8
                    local.get 3
                    i32.const 12
                    i32.sub
                    local.tee 4
                    i32.load
                    i32.const 1
                    i32.sub
                    i32.const -3
                    i32.le_u
                    if  ;; label = @9
                      local.get 3
                      i32.const 8
                      i32.sub
                      i32.const 0
                      i32.store
                      local.get 3
                      i32.const 4
                      i32.sub
                      i32.load
                      call $free
                    end
                    local.get 3
                    i32.const 8
                    i32.sub
                    i32.const 0
                    i32.store
                    local.get 4
                    i32.const 0
                    i32.store
                    local.get 3
                    i32.const 4
                    i32.sub
                    i32.const 0
                    i32.store
                    local.get 4
                    local.set 3
                    local.get 5
                    i32.const 1
                    i32.sub
                    local.tee 5
                    br_if 0 (;@8;)
                  end
                end
                local.get 0
                local.get 6
                i32.store offset=8
                br 2 (;@4;)
              end
              i32.const 1858944
              i32.const 810032
              i64.load
              i64.store
              i32.const 1858952
              i32.const 810040
              i32.load
              i32.store
              local.get 2
              i32.const 1
              i32.sub
              i32.const -2
              i32.lt_u
              local.set 1
              local.get 5
              local.set 4
              br 3 (;@2;)
            end
            i32.const 1858944
            i32.const 810032
            i64.load
            i64.store
            i32.const 1858952
            i32.const 810040
            i32.load
            i32.store
          end
          i32.const 0
          local.set 3
          local.get 7
          i32.load
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=12
          local.get 0
          i32.load offset=8
          i32.const 12
          i32.mul
          i32.add
          local.tee 6
          i32.const 12
          i32.sub
          local.tee 7
          i32.load
          local.tee 4
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 0
          i32.load
          local.tee 3
          i32.const 0
          local.get 3
          i32.const 0
          i32.gt_s
          select
          local.set 5
          block  ;; label = @4
            local.get 3
            local.get 4
            i32.le_s
            br_if 0 (;@4;)
            local.get 4
            local.set 3
            loop  ;; label = @5
              local.get 5
              local.get 3
              local.get 3
              i32.const 1
              i32.shr_u
              i32.add
              i32.const 8
              i32.add
              local.tee 3
              i32.gt_u
              br_if 0 (;@5;)
            end
            local.get 6
            i32.const 4
            i32.sub
            local.tee 10
            i32.load
            local.set 8
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  if (result i32)  ;; label = @8
                    local.get 8
                  else
                    local.get 8
                    br_if 1 (;@7;)
                    i32.const 0
                  end
                  local.get 3
                  call $fn_229
                  local.tee 4
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
                local.get 3
                call $malloc
                local.tee 4
                i32.eqz
                br_if 1 (;@5;)
                local.get 6
                i32.const 8
                i32.sub
                i32.load
                local.tee 8
                i32.eqz
                br_if 0 (;@6;)
                local.get 8
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                local.get 10
                i32.load
                local.get 8
                memory.copy
              end
              local.get 10
              local.get 4
              i32.store
              local.get 7
              local.get 3
              i32.store
              br 1 (;@4;)
            end
            local.get 3
            local.get 7
            i32.load
            local.tee 4
            i32.le_u
            br_if 0 (;@4;)
            local.get 7
            local.get 4
            i32.const -1
            i32.xor
            i32.store
            i32.const 0
            return
          end
          block  ;; label = @4
            local.get 5
            local.get 6
            i32.const 8
            i32.sub
            local.tee 4
            i32.load
            local.tee 3
            i32.le_u
            br_if 0 (;@4;)
            local.get 5
            local.get 3
            i32.sub
            local.tee 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.const 4
            i32.sub
            i32.load
            local.get 3
            i32.add
            i32.const 0
            local.get 7
            memory.fill
          end
          local.get 4
          local.get 5
          i32.store
          local.get 6
          i32.const 4
          i32.sub
          i32.load
          local.set 3
          local.get 0
          i32.const 0
          i32.store offset=24
          local.get 2
          local.get 3
          local.get 9
          i32.and
          i32.sub
          local.get 9
          i32.and
          local.set 4
        end
        local.get 5
        local.get 4
        local.get 4
        local.get 5
        i32.gt_u
        select
        local.tee 2
        local.get 3
        i32.add
        local.set 3
        local.get 0
        i32.load offset=24
        local.get 2
        i32.add
        local.set 4
        local.get 5
        local.get 2
        i32.sub
        local.tee 2
        local.get 1
        i32.lt_u
        if  ;; label = @3
          local.get 2
          local.set 1
        end
        local.get 0
        local.get 1
        local.get 4
        i32.add
        i32.store offset=24
        local.get 0
        local.get 2
        local.get 1
        i32.sub
        i32.store offset=20
        local.get 0
        local.get 1
        local.get 3
        i32.add
        i32.store offset=16
        br 1 (;@1;)
      end
      local.get 7
      i32.load
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 2
        i32.const 2
        i32.ge_u
        if  ;; label = @3
          local.get 0
          i32.load offset=12
          local.get 2
          i32.const 12
          i32.mul
          i32.add
          local.tee 0
          i32.const 12
          i32.sub
          local.tee 2
          i32.load
          local.set 3
          local.get 2
          local.get 0
          i32.const 24
          i32.sub
          local.tee 2
          i32.load
          i32.store
          local.get 2
          local.get 3
          i32.store
          local.get 0
          i32.const 8
          i32.sub
          local.tee 2
          i32.load
          local.set 3
          local.get 2
          local.get 0
          i32.const 20
          i32.sub
          local.tee 2
          i32.load
          i32.store
          local.get 2
          local.get 3
          i32.store
          local.get 0
          i32.const 4
          i32.sub
          local.tee 2
          i32.load
          local.set 3
          local.get 2
          local.get 0
          i32.const 16
          i32.sub
          local.tee 0
          i32.load
          i32.store
          local.get 0
          local.get 3
          i32.store
        end
        local.get 5
        local.set 3
      end
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      call $free
      local.get 3
      return
    end
    local.get 3)
  ;; Function 1169
  ;; Public source: hb_hashmap_t<unsigned int, Triple, false>::is_equal(hb_hashmap_t<unsigned int, Triple, false> const&) const | third_party/externals/harfbuzz/src/hb-subset-table-color.cc (shared by several files) | match: exact
  (func $fn_1169 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 f64 f64)
    local.get 0
    i32.load offset=16
    local.get 1
    i32.load offset=16
    i32.ne
    if  ;; label = @1
      i32.const 0
      return
    end
    i32.const 1
    local.set 4
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      i32.const 1
      i32.add
      local.tee 3
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=32
      local.set 0
      block  ;; label = @2
        loop  ;; label = @3
          local.get 0
          i32.load8_u offset=4
          i32.const 1
          i32.and
          br_if 1 (;@2;)
          local.get 0
          i32.const 32
          i32.add
          local.set 0
          local.get 3
          i32.const 1
          i32.sub
          local.tee 3
          br_if 0 (;@3;)
        end
        i32.const 1
        return
      end
      local.get 0
      local.get 3
      i32.const 5
      i32.shl
      i32.add
      local.set 8
      local.get 1
      i32.load offset=32
      local.tee 5
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          local.set 2
          local.get 3
          i32.eqz
          if  ;; label = @4
            i32.const 1858944
            local.tee 2
            i32.const 810032
            v128.load
            v128.store
            i32.const 1858960
            i32.const 810048
            v128.load
            v128.store
          end
          local.get 2
          f64.load offset=24
          local.get 2
          f64.load offset=16
          local.get 2
          f64.load offset=8
          block (result i32)  ;; label = @4
            i32.const 810032
            local.get 5
            local.get 2
            i32.load
            local.tee 4
            i32.const 506952113
            i32.mul
            i32.const 1073741823
            i32.and
            local.get 1
            i32.load offset=28
            i32.rem_u
            local.tee 2
            i32.const 5
            i32.shl
            i32.add
            local.tee 6
            i32.load offset=4
            local.tee 7
            i32.const 2
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            drop
            block  ;; label = @5
              local.get 4
              local.get 6
              i32.load
              i32.ne
              if  ;; label = @6
                local.get 1
                i32.load offset=24
                local.set 9
                i32.const 0
                local.set 6
                loop  ;; label = @7
                  local.get 5
                  local.get 6
                  i32.const 1
                  i32.add
                  local.tee 6
                  local.get 2
                  i32.add
                  local.get 9
                  i32.and
                  local.tee 2
                  i32.const 5
                  i32.shl
                  i32.add
                  local.tee 10
                  i32.load offset=4
                  local.tee 7
                  i32.const 2
                  i32.and
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 10
                  i32.load
                  local.get 4
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 5
              local.get 2
              i32.const 5
              i32.shl
              i32.add
              i32.const 8
              i32.add
              i32.const 810032
              local.get 7
              i32.const 1
              i32.and
              select
              br 1 (;@4;)
            end
            i32.const 810032
          end
          local.tee 2
          f64.load
          f64.ne
          if  ;; label = @4
            i32.const 0
            return
          end
          local.get 2
          f64.load offset=8
          f64.ne
          if  ;; label = @4
            i32.const 0
            return
          end
          local.get 2
          f64.load offset=16
          f64.ne
          if  ;; label = @4
            i32.const 0
            return
          end
          local.get 0
          local.get 3
          i32.const 5
          i32.shl
          i32.add
          local.set 4
          local.get 0
          local.set 2
          block  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.const 1
                i32.sub
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.load8_u offset=36
                local.get 2
                i32.const 32
                i32.add
                local.tee 0
                local.set 2
                i32.const 1
                i32.and
                i32.eqz
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
            end
            local.get 4
            local.set 0
            i32.const 0
            local.set 3
          end
          local.get 0
          local.get 8
          i32.ne
          br_if 0 (;@3;)
          i32.const 1
          local.set 4
          local.get 3
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        unreachable
      end
      i32.const 810048
      f64.load
      local.set 11
      i32.const 810040
      f64.load
      local.set 12
      i32.const 810032
      f64.load
      local.set 13
      loop  ;; label = @2
        local.get 0
        local.set 2
        local.get 3
        i32.eqz
        if  ;; label = @3
          i32.const 1858944
          local.tee 2
          i32.const 810032
          v128.load
          v128.store
          i32.const 1858960
          i32.const 810048
          v128.load
          v128.store
        end
        local.get 13
        local.get 2
        f64.load offset=8
        f64.eq
        local.get 12
        local.get 2
        f64.load offset=16
        f64.eq
        i32.and
        local.get 11
        local.get 2
        f64.load offset=24
        f64.eq
        i32.and
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 3
        i32.const 5
        i32.shl
        i32.add
        local.set 1
        local.get 0
        local.set 2
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const 1
              i32.sub
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.load8_u offset=36
              local.get 2
              i32.const 32
              i32.add
              local.tee 0
              local.set 2
              i32.const 1
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          local.get 1
          local.set 0
          i32.const 0
          local.set 3
        end
        local.get 0
        local.get 8
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        br_if 0 (;@2;)
      end
    end
    local.get 4)
  ;; Function 1170
  (func $fn_1170 (type 0) (param i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.const -57005
    i32.atomic.store offset=108
    local.get 0
    i32.atomic.load offset=116
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 24
      i32.add
      local.get 1
      call $via_font_collection_clear_caches_258
      local.get 1
      call $free
      local.get 0
      i32.const 0
      i32.atomic.store offset=116
    end
    local.get 0
    i32.load offset=140
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $free
      local.get 0
      i32.const 0
      i32.store offset=140
    end
    local.get 0
    i64.const 0
    i64.store offset=124 align=4
    local.get 0
    i32.load offset=96
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.load offset=100
      local.tee 3
      if  ;; label = @2
        local.get 0
        i32.load offset=104
        local.get 3
        i32.const 5
        i32.shl
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.const 12
          i32.sub
          local.tee 2
          i32.load
          i32.const 1
          i32.sub
          i32.const -3
          i32.le_u
          if  ;; label = @4
            local.get 1
            i32.const 8
            i32.sub
            i32.const 0
            i32.store
            local.get 1
            i32.const 4
            i32.sub
            i32.load
            call $free
          end
          local.get 1
          i32.const 8
          i32.sub
          i32.const 0
          i32.store
          local.get 2
          i32.const 0
          i32.store
          local.get 1
          i32.const 4
          i32.sub
          i32.const 0
          i32.store
          local.get 1
          i32.const 32
          i32.sub
          local.tee 2
          i32.load
          i32.const 1
          i32.sub
          i32.const -3
          i32.le_u
          if  ;; label = @4
            local.get 1
            i32.const 28
            i32.sub
            i32.const 0
            i32.store
            local.get 1
            i32.const 24
            i32.sub
            i32.load
            call $free
          end
          local.get 1
          i32.const 28
          i32.sub
          i32.const 0
          i32.store
          local.get 2
          i32.const 0
          i32.store
          local.get 1
          i32.const 24
          i32.sub
          i32.const 0
          i32.store
          local.get 2
          local.set 1
          local.get 3
          i32.const 1
          i32.sub
          local.tee 3
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 0
      i32.store offset=100
      local.get 0
      i32.load offset=104
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=104
    local.get 0
    i64.const 0
    i64.store offset=96 align=4
    local.get 0
    i32.load offset=84
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.load offset=88
      local.tee 3
      if  ;; label = @2
        local.get 0
        i32.load offset=92
        local.get 3
        i32.const 12
        i32.mul
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.const 12
          i32.sub
          local.tee 2
          i32.load
          i32.const 1
          i32.sub
          i32.const -3
          i32.le_u
          if  ;; label = @4
            local.get 1
            i32.const 8
            i32.sub
            i32.const 0
            i32.store
            local.get 1
            i32.const 4
            i32.sub
            i32.load
            call $free
          end
          local.get 1
          i32.const 8
          i32.sub
          i32.const 0
          i32.store
          local.get 2
          i32.const 0
          i32.store
          local.get 1
          i32.const 4
          i32.sub
          i32.const 0
          i32.store
          local.get 2
          local.set 1
          local.get 3
          i32.const 1
          i32.sub
          local.tee 3
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 0
      i32.store offset=88
      local.get 0
      i32.load offset=92
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=92
    local.get 0
    i64.const 0
    i64.store offset=84 align=4
    local.get 0
    i32.const -57005
    i32.atomic.store offset=48
    local.get 0
    i32.atomic.load offset=56
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 24
      i32.add
      local.get 1
      call $via_font_collection_clear_caches_258
      local.get 1
      call $free
      local.get 0
      i32.const 0
      i32.atomic.store offset=56
    end
    local.get 0
    i32.load offset=80
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $free
      local.get 0
      i32.const 0
      i32.store offset=80
    end
    local.get 0
    i64.const 0
    i64.store offset=64 align=4
    local.get 0
    i32.load offset=36
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=40
      local.get 0
      i32.load offset=44
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=44
    local.get 0
    i64.const 0
    i64.store offset=36 align=4
    local.get 0
    i32.load offset=24
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.load offset=28
      local.tee 3
      if  ;; label = @2
        local.get 0
        i32.load offset=32
        local.get 3
        i32.const 36
        i32.mul
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.const 36
          i32.sub
          local.tee 2
          i32.const -57005
          i32.atomic.store
          local.get 1
          i32.const 28
          i32.sub
          local.tee 5
          i32.atomic.load
          local.tee 4
          if  ;; label = @4
            local.get 4
            i32.const 24
            i32.add
            local.get 4
            call $via_font_collection_clear_caches_258
            local.get 4
            call $free
            local.get 5
            i32.const 0
            i32.atomic.store
          end
          local.get 1
          i32.const 4
          i32.sub
          local.tee 4
          i32.load
          local.tee 5
          if  ;; label = @4
            local.get 5
            call $free
            local.get 4
            i32.const 0
            i32.store
          end
          local.get 1
          i32.const 20
          i32.sub
          i64.const 0
          i64.store align=4
          local.get 2
          local.set 1
          local.get 3
          i32.const 1
          i32.sub
          local.tee 3
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 0
      i32.store offset=28
      local.get 0
      i32.load offset=32
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i64.const 0
    i64.store offset=24 align=4
    local.get 0
    i32.load offset=12
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=16
      local.get 0
      i32.load offset=20
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    i64.const 0
    i64.store offset=12 align=4
    local.get 0
    i32.load
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.load offset=8
        local.get 1
        i32.const 96
        i32.mul
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 2
          i32.const 96
          i32.sub
          call $fn_1435
          local.set 2
          local.get 1
          i32.const 1
          i32.sub
          local.tee 1
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 0
      i32.store offset=4
      local.get 0
      i32.load offset=8
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    i64.const 0
    i64.store align=4)
  ;; Function 1171
  ;; Public source: graph::gsubgpos_graph_context_t::create_node(unsigned int) | third_party/externals/harfbuzz/src/graph/gsubgpos-context.cc | match: exact
  (func $fn_1171 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    i32.const 1
    local.get 1
    call $fn_289
    local.tee 5
    i32.eqz
    if  ;; label = @1
      i32.const -1
      return
    end
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.const 52
    i32.add
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load offset=56
        local.tee 3
        local.get 2
        i32.load offset=52
        i32.ge_s
        if  ;; label = @3
          local.get 4
          local.get 3
          i32.const 1
          i32.add
          i32.const 0
          call $fn_242
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          i32.load offset=56
          local.set 3
        end
        local.get 2
        local.get 3
        i32.const 1
        i32.add
        i32.store offset=56
        local.get 2
        i32.load offset=60
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.get 5
        i32.store
        br 1 (;@1;)
      end
      i32.const 1858944
      i32.const 810032
      i32.load
      i32.store
    end
    local.get 4
    i32.load
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 5
      call $free
      i32.const -1
      return
    end
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.const 257
    i32.store16 offset=37 align=1
    block (result i32)  ;; label = @1
      local.get 2
      local.get 2
      i32.load offset=4
      i32.const 1
      i32.add
      call $fn_1430
      i32.eqz
      if  ;; label = @2
        i32.const 1858944
        i32.const 810032
        i32.const 112
        memory.copy
        local.get 2
        i32.load offset=4
        local.set 3
        i32.const 1858944
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=8
      local.get 2
      i32.load offset=4
      local.tee 3
      i32.const 112
      i32.mul
      i32.add
      i32.const 112
      i32.sub
    end
    local.set 4
    local.get 3
    i32.const 1
    i32.sub
    local.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load offset=16
        local.tee 3
        local.get 2
        i32.load offset=12
        i32.ge_s
        if  ;; label = @3
          local.get 2
          i32.const 12
          i32.add
          local.get 3
          i32.const 1
          i32.add
          i32.const 0
          call $fn_242
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          i32.load offset=16
          local.set 3
        end
        local.get 2
        local.get 3
        i32.const 1
        i32.add
        i32.store offset=16
        local.get 2
        i32.load offset=20
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.get 0
        i32.store
        br 1 (;@1;)
      end
      i32.const 1858944
      i32.const 810032
      i32.load
      i32.store
    end
    i32.const -1
    local.set 3
    block  ;; label = @1
      local.get 2
      i32.load
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=12
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 4
      i32.const 0
      i32.store offset=48
      local.get 4
      i64.const 0
      i64.store offset=40
      local.get 4
      local.get 1
      local.get 5
      i32.add
      i32.store offset=4
      local.get 4
      local.get 5
      i32.store
      local.get 0
      local.set 3
    end
    local.get 3)
  ;; Function 1172
  ;; Public source: SkClipStack::Iter::next() | src/core/SkClipStack.cpp | match: exact
  (func $fn_1172 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 4
    i32.add
    call $fn_3550)
  ;; Function 1173
  ;; Public source: SkPDFUnion* std::__2::vector<SkPDFUnion, std::__2::allocator<SkPDFUnion>>::__emplace_back_slow_path<SkPDFUnion>(SkPDFUnion&&) | src/pdf/SkPDFTypes.cpp | match: exact
  (func $fn_1173 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 7
      local.get 0
      i32.load
      local.tee 3
      i32.sub
      local.tee 4
      i32.const 3
      i32.shr_s
      local.tee 8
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
        local.tee 5
        i32.const 2
        i32.shr_s
        local.tee 6
        local.get 2
        local.get 2
        local.get 6
        i32.lt_u
        select
        local.get 5
        i32.const 2147483640
        i32.ge_u
        select
        local.tee 2
        i32.const 536870912
        i32.ge_u
        br_if 1 (;@1;)
        local.get 4
        local.get 2
        i32.const 3
        i32.shl
        local.tee 5
        call $allocate_or_abort_207
        local.tee 6
        i32.add
        local.tee 2
        local.get 1
        i32.load8_u offset=4
        local.tee 4
        i32.store8 offset=4
        local.get 5
        local.get 6
        i32.add
        local.set 5
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      i32.const 1
                      i32.sub
                      br_table 0 (;@9;) 0 (;@9;) 2 (;@7;) 1 (;@8;) 2 (;@7;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 4 (;@5;) 4 (;@5;) 4 (;@5;) 5 (;@4;) 0 (;@9;) 6 (;@3;)
                    end
                    local.get 2
                    local.get 1
                    i32.load
                    i32.store
                    br 5 (;@3;)
                  end
                  local.get 2
                  local.get 1
                  i32.load8_u
                  i32.store8
                  br 4 (;@3;)
                end
                local.get 2
                local.get 1
                f32.load
                f32.store
                br 3 (;@3;)
              end
              local.get 2
              local.get 1
              i32.load
              i32.store
              br 2 (;@3;)
            end
            local.get 2
            local.get 1
            call $fn_234
            drop
            local.get 0
            i32.load offset=4
            local.tee 7
            local.get 0
            i32.load
            local.tee 3
            i32.sub
            i32.const 3
            i32.shr_s
            local.set 8
            br 1 (;@3;)
          end
          local.get 1
          i32.load
          local.set 4
          local.get 1
          i32.const 0
          i32.store
          local.get 2
          local.get 4
          i32.store
        end
        local.get 1
        i32.const 0
        i32.store8 offset=4
        local.get 3
        local.get 7
        local.get 2
        local.get 8
        i32.const 3
        i32.shl
        i32.sub
        local.tee 3
        call $fn_4207
        local.get 0
        local.get 2
        i32.const 8
        i32.add
        local.tee 2
        i32.store offset=4
        local.get 0
        i32.load
        local.set 1
        local.get 0
        local.get 3
        i32.store
        local.get 0
        i32.load offset=8
        drop
        local.get 0
        local.get 5
        i32.store offset=8
        local.get 1
        if  ;; label = @3
          local.get 1
          call $free
        end
        local.get 2
        return
      end
      call $fn_225
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 1174
  ;; Public source: SkPDFUnion::~SkPDFUnion() | src/pdf/SkPDFTypes.cpp | match: exact
  (func $fn_1174 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=4
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 0
        call $fn_209
        drop
        return
      end
      local.get 0
      i32.load
      local.set 1
      local.get 0
      i32.const 0
      i32.store
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end)
  ;; Function 1175
  ;; Public source: SkOpContour::addLine(SkPoint*) | src/pathops/SkOpContour.cpp | match: exact
  (func $fn_1175 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    local.get 0
    i32.load offset=244
    local.tee 2
    i32.const 1
    i32.add
    i32.store offset=244
    block  ;; label = @1
      local.get 2
      if  ;; label = @2
        i32.const 0
        local.get 0
        i32.load
        i32.load
        local.tee 3
        i32.load offset=4
        local.tee 2
        i32.sub
        i32.const 7
        i32.and
        local.tee 5
        i32.const 208
        i32.or
        local.get 3
        i32.load offset=8
        local.get 2
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 3
          i32.const 208
          i32.const 8
          call $fn_232
          i32.const 0
          local.get 3
          i32.load offset=4
          local.tee 2
          i32.sub
          i32.const 7
          i32.and
          local.set 5
        end
        local.get 3
        local.get 2
        local.get 5
        i32.add
        local.tee 2
        i32.const 208
        i32.add
        i32.store offset=4
        local.get 2
        i32.const 0
        i32.const 208
        memory.fill
        br 1 (;@1;)
      end
      local.get 0
      i32.const 8
      i32.add
      local.set 2
    end
    local.get 2
    local.get 0
    i32.load offset=216
    local.tee 3
    i32.store offset=160
    local.get 3
    if  ;; label = @1
      local.get 3
      local.get 2
      i32.store offset=156
    end
    local.get 0
    local.get 2
    i32.store offset=216
    local.get 2
    local.get 1
    f32.const 0x1p+0 (;=1;)
    local.get 0
    i32.const 1
    call $fn_2301
    local.get 4
    i32.const 2
    i32.store offset=12
    local.get 4
    local.get 1
    i32.store offset=8
    local.get 4
    local.get 4
    i64.load offset=8 align=4
    i64.store
    local.get 2
    i32.const 168
    i32.add
    local.get 4
    call $fn_1954
    drop
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1176
  ;; Public source: SkDLine::NearPointV(SkDPoint const&, double, double, double) | src/pathops/SkPathOpsLine.cpp | match: exact
  (func $fn_1176 (type 93) (param i32 f64 f64 f64) (result f64)
    (local f64 f64 f64 f64 f64)
    f64.const -0x1p+0 (;=-1;)
    local.set 4
    block  ;; label = @1
      local.get 0
      f64.load
      f32.demote_f64
      local.get 3
      f32.demote_f64
      call $fn_809
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      f32.demote_f64
      local.get 0
      f64.load offset=8
      f32.demote_f64
      local.get 2
      f32.demote_f64
      call $fn_2323
      i32.eqz
      br_if 0 (;@1;)
      f64.const 0x0p+0 (;=0;)
      f64.const 0x1p+0 (;=1;)
      local.get 0
      f64.load offset=8
      local.tee 8
      local.get 1
      f64.sub
      local.get 2
      local.get 1
      f64.sub
      local.tee 5
      f64.div
      local.tee 4
      local.get 4
      f64.const 0x1.ffffffffffff8p-1 (;=1;)
      f64.gt
      select
      local.get 4
      f64.const 0x1p-50 (;=8.88178e-16;)
      f64.lt
      select
      local.tee 4
      f64.const -0x1p+0 (;=-1;)
      local.get 5
      f64.abs
      local.tee 5
      local.get 3
      local.get 3
      f64.sub
      f64.abs
      local.tee 6
      local.get 5
      local.get 6
      f64.gt
      select
      f64.const 0x1.0624dd2f1a9fcp-10 (;=0.001;)
      f64.mul
      local.tee 6
      local.get 4
      local.get 2
      f64.abs
      local.tee 7
      local.get 3
      f64.abs
      local.tee 5
      local.get 5
      local.get 7
      f64.lt
      select
      f64.mul
      local.get 1
      f64.abs
      local.tee 7
      local.get 5
      local.get 5
      local.get 7
      f64.lt
      select
      f64.const 0x1p+0 (;=1;)
      local.get 4
      f64.sub
      local.tee 5
      f64.mul
      f64.add
      local.tee 7
      local.get 6
      local.get 7
      f64.gt
      select
      local.tee 6
      f32.demote_f64
      local.get 6
      local.get 0
      f64.load
      local.get 3
      f64.sub
      local.tee 3
      local.get 3
      f64.mul
      local.get 8
      local.get 2
      local.get 4
      f64.mul
      local.get 1
      local.get 5
      f64.mul
      f64.add
      f64.sub
      local.tee 1
      local.get 1
      f64.mul
      f64.add
      f64.sqrt
      f64.add
      f32.demote_f64
      call $fn_1658
      select
      local.set 4
    end
    local.get 4)
  ;; Function 1177
  ;; Public source: SkDLine::ExactPointV(SkDPoint const&, double, double, double) | src/pathops/SkPathOpsLine.cpp | match: exact
  (func $fn_1177 (type 93) (param i32 f64 f64 f64) (result f64)
    block  ;; label = @1
      local.get 0
      f64.load
      local.get 3
      f64.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      f64.load offset=8
      local.tee 3
      f64.eq
      if  ;; label = @2
        f64.const 0x0p+0 (;=0;)
        return
      end
      local.get 2
      local.get 3
      f64.ne
      br_if 0 (;@1;)
      f64.const 0x1p+0 (;=1;)
      return
    end
    f64.const -0x1p+0 (;=-1;))
  ;; Function 1178
  ;; Public source: SkDLine::NearPointH(SkDPoint const&, double, double, double) | src/pathops/SkPathOpsLine.cpp | match: exact
  (func $fn_1178 (type 93) (param i32 f64 f64 f64) (result f64)
    (local f64 f64 f64 f64 f64)
    f64.const -0x1p+0 (;=-1;)
    local.set 4
    block  ;; label = @1
      local.get 0
      f64.load offset=8
      f32.demote_f64
      local.get 3
      f32.demote_f64
      call $fn_809
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      f32.demote_f64
      local.get 0
      f64.load
      f32.demote_f64
      local.get 2
      f32.demote_f64
      call $fn_2323
      i32.eqz
      br_if 0 (;@1;)
      f64.const 0x0p+0 (;=0;)
      f64.const 0x1p+0 (;=1;)
      local.get 0
      f64.load
      local.tee 8
      local.get 1
      f64.sub
      local.get 2
      local.get 1
      f64.sub
      local.tee 5
      f64.div
      local.tee 4
      local.get 4
      f64.const 0x1.ffffffffffff8p-1 (;=1;)
      f64.gt
      select
      local.get 4
      f64.const 0x1p-50 (;=8.88178e-16;)
      f64.lt
      select
      local.tee 4
      f64.const -0x1p+0 (;=-1;)
      local.get 3
      local.get 3
      f64.sub
      f64.abs
      local.tee 6
      local.get 5
      f64.abs
      local.tee 5
      local.get 5
      local.get 6
      f64.lt
      select
      f64.const 0x1.0624dd2f1a9fcp-10 (;=0.001;)
      f64.mul
      local.tee 6
      local.get 4
      local.get 3
      f64.abs
      local.tee 5
      local.get 2
      f64.abs
      local.tee 7
      local.get 5
      local.get 7
      f64.gt
      select
      f64.mul
      local.get 5
      local.get 1
      f64.abs
      local.tee 7
      local.get 5
      local.get 7
      f64.gt
      select
      f64.const 0x1p+0 (;=1;)
      local.get 4
      f64.sub
      local.tee 5
      f64.mul
      f64.add
      local.tee 7
      local.get 6
      local.get 7
      f64.gt
      select
      local.tee 6
      f32.demote_f64
      local.get 6
      local.get 0
      f64.load offset=8
      local.get 3
      f64.sub
      local.tee 3
      local.get 3
      f64.mul
      local.get 8
      local.get 2
      local.get 4
      f64.mul
      local.get 1
      local.get 5
      f64.mul
      f64.add
      f64.sub
      local.tee 1
      local.get 1
      f64.mul
      f64.add
      f64.sqrt
      f64.add
      f32.demote_f64
      call $fn_1658
      select
      local.set 4
    end
    local.get 4)
  ;; Function 1179
  ;; Public source: SkDLine::ExactPointH(SkDPoint const&, double, double, double) | src/pathops/SkPathOpsLine.cpp | match: exact
  (func $fn_1179 (type 93) (param i32 f64 f64 f64) (result f64)
    block  ;; label = @1
      local.get 0
      f64.load offset=8
      local.get 3
      f64.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      f64.load
      local.tee 3
      f64.eq
      if  ;; label = @2
        f64.const 0x0p+0 (;=0;)
        return
      end
      local.get 2
      local.get 3
      f64.ne
      br_if 0 (;@1;)
      f64.const 0x1p+0 (;=1;)
      return
    end
    f64.const -0x1p+0 (;=-1;))
  ;; Function 1180
  ;; Public source: skia::textlayout::ParagraphImpl::ensureUTF16Mapping() | modules/skparagraph/src/ParagraphImpl.cpp | match: close
  (func $fn_1180 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.atomic.load8_u offset=596
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;) 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.const 1
        i32.atomic.rmw8.cmpxchg_u offset=596
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=492
        local.tee 5
        i32.load
        local.set 6
        local.get 1
        local.get 5
        i32.const 8
        i32.add
        local.tee 5
        i32.store offset=4
        block  ;; label = @3
          local.get 6
          if  ;; label = @4
            local.get 5
            local.get 6
            i32.add
            local.set 10
            local.get 0
            i32.const 572
            i32.add
            local.set 11
            local.get 5
            local.set 7
            loop  ;; label = @5
              local.get 1
              i32.const 4
              i32.add
              local.get 10
              call $fn_573
              local.get 7
              local.get 5
              i32.sub
              local.tee 8
              local.get 1
              i32.load offset=4
              local.tee 14
              local.get 5
              i32.sub
              local.tee 9
              i32.lt_u
              if (result i32)  ;; label = @6
                local.get 0
                i32.load offset=588
                local.set 2
                local.get 8
                local.set 12
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    local.get 0
                    i32.load offset=592
                    i32.const 1
                    i32.shr_u
                    i32.lt_s
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=584
                      local.get 2
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 3
                      i32.store
                      br 1 (;@8;)
                    end
                    local.get 2
                    i32.const 1073741823
                    i32.ge_u
                    if  ;; label = @9
                      call $fn_230
                      local.get 0
                      i32.load offset=588
                      local.set 2
                    end
                    local.get 1
                    i64.const 1073741823
                    i64.store offset=24
                    local.get 1
                    i32.const 4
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
                    local.get 0
                    i32.load offset=588
                    i32.const 2
                    i32.shl
                    local.tee 2
                    local.get 1
                    i32.load offset=8
                    i32.add
                    local.get 3
                    i32.store
                    local.get 1
                    i64.load offset=8
                    local.set 16
                    block  ;; label = @9
                      local.get 2
                      i32.eqz
                      local.tee 15
                      br_if 0 (;@9;)
                      local.get 15
                      br_if 0 (;@9;)
                      local.get 16
                      i32.wrap_i64
                      local.get 0
                      i32.load offset=584
                      local.get 2
                      memory.copy
                    end
                    local.get 0
                    i32.load8_u offset=592
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=584
                      call $free_if_nonzero_208
                    end
                    local.get 0
                    local.get 16
                    i64.store32 offset=584
                    local.get 0
                    local.get 16
                    i64.const 33
                    i64.shr_u
                    i32.wrap_i64
                    i32.const 1
                    i32.or
                    i32.store offset=592
                    local.get 0
                    i32.load offset=588
                    local.set 2
                  end
                  local.get 0
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 2
                  i32.store offset=588
                  local.get 12
                  i32.const 1
                  i32.add
                  local.tee 12
                  local.get 9
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 4
                local.get 7
                i32.sub
                local.get 14
                i32.add
              else
                local.get 4
              end
              local.get 9
              i32.ne
              br_if 2 (;@3;)
              local.get 1
              i32.const 8
              i32.add
              call $fn_1071
              local.get 1
              local.get 8
              i32.store offset=16
              local.get 11
              local.get 1
              i32.const 16
              i32.add
              call $fn_403
              i32.const 2
              i32.lt_u
              if (result i32)  ;; label = @6
                local.get 3
                i32.const 1
                i32.add
              else
                local.get 1
                local.get 8
                i32.store offset=16
                local.get 11
                local.get 1
                i32.const 16
                i32.add
                call $fn_403
                local.get 3
                i32.const 2
                i32.add
              end
              local.set 3
              local.get 9
              local.set 4
              local.get 1
              i32.load offset=4
              local.tee 7
              local.get 10
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 1
          local.get 3
          i32.store offset=16
          local.get 0
          i32.const 584
          i32.add
          local.get 1
          i32.const 16
          i32.add
          local.tee 4
          call $fn_403
          local.get 1
          local.get 6
          i32.store offset=16
          local.get 0
          i32.const 572
          i32.add
          local.get 4
          call $fn_403
        end
        local.get 0
        i32.const 2
        i32.atomic.store8 offset=596
        br 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        i32.atomic.load8_u offset=596
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 1181
  (func $fn_1181 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 2
    i32.load offset=8
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      local.tee 4
      local.get 0
      i32.load offset=8
      i32.ge_u
      if  ;; label = @2
        local.get 3
        local.get 4
        i32.ge_u
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=4
        local.set 6
        local.get 1
        i32.load
        local.set 7
        local.get 1
        i64.const 0
        i64.store align=4
        local.get 5
        local.get 1
        v128.load offset=8 align=4
        v128.store align=8
        local.get 2
        i64.load align=4
        local.set 8
        local.get 2
        i64.const 0
        i64.store align=4
        local.get 1
        i32.load offset=4
        local.set 3
        local.get 1
        local.get 8
        i64.store align=4
        block  ;; label = @3
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const -1
          i32.atomic.rmw.add offset=4
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          i32.load
          i32.load offset=8
          call_indirect (type 0)
          block  ;; label = @4
            local.get 3
            i32.load offset=8
            local.tee 4
            if  ;; label = @5
              local.get 3
              local.get 4
              i32.const 1
              i32.sub
              i32.store offset=8
              local.get 4
              br_if 1 (;@4;)
            end
            local.get 3
            local.get 3
            i32.load
            i32.load offset=16
            call_indirect (type 0)
          end
        end
        local.get 1
        local.get 2
        v128.load offset=8 align=4
        v128.store offset=8 align=4
        local.get 2
        local.get 7
        i32.store
        local.get 2
        i32.load offset=4
        local.set 3
        local.get 2
        local.get 6
        i32.store offset=4
        block  ;; label = @3
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const -1
          i32.atomic.rmw.add offset=4
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          i32.load
          i32.load offset=8
          call_indirect (type 0)
          block  ;; label = @4
            local.get 3
            i32.load offset=8
            local.tee 4
            if  ;; label = @5
              local.get 3
              local.get 4
              i32.const 1
              i32.sub
              i32.store offset=8
              local.get 4
              br_if 1 (;@4;)
            end
            local.get 3
            local.get 3
            i32.load
            i32.load offset=16
            call_indirect (type 0)
          end
        end
        local.get 2
        local.get 5
        v128.load align=8
        v128.store offset=8 align=4
        local.get 1
        i32.load offset=8
        local.get 0
        i32.load offset=8
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=4
        local.set 4
        local.get 0
        i32.load
        local.set 6
        local.get 0
        i64.const 0
        i64.store align=4
        local.get 5
        local.get 0
        v128.load offset=8 align=4
        v128.store align=8
        local.get 1
        i64.load align=4
        local.set 8
        local.get 1
        i64.const 0
        i64.store align=4
        local.get 0
        i32.load offset=4
        local.set 2
        local.get 0
        local.get 8
        i64.store align=4
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
          block  ;; label = @4
            local.get 2
            i32.load offset=8
            local.tee 3
            if  ;; label = @5
              local.get 2
              local.get 3
              i32.const 1
              i32.sub
              i32.store offset=8
              local.get 3
              br_if 1 (;@4;)
            end
            local.get 2
            local.get 2
            i32.load
            i32.load offset=16
            call_indirect (type 0)
          end
        end
        local.get 0
        local.get 1
        v128.load offset=8 align=4
        v128.store offset=8 align=4
        local.get 1
        local.get 6
        i32.store
        local.get 1
        i32.load offset=4
        local.set 0
        local.get 1
        local.get 4
        i32.store offset=4
        block  ;; label = @3
          local.get 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add offset=4
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 0)
          block  ;; label = @4
            local.get 0
            i32.load offset=8
            local.tee 2
            if  ;; label = @5
              local.get 0
              local.get 2
              i32.const 1
              i32.sub
              i32.store offset=8
              local.get 2
              br_if 1 (;@4;)
            end
            local.get 0
            local.get 0
            i32.load
            i32.load offset=16
            call_indirect (type 0)
          end
        end
        local.get 1
        local.get 5
        v128.load align=8
        v128.store offset=8 align=4
        br 1 (;@1;)
      end
      local.get 3
      local.get 4
      i32.lt_u
      if  ;; label = @2
        local.get 0
        i32.load offset=4
        local.set 4
        local.get 0
        i32.load
        local.set 6
        local.get 0
        i64.const 0
        i64.store align=4
        local.get 5
        local.get 0
        v128.load offset=8 align=4
        v128.store align=8
        local.get 2
        i64.load align=4
        local.set 8
        local.get 2
        i64.const 0
        i64.store align=4
        local.get 0
        i32.load offset=4
        local.set 1
        local.get 0
        local.get 8
        i64.store align=4
        block  ;; label = @3
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 0)
          block  ;; label = @4
            local.get 1
            i32.load offset=8
            local.tee 3
            if  ;; label = @5
              local.get 1
              local.get 3
              i32.const 1
              i32.sub
              i32.store offset=8
              local.get 3
              br_if 1 (;@4;)
            end
            local.get 1
            local.get 1
            i32.load
            i32.load offset=16
            call_indirect (type 0)
          end
        end
        local.get 0
        local.get 2
        v128.load offset=8 align=4
        v128.store offset=8 align=4
        local.get 2
        local.get 6
        i32.store
        local.get 2
        i32.load offset=4
        local.set 0
        local.get 2
        local.get 4
        i32.store offset=4
        block  ;; label = @3
          local.get 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add offset=4
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 0)
          block  ;; label = @4
            local.get 0
            i32.load offset=8
            local.tee 1
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 1
              i32.sub
              i32.store offset=8
              local.get 1
              br_if 1 (;@4;)
            end
            local.get 0
            local.get 0
            i32.load
            i32.load offset=16
            call_indirect (type 0)
          end
        end
        local.get 2
        local.get 5
        v128.load align=8
        v128.store offset=8 align=4
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=4
      local.set 6
      local.get 0
      i32.load
      local.set 7
      local.get 0
      i64.const 0
      i64.store align=4
      local.get 5
      local.get 0
      v128.load offset=8 align=4
      v128.store align=8
      local.get 1
      i64.load align=4
      local.set 8
      local.get 1
      i64.const 0
      i64.store align=4
      local.get 0
      i32.load offset=4
      local.set 3
      local.get 0
      local.get 8
      i64.store align=4
      block  ;; label = @2
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const -1
        i32.atomic.rmw.add offset=4
        br_if 0 (;@2;)
        local.get 3
        local.get 3
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        block  ;; label = @3
          local.get 3
          i32.load offset=8
          local.tee 4
          if  ;; label = @4
            local.get 3
            local.get 4
            i32.const 1
            i32.sub
            i32.store offset=8
            local.get 4
            br_if 1 (;@3;)
          end
          local.get 3
          local.get 3
          i32.load
          i32.load offset=16
          call_indirect (type 0)
        end
      end
      local.get 0
      local.get 1
      v128.load offset=8 align=4
      v128.store offset=8 align=4
      local.get 1
      local.get 7
      i32.store
      local.get 1
      i32.load offset=4
      local.set 0
      local.get 1
      local.get 6
      i32.store offset=4
      block  ;; label = @2
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add offset=4
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        block  ;; label = @3
          local.get 0
          i32.load offset=8
          local.tee 3
          if  ;; label = @4
            local.get 0
            local.get 3
            i32.const 1
            i32.sub
            i32.store offset=8
            local.get 3
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 0
          i32.load
          i32.load offset=16
          call_indirect (type 0)
        end
      end
      local.get 1
      local.get 5
      v128.load align=8
      v128.store offset=8 align=4
      local.get 2
      i32.load offset=8
      local.get 1
      i32.load offset=8
      i32.ge_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.set 4
      local.get 1
      i32.load
      local.set 6
      local.get 1
      i64.const 0
      i64.store align=4
      local.get 5
      local.get 1
      v128.load offset=8 align=4
      v128.store align=8
      local.get 2
      i64.load align=4
      local.set 8
      local.get 2
      i64.const 0
      i64.store align=4
      local.get 1
      i32.load offset=4
      local.set 0
      local.get 1
      local.get 8
      i64.store align=4
      block  ;; label = @2
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add offset=4
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        block  ;; label = @3
          local.get 0
          i32.load offset=8
          local.tee 3
          if  ;; label = @4
            local.get 0
            local.get 3
            i32.const 1
            i32.sub
            i32.store offset=8
            local.get 3
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 0
          i32.load
          i32.load offset=16
          call_indirect (type 0)
        end
      end
      local.get 1
      local.get 2
      v128.load offset=8 align=4
      v128.store offset=8 align=4
      local.get 2
      local.get 6
      i32.store
      local.get 2
      i32.load offset=4
      local.set 0
      local.get 2
      local.get 4
      i32.store offset=4
      block  ;; label = @2
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add offset=4
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        block  ;; label = @3
          local.get 0
          i32.load offset=8
          local.tee 1
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 1
            i32.sub
            i32.store offset=8
            local.get 1
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 0
          i32.load
          i32.load offset=16
          call_indirect (type 0)
        end
      end
      local.get 2
      local.get 5
      v128.load align=8
      v128.store offset=8 align=4
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1182
  ;; Public source: skia::textlayout::TextLine::iterateThroughSingleRunByStyles(skia::textlayout::TextLine::TextAdjustment, skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, skia::textlayout::StyleType, std::__2::function<void (skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)> const&) const | modules/skparagraph/src/TextLine.cpp | match: exact
  (func $fn_1182 (type 174) (param i32 i32 i32 f32 i32 i32 i32) (result f32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 352
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load8_u offset=180
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 7
          local.get 2
          i64.load offset=4 align=4
          local.tee 19
          i64.store offset=16
          local.get 7
          local.get 19
          i64.store offset=304
          local.get 7
          i32.const 24
          i32.add
          local.get 0
          local.get 7
          i32.const 16
          i32.add
          local.get 2
          local.get 3
          f32.const 0x0p+0 (;=0;)
          i32.const 0
          local.get 1
          call $fn_1660
          local.get 5
          i32.const 6
          i32.eq
          if  ;; label = @4
            local.get 7
            local.get 0
            f32.load offset=112
            local.tee 20
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.get 0
            f32.load offset=104
            local.tee 21
            f32.sub
            local.get 2
            f32.load offset=164
            local.tee 22
            local.get 2
            f32.load offset=168
            f32.add
            local.tee 23
            f32.add
            local.get 0
            f32.load offset=108
            local.tee 24
            f64.promote_f32
            local.get 21
            f64.promote_f32
            f64.sub
            local.get 20
            f64.promote_f32
            f64.add
            call $fn_429
            f32.demote_f64
            local.get 20
            local.get 24
            local.get 21
            f32.sub
            f32.add
            f32.sub
            f32.add
            local.tee 20
            f32.store offset=44
            local.get 7
            local.get 20
            local.get 22
            local.get 2
            f32.load offset=172
            f32.add
            local.get 23
            f32.sub
            f32.add
            f32.store offset=52
          end
          local.get 0
          i32.load offset=4
          local.tee 13
          local.get 0
          i32.load offset=8
          local.tee 15
          i32.ge_u
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=64
          local.tee 9
          local.get 2
          i64.load offset=4 align=4
          local.tee 19
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.get 19
          i32.wrap_i64
          i32.sub
          i32.add
          local.set 14
          i32.const 1868320
          i64.load
          local.tee 19
          i32.wrap_i64
          local.set 12
          local.get 19
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.set 16
          local.get 0
          i32.load
          i32.load offset=468
          local.set 17
          loop  ;; label = @4
            local.get 17
            local.get 13
            i32.const 284
            i32.mul
            i32.add
            local.tee 10
            i32.load offset=4
            local.set 8
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 10
                i32.load
                local.tee 11
                local.get 9
                i32.ne
                br_if 0 (;@6;)
                local.get 8
                local.get 14
                i32.ne
                br_if 0 (;@6;)
                local.get 10
                i64.load align=4
                local.tee 19
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.set 8
                local.get 19
                i32.wrap_i64
                br 1 (;@5;)
              end
              local.get 16
              local.get 14
              local.get 8
              local.get 8
              local.get 14
              i32.gt_u
              select
              local.tee 8
              local.get 8
              local.get 11
              local.get 9
              local.get 9
              local.get 11
              i32.lt_u
              select
              local.tee 11
              i32.lt_u
              local.tee 18
              select
              local.set 8
              local.get 12
              local.get 11
              local.get 18
              select
            end
            local.set 11
            local.get 8
            local.get 11
            i32.eq
            if  ;; label = @5
              local.get 13
              i32.const 1
              i32.add
              local.tee 13
              local.get 15
              i32.eq
              br_if 2 (;@3;)
              br 1 (;@4;)
            end
          end
          local.get 7
          local.get 9
          i64.extend_i32_u
          local.get 14
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.or
          i64.store offset=304
          local.get 6
          i32.load offset=16
          local.tee 0
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          local.get 7
          i32.const 304
          i32.add
          local.get 10
          i32.const 8
          i32.add
          local.get 7
          i32.const 24
          i32.add
          local.get 0
          i32.load
          i32.load offset=24
          call_indirect (type 6)
          local.get 2
          f32.load offset=48
          local.set 20
          br 1 (;@2;)
        end
        local.get 5
        i32.eqz
        if  ;; label = @3
          local.get 7
          local.get 4
          i64.load align=4
          local.tee 19
          i64.store
          local.get 7
          local.get 19
          i64.store offset=24
          f32.const 0x0p+0 (;=0;)
          local.set 20
          local.get 7
          i32.const 304
          i32.add
          local.get 0
          local.get 7
          local.get 2
          local.get 3
          f32.const 0x0p+0 (;=0;)
          i32.const 0
          local.get 1
          call $fn_1660
          local.get 7
          f32.load offset=332
          local.get 7
          f32.load offset=324
          f32.gt
          i32.eqz
          if  ;; label = @4
            local.get 7
            f32.load offset=328
            local.get 7
            f32.load offset=320
            f32.gt
            i32.eqz
            br_if 2 (;@2;)
          end
          local.get 7
          i32.const 24
          i32.add
          local.tee 0
          i32.const 0
          i32.const 276
          memory.fill
          local.get 0
          call $fn_2010
          local.set 0
          local.get 7
          local.get 19
          i64.store offset=344
          local.get 6
          i32.load offset=16
          local.tee 1
          i32.eqz
          br_if 2 (;@1;)
          local.get 1
          local.get 7
          i32.const 344
          i32.add
          local.get 0
          local.get 7
          i32.const 304
          i32.add
          local.get 1
          i32.load
          i32.load offset=24
          call_indirect (type 6)
          local.get 0
          call $fn_394
          drop
          local.get 7
          f32.load offset=328
          local.get 7
          f32.load offset=320
          f32.sub
          local.set 20
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=8
        local.get 0
        i32.load offset=4
        i32.sub
        local.set 16
        local.get 5
        i32.const 6
        i32.eq
        local.set 18
        i32.const 0
        local.set 13
        f32.const 0x0p+0 (;=0;)
        local.set 20
        i32.const 0
        local.set 14
        i32.const 0
        local.set 11
        i32.const -1
        local.set 8
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 13
                  local.get 16
                  i32.lt_u
                  if  ;; label = @8
                    local.get 0
                    i32.load
                    i32.load offset=468
                    block (result i32)  ;; label = @9
                      local.get 2
                      i32.load8_u offset=181
                      i32.const 1
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=4
                        local.get 13
                        i32.add
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.load offset=8
                      local.get 13
                      i32.const -1
                      i32.xor
                      i32.add
                    end
                    i32.const 284
                    i32.mul
                    i32.add
                    local.tee 10
                    i32.load
                    local.tee 15
                    local.get 4
                    i32.load
                    local.tee 17
                    i32.ne
                    if  ;; label = @9
                      local.get 10
                      i32.load offset=4
                      local.set 12
                      local.get 4
                      i32.load offset=4
                      local.set 9
                      br 2 (;@7;)
                    end
                    local.get 10
                    i32.load offset=4
                    local.tee 12
                    local.get 4
                    i32.load offset=4
                    local.tee 9
                    i32.ne
                    br_if 1 (;@7;)
                    local.get 10
                    i64.load align=4
                    local.tee 19
                    i64.const 32
                    i64.shr_u
                    i32.wrap_i64
                    local.set 12
                    local.get 19
                    i32.wrap_i64
                    local.set 9
                    br 2 (;@6;)
                  end
                  i32.const 0
                  local.set 12
                  i32.const 0
                  local.set 9
                  i32.const 0
                  local.set 10
                  local.get 14
                  br_if 2 (;@5;)
                  br 5 (;@2;)
                end
                local.get 9
                local.get 12
                local.get 9
                local.get 12
                i32.lt_u
                select
                local.tee 12
                local.get 15
                local.get 17
                local.get 15
                local.get 17
                i32.gt_u
                select
                local.tee 9
                i32.ge_u
                br_if 0 (;@6;)
                i32.const 1868320
                i64.load
                local.tee 19
                i32.wrap_i64
                local.set 9
                local.get 19
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.set 12
              end
              block  ;; label = @6
                local.get 12
                local.get 9
                i32.sub
                local.tee 15
                i32.eqz
                if  ;; label = @7
                  local.get 8
                  i32.const -1
                  i32.ne
                  br_if 1 (;@6;)
                  i32.const -1
                  local.set 8
                  br 3 (;@4;)
                end
                local.get 10
                i32.const 8
                i32.add
                local.set 10
                local.get 8
                i32.const -1
                i32.eq
                if  ;; label = @7
                  local.get 10
                  local.set 14
                  local.get 15
                  local.set 11
                  local.get 9
                  local.set 8
                  br 3 (;@4;)
                end
                local.get 10
                local.get 5
                local.get 14
                call $fn_5084
                i32.eqz
                br_if 1 (;@5;)
                local.get 8
                local.get 9
                local.get 8
                local.get 9
                i32.lt_u
                select
                local.set 8
                local.get 11
                local.get 15
                i32.add
                local.set 11
                br 2 (;@4;)
              end
              local.get 8
              local.get 11
              i32.add
              local.set 12
              local.get 0
              i32.load offset=8
              local.set 13
              i32.const 0
              local.set 10
              local.get 8
              local.set 9
            end
            local.get 7
            local.get 8
            i64.extend_i32_u
            local.get 8
            local.get 11
            i32.add
            i64.extend_i32_u
            i64.const 32
            i64.shl
            i64.or
            local.tee 19
            i64.store offset=8
            local.get 7
            local.get 19
            i64.store offset=304
            local.get 7
            i32.const 24
            i32.add
            local.get 0
            local.get 7
            i32.const 8
            i32.add
            local.get 2
            local.get 3
            local.get 20
            i32.const 0
            local.get 1
            call $fn_1660
            block  ;; label = @5
              local.get 18
              i32.eqz
              if  ;; label = @6
                local.get 7
                f32.load offset=44
                local.set 21
                local.get 7
                f32.load offset=52
                local.set 22
                br 1 (;@5;)
              end
              local.get 7
              local.get 0
              f32.load offset=112
              local.tee 21
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              local.get 0
              f32.load offset=104
              local.tee 22
              f32.sub
              local.get 2
              f32.load offset=164
              local.tee 23
              local.get 2
              f32.load offset=168
              f32.add
              local.tee 24
              f32.add
              local.get 0
              f32.load offset=108
              local.tee 25
              f64.promote_f32
              local.get 22
              f64.promote_f32
              f64.sub
              local.get 21
              f64.promote_f32
              f64.add
              call $fn_429
              f32.demote_f64
              local.get 21
              local.get 25
              local.get 22
              f32.sub
              f32.add
              f32.sub
              f32.add
              local.tee 21
              f32.store offset=44
              local.get 7
              local.get 21
              local.get 23
              local.get 2
              f32.load offset=172
              f32.add
              local.get 24
              f32.sub
              f32.add
              local.tee 22
              f32.store offset=52
            end
            local.get 7
            f32.load offset=40
            local.set 23
            local.get 7
            f32.load offset=48
            local.set 24
            local.get 22
            local.get 21
            f32.sub
            f32.const 0x0p+0 (;=0;)
            f32.ne
            if  ;; label = @5
              local.get 7
              local.get 19
              i64.store offset=304
              local.get 6
              i32.load offset=16
              local.tee 8
              i32.eqz
              br_if 4 (;@1;)
              local.get 8
              local.get 7
              i32.const 304
              i32.add
              local.get 14
              local.get 7
              i32.const 24
              i32.add
              local.get 8
              i32.load
              i32.load offset=24
              call_indirect (type 6)
              local.get 12
              local.get 9
              i32.sub
              local.set 11
              local.get 10
              local.set 14
              local.get 9
              local.set 8
            end
            local.get 20
            local.get 24
            local.get 23
            f32.sub
            f32.add
            local.set 20
          end
          local.get 13
          i32.const 1
          i32.add
          local.tee 13
          local.get 16
          i32.le_u
          br_if 0 (;@3;)
        end
      end
      local.get 7
      i32.const 352
      i32.add
      global.set 0
      local.get 20
      return
    end
    call $fn_237
    unreachable)
  ;; Function 1183
  ;; Public source: WebPRescalerInit | third_party/externals/libwebp/src/utils/rescaler_utils.c | match: exact
  (func $fn_1183 (type 33) (param i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i64 i64 i32)
    local.get 4
    i64.extend_i32_s
    local.tee 9
    local.get 7
    i64.extend_i32_s
    i64.mul
    i64.const 3
    i64.shl
    local.tee 10
    i64.const 4294967295
    i64.le_u
    if (result i32)  ;; label = @1
      local.get 0
      local.get 6
      i32.store offset=72
      local.get 0
      local.get 3
      i32.store offset=68
      local.get 0
      i64.const 0
      i64.store offset=60 align=4
      local.get 0
      local.get 5
      i32.store offset=56
      local.get 0
      local.get 4
      i32.store offset=52
      local.get 0
      local.get 2
      i32.store offset=48
      local.get 0
      local.get 1
      i32.store offset=44
      local.get 0
      local.get 7
      i32.store offset=8
      local.get 0
      local.get 2
      local.get 5
      i32.lt_s
      local.tee 6
      i32.store offset=4
      local.get 0
      local.get 1
      local.get 4
      i32.lt_s
      local.tee 11
      i32.store
      local.get 0
      local.get 1
      i32.const 1
      i32.sub
      local.get 4
      local.get 11
      select
      i32.store offset=40
      local.get 0
      local.get 4
      i32.const 1
      i32.sub
      local.get 1
      local.get 11
      select
      local.tee 3
      i32.store offset=36
      local.get 11
      i32.eqz
      if  ;; label = @2
        local.get 0
        i64.const 4294967296
        local.get 9
        i64.div_u
        i64.store32 offset=12
      end
      local.get 0
      local.get 5
      local.get 6
      i32.sub
      local.tee 1
      i32.store offset=32
      local.get 0
      local.get 2
      local.get 6
      i32.sub
      local.tee 2
      i32.store offset=28
      block  ;; label = @2
        local.get 6
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.store offset=24
          local.get 0
          i64.const 4294967296
          local.get 5
          i64.extend_i32_u
          i64.const 32
          i64.shl
          local.get 2
          i64.extend_i32_s
          local.get 3
          i64.extend_i32_s
          i64.mul
          i64.div_u
          local.tee 9
          local.get 9
          i64.const 4294967296
          i64.ge_u
          select
          i64.store32 offset=20
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.store offset=24
        local.get 3
        local.set 1
      end
      local.get 0
      local.get 8
      i32.store offset=76
      local.get 0
      i64.const 4294967296
      local.get 1
      i64.extend_i32_s
      i64.div_u
      i64.store32 offset=16
      local.get 0
      local.get 8
      local.get 4
      local.get 7
      i32.mul
      i32.const 2
      i32.shl
      i32.add
      i32.store offset=80
      local.get 10
      i32.wrap_i64
      local.tee 0
      if  ;; label = @2
        local.get 8
        i32.const 0
        local.get 0
        memory.fill
      end
      i32.const 1827888
      i32.load
      local.tee 0
      i32.const 1828012
      i32.load
      i32.ne
      if  ;; label = @2
        i32.const 1868268
        i32.const 5318
        i32.store
        i32.const 1868264
        i32.const 5319
        i32.store
        i32.const 1868260
        i32.const 5320
        i32.store
        i32.const 1868256
        i32.const 5321
        i32.store
        i32.const 1828012
        local.get 0
        i32.store
      end
      i32.const 1
    else
      i32.const 0
    end)
  ;; Function 1184
  ;; Public source: WebPRescalerExportRow | third_party/externals/libwebp/src/dsp/rescaler.c | match: exact
  (func $fn_1184 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=24
    i32.const 0
    i32.le_s
    if  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          if  ;; label = @4
            i32.const 1868264
            local.set 1
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=20
          if  ;; label = @4
            i32.const 1868268
            local.set 1
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=52
          local.get 0
          i32.load offset=8
          i32.mul
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=76
          local.set 2
          loop  ;; label = @4
            local.get 0
            i32.load offset=68
            local.get 1
            i32.add
            local.get 2
            local.get 1
            i32.const 2
            i32.shl
            local.tee 3
            i32.add
            i32.load
            i32.store8
            local.get 0
            i32.load offset=76
            local.tee 2
            local.get 3
            i32.add
            i32.const 0
            i32.store
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 0
            i32.load offset=52
            local.get 0
            i32.load offset=8
            i32.mul
            i32.lt_s
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      local.get 0
      i32.load offset=24
      local.get 0
      i32.load offset=28
      i32.add
      i32.store offset=24
      local.get 0
      local.get 0
      i32.load offset=68
      local.get 0
      i32.load offset=72
      i32.add
      i32.store offset=68
      local.get 0
      local.get 0
      i32.load offset=64
      i32.const 1
      i32.add
      i32.store offset=64
    end)
  ;; Function 1185
  ;; Public source: VP8LBitWriterWipeOut | third_party/externals/libwebp/src/utils/bit_writer_utils.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1185 (type 0) (param i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      call $free
      local.get 0
      i64.const 0
      i64.store offset=16 align=4
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
    end)
  ;; Function 1186
  ;; Public source: WebPCopyPlane | third_party/externals/libwebp/src/utils/utils.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1186 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 5
        i32.const 3
        i32.and
        local.tee 8
        i32.eqz
        if  ;; label = @3
          local.get 5
          local.set 6
          br 1 (;@2;)
        end
        local.get 5
        local.set 6
        loop  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 2
            local.get 0
            local.get 4
            memory.copy
          end
          local.get 2
          local.get 3
          i32.add
          local.set 2
          local.get 0
          local.get 1
          i32.add
          local.set 0
          local.get 6
          i32.const 1
          i32.sub
          local.set 6
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 4
        i32.eqz
        local.tee 5
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 0
          local.get 4
          memory.copy
        end
        local.get 0
        local.get 1
        i32.add
        local.set 0
        local.get 2
        local.get 3
        i32.add
        local.set 2
        local.get 5
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 0
          local.get 4
          memory.copy
        end
        local.get 0
        local.get 1
        i32.add
        local.set 0
        local.get 2
        local.get 3
        i32.add
        local.set 2
        local.get 5
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 0
          local.get 4
          memory.copy
        end
        local.get 0
        local.get 1
        i32.add
        local.set 0
        local.get 2
        local.get 3
        i32.add
        local.set 2
        local.get 5
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 0
          local.get 4
          memory.copy
        end
        local.get 2
        local.get 3
        i32.add
        local.set 2
        local.get 0
        local.get 1
        i32.add
        local.set 0
        local.get 6
        i32.const 5
        i32.sub
        local.get 6
        i32.const 4
        i32.sub
        local.set 6
        i32.const -2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 1187
  ;; Public source: hb_vector_t<hb_bit_page_t, false>::alloc(unsigned int, bool) | third_party/externals/harfbuzz/src/hb-aat-layout.cc (shared by several files) | match: exact
  (func $fn_1187 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load
    local.tee 3
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 1
          local.get 0
          i32.load offset=4
          local.tee 2
          local.get 1
          local.get 2
          i32.gt_u
          select
          local.tee 2
          local.get 3
          i32.gt_u
          br_if 1 (;@2;)
          local.get 2
          local.get 3
          i32.const 2
          i32.shr_u
          i32.lt_u
          br_if 1 (;@2;)
          i32.const 1
          return
        end
        local.get 1
        local.get 3
        i32.le_u
        if  ;; label = @3
          i32.const 1
          return
        end
        local.get 3
        local.set 2
        loop  ;; label = @3
          local.get 1
          local.get 2
          local.get 2
          i32.const 1
          i32.shr_u
          i32.add
          i32.const 8
          i32.add
          local.tee 2
          i32.gt_u
          br_if 0 (;@3;)
        end
      end
      block (result i32)  ;; label = @2
        local.get 2
        i32.const 59652324
        i32.ge_u
        if  ;; label = @3
          local.get 3
          i32.const -1
          i32.xor
          local.set 2
          i32.const 0
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 1
              local.get 3
              i32.const 1
              i32.sub
              i32.const -3
              i32.gt_u
              br_if 1 (;@4;)
              local.get 0
              i32.load offset=8
              call $free
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=8
            local.set 1
            block  ;; label = @5
              local.get 3
              if (result i32)  ;; label = @6
                local.get 1
              else
                local.get 1
                br_if 1 (;@5;)
                i32.const 0
              end
              local.get 2
              i32.const 72
              i32.mul
              call $fn_229
              local.tee 1
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 2
            i32.const 72
            i32.mul
            call $malloc
            local.tee 1
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=4
            i32.const 72
            i32.mul
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            local.get 0
            i32.load offset=8
            local.get 3
            memory.copy
          end
          local.get 0
          local.get 1
          i32.store offset=8
          i32.const 1
          br 1 (;@2;)
        end
        local.get 0
        i32.load
        local.tee 1
        local.get 2
        i32.ge_u
        if  ;; label = @3
          i32.const 1
          return
        end
        local.get 1
        i32.const -1
        i32.xor
        local.set 2
        i32.const 0
      end
      local.set 4
      local.get 0
      local.get 2
      i32.store
    end
    local.get 4)
  ;; Function 1188
  ;; Public source: OT::GSUB_accelerator_t* hb_data_wrapper_t<hb_face_t, 26u>::call_create<OT::GSUB_accelerator_t, hb_face_lazy_loader_t<OT::GSUB_accelerator_t, 26u>>() const | third_party/externals/harfbuzz/src/hb-aat-layout.cc (shared by several files) | match: close
  (func $fn_1188 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.const 104
    i32.sub
    i32.load
    local.set 1
    i32.const 1
    i32.const 12
    call $fn_289
    local.tee 2
    if  ;; label = @1
      global.get 0
      i32.const 48
      i32.sub
      local.tee 0
      global.set 0
      local.get 2
      i32.const 0
      i32.store
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=8 align=8
      local.get 0
      i64.const 0
      i64.store offset=21 align=1
      local.get 0
      i64.const 0
      i64.store
      local.get 0
      i32.const 0
      i32.store offset=32
      local.get 0
      i32.const 1
      i32.store8 offset=41
      local.get 1
      call $fn_324
      local.set 4
      local.get 0
      i32.const 1
      i32.store8 offset=40
      local.get 0
      local.get 4
      i32.store offset=36
      local.get 2
      local.get 0
      local.get 1
      i32.const 1196643650
      call $fn_288
      call $fn_4678
      local.tee 1
      i32.store
      i32.const 810032
      local.get 1
      i32.const 810032
      local.get 1
      select
      local.tee 1
      i32.load offset=12
      local.get 1
      i32.load offset=16
      i32.const 4
      i32.lt_u
      select
      local.tee 1
      i32.load16_u align=1
      i32.const 256
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.load16_u offset=8 align=1
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 1
          local.get 3
          i32.const 8
          i32.shl
          local.get 3
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          i32.add
        else
          i32.const 810032
        end
        i32.load16_u align=1
        local.tee 1
        i32.const 8
        i32.shl
        local.get 1
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.set 3
      end
      local.get 2
      local.get 3
      i32.store offset=4
      local.get 2
      local.get 3
      i32.const 4
      call $fn_289
      local.tee 1
      i32.store offset=8
      local.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 0
        i32.store offset=4
        local.get 2
        i32.load
        call $via_font_collection_clear_caches_210
        local.get 2
        i32.const 0
        i32.store
        local.get 2
        i32.const 810032
        i32.store
      end
      local.get 0
      i32.load offset=32
      local.tee 1
      if  ;; label = @2
        local.get 1
        call $via_font_collection_clear_caches_210
      end
      local.get 0
      i32.const 48
      i32.add
      global.set 0
    end
    local.get 2)
  ;; Function 1189
  ;; Public source: hb_buffer_reverse | third_party/externals/harfbuzz/src/hb-buffer.cc | match: exact
  (func $fn_1189 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.set 1
    local.get 0
    i32.load offset=72
    local.tee 3
    i32.const 2
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.load offset=84
      local.set 7
      local.get 3
      i32.const 1
      i32.shr_u
      local.set 8
      local.get 3
      local.set 4
      loop  ;; label = @2
        local.get 1
        local.get 7
        local.get 4
        i32.const 1
        i32.sub
        local.tee 4
        i32.const 20
        i32.mul
        i32.add
        local.tee 6
        local.tee 2
        i32.const 16
        i32.add
        i32.load
        i32.store offset=24
        local.get 1
        local.get 6
        v128.load align=4
        v128.store offset=8 align=8
        local.get 2
        local.get 7
        local.get 5
        i32.const 20
        i32.mul
        i32.add
        local.tee 2
        i32.const 16
        i32.add
        i32.load
        i32.store offset=16
        local.get 6
        local.get 2
        i64.load offset=8 align=4
        i64.store offset=8 align=4
        local.get 6
        local.get 2
        i64.load align=4
        i64.store align=4
        local.get 2
        local.get 1
        i32.load offset=24
        i32.store offset=16
        local.get 2
        local.get 1
        i64.load offset=16
        i64.store offset=8 align=4
        local.get 2
        local.get 1
        i64.load offset=8
        i64.store align=4
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 8
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=66
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=72
      local.tee 4
      local.get 3
      local.get 4
      i32.lt_u
      select
      local.tee 3
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=92
      local.set 2
      local.get 3
      i32.const 1
      i32.shr_u
      local.set 6
      i32.const 0
      local.set 5
      loop  ;; label = @2
        local.get 1
        local.get 2
        local.get 3
        i32.const 1
        i32.sub
        local.tee 3
        i32.const 20
        i32.mul
        i32.add
        local.tee 4
        local.tee 0
        i32.const 16
        i32.add
        i32.load
        i32.store offset=24
        local.get 1
        local.get 4
        v128.load align=4
        v128.store offset=8 align=8
        local.get 0
        local.get 2
        local.get 5
        i32.const 20
        i32.mul
        i32.add
        local.tee 0
        i32.const 16
        i32.add
        i32.load
        i32.store offset=16
        local.get 4
        local.get 0
        i64.load offset=8 align=4
        i64.store offset=8 align=4
        local.get 4
        local.get 0
        i64.load align=4
        i64.store align=4
        local.get 0
        local.get 1
        i32.load offset=24
        i32.store offset=16
        local.get 0
        local.get 1
        i64.load offset=16
        i64.store offset=8 align=4
        local.get 0
        local.get 1
        i64.load offset=8
        i64.store align=4
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 1190
  ;; Public source: hb_font_t::has_func(unsigned int) | third_party/externals/harfbuzz/src/hb-font.cc | match: exact
  (func $fn_1190 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 1
    i32.const 2
    i32.shl
    local.tee 1
    i32.const 1825108
    i32.add
    i32.load offset=20
    local.set 2
    loop  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=128
        local.get 1
        i32.add
        i32.load offset=20
        local.get 2
        i32.ne
        local.tee 3
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=20
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 1825216
        i32.ne
        br_if 1 (;@1;)
      end
    end
    local.get 3)
  ;; Function 1191
  ;; Public source: CFF::dict_opset_t::process_op(unsigned int, CFF::interp_env_t<CFF::number_t>&) | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: exact
  (func $fn_1191 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 f64 f64)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.const 29
          i32.sub
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        block (result i32)  ;; label = @3
          local.get 1
          i32.load offset=8
          local.tee 0
          local.get 1
          i32.load offset=4
          local.tee 2
          i32.ge_u
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.const 1
            i32.add
            local.tee 0
            i32.store offset=8
            i32.const 810032
            br 1 (;@3;)
          end
          local.get 1
          i32.load
          local.get 0
          i32.add
        end
        i32.load8_u
        local.set 7
        block (result i32)  ;; label = @3
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          i32.le_u
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.const 1
            i32.add
            local.tee 0
            i32.store offset=8
            i32.const 810032
            br 1 (;@3;)
          end
          local.get 1
          i32.load
          local.get 0
          i32.add
          i32.const 1
          i32.add
        end
        i32.load8_u
        local.set 5
        block (result i32)  ;; label = @3
          local.get 2
          local.get 0
          i32.const 2
          i32.add
          i32.le_u
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.const 1
            i32.add
            local.tee 0
            i32.store offset=8
            i32.const 810032
            br 1 (;@3;)
          end
          local.get 1
          i32.load
          local.get 0
          i32.add
          i32.const 2
          i32.add
        end
        i32.load8_u
        local.set 4
        block (result i32)  ;; label = @3
          local.get 2
          local.get 0
          i32.const 3
          i32.add
          i32.le_u
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.const 1
            i32.add
            local.tee 0
            i32.store offset=8
            i32.const 810032
            br 1 (;@3;)
          end
          local.get 1
          i32.load
          local.get 0
          i32.add
          i32.const 3
          i32.add
        end
        i32.load8_u
        local.set 3
        block  ;; label = @3
          local.get 1
          i32.load offset=20
          local.tee 2
          i32.const 512
          i32.le_u
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.const 1
            i32.add
            i32.store offset=20
            local.get 1
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            i32.const 24
            i32.add
            local.set 2
            br 1 (;@3;)
          end
          local.get 1
          i32.const 1
          i32.store8 offset=16
          i32.const 1858944
          local.tee 2
          i32.const 810032
          i64.load
          i64.store
        end
        local.get 2
        local.get 5
        i32.const 16
        i32.shl
        local.get 7
        i32.const 24
        i32.shl
        i32.or
        local.get 4
        i32.const 8
        i32.shl
        i32.or
        local.get 3
        i32.or
        f64.convert_i32_s
        f64.store
        local.get 1
        local.get 0
        i32.const 4
        i32.add
        i32.store offset=8
        return
      end
      i32.const 0
      local.set 0
      global.get 0
      i32.const 48
      i32.sub
      local.tee 5
      global.set 0
      block (result f64)  ;; label = @2
        local.get 1
        i32.load offset=8
        local.tee 7
        local.get 1
        i32.load offset=4
        local.tee 3
        i32.le_u
        if  ;; label = @3
          local.get 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=32
          local.get 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16
          local.get 3
          i32.const 2
          i32.add
          local.set 9
          local.get 3
          i32.const 1
          i32.add
          local.set 6
          local.get 1
          i32.load
          local.set 11
          loop  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    local.get 8
                    i32.const 1
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      local.get 7
                      i32.const 1
                      i32.add
                      local.tee 2
                      local.get 3
                      i32.gt_u
                      br_if 4 (;@5;)
                      block (result i32)  ;; label = @10
                        local.get 3
                        local.get 7
                        i32.le_u
                        if  ;; label = @11
                          local.get 1
                          local.get 6
                          i32.store offset=8
                          i32.const 810032
                          local.set 4
                          local.get 9
                          br 1 (;@10;)
                        end
                        local.get 7
                        local.get 11
                        i32.add
                        local.set 4
                        local.get 2
                      end
                      local.set 7
                      local.get 4
                      i32.load8_u
                      local.set 4
                      local.get 1
                      local.get 7
                      i32.store offset=8
                      local.get 4
                      i32.const 4
                      i32.shr_u
                      br 1 (;@8;)
                    end
                    local.get 4
                    i32.const 15
                    i32.and
                  end
                  local.tee 2
                  i32.const 13
                  i32.sub
                  br_table 2 (;@5;) 1 (;@6;) 0 (;@7;) 1 (;@6;)
                end
                local.get 5
                local.get 5
                i32.const 16
                i32.add
                local.tee 2
                i32.store offset=12
                block (result i32)  ;; label = @7
                  i32.const 0
                  local.set 3
                  i32.const 0
                  local.set 9
                  i32.const 0
                  local.set 11
                  block  ;; label = @8
                    local.get 5
                    i32.load offset=12
                    local.tee 7
                    local.get 0
                    local.get 2
                    i32.add
                    local.tee 2
                    i32.ge_u
                    if  ;; label = @9
                      local.get 7
                      local.set 0
                      br 1 (;@8;)
                    end
                    local.get 7
                    local.set 0
                    loop  ;; label = @9
                      local.get 0
                      i32.load8_u
                      local.tee 4
                      i32.const 9
                      i32.sub
                      i32.const 5
                      i32.ge_u
                      local.get 4
                      i32.const 32
                      i32.ne
                      i32.and
                      br_if 1 (;@8;)
                      local.get 0
                      i32.const 1
                      i32.add
                      local.tee 0
                      local.get 2
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 2
                    local.set 0
                  end
                  block  ;; label = @8
                    local.get 0
                    local.get 2
                    i32.eq
                    if  ;; label = @9
                      local.get 2
                      local.set 0
                      br 1 (;@8;)
                    end
                    local.get 0
                    local.get 2
                    local.get 0
                    i32.sub
                    i32.add
                    local.set 4
                    i32.const 1
                    local.set 6
                    block  ;; label = @9
                      loop  ;; label = @10
                        local.get 6
                        i32.const 363672
                        i32.add
                        i32.load8_s
                        local.set 10
                        local.get 0
                        i32.load8_s
                        local.tee 8
                        local.get 6
                        i32.const 1
                        i32.shl
                        local.tee 13
                        i32.const 363440
                        i32.add
                        i32.load8_u
                        local.tee 14
                        i32.ge_s
                        if (result i32)  ;; label = @11
                          local.get 10
                          local.get 8
                          local.get 14
                          i32.sub
                          local.get 8
                          local.get 13
                          i32.const 363441
                          i32.add
                          i32.load8_u
                          i32.gt_u
                          select
                        else
                          local.get 10
                        end
                        local.get 6
                        i32.const 363663
                        i32.add
                        i32.load8_u
                        i32.const 363472
                        i32.add
                        i32.add
                        i32.load8_s
                        local.tee 10
                        i32.const 363681
                        i32.add
                        i32.load8_s
                        local.set 6
                        block  ;; label = @11
                          i32.const 1
                          local.get 10
                          i32.shl
                          i32.const 587
                          i32.and
                          br_if 0 (;@11;)
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 10
                                    i32.const 363691
                                    i32.add
                                    i32.load8_u
                                    i32.const 1
                                    i32.sub
                                    br_table 0 (;@16;) 2 (;@14;) 3 (;@13;) 1 (;@15;) 4 (;@12;) 5 (;@11;)
                                  end
                                  i32.const 1
                                  local.set 11
                                  br 4 (;@11;)
                                end
                                i32.const 1
                                local.set 12
                                br 3 (;@11;)
                              end
                              local.get 15
                              f64.const 0x1.4p+3 (;=10;)
                              f64.mul
                              local.get 8
                              i32.const 48
                              i32.sub
                              f64.convert_i32_s
                              f64.add
                              local.set 15
                              br 2 (;@11;)
                            end
                            local.get 16
                            f64.const 0x1.999999999999p+48 (;=4.5036e+14;)
                            f64.le
                            i32.eqz
                            br_if 1 (;@11;)
                            local.get 16
                            f64.const 0x1.4p+3 (;=10;)
                            f64.mul
                            local.get 8
                            i32.const 48
                            i32.sub
                            f64.convert_i32_s
                            f64.add
                            local.set 16
                            local.get 17
                            f64.const 0x1p+0 (;=1;)
                            f64.add
                            local.set 17
                            br 1 (;@11;)
                          end
                          local.get 3
                          local.get 3
                          i32.const 10
                          i32.mul
                          local.get 8
                          i32.add
                          i32.const 48
                          i32.sub
                          local.tee 3
                          local.get 3
                          i32.const 2047
                          i32.gt_u
                          local.tee 8
                          select
                          local.set 3
                          local.get 8
                          local.get 9
                          i32.or
                          local.set 9
                        end
                        local.get 10
                        i32.const 1
                        i32.eq
                        br_if 1 (;@9;)
                        local.get 0
                        i32.const 1
                        i32.add
                        local.tee 0
                        local.get 2
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 4
                      local.set 0
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 17
                            f64.const 0x0p+0 (;=0;)
                            f64.ne
                            if  ;; label = @13
                              local.get 15
                              local.get 16
                              f64.const 0x1.54fdd7f73bf3cp+850 (;=1e+256;)
                              f64.const 0x1p+0 (;=1;)
                              local.get 17
                              i32.trunc_sat_f64_u
                              local.tee 4
                              i32.const 256
                              i32.and
                              select
                              local.tee 15
                              f64.const 0x1.27748f9301d32p+425 (;=1e+128;)
                              f64.mul
                              local.get 15
                              local.get 4
                              i32.const 128
                              i32.and
                              select
                              local.tee 15
                              f64.const 0x1.84f03e93ff9f5p+212 (;=1e+64;)
                              f64.mul
                              local.get 15
                              local.get 4
                              i32.const 64
                              i32.and
                              select
                              local.tee 15
                              f64.const 0x1.3b8b5b5056e17p+106 (;=1e+32;)
                              f64.mul
                              local.get 15
                              local.get 4
                              i32.const 32
                              i32.and
                              select
                              local.tee 15
                              f64.const 0x1.1c37937e08p+53 (;=1e+16;)
                              f64.mul
                              local.get 15
                              local.get 4
                              i32.const 16
                              i32.and
                              select
                              local.tee 15
                              f64.const 0x1.7d784p+26 (;=1e+08;)
                              f64.mul
                              local.get 15
                              local.get 4
                              i32.const 8
                              i32.and
                              select
                              local.tee 15
                              f64.const 0x1.388p+13 (;=10000;)
                              f64.mul
                              local.get 15
                              local.get 4
                              i32.const 4
                              i32.and
                              select
                              local.tee 15
                              f64.const 0x1.9p+6 (;=100;)
                              f64.mul
                              local.get 15
                              local.get 4
                              i32.const 2
                              i32.and
                              select
                              local.tee 15
                              f64.const 0x1.4p+3 (;=10;)
                              f64.mul
                              local.get 15
                              local.get 4
                              i32.const 1
                              i32.and
                              select
                              f64.div
                              f64.add
                              local.set 15
                              local.get 11
                              br_if 1 (;@12;)
                              br 2 (;@11;)
                            end
                            local.get 11
                            i32.eqz
                            br_if 1 (;@11;)
                          end
                          local.get 15
                          f64.neg
                          local.set 15
                          i32.const 1
                          local.set 6
                          local.get 9
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 2 (;@9;)
                          br 1 (;@10;)
                        end
                        local.get 9
                        i32.const 1
                        i32.and
                        i32.eqz
                        br_if 1 (;@9;)
                        i32.const 0
                        local.set 6
                      end
                      local.get 15
                      f64.const 0x0p+0 (;=0;)
                      f64.eq
                      br_if 1 (;@8;)
                      local.get 12
                      if  ;; label = @10
                        f64.const -0x1p-1022 (;=-2.22507e-308;)
                        f64.const 0x1p-1022 (;=2.22507e-308;)
                        local.get 6
                        select
                        local.set 15
                        br 2 (;@8;)
                      end
                      f64.const -0x1.fffffffffffffp+1023 (;=-1.79769e+308;)
                      f64.const 0x1.fffffffffffffp+1023 (;=1.79769e+308;)
                      local.get 6
                      select
                      local.set 15
                      br 1 (;@8;)
                    end
                    local.get 3
                    i32.eqz
                    br_if 0 (;@8;)
                    f64.const 0x1.54fdd7f73bf3cp+850 (;=1e+256;)
                    f64.const 0x1p+0 (;=1;)
                    local.get 3
                    i32.const 256
                    i32.and
                    select
                    local.tee 16
                    f64.const 0x1.27748f9301d32p+425 (;=1e+128;)
                    f64.mul
                    local.get 16
                    local.get 3
                    i32.const 128
                    i32.and
                    select
                    local.tee 16
                    f64.const 0x1.84f03e93ff9f5p+212 (;=1e+64;)
                    f64.mul
                    local.get 16
                    local.get 3
                    i32.const 64
                    i32.and
                    select
                    local.tee 16
                    f64.const 0x1.3b8b5b5056e17p+106 (;=1e+32;)
                    f64.mul
                    local.get 16
                    local.get 3
                    i32.const 32
                    i32.and
                    select
                    local.tee 16
                    f64.const 0x1.1c37937e08p+53 (;=1e+16;)
                    f64.mul
                    local.get 16
                    local.get 3
                    i32.const 16
                    i32.and
                    select
                    local.tee 16
                    f64.const 0x1.7d784p+26 (;=1e+08;)
                    f64.mul
                    local.get 16
                    local.get 3
                    i32.const 8
                    i32.and
                    select
                    local.tee 16
                    f64.const 0x1.388p+13 (;=10000;)
                    f64.mul
                    local.get 16
                    local.get 3
                    i32.const 4
                    i32.and
                    select
                    local.tee 16
                    f64.const 0x1.9p+6 (;=100;)
                    f64.mul
                    local.get 16
                    local.get 3
                    i32.const 2
                    i32.and
                    select
                    local.tee 16
                    f64.const 0x1.4p+3 (;=10;)
                    f64.mul
                    local.get 16
                    local.get 3
                    i32.const 1
                    i32.and
                    select
                    local.set 16
                    local.get 12
                    if  ;; label = @9
                      local.get 15
                      local.get 16
                      f64.div
                      local.set 15
                      br 1 (;@8;)
                    end
                    local.get 16
                    local.get 15
                    f64.mul
                    local.set 15
                  end
                  local.get 5
                  local.get 15
                  f64.store
                  i32.const 0
                  local.get 0
                  local.get 7
                  i32.eq
                  br_if 0 (;@7;)
                  drop
                  local.get 5
                  local.get 0
                  i32.store offset=12
                  local.get 0
                  local.get 2
                  i32.eq
                end
                if  ;; label = @7
                  local.get 5
                  f64.load
                  br 5 (;@2;)
                end
                local.get 1
                i32.load offset=4
                i32.const 1
                i32.add
                local.set 6
                br 1 (;@5;)
              end
              local.get 5
              i32.const 16
              i32.add
              local.get 0
              i32.add
              local.get 2
              i32.const 80124
              i32.add
              i32.load8_u
              i32.store8
              block  ;; label = @6
                local.get 2
                i32.const 12
                i32.ne
                if  ;; label = @7
                  local.get 0
                  local.set 2
                  br 1 (;@6;)
                end
                local.get 0
                i32.const 1
                i32.add
                local.tee 2
                i32.const 32
                i32.eq
                br_if 1 (;@5;)
                local.get 5
                i32.const 16
                i32.add
                local.get 2
                i32.add
                i32.const 45
                i32.store8
              end
              local.get 2
              i32.const 1
              i32.add
              local.set 0
              local.get 8
              i32.const 1
              i32.add
              local.set 8
              local.get 2
              i32.const 31
              i32.lt_u
              br_if 1 (;@4;)
            end
          end
          local.get 1
          local.get 6
          i32.store offset=8
        end
        f64.const 0x0p+0 (;=0;)
      end
      local.set 15
      local.get 5
      i32.const 48
      i32.add
      global.set 0
      local.get 1
      i32.load offset=20
      local.tee 0
      i32.const 512
      i32.le_u
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.const 1
        i32.add
        i32.store offset=20
        local.get 1
        local.get 0
        i32.const 3
        i32.shl
        i32.add
        local.get 15
        f64.store offset=24
        return
      end
      local.get 1
      i32.const 1
      i32.store8 offset=16
      i32.const 1858944
      i32.const 810032
      i64.load
      i64.store
      i32.const 1858944
      local.get 15
      f64.store
      return
    end
    local.get 0
    local.get 1
    call $fn_1464)
  ;; Function 1192
  (func $fn_1192 (type 0) (param i32)
    (local i32)
    local.get 0
    local.get 0
    i32.load offset=4
    local.tee 1
    i32.const 1
    i32.sub
    i32.store offset=4
    local.get 1
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 1
      if  ;; label = @2
        block  ;; label = @3
          i32.const 1858364
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1858364
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1858360
          call $fn_335
          i32.store
          i32.const 1858364
          i32.const 257
          i32.store16 align=1
        end
        local.get 1
        i32.const 1858360
        i32.load
        i32.load offset=56
        call_indirect (type 0)
      end
      local.get 0
      call $free
      i32.const 1858368
      i32.const 1858368
      i32.load
      i32.const 1
      i32.sub
      i32.store
    end)
  ;; Function 1193
  (func $fn_1193 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i64.const -4294967296
    i64.store offset=8 align=4
    local.get 3
    i32.const 1818520
    i32.store offset=4
    local.get 0
    local.get 1
    local.get 3
    i32.const 4
    i32.add
    local.get 2
    call $fn_4922
    block  ;; label = @1
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 3
      i32.load offset=8
      i32.store
      local.get 1
      local.get 3
      i32.const 1
      call $fn_2448
      drop
      local.get 3
      i32.load
      local.get 1
      i32.load offset=8
      local.get 1
      i32.load16_s offset=4
      local.tee 0
      i32.const 5
      i32.shr_s
      local.get 0
      i32.const 0
      i32.lt_s
      select
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.store
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1194
  ;; Public source: icu::Locale::Locale() | third_party/externals/icu/source/common/locid.cpp | match: exact
  (func $fn_1194 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 0
    i32.store8 offset=4
    local.get 0
    i32.const 1809768
    i32.store
    local.get 0
    i32.const 0
    i32.const 0
    call $fn_540)
  ;; Function 1195
  ;; Public source: ures_getStringByKey | third_party/externals/icu/source/common/uresbund.cpp | match: exact
  (func $fn_1195 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 1
    i32.store offset=8
    block  ;; label = @1
      local.get 3
      i32.eqz
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=88
      local.tee 6
      i32.const -268435456
      i32.and
      i32.const 536870912
      i32.ne
      local.get 6
      i32.const -536870912
      i32.and
      i32.const 1073741824
      i32.ne
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const 0
        i32.store offset=4
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          i32.const 20
          i32.add
          local.get 6
          local.get 5
          i32.const 4
          i32.add
          local.get 5
          i32.const 8
          i32.add
          local.tee 7
          call $fn_1480
          local.tee 6
          i32.const -1
          i32.eq
          if  ;; label = @4
            local.get 5
            local.get 1
            i32.store offset=8
            i32.const 2
            local.set 4
            local.get 0
            i32.load8_u offset=92
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            local.get 7
            local.get 5
            i32.const 12
            i32.add
            local.get 3
            call $fn_5014
            local.set 6
            local.get 3
            i32.load
            i32.const 0
            i32.gt_s
            br_if 1 (;@3;)
            i32.const 17
            local.set 4
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                i32.load offset=12
                local.tee 7
                i32.const 28
                i32.shr_u
                br_table 0 (;@6;) 3 (;@3;) 3 (;@3;) 1 (;@5;) 3 (;@3;) 3 (;@3;) 0 (;@6;) 3 (;@3;)
              end
              local.get 6
              i32.const 20
              i32.add
              local.get 7
              local.get 2
              call $fn_1104
              local.set 4
              br 4 (;@1;)
            end
            local.get 0
            local.get 1
            i32.const 0
            local.get 3
            call $fn_641
            local.tee 0
            local.get 2
            local.get 3
            call $fn_1329
            local.set 4
            local.get 0
            call $fn_305
            br 3 (;@1;)
          end
          i32.const 17
          local.set 4
          block  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.const 28
              i32.shr_u
              br_table 0 (;@5;) 2 (;@3;) 2 (;@3;) 1 (;@4;) 2 (;@3;) 2 (;@3;) 0 (;@5;) 2 (;@3;)
            end
            local.get 0
            i32.load offset=4
            i32.const 20
            i32.add
            local.get 6
            local.get 2
            call $fn_1104
            local.set 4
            br 3 (;@1;)
          end
          local.get 0
          local.get 1
          i32.const 0
          local.get 3
          call $fn_641
          local.tee 0
          local.get 2
          local.get 3
          call $fn_1329
          local.set 4
          local.get 0
          call $fn_305
          br 2 (;@1;)
        end
        local.get 3
        local.get 4
        i32.store
        i32.const 0
        local.set 4
        br 1 (;@1;)
      end
      local.get 3
      i32.const 17
      i32.store
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 1196
  ;; Public source: sk_doubles_nearly_equal_ulps(double, double, unsigned char) | src/core/SkFloatingPoint.cpp | match: exact
  (func $fn_1196 (type 56) (param f64 f64) (result i32)
    local.get 0
    local.get 1
    f64.ne
    if (result i32)  ;; label = @1
      local.get 1
      local.get 0
      f64.sub
      f64.abs
      local.get 1
      i64.reinterpret_f64
      i64.const 9218868437227405312
      i64.and
      f64.reinterpret_i64
      local.tee 1
      f64.const 0x1p-1022 (;=2.22507e-308;)
      local.get 0
      i64.reinterpret_f64
      i64.const 9218868437227405312
      i64.and
      f64.reinterpret_i64
      local.tee 0
      local.get 0
      f64.const 0x1p-1022 (;=2.22507e-308;)
      f64.lt
      select
      local.tee 0
      local.get 0
      local.get 1
      f64.lt
      select
      f64.const 0x1.1p-48 (;=3.77476e-15;)
      f64.mul
      f64.lt
    else
      i32.const 1
    end)
  ;; Function 1197
  ;; Public source: icu::Edits::addReplace(int, int) | third_party/externals/icu/source/common/edits.cpp | match: likely
  (func $fn_1197 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=20
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        i32.or
        local.tee 3
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store offset=20
          return
        end
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load offset=16
        i32.const 1
        i32.add
        i32.store offset=16
        local.get 1
        local.get 2
        i32.ne
        if  ;; label = @3
          local.get 0
          i32.load offset=12
          local.set 3
          block  ;; label = @4
            local.get 2
            local.get 1
            i32.sub
            local.tee 4
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.lt_s
              br_if 1 (;@4;)
              local.get 4
              local.get 3
              i32.const 2147483647
              i32.xor
              i32.gt_u
              br_if 4 (;@1;)
              br 1 (;@4;)
            end
            local.get 3
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
            local.get 4
            i32.const -2147483648
            local.get 3
            i32.sub
            i32.ge_s
            br_if 0 (;@4;)
            br 3 (;@1;)
          end
          local.get 0
          local.get 3
          local.get 4
          i32.add
          i32.store offset=12
        end
        local.get 0
        i32.load offset=8
        local.set 3
        block  ;; label = @3
          local.get 1
          i32.const 1
          i32.sub
          i32.const 5
          i32.gt_u
          br_if 0 (;@3;)
          local.get 2
          i32.const 7
          i32.gt_s
          br_if 0 (;@3;)
          local.get 1
          i32.const 12
          i32.shl
          local.get 2
          i32.const 9
          i32.shl
          i32.or
          local.set 4
          block  ;; label = @4
            local.get 3
            i32.const 0
            i32.le_s
            if (result i32)  ;; label = @5
              i32.const 65535
            else
              local.get 0
              i32.load
              local.get 3
              i32.const 1
              i32.shl
              i32.add
              i32.const 2
              i32.sub
              i32.load16_u
            end
            local.tee 1
            i32.const 511
            i32.and
            i32.const 511
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            i32.const 28671
            i32.sub
            i32.const -24575
            i32.lt_u
            br_if 0 (;@4;)
            local.get 1
            i32.const 32256
            i32.and
            local.get 4
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load
            local.get 3
            i32.const 1
            i32.shl
            i32.add
            i32.const 2
            i32.sub
            local.get 1
            i32.const 1
            i32.add
            i32.store16
            return
          end
          local.get 0
          i32.load
          local.set 1
          local.get 0
          i32.load offset=4
          local.tee 2
          local.get 3
          i32.le_s
          if  ;; label = @4
            local.get 0
            i32.const 24
            i32.add
            local.tee 6
            local.get 1
            i32.eq
            if (result i32)  ;; label = @5
              i32.const 2000
            else
              local.get 2
              i32.const 2147483647
              i32.eq
              br_if 4 (;@1;)
              i32.const 2147483647
              local.get 2
              i32.const 1
              i32.shl
              local.get 2
              i32.const 1073741822
              i32.gt_s
              select
            end
            local.tee 5
            local.get 2
            i32.sub
            i32.const 4
            i32.le_s
            br_if 3 (;@1;)
            local.get 5
            i32.const 1
            i32.shl
            call $fn_228
            local.tee 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 7
              i32.store offset=20
              return
            end
            local.get 0
            i32.load
            local.set 2
            local.get 0
            i32.load offset=8
            local.tee 3
            i32.const 1
            i32.shl
            local.tee 7
            if  ;; label = @5
              local.get 1
              local.get 2
              local.get 7
              memory.copy
            end
            local.get 2
            local.get 6
            i32.ne
            if  ;; label = @5
              local.get 2
              call $fn_214
              local.get 0
              i32.load offset=8
              local.set 3
            end
            local.get 0
            local.get 5
            i32.store offset=4
            local.get 0
            local.get 1
            i32.store
          end
          local.get 0
          local.get 3
          i32.const 1
          i32.add
          i32.store offset=8
          local.get 1
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.get 4
          i32.store16
          return
        end
        block  ;; label = @3
          local.get 1
          i32.const 60
          i32.gt_s
          br_if 0 (;@3;)
          local.get 2
          i32.const 60
          i32.gt_s
          br_if 0 (;@3;)
          local.get 0
          i32.load
          local.set 4
          local.get 0
          i32.load offset=4
          local.tee 5
          local.get 3
          i32.le_s
          if  ;; label = @4
            local.get 0
            i32.const 24
            i32.add
            local.tee 7
            local.get 4
            i32.eq
            if (result i32)  ;; label = @5
              i32.const 2000
            else
              local.get 5
              i32.const 2147483647
              i32.eq
              br_if 4 (;@1;)
              i32.const 2147483647
              local.get 5
              i32.const 1
              i32.shl
              local.get 5
              i32.const 1073741822
              i32.gt_s
              select
            end
            local.tee 6
            local.get 5
            i32.sub
            i32.const 4
            i32.le_s
            br_if 3 (;@1;)
            local.get 6
            i32.const 1
            i32.shl
            call $fn_228
            local.tee 4
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 7
              i32.store offset=20
              return
            end
            local.get 0
            i32.load
            local.set 5
            local.get 0
            i32.load offset=8
            local.tee 3
            i32.const 1
            i32.shl
            local.tee 8
            if  ;; label = @5
              local.get 4
              local.get 5
              local.get 8
              memory.copy
            end
            local.get 5
            local.get 7
            i32.ne
            if  ;; label = @5
              local.get 5
              call $fn_214
              local.get 0
              i32.load offset=8
              local.set 3
            end
            local.get 0
            local.get 6
            i32.store offset=4
            local.get 0
            local.get 4
            i32.store
          end
          local.get 0
          local.get 3
          i32.const 1
          i32.add
          i32.store offset=8
          local.get 4
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.get 1
          i32.const 6
          i32.shl
          local.get 2
          i32.or
          i32.const 28672
          i32.or
          i32.store16
          return
        end
        local.get 0
        i32.load offset=4
        local.tee 4
        local.get 3
        i32.sub
        i32.const 4
        i32.le_s
        if  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 4
            local.set 3
            local.get 0
            i32.const 24
            i32.add
            local.tee 6
            local.get 0
            i32.load
            i32.eq
            if (result i32)  ;; label = @5
              i32.const 2000
            else
              local.get 3
              i32.const 2147483647
              i32.eq
              if  ;; label = @6
                local.get 0
                i32.const 8
                i32.store offset=20
                i32.const 0
                br 2 (;@4;)
              end
              i32.const 2147483647
              local.get 3
              i32.const 1
              i32.shl
              local.get 3
              i32.const 1073741822
              i32.gt_s
              select
            end
            local.tee 4
            local.get 3
            i32.sub
            i32.const 4
            i32.le_s
            if  ;; label = @5
              local.get 0
              i32.const 8
              i32.store offset=20
              i32.const 0
              br 1 (;@4;)
            end
            local.get 4
            i32.const 1
            i32.shl
            call $fn_228
            local.tee 5
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 7
              i32.store offset=20
              i32.const 0
              br 1 (;@4;)
            end
            local.get 0
            i32.load
            local.set 3
            local.get 0
            i32.load offset=8
            i32.const 1
            i32.shl
            local.tee 7
            if  ;; label = @5
              local.get 5
              local.get 3
              local.get 7
              memory.copy
            end
            local.get 3
            local.get 6
            i32.ne
            if  ;; label = @5
              local.get 3
              call $fn_214
            end
            local.get 0
            local.get 4
            i32.store offset=4
            local.get 0
            local.get 5
            i32.store
            i32.const 1
          end
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=8
          local.set 3
        end
        local.get 3
        i32.const 1
        i32.add
        local.set 4
        block (result i32)  ;; label = @3
          local.get 1
          i32.const 6
          i32.shl
          i32.const 28672
          i32.or
          local.get 1
          i32.const 60
          i32.le_s
          br_if 0 (;@3;)
          drop
          local.get 1
          i32.const 32767
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.load
            local.get 4
            i32.const 1
            i32.shl
            i32.add
            local.get 1
            i32.const 32768
            i32.or
            i32.store16
            local.get 3
            i32.const 2
            i32.add
            local.set 4
            i32.const 32576
            br 1 (;@3;)
          end
          local.get 0
          i32.load
          local.tee 5
          local.get 4
          i32.const 1
          i32.shl
          i32.add
          local.get 1
          i32.const 15
          i32.shr_u
          i32.const 32768
          i32.or
          i32.store16
          local.get 5
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.get 1
          i32.const 32768
          i32.or
          i32.store16 offset=4
          local.get 3
          i32.const 3
          i32.add
          local.set 4
          local.get 1
          i32.const 24
          i32.shr_u
          i32.const 64
          i32.and
          i32.const 32640
          i32.or
        end
        local.set 5
        block  ;; label = @3
          local.get 2
          i32.const 60
          i32.le_s
          if  ;; label = @4
            local.get 0
            i32.load
            local.set 1
            br 1 (;@3;)
          end
          local.get 2
          i32.const 32767
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.load
            local.tee 1
            local.get 4
            i32.const 1
            i32.shl
            i32.add
            local.get 2
            i32.const 32768
            i32.or
            i32.store16
            local.get 4
            i32.const 1
            i32.add
            local.set 4
            i32.const 61
            local.set 2
            br 1 (;@3;)
          end
          local.get 0
          i32.load
          local.tee 1
          local.get 4
          i32.const 1
          i32.shl
          i32.add
          local.tee 6
          local.get 2
          i32.const 15
          i32.shr_u
          i32.const 32768
          i32.or
          i32.store16
          local.get 6
          local.get 2
          i32.const 32768
          i32.or
          i32.store16 offset=2
          local.get 4
          i32.const 2
          i32.add
          local.set 4
          local.get 2
          i32.const 30
          i32.shr_u
          i32.const 62
          i32.or
          local.set 2
        end
        local.get 1
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.get 2
        local.get 5
        i32.or
        i32.store16
        local.get 0
        local.get 4
        i32.store offset=8
      end
      return
    end
    local.get 0
    i32.const 8
    i32.store offset=20)
  ;; Function 1198
  ;; Public source: utext_close | third_party/externals/icu/source/common/utext.cpp | match: exact
  ;; Initial table slot: 4371
  (func $fn_1198 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load
    i32.const 878368812
    i32.ne
    if  ;; label = @1
      local.get 0
      return
    end
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.const 4
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 0
      return
    end
    local.get 0
    i32.load offset=52
    i32.load offset=48
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      call_indirect (type 0)
      local.get 0
      i32.load offset=4
      local.set 2
    end
    local.get 0
    local.get 2
    i32.const -5
    i32.and
    local.tee 1
    i32.store offset=4
    local.get 2
    i32.const 2
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=56
      call $fn_214
      local.get 0
      i32.const 0
      i32.store offset=56
      local.get 0
      i32.const 0
      i32.store offset=24
      local.get 0
      local.get 0
      i32.load offset=4
      i32.const -3
      i32.and
      local.tee 1
      i32.store offset=4
    end
    local.get 0
    i32.const 0
    i32.store offset=52
    local.get 1
    i32.const 1
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 0
      return
    end
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    call $fn_214
    i32.const 0)
  ;; Function 1199
  ;; Public source: icu::UnicodeString::tempSubString(int, int) const | third_party/externals/icu/source/common/unistr.cpp | match: close
  (func $fn_1199 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.get 2
    local.get 1
    i32.load offset=8
    local.get 1
    i32.load16_u offset=4
    local.tee 8
    i32.extend16_s
    local.tee 4
    i32.const 5
    i32.shr_s
    local.get 4
    i32.const 0
    i32.lt_s
    select
    local.tee 6
    local.get 2
    local.get 6
    i32.lt_s
    select
    i32.const 0
    local.get 2
    i32.const 0
    i32.ge_s
    select
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 8
            i32.const 17
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 4
              i32.const 2
              i32.and
              if  ;; label = @6
                local.get 1
                i32.const 6
                i32.add
                local.set 2
                br 2 (;@4;)
              end
              local.get 1
              i32.load offset=16
              local.tee 2
              br_if 1 (;@4;)
            end
            local.get 0
            i32.const 943520
            i32.store
            local.get 0
            i32.const 4
            i32.add
            local.set 4
            local.get 1
            local.get 5
            i32.const 1
            i32.shl
            i32.add
            i32.const 6
            i32.add
            br 1 (;@3;)
          end
          local.get 0
          i32.const 943520
          i32.store
          local.get 0
          i32.const 4
          i32.add
          local.set 4
          local.get 2
          local.get 5
          i32.const 1
          i32.shl
          i32.add
          local.set 2
          local.get 3
          local.get 6
          local.get 5
          i32.sub
          local.tee 1
          local.get 1
          local.get 3
          i32.gt_s
          select
          i32.const 0
          local.get 3
          i32.const 0
          i32.ge_s
          select
          local.tee 1
          i32.const 0
          i32.ge_s
          br_if 1 (;@2;)
          local.get 2
        end
        local.set 3
        local.get 4
        i32.const 1
        i32.store16
        i32.const 0
        local.set 2
        i32.const 0
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.const 1023
      i32.le_u
      if (result i32)  ;; label = @2
        local.get 1
        i32.const 5
        i32.shl
        i32.const 8
        i32.or
      else
        local.get 0
        local.get 1
        i32.store offset=8
        i32.const 65512
      end
      i32.store16 offset=4
      local.get 2
      local.set 3
    end
    local.get 0
    local.get 1
    i32.store offset=12
    local.get 0
    local.get 2
    i32.store offset=16
    local.get 3
    i32.store offset=12)
