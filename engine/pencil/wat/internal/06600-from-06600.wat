  ;; Function 6600
  ;; Public source: std::__2::__function::__func<SkSL::PipelineStage::PipelineStageCodeGenerator::functionName(SkSL::FunctionDeclaration const&, int)::$_0, std::__2::allocator<SkSL::PipelineStage::PipelineStageCodeGenerator::functionName(SkSL::FunctionDeclaration const&, int)::$_0>, void (int, SkSL::Variable const*, SkSL::Expression const*)>::operator()(int&&, SkSL::Variable const*&&, SkSL::Expression const*&&) | src/sksl/codegen/SkSLPipelineStageCodeGenerator.cpp | match: exact
  ;; Initial table slot: 7011
  (func $fn_6600 (type 6) (param i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 3
    i32.load
    local.set 2
    local.get 0
    i32.load offset=4
    i32.const 95
    call $fn_442
    local.get 1
    i32.const 4
    i32.add
    local.tee 3
    local.get 2
    i32.const 17
    local.get 2
    i32.load
    i32.load offset=28
    call_indirect (type 4)
    local.get 0
    i32.load offset=4
    local.get 1
    i32.load offset=4
    local.get 3
    local.get 1
    i32.load8_s offset=15
    local.tee 0
    i32.const 0
    i32.lt_s
    local.tee 2
    select
    local.get 1
    i32.load offset=8
    local.get 0
    local.get 2
    select
    call $fn_212
    drop
    local.get 1
    i32.load8_s offset=15
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.load offset=12
      drop
      local.get 1
      i32.load offset=4
      call $free
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6601
  ;; Public source: std::__2::__function::__func<SkSL::PipelineStage::PipelineStageCodeGenerator::functionName(SkSL::FunctionDeclaration const&, int)::$_0, std::__2::allocator<SkSL::PipelineStage::PipelineStageCodeGenerator::functionName(SkSL::FunctionDeclaration const&, int)::$_0>, void (int, SkSL::Variable const*, SkSL::Expression const*)>::__clone(std::__2::__function::__base<void (int, SkSL::Variable const*, SkSL::Expression const*)>*) const | src/sksl/codegen/SkSLPipelineStageCodeGenerator.cpp | match: likely
  ;; Initial table slot: 7008
  (func $fn_6601 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1837016
    i32.store)
  ;; Function 6602
  ;; Public source: std::__2::__function::__func<SkSL::PipelineStage::PipelineStageCodeGenerator::functionName(SkSL::FunctionDeclaration const&, int)::$_0, std::__2::allocator<SkSL::PipelineStage::PipelineStageCodeGenerator::functionName(SkSL::FunctionDeclaration const&, int)::$_0>, void (int, SkSL::Variable const*, SkSL::Expression const*)>::__clone() const | src/sksl/codegen/SkSLPipelineStageCodeGenerator.cpp | match: likely
  ;; Initial table slot: 7007
  (func $fn_6602 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1837016
    i32.store
    local.get 1)
  ;; Function 6603
  ;; Public source: SkSL::StringStream::~StringStream() | match: likely
  ;; Initial table slot: 7004
  (func $fn_6603 (type 0) (param i32)
    local.get 0
    i32.const 1836984
    i32.store
    local.get 0
    i32.load8_s offset=31
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=28
      drop
      local.get 0
      i32.load offset=20
      call $free
    end
    local.get 0
    i32.const 4
    i32.add
    call $fn_341
    drop
    local.get 0
    call $free)
  ;; Function 6604
  ;; Public source: SkSL::StringStream::~StringStream() | src/sksl/codegen/SkSLGLSLCodeGenerator.cpp (shared by several files) | match: exact
  ;; Initial table slot: 7003
  (func $fn_6604 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1836984
    i32.store
    local.get 0
    i32.load8_s offset=31
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=28
      drop
      local.get 0
      i32.load offset=20
      call $free
    end
    local.get 0
    i32.const 4
    i32.add
    call $fn_341
    drop
    local.get 0)
  ;; Function 6605
  ;; Public source: portable::copy_immutable_unmasked(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 548
  (func $fn_6605 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    i32.add
    local.get 3
    local.get 12
    i32.load offset=4
    i32.add
    v128.load32_splat
    v128.store
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6606
  ;; Public source: SkSL::StringStream::write(void const*, unsigned long) | src/sksl/codegen/SkSLGLSLCodeGenerator.cpp (shared by several files) | match: exact
  ;; Initial table slot: 7002
  (func $fn_6606 (type 4) (param i32 i32 i32)
    local.get 0
    i32.const 4
    i32.add
    local.get 1
    local.get 2
    call $fn_396
    drop)
  ;; Function 6607
  ;; Public source: SkSL::StringStream::writeText(char const*) | src/sksl/codegen/SkSLGLSLCodeGenerator.cpp (shared by several files) | match: exact
  ;; Initial table slot: 7001
  (func $fn_6607 (type 2) (param i32 i32)
    local.get 0
    i32.const 4
    i32.add
    local.get 1
    local.get 1
    call $fn_218
    local.get 0
    i32.load offset=4
    i32.load offset=8
    call_indirect (type 5)
    drop)
  ;; Function 6608
  ;; Public source: SkSL::StringStream::write8(unsigned char) | src/sksl/codegen/SkSLGLSLCodeGenerator.cpp (shared by several files) | match: exact
  ;; Initial table slot: 7000
  (func $fn_6608 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    i32.store8 offset=15
    local.get 0
    i32.const 4
    i32.add
    local.get 2
    i32.const 15
    i32.add
    i32.const 1
    local.get 0
    i32.load offset=4
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6609
  ;; Public source: portable::copy_4_slots_unmasked(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 547
  (func $fn_6609 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    i32.add
    local.tee 13
    local.get 3
    local.get 12
    i32.load offset=4
    i32.add
    local.tee 12
    v128.load
    v128.store
    local.get 13
    local.get 12
    v128.load offset=48
    v128.store offset=48
    local.get 13
    local.get 12
    v128.load offset=32
    v128.store offset=32
    local.get 13
    local.get 12
    v128.load offset=16
    v128.store offset=16
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6610
  ;; Public source: portable::copy_3_slots_unmasked(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 546
  (func $fn_6610 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    i32.add
    local.tee 13
    local.get 3
    local.get 12
    i32.load offset=4
    i32.add
    local.tee 12
    v128.load
    v128.store
    local.get 13
    local.get 12
    v128.load offset=32
    v128.store offset=32
    local.get 13
    local.get 12
    v128.load offset=16
    v128.store offset=16
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6611
  ;; Public source: SkSL::Analysis::FindFunctionsToSpecialize(SkSL::Program const&, SkSL::Analysis::SpecializationInfo*, std::__2::function<bool (SkSL::Variable const&)> const&)::Searcher::visitExpression(SkSL::Expression const&) | src/sksl/analysis/SkSLSpecialization.cpp | match: close
  ;; Initial table slot: 6998
  (func $fn_6611 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 v128)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=8
        i32.const 39
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=16
        local.tee 14
        i32.load8_u offset=52
        i32.const 255
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        i32.const 0
        i32.store offset=60
        local.get 4
        i64.const 0
        i64.store offset=52 align=4
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 14
              i32.load offset=36
              local.tee 12
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              block  ;; label = @6
                block  ;; label = @7
                  loop  ;; label = @8
                    local.get 10
                    local.get 1
                    i32.load offset=32
                    i32.ge_s
                    br_if 2 (;@6;)
                    local.get 10
                    i32.const 2
                    i32.shl
                    local.tee 2
                    local.get 1
                    i32.load offset=28
                    i32.add
                    i32.load
                    local.tee 3
                    local.set 5
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 3
                          i32.load offset=8
                          i32.const 37
                          i32.sub
                          br_table 0 (;@11;) 2 (;@9;) 2 (;@9;) 2 (;@9;) 2 (;@9;) 2 (;@9;) 2 (;@9;) 2 (;@9;) 2 (;@9;) 2 (;@9;) 2 (;@9;) 2 (;@9;) 2 (;@9;) 1 (;@10;) 2 (;@9;)
                        end
                        local.get 3
                        i32.load offset=24
                        local.tee 5
                        i32.load offset=8
                        i32.const 50
                        i32.ne
                        br_if 1 (;@9;)
                      end
                      local.get 10
                      local.get 14
                      i32.load offset=36
                      i32.ge_u
                      br_if 3 (;@6;)
                      local.get 5
                      i32.load offset=16
                      local.set 11
                      local.get 4
                      local.get 14
                      i32.load offset=32
                      local.get 2
                      i32.add
                      i32.load
                      local.tee 2
                      i32.store offset=64
                      local.get 0
                      i32.load offset=12
                      i32.load offset=16
                      local.tee 6
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 6
                      local.get 2
                      local.get 6
                      i32.load
                      i32.load offset=24
                      call_indirect (type 3)
                      i32.eqz
                      br_if 0 (;@9;)
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 11
                              i32.load8_u offset=36
                              br_table 3 (;@10;) 1 (;@12;) 1 (;@12;) 0 (;@13;) 1 (;@12;)
                            end
                            i32.const 1
                            local.get 11
                            i32.const 16
                            i32.shr_u
                            local.get 11
                            i32.xor
                            i32.const -2048144789
                            i32.mul
                            local.tee 2
                            i32.const 13
                            i32.shr_u
                            local.get 2
                            i32.xor
                            i32.const -1028477387
                            i32.mul
                            local.tee 2
                            i32.const 16
                            i32.shr_u
                            local.get 2
                            i32.xor
                            local.tee 2
                            local.get 2
                            i32.const 1
                            i32.le_u
                            select
                            local.tee 6
                            local.get 0
                            i32.load offset=32
                            local.tee 8
                            i32.const 1
                            i32.sub
                            i32.and
                            local.set 3
                            local.get 0
                            i32.load offset=36
                            local.set 2
                            loop  ;; label = @13
                              local.get 2
                              local.get 3
                              i32.const 12
                              i32.mul
                              i32.add
                              local.tee 9
                              i32.load
                              local.get 6
                              i32.eq
                              if  ;; label = @14
                                local.get 9
                                i32.load offset=4
                                local.get 11
                                i32.eq
                                br_if 3 (;@11;)
                              end
                              local.get 3
                              local.get 8
                              i32.const 0
                              local.get 3
                              i32.const 0
                              i32.le_s
                              select
                              i32.add
                              i32.const 1
                              i32.sub
                              local.set 3
                              br 0 (;@13;)
                            end
                            unreachable
                          end
                          local.get 4
                          i32.const 108
                          i32.store offset=36
                          local.get 4
                          i32.const 44163
                          i32.store offset=32
                          i32.const 123044
                          local.get 4
                          i32.const 32
                          i32.add
                          call $fn_231
                          unreachable
                        end
                        local.get 9
                        i32.load offset=8
                        local.set 3
                      end
                      local.get 4
                      i32.const 52
                      i32.add
                      local.get 4
                      i32.const -64
                      i32.sub
                      call $fn_1363
                      local.get 3
                      i32.store
                    end
                    local.get 10
                    i32.const 1
                    i32.add
                    local.tee 10
                    local.get 12
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 4
                  i32.load offset=52
                  i32.const 0
                  i32.le_s
                  br_if 2 (;@5;)
                  local.get 0
                  i32.load offset=4
                  local.get 4
                  local.get 14
                  i32.store offset=64
                  local.get 4
                  i32.const -64
                  i32.sub
                  call $fn_3888
                  local.set 7
                  local.get 0
                  i32.load offset=40
                  local.set 13
                  local.get 1
                  i32.load offset=40
                  local.set 15
                  local.get 7
                  i32.load offset=4
                  local.tee 10
                  i32.const 0
                  i32.gt_s
                  if  ;; label = @8
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 4
                        i32.load offset=52
                        local.get 7
                        i32.load
                        local.get 16
                        i32.const 12
                        i32.mul
                        i32.add
                        local.tee 19
                        i32.load
                        i32.ne
                        br_if 0 (;@10;)
                        block  ;; label = @11
                          local.get 4
                          i32.load offset=56
                          local.tee 17
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          i32.const 0
                          local.set 3
                          local.get 4
                          i32.load offset=60
                          local.set 5
                          loop  ;; label = @12
                            local.get 5
                            local.get 3
                            i32.const 12
                            i32.mul
                            i32.add
                            i32.load
                            i32.eqz
                            if  ;; label = @13
                              local.get 3
                              i32.const 1
                              i32.add
                              local.tee 3
                              local.get 17
                              i32.ne
                              br_if 1 (;@12;)
                              br 2 (;@11;)
                            end
                          end
                          local.get 3
                          local.get 17
                          i32.ge_s
                          br_if 0 (;@11;)
                          loop  ;; label = @12
                            local.get 19
                            i32.load offset=4
                            local.tee 18
                            i32.const 0
                            i32.le_s
                            br_if 2 (;@10;)
                            local.get 5
                            local.get 3
                            i32.const 12
                            i32.mul
                            i32.add
                            local.tee 2
                            i32.const 1
                            local.get 2
                            i32.load offset=4
                            local.tee 10
                            i32.const 16
                            i32.shr_u
                            local.get 10
                            i32.xor
                            i32.const -2048144789
                            i32.mul
                            local.tee 2
                            i32.const 13
                            i32.shr_u
                            local.get 2
                            i32.xor
                            i32.const -1028477387
                            i32.mul
                            local.tee 2
                            i32.const 16
                            i32.shr_u
                            local.get 2
                            i32.xor
                            local.tee 2
                            local.get 2
                            i32.const 1
                            i32.le_u
                            select
                            local.tee 12
                            local.get 18
                            i32.const 1
                            i32.sub
                            i32.and
                            local.set 5
                            local.get 19
                            i32.load offset=8
                            local.set 6
                            i32.const 0
                            local.set 8
                            loop  ;; label = @13
                              local.get 6
                              local.get 5
                              i32.const 12
                              i32.mul
                              i32.add
                              local.tee 11
                              i32.load
                              local.tee 2
                              i32.eqz
                              br_if 3 (;@10;)
                              block  ;; label = @14
                                local.get 2
                                local.get 12
                                i32.eq
                                if  ;; label = @15
                                  local.get 11
                                  i32.load offset=4
                                  local.get 10
                                  i32.eq
                                  br_if 1 (;@14;)
                                end
                                local.get 5
                                local.get 18
                                i32.const 0
                                local.get 5
                                i32.const 0
                                i32.le_s
                                select
                                i32.add
                                i32.const 1
                                i32.sub
                                local.set 5
                                local.get 8
                                i32.const 1
                                i32.add
                                local.tee 8
                                local.get 18
                                i32.ne
                                br_if 1 (;@13;)
                                br 4 (;@10;)
                              end
                            end
                            i32.load offset=8
                            local.get 11
                            i32.load offset=8
                            call $fn_1370
                            i32.eqz
                            br_if 2 (;@10;)
                            local.get 4
                            i32.load offset=56
                            local.tee 8
                            local.get 3
                            i32.const 1
                            i32.add
                            local.tee 2
                            local.get 2
                            local.get 8
                            i32.lt_s
                            select
                            local.tee 2
                            i32.const 1
                            i32.sub
                            local.set 6
                            local.get 4
                            i32.load offset=60
                            local.set 5
                            loop  ;; label = @13
                              block  ;; label = @14
                                local.get 3
                                local.get 6
                                i32.eq
                                if  ;; label = @15
                                  local.get 2
                                  local.set 3
                                  br 1 (;@14;)
                                end
                                local.get 5
                                local.get 3
                                i32.const 1
                                i32.add
                                local.tee 3
                                i32.const 12
                                i32.mul
                                i32.add
                                i32.load
                                i32.eqz
                                br_if 1 (;@13;)
                              end
                            end
                            local.get 3
                            local.get 8
                            local.get 3
                            local.get 8
                            i32.lt_s
                            select
                            local.tee 3
                            local.get 17
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        block (result i32)  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load offset=8
                              local.tee 9
                              i32.load offset=4
                              local.tee 10
                              i32.const 0
                              i32.le_s
                              br_if 0 (;@13;)
                              i32.const 1
                              local.get 15
                              i32.const 16
                              i32.shr_u
                              local.get 15
                              i32.xor
                              i32.const -2048144789
                              i32.mul
                              local.tee 2
                              i32.const 13
                              i32.shr_u
                              local.get 2
                              i32.xor
                              i32.const -1028477387
                              i32.mul
                              local.tee 3
                              local.get 3
                              local.get 13
                              i32.const 16
                              i32.shr_u
                              local.get 13
                              i32.xor
                              i32.const -2048144789
                              i32.mul
                              local.tee 2
                              i32.const 13
                              i32.shr_u
                              local.get 2
                              i32.xor
                              i32.const -1028477387
                              i32.mul
                              local.tee 2
                              i32.xor
                              i32.const 16
                              i32.shr_u
                              i32.xor
                              local.get 2
                              i32.xor
                              local.tee 2
                              local.get 2
                              i32.const 1
                              i32.le_u
                              select
                              local.tee 12
                              local.get 10
                              i32.const 1
                              i32.sub
                              i32.and
                              local.set 3
                              local.get 9
                              i32.load offset=8
                              local.set 6
                              i32.const 0
                              local.set 5
                              loop  ;; label = @14
                                local.get 6
                                local.get 3
                                i32.const 4
                                i32.shl
                                i32.add
                                local.tee 11
                                i32.load
                                local.tee 2
                                i32.eqz
                                br_if 1 (;@13;)
                                block  ;; label = @15
                                  local.get 2
                                  local.get 12
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 15
                                  local.get 11
                                  i32.load offset=4
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 13
                                  local.get 11
                                  i32.load offset=8
                                  i32.eq
                                  br_if 3 (;@12;)
                                end
                                local.get 3
                                local.get 10
                                i32.const 0
                                local.get 3
                                i32.const 0
                                i32.le_s
                                select
                                i32.add
                                i32.const 1
                                i32.sub
                                local.set 3
                                local.get 5
                                i32.const 1
                                i32.add
                                local.tee 5
                                local.get 10
                                i32.ne
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 4
                            i32.const 0
                            i32.store offset=72
                            local.get 4
                            i32.const 0
                            i32.store offset=8
                            local.get 4
                            local.get 15
                            i64.extend_i32_u
                            local.get 13
                            i64.extend_i32_u
                            i64.const 32
                            i64.shl
                            i64.or
                            local.tee 20
                            i64.store offset=64
                            local.get 4
                            local.get 20
                            i64.store
                            local.get 9
                            local.get 4
                            call $fn_3887
                            br 1 (;@11;)
                          end
                          local.get 11
                          i32.const 4
                          i32.add
                        end
                        local.get 16
                        i32.store offset=8
                        i32.const 0
                        local.set 13
                        local.get 0
                        local.get 1
                        call $fn_585
                        local.set 8
                        br 6 (;@4;)
                      end
                      local.get 16
                      i32.const 1
                      i32.add
                      local.tee 16
                      local.get 7
                      i32.load offset=4
                      local.tee 10
                      i32.lt_s
                      br_if 0 (;@9;)
                    end
                  end
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 0
                        i32.load offset=8
                        local.tee 9
                        i32.load offset=4
                        local.tee 11
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        i32.const 1
                        local.get 15
                        i32.const 16
                        i32.shr_u
                        local.get 15
                        i32.xor
                        i32.const -2048144789
                        i32.mul
                        local.tee 2
                        i32.const 13
                        i32.shr_u
                        local.get 2
                        i32.xor
                        i32.const -1028477387
                        i32.mul
                        local.tee 3
                        local.get 3
                        local.get 13
                        i32.const 16
                        i32.shr_u
                        local.get 13
                        i32.xor
                        i32.const -2048144789
                        i32.mul
                        local.tee 2
                        i32.const 13
                        i32.shr_u
                        local.get 2
                        i32.xor
                        i32.const -1028477387
                        i32.mul
                        local.tee 2
                        i32.xor
                        i32.const 16
                        i32.shr_u
                        i32.xor
                        local.get 2
                        i32.xor
                        local.tee 2
                        local.get 2
                        i32.const 1
                        i32.le_u
                        select
                        local.tee 12
                        local.get 11
                        i32.const 1
                        i32.sub
                        i32.and
                        local.set 3
                        local.get 9
                        i32.load offset=8
                        local.set 6
                        i32.const 0
                        local.set 5
                        loop  ;; label = @11
                          local.get 6
                          local.get 3
                          i32.const 4
                          i32.shl
                          i32.add
                          local.tee 8
                          i32.load
                          local.tee 2
                          i32.eqz
                          br_if 1 (;@10;)
                          block  ;; label = @12
                            local.get 2
                            local.get 12
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 15
                            local.get 8
                            i32.load offset=4
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 13
                            local.get 8
                            i32.load offset=8
                            i32.eq
                            br_if 3 (;@9;)
                          end
                          local.get 3
                          local.get 11
                          i32.const 0
                          local.get 3
                          i32.const 0
                          i32.le_s
                          select
                          i32.add
                          i32.const 1
                          i32.sub
                          local.set 3
                          local.get 5
                          i32.const 1
                          i32.add
                          local.tee 5
                          local.get 11
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 4
                      i32.const 0
                      i32.store offset=72
                      local.get 4
                      i32.const 0
                      i32.store offset=24
                      local.get 4
                      local.get 15
                      i64.extend_i32_u
                      local.get 13
                      i64.extend_i32_u
                      i64.const 32
                      i64.shl
                      i64.or
                      local.tee 20
                      i64.store offset=64
                      local.get 4
                      local.get 20
                      i64.store offset=16
                      local.get 9
                      local.get 4
                      i32.const 16
                      i32.add
                      call $fn_3887
                      br 1 (;@8;)
                    end
                    local.get 8
                    i32.const 4
                    i32.add
                  end
                  local.get 10
                  i32.store offset=8
                  local.get 4
                  i32.const 52
                  i32.add
                  local.set 3
                  global.get 0
                  i32.const 32
                  i32.sub
                  local.tee 6
                  global.set 0
                  block  ;; label = @8
                    local.get 7
                    i32.load offset=4
                    local.tee 2
                    local.get 7
                    i32.load offset=8
                    i32.const 1
                    i32.shr_u
                    i32.lt_s
                    if  ;; label = @9
                      local.get 7
                      i32.load
                      local.get 2
                      i32.const 12
                      i32.mul
                      i32.add
                      local.tee 2
                      i32.const 0
                      i32.store offset=8
                      local.get 2
                      i64.const 0
                      i64.store align=4
                      local.get 2
                      local.get 3
                      call $fn_3886
                      br 1 (;@8;)
                    end
                    local.get 2
                    i32.const 357913941
                    i32.ge_u
                    if  ;; label = @9
                      call $fn_230
                      local.get 7
                      i32.load offset=4
                      local.set 2
                    end
                    local.get 6
                    i64.const 357913941
                    i64.store offset=24
                    local.get 6
                    i32.const 12
                    i32.store offset=16
                    local.get 6
                    i32.const 8
                    i32.add
                    local.get 6
                    i32.const 16
                    i32.add
                    local.get 2
                    i32.const 1
                    i32.add
                    f64.const 0x1.8p+0 (;=1.5;)
                    call $fn_220
                    local.get 6
                    i32.load offset=8
                    local.get 7
                    i32.load offset=4
                    i32.const 12
                    i32.mul
                    i32.add
                    local.tee 2
                    i32.const 0
                    i32.store offset=8
                    local.get 2
                    i64.const 0
                    i64.store align=4
                    local.get 2
                    local.get 3
                    call $fn_3886
                    local.get 7
                    local.get 6
                    i64.load offset=8
                    local.tee 20
                    i32.wrap_i64
                    local.tee 2
                    call $fn_2825
                    local.get 7
                    i32.load8_u offset=8
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 7
                      i32.load
                      call $free_if_nonzero_208
                    end
                    local.get 7
                    local.get 2
                    i32.store
                    local.get 7
                    local.get 20
                    i64.const 32
                    i64.shr_u
                    i32.wrap_i64
                    i32.const 12
                    i32.div_u
                    i32.const 1
                    i32.shl
                    i32.const 1
                    i32.or
                    i32.store offset=8
                  end
                  local.get 7
                  local.get 7
                  i32.load offset=4
                  i32.const 1
                  i32.add
                  i32.store offset=4
                  local.get 6
                  i32.const 32
                  i32.add
                  global.set 0
                  local.get 0
                  i32.load offset=28
                  local.set 2
                  local.get 0
                  local.get 4
                  i32.load offset=52
                  i32.store offset=28
                  local.get 4
                  local.get 2
                  i32.store offset=52
                  local.get 0
                  i32.load offset=32
                  local.set 2
                  local.get 0
                  local.get 4
                  i32.load offset=56
                  i32.store offset=32
                  local.get 4
                  local.get 2
                  i32.store offset=56
                  local.get 0
                  i32.load offset=36
                  local.set 2
                  local.get 0
                  local.get 4
                  i32.load offset=60
                  i32.store offset=36
                  local.get 4
                  local.get 2
                  i32.store offset=60
                  local.get 0
                  i32.load offset=40
                  local.set 2
                  local.get 0
                  local.get 10
                  i32.store offset=40
                  local.get 0
                  local.get 14
                  i32.load offset=24
                  local.get 0
                  i32.load
                  i32.load offset=16
                  call_indirect (type 3)
                  drop
                  local.get 0
                  local.get 2
                  i32.store offset=40
                  local.get 0
                  i32.load offset=28
                  local.set 2
                  local.get 0
                  local.get 4
                  i32.load offset=52
                  i32.store offset=28
                  local.get 4
                  local.get 2
                  i32.store offset=52
                  local.get 0
                  i32.load offset=32
                  local.set 2
                  local.get 0
                  local.get 4
                  i32.load offset=56
                  i32.store offset=32
                  local.get 4
                  local.get 2
                  i32.store offset=56
                  local.get 0
                  i32.load offset=36
                  local.set 7
                  local.get 0
                  local.get 4
                  i32.load offset=60
                  i32.store offset=36
                  i32.const 1
                  local.set 13
                  br 4 (;@3;)
                end
                call $fn_237
                unreachable
              end
              unreachable
            end
            i32.const 1
            local.get 14
            i32.const 16
            i32.shr_u
            local.get 14
            i32.xor
            i32.const -2048144789
            i32.mul
            local.tee 2
            i32.const 13
            i32.shr_u
            local.get 2
            i32.xor
            i32.const -1028477387
            i32.mul
            local.tee 2
            i32.const 16
            i32.shr_u
            local.get 2
            i32.xor
            local.tee 2
            local.get 2
            i32.const 1
            i32.le_u
            select
            local.set 9
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=20
                local.tee 3
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 3
                i32.const 1
                i32.sub
                local.get 9
                i32.and
                local.set 5
                local.get 0
                i32.load offset=24
                local.set 6
                loop  ;; label = @7
                  local.get 6
                  local.get 5
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 2
                  i32.load
                  local.tee 8
                  i32.eqz
                  br_if 1 (;@6;)
                  block  ;; label = @8
                    local.get 8
                    local.get 9
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load offset=4
                    local.get 14
                    i32.ne
                    br_if 0 (;@8;)
                    i32.const 1
                    local.set 13
                    br 3 (;@5;)
                  end
                  local.get 5
                  local.get 3
                  i32.const 0
                  local.get 5
                  i32.const 0
                  i32.le_s
                  select
                  i32.add
                  i32.const 1
                  i32.sub
                  local.set 5
                  local.get 7
                  i32.const 1
                  i32.add
                  local.tee 7
                  local.get 3
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              i32.const 1
              local.set 13
              local.get 3
              i32.const 3
              i32.mul
              local.get 0
              i32.const 16
              i32.add
              local.tee 6
              i32.load
              i32.const 2
              i32.shl
              i32.le_s
              if  ;; label = @6
                local.get 6
                i32.const 4
                local.get 3
                i32.const 1
                i32.shl
                local.get 3
                i32.const 0
                i32.le_s
                select
                call $fn_2060
                local.get 0
                i32.load offset=20
                local.set 3
              end
              block  ;; label = @6
                local.get 3
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 3
                i32.const 1
                i32.sub
                local.get 9
                i32.and
                local.set 5
                local.get 0
                i32.load offset=24
                local.set 2
                i32.const 0
                local.set 7
                loop  ;; label = @7
                  local.get 2
                  local.get 5
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 12
                  i32.load
                  local.tee 8
                  i32.eqz
                  if  ;; label = @8
                    local.get 12
                    local.get 9
                    i32.store
                    local.get 12
                    local.get 14
                    i32.store offset=4
                    local.get 6
                    local.get 6
                    i32.load
                    i32.const 1
                    i32.add
                    i32.store
                    br 2 (;@6;)
                  end
                  block  ;; label = @8
                    local.get 8
                    local.get 9
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 12
                    i32.load offset=4
                    local.get 14
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 12
                    local.get 9
                    i32.store
                    br 2 (;@6;)
                  end
                  local.get 5
                  local.get 3
                  i32.const 0
                  local.get 5
                  i32.const 0
                  i32.le_s
                  select
                  i32.add
                  i32.const 1
                  i32.sub
                  local.set 5
                  local.get 7
                  i32.const 1
                  i32.add
                  local.tee 7
                  local.get 3
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              local.get 14
              i32.load offset=24
              local.get 0
              i32.load
              i32.load offset=16
              call_indirect (type 3)
              drop
            end
          end
          local.get 4
          i32.load offset=60
          local.set 7
        end
        local.get 4
        i32.const 0
        i32.store offset=60
        local.get 7
        if  ;; label = @3
          block  ;; label = @4
            local.get 7
            i32.const 4
            i32.sub
            local.tee 16
            i32.load
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            local.get 2
            i32.const 12
            i32.mul
            local.tee 2
            i32.add
            local.set 3
            local.get 2
            i32.const 12
            i32.sub
            local.tee 6
            i32.const 12
            i32.div_u
            local.set 2
            local.get 6
            i32.const 36
            i32.ge_u
            if  ;; label = @5
              local.get 3
              i32.const 48
              i32.sub
              local.set 17
              local.get 3
              i32.const 36
              i32.sub
              local.set 18
              local.get 3
              i32.const 24
              i32.sub
              local.set 19
              local.get 3
              i32.const 12
              i32.sub
              local.set 10
              local.get 3
              local.get 2
              i32.const 1
              i32.add
              local.tee 11
              i32.const 1073741820
              i32.and
              local.tee 15
              i32.const -12
              i32.mul
              i32.add
              local.set 3
              i32.const 0
              local.set 5
              loop  ;; label = @6
                local.get 17
                local.get 5
                i32.const -12
                i32.mul
                local.tee 2
                i32.add
                local.tee 9
                local.get 2
                local.get 18
                i32.add
                local.tee 12
                local.get 2
                local.get 19
                i32.add
                local.tee 6
                local.get 2
                local.get 10
                i32.add
                local.tee 2
                v128.load32_zero
                v128.load32_lane 1
                v128.load32_lane 2
                v128.load32_lane 3
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                i32x4.ne
                local.tee 21
                i32x4.extract_lane 0
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 2
                  i32.const 0
                  i32.store
                end
                local.get 21
                i32x4.extract_lane 1
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 6
                  i32.const 0
                  i32.store
                end
                local.get 21
                i32x4.extract_lane 2
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 12
                  i32.const 0
                  i32.store
                end
                local.get 21
                i32x4.extract_lane 3
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 9
                  i32.const 0
                  i32.store
                end
                local.get 5
                i32.const 4
                i32.add
                local.tee 5
                local.get 15
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 11
              local.get 15
              i32.eq
              br_if 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 3
              i32.const 12
              i32.sub
              local.tee 3
              i32.load
              if  ;; label = @6
                local.get 3
                i32.const 0
                i32.store
              end
              local.get 3
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 16
          call $free
        end
        local.get 13
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 1
      call $fn_585
      local.set 8
    end
    local.get 4
    i32.const 80
    i32.add
    global.set 0
    local.get 8
    i32.const 1
    i32.and)
  ;; Function 6612
  ;; Public source: SkSL::Analysis::FindFunctionsToSpecialize(SkSL::Program const&, SkSL::Analysis::SpecializationInfo*, std::__2::function<bool (SkSL::Variable const&)> const&)::Searcher::~Searcher() | match: likely
  ;; Initial table slot: 6997
  (func $fn_6612 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=36
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=36
    local.get 0
    i32.const 1836948
    i32.store
    local.get 4
    if  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 4
        i32.sub
        local.tee 6
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 1
        i32.const 12
        i32.mul
        local.tee 2
        i32.add
        local.set 1
        local.get 2
        i32.const 12
        i32.sub
        local.tee 2
        i32.const 12
        i32.div_u
        local.set 3
        local.get 2
        i32.const 36
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 48
          i32.sub
          local.set 7
          local.get 1
          i32.const 36
          i32.sub
          local.set 8
          local.get 1
          i32.const 24
          i32.sub
          local.set 9
          local.get 1
          i32.const 12
          i32.sub
          local.set 10
          local.get 1
          local.get 3
          i32.const 1
          i32.add
          local.tee 11
          i32.const 1073741820
          i32.and
          local.tee 5
          i32.const -12
          i32.mul
          i32.add
          local.set 1
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 7
            local.get 2
            i32.const -12
            i32.mul
            local.tee 3
            i32.add
            local.tee 12
            local.get 3
            local.get 8
            i32.add
            local.tee 13
            local.get 3
            local.get 9
            i32.add
            local.tee 14
            local.get 3
            local.get 10
            i32.add
            local.tee 3
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 15
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 14
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 12
              i32.const 0
              i32.store
            end
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 11
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 1
          i32.const 12
          i32.sub
          local.tee 1
          i32.load
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 1
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      call $free
    end
    local.get 0
    i32.load offset=24
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 4
    if  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 4
        i32.sub
        local.tee 6
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.set 1
        local.get 2
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 2
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 32
          i32.sub
          local.set 7
          local.get 1
          i32.const 24
          i32.sub
          local.set 8
          local.get 1
          i32.const 16
          i32.sub
          local.set 9
          local.get 1
          i32.const 8
          i32.sub
          local.set 10
          local.get 1
          local.get 2
          i32.const 1
          i32.add
          local.tee 11
          i32.const 1073741820
          i32.and
          local.tee 5
          i32.const 3
          i32.shl
          i32.sub
          local.set 1
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 7
            local.get 2
            i32.const 3
            i32.shl
            local.tee 3
            i32.sub
            local.tee 12
            local.get 8
            local.get 3
            i32.sub
            local.tee 13
            local.get 9
            local.get 3
            i32.sub
            local.tee 14
            local.get 10
            local.get 3
            i32.sub
            local.tee 3
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 15
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 14
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 12
              i32.const 0
              i32.store
            end
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 11
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 1
          i32.const 8
          i32.sub
          local.tee 1
          i32.load
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 1
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      call $free
    end
    local.get 0
    call $free)
  ;; Function 6613
  ;; Public source: SkSL::Analysis::FindFunctionsToSpecialize(SkSL::Program const&, SkSL::Analysis::SpecializationInfo*, std::__2::function<bool (SkSL::Variable const&)> const&)::Searcher::~Searcher() | src/sksl/analysis/SkSLSpecialization.cpp | match: exact
  ;; Initial table slot: 6996
  (func $fn_6613 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=36
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=36
    local.get 0
    i32.const 1836948
    i32.store
    local.get 4
    if  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 4
        i32.sub
        local.tee 6
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 1
        i32.const 12
        i32.mul
        local.tee 2
        i32.add
        local.set 1
        local.get 2
        i32.const 12
        i32.sub
        local.tee 2
        i32.const 12
        i32.div_u
        local.set 3
        local.get 2
        i32.const 36
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 48
          i32.sub
          local.set 7
          local.get 1
          i32.const 36
          i32.sub
          local.set 8
          local.get 1
          i32.const 24
          i32.sub
          local.set 9
          local.get 1
          i32.const 12
          i32.sub
          local.set 10
          local.get 1
          local.get 3
          i32.const 1
          i32.add
          local.tee 11
          i32.const 1073741820
          i32.and
          local.tee 5
          i32.const -12
          i32.mul
          i32.add
          local.set 1
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 7
            local.get 2
            i32.const -12
            i32.mul
            local.tee 3
            i32.add
            local.tee 12
            local.get 3
            local.get 8
            i32.add
            local.tee 13
            local.get 3
            local.get 9
            i32.add
            local.tee 14
            local.get 3
            local.get 10
            i32.add
            local.tee 3
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 15
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 14
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 12
              i32.const 0
              i32.store
            end
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 11
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 1
          i32.const 12
          i32.sub
          local.tee 1
          i32.load
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 1
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      call $free
    end
    local.get 0
    i32.load offset=24
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 4
    if  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 4
        i32.sub
        local.tee 6
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.set 1
        local.get 2
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 2
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 32
          i32.sub
          local.set 7
          local.get 1
          i32.const 24
          i32.sub
          local.set 8
          local.get 1
          i32.const 16
          i32.sub
          local.set 9
          local.get 1
          i32.const 8
          i32.sub
          local.set 10
          local.get 1
          local.get 2
          i32.const 1
          i32.add
          local.tee 11
          i32.const 1073741820
          i32.and
          local.tee 5
          i32.const 3
          i32.shl
          i32.sub
          local.set 1
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 7
            local.get 2
            i32.const 3
            i32.shl
            local.tee 3
            i32.sub
            local.tee 12
            local.get 8
            local.get 3
            i32.sub
            local.tee 13
            local.get 9
            local.get 3
            i32.sub
            local.tee 14
            local.get 10
            local.get 3
            i32.sub
            local.tee 3
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 15
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 14
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 12
              i32.const 0
              i32.store
            end
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 11
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 1
          i32.const 8
          i32.sub
          local.tee 1
          i32.load
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 1
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      call $free
    end
    local.get 0)
  ;; Function 6614
  ;; Public source: portable::copy_2_slots_unmasked(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 545
  (func $fn_6614 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    i32.add
    local.tee 13
    local.get 3
    local.get 12
    i32.load offset=4
    i32.add
    local.tee 12
    v128.load
    v128.store
    local.get 13
    local.get 12
    v128.load offset=16
    v128.store offset=16
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6615
  ;; Public source: portable::copy_slot_unmasked(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 544
  (func $fn_6615 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    i32.add
    local.get 3
    local.get 12
    i32.load offset=4
    i32.add
    v128.load
    v128.store
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6616
  ;; Public source: std::__2::__function::__func<GrGLSLProgramBuilder::emitTextureSamplersForFPs(GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&, int*)::$_0, std::__2::allocator<GrGLSLProgramBuilder::emitTextureSamplersForFPs(GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&, int*)::$_0>, void (GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&)>::operator()(GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&) | src/gpu/ganesh/glsl/GrGLSLProgramBuilder.cpp | match: likely
  ;; Initial table slot: 6994
  (func $fn_6616 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=8
    local.set 4
    local.get 1
    i32.const 0
    local.get 1
    i32.load offset=4
    i32.const 45
    i32.eq
    select
    local.tee 1
    if  ;; label = @1
      local.get 3
      local.get 0
      i32.load offset=4
      i32.load
      i32.load
      i32.store offset=16
      local.get 3
      i32.const 28
      i32.add
      i32.const 67073
      local.get 3
      i32.const 16
      i32.add
      call $fn_373
      local.get 0
      i32.load offset=4
      i32.load
      local.tee 5
      local.get 5
      i32.load
      i32.const 1
      i32.add
      i32.store
      local.get 3
      local.get 1
      v128.load offset=56 align=4
      v128.store offset=32 align=8
      local.get 1
      i32.load offset=44
      local.set 5
      local.get 3
      local.get 1
      i32.load16_u offset=52
      i32.store16 offset=26
      local.get 3
      i32.load offset=28
      local.set 6
      local.get 4
      local.get 4
      i32.load offset=704
      i32.const 1
      i32.add
      i32.store offset=704
      local.get 4
      local.get 4
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.set 1
      local.get 4
      local.get 4
      i32.load
      i32.load offset=8
      call_indirect (type 1)
      i32.load offset=12
      local.set 4
      local.get 1
      i32.load
      i32.load offset=44
      local.set 7
      local.get 3
      local.get 3
      v128.load offset=32 align=8
      v128.store align=8
      block  ;; label = @2
        local.get 1
        local.get 5
        i32.const 16
        i32.add
        local.get 3
        local.get 3
        i32.const 26
        i32.add
        local.get 6
        i32.const 8
        i32.add
        local.get 4
        local.get 7
        call_indirect (type 12)
        local.tee 1
        i32.const -1
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.load offset=12
          i32.const 0
          i32.store8
          br 1 (;@2;)
        end
        local.get 2
        local.get 1
        i32.store offset=36
      end
      local.get 3
      i32.const 28
      i32.add
      call $fn_209
      drop
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 6617
  ;; Initial table slot: 6991
  (func $fn_6617 (type 2) (param i32 i32)
    local.get 1
    i32.const 1836876
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1
    local.get 0
    i32.load offset=12
    i32.store offset=12)
  ;; Function 6618
  ;; Initial table slot: 6990
  (func $fn_6618 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 16
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1836876
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1
    local.get 0
    i32.load offset=12
    i32.store offset=12
    local.get 1)
  ;; Function 6619
  ;; Public source: portable::swizzle_copy_to_indirect_masked(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 543
  (func $fn_6619 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128)
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.const 20
    i32.add
    local.set 13
    local.get 12
    i32.load offset=4
    local.tee 14
    local.get 12
    i32.load offset=16
    i32.const 4
    i32.shl
    i32.add
    local.set 15
    local.get 7
    v128.not
    local.set 25
    local.get 12
    i32.load
    local.set 16
    local.get 12
    i32.load offset=8
    v128.load
    local.get 12
    v128.load32_splat offset=12
    i32x4.min_u
    i32.const 2
    i32x4.shl
    v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
    v128.or
    local.tee 24
    i32x4.extract_lane 1
    i32.const 2
    i32.shl
    local.set 17
    local.get 24
    i32x4.extract_lane 0
    i32.const 2
    i32.shl
    local.set 18
    local.get 24
    i32x4.extract_lane 2
    i32.const 2
    i32.shl
    local.set 19
    local.get 24
    i32x4.extract_lane 3
    i32.const 2
    i32.shl
    local.set 20
    loop  ;; label = @1
      local.get 16
      local.get 13
      i32.load16_u
      i32.add
      local.tee 12
      local.get 18
      i32.add
      local.tee 21
      local.get 12
      local.get 20
      i32.add
      local.tee 22
      local.get 12
      local.get 19
      i32.add
      local.tee 23
      local.get 12
      local.get 17
      i32.add
      local.tee 12
      local.get 21
      v128.load32_zero
      v128.load32_lane 1
      v128.load32_lane 2
      v128.load32_lane 3
      local.get 25
      v128.and
      local.get 14
      v128.load
      local.get 7
      v128.and
      v128.or
      local.tee 24
      v128.store32_lane 0
      local.get 12
      local.get 24
      v128.store32_lane 1
      local.get 23
      local.get 24
      v128.store32_lane 2
      local.get 22
      local.get 24
      v128.store32_lane 3
      local.get 13
      i32.const 2
      i32.add
      local.set 13
      local.get 14
      i32.const 16
      i32.add
      local.tee 14
      local.get 15
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6620
  ;; Public source: PDLCDXferProcessor::makeProgramImpl() const::Impl::onSetData(GrGLSLProgramDataManager const&, GrXferProcessor const&) | src/gpu/ganesh/effects/GrPorterDuffXferProcessor.cpp | match: exact
  ;; Initial table slot: 6984
  (func $fn_6620 (type 4) (param i32 i32 i32)
    (local f32)
    local.get 2
    f32.load offset=32
    local.tee 3
    local.get 0
    f32.load offset=8
    f32.ne
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=4
      local.get 3
      local.get 1
      i32.load
      i32.load offset=16
      call_indirect (type 34)
      local.get 0
      local.get 3
      f32.store offset=8
    end)
  ;; Function 6621
  ;; Public source: PDLCDXferProcessor::makeProgramImpl() const::Impl::emitOutputsForBlendState(GrXferProcessor::ProgramImpl::EmitArgs const&) | src/gpu/ganesh/effects/GrPorterDuffXferProcessor.cpp | match: exact
  ;; Initial table slot: 6983
  (func $fn_6621 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 1
    i32.load offset=4
    local.tee 0
    i32.const 0
    i32.const 2
    i32.const 20
    i32.const 70012
    i32.const 1
    i32.const 0
    local.get 2
    i32.const 12
    i32.add
    local.get 0
    i32.load
    i32.load offset=52
    call_indirect (type 15)
    i32.store offset=4
    local.get 1
    i32.load
    local.tee 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 3
    local.get 1
    i32.load offset=20
    local.set 4
    local.get 2
    local.get 1
    i32.load offset=24
    i32.store
    local.get 2
    local.get 2
    i32.load offset=12
    i32.store offset=4
    local.get 2
    local.get 4
    i32.store offset=8
    local.get 0
    local.get 3
    i32.add
    i32.const 84207
    local.get 2
    call $fn_213
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6622
  ;; Public source: GrXferProcessor::ProgramImpl::emitOutputsForBlendState(GrXferProcessor::ProgramImpl::EmitArgs const&) | src/gpu/ganesh/GrXferProcessor.cpp (shared by several files) | match: likely
  ;; Initial table slot: 6979
  (func $fn_6622 (type 2) (param i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 356
    i32.store offset=4
    local.get 0
    i32.const 56517
    i32.store
    i32.const 125401
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 6623
  ;; Public source: GrXferProcessor::ProgramImpl::emitBlendCodeForDstRead(GrGLSLXPFragmentBuilder*, GrGLSLUniformHandler*, char const*, char const*, char const*, char const*, char const*, GrXferProcessor const&) | src/gpu/ganesh/GrXferProcessor.cpp (shared by several files) | match: likely
  ;; Initial table slot: 6976
  (func $fn_6623 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 372
    i32.store offset=4
    local.get 0
    i32.const 56517
    i32.store
    i32.const 125485
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 6624
  ;; Public source: PorterDuffXferProcessor::makeProgramImpl() const::Impl::emitOutputsForBlendState(GrXferProcessor::ProgramImpl::EmitArgs const&) | src/gpu/ganesh/effects/GrPorterDuffXferProcessor.cpp | match: exact
  ;; Initial table slot: 6975
  (func $fn_6624 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 1
    i32.load
    local.tee 2
    local.get 1
    i32.load offset=12
    local.tee 3
    i32.load offset=16
    local.tee 0
    i32.const 240
    i32.and
    if (result i32)  ;; label = @1
      local.get 2
      local.get 0
      i32.const 4
      i32.shr_u
      i32.const 15
      i32.and
      local.get 1
      i32.load offset=28
      local.get 1
      i32.load offset=16
      local.get 1
      i32.load offset=20
      call $fn_3898
      local.get 3
      i32.load offset=16
    else
      local.get 0
    end
    i32.const 15
    i32.and
    local.get 1
    i32.load offset=24
    local.get 1
    i32.load offset=16
    local.get 1
    i32.load offset=20
    call $fn_3898)
  ;; Function 6625
  ;; Public source: PDLCDXferProcessor::onIsEqual(GrXferProcessor const&) const | src/gpu/ganesh/effects/GrPorterDuffXferProcessor.cpp | match: exact
  ;; Initial table slot: 6959
  (func $fn_6625 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      f32.load offset=28
      local.get 1
      f32.load offset=28
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=16
      local.get 1
      f32.load offset=16
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=20
      local.get 1
      f32.load offset=20
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=24
      local.get 1
      f32.load offset=24
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=32
      local.get 1
      f32.load offset=32
      f32.ne
      br_if 0 (;@1;)
      i32.const 1
      local.set 2
    end
    local.get 2)
  ;; Function 6626
  ;; Public source: PDLCDXferProcessor::onGetBlendInfo(skgpu::BlendInfo*) const | src/gpu/ganesh/effects/GrPorterDuffXferProcessor.cpp | match: exact
  ;; Initial table slot: 6958
  (func $fn_6626 (type 2) (param i32 i32)
    local.get 1
    i32.const 778
    i32.store16 offset=1 align=1
    local.get 1
    local.get 0
    v128.load offset=16 align=4
    v128.store offset=4 align=4)
  ;; Function 6627
  ;; Public source: PDLCDXferProcessor::name() const | src/gpu/ganesh/effects/GrPorterDuffXferProcessor.cpp | match: exact
  ;; Initial table slot: 6955
  (func $fn_6627 (type 1) (param i32) (result i32)
    i32.const 79247)
  ;; Function 6628
  ;; Public source: portable::copy_to_indirect_masked(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 542
  (func $fn_6628 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 14
    i32.load offset=4
    local.tee 16
    local.get 14
    i32.load offset=16
    i32.const 4
    i32.shl
    i32.add
    local.set 17
    local.get 7
    v128.not
    local.set 13
    local.get 14
    i32.load
    local.set 15
    local.get 14
    i32.load offset=8
    v128.load
    local.get 14
    v128.load32_splat offset=12
    i32x4.min_u
    i32.const 2
    i32x4.shl
    v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
    v128.or
    local.tee 12
    i32x4.extract_lane 1
    i32.const 2
    i32.shl
    local.set 14
    local.get 12
    i32x4.extract_lane 0
    i32.const 2
    i32.shl
    local.set 18
    local.get 12
    i32x4.extract_lane 2
    i32.const 2
    i32.shl
    local.set 19
    local.get 12
    i32x4.extract_lane 3
    i32.const 2
    i32.shl
    local.set 20
    loop  ;; label = @1
      local.get 15
      local.get 18
      i32.add
      local.tee 21
      local.get 15
      local.get 20
      i32.add
      local.tee 22
      local.get 15
      local.get 19
      i32.add
      local.tee 23
      local.get 14
      local.get 15
      i32.add
      local.tee 24
      local.get 21
      v128.load32_zero
      v128.load32_lane 1
      v128.load32_lane 2
      v128.load32_lane 3
      local.get 13
      v128.and
      local.get 16
      v128.load
      local.get 7
      v128.and
      v128.or
      local.tee 12
      v128.store32_lane 0
      local.get 24
      local.get 12
      v128.store32_lane 1
      local.get 23
      local.get 12
      v128.store32_lane 2
      local.get 22
      local.get 12
      v128.store32_lane 3
      local.get 15
      i32.const 16
      i32.add
      local.set 15
      local.get 16
      i32.const 16
      i32.add
      local.tee 16
      local.get 17
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6629
  ;; Public source: ShaderPDXferProcessor::name() const | src/gpu/ganesh/effects/GrPorterDuffXferProcessor.cpp | match: exact
  ;; Initial table slot: 6970
  (func $fn_6629 (type 1) (param i32) (result i32)
    i32.const 42194)
  ;; Function 6630
  ;; Public source: PorterDuffXferProcessor::onGetBlendInfo(skgpu::BlendInfo*) const | src/gpu/ganesh/effects/GrPorterDuffXferProcessor.cpp | match: exact
  ;; Initial table slot: 6967
  (func $fn_6630 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load8_u offset=17
    i32.const 63
    i32.and
    i32.store8
    local.get 1
    local.get 0
    i32.load offset=16
    i32.const 14
    i32.shr_u
    i32.const 63
    i32.and
    i32.store8 offset=1
    local.get 1
    local.get 0
    i32.load offset=16
    i32.const 20
    i32.shr_u
    i32.const 63
    i32.and
    i32.store8 offset=2
    local.get 1
    local.get 0
    i32.load offset=16
    i32.const 26
    i32.shr_u
    i32.const 1
    i32.and
    i32.store8 offset=20)
  ;; Function 6631
  ;; Public source: PorterDuffXferProcessor::onHasSecondaryOutput() const | src/gpu/ganesh/effects/GrPorterDuffXferProcessor.cpp | match: exact
  ;; Initial table slot: 6966
  (func $fn_6631 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=16
    i32.const 240
    i32.and
    i32.const 0
    i32.ne)
  ;; Function 6632
  ;; Public source: PorterDuffXferProcessor::name() const | src/gpu/ganesh/effects/GrPorterDuffXferProcessor.cpp | match: exact
  ;; Initial table slot: 6963
  (func $fn_6632 (type 1) (param i32) (result i32)
    i32.const 57805)
  ;; Function 6633
  ;; Public source: GrPorterDuffXPFactory::analysisProperties(GrProcessorAnalysisColor const&, GrProcessorAnalysisCoverage const&, GrCaps const&, GrClampType) const | src/gpu/ganesh/effects/GrPorterDuffXferProcessor.cpp | match: exact
  ;; Initial table slot: 6961
  (func $fn_6633 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 0
      i32.const 12
      i32.eq
      local.get 4
      i32.const 0
      i32.ne
      i32.and
      block (result i32)  ;; label = @2
        local.get 2
        i32.load
        local.tee 4
        i32.const 2
        i32.ne
        if  ;; label = @3
          local.get 5
          local.get 1
          i32.load
          i32.const 2
          i32.and
          i32.const 1
          i32.shr_u
          i32.const 120
          i32.mul
          i32.const 859152
          i32.add
          local.get 4
          i32.const 0
          i32.ne
          i32.const 60
          i32.mul
          i32.add
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.store offset=12
          local.get 5
          i32.load offset=12
          local.tee 2
          i32.const 29
          i32.shr_u
          i32.const 2
          i32.and
          local.get 3
          i32.load offset=12
          i32.load8_u offset=10
          i32.const -1
          i32.xor
          local.get 2
          i32.const 240
          i32.and
          i32.const 0
          i32.ne
          i32.and
          i32.or
          br 1 (;@2;)
        end
        local.get 5
        local.get 0
        i32.const 2
        i32.shl
        i32.const 859392
        i32.add
        i32.load
        i32.store offset=12
        local.get 5
        i32.load offset=12
        local.set 2
        local.get 0
        i32.const 3
        i32.eq
        if  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load8_u
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=12
            local.tee 6
            i32.load8_u offset=10
            br_if 0 (;@4;)
            i32.const 4
            local.set 0
            local.get 6
            i32.load8_u offset=72
            i32.const 1
            i32.ne
            br_if 3 (;@1;)
          end
          i32.const 0
          local.set 0
          local.get 2
          i32.const 240
          i32.and
          i32.eqz
          br_if 2 (;@1;)
          local.get 3
          i32.load offset=12
          i32.load8_u offset=10
          br_if 2 (;@1;)
        end
        i32.const 1
      end
      i32.or
      local.set 0
    end
    local.get 0
    local.get 0
    i32.const 4
    i32.or
    local.get 2
    i32.const 603979776
    i32.and
    i32.const 603979776
    i32.eq
    select
    local.set 0
    block  ;; label = @1
      local.get 2
      i32.const 134217728
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 268435456
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 4
        br_if 1 (;@1;)
        local.get 1
        i32.load
        i32.const 2
        i32.and
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 128
      i32.or
      local.set 0
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6634
  ;; Initial table slot: 6960
  (func $fn_6634 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 2
        i32.eq
        if  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 8
            i32.const 3
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.load8_u
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.load offset=12
            local.tee 7
            i32.load8_u offset=10
            br_if 0 (;@4;)
            local.get 7
            i32.load8_u offset=72
            br_if 0 (;@4;)
            local.get 2
            f32.load offset=16
            local.tee 10
            f32.const 0x0p+0 (;=0;)
            f32.ne
            if  ;; label = @5
              f32.const 0x1p+0 (;=1;)
              local.get 10
              f32.div
              local.tee 9
              local.get 2
              f32.load offset=12
              f32.mul
              local.set 11
              local.get 9
              local.get 2
              f32.load offset=8
              f32.mul
              local.set 12
              local.get 9
              local.get 2
              f32.load offset=4
              f32.mul
              local.set 13
              local.get 10
              local.set 9
            end
            i32.const 36
            call $fn_357
            local.tee 1
            i32.const 1
            i32.store offset=8
            local.get 1
            i32.const 50
            i32.store offset=4
            local.get 1
            i32.const 0
            i32.store8 offset=12
            local.get 1
            i32.const 1
            i32.store8 offset=13
            local.get 1
            i32.const 1836372
            i32.store
            local.get 1
            local.get 9
            f32.store offset=32
            local.get 1
            i32.const 1065353216
            i32.store offset=28
            local.get 1
            local.get 11
            f32.store offset=24
            local.get 1
            local.get 12
            f32.store offset=20
            local.get 1
            local.get 13
            f32.store offset=16
            local.get 1
            i32.const 1836416
            i32.store
            local.get 0
            local.get 1
            i32.store
            br 3 (;@1;)
          end
          local.get 1
          i32.const 4
          i32.add
          local.set 7
          local.get 6
          local.get 8
          i32.const 2
          i32.shl
          i32.const 859392
          i32.add
          i32.load
          i32.store offset=12
          br 1 (;@2;)
        end
        local.get 1
        i32.const 4
        i32.add
        local.set 7
        local.get 2
        i32.load
        i32.const 2
        i32.and
        local.set 2
        block  ;; label = @3
          local.get 1
          i32.load offset=4
          local.tee 8
          i32.const 3
          i32.ne
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.ne
            local.set 1
            br 1 (;@3;)
          end
          i32.const 0
          local.set 1
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1
          local.set 1
          local.get 3
          br_if 0 (;@3;)
          local.get 4
          i32.load8_u offset=20
          i32.const 64
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.const 859276
          i32.load
          i32.store offset=12
          br 1 (;@2;)
        end
        local.get 6
        local.get 1
        i32.const 120
        i32.mul
        i32.const 859152
        i32.add
        local.get 3
        i32.const 0
        i32.ne
        i32.const 60
        i32.mul
        i32.add
        local.get 8
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.store offset=12
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.load8_u offset=12
            i32.const 240
            i32.and
            if  ;; label = @5
              local.get 4
              i32.load offset=12
              i32.load8_u offset=10
              i32.const 1
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 3
            i32.const 2
            i32.eq
            local.get 7
            i32.load
            local.tee 1
            i32.const 3
            i32.ne
            i32.and
            br_if 0 (;@4;)
            local.get 5
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            i32.const 12
            i32.ne
            br_if 1 (;@3;)
          end
          i32.const 20
          call $fn_357
          local.set 2
          local.get 7
          i32.load
          local.set 1
          local.get 2
          i32.const 1
          i32.store offset=8
          local.get 2
          i32.const 56
          i32.store offset=4
          local.get 2
          i32.const 1
          i32.store8 offset=12
          local.get 2
          local.get 3
          i32.const 2
          i32.eq
          i32.store8 offset=13
          local.get 2
          i32.const 1836372
          i32.store
          local.get 2
          local.tee 3
          i32.const 1836640
          i32.store
          br 1 (;@2;)
        end
        i32.const 20
        call $fn_357
        local.set 2
        local.get 6
        i32.load offset=12
        local.set 1
        local.get 2
        i32.const 1
        i32.store offset=8
        local.get 2
        i32.const 51
        i32.store offset=4
        local.get 2
        i32.const 0
        i32.store8 offset=12
        local.get 2
        local.get 3
        i32.const 2
        i32.eq
        i32.store8 offset=13
        local.get 2
        i32.const 1836372
        i32.store
        local.get 2
        local.tee 3
        i32.const 1836596
        i32.store
      end
      local.get 3
      local.get 1
      i32.store offset=16
      local.get 0
      local.get 3
      i32.store
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6635
  ;; Public source: PDLCDXferProcessor::makeProgramImpl() const | src/gpu/ganesh/effects/GrPorterDuffXferProcessor.cpp | match: exact
  ;; Initial table slot: 6956
  (func $fn_6635 (type 1) (param i32) (result i32)
    i32.const 12
    call $allocate_or_abort_207
    local.tee 0
    i64.const 9205357642640261119
    i64.store offset=4 align=4
    local.get 0
    i32.const 1836748
    i32.store
    local.get 0)
  ;; Function 6636
  ;; Public source: portable::copy_from_indirect_uniform_unmasked(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 541
  (func $fn_6636 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=4
    local.tee 14
    i32.load
    local.set 13
    local.get 14
    i32.load offset=8
    v128.load
    local.get 14
    v128.load32_splat offset=12
    i32x4.min_u
    local.tee 23
    i32x4.extract_lane 3
    local.set 16
    local.get 23
    i32x4.extract_lane 2
    local.set 17
    local.get 23
    i32x4.extract_lane 1
    local.set 18
    local.get 23
    i32x4.extract_lane 0
    local.set 19
    local.get 14
    i32.load offset=4
    local.set 12
    local.get 14
    i32.load offset=16
    local.tee 15
    i32.const 1
    i32.and
    if (result i32)  ;; label = @1
      local.get 13
      local.get 12
      local.get 16
      i32.const 2
      i32.shl
      i32.add
      local.get 12
      local.get 17
      i32.const 2
      i32.shl
      i32.add
      local.get 12
      local.get 18
      i32.const 2
      i32.shl
      i32.add
      local.get 12
      local.get 19
      i32.const 2
      i32.shl
      i32.add
      v128.load32_zero
      v128.load32_lane 1
      v128.load32_lane 2
      v128.load32_lane 3
      v128.store
      local.get 12
      i32.const 4
      i32.add
      local.set 12
      local.get 13
      i32.const 16
      i32.add
    else
      local.get 13
    end
    local.set 14
    local.get 15
    i32.const 268435455
    i32.and
    i32.const 1
    i32.ne
    if  ;; label = @1
      local.get 13
      local.get 15
      i32.const 4
      i32.shl
      i32.add
      local.set 15
      loop  ;; label = @2
        local.get 14
        local.get 12
        local.get 16
        i32.const 2
        i32.shl
        local.tee 13
        i32.add
        local.get 12
        local.get 17
        i32.const 2
        i32.shl
        local.tee 20
        i32.add
        local.get 12
        local.get 18
        i32.const 2
        i32.shl
        local.tee 21
        i32.add
        local.get 12
        local.get 19
        i32.const 2
        i32.shl
        local.tee 22
        i32.add
        v128.load32_zero
        v128.load32_lane 1
        v128.load32_lane 2
        v128.load32_lane 3
        v128.store
        local.get 14
        local.get 13
        local.get 12
        i32.const 4
        i32.add
        local.tee 13
        i32.add
        local.get 13
        local.get 20
        i32.add
        local.get 13
        local.get 21
        i32.add
        local.get 13
        local.get 22
        i32.add
        v128.load32_zero
        v128.load32_lane 1
        v128.load32_lane 2
        v128.load32_lane 3
        v128.store offset=16
        local.get 12
        i32.const 8
        i32.add
        local.set 12
        local.get 14
        i32.const 32
        i32.add
        local.tee 14
        local.get 15
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6637
  ;; Public source: ShaderPDXferProcessor::makeProgramImpl() const | src/gpu/ganesh/effects/GrPorterDuffXferProcessor.cpp | match: exact
  ;; Initial table slot: 6971
  (func $fn_6637 (type 1) (param i32) (result i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 0
    i32.const -1
    i32.store offset=4
    local.get 0
    i32.const 1836716
    i32.store
    local.get 0)
  ;; Function 6638
  ;; Public source: ShaderPDXferProcessor::onAddToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/effects/GrPorterDuffXferProcessor.cpp | match: exact
  ;; Initial table slot: 6972
  (func $fn_6638 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load offset=16
    call $fn_2829
    local.set 0
    local.get 1
    i32.const 7
    i32.store offset=12
    local.get 1
    i32.const 46881
    i32.store offset=8
    local.get 2
    i32.load
    i32.load offset=8
    local.set 3
    local.get 1
    local.get 1
    i64.load offset=8 align=4
    i64.store
    local.get 2
    i32.const 32
    local.get 0
    local.get 1
    local.get 3
    call_indirect (type 6)
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6639
  ;; Public source: PorterDuffXferProcessor::makeProgramImpl() const | src/gpu/ganesh/effects/GrPorterDuffXferProcessor.cpp | match: exact
  ;; Initial table slot: 6964
  (func $fn_6639 (type 1) (param i32) (result i32)
    i32.const 4
    call $allocate_or_abort_207
    local.tee 0
    i32.const 1836684
    i32.store
    local.get 0)
  ;; Function 6640
  ;; Public source: PorterDuffXferProcessor::onAddToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/effects/GrPorterDuffXferProcessor.cpp | match: exact
  ;; Initial table slot: 6965
  (func $fn_6640 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load offset=16
    local.set 0
    local.get 1
    i32.const 7
    i32.store offset=12
    local.get 1
    i32.const 46881
    i32.store offset=8
    local.get 2
    i32.load
    i32.load offset=8
    local.set 3
    local.get 1
    local.get 1
    i64.load offset=8 align=4
    i64.store
    local.get 2
    i32.const 32
    local.get 0
    i32.const 1
    i32.shr_u
    i32.const 120
    i32.and
    local.get 0
    i32.const 15
    i32.and
    i32.or
    local.get 1
    local.get 3
    call_indirect (type 6)
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6641
  ;; Public source: GrXferProcessor::ProgramImpl::emitWriteSwizzle(GrGLSLXPFragmentBuilder*, skgpu::Swizzle const&, char const*, char const*) const | src/gpu/ganesh/GrXferProcessor.cpp | match: close
  ;; Initial table slot: 6949
  (func $fn_6641 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 0
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.load16_u
      i32.const 12816
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.set 6
      local.get 0
      i32.const 28
      i32.add
      local.tee 5
      local.get 2
      call $fn_1862
      local.get 0
      local.get 3
      i32.store offset=16
      local.get 0
      local.get 3
      i32.store offset=20
      local.get 0
      local.get 0
      i32.load offset=28
      i32.const 8
      i32.add
      i32.store offset=24
      local.get 1
      local.get 6
      i32.add
      i32.const 83267
      local.get 0
      i32.const 16
      i32.add
      call $fn_213
      local.get 5
      call $fn_209
      drop
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.set 3
      local.get 5
      local.get 2
      call $fn_1862
      local.get 0
      local.get 4
      i32.store
      local.get 0
      local.get 4
      i32.store offset=4
      local.get 0
      local.get 0
      i32.load offset=28
      i32.const 8
      i32.add
      i32.store offset=8
      local.get 1
      local.get 3
      i32.add
      i32.const 83267
      local.get 0
      call $fn_213
      local.get 5
      call $fn_209
      drop
    end
    local.get 0
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6642
  ;; Public source: portable::copy_from_indirect_unmasked(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 540
  (func $fn_6642 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=4
    local.tee 14
    i32.load
    local.set 13
    local.get 14
    i32.load offset=8
    v128.load
    local.get 14
    v128.load32_splat offset=12
    i32x4.min_u
    i32.const 2
    i32x4.shl
    v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
    v128.or
    local.tee 23
    i32x4.extract_lane 3
    local.set 16
    local.get 23
    i32x4.extract_lane 2
    local.set 17
    local.get 23
    i32x4.extract_lane 1
    local.set 18
    local.get 23
    i32x4.extract_lane 0
    local.set 19
    local.get 14
    i32.load offset=4
    local.set 12
    local.get 14
    i32.load offset=16
    local.tee 15
    i32.const 1
    i32.and
    if (result i32)  ;; label = @1
      local.get 13
      local.get 12
      local.get 16
      i32.const 2
      i32.shl
      i32.add
      local.get 12
      local.get 17
      i32.const 2
      i32.shl
      i32.add
      local.get 12
      local.get 18
      i32.const 2
      i32.shl
      i32.add
      local.get 12
      local.get 19
      i32.const 2
      i32.shl
      i32.add
      v128.load32_zero
      v128.load32_lane 1
      v128.load32_lane 2
      v128.load32_lane 3
      v128.store
      local.get 12
      i32.const 16
      i32.add
      local.set 12
      local.get 13
      i32.const 16
      i32.add
    else
      local.get 13
    end
    local.set 14
    local.get 15
    i32.const 268435455
    i32.and
    i32.const 1
    i32.ne
    if  ;; label = @1
      local.get 13
      local.get 15
      i32.const 4
      i32.shl
      i32.add
      local.set 15
      loop  ;; label = @2
        local.get 14
        local.get 12
        local.get 16
        i32.const 2
        i32.shl
        local.tee 13
        i32.add
        local.get 12
        local.get 17
        i32.const 2
        i32.shl
        local.tee 20
        i32.add
        local.get 12
        local.get 18
        i32.const 2
        i32.shl
        local.tee 21
        i32.add
        local.get 12
        local.get 19
        i32.const 2
        i32.shl
        local.tee 22
        i32.add
        v128.load32_zero
        v128.load32_lane 1
        v128.load32_lane 2
        v128.load32_lane 3
        v128.store
        local.get 14
        local.get 13
        local.get 12
        i32.const 16
        i32.add
        local.tee 13
        i32.add
        local.get 13
        local.get 20
        i32.add
        local.get 13
        local.get 21
        i32.add
        local.get 13
        local.get 22
        i32.add
        v128.load32_zero
        v128.load32_lane 1
        v128.load32_lane 2
        v128.load32_lane 3
        v128.store offset=16
        local.get 12
        i32.const 32
        i32.add
        local.set 12
        local.get 14
        i32.const 32
        i32.add
        local.tee 14
        local.get 15
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6643
  ;; Public source: CustomXP::makeProgramImpl() const::Impl::emitOutputsForBlendState(GrXferProcessor::ProgramImpl::EmitArgs const&) | src/gpu/ganesh/effects/GrCustomXfermode.cpp | match: exact
  ;; Initial table slot: 6947
  (func $fn_6643 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 1
    i32.load
    local.tee 2
    local.get 1
    i32.load offset=12
    i32.load8_u offset=20
    local.get 2
    i32.load
    i32.load offset=8
    call_indirect (type 2)
    local.get 2
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 3
    local.get 1
    i32.load offset=24
    local.set 4
    local.get 1
    i32.load offset=20
    local.set 5
    local.get 0
    local.get 1
    i32.load offset=16
    i32.store offset=8
    local.get 0
    local.get 5
    i32.store offset=4
    local.get 0
    local.get 4
    i32.store
    local.get 2
    local.get 3
    i32.add
    i32.const 84207
    local.get 0
    call $fn_213
    local.get 0
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6644
  ;; Public source: CustomXP::name() const | src/gpu/ganesh/effects/GrCustomXfermode.cpp | match: exact
  ;; Initial table slot: 6938
  (func $fn_6644 (type 1) (param i32) (result i32)
    i32.const 62448)
  ;; Function 6645
  ;; Public source: CustomXPFactory::analysisProperties(GrProcessorAnalysisColor const&, GrProcessorAnalysisCoverage const&, GrCaps const&, GrClampType) const | src/gpu/ganesh/effects/GrCustomXfermode.cpp | match: exact
  ;; Initial table slot: 6936
  (func $fn_6645 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    i32.const 3
    local.set 1
    block  ;; label = @1
      local.get 2
      i32.load
      i32.const 2
      i32.eq
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=24
      local.tee 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=28
      local.get 0
      i32.load8_u offset=8
      i32.shr_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 2
      i32.const 98
      local.get 2
      i32.const 2
      i32.eq
      select
      local.set 1
    end
    local.get 1)
  ;; Function 6646
  ;; Initial table slot: 6935
  (func $fn_6646 (type 11) (param i32 i32 i32 i32 i32 i32)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 2
        i32.eq
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=24
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=28
        local.get 1
        i32.load8_u offset=8
        i32.shr_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 24
        call $fn_357
        local.set 2
        local.get 1
        i32.load8_u offset=8
        local.set 4
        local.get 1
        i32.load offset=4
        local.set 1
        local.get 2
        i32.const 1
        i32.store offset=8
        local.get 2
        i32.const 11
        i32.store offset=4
        local.get 2
        i32.const 0
        i32.store16 offset=12
        local.get 2
        i32.const 1836372
        i32.store
        local.get 2
        br 1 (;@1;)
      end
      i32.const 24
      call $fn_357
      local.set 2
      local.get 1
      i32.load offset=4
      local.set 1
      i32.const 18
      local.set 4
      local.get 2
      i32.const 1
      i32.store offset=8
      local.get 2
      i32.const 11
      i32.store offset=4
      local.get 2
      i32.const 1
      i32.store8 offset=12
      local.get 2
      local.get 3
      i32.const 2
      i32.eq
      i32.store8 offset=13
      local.get 2
      i32.const 1836372
      i32.store
      local.get 2
    end
    local.tee 2
    local.get 4
    i32.store8 offset=20
    local.get 2
    local.get 1
    i32.store offset=16
    local.get 2
    i32.const 1836240
    i32.store
    local.get 0
    local.get 2
    i32.store)
  ;; Function 6647
  ;; Initial table slot: 6943
  (func $fn_6647 (type 2) (param i32 i32)
    local.get 0
    i32.load8_u offset=20
    local.tee 0
    i32.const 18
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.store8
    end)
  ;; Function 6648
  ;; Public source: CustomXP::xferBarrierType(GrCaps const&) const | src/gpu/ganesh/effects/GrCustomXfermode.cpp | match: exact
  ;; Initial table slot: 6940
  (func $fn_6648 (type 3) (param i32 i32) (result i32)
    i32.const 2
    i32.const 0
    local.get 1
    i32.load offset=24
    i32.const 2
    i32.ne
    select
    i32.const 0
    local.get 0
    i32.load8_u offset=20
    i32.const 18
    i32.ne
    select)
  ;; Function 6649
  ;; Public source: CustomXP::makeProgramImpl() const | src/gpu/ganesh/effects/GrCustomXfermode.cpp | match: exact
  ;; Initial table slot: 6939
  (func $fn_6649 (type 1) (param i32) (result i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 0
    i32.const -1
    i32.store offset=4
    local.get 0
    i32.const 1836284
    i32.store
    local.get 0)
  ;; Function 6650
  ;; Public source: CustomXP::onAddToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/effects/GrCustomXfermode.cpp | match: exact
  ;; Initial table slot: 6941
  (func $fn_6650 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=20
      i32.const 18
      i32.ne
      if  ;; label = @2
        local.get 3
        i32.const 27
        i32.store offset=44
        local.get 3
        i32.const 47819
        i32.store offset=40
        local.get 2
        i32.load
        i32.load offset=8
        local.set 0
        local.get 3
        local.get 3
        i64.load offset=40 align=4
        i64.store offset=32
        local.get 2
        i32.const 1
        i32.const 1
        local.get 3
        i32.const 32
        i32.add
        local.get 0
        call_indirect (type 6)
        local.get 1
        i32.load offset=68
        local.set 0
        local.get 3
        i32.const 7
        i32.store offset=44
        local.get 3
        i32.const 46881
        i32.store offset=40
        local.get 2
        i32.load
        i32.load offset=8
        local.set 1
        local.get 3
        local.get 3
        i64.load offset=40 align=4
        i64.store offset=24
        local.get 2
        i32.const 32
        local.get 0
        local.get 3
        i32.const 24
        i32.add
        local.get 1
        call_indirect (type 6)
        br 1 (;@1;)
      end
      local.get 3
      i32.const 27
      i32.store offset=44
      local.get 3
      i32.const 47819
      i32.store offset=40
      local.get 2
      i32.load
      i32.load offset=8
      local.set 1
      local.get 3
      local.get 3
      i64.load offset=40 align=4
      i64.store offset=16
      local.get 2
      i32.const 1
      i32.const 0
      local.get 3
      i32.const 16
      i32.add
      local.get 1
      call_indirect (type 6)
      local.get 0
      i32.load offset=16
      call $fn_2829
      local.set 0
      local.get 3
      i32.const 7
      i32.store offset=44
      local.get 3
      i32.const 46881
      i32.store offset=40
      local.get 2
      i32.load
      i32.load offset=8
      local.set 1
      local.get 3
      local.get 3
      i64.load offset=40 align=4
      i64.store offset=8
      local.get 2
      i32.const 32
      local.get 0
      local.get 3
      i32.const 8
      i32.add
      local.get 1
      call_indirect (type 6)
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 6651
  ;; Public source: portable::copy_4_slots_masked(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 539
  (func $fn_6651 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 13
    i32.load
    i32.add
    local.tee 12
    local.get 3
    local.get 13
    i32.load offset=4
    i32.add
    local.tee 13
    v128.load
    local.get 12
    v128.load
    local.get 7
    v128.bitselect
    v128.store
    local.get 12
    local.get 13
    v128.load offset=16
    local.get 12
    v128.load offset=16
    local.get 7
    v128.bitselect
    v128.store offset=16
    local.get 12
    local.get 13
    v128.load offset=32
    local.get 12
    v128.load offset=32
    local.get 7
    v128.bitselect
    v128.store offset=32
    local.get 12
    local.get 13
    v128.load offset=48
    local.get 12
    v128.load offset=48
    local.get 7
    v128.bitselect
    v128.store offset=48
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6652
  ;; Public source: virtual thunk to GrGLSLFragmentShaderBuilder::~GrGLSLFragmentShaderBuilder() | match: likely
  ;; Initial table slot: 6933
  (func $fn_6652 (type 0) (param i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i32.const 24
    i32.add
    call $fn_1075
    drop
    local.get 0
    call $free)
  ;; Function 6653
  ;; Public source: portable::copy_3_slots_masked(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 538
  (func $fn_6653 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 13
    i32.load
    i32.add
    local.tee 12
    local.get 3
    local.get 13
    i32.load offset=4
    i32.add
    local.tee 13
    v128.load
    local.get 12
    v128.load
    local.get 7
    v128.bitselect
    v128.store
    local.get 12
    local.get 13
    v128.load offset=16
    local.get 12
    v128.load offset=16
    local.get 7
    v128.bitselect
    v128.store offset=16
    local.get 12
    local.get 13
    v128.load offset=32
    local.get 12
    v128.load offset=32
    local.get 7
    v128.bitselect
    v128.store offset=32
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6654
  ;; Public source: virtual thunk to GrGLSLFragmentShaderBuilder::~GrGLSLFragmentShaderBuilder() | src/gpu/ganesh/glsl/GrGLSLFragmentShaderBuilder.cpp | match: exact
  ;; Initial table slot: 6932
  (func $fn_6654 (type 1) (param i32) (result i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i32.const 24
    i32.add
    call $fn_1075
    drop
    local.get 0)
  ;; Function 6655
  ;; Public source: non-virtual thunk to GrGLSLFragmentShaderBuilder::~GrGLSLFragmentShaderBuilder() | match: likely
  ;; Initial table slot: 6931
  (func $fn_6655 (type 0) (param i32)
    local.get 0
    i32.const 16
    i32.add
    call $fn_1075
    drop
    local.get 0
    i32.const 8
    i32.sub
    call $free)
  ;; Function 6656
  ;; Public source: non-virtual thunk to GrGLSLFragmentShaderBuilder::~GrGLSLFragmentShaderBuilder() | src/gpu/ganesh/glsl/GrGLSLFragmentShaderBuilder.cpp | match: exact
  ;; Initial table slot: 6930
  (func $fn_6656 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 16
    i32.add
    call $fn_1075
    drop
    local.get 0
    i32.const 8
    i32.sub)
  ;; Function 6657
  ;; Initial table slot: 6927
  (func $fn_6657 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=6)
  ;; Function 6658
  ;; Initial table slot: 6924
  (func $fn_6658 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=14)
  ;; Function 6659
  ;; Public source: GrGLSLFragmentShaderBuilder::~GrGLSLFragmentShaderBuilder() | match: likely
  ;; Initial table slot: 6923
  (func $fn_6659 (type 0) (param i32)
    local.get 0
    i32.const 24
    i32.add
    call $fn_1075
    drop
    local.get 0
    call $free)
  ;; Function 6660
  ;; Initial table slot: 6922
  (func $fn_6660 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 24
    i32.add
    call $fn_1075
    drop
    local.get 0)
  ;; Function 6661
  ;; Initial table slot: 6920
  (func $fn_6661 (type 0) (param i32)
    local.get 0
    i32.const 1
    i32.store8 offset=16)
  ;; Function 6662
  ;; Public source: virtual thunk to GrGLSLFragmentShaderBuilder::onFinalize() | src/gpu/ganesh/glsl/GrGLSLFragmentShaderBuilder.cpp | match: exact
  ;; Initial table slot: 6934
  (func $fn_6662 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 16
    i32.sub
    i32.load
    i32.add
    local.tee 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.load offset=4
    local.tee 1
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 1)
    local.set 1
    block  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 0
      i32.load offset=88
      local.tee 2
      i32.const 5
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 6
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=84
      local.tee 0
      i32.const 20
      i32.add
      local.get 0
      i32.const 24
      i32.add
      call $fn_3908
      return
    end
    unreachable)
  ;; Function 6663
  ;; Public source: GrGLSLFragmentShaderBuilder::onFinalize() | src/gpu/ganesh/glsl/GrGLSLFragmentShaderBuilder.cpp | match: exact
  ;; Initial table slot: 6926
  (func $fn_6663 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.load offset=4
    local.tee 1
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 1)
    local.set 1
    block  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 0
      i32.load offset=88
      local.tee 2
      i32.const 5
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 6
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=84
      local.tee 0
      i32.const 20
      i32.add
      local.get 0
      i32.const 24
      i32.add
      call $fn_3908
      return
    end
    unreachable)
  ;; Function 6664
  ;; Public source: portable::copy_2_slots_masked(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 537
  (func $fn_6664 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    i32.add
    local.tee 13
    local.get 3
    local.get 12
    i32.load offset=4
    i32.add
    local.tee 12
    v128.load
    local.get 13
    v128.load
    local.get 7
    v128.bitselect
    v128.store
    local.get 13
    local.get 12
    v128.load offset=16
    local.get 13
    v128.load offset=16
    local.get 7
    v128.bitselect
    v128.store offset=16
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6665
  ;; Public source: non-virtual thunk to GrGLSLFragmentShaderBuilder::enableAdvancedBlendEquationIfNeeded(skgpu::BlendEquation) | src/gpu/ganesh/glsl/GrGLSLFragmentShaderBuilder.cpp | match: exact
  ;; Initial table slot: 6929
  (func $fn_6665 (type 2) (param i32 i32)
    local.get 0
    i32.const 8
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.load offset=4
    local.tee 1
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 1)
    i32.load offset=12
    i32.load offset=68
    i32.const 2
    i32.ge_s
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 2
      i32.const 66445
      call $fn_1423
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      call $fn_3890
    end)
  ;; Function 6666
  ;; Public source: GrGLSLFragmentShaderBuilder::enableAdvancedBlendEquationIfNeeded(skgpu::BlendEquation) | src/gpu/ganesh/glsl/GrGLSLFragmentShaderBuilder.cpp | match: exact
  ;; Initial table slot: 6925
  (func $fn_6666 (type 2) (param i32 i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.load offset=4
    local.tee 1
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 1)
    i32.load offset=12
    i32.load offset=68
    i32.const 2
    i32.ge_s
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 2
      i32.const 66445
      call $fn_1423
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      call $fn_3890
    end)
  ;; Function 6667
  ;; Public source: non-virtual thunk to GrGLSLFragmentShaderBuilder::dstColor() | src/gpu/ganesh/glsl/GrGLSLFragmentShaderBuilder.cpp | match: exact
  ;; Initial table slot: 6928
  (func $fn_6667 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.const 8
      i32.sub
      local.tee 2
      local.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.load offset=4
      local.tee 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 1)
      i32.load offset=12
      local.tee 1
      i32.load8_u offset=16
      i32.const 1
      i32.ne
      if  ;; label = @2
        i32.const 858732
        local.set 0
        br 1 (;@1;)
      end
      local.get 2
      local.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 8
      local.get 1
      i32.load offset=96
      call $fn_1423
      local.get 1
      i32.load8_u offset=17
      i32.const 1
      i32.ne
      if  ;; label = @2
        i32.const 39305
        local.set 0
        br 1 (;@1;)
      end
      local.get 0
      i32.const 1
      i32.store8 offset=4
      local.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 3
      i32.const 39387
      i32.store offset=4
      local.get 3
      i32.const 858732
      local.tee 0
      i32.store
      local.get 2
      i32.add
      i32.const 83814
      local.get 3
      call $fn_213
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6668
  ;; Initial table slot: 6918
  (func $fn_6668 (type 0) (param i32)
    local.get 0
    call $fn_1075
    call $free)
  ;; Function 6669
  ;; Public source: GrGLSLVertexBuilder::onFinalize() | src/gpu/ganesh/glsl/GrGLSLVertexGeoBuilder.cpp | match: close
  ;; Initial table slot: 6919
  (func $fn_6669 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 1
      i32.load offset=660
      i32.load8_u offset=136
      i32.const 2
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=300
        local.tee 1
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 1
        local.get 0
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.const 90219
        call $fn_224
        local.get 0
        i32.load offset=4
        local.set 1
      end
      local.get 1
      local.get 1
      i32.load
      i32.load offset=20
      call_indirect (type 1)
      local.set 4
      local.get 0
      i32.load offset=88
      local.tee 1
      i32.const 5
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 6
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.tee 0
      i32.const 20
      i32.add
      local.set 6
      local.get 0
      i32.const 24
      i32.add
      local.set 7
      local.get 4
      i32.load offset=80
      local.set 0
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.load offset=96
          local.tee 5
          if  ;; label = @4
            local.get 4
            i32.const 80
            i32.add
            local.set 1
            br 1 (;@3;)
          end
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
          loop  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load
              local.set 2
              local.get 0
              i32.load offset=16
              local.tee 5
              br_if 0 (;@5;)
              local.get 2
              local.tee 0
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
          end
          local.get 0
          local.set 1
          local.get 2
          local.set 0
        end
        loop  ;; label = @3
          i32.const 24
          local.set 3
          loop  ;; label = @4
            local.get 4
            i32.load offset=320
            local.tee 2
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 1)
            i32.load offset=12
            drop
            local.get 1
            local.get 3
            i32.add
            local.get 6
            call $fn_598
            local.get 6
            i32.const 104767
            call $fn_224
            local.get 3
            i32.const 24
            i32.add
            local.tee 3
            local.get 5
            i32.le_s
            br_if 0 (;@4;)
          end
          loop  ;; label = @4
            local.get 0
            local.tee 1
            i32.eqz
            br_if 2 (;@2;)
            local.get 0
            i32.load
            local.set 0
            local.get 1
            i32.load offset=16
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
          end
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 4
      i32.load offset=144
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.load offset=160
          local.tee 0
          if  ;; label = @4
            local.get 4
            i32.const 144
            i32.add
            local.set 1
            br 1 (;@3;)
          end
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
          loop  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load
              local.set 3
              local.get 2
              i32.load offset=16
              local.tee 0
              br_if 0 (;@5;)
              local.get 3
              local.tee 2
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
          end
          local.get 2
          local.set 1
          local.get 3
          local.set 2
        end
        loop  ;; label = @3
          i32.const 24
          local.set 3
          loop  ;; label = @4
            local.get 4
            i32.load offset=320
            local.tee 5
            local.get 5
            i32.load
            i32.load offset=8
            call_indirect (type 1)
            i32.load offset=12
            drop
            local.get 1
            local.get 3
            i32.add
            local.get 7
            call $fn_598
            local.get 7
            i32.const 104767
            call $fn_224
            local.get 3
            i32.const 24
            i32.add
            local.tee 3
            local.get 0
            i32.le_s
            br_if 0 (;@4;)
          end
          loop  ;; label = @4
            local.get 2
            local.tee 1
            i32.eqz
            br_if 2 (;@2;)
            local.get 1
            i32.load
            local.set 2
            local.get 1
            i32.load offset=16
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
          end
          br 0 (;@3;)
        end
        unreachable
      end
      return
    end
    unreachable)
  ;; Function 6670
  ;; Public source: portable::copy_slot_masked(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 536
  (func $fn_6670 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    i32.add
    local.tee 13
    local.get 3
    local.get 12
    i32.load offset=4
    i32.add
    v128.load
    local.get 13
    v128.load
    local.get 7
    v128.bitselect
    v128.store
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6671
  ;; Public source: GrGeometryProcessor::onTextureSampler(int) const | src/gpu/ganesh/GrDefaultGeoProcFactory.cpp (shared by several files) | match: likely
  ;; Initial table slot: 6916
  (func $fn_6671 (type 3) (param i32 i32) (result i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 265
    i32.store offset=4
    local.get 0
    i32.const 56431
    i32.store
    i32.const 121384
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 6672
  ;; Public source: portable::splat_4_constants(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 535
  (func $fn_6672 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 v128)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 13
    i32.load offset=4
    i32.add
    local.tee 12
    local.get 13
    v128.load32_splat
    local.tee 14
    v128.store offset=32
    local.get 12
    local.get 14
    v128.store offset=48
    local.get 12
    local.get 14
    v128.store offset=16
    local.get 12
    local.get 14
    v128.store
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6673
  ;; Public source: portable::splat_3_constants(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 534
  (func $fn_6673 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 v128)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 13
    i32.load offset=4
    i32.add
    local.tee 12
    local.get 13
    v128.load32_splat
    local.tee 14
    v128.store offset=16
    local.get 12
    local.get 14
    v128.store offset=32
    local.get 12
    local.get 14
    v128.store
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6674
  ;; Public source: portable::splat_2_constants(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 533
  (func $fn_6674 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 v128)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load offset=4
    i32.add
    local.tee 13
    local.get 12
    v128.load32_splat
    local.tee 14
    v128.store
    local.get 13
    local.get 14
    v128.store offset=16
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6675
  ;; Initial table slot: 6900
  (func $fn_6675 (type 2) (param i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 443
    i32.store offset=4
    local.get 0
    i32.const 56204
    i32.store
    i32.const 125262
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 6676
  ;; Public source: portable::copy_constant(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 532
  (func $fn_6676 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load offset=4
    i32.add
    local.get 12
    v128.load32_splat
    v128.store
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6677
  ;; Public source: GrRingBuffer::FinishSubmit(void*) | src/gpu/ganesh/GrRingBuffer.cpp | match: exact
  ;; Initial table slot: 6891
  (func $fn_6677 (type 0) (param i32)
    (local i32)
    local.get 0
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i64.load offset=48
        local.get 0
        i64.load32_u offset=8
        i64.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        i32.load offset=4
        i32.store offset=40
      end
      local.get 0
      call $free
    end)
  ;; Function 6678
  ;; Public source: non-virtual thunk to GrGpuBuffer::unref() const | src/gpu/ganesh/GrGpuBuffer.cpp (shared by several files) | match: likely
  ;; Initial table slot: 6888
  (func $fn_6678 (type 0) (param i32)
    local.get 0
    i32.const 136
    i32.sub
    i32.const -1
    i32.atomic.rmw.add
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 140
      i32.sub
      call $fn_241
    end)
  ;; Function 6679
  ;; Initial table slot: 6887
  (func $fn_6679 (type 0) (param i32)
    local.get 0
    i32.const 136
    i32.sub
    i32.const 1
    i32.atomic.rmw.add
    drop)
  ;; Function 6680
  ;; Initial table slot: 6885
  (func $fn_6680 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 140
    i32.sub
    call $fn_656)
  ;; Function 6681
  ;; Public source: GrGpuBuffer::unref() const | src/gpu/ganesh/GrGpuBuffer.cpp (shared by several files) | match: likely
  ;; Initial table slot: 6883
  (func $fn_6681 (type 0) (param i32)
    local.get 0
    i32.const -1
    i32.atomic.rmw.add offset=4
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_241
    end)
  ;; Function 6682
  ;; Initial table slot: 6882
  (func $fn_6682 (type 0) (param i32)
    local.get 0
    i32.const 1
    i32.atomic.rmw.add offset=4
    drop)
  ;; Function 6683
  ;; Public source: portable::copy_4_uniforms(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 531
  (func $fn_6683 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    local.tee 13
    local.get 12
    i32.load offset=4
    local.tee 12
    v128.load32_splat
    v128.store
    local.get 13
    local.get 12
    v128.load32_splat offset=4
    v128.store offset=16
    local.get 13
    local.get 12
    v128.load32_splat offset=8
    v128.store offset=32
    local.get 13
    local.get 12
    v128.load32_splat offset=12
    v128.store offset=48
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6684
  ;; Initial table slot: 6874
  (func $fn_6684 (type 1) (param i32) (result i32)
    local.get 0
    call $fn_656)
  ;; Function 6685
  ;; Public source: GrGpuBuffer::getResourceType() const | src/gpu/ganesh/GrGpuBuffer.cpp (shared by several files) | match: exact
  ;; Initial table slot: 6872
  (func $fn_6685 (type 1) (param i32) (result i32)
    i32.const 31372)
  ;; Function 6686
  ;; Public source: GrGpuBuffer::computeScratchKey(skgpu::ScratchKey*) const | src/gpu/ganesh/GrGpuBuffer.cpp | match: likely
  ;; Initial table slot: 6878
  (func $fn_6686 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=152
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=156
      local.set 2
      local.get 0
      i32.load offset=148
      local.set 0
      block  ;; label = @2
        i32.const 1868404
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1868404
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1868400
        call $fn_2224
        i32.store16
        i32.const 1868404
        i32.const 257
        i32.store16 align=1
      end
      i32.const 1868400
      i32.load16_u
      local.set 3
      local.get 1
      i32.load
      local.tee 4
      local.get 1
      i32.const 4
      i32.add
      local.tee 5
      i32.ne
      if  ;; label = @2
        local.get 4
        call $free_if_nonzero_208
      end
      local.get 1
      local.get 5
      i32.store
      local.get 1
      local.get 0
      i32.store offset=16
      local.get 1
      local.get 2
      i32.store offset=12
      local.get 1
      local.get 3
      i32.const 131072
      i32.or
      i32.store offset=8
      local.get 1
      local.get 1
      i32.const 8
      i32.add
      i32.const 12
      i32.const 0
      call $fn_250
      i32.store offset=4
    end)
  ;; Function 6687
  ;; Initial table slot: 6867
  (func $fn_6687 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1835188
    i32.store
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
  ;; Function 6688
  ;; Public source: std::__2::__function::__func<skgpu::DefaultShaderErrorHandler()::DefaultShaderErrorHandler::compileError(char const*, char const*)::'lambda'(int, char const*), std::__2::allocator<skgpu::DefaultShaderErrorHandler()::DefaultShaderErrorHandler::compileError(char const*, char const*)::'lambda'(int, char const*)>, void (int, char const*)>::operator()(int&&, char const*&&) | src/gpu/ShaderErrorHandler.cpp | match: likely
  ;; Initial table slot: 6865
  (func $fn_6688 (type 4) (param i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 2
    i32.load
    i32.store
    i32.const 116820
    local.get 0
    call $fn_423
    local.get 0
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6689
  ;; Public source: portable::copy_3_uniforms(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 530
  (func $fn_6689 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    local.tee 13
    local.get 12
    i32.load offset=4
    local.tee 12
    v128.load32_splat
    v128.store
    local.get 13
    local.get 12
    v128.load32_splat offset=4
    v128.store offset=16
    local.get 13
    local.get 12
    v128.load32_splat offset=8
    v128.store offset=32
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6690
  ;; Public source: std::__2::__function::__func<skgpu::DefaultShaderErrorHandler()::DefaultShaderErrorHandler::compileError(char const*, char const*)::'lambda'(int, char const*), std::__2::allocator<skgpu::DefaultShaderErrorHandler()::DefaultShaderErrorHandler::compileError(char const*, char const*)::'lambda'(int, char const*)>, void (int, char const*)>::__clone(std::__2::__function::__base<void (int, char const*)>*) const | src/gpu/ShaderErrorHandler.cpp | match: likely
  ;; Initial table slot: 6862
  (func $fn_6690 (type 2) (param i32 i32)
    local.get 1
    i32.const 1835152
    i32.store)
  ;; Function 6691
  ;; Public source: std::__2::__function::__func<skgpu::DefaultShaderErrorHandler()::DefaultShaderErrorHandler::compileError(char const*, char const*)::'lambda'(int, char const*), std::__2::allocator<skgpu::DefaultShaderErrorHandler()::DefaultShaderErrorHandler::compileError(char const*, char const*)::'lambda'(int, char const*)>, void (int, char const*)>::__clone() const | src/gpu/ShaderErrorHandler.cpp | match: likely
  ;; Initial table slot: 6861
  (func $fn_6691 (type 1) (param i32) (result i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 0
    i32.const 1835152
    i32.store
    local.get 0)
  ;; Function 6692
  ;; Initial table slot: 6859
  (func $fn_6692 (type 6) (param i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 0
    i32.load
    i32.load offset=8
    call_indirect (type 4))
  ;; Function 6693
  ;; Public source: skgpu::DefaultShaderErrorHandler()::DefaultShaderErrorHandler::compileError(char const*, char const*) | src/gpu/ShaderErrorHandler.cpp | match: likely
  ;; Initial table slot: 6858
  (func $fn_6693 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 0
    global.set 0
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.const 36
    i32.add
    local.tee 5
    i32.const 56
    call $allocate_or_abort_207
    local.tee 3
    i32.store
    local.get 5
    i64.const -9223371796336607182
    i64.store offset=4 align=4
    local.get 3
    i32.const 0
    i32.store8 offset=50
    local.get 3
    i32.const 120962
    i32.load16_u align=1
    i32.store16 offset=48 align=1
    local.get 3
    i32.const 120946
    v128.load align=1
    v128.store offset=32 align=1
    local.get 3
    i32.const 120930
    v128.load align=1
    v128.store offset=16 align=1
    local.get 3
    i32.const 120914
    v128.load align=1
    v128.store align=1
    block  ;; label = @1
      local.get 1
      call $fn_218
      local.tee 3
      i32.const 2147483640
      i32.lt_u
      if  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 11
            i32.ge_u
            if  ;; label = @5
              local.get 3
              i32.const 7
              i32.or
              local.tee 7
              i32.const 1
              i32.add
              call $allocate_or_abort_207
              local.set 6
              local.get 4
              local.get 7
              i32.const 2147483647
              i32.sub
              i32.store offset=44
              local.get 4
              local.get 6
              i32.store offset=36
              local.get 4
              local.get 3
              i32.store offset=40
              br 1 (;@4;)
            end
            local.get 4
            local.get 3
            i32.store8 offset=47
            local.get 4
            i32.const 36
            i32.add
            local.set 6
            local.get 3
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 1
          local.get 3
          memory.copy
        end
        local.get 3
        local.get 6
        i32.add
        i32.const 0
        i32.store8
        local.get 4
        local.get 5
        i32.store offset=12
        local.get 4
        i32.const 1835088
        i32.store offset=8
        local.get 4
        local.get 4
        i32.const 8
        i32.add
        local.tee 3
        i32.store offset=24
        local.get 4
        i32.const 36
        i32.add
        local.get 3
        call $fn_3928
        block  ;; label = @3
          local.get 3
          local.get 4
          i32.load offset=24
          local.tee 1
          i32.eq
          if (result i32)  ;; label = @4
            i32.const 16
          else
            local.get 1
            i32.eqz
            br_if 1 (;@3;)
            i32.const 20
          end
          local.set 3
          local.get 1
          local.get 1
          i32.load
          local.get 3
          i32.add
          i32.load
          call_indirect (type 0)
        end
        local.get 4
        i32.load8_s offset=47
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 4
          i32.load offset=44
          drop
          local.get 4
          i32.load offset=36
          call $free
        end
        local.get 4
        local.get 2
        i32.store
        local.get 5
        i32.const 38170
        local.get 4
        call $fn_1770
        local.get 4
        i32.const 48
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      call $fn_225
      unreachable
    end
    local.get 0
    i32.const 1835152
    i32.store offset=8
    local.get 0
    local.get 0
    i32.const 8
    i32.add
    local.tee 2
    i32.store offset=24
    local.get 5
    local.get 2
    call $fn_3928
    block  ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=24
      local.tee 1
      i32.eq
      if (result i32)  ;; label = @2
        i32.const 16
      else
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        i32.const 20
      end
      local.set 2
      local.get 1
      local.get 1
      i32.load
      local.get 2
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load8_s offset=47
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=44
      drop
      local.get 0
      i32.load offset=36
      call $free
    end
    local.get 0
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 6694
  ;; Public source: std::__2::__function::__func<SkShaderUtils::BuildShaderErrorMessage(char const*, char const*)::$_0, std::__2::allocator<SkShaderUtils::BuildShaderErrorMessage(char const*, char const*)::$_0>, void (int, char const*)>::operator()(int&&, char const*&&) | src/utils/SkShaderUtils.cpp | match: likely
  ;; Initial table slot: 6855
  (func $fn_6694 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=4
    local.get 1
    i32.load
    local.set 1
    local.get 3
    local.get 2
    i32.load
    i32.store offset=4
    local.get 3
    local.get 1
    i32.store
    i32.const 116816
    local.get 3
    call $fn_1770
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6695
  ;; Public source: std::__2::__function::__func<SkShaderUtils::BuildShaderErrorMessage(char const*, char const*)::$_0, std::__2::allocator<SkShaderUtils::BuildShaderErrorMessage(char const*, char const*)::$_0>, void (int, char const*)>::__clone(std::__2::__function::__base<void (int, char const*)>*) const | src/utils/SkShaderUtils.cpp | match: likely
  ;; Initial table slot: 6852
  (func $fn_6695 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1835088
    i32.store)
  ;; Function 6696
  ;; Public source: std::__2::__function::__func<SkShaderUtils::BuildShaderErrorMessage(char const*, char const*)::$_0, std::__2::allocator<SkShaderUtils::BuildShaderErrorMessage(char const*, char const*)::$_0>, void (int, char const*)>::__clone() const | src/utils/SkShaderUtils.cpp | match: likely
  ;; Initial table slot: 6851
  (func $fn_6696 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1835088
    i32.store
    local.get 1)
  ;; Function 6697
  ;; Public source: portable::copy_2_uniforms(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 529
  (func $fn_6697 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    local.tee 13
    local.get 12
    i32.load offset=4
    local.tee 12
    v128.load32_splat
    v128.store
    local.get 13
    local.get 12
    v128.load32_splat offset=4
    v128.store offset=16
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6698
  ;; Initial table slot: 8728
  (func $fn_6698 (type 1) (param i32) (result i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 60
    i32.sub
    i32.load
    i32.add)
  ;; Function 6699
  ;; Initial table slot: 8727
  (func $fn_6699 (type 1) (param i32) (result i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 56
    i32.sub
    i32.load
    i32.add)
