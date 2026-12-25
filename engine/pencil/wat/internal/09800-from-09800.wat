  ;; Function 9800
  ;; Public source: SkSL::RP::UnownedLValueSlice::push(SkSL::RP::Generator*, SkSL::RP::SlotRange, SkSL::RP::AutoStack*, SkSpan<signed char const, 4294967295ul>) | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  ;; Initial table slot: 2687
  (func $fn_9800 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=8
    local.set 0
    local.get 5
    local.get 2
    i64.load align=4
    local.tee 6
    i64.store offset=24
    local.get 5
    local.get 4
    i64.load align=4
    local.tee 7
    i64.store offset=16
    local.get 0
    i32.load
    i32.load offset=24
    local.set 2
    local.get 5
    local.get 6
    i64.store offset=8
    local.get 5
    local.get 7
    i64.store
    local.get 0
    local.get 1
    local.get 5
    i32.const 8
    i32.add
    local.get 3
    local.get 5
    local.get 2
    call_indirect (type 10)
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 9801
  ;; Public source: SkSL::RP::UnownedLValueSlice::fixedSlotRange(SkSL::RP::Generator*) | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  ;; Initial table slot: 2684
  (func $fn_9801 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 8
    i32.add
    local.get 1
    i32.load offset=8
    local.tee 4
    local.get 2
    local.get 4
    i32.load
    i32.load offset=12
    call_indirect (type 4)
    local.get 0
    local.get 1
    i32.load offset=12
    local.get 3
    i32.load offset=8
    i32.add
    i32.store
    local.get 0
    local.get 1
    i32.load offset=16
    i32.store offset=4
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9802
  ;; Public source: SkDynamicMemoryWStream::bytesWritten() const | src/core/SkStream.cpp | match: exact
  ;; Initial table slot: 51
  (func $fn_9802 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=8
    local.tee 1
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 1
    i32.load offset=4
    local.get 0
    i32.load offset=12
    local.get 1
    i32.sub
    i32.add
    i32.const 12
    i32.sub)
  ;; Function 9803
  ;; Public source: SkSL::Analysis::IsDynamicallyUniformExpression(SkSL::Expression const&)::IsDynamicallyUniformExpressionVisitor::visitExpression(SkSL::Expression const&) | src/sksl/analysis/SkSLIsDynamicallyUniformExpression.cpp | match: exact
  ;; Initial table slot: 2680
  (func $fn_9803 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=8
              i32.const 25
              i32.sub
              br_table 2 (;@3;) 4 (;@1;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 4 (;@1;) 2 (;@3;) 4 (;@1;) 1 (;@4;) 2 (;@3;) 3 (;@2;) 4 (;@1;) 4 (;@1;) 2 (;@3;) 2 (;@3;) 4 (;@1;) 2 (;@3;) 2 (;@3;) 4 (;@1;) 0 (;@5;) 4 (;@1;)
            end
            local.get 1
            i32.load offset=16
            local.tee 2
            if  ;; label = @5
              local.get 2
              i32.load8_u offset=28
              i32.const 12
              i32.and
              br_if 2 (;@3;)
            end
            br 3 (;@1;)
          end
          local.get 1
          i32.load offset=16
          i32.load8_u offset=50
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        call $fn_585
        local.set 2
      end
      local.get 2
      return
    end
    local.get 0
    i32.const 0
    i32.store8 offset=4
    i32.const 1)
  ;; Function 9804
  ;; Public source: SkSL::Analysis::(anonymous namespace)::LoopControlFlowVisitor::visitStatement(SkSL::Statement const&) | src/sksl/analysis/SkSLGetLoopControlFlowInfo.cpp | match: exact
  ;; Initial table slot: 2678
  (func $fn_9804 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.load offset=8
                  i32.const 13
                  i32.sub
                  br_table 0 (;@7;) 4 (;@3;) 3 (;@4;) 2 (;@5;) 3 (;@4;) 2 (;@5;) 3 (;@4;) 3 (;@4;) 1 (;@6;) 2 (;@5;) 3 (;@4;)
                end
                local.get 0
                local.get 0
                i32.load8_u offset=5
                local.get 0
                i32.load offset=8
                i32.eqz
                i32.or
                i32.store8 offset=5
                br 4 (;@2;)
              end
              local.get 0
              i32.const 1
              i32.store8 offset=6
              br 3 (;@2;)
            end
            local.get 0
            local.get 0
            i32.load offset=8
            i32.const 1
            i32.add
            i32.store offset=8
            local.get 0
            local.get 1
            call $fn_451
            local.set 1
            local.get 0
            local.get 0
            i32.load offset=8
            i32.const 1
            i32.sub
            i32.store offset=8
            br 3 (;@1;)
          end
          local.get 0
          local.get 1
          call $fn_451
          local.set 1
          br 2 (;@1;)
        end
        local.get 0
        local.get 0
        i32.load8_u offset=4
        local.get 0
        i32.load offset=8
        i32.eqz
        i32.or
        i32.store8 offset=4
      end
      i32.const 0
      local.set 1
      local.get 0
      i32.load8_u offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=5
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=6
      local.set 1
    end
    local.get 1
    i32.const 1
    i32.and)
  ;; Function 9805
  ;; Public source: SkDynamicMemoryWStream::~SkDynamicMemoryWStream() | match: likely
  ;; Initial table slot: 48
  (func $fn_9805 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 908872
    i32.store
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load
        local.get 1
        call $free_if_nonzero_208
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 0
    call $free)
  ;; Function 9806
  ;; Public source: SkMemoryStream::getMemoryBase() | src/core/SkStream.cpp | match: likely
  ;; Initial table slot: 42
  (func $fn_9806 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=4
    i32.load offset=12)
  ;; Function 9807
  ;; Public source: SkSL::Tracer::scope(int) | src/sksl/tracing/SkSLTraceHook.cpp | match: exact
  ;; Initial table slot: 2675
  (func $fn_9807 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 0
    i32.load offset=4
    local.tee 2
    local.get 0
    i32.load offset=8
    local.tee 3
    i32.lt_u
    if  ;; label = @1
      local.get 2
      i32.const 0
      i32.store offset=8
      local.get 2
      local.get 1
      i32.store offset=4
      local.get 2
      i32.const 4
      i32.store
      local.get 0
      local.get 2
      i32.const 12
      i32.add
      i32.store offset=4
      return
    end
    block  ;; label = @1
      local.get 2
      local.get 0
      i32.load
      local.tee 2
      i32.sub
      local.tee 5
      i32.const 12
      i32.div_s
      i32.const 1
      i32.add
      local.tee 4
      i32.const 357913942
      i32.lt_u
      if  ;; label = @2
        i32.const 357913941
        local.get 3
        local.get 2
        i32.sub
        i32.const 12
        i32.div_s
        local.tee 3
        i32.const 1
        i32.shl
        local.tee 7
        local.get 4
        local.get 4
        local.get 7
        i32.lt_u
        select
        local.get 3
        i32.const 178956970
        i32.ge_u
        select
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.const 357913942
          i32.ge_u
          br_if 2 (;@1;)
          local.get 3
          i32.const 12
          i32.mul
          call $allocate_or_abort_207
          local.set 6
        end
        local.get 5
        local.get 6
        i32.add
        local.tee 4
        i32.const 0
        i32.store offset=8
        local.get 4
        local.get 1
        i32.store offset=4
        local.get 4
        i32.const 4
        i32.store
        local.get 4
        local.get 5
        i32.const -12
        i32.div_s
        i32.const 12
        i32.mul
        i32.add
        local.set 1
        local.get 5
        if  ;; label = @3
          local.get 1
          local.get 2
          local.get 5
          memory.copy
        end
        local.get 0
        local.get 6
        local.get 3
        i32.const 12
        i32.mul
        i32.add
        i32.store offset=8
        local.get 0
        local.get 4
        i32.const 12
        i32.add
        local.tee 5
        i32.store offset=4
        local.get 0
        local.get 1
        i32.store
        local.get 2
        if  ;; label = @3
          local.get 2
          call $free
        end
        local.get 0
        local.get 5
        i32.store offset=4
        return
      end
      call $fn_225
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 9808
  ;; Public source: SkSL::Tracer::exit(int) | src/sksl/tracing/SkSLTraceHook.cpp | match: exact
  ;; Initial table slot: 2674
  (func $fn_9808 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 0
    i32.load offset=4
    local.tee 2
    local.get 0
    i32.load offset=8
    local.tee 3
    i32.lt_u
    if  ;; label = @1
      local.get 2
      i32.const 0
      i32.store offset=8
      local.get 2
      local.get 1
      i32.store offset=4
      local.get 2
      i32.const 3
      i32.store
      local.get 0
      local.get 2
      i32.const 12
      i32.add
      i32.store offset=4
      return
    end
    block  ;; label = @1
      local.get 2
      local.get 0
      i32.load
      local.tee 2
      i32.sub
      local.tee 5
      i32.const 12
      i32.div_s
      i32.const 1
      i32.add
      local.tee 4
      i32.const 357913942
      i32.lt_u
      if  ;; label = @2
        i32.const 357913941
        local.get 3
        local.get 2
        i32.sub
        i32.const 12
        i32.div_s
        local.tee 3
        i32.const 1
        i32.shl
        local.tee 7
        local.get 4
        local.get 4
        local.get 7
        i32.lt_u
        select
        local.get 3
        i32.const 178956970
        i32.ge_u
        select
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.const 357913942
          i32.ge_u
          br_if 2 (;@1;)
          local.get 3
          i32.const 12
          i32.mul
          call $allocate_or_abort_207
          local.set 6
        end
        local.get 5
        local.get 6
        i32.add
        local.tee 4
        i32.const 0
        i32.store offset=8
        local.get 4
        local.get 1
        i32.store offset=4
        local.get 4
        i32.const 3
        i32.store
        local.get 4
        local.get 5
        i32.const -12
        i32.div_s
        i32.const 12
        i32.mul
        i32.add
        local.set 1
        local.get 5
        if  ;; label = @3
          local.get 1
          local.get 2
          local.get 5
          memory.copy
        end
        local.get 0
        local.get 6
        local.get 3
        i32.const 12
        i32.mul
        i32.add
        i32.store offset=8
        local.get 0
        local.get 4
        i32.const 12
        i32.add
        local.tee 5
        i32.store offset=4
        local.get 0
        local.get 1
        i32.store
        local.get 2
        if  ;; label = @3
          local.get 2
          call $free
        end
        local.get 0
        local.get 5
        i32.store offset=4
        return
      end
      call $fn_225
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 9809
  ;; Public source: SkSL::Tracer::enter(int) | src/sksl/tracing/SkSLTraceHook.cpp | match: exact
  ;; Initial table slot: 2673
  (func $fn_9809 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 0
    i32.load offset=4
    local.tee 2
    local.get 0
    i32.load offset=8
    local.tee 3
    i32.lt_u
    if  ;; label = @1
      local.get 2
      i32.const 0
      i32.store offset=8
      local.get 2
      local.get 1
      i32.store offset=4
      local.get 2
      i32.const 2
      i32.store
      local.get 0
      local.get 2
      i32.const 12
      i32.add
      i32.store offset=4
      return
    end
    block  ;; label = @1
      local.get 2
      local.get 0
      i32.load
      local.tee 2
      i32.sub
      local.tee 5
      i32.const 12
      i32.div_s
      i32.const 1
      i32.add
      local.tee 4
      i32.const 357913942
      i32.lt_u
      if  ;; label = @2
        i32.const 357913941
        local.get 3
        local.get 2
        i32.sub
        i32.const 12
        i32.div_s
        local.tee 3
        i32.const 1
        i32.shl
        local.tee 7
        local.get 4
        local.get 4
        local.get 7
        i32.lt_u
        select
        local.get 3
        i32.const 178956970
        i32.ge_u
        select
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.const 357913942
          i32.ge_u
          br_if 2 (;@1;)
          local.get 3
          i32.const 12
          i32.mul
          call $allocate_or_abort_207
          local.set 6
        end
        local.get 5
        local.get 6
        i32.add
        local.tee 4
        i32.const 0
        i32.store offset=8
        local.get 4
        local.get 1
        i32.store offset=4
        local.get 4
        i32.const 2
        i32.store
        local.get 4
        local.get 5
        i32.const -12
        i32.div_s
        i32.const 12
        i32.mul
        i32.add
        local.set 1
        local.get 5
        if  ;; label = @3
          local.get 1
          local.get 2
          local.get 5
          memory.copy
        end
        local.get 0
        local.get 6
        local.get 3
        i32.const 12
        i32.mul
        i32.add
        i32.store offset=8
        local.get 0
        local.get 4
        i32.const 12
        i32.add
        local.tee 5
        i32.store offset=4
        local.get 0
        local.get 1
        i32.store
        local.get 2
        if  ;; label = @3
          local.get 2
          call $free
        end
        local.get 0
        local.get 5
        i32.store offset=4
        return
      end
      call $fn_225
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 9810
  ;; Public source: SkSL::Tracer::var(int, int) | src/sksl/tracing/SkSLTraceHook.cpp | match: exact
  ;; Initial table slot: 2672
  (func $fn_9810 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 0
    i32.load offset=4
    local.tee 3
    local.get 0
    i32.load offset=8
    local.tee 4
    i32.lt_u
    if  ;; label = @1
      local.get 3
      local.get 2
      i32.store offset=8
      local.get 3
      local.get 1
      i32.store offset=4
      local.get 3
      i32.const 1
      i32.store
      local.get 0
      local.get 3
      i32.const 12
      i32.add
      i32.store offset=4
      return
    end
    block  ;; label = @1
      local.get 3
      local.get 0
      i32.load
      local.tee 3
      i32.sub
      local.tee 6
      i32.const 12
      i32.div_s
      i32.const 1
      i32.add
      local.tee 5
      i32.const 357913942
      i32.lt_u
      if  ;; label = @2
        i32.const 357913941
        local.get 4
        local.get 3
        i32.sub
        i32.const 12
        i32.div_s
        local.tee 4
        i32.const 1
        i32.shl
        local.tee 7
        local.get 5
        local.get 5
        local.get 7
        i32.lt_u
        select
        local.get 4
        i32.const 178956970
        i32.ge_u
        select
        local.tee 4
        if (result i32)  ;; label = @3
          local.get 4
          i32.const 357913942
          i32.ge_u
          br_if 2 (;@1;)
          local.get 4
          i32.const 12
          i32.mul
          call $allocate_or_abort_207
        else
          i32.const 0
        end
        local.tee 7
        local.get 6
        i32.add
        local.tee 5
        local.get 2
        i32.store offset=8
        local.get 5
        local.get 1
        i32.store offset=4
        local.get 5
        i32.const 1
        i32.store
        local.get 5
        local.get 6
        i32.const -12
        i32.div_s
        i32.const 12
        i32.mul
        i32.add
        local.set 1
        local.get 6
        if  ;; label = @3
          local.get 1
          local.get 3
          local.get 6
          memory.copy
        end
        local.get 0
        local.get 7
        local.get 4
        i32.const 12
        i32.mul
        i32.add
        i32.store offset=8
        local.get 0
        local.get 5
        i32.const 12
        i32.add
        local.tee 2
        i32.store offset=4
        local.get 0
        local.get 1
        i32.store
        local.get 3
        if  ;; label = @3
          local.get 3
          call $free
        end
        local.get 0
        local.get 2
        i32.store offset=4
        return
      end
      call $fn_225
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 9811
  ;; Public source: SkSL::Tracer::line(int) | src/sksl/tracing/SkSLTraceHook.cpp | match: exact
  ;; Initial table slot: 2671
  (func $fn_9811 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 0
    i32.load offset=4
    local.tee 2
    local.get 0
    i32.load offset=8
    local.tee 3
    i32.lt_u
    if  ;; label = @1
      local.get 2
      i32.const 0
      i32.store offset=8
      local.get 2
      local.get 1
      i32.store offset=4
      local.get 2
      i32.const 0
      i32.store
      local.get 0
      local.get 2
      i32.const 12
      i32.add
      i32.store offset=4
      return
    end
    block  ;; label = @1
      local.get 2
      local.get 0
      i32.load
      local.tee 2
      i32.sub
      local.tee 5
      i32.const 12
      i32.div_s
      i32.const 1
      i32.add
      local.tee 4
      i32.const 357913942
      i32.lt_u
      if  ;; label = @2
        i32.const 357913941
        local.get 3
        local.get 2
        i32.sub
        i32.const 12
        i32.div_s
        local.tee 3
        i32.const 1
        i32.shl
        local.tee 7
        local.get 4
        local.get 4
        local.get 7
        i32.lt_u
        select
        local.get 3
        i32.const 178956970
        i32.ge_u
        select
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.const 357913942
          i32.ge_u
          br_if 2 (;@1;)
          local.get 3
          i32.const 12
          i32.mul
          call $allocate_or_abort_207
          local.set 6
        end
        local.get 5
        local.get 6
        i32.add
        local.tee 4
        i32.const 0
        i32.store offset=8
        local.get 4
        local.get 1
        i32.store offset=4
        local.get 4
        i32.const 0
        i32.store
        local.get 4
        local.get 5
        i32.const -12
        i32.div_s
        i32.const 12
        i32.mul
        i32.add
        local.set 1
        local.get 5
        if  ;; label = @3
          local.get 1
          local.get 2
          local.get 5
          memory.copy
        end
        local.get 0
        local.get 6
        local.get 3
        i32.const 12
        i32.mul
        i32.add
        i32.store offset=8
        local.get 0
        local.get 4
        i32.const 12
        i32.add
        local.tee 5
        i32.store offset=4
        local.get 0
        local.get 1
        i32.store
        local.get 2
        if  ;; label = @3
          local.get 2
          call $free
        end
        local.get 0
        local.get 5
        i32.store offset=4
        return
      end
      call $fn_225
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 9812
  ;; Public source: SkSL::DebugTracePriv::~DebugTracePriv() | match: likely
  ;; Initial table slot: 2667
  (func $fn_9812 (type 0) (param i32)
    local.get 0
    call $fn_3369
    call $free)
  ;; Function 9813
  ;; Public source: SkSL::DebugTracePriv::dump(SkWStream*) const | src/sksl/tracing/SkSLDebugTracePriv.cpp | match: likely
  ;; Initial table slot: 2668
  (func $fn_9813 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=28
    local.tee 2
    local.get 0
    i32.load offset=32
    i32.ne
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.const 113995
        i32.const 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 1
        local.get 6
        call $fn_494
        local.get 1
        i32.const 115490
        i32.const 3
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 1
        local.get 2
        local.get 6
        i32.const 36
        i32.mul
        i32.add
        local.tee 2
        i32.load
        local.get 2
        local.get 2
        i32.load8_s offset=11
        i32.const 0
        i32.lt_s
        select
        local.tee 3
        local.get 3
        call $fn_218
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 1
        i32.const 111611
        i32.const 2
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.load8_u offset=20
                    br_table 0 (;@8;) 1 (;@7;) 2 (;@6;) 3 (;@5;) 4 (;@4;) 5 (;@3;)
                  end
                  local.get 1
                  i32.const 32022
                  i32.const 5
                  local.get 1
                  i32.load
                  i32.load offset=8
                  call_indirect (type 5)
                  drop
                  br 4 (;@3;)
                end
                local.get 1
                i32.const 29687
                i32.const 3
                local.get 1
                i32.load
                i32.load offset=8
                call_indirect (type 5)
                drop
                br 3 (;@3;)
              end
              local.get 1
              i32.const 29615
              i32.const 4
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              drop
              br 2 (;@3;)
            end
            local.get 1
            i32.const 51402
            i32.const 4
            local.get 1
            i32.load
            i32.load offset=8
            call_indirect (type 5)
            drop
            br 1 (;@3;)
          end
          local.get 1
          i32.const 80120
          i32.const 3
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          drop
        end
        local.get 2
        i32.load8_u offset=12
        local.tee 3
        local.get 2
        i32.load8_u offset=13
        i32.mul
        i32.const 2
        i32.ge_u
        if  ;; label = @3
          local.get 1
          local.get 3
          call $fn_494
          local.get 2
          i32.load8_u offset=13
          i32.const 1
          i32.ne
          if  ;; label = @4
            local.get 1
            i32.const 26541
            i32.const 1
            local.get 1
            i32.load
            i32.load offset=8
            call_indirect (type 5)
            drop
            local.get 1
            local.get 2
            i32.load8_u offset=13
            call $fn_494
          end
          local.get 1
          i32.const 115623
          i32.const 3
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          drop
          local.get 1
          i32.const 114177
          i32.const 5
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          drop
          local.get 1
          local.get 2
          i32.load8_u offset=14
          i32.const 1
          i32.add
          call $fn_494
          local.get 1
          i32.const 106922
          i32.const 1
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          drop
          local.get 1
          local.get 2
          i32.load8_u offset=12
          local.get 2
          i32.load8_u offset=13
          i32.mul
          call $fn_494
        end
        local.get 1
        i32.const 76440
        i32.const 3
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 1
        local.get 2
        i32.load offset=24
        call $fn_494
        local.get 1
        i32.const 111313
        i32.const 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 1
        i32.const 126299
        i32.const 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 0
        i32.load offset=32
        local.get 0
        i32.load offset=28
        local.tee 2
        i32.sub
        i32.const 36
        i32.div_s
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=40
    local.tee 5
    local.get 0
    i32.load offset=44
    i32.ne
    if  ;; label = @1
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 1
        i32.const 78095
        i32.const 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 1
        local.get 2
        call $fn_494
        local.get 1
        i32.const 115490
        i32.const 3
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 1
        local.get 5
        local.get 2
        i32.const 12
        i32.mul
        i32.add
        local.tee 3
        i32.load
        local.get 3
        local.get 3
        i32.load8_s offset=11
        i32.const 0
        i32.lt_s
        select
        local.tee 3
        local.get 3
        call $fn_218
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 1
        i32.const 126299
        i32.const 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 0
        i32.load offset=44
        local.get 0
        i32.load offset=40
        local.tee 5
        i32.sub
        i32.const 12
        i32.div_s
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.const 126299
    i32.const 1
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    block  ;; label = @1
      local.get 0
      i32.load offset=52
      local.tee 10
      local.get 0
      i32.load offset=56
      local.tee 11
      i32.eq
      br_if 0 (;@1;)
      local.get 4
      i32.const 0
      i32.store8 offset=20
      local.get 4
      i32.const 0
      i32.store8 offset=31
      loop  ;; label = @2
        local.get 10
        i32.load offset=4
        local.set 6
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 10
                    i32.load
                    br_table 0 (;@8;) 1 (;@7;) 2 (;@6;) 3 (;@5;) 4 (;@4;) 5 (;@3;)
                  end
                  local.get 1
                  local.get 4
                  i32.load offset=20
                  local.get 4
                  i32.const 20
                  i32.add
                  local.get 4
                  i32.load8_s offset=31
                  i32.const 0
                  i32.lt_s
                  select
                  local.tee 2
                  local.get 2
                  call $fn_218
                  local.get 1
                  i32.load
                  i32.load offset=8
                  call_indirect (type 5)
                  drop
                  local.get 1
                  i32.const 114726
                  i32.const 5
                  local.get 1
                  i32.load
                  i32.load offset=8
                  call_indirect (type 5)
                  drop
                  local.get 1
                  local.get 6
                  call $fn_494
                  br 4 (;@3;)
                end
                local.get 10
                i32.load offset=8
                local.set 8
                local.get 0
                i32.load offset=28
                local.set 2
                local.get 1
                local.get 4
                i32.load offset=20
                local.get 4
                i32.const 20
                i32.add
                local.get 4
                i32.load8_s offset=31
                i32.const 0
                i32.lt_s
                select
                local.tee 3
                local.get 3
                call $fn_218
                local.get 1
                i32.load
                i32.load offset=8
                call_indirect (type 5)
                drop
                local.get 1
                local.get 2
                local.get 6
                i32.const 36
                i32.mul
                local.tee 9
                i32.add
                local.tee 2
                i32.load
                local.get 2
                local.get 2
                i32.load8_s offset=11
                i32.const 0
                i32.lt_s
                select
                local.tee 2
                local.get 2
                call $fn_218
                local.get 1
                i32.load
                i32.load offset=8
                call_indirect (type 5)
                drop
                local.get 4
                i32.const 8
                i32.add
                local.set 3
                global.get 0
                i32.const 80
                i32.sub
                local.tee 2
                global.set 0
                block  ;; label = @7
                  local.get 9
                  local.get 0
                  i32.load offset=28
                  i32.add
                  local.tee 5
                  i32.load8_u offset=13
                  local.tee 7
                  i32.const 2
                  i32.ge_u
                  if  ;; label = @8
                    local.get 2
                    i32.const 20
                    i32.add
                    local.tee 9
                    local.get 5
                    i32.load8_u offset=14
                    local.get 7
                    i32.div_u
                    call $fn_383
                    local.get 2
                    local.get 9
                    i32.const 70310
                    i32.const 1
                    call $fn_260
                    local.tee 7
                    i32.load offset=8
                    i32.store offset=40
                    local.get 2
                    local.get 7
                    i64.load align=4
                    i64.store offset=32
                    local.get 7
                    i64.const 0
                    i64.store align=4
                    local.get 7
                    i32.const 0
                    i32.store offset=8
                    local.get 2
                    local.get 2
                    i32.const 32
                    i32.add
                    i32.const 70309
                    i32.const 2
                    call $fn_212
                    local.tee 7
                    i32.load offset=8
                    i32.store offset=56
                    local.get 2
                    local.get 7
                    i64.load align=4
                    i64.store offset=48
                    local.get 7
                    i64.const 0
                    i64.store align=4
                    local.get 7
                    i32.const 0
                    i32.store offset=8
                    local.get 2
                    i32.const 8
                    i32.add
                    local.tee 7
                    local.get 5
                    i32.load8_u offset=14
                    local.get 5
                    i32.load8_u offset=13
                    i32.rem_u
                    call $fn_383
                    local.get 2
                    local.get 2
                    i32.const 48
                    i32.add
                    local.get 2
                    i32.load offset=8
                    local.get 7
                    local.get 2
                    i32.load8_s offset=19
                    local.tee 5
                    i32.const 0
                    i32.lt_s
                    local.tee 7
                    select
                    local.get 2
                    i32.load offset=12
                    local.get 5
                    local.get 7
                    select
                    call $fn_212
                    local.tee 5
                    i32.load offset=8
                    i32.store offset=72
                    local.get 2
                    local.get 5
                    i64.load align=4
                    i64.store offset=64
                    local.get 5
                    i64.const 0
                    i64.store align=4
                    local.get 5
                    i32.const 0
                    i32.store offset=8
                    local.get 3
                    local.get 2
                    i32.const -64
                    i32.sub
                    i32.const 70302
                    i32.const 1
                    call $fn_212
                    local.tee 5
                    i64.load align=4
                    i64.store align=4
                    local.get 3
                    local.get 5
                    i32.load offset=8
                    i32.store offset=8
                    local.get 5
                    i64.const 0
                    i64.store align=4
                    local.get 5
                    i32.const 0
                    i32.store offset=8
                    local.get 2
                    i32.load8_s offset=75
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 2
                      i32.load offset=72
                      drop
                      local.get 2
                      i32.load offset=64
                      call $free
                    end
                    local.get 2
                    i32.load8_s offset=19
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 2
                      i32.load offset=16
                      drop
                      local.get 2
                      i32.load offset=8
                      call $free
                    end
                    local.get 2
                    i32.load8_s offset=59
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 2
                      i32.load offset=56
                      drop
                      local.get 2
                      i32.load offset=48
                      call $free
                    end
                    local.get 2
                    i32.load8_s offset=43
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 2
                      i32.load offset=40
                      drop
                      local.get 2
                      i32.load offset=32
                      call $free
                    end
                    local.get 2
                    i32.load8_s offset=31
                    i32.const 0
                    i32.ge_s
                    br_if 1 (;@7;)
                    local.get 2
                    i32.load offset=28
                    drop
                    local.get 2
                    i32.load offset=20
                    call $free
                    br 1 (;@7;)
                  end
                  local.get 5
                  i32.load8_u offset=12
                  i32.const 2
                  i32.ge_u
                  if  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 5
                              i32.load8_u offset=14
                              br_table 0 (;@13;) 1 (;@12;) 2 (;@11;) 3 (;@10;) 4 (;@9;)
                            end
                            local.get 3
                            i32.const 0
                            i32.store8 offset=2
                            local.get 3
                            i32.const 30766
                            i32.store16
                            local.get 3
                            i32.const 2
                            i32.store8 offset=11
                            br 5 (;@7;)
                          end
                          local.get 3
                          i32.const 0
                          i32.store8 offset=2
                          local.get 3
                          i32.const 31022
                          i32.store16
                          local.get 3
                          i32.const 2
                          i32.store8 offset=11
                          br 4 (;@7;)
                        end
                        local.get 3
                        i32.const 0
                        i32.store8 offset=2
                        local.get 3
                        i32.const 31278
                        i32.store16
                        local.get 3
                        i32.const 2
                        i32.store8 offset=11
                        br 3 (;@7;)
                      end
                      local.get 3
                      i32.const 0
                      i32.store8 offset=2
                      local.get 3
                      i32.const 30510
                      i32.store16
                      local.get 3
                      i32.const 2
                      i32.store8 offset=11
                      br 2 (;@7;)
                    end
                    local.get 3
                    i32.const 5
                    i32.store8 offset=11
                    local.get 3
                    i32.const 0
                    i32.store8 offset=5
                    local.get 3
                    i32.const 70281
                    i32.load align=1
                    i32.store align=1
                    local.get 3
                    i32.const 70285
                    i32.load8_u
                    i32.store8 offset=4
                    br 1 (;@7;)
                  end
                  local.get 3
                  i64.const 0
                  i64.store align=4
                  local.get 3
                  i32.const 0
                  i32.store offset=8
                end
                local.get 2
                i32.const 80
                i32.add
                global.set 0
                local.get 1
                local.get 4
                i32.load offset=8
                local.get 3
                local.get 4
                i32.load8_s offset=19
                i32.const 0
                i32.lt_s
                select
                local.tee 2
                local.get 2
                call $fn_218
                local.get 1
                i32.load
                i32.load offset=8
                call_indirect (type 5)
                drop
                local.get 4
                i32.load8_s offset=19
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 4
                  i32.load offset=16
                  drop
                  local.get 4
                  i32.load offset=8
                  call $free
                end
                local.get 1
                i32.const 115490
                i32.const 3
                local.get 1
                i32.load
                i32.load offset=8
                call_indirect (type 5)
                drop
                local.get 4
                i32.const 8
                i32.add
                local.tee 7
                local.set 2
                global.get 0
                i32.const 48
                i32.sub
                local.tee 5
                global.set 0
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 5
                      block (result f64)  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load offset=28
                              local.get 6
                              i32.const 36
                              i32.mul
                              i32.add
                              i32.load8_u offset=20
                              local.tee 3
                              br_table 0 (;@13;) 1 (;@12;) 2 (;@11;) 1 (;@12;)
                            end
                            local.get 8
                            f32.reinterpret_i32
                            f64.promote_f32
                            br 2 (;@10;)
                          end
                          local.get 8
                          f64.convert_i32_s
                          local.get 3
                          i32.const 3
                          i32.ne
                          br_if 1 (;@10;)
                          drop
                          local.get 2
                          i32.const 4
                          i32.const 5
                          local.get 8
                          select
                          local.tee 3
                          i32.store8 offset=11
                          local.get 3
                          if  ;; label = @12
                            local.get 2
                            i32.const 58527
                            i32.const 59127
                            local.get 8
                            select
                            local.get 3
                            memory.copy
                          end
                          local.get 2
                          local.get 3
                          i32.add
                          i32.const 0
                          i32.store8
                          br 2 (;@9;)
                        end
                        local.get 8
                        f64.convert_i32_u
                      end
                      f64.store
                      local.get 5
                      i32.const 16
                      i32.add
                      local.tee 3
                      i32.const 32
                      i32.const 57609
                      local.get 5
                      call $via_path_to_svg_796
                      drop
                      local.get 3
                      call $fn_218
                      local.tee 6
                      i32.const 2147483640
                      i32.ge_u
                      br_if 1 (;@8;)
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 6
                          i32.const 11
                          i32.ge_u
                          if  ;; label = @12
                            local.get 6
                            i32.const 7
                            i32.or
                            local.tee 8
                            i32.const 1
                            i32.add
                            call $allocate_or_abort_207
                            local.set 3
                            local.get 2
                            local.get 8
                            i32.const 2147483647
                            i32.sub
                            i32.store offset=8
                            local.get 2
                            local.get 3
                            i32.store
                            local.get 2
                            local.get 6
                            i32.store offset=4
                            local.get 3
                            local.set 2
                            br 1 (;@11;)
                          end
                          local.get 2
                          local.get 6
                          i32.store8 offset=11
                          local.get 6
                          i32.eqz
                          br_if 1 (;@10;)
                        end
                        local.get 6
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 2
                        local.get 5
                        i32.const 16
                        i32.add
                        local.get 6
                        memory.copy
                      end
                      local.get 2
                      local.get 6
                      i32.add
                      i32.const 0
                      i32.store8
                    end
                    local.get 5
                    i32.const 48
                    i32.add
                    global.set 0
                    br 1 (;@7;)
                  end
                  call $fn_225
                  unreachable
                end
                local.get 1
                local.get 4
                i32.load offset=8
                local.get 7
                local.get 4
                i32.load8_s offset=19
                i32.const 0
                i32.lt_s
                select
                local.tee 2
                local.get 2
                call $fn_218
                local.get 1
                i32.load
                i32.load offset=8
                call_indirect (type 5)
                drop
                local.get 4
                i32.load8_s offset=19
                i32.const 0
                i32.ge_s
                br_if 3 (;@3;)
                local.get 4
                i32.load offset=16
                drop
                local.get 4
                i32.load offset=8
                call $free
                br 3 (;@3;)
              end
              local.get 1
              local.get 4
              i32.load offset=20
              local.get 4
              i32.const 20
              i32.add
              local.tee 3
              local.get 4
              i32.load8_s offset=31
              i32.const 0
              i32.lt_s
              select
              local.tee 2
              local.get 2
              call $fn_218
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              drop
              local.get 1
              i32.const 114238
              i32.const 6
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              drop
              local.get 1
              local.get 0
              i32.load offset=40
              local.get 6
              i32.const 12
              i32.mul
              i32.add
              local.tee 2
              i32.load
              local.get 2
              local.get 2
              i32.load8_s offset=11
              i32.const 0
              i32.lt_s
              select
              local.tee 2
              local.get 2
              call $fn_218
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              drop
              local.get 3
              i32.const 115967
              i32.const 2
              call $fn_212
              drop
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 4
              i32.load offset=24
              local.get 4
              i32.load8_s offset=31
              local.tee 3
              local.get 3
              i32.const 0
              i32.lt_s
              select
              local.tee 2
              i32.const 1
              i32.le_u
              if  ;; label = @6
                local.get 4
                i32.const 20
                i32.add
                i32.const -2
                call $fn_3646
                br 1 (;@5;)
              end
              local.get 2
              i32.const 2
              i32.sub
              local.set 2
              block (result i32)  ;; label = @6
                local.get 3
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 4
                  local.get 2
                  i32.store offset=24
                  local.get 4
                  i32.load offset=20
                  br 1 (;@6;)
                end
                local.get 4
                local.get 2
                i32.const 127
                i32.and
                i32.store8 offset=31
                local.get 4
                i32.const 20
                i32.add
              end
              local.get 2
              i32.add
              i32.const 0
              i32.store8
            end
            local.get 1
            local.get 4
            i32.load offset=20
            local.get 4
            i32.const 20
            i32.add
            local.get 4
            i32.load8_s offset=31
            i32.const 0
            i32.lt_s
            select
            local.tee 2
            local.get 2
            call $fn_218
            local.get 1
            i32.load
            i32.load offset=8
            call_indirect (type 5)
            drop
            local.get 1
            i32.const 114193
            i32.const 5
            local.get 1
            i32.load
            i32.load offset=8
            call_indirect (type 5)
            drop
            local.get 1
            local.get 0
            i32.load offset=40
            local.get 6
            i32.const 12
            i32.mul
            i32.add
            local.tee 2
            i32.load
            local.get 2
            local.get 2
            i32.load8_s offset=11
            i32.const 0
            i32.lt_s
            select
            local.tee 2
            local.get 2
            call $fn_218
            local.get 1
            i32.load
            i32.load offset=8
            call_indirect (type 5)
            drop
            br 1 (;@3;)
          end
          local.get 6
          local.set 8
          local.get 6
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 4
              i32.load offset=24
              local.get 4
              i32.load8_s offset=31
              local.tee 2
              local.get 2
              i32.const 0
              i32.lt_s
              local.tee 3
              select
              i32.const 1
              i32.sub
              local.set 2
              block (result i32)  ;; label = @6
                local.get 3
                if  ;; label = @7
                  local.get 4
                  local.get 2
                  i32.store offset=24
                  local.get 4
                  i32.load offset=20
                  br 1 (;@6;)
                end
                local.get 4
                local.get 2
                i32.const 127
                i32.and
                i32.store8 offset=31
                local.get 4
                i32.const 20
                i32.add
              end
              local.get 2
              i32.add
              i32.const 0
              i32.store8
              local.get 8
              i32.const 1
              i32.add
              local.tee 8
              br_if 0 (;@5;)
            end
          end
          local.get 1
          local.get 4
          i32.load offset=20
          local.get 4
          i32.const 20
          i32.add
          local.get 4
          i32.load8_s offset=31
          i32.const 0
          i32.lt_s
          select
          local.tee 2
          local.get 2
          call $fn_218
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          drop
          local.get 1
          i32.const 114715
          i32.const 6
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          drop
          local.get 1
          i32.const 108468
          i32.const 126303
          local.get 6
          i32.const 0
          i32.ge_s
          local.tee 2
          select
          local.get 2
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          drop
          local.get 1
          local.get 6
          call $fn_494
          local.get 6
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          loop  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block (result i32)  ;; label = @10
                        local.get 4
                        i32.load8_s offset=31
                        local.tee 3
                        i32.const 0
                        i32.ge_s
                        if  ;; label = @11
                          i32.const 10
                          local.set 2
                          local.get 3
                          i32.const 10
                          i32.ne
                          br_if 5 (;@6;)
                          local.get 4
                          i32.const 20
                          i32.add
                          local.set 7
                          i32.const 24
                          br 1 (;@10;)
                        end
                        local.get 4
                        i32.load offset=24
                        local.tee 2
                        local.get 4
                        i32.load offset=28
                        i32.const 2147483647
                        i32.and
                        local.tee 8
                        i32.const 1
                        i32.sub
                        local.tee 3
                        i32.ne
                        if  ;; label = @11
                          local.get 4
                          i32.load offset=20
                          local.set 5
                          br 3 (;@8;)
                        end
                        local.get 8
                        i32.const 2147483640
                        i32.eq
                        br_if 3 (;@7;)
                        i32.const 2147483639
                        local.set 9
                        local.get 4
                        i32.load offset=20
                        local.set 7
                        local.get 3
                        i32.const 1073741810
                        i32.gt_u
                        if  ;; label = @11
                          local.get 3
                          local.set 2
                          br 2 (;@9;)
                        end
                        local.get 3
                        i32.eqz
                        if  ;; label = @11
                          i32.const 0
                          local.set 2
                          i32.const 11
                          br 1 (;@10;)
                        end
                        i32.const 11
                        local.get 3
                        local.tee 2
                        i32.const 1
                        i32.shl
                        i32.const 7
                        i32.or
                        i32.const 1
                        i32.add
                        local.get 2
                        i32.const 6
                        i32.lt_u
                        select
                      end
                      local.set 9
                      local.get 2
                      i32.const 1
                      i32.add
                      local.set 8
                    end
                    local.get 9
                    call $allocate_or_abort_207
                    local.set 5
                    block  ;; label = @9
                      local.get 2
                      i32.eqz
                      local.tee 3
                      br_if 0 (;@9;)
                      local.get 3
                      br_if 0 (;@9;)
                      local.get 5
                      local.get 7
                      local.get 2
                      memory.copy
                    end
                    local.get 8
                    i32.const 11
                    i32.ne
                    if  ;; label = @9
                      local.get 7
                      call $free
                    end
                    local.get 4
                    local.get 5
                    i32.store offset=20
                    local.get 4
                    local.get 9
                    i32.const -2147483648
                    i32.or
                    i32.store offset=28
                  end
                  local.get 4
                  local.get 2
                  i32.const 1
                  i32.add
                  i32.store offset=24
                  br 2 (;@5;)
                end
                call $fn_225
                unreachable
              end
              local.get 4
              local.get 3
              i32.const 1
              i32.add
              i32.const 127
              i32.and
              i32.store8 offset=31
              local.get 4
              i32.const 20
              i32.add
              local.set 5
              local.get 3
              local.set 2
            end
            local.get 2
            local.get 5
            i32.add
            i32.const 32
            i32.store16 align=1
            local.get 6
            i32.const 1
            i32.gt_s
            local.get 6
            i32.const 1
            i32.sub
            local.set 6
            br_if 0 (;@4;)
          end
        end
        local.get 1
        i32.const 126299
        i32.const 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 10
        i32.const 12
        i32.add
        local.tee 10
        local.get 11
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 4
      i32.load8_s offset=31
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=28
      drop
      local.get 4
      i32.load offset=20
      call $free
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 9814
  ;; Public source: SkMemoryStream::getLength() const | src/core/SkStream.cpp | match: exact
  ;; Initial table slot: 41
  (func $fn_9814 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=4
    i32.load offset=16)
  ;; Function 9815
  ;; Public source: std::__2::__shared_ptr_emplace<SkSL::Context, std::__2::allocator<SkSL::Context>>::~__shared_ptr_emplace() | match: likely
  ;; Initial table slot: 2663
  (func $fn_9815 (type 0) (param i32)
    local.get 0
    i32.const 935892
    i32.store
    local.get 0
    call $free)
  ;; Function 9816
  ;; Public source: std::__2::__shared_ptr_emplace<SkSL::Context, std::__2::allocator<SkSL::Context>>::~__shared_ptr_emplace() | src/sksl/SkSLCompiler.cpp | match: exact
  ;; Initial table slot: 2662
  (func $fn_9816 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 935892
    i32.store
    local.get 0)
  ;; Function 9817
  ;; Public source: SkSL::Compiler::CompilerErrorReporter::handleError(std::__2::basic_string_view<char, std::__2::char_traits<char>>, SkSL::Position) | src/sksl/SkSLCompiler.cpp | match: exact
  ;; Initial table slot: 2661
  (func $fn_9817 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    local.get 0
    i32.load offset=16
    local.set 0
    local.get 7
    local.get 1
    i64.load align=4
    local.tee 17
    i64.store offset=24
    local.get 7
    local.get 2
    i32.load
    local.tee 1
    i32.store offset=20
    local.get 7
    local.get 17
    i64.store offset=8
    local.get 7
    local.get 1
    i32.store offset=4
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    local.get 0
    i32.const 40
    i32.add
    local.tee 11
    i32.const 115517
    i32.const 7
    call $fn_212
    drop
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 7
          i32.load offset=4
          i32.const 16777215
          i32.and
          i32.const 16777215
          i32.ne
          if  ;; label = @4
            local.get 0
            i32.load offset=20
            i32.load offset=8
            local.tee 0
            i32.load offset=4
            local.set 12
            local.get 3
            local.get 0
            i32.load offset=8
            local.tee 10
            i32.store offset=60
            local.get 3
            local.get 12
            i32.store offset=56
            local.get 3
            local.get 3
            i64.load offset=56 align=4
            i64.store
            local.get 7
            i32.load offset=4
            i32.const -1
            local.set 2
            block  ;; label = @5
              local.get 7
              i32.load offset=4
              local.tee 0
              i32.const 16777215
              i32.and
              i32.const 16777215
              i32.eq
              br_if 0 (;@5;)
              local.get 3
              i32.load
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1
              local.set 2
              local.get 3
              i32.load offset=4
              local.tee 1
              local.get 0
              i32.const 8
              i32.shl
              i32.const 8
              i32.shr_s
              local.tee 0
              local.get 0
              local.get 1
              i32.gt_s
              select
              local.tee 0
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              i32.const 0
              local.set 1
              local.get 0
              i32.const 4
              i32.ge_u
              if  ;; label = @6
                local.get 0
                i32.const 2147483644
                i32.and
                local.set 1
                v128.const i32x4 0x00000001 0x00000000 0x00000000 0x00000000
                local.set 16
                i32.const 0
                local.set 2
                loop  ;; label = @7
                  local.get 16
                  local.get 2
                  local.get 4
                  i32.add
                  v128.load32_zero align=1
                  v128.const i32x4 0x0a0a0a0a 0x0a0a0a0a 0x0a0a0a0a 0x0a0a0a0a
                  i8x16.eq
                  local.get 16
                  i8x16.shuffle 0 0 0 0 1 0 0 0 2 0 0 0 3 0 0 0
                  v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
                  v128.and
                  i32x4.add
                  local.set 16
                  local.get 2
                  i32.const 4
                  i32.add
                  local.tee 2
                  local.get 1
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 16
                local.get 16
                local.get 16
                i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                i32x4.add
                local.tee 16
                local.get 16
                local.get 16
                i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                i32x4.add
                i32x4.extract_lane 0
                local.set 2
                local.get 0
                local.get 1
                i32.eq
                br_if 1 (;@5;)
              end
              loop  ;; label = @6
                local.get 2
                local.get 1
                local.get 4
                i32.add
                i32.load8_u
                i32.const 10
                i32.eq
                i32.add
                local.set 2
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                local.get 0
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 3
            i32.const 24
            i32.add
            local.tee 0
            local.get 2
            call $fn_383
            local.get 3
            local.get 0
            i32.const 115624
            i32.const 2
            call $fn_212
            local.tee 0
            i32.load offset=8
            i32.store offset=48
            local.get 3
            local.get 0
            i64.load align=4
            i64.store offset=40
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 0
            i32.store offset=8
            local.get 11
            local.get 3
            i32.load offset=40
            local.get 3
            i32.const 40
            i32.add
            local.get 3
            i32.load8_s offset=51
            local.tee 0
            i32.const 0
            i32.lt_s
            local.tee 1
            select
            local.get 3
            i32.load offset=44
            local.get 0
            local.get 1
            select
            call $fn_212
            drop
            local.get 3
            i32.load8_s offset=51
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 3
              i32.load offset=48
              drop
              local.get 3
              i32.load offset=40
              call $free
            end
            local.get 3
            i32.load8_s offset=35
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 3
              i32.load offset=32
              drop
              local.get 3
              i32.load offset=24
              call $free
            end
            local.get 7
            i32.load offset=12
            local.tee 1
            i32.const 2147483640
            i32.ge_u
            br_if 2 (;@2;)
            local.get 7
            i32.load offset=8
            local.set 2
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.const 11
                i32.ge_u
                if  ;; label = @7
                  local.get 1
                  i32.const 7
                  i32.or
                  local.tee 4
                  i32.const 1
                  i32.add
                  call $allocate_or_abort_207
                  local.set 0
                  local.get 3
                  local.get 4
                  i32.const 2147483647
                  i32.sub
                  i32.store offset=32
                  local.get 3
                  local.get 0
                  i32.store offset=24
                  local.get 3
                  local.get 1
                  i32.store offset=28
                  br 1 (;@6;)
                end
                local.get 3
                local.get 1
                i32.store8 offset=35
                local.get 3
                i32.const 24
                i32.add
                local.set 0
                local.get 1
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 2
              local.get 1
              memory.copy
            end
            local.get 0
            local.get 1
            i32.add
            i32.const 0
            i32.store8
            local.get 3
            local.get 3
            i32.const 24
            i32.add
            i32.const 126299
            i32.const 1
            call $fn_212
            local.tee 0
            i32.load offset=8
            i32.store offset=48
            local.get 3
            local.get 0
            i64.load align=4
            i64.store offset=40
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 0
            i32.store offset=8
            local.get 11
            local.get 3
            i32.load offset=40
            local.get 3
            i32.const 40
            i32.add
            local.get 3
            i32.load8_s offset=51
            local.tee 0
            i32.const 0
            i32.lt_s
            local.tee 1
            select
            local.get 3
            i32.load offset=44
            local.get 0
            local.get 1
            select
            call $fn_212
            drop
            local.get 3
            i32.load8_s offset=51
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 3
              i32.load offset=48
              drop
              local.get 3
              i32.load offset=40
              call $free
            end
            local.get 3
            i32.load8_s offset=35
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 3
              i32.load offset=32
              drop
              local.get 3
              i32.load offset=24
              call $free
            end
            i32.const 8
            i32.shl
            i32.const 8
            i32.shr_s
            local.get 10
            i32.ge_s
            br_if 1 (;@3;)
            local.get 7
            i32.load offset=4
            local.tee 6
            i32.const 8
            i32.shl
            local.tee 0
            i32.const 31
            i32.shr_s
            local.get 0
            i32.const 8
            i32.shr_s
            local.tee 1
            i32.and
            local.set 4
            local.get 1
            local.set 0
            loop  ;; label = @5
              block  ;; label = @6
                local.get 0
                local.tee 2
                i32.const 0
                i32.le_s
                if  ;; label = @7
                  local.get 4
                  local.set 2
                  br 1 (;@6;)
                end
                local.get 12
                local.get 2
                i32.const 1
                i32.sub
                local.tee 0
                i32.add
                i32.load8_u
                i32.const 10
                i32.ne
                br_if 1 (;@5;)
              end
            end
            local.get 3
            i32.const 0
            i32.store offset=48
            local.get 3
            i64.const 0
            i64.store offset=40
            local.get 3
            i32.const 0
            i32.store offset=32
            local.get 3
            i64.const 0
            i64.store offset=24
            i32.const 0
            local.set 0
            local.get 1
            local.get 2
            i32.sub
            i32.const 101
            i32.ge_s
            if  ;; label = @5
              local.get 3
              i32.const 3
              i32.store8 offset=51
              local.get 3
              i32.const 0
              i32.store8 offset=43
              local.get 3
              i32.const 3
              i32.store8 offset=35
              local.get 3
              i32.const 108325
              i32.load16_u align=1
              i32.store16 offset=40
              local.get 3
              i32.const 115966
              i32.load16_u align=1
              i32.store16 offset=24
              local.get 3
              i32.const 108327
              i32.load8_u
              i32.store8 offset=42
              local.get 3
              i32.const 115968
              i32.load8_u
              i32.store8 offset=26
              local.get 1
              i32.const 100
              i32.sub
              local.set 2
              i32.const 3
              local.set 0
            end
            i32.const 120909
            i32.const 126299
            local.get 6
            i32.const 24
            i32.shr_u
            local.get 1
            i32.add
            i32.const 100
            i32.add
            local.tee 1
            local.get 10
            i32.lt_s
            local.tee 4
            select
            local.set 6
            block  ;; label = @5
              local.get 1
              local.get 10
              i32.const 1
              i32.sub
              local.get 4
              select
              local.tee 14
              local.get 2
              i32.le_s
              if  ;; label = @6
                local.get 6
                local.set 1
                br 1 (;@5;)
              end
              local.get 2
              local.set 0
              block  ;; label = @6
                loop  ;; label = @7
                  i32.const 126299
                  local.set 1
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 0
                          local.get 12
                          i32.add
                          i32.load8_u
                          local.tee 15
                          br_table 1 (;@10;) 2 (;@9;) 2 (;@9;) 2 (;@9;) 2 (;@9;) 2 (;@9;) 2 (;@9;) 2 (;@9;) 2 (;@9;) 0 (;@11;) 5 (;@6;) 2 (;@9;)
                        end
                        local.get 3
                        i32.const 40
                        i32.add
                        i32.const 115965
                        i32.const 4
                        call $fn_212
                        drop
                        br 2 (;@8;)
                      end
                      local.get 3
                      i32.const 40
                      i32.add
                      i32.const 115968
                      i32.const 1
                      call $fn_212
                      drop
                      br 1 (;@8;)
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block (result i32)  ;; label = @13
                              local.get 3
                              i32.load8_s offset=51
                              local.tee 4
                              i32.const 0
                              i32.ge_s
                              if  ;; label = @14
                                i32.const 10
                                local.set 1
                                local.get 4
                                i32.const 10
                                i32.ne
                                br_if 4 (;@10;)
                                local.get 3
                                i32.const 40
                                i32.add
                                local.set 9
                                i32.const 24
                                br 1 (;@13;)
                              end
                              local.get 3
                              i32.load offset=44
                              local.tee 1
                              local.get 3
                              i32.load offset=48
                              i32.const 2147483647
                              i32.and
                              local.tee 8
                              i32.const 1
                              i32.sub
                              local.tee 4
                              i32.ne
                              if  ;; label = @14
                                local.get 3
                                i32.load offset=40
                                local.set 5
                                br 3 (;@11;)
                              end
                              local.get 8
                              i32.const 2147483640
                              i32.eq
                              br_if 11 (;@2;)
                              i32.const 2147483639
                              local.set 13
                              local.get 3
                              i32.load offset=40
                              local.set 9
                              local.get 4
                              i32.const 1073741810
                              i32.gt_u
                              if  ;; label = @14
                                local.get 4
                                local.set 1
                                br 2 (;@12;)
                              end
                              local.get 4
                              i32.eqz
                              if  ;; label = @14
                                i32.const 0
                                local.set 1
                                i32.const 11
                                br 1 (;@13;)
                              end
                              i32.const 11
                              local.get 4
                              local.tee 1
                              i32.const 1
                              i32.shl
                              i32.const 7
                              i32.or
                              i32.const 1
                              i32.add
                              local.get 1
                              i32.const 6
                              i32.lt_u
                              select
                            end
                            local.set 13
                            local.get 1
                            i32.const 1
                            i32.add
                            local.set 8
                          end
                          local.get 13
                          call $allocate_or_abort_207
                          local.set 5
                          block  ;; label = @12
                            local.get 1
                            i32.eqz
                            local.tee 4
                            br_if 0 (;@12;)
                            local.get 4
                            br_if 0 (;@12;)
                            local.get 5
                            local.get 9
                            local.get 1
                            memory.copy
                          end
                          local.get 8
                          i32.const 11
                          i32.ne
                          if  ;; label = @12
                            local.get 9
                            call $free
                          end
                          local.get 3
                          local.get 5
                          i32.store offset=40
                          local.get 3
                          local.get 13
                          i32.const -2147483648
                          i32.or
                          i32.store offset=48
                        end
                        local.get 3
                        local.get 1
                        i32.const 1
                        i32.add
                        i32.store offset=44
                        br 1 (;@9;)
                      end
                      local.get 3
                      local.get 4
                      i32.const 1
                      i32.add
                      i32.const 127
                      i32.and
                      i32.store8 offset=51
                      local.get 3
                      i32.const 40
                      i32.add
                      local.set 5
                      local.get 4
                      local.set 1
                    end
                    local.get 1
                    local.get 5
                    i32.add
                    local.tee 1
                    i32.const 0
                    i32.store8 offset=1
                    local.get 1
                    local.get 15
                    i32.store8
                  end
                  local.get 0
                  i32.const 1
                  i32.add
                  local.tee 0
                  local.get 14
                  i32.lt_s
                  br_if 0 (;@7;)
                end
                local.get 6
                local.set 1
              end
              local.get 3
              i32.load offset=44
              local.set 5
              local.get 3
              i32.load8_u offset=51
              local.set 0
            end
            local.get 5
            local.get 0
            i32.const 255
            i32.and
            local.get 0
            i32.extend8_s
            local.tee 8
            i32.const 0
            i32.lt_s
            select
            local.tee 4
            local.get 1
            call $fn_218
            local.tee 6
            i32.add
            local.tee 0
            i32.const 2147483640
            i32.ge_u
            br_if 2 (;@2;)
            block  ;; label = @5
              local.get 0
              i32.const 10
              i32.le_u
              if  ;; label = @6
                local.get 3
                i32.const 0
                i32.store offset=16
                local.get 3
                i64.const 0
                i64.store offset=8
                local.get 3
                local.get 0
                i32.store8 offset=19
                local.get 3
                i32.const 8
                i32.add
                local.set 5
                br 1 (;@5;)
              end
              local.get 0
              i32.const 7
              i32.or
              local.tee 9
              i32.const 1
              i32.add
              call $allocate_or_abort_207
              local.set 5
              local.get 3
              local.get 0
              i32.store offset=12
              local.get 3
              local.get 5
              i32.store offset=8
              local.get 3
              local.get 9
              i32.const 2147483647
              i32.sub
              i32.store offset=16
            end
            block  ;; label = @5
              local.get 4
              i32.eqz
              local.tee 0
              br_if 0 (;@5;)
              local.get 0
              br_if 0 (;@5;)
              local.get 5
              local.get 3
              i32.load offset=40
              local.get 3
              i32.const 40
              i32.add
              local.get 8
              i32.const 0
              i32.lt_s
              select
              local.get 4
              memory.copy
            end
            local.get 4
            local.get 5
            i32.add
            local.set 0
            block  ;; label = @5
              local.get 6
              i32.eqz
              local.tee 4
              br_if 0 (;@5;)
              local.get 4
              br_if 0 (;@5;)
              local.get 0
              local.get 1
              local.get 6
              memory.copy
            end
            local.get 0
            local.get 6
            i32.add
            i32.const 0
            i32.store8
            local.get 11
            local.get 3
            i32.load offset=8
            local.get 3
            i32.const 8
            i32.add
            local.get 3
            i32.load8_s offset=19
            local.tee 0
            i32.const 0
            i32.lt_s
            local.tee 1
            select
            local.get 3
            i32.load offset=12
            local.get 0
            local.get 1
            select
            call $fn_212
            drop
            local.get 3
            i32.load8_s offset=19
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 3
              i32.load offset=16
              drop
              local.get 3
              i32.load offset=8
              call $free
            end
            block  ;; label = @5
              local.get 2
              local.get 10
              i32.ge_s
              br_if 0 (;@5;)
              loop  ;; label = @6
                local.get 2
                local.get 7
                i32.load offset=4
                local.tee 0
                i32.const 8
                i32.shl
                i32.const 8
                i32.shr_s
                local.tee 6
                local.get 0
                i32.const 24
                i32.shr_u
                i32.add
                local.tee 0
                i32.ge_s
                br_if 1 (;@5;)
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        local.get 12
                        i32.add
                        i32.load8_u
                        i32.const 9
                        i32.sub
                        br_table 0 (;@10;) 1 (;@9;) 2 (;@8;)
                      end
                      local.get 3
                      i32.const 24
                      i32.add
                      i32.const 115965
                      i32.const 70226
                      local.get 2
                      local.get 6
                      i32.lt_s
                      select
                      i32.const 4
                      call $fn_212
                      drop
                      br 2 (;@7;)
                    end
                    local.get 3
                    i32.const 24
                    i32.add
                    i32.const 108325
                    i32.const 70229
                    local.get 0
                    local.get 2
                    i32.const 1
                    i32.add
                    i32.gt_s
                    local.tee 0
                    select
                    i32.const 3
                    i32.const 1
                    local.get 0
                    select
                    call $fn_212
                    drop
                    local.get 10
                    local.set 2
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block (result i32)  ;; label = @12
                            local.get 3
                            i32.load8_s offset=35
                            local.tee 4
                            i32.const 0
                            i32.ge_s
                            if  ;; label = @13
                              i32.const 10
                              local.set 0
                              local.get 4
                              i32.const 10
                              i32.ne
                              br_if 4 (;@9;)
                              local.get 3
                              i32.const 24
                              i32.add
                              local.set 8
                              i32.const 24
                              br 1 (;@12;)
                            end
                            local.get 3
                            i32.load offset=28
                            local.tee 0
                            local.get 3
                            i32.load offset=32
                            i32.const 2147483647
                            i32.and
                            local.tee 4
                            i32.const 1
                            i32.sub
                            local.tee 1
                            i32.ne
                            if  ;; label = @13
                              local.get 3
                              i32.load offset=24
                              local.set 1
                              br 3 (;@10;)
                            end
                            local.get 4
                            i32.const 2147483640
                            i32.eq
                            br_if 10 (;@2;)
                            i32.const 2147483639
                            local.set 5
                            local.get 3
                            i32.load offset=24
                            local.set 8
                            local.get 1
                            i32.const 1073741810
                            i32.gt_u
                            if  ;; label = @13
                              local.get 1
                              local.set 0
                              br 2 (;@11;)
                            end
                            local.get 1
                            i32.eqz
                            if  ;; label = @13
                              i32.const 0
                              local.set 0
                              i32.const 11
                              br 1 (;@12;)
                            end
                            i32.const 11
                            local.get 1
                            local.tee 0
                            i32.const 1
                            i32.shl
                            i32.const 7
                            i32.or
                            i32.const 1
                            i32.add
                            local.get 0
                            i32.const 6
                            i32.lt_u
                            select
                          end
                          local.set 5
                          local.get 0
                          i32.const 1
                          i32.add
                          local.set 4
                        end
                        local.get 5
                        call $allocate_or_abort_207
                        local.set 1
                        block  ;; label = @11
                          local.get 0
                          i32.eqz
                          local.tee 9
                          br_if 0 (;@11;)
                          local.get 9
                          br_if 0 (;@11;)
                          local.get 1
                          local.get 8
                          local.get 0
                          memory.copy
                        end
                        local.get 4
                        i32.const 11
                        i32.ne
                        if  ;; label = @11
                          local.get 8
                          call $free
                        end
                        local.get 3
                        local.get 1
                        i32.store offset=24
                        local.get 3
                        local.get 5
                        i32.const -2147483648
                        i32.or
                        i32.store offset=32
                      end
                      local.get 3
                      local.get 0
                      i32.const 1
                      i32.add
                      i32.store offset=28
                      br 1 (;@8;)
                    end
                    local.get 3
                    local.get 4
                    i32.const 1
                    i32.add
                    i32.const 127
                    i32.and
                    i32.store8 offset=35
                    local.get 3
                    i32.const 24
                    i32.add
                    local.set 1
                    local.get 4
                    local.set 0
                  end
                  local.get 0
                  local.get 1
                  i32.add
                  local.tee 0
                  i32.const 0
                  i32.store8 offset=1
                  local.get 0
                  i32.const 32
                  i32.const 94
                  local.get 2
                  local.get 6
                  i32.lt_s
                  select
                  i32.store8
                end
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                local.get 10
                i32.lt_s
                br_if 0 (;@6;)
              end
            end
            local.get 3
            i32.load offset=28
            local.get 3
            i32.load8_s offset=35
            local.tee 4
            local.get 4
            i32.const 0
            i32.lt_s
            select
            local.tee 1
            i32.const 1
            i32.add
            local.tee 2
            i32.const 2147483640
            i32.ge_u
            br_if 2 (;@2;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.const 11
                i32.ge_u
                if  ;; label = @7
                  local.get 2
                  i32.const 7
                  i32.or
                  local.tee 6
                  i32.const 1
                  i32.add
                  call $allocate_or_abort_207
                  local.set 0
                  local.get 3
                  local.get 2
                  i32.store offset=12
                  local.get 3
                  local.get 0
                  i32.store offset=8
                  local.get 3
                  local.get 6
                  i32.const 2147483647
                  i32.sub
                  i32.store offset=16
                  br 1 (;@6;)
                end
                local.get 3
                i32.const 0
                i32.store offset=16
                local.get 3
                i64.const 0
                i64.store offset=8
                local.get 3
                local.get 2
                i32.store8 offset=19
                local.get 3
                i32.const 8
                i32.add
                local.set 0
                local.get 1
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 3
              i32.load offset=24
              local.get 3
              i32.const 24
              i32.add
              local.get 4
              i32.const 0
              i32.lt_s
              select
              local.get 1
              memory.copy
            end
            local.get 0
            local.get 1
            i32.add
            i32.const 10
            i32.store16 align=1
            local.get 11
            local.get 3
            i32.load offset=8
            local.get 3
            i32.const 8
            i32.add
            local.get 3
            i32.load8_s offset=19
            local.tee 0
            i32.const 0
            i32.lt_s
            local.tee 1
            select
            local.get 3
            i32.load offset=12
            local.get 0
            local.get 1
            select
            call $fn_212
            drop
            local.get 3
            i32.load8_s offset=19
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 3
              i32.load offset=16
              drop
              local.get 3
              i32.load offset=8
              call $free
            end
            local.get 3
            i32.load8_s offset=35
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 3
              i32.load offset=32
              drop
              local.get 3
              i32.load offset=24
              call $free
            end
            local.get 3
            i32.load8_s offset=51
            i32.const 0
            i32.ge_s
            br_if 1 (;@3;)
            local.get 3
            i32.load offset=48
            drop
            local.get 3
            i32.load offset=40
            call $free
            br 1 (;@3;)
          end
          local.get 7
          i32.load offset=12
          local.tee 1
          i32.const 2147483640
          i32.ge_u
          br_if 1 (;@2;)
          local.get 7
          i32.load offset=8
          local.set 2
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 11
              i32.ge_u
              if  ;; label = @6
                local.get 1
                i32.const 7
                i32.or
                local.tee 4
                i32.const 1
                i32.add
                call $allocate_or_abort_207
                local.set 0
                local.get 3
                local.get 4
                i32.const 2147483647
                i32.sub
                i32.store offset=32
                local.get 3
                local.get 0
                i32.store offset=24
                local.get 3
                local.get 1
                i32.store offset=28
                br 1 (;@5;)
              end
              local.get 3
              local.get 1
              i32.store8 offset=35
              local.get 3
              i32.const 24
              i32.add
              local.set 0
              local.get 1
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            local.get 2
            local.get 1
            memory.copy
          end
          local.get 0
          local.get 1
          i32.add
          i32.const 0
          i32.store8
          local.get 3
          local.get 3
          i32.const 24
          i32.add
          i32.const 126299
          i32.const 1
          call $fn_212
          local.tee 0
          i32.load offset=8
          i32.store offset=48
          local.get 3
          local.get 0
          i64.load align=4
          i64.store offset=40
          local.get 0
          i64.const 0
          i64.store align=4
          local.get 0
          i32.const 0
          i32.store offset=8
          local.get 11
          local.get 3
          i32.load offset=40
          local.get 3
          i32.const 40
          i32.add
          local.get 3
          i32.load8_s offset=51
          local.tee 0
          i32.const 0
          i32.lt_s
          local.tee 1
          select
          local.get 3
          i32.load offset=44
          local.get 0
          local.get 1
          select
          call $fn_212
          drop
          local.get 3
          i32.load8_s offset=51
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 3
            i32.load offset=48
            drop
            local.get 3
            i32.load offset=40
            call $free
          end
          local.get 3
          i32.load8_s offset=35
          i32.const 0
          i32.ge_s
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=32
          drop
          local.get 3
          i32.load offset=24
          call $free
        end
        local.get 3
        i32.const -64
        i32.sub
        global.set 0
        br 1 (;@1;)
      end
      call $fn_225
      unreachable
    end
    local.get 7
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 9818
  ;; Public source: SkMemoryStream::onFork() const | src/core/SkStream.cpp | match: exact
  ;; Initial table slot: 45
  (func $fn_9818 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    local.get 0
    i32.load
    i32.load offset=56
    call_indirect (type 1)
    local.tee 1
    local.get 0
    i32.load offset=8
    local.get 1
    i32.load
    i32.load offset=32
    call_indirect (type 3)
    drop
    local.get 1)
  ;; Function 9819
  ;; Public source: SkSL::eliminate_dead_local_variables(SkSL::Context const&, SkSpan<std::__2::unique_ptr<SkSL::ProgramElement, std::__2::default_delete<SkSL::ProgramElement>>, 4294967295ul>, SkSL::ProgramUsage*)::DeadLocalVariableEliminator::visitStatementPtr(std::__2::unique_ptr<SkSL::Statement, std::__2::default_delete<SkSL::Statement>>&) | src/sksl/transform/SkSLEliminateDeadLocalVariables.cpp | match: exact
  ;; Initial table slot: 2659
  (func $fn_9819 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 8
      i32.load offset=8
      i32.const 24
      i32.ne
      br_if 0 (;@1;)
      i32.const 1
      local.get 8
      i32.load offset=12
      local.tee 4
      i32.const 16
      i32.shr_u
      local.get 4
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
      i32.load offset=12
      local.tee 3
      i32.load offset=28
      local.tee 5
      i32.const 1
      i32.sub
      i32.and
      local.set 2
      local.get 3
      i32.load offset=32
      local.set 7
      loop  ;; label = @2
        block  ;; label = @3
          local.get 7
          local.get 2
          i32.const 20
          i32.mul
          i32.add
          local.tee 3
          i32.load
          local.get 6
          i32.eq
          if  ;; label = @4
            local.get 3
            i32.load offset=4
            local.get 4
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 2
          local.get 5
          i32.const 0
          local.get 2
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.set 2
          br 1 (;@2;)
        end
      end
      local.get 3
      i32.load offset=8
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=12
      br_if 0 (;@1;)
      local.get 4
      i32.load8_u offset=36
      i32.const 2
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 16
      i32.add
      local.set 7
      local.get 0
      i32.load offset=20
      local.tee 3
      i32.const 3
      i32.mul
      local.get 0
      i32.load offset=16
      i32.const 2
      i32.shl
      i32.le_s
      if  ;; label = @2
        local.get 7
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
      block  ;; label = @2
        local.get 3
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 3
        i32.const 1
        i32.sub
        local.get 6
        i32.and
        local.set 2
        local.get 0
        i32.load offset=24
        local.set 10
        loop  ;; label = @3
          local.get 10
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          local.tee 5
          i32.load
          local.tee 11
          i32.eqz
          if  ;; label = @4
            local.get 5
            local.get 6
            i32.store
            local.get 5
            local.get 4
            i32.store offset=4
            local.get 7
            local.get 7
            i32.load
            i32.const 1
            i32.add
            i32.store
            br 2 (;@2;)
          end
          block  ;; label = @4
            local.get 6
            local.get 11
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            i32.load offset=4
            local.get 4
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            local.get 6
            i32.store
            br 2 (;@2;)
          end
          local.get 2
          local.get 3
          i32.const 0
          local.get 2
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.set 2
          local.get 9
          i32.const 1
          i32.add
          local.tee 9
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      call $fn_1040
      local.set 2
      local.get 0
      i32.load offset=12
      local.get 1
      i32.load
      call $fn_1522
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 8
          i32.load offset=24
          local.set 2
          local.get 0
          i32.load offset=8
          local.get 8
          i32.const 0
          i32.store offset=24
          local.get 2
          call $fn_1361
          local.set 2
          local.get 1
          i32.load
          local.set 3
          local.get 1
          local.get 2
          i32.store
          local.get 3
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load
            i32.load offset=4
            call_indirect (type 0)
            local.get 1
            i32.load
            local.set 2
          end
          local.get 0
          i32.load offset=12
          local.get 2
          call $fn_5423
          br 1 (;@2;)
        end
        i32.const 12
        call $fn_245
        local.tee 3
        i64.const 85916123135
        i64.store offset=4 align=4
        local.get 3
        i32.const 935440
        i32.store
        local.get 1
        i32.load
        local.set 2
        local.get 1
        local.get 3
        i32.store
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 2
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 0
      i32.const 1
      i32.store8 offset=4
      local.get 0
      local.get 1
      local.get 0
      i32.load
      i32.load offset=24
      call_indirect (type 3)
      return
    end
    local.get 0
    local.get 8
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 3)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=28
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store8 offset=28
      local.get 1
      i32.load
      local.tee 2
      i32.load offset=8
      i32.const 17
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=12
      call $fn_691
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.get 2
      call $fn_1522
      i32.const 12
      call $fn_245
      local.tee 2
      i32.const 935440
      i32.store
      local.get 2
      i64.const 85916123135
      i64.store offset=4 align=4
      local.get 1
      i32.load
      local.set 0
      local.get 1
      local.get 2
      i32.store
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end)
  ;; Function 9820
  ;; Public source: SkSL::eliminate_dead_local_variables(SkSL::Context const&, SkSpan<std::__2::unique_ptr<SkSL::ProgramElement, std::__2::default_delete<SkSL::ProgramElement>>, 4294967295ul>, SkSL::ProgramUsage*)::DeadLocalVariableEliminator::visitExpressionPtr(std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>&) | src/sksl/transform/SkSLEliminateDeadLocalVariables.cpp | match: exact
  ;; Initial table slot: 2658
  (func $fn_9820 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load
          local.tee 3
          i32.load offset=8
          i32.const 25
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          call $fn_5464
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=20
          local.tee 4
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 1
          local.get 2
          i32.load offset=16
          local.tee 5
          i32.const 16
          i32.shr_u
          local.get 5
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
          local.tee 7
          local.get 4
          i32.const 1
          i32.sub
          i32.and
          local.set 2
          local.get 0
          i32.load offset=24
          local.set 8
          loop  ;; label = @4
            local.get 8
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            local.tee 9
            i32.load
            local.tee 10
            i32.eqz
            br_if 1 (;@3;)
            local.get 7
            local.get 10
            i32.eq
            if  ;; label = @5
              local.get 9
              i32.load offset=4
              local.get 5
              i32.eq
              br_if 3 (;@2;)
            end
            local.get 2
            local.get 4
            i32.const 0
            local.get 2
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 2
            local.get 6
            i32.const 1
            i32.add
            local.tee 6
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 1
        i32.load
        local.set 1
        i32.const 8
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=12
      local.get 1
      i32.load
      call $fn_5422
      local.get 3
      i32.load offset=24
      local.set 2
      local.get 3
      i32.const 0
      i32.store offset=24
      local.get 1
      i32.load
      local.set 3
      local.get 1
      local.get 2
      i32.store
      local.get 3
      if  ;; label = @2
        local.get 3
        local.get 3
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        local.get 1
        i32.load
        local.set 2
      end
      local.get 0
      i32.load offset=12
      local.get 2
      call $fn_5424
      local.get 0
      i32.const 1
      i32.store8 offset=28
      i32.const 20
    end
    local.set 2
    local.get 0
    local.get 1
    local.get 0
    i32.load
    local.get 2
    i32.add
    i32.load
    call_indirect (type 3))
  ;; Function 9821
  ;; Public source: SkSL::eliminate_dead_local_variables(SkSL::Context const&, SkSpan<std::__2::unique_ptr<SkSL::ProgramElement, std::__2::default_delete<SkSL::ProgramElement>>, 4294967295ul>, SkSL::ProgramUsage*)::DeadLocalVariableEliminator::~DeadLocalVariableEliminator() | match: likely
  ;; Initial table slot: 2657
  (func $fn_9821 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=24
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 0
    i32.const 935836
    i32.store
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
  ;; Function 9822
  ;; Public source: SkSL::eliminate_dead_local_variables(SkSL::Context const&, SkSpan<std::__2::unique_ptr<SkSL::ProgramElement, std::__2::default_delete<SkSL::ProgramElement>>, 4294967295ul>, SkSL::ProgramUsage*)::DeadLocalVariableEliminator::~DeadLocalVariableEliminator() | src/sksl/transform/SkSLEliminateDeadLocalVariables.cpp | match: exact
  ;; Initial table slot: 2656
  (func $fn_9822 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=24
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 0
    i32.const 935836
    i32.store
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
  ;; Function 9823
  ;; Public source: SkSL::eliminate_unreachable_code(SkSpan<std::__2::unique_ptr<SkSL::ProgramElement, std::__2::default_delete<SkSL::ProgramElement>>, 4294967295ul>, SkSL::ProgramUsage*)::UnreachableCodeEliminator::~UnreachableCodeEliminator() | match: likely
  ;; Initial table slot: 2653
  (func $fn_9823 (type 0) (param i32)
    local.get 0
    i32.const 935800
    i32.store
    local.get 0
    i32.load8_u offset=92
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=84
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=48
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=40
      call $free_if_nonzero_208
    end
    local.get 0
    call $free)
  ;; Function 9824
  ;; Public source: SkSL::eliminate_unreachable_code(SkSpan<std::__2::unique_ptr<SkSL::ProgramElement, std::__2::default_delete<SkSL::ProgramElement>>, 4294967295ul>, SkSL::ProgramUsage*)::UnreachableCodeEliminator::~UnreachableCodeEliminator() | src/sksl/transform/SkSLEliminateUnreachableCode.cpp | match: exact
  ;; Initial table slot: 2652
  (func $fn_9824 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 935800
    i32.store
    local.get 0
    i32.load8_u offset=92
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=84
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=48
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=40
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 9825
  ;; Public source: SkSL::Analysis::CheckProgramStructure(SkSL::Program const&)::ProgramStructureVisitor::visitExpression(SkSL::Expression const&) | src/sksl/analysis/SkSLCheckProgramStructure.cpp | match: exact
  ;; Initial table slot: 2650
  (func $fn_9825 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=8
        i32.const 39
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=16
        local.tee 2
        i32.load offset=24
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load8_u offset=52
        i32.const 255
        i32.ne
        br_if 0 (;@2;)
        i32.const 1
        local.get 0
        local.get 3
        local.get 0
        i32.load
        i32.load offset=16
        call_indirect (type 3)
        br_if 1 (;@1;)
        drop
      end
      local.get 0
      local.get 1
      call $fn_585
    end)
  ;; Function 9826
  ;; Public source: SkMemoryStream::move(long) | src/core/SkStream.cpp | match: exact
  ;; Initial table slot: 40
  (func $fn_9826 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 0
    i32.load offset=8
    local.get 1
    i32.add
    local.get 0
    i32.load
    i32.load offset=32
    call_indirect (type 3))
  ;; Function 9827
  ;; Public source: SkSL::Analysis::CheckProgramStructure(SkSL::Program const&)::ProgramStructureVisitor::~ProgramStructureVisitor() | match: likely
  ;; Initial table slot: 2649
  (func $fn_9827 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.const 935764
    i32.store
    local.get 0
    i32.load offset=20
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=24
      local.get 0
      i32.load offset=28
      drop
      local.get 1
      call $free
    end
    local.get 0
    i32.load offset=16
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=16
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
    call $free)
  ;; Function 9828
  ;; Public source: SkSL::Analysis::CheckProgramStructure(SkSL::Program const&)::ProgramStructureVisitor::~ProgramStructureVisitor() | src/sksl/analysis/SkSLCheckProgramStructure.cpp | match: exact
  ;; Initial table slot: 2648
  (func $fn_9828 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.const 935764
    i32.store
    local.get 0
    i32.load offset=20
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=24
      local.get 0
      i32.load offset=28
      drop
      local.get 1
      call $free
    end
    local.get 0
    i32.load offset=16
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=16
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
    local.get 0)
  ;; Function 9829
  ;; Public source: SkSL::(anonymous namespace)::FinalizationVisitor::visitExpression(SkSL::Expression const&) | src/sksl/analysis/SkSLFinalizationChecks.cpp | match: exact
  ;; Initial table slot: 2646
  (func $fn_9829 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=8
            i32.const 38
            i32.sub
            br_table 1 (;@3;) 0 (;@4;) 2 (;@2;) 2 (;@2;) 1 (;@3;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 1 (;@3;) 2 (;@2;)
          end
          local.get 1
          i32.load offset=16
          local.tee 3
          i32.load8_u offset=53
          br_if 2 (;@1;)
          local.get 3
          i32.load offset=24
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=8
          i32.load offset=8
          local.get 2
          local.get 1
          i32.load offset=4
          i32.store offset=124
          local.get 2
          i32.const 76
          i32.add
          local.tee 5
          local.get 3
          call $fn_461
          local.get 2
          local.get 5
          i32.const 113007
          i32.const 10
          call $fn_260
          local.tee 3
          i32.load offset=8
          i32.store offset=96
          local.get 2
          local.get 3
          i64.load align=4
          i64.store offset=88
          local.get 3
          i64.const 0
          i64.store align=4
          local.get 3
          i32.const 0
          i32.store offset=8
          local.get 2
          local.get 2
          i32.const 88
          i32.add
          i32.const 65581
          i32.const 16
          call $fn_212
          local.tee 3
          i32.load offset=8
          i32.store offset=112
          local.get 2
          local.get 3
          i64.load align=4
          i64.store offset=104
          local.get 3
          i64.const 0
          i64.store align=4
          local.get 3
          i32.const 0
          i32.store offset=8
          local.get 2
          local.get 2
          i32.load offset=108
          local.get 2
          i32.load8_s offset=115
          local.tee 3
          local.get 3
          i32.const 0
          i32.lt_s
          local.tee 3
          select
          i32.store offset=120
          local.get 2
          local.get 2
          i32.load offset=104
          local.get 2
          i32.const 104
          i32.add
          local.get 3
          select
          i32.store offset=116
          local.get 2
          local.get 2
          i32.load offset=124
          i32.store offset=36
          local.get 2
          local.get 2
          i64.load offset=116 align=4
          i64.store offset=24
          local.get 2
          i32.const 36
          i32.add
          local.get 2
          i32.const 24
          i32.add
          call $fn_233
          local.get 2
          i32.load8_s offset=115
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 2
            i32.load offset=112
            drop
            local.get 2
            i32.load offset=104
            call $free
          end
          local.get 2
          i32.load8_s offset=99
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 2
            i32.load offset=96
            drop
            local.get 2
            i32.load offset=88
            call $free
          end
          local.get 2
          i32.load8_s offset=87
          i32.const 0
          i32.ge_s
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=84
          drop
          local.get 2
          i32.load offset=76
          call $free
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=8
        i32.load offset=8
        local.get 1
        i32.load offset=4
        local.set 3
        local.get 2
        i32.const 18
        i32.store offset=68
        local.get 2
        i32.const 48847
        i32.store offset=64
        local.get 2
        local.get 3
        i32.store offset=72
        local.get 2
        local.get 3
        i32.store offset=48
        local.get 2
        local.get 2
        i64.load offset=64 align=4
        i64.store offset=40
        local.get 2
        i32.const 48
        i32.add
        local.get 2
        i32.const 40
        i32.add
        call $fn_233
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=12
      local.tee 3
      local.get 0
      i32.load offset=8
      i32.load
      i32.load offset=112
      local.get 3
      i32.load
      i32.load offset=28
      call_indirect (type 3)
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      i32.load offset=8
      local.get 1
      i32.load offset=4
      local.set 3
      local.get 2
      i32.const 18
      i32.store offset=56
      local.get 2
      i32.const 48847
      i32.store offset=52
      local.get 2
      local.get 3
      i32.store offset=60
      local.get 2
      local.get 3
      i32.store offset=20
      local.get 2
      local.get 2
      i64.load offset=52 align=4
      i64.store offset=8
      local.get 2
      i32.const 20
      i32.add
      local.get 2
      i32.const 8
      i32.add
      call $fn_233
    end
    local.get 0
    local.get 1
    call $fn_585
    local.get 2
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 9830
  ;; Public source: SkSL::(anonymous namespace)::FinalizationVisitor::~FinalizationVisitor() | match: likely
  ;; Initial table slot: 2645
  (func $fn_9830 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=24
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 0
    i32.const 935728
    i32.store
    local.get 3
    if  ;; label = @1
      local.get 3
      i32.const 8
      i32.sub
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.sub
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        i32.const 4
        i32.shl
        i32.add
        local.set 1
        local.get 2
        i32.const 1
        i32.sub
        i32.const 268435455
        i32.and
        local.tee 2
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const -64
          i32.add
          local.set 7
          local.get 1
          i32.const 48
          i32.sub
          local.set 8
          local.get 1
          i32.const 32
          i32.sub
          local.set 9
          local.get 1
          i32.const 16
          i32.sub
          local.set 10
          local.get 1
          local.get 2
          i32.const 1
          i32.add
          local.tee 11
          i32.const 536870908
          i32.and
          local.tee 5
          i32.const 4
          i32.shl
          i32.sub
          local.set 1
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 7
            local.get 2
            i32.const 4
            i32.shl
            local.tee 4
            i32.sub
            local.tee 12
            local.get 8
            local.get 4
            i32.sub
            local.tee 13
            local.get 9
            local.get 4
            i32.sub
            local.tee 14
            local.get 10
            local.get 4
            i32.sub
            local.tee 4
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
              local.get 4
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
          i32.const 16
          i32.sub
          local.tee 1
          i32.load
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      call $free
    end
    local.get 0
    call $free)
  ;; Function 9831
  ;; Public source: SkSL::(anonymous namespace)::FinalizationVisitor::~FinalizationVisitor() | src/sksl/analysis/SkSLFinalizationChecks.cpp | match: exact
  ;; Initial table slot: 2644
  (func $fn_9831 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=24
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 0
    i32.const 935728
    i32.store
    local.get 3
    if  ;; label = @1
      local.get 3
      i32.const 8
      i32.sub
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.sub
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        i32.const 4
        i32.shl
        i32.add
        local.set 1
        local.get 2
        i32.const 1
        i32.sub
        i32.const 268435455
        i32.and
        local.tee 2
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const -64
          i32.add
          local.set 7
          local.get 1
          i32.const 48
          i32.sub
          local.set 8
          local.get 1
          i32.const 32
          i32.sub
          local.set 9
          local.get 1
          i32.const 16
          i32.sub
          local.set 10
          local.get 1
          local.get 2
          i32.const 1
          i32.add
          local.tee 11
          i32.const 536870908
          i32.and
          local.tee 5
          i32.const 4
          i32.shl
          i32.sub
          local.set 1
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 7
            local.get 2
            i32.const 4
            i32.shl
            local.tee 4
            i32.sub
            local.tee 12
            local.get 8
            local.get 4
            i32.sub
            local.tee 13
            local.get 9
            local.get 4
            i32.sub
            local.tee 14
            local.get 10
            local.get 4
            i32.sub
            local.tee 4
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
              local.get 4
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
          i32.const 16
          i32.sub
          local.tee 1
          i32.load
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      call $free
    end
    local.get 0)
  ;; Function 9832
  ;; Public source: SkMemoryStream::seek(unsigned long) | src/core/SkStream.cpp | match: exact
  ;; Initial table slot: 39
  (func $fn_9832 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 0
    i32.load offset=4
    i32.load offset=16
    local.tee 0
    local.get 0
    local.get 1
    i32.gt_u
    select
    i32.store offset=8
    i32.const 1)
  ;; Function 9833
  ;; Public source: SkSL::EmptyExpression::description(SkSL::OperatorPrecedence) const | src/sksl/SkSLInliner.cpp | match: exact
  ;; Initial table slot: 2643
  (func $fn_9833 (type 4) (param i32 i32 i32)
    local.get 0
    i32.const 5
    i32.store8 offset=11
    local.get 0
    i32.const 0
    i32.store8 offset=5
    local.get 0
    i32.const 59127
    i32.load align=1
    i32.store align=1
    local.get 0
    i32.const 59131
    i32.load8_u
    i32.store8 offset=4)
  ;; Function 9834
  ;; Public source: SkSL::EmptyExpression::clone(SkSL::Position) const | src/sksl/SkSLInliner.cpp | match: exact
  ;; Initial table slot: 2642
  (func $fn_9834 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.set 2
    i32.const 16
    call $fn_245
    local.set 0
    local.get 1
    i32.load
    local.set 1
    local.get 0
    local.get 2
    i32.store offset=12
    local.get 0
    i32.const 36
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 935688
    i32.store
    local.get 0)
  ;; Function 9835
  ;; Initial table slot: 44
  (func $fn_9835 (type 1) (param i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    i32.const 12
    call $allocate_or_abort_207
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 0
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.atomic.rmw.add
        drop
        local.get 1
        local.get 0
        i32.store offset=4
        local.get 1
        i32.const 908796
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      i32.const 908796
      i32.store
      local.get 2
      i32.const 12
      i32.add
      call $fn_717
      local.get 1
      local.get 2
      i32.load offset=12
      i32.store offset=4
    end
    local.get 1
    i32.const 0
    i32.store offset=8
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 9836
  ;; Public source: SkSL::CountReturnsWithLimit::visitStatement(SkSL::Statement const&) | src/sksl/analysis/SkSLGetReturnComplexity.cpp | match: exact
  ;; Initial table slot: 2640
  (func $fn_9836 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=8
              i32.const 12
              i32.sub
              br_table 2 (;@3;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 0 (;@5;) 4 (;@1;) 4 (;@1;) 1 (;@4;) 4 (;@1;)
            end
            i32.const 1
            local.set 3
            local.get 0
            local.get 0
            i32.load offset=4
            i32.const 1
            i32.add
            local.tee 2
            i32.store offset=4
            local.get 0
            local.get 0
            i32.load offset=8
            local.tee 4
            local.get 0
            i32.load offset=16
            local.tee 5
            local.get 4
            local.get 5
            i32.gt_s
            select
            i32.store offset=8
            local.get 2
            local.get 0
            i32.load offset=12
            i32.ge_s
            br_if 2 (;@2;)
            br 3 (;@1;)
          end
          local.get 0
          i32.load offset=16
          i32.const 2
          i32.lt_s
          br_if 2 (;@1;)
          local.get 0
          i32.const 1
          i32.store8 offset=20
          local.get 0
          local.get 1
          call $fn_451
          return
        end
        local.get 0
        local.get 1
        i32.load offset=36
        i32.const 1
        i32.eq
        local.tee 2
        local.get 0
        i32.load offset=16
        i32.add
        i32.store offset=16
        local.get 0
        local.get 1
        call $fn_451
        local.set 3
        local.get 0
        local.get 0
        i32.load offset=16
        local.get 2
        i32.sub
        local.tee 1
        i32.store offset=16
        local.get 0
        i32.load offset=4
        br_if 0 (;@2;)
        local.get 1
        i32.const 1
        i32.gt_s
        br_if 0 (;@2;)
        local.get 0
        i32.const 0
        i32.store8 offset=20
      end
      local.get 3
      return
    end
    local.get 0
    local.get 1
    call $fn_451)
  ;; Function 9837
  ;; Public source: SkSL::count_returns_at_end_of_control_flow(SkSL::FunctionDefinition const&)::CountReturnsAtEndOfControlFlow::visitStatement(SkSL::Statement const&) | src/sksl/analysis/SkSLGetReturnComplexity.cpp | match: exact
  ;; Initial table slot: 2637
  (func $fn_9837 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=8
            i32.const 12
            i32.sub
            br_table 0 (;@4;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 3 (;@1;) 2 (;@2;) 3 (;@1;) 2 (;@2;) 2 (;@2;) 1 (;@3;) 3 (;@1;) 2 (;@2;)
          end
          local.get 1
          i32.load offset=28
          local.tee 3
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          local.get 1
          i32.load offset=24
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          i32.load
          local.get 0
          i32.load
          i32.load offset=12
          call_indirect (type 3)
          return
        end
        local.get 0
        local.get 0
        i32.load offset=4
        i32.const 1
        i32.add
        i32.store offset=4
      end
      local.get 0
      local.get 1
      call $fn_451
      local.set 2
    end
    local.get 2)
  ;; Function 9838
  ;; Public source: SkSL::GlobalVarDeclaration::description() const | src/sksl/SkSLParser.cpp | match: exact
  ;; Initial table slot: 2634
  (func $fn_9838 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.load offset=12
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=8
    call_indirect (type 2))
  ;; Function 9839
  ;; Public source: SkSL::FunctionPrototype::description() const | src/sksl/SkSLParser.cpp | match: exact
  ;; Initial table slot: 2631
  (func $fn_9839 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 4
    i32.add
    local.tee 3
    local.get 1
    i32.load offset=12
    call $fn_461
    local.get 0
    local.get 3
    i32.const 104767
    i32.const 1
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
    i32.store offset=8
    local.get 2
    i32.load8_s offset=15
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=12
      drop
      local.get 2
      i32.load offset=4
      call $free
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9840
  ;; Public source: SkSL::Poison::description(SkSL::OperatorPrecedence) const | src/sksl/SkSLParser.cpp (shared by several files) | match: exact
  ;; Initial table slot: 2629
  (func $fn_9840 (type 4) (param i32 i32 i32)
    local.get 0
    i32.const 0
    i32.store8 offset=8
    local.get 0
    i64.const 4489613097665777724
    i64.store align=4
    local.get 0
    i32.const 8
    i32.store8 offset=11)
  ;; Function 9841
  ;; Public source: SkMemoryStream::rewind() | src/core/SkStream.cpp | match: exact
  ;; Initial table slot: 37
  (func $fn_9841 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 0
    i32.store offset=8
    i32.const 1)
  ;; Function 9842
  ;; Public source: SkSL::Poison::clone(SkSL::Position) const | src/sksl/SkSLParser.cpp (shared by several files) | match: exact
  ;; Initial table slot: 2628
  (func $fn_9842 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.set 2
    i32.const 16
    call $fn_245
    local.set 0
    local.get 1
    i32.load
    local.set 1
    local.get 0
    local.get 2
    i32.store offset=12
    local.get 0
    i32.const 43
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 935536
    i32.store
    local.get 0)
  ;; Function 9843
  ;; Public source: SkSL::ContinueStatement::description() const | src/sksl/SkSLInliner.cpp (shared by several files) | match: exact
  ;; Initial table slot: 2626
  (func $fn_9843 (type 2) (param i32 i32)
    local.get 0
    i32.const 9
    i32.store8 offset=11
    local.get 0
    i32.const 0
    i32.store8 offset=9
    local.get 0
    i32.const 85363
    i64.load align=1
    i64.store align=1
    local.get 0
    i32.const 85371
    i32.load8_u
    i32.store8 offset=8)
  ;; Function 9844
  ;; Public source: SkSL::BreakStatement::description() const | src/sksl/SkSLInliner.cpp (shared by several files) | match: exact
  ;; Initial table slot: 2624
  (func $fn_9844 (type 2) (param i32 i32)
    local.get 0
    i32.const 6
    i32.store8 offset=11
    local.get 0
    i32.const 0
    i32.store8 offset=6
    local.get 0
    i32.const 85107
    i32.load align=1
    i32.store align=1
    local.get 0
    i32.const 85111
    i32.load16_u align=1
    i32.store16 offset=4 align=1)
  ;; Function 9845
  ;; Public source: SkSL::ReturnStatement::description() const | src/sksl/SkSLParser.cpp | match: exact
  ;; Initial table slot: 2622
  (func $fn_9845 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 1
      if  ;; label = @2
        local.get 2
        i32.const 4
        i32.add
        local.tee 3
        local.get 1
        i32.const 17
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 4)
        local.get 2
        local.get 3
        i32.const 114356
        i32.const 7
        call $fn_260
        local.tee 1
        i32.load offset=8
        i32.store offset=24
        local.get 2
        local.get 1
        i64.load align=4
        i64.store offset=16
        local.get 1
        i64.const 0
        i64.store align=4
        local.get 1
        i32.const 0
        i32.store offset=8
        local.get 0
        local.get 2
        i32.const 16
        i32.add
        i32.const 104767
        i32.const 1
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
        i32.store offset=8
        local.get 2
        i32.load8_s offset=27
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 2
          i32.load offset=24
          drop
          local.get 2
          i32.load offset=16
          call $free
        end
        local.get 2
        i32.load8_s offset=15
        i32.const 0
        i32.ge_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=12
        drop
        local.get 2
        i32.load offset=4
        call $free
        br 1 (;@1;)
      end
      local.get 0
      i32.const 7
      i32.store8 offset=11
      local.get 0
      i32.const 0
      i32.store8 offset=7
      local.get 0
      i32.const 85003
      i32.load align=1
      i32.store align=1
      local.get 0
      i32.const 85006
      i32.load align=1
      i32.store offset=3 align=1
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 9846
  ;; Public source: SkSL::Nop::description() const | src/sksl/SkSLInliner.cpp (shared by several files) | match: exact
  ;; Initial table slot: 2618
  (func $fn_9846 (type 2) (param i32 i32)
    local.get 0
    i32.const 59
    i32.store16
    local.get 0
    i32.const 1
    i32.store8 offset=11)
  ;; Function 9847
  ;; Public source: SkSL::Parser::Checkpoint::ForwardingErrorReporter::handleError(std::__2::basic_string_view<char, std::__2::char_traits<char>>, SkSL::Position) | src/sksl/SkSLParser.cpp | match: exact
  ;; Initial table slot: 2616
  (func $fn_9847 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=4
    local.tee 4
    i32.const 2147483640
    i32.lt_u
    if  ;; label = @1
      local.get 1
      i32.load
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.const 11
          i32.ge_u
          if  ;; label = @4
            local.get 4
            i32.const 7
            i32.or
            local.tee 6
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 1
            local.get 3
            local.get 6
            i32.const 2147483647
            i32.sub
            i32.store offset=8
            local.get 3
            local.get 1
            i32.store
            local.get 3
            local.get 4
            i32.store offset=4
            br 1 (;@3;)
          end
          local.get 3
          local.get 4
          i32.store8 offset=11
          local.get 3
          local.set 1
          local.get 4
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 5
        local.get 4
        memory.copy
      end
      local.get 1
      local.get 4
      i32.add
      i32.const 0
      i32.store8
      local.get 3
      local.get 2
      i32.load
      i32.store offset=12
      global.get 0
      i32.const 32
      i32.sub
      local.tee 2
      global.set 0
      block  ;; label = @2
        local.get 0
        i32.load offset=20
        local.tee 1
        local.get 0
        i32.load offset=24
        i32.const 1
        i32.shr_u
        i32.lt_s
        if  ;; label = @3
          local.get 0
          i32.load offset=16
          local.get 1
          i32.const 4
          i32.shl
          i32.add
          local.tee 1
          local.get 3
          i64.load align=4
          i64.store align=4
          local.get 1
          local.get 3
          i32.load offset=8
          i32.store offset=8
          local.get 3
          i64.const 0
          i64.store align=4
          local.get 3
          i32.const 0
          i32.store offset=8
          local.get 1
          local.get 3
          i32.load offset=12
          i32.store offset=12
          br 1 (;@2;)
        end
        local.get 1
        i32.const 268435455
        i32.ge_u
        if  ;; label = @3
          call $fn_230
          local.get 0
          i32.load offset=20
          local.set 1
        end
        local.get 2
        i64.const 268435455
        i64.store offset=24
        local.get 2
        i32.const 16
        i32.store offset=16
        local.get 2
        i32.const 8
        i32.add
        local.get 2
        i32.const 16
        i32.add
        local.get 1
        i32.const 1
        i32.add
        f64.const 0x1.8p+0 (;=1.5;)
        call $fn_220
        local.get 2
        i32.load offset=8
        local.get 0
        i32.load offset=20
        i32.const 4
        i32.shl
        i32.add
        local.tee 4
        local.get 3
        i64.load align=4
        i64.store align=4
        local.get 4
        local.get 3
        i32.load offset=8
        i32.store offset=8
        local.get 3
        i64.const 0
        i64.store align=4
        i32.const 0
        local.set 1
        local.get 3
        i32.const 0
        i32.store offset=8
        local.get 4
        local.get 3
        i32.load offset=12
        i32.store offset=12
        local.get 2
        i64.load offset=8
        local.tee 8
        i32.wrap_i64
        local.set 5
        local.get 0
        i32.load offset=20
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 5
            local.get 1
            i32.const 4
            i32.shl
            local.tee 6
            i32.add
            local.tee 7
            local.get 0
            i32.load offset=16
            local.get 6
            i32.add
            local.tee 4
            i64.load align=4
            i64.store align=4
            local.get 7
            local.get 4
            i32.load offset=8
            i32.store offset=8
            local.get 4
            i64.const 0
            i64.store align=4
            local.get 4
            i32.const 0
            i32.store offset=8
            local.get 7
            local.get 4
            i32.load offset=12
            i32.store offset=12
            local.get 0
            i32.load offset=16
            local.get 6
            i32.add
            local.tee 4
            i32.load8_s offset=11
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 4
              i32.load offset=8
              drop
              local.get 4
              i32.load
              call $free
            end
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 0
            i32.load offset=20
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load8_u offset=24
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=16
          call $free_if_nonzero_208
        end
        local.get 0
        local.get 5
        i32.store offset=16
        local.get 0
        local.get 8
        i64.const 35
        i64.shr_u
        i32.wrap_i64
        i32.const 1
        i32.or
        i32.store offset=24
      end
      local.get 0
      local.get 0
      i32.load offset=20
      i32.const 1
      i32.add
      i32.store offset=20
      local.get 2
      i32.const 32
      i32.add
      global.set 0
      local.get 3
      i32.load8_s offset=11
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=8
        drop
        local.get 3
        i32.load
        call $free
      end
      local.get 3
      i32.const 16
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 9848
  ;; Public source: SkSL::Parser::Checkpoint::ForwardingErrorReporter::~ForwardingErrorReporter() | match: likely
  ;; Initial table slot: 2615
  (func $fn_9848 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 935420
    i32.store
    local.get 0
    i32.load offset=20
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 1
      local.get 2
      i32.const 4
      i32.shl
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        i32.load8_s offset=11
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 1
          i32.load offset=8
          drop
          local.get 1
          i32.load
          call $free
        end
        local.get 1
        i32.const 16
        i32.add
        local.tee 1
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=24
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      call $free_if_nonzero_208
    end
    local.get 0
    call $free)
  ;; Function 9849
  ;; Public source: SkSL::Parser::Checkpoint::ForwardingErrorReporter::~ForwardingErrorReporter() | src/sksl/SkSLParser.cpp | match: exact
  ;; Initial table slot: 2614
  (func $fn_9849 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 935420
    i32.store
    local.get 0
    i32.load offset=20
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 1
      local.get 2
      i32.const 4
      i32.shl
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        i32.load8_s offset=11
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 1
          i32.load offset=8
          drop
          local.get 1
          i32.load
          call $free
        end
        local.get 1
        i32.const 16
        i32.add
        local.tee 1
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=24
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 9850
  ;; Public source: SkMemoryStream::isAtEnd() const | src/core/SkStream.cpp | match: exact
  ;; Initial table slot: 36
  (func $fn_9850 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=8
    local.get 0
    i32.load offset=4
    i32.load offset=16
    i32.eq)
  ;; Function 9851
  ;; Public source: SkMemoryStream::peek(void*, unsigned long) const | src/core/SkStream.cpp | match: exact
  ;; Initial table slot: 35
  (func $fn_9851 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=8
    local.set 3
    local.get 0
    local.get 1
    local.get 2
    local.get 0
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    local.get 0
    local.get 3
    i32.store offset=8)
  ;; Function 9852
  ;; Public source: SkMemoryStream::read(void*, unsigned long) | src/core/SkStream.cpp | match: exact
  ;; Initial table slot: 34
  (func $fn_9852 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 2
    local.get 0
    i32.load offset=4
    local.tee 4
    i32.load offset=16
    local.get 0
    i32.load offset=8
    local.tee 3
    i32.sub
    local.tee 5
    local.get 2
    local.get 5
    i32.lt_u
    select
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      if  ;; label = @2
        local.get 1
        local.get 4
        i32.load offset=12
        local.get 3
        i32.add
        local.get 2
        memory.copy
      end
      local.get 0
      i32.load offset=8
      local.set 3
    end
    local.get 0
    local.get 2
    local.get 3
    i32.add
    i32.store offset=8
    local.get 2)
  ;; Function 9853
  ;; Initial table slot: 46
  (func $fn_9853 (type 6) (param i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 3
      if  ;; label = @2
        local.get 4
        i32.const 12
        i32.add
        local.get 1
        local.get 2
        call $fn_395
        br 1 (;@1;)
      end
      local.get 4
      i32.const 12
      i32.add
      local.get 1
      local.get 2
      i32.const 14
      i32.const 0
      call $fn_687
    end
    local.get 4
    i32.load offset=12
    local.set 2
    local.get 4
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    local.get 2
    i32.store offset=4
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 2
        if  ;; label = @3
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
      local.get 4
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
    i32.const 0
    i32.store offset=8
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9854
  ;; Initial table slot: 2597
  (func $fn_9854 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    local.get 1
    local.get 2
    f64.mul
    f64.add)
  ;; Function 9855
  ;; Initial table slot: 2596
  (func $fn_9855 (type 56) (param f64 f64) (result i32)
    local.get 0
    local.get 1
    f64.lt)
  ;; Function 9856
  ;; Initial table slot: 2595
  (func $fn_9856 (type 56) (param f64 f64) (result i32)
    local.get 0
    local.get 1
    f64.le)
  ;; Function 9857
  ;; Initial table slot: 2594
  (func $fn_9857 (type 56) (param f64 f64) (result i32)
    local.get 0
    local.get 1
    f64.gt)
  ;; Function 9858
  ;; Initial table slot: 2593
  (func $fn_9858 (type 56) (param f64 f64) (result i32)
    local.get 0
    local.get 1
    f64.ge)
  ;; Function 9859
  ;; Initial table slot: 2592
  (func $fn_9859 (type 56) (param f64 f64) (result i32)
    local.get 0
    local.get 1
    f64.eq)
  ;; Function 9860
  ;; Initial table slot: 2591
  (func $fn_9860 (type 56) (param f64 f64) (result i32)
    local.get 0
    local.get 1
    f64.ne)
  ;; Function 9861
  ;; Initial table slot: 2590
  (func $fn_9861 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    f64.const 0x0p+0 (;=0;)
    f64.ne
    local.get 1
    f64.const 0x0p+0 (;=0;)
    f64.ne
    i32.or
    f64.convert_i32_u)
  ;; Function 9862
  ;; Initial table slot: 2589
  (func $fn_9862 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    f64.const 0x0p+0 (;=0;)
    f64.ne
    local.get 1
    f64.const 0x0p+0 (;=0;)
    f64.ne
    i32.and
    f64.convert_i32_u)
  ;; Function 9863
  ;; Initial table slot: 2588
  (func $fn_9863 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    f64.const 0x1.1df46a1fae711p-6 (;=0.0174533;)
    f64.mul)
  ;; Function 9864
  ;; Initial table slot: 2587
  (func $fn_9864 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    local.get 1
    f64.mul)
  ;; Function 9865
  ;; Initial table slot: 2586
  (func $fn_9865 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    i32.trunc_sat_f64_u
    f32.reinterpret_i32
    f64.promote_f32)
  ;; Function 9866
  ;; Initial table slot: 2585
  (func $fn_9866 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    i32.trunc_sat_f64_s
    f32.reinterpret_i32
    f64.promote_f32)
  ;; Function 9867
  ;; Initial table slot: 2584
  (func $fn_9867 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    f32.demote_f64
    i32.reinterpret_f32
    f64.convert_i32_u)
  ;; Function 9868
  ;; Initial table slot: 2583
  (func $fn_9868 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    f32.demote_f64
    i32.reinterpret_f32
    f64.convert_i32_s)
  ;; Function 9869
  ;; Initial table slot: 2582
  (func $fn_9869 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    f64.trunc)
  ;; Function 9870
  ;; Public source: SkSL::Intrinsics::(anonymous namespace)::evaluate_smoothstep(double, double, double) | src/sksl/ir/SkSLFunctionCall.cpp | match: exact
  ;; Initial table slot: 2581
  (func $fn_9870 (type 26) (param f64 f64 f64) (result f64)
    f64.const 0x0p+0 (;=0;)
    f64.const 0x1p+0 (;=1;)
    local.get 2
    local.get 0
    f64.sub
    local.get 1
    local.get 0
    f64.sub
    f64.div
    local.tee 0
    local.get 0
    f64.const 0x1p+0 (;=1;)
    f64.gt
    select
    local.get 0
    f64.const 0x0p+0 (;=0;)
    f64.lt
    select
    local.tee 0
    local.get 0
    f64.mul
    f64.const 0x1.8p+1 (;=3;)
    local.get 0
    local.get 0
    f64.add
    f64.sub
    f64.mul)
  ;; Function 9871
  ;; Initial table slot: 2580
  (func $fn_9871 (type 26) (param f64 f64 f64) (result f64)
    f64.const 0x0p+0 (;=0;)
    f64.const 0x1p+0 (;=1;)
    local.get 0
    local.get 1
    f64.gt
    select)
  ;; Function 9872
  ;; Initial table slot: 2579
  (func $fn_9872 (type 26) (param f64 f64 f64) (result f64)
    local.get 1
    local.get 2
    f64.mul
    local.get 0
    f64.const 0x1p+0 (;=1;)
    local.get 2
    f64.sub
    f64.mul
    f64.add)
  ;; Function 9873
  ;; Public source: SkSL::Intrinsics::(anonymous namespace)::evaluate_saturate(double, double, double) | src/sksl/ir/SkSLFunctionCall.cpp | match: exact
  ;; Initial table slot: 2578
  (func $fn_9873 (type 26) (param f64 f64 f64) (result f64)
    f64.const 0x0p+0 (;=0;)
    f64.const 0x1p+0 (;=1;)
    local.get 0
    local.get 0
    f64.const 0x1p+0 (;=1;)
    f64.gt
    select
    local.get 0
    f64.const 0x0p+0 (;=0;)
    f64.lt
    select)
  ;; Function 9874
  ;; Initial table slot: 2577
  (func $fn_9874 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    local.get 1
    f64.mul
    local.get 2
    f64.add)
  ;; Function 9875
  ;; Initial table slot: 2576
  (func $fn_9875 (type 26) (param f64 f64 f64) (result f64)
    local.get 1
    local.get 2
    local.get 0
    local.get 0
    local.get 2
    f64.gt
    select
    local.get 0
    local.get 1
    f64.lt
    select)
  ;; Function 9876
  ;; Initial table slot: 2575
  (func $fn_9876 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    local.get 1
    local.get 0
    local.get 1
    f64.gt
    select)
  ;; Function 9877
  ;; Initial table slot: 2574
  (func $fn_9877 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    local.get 1
    local.get 0
    local.get 1
    f64.lt
    select)
  ;; Function 9878
  ;; Initial table slot: 2573
  (func $fn_9878 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    local.get 1
    local.get 0
    local.get 1
    f64.div
    f64.floor
    f64.mul
    f64.sub)
  ;; Function 9879
  ;; Initial table slot: 2572
  (func $fn_9879 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    local.get 0
    f64.floor
    f64.sub)
  ;; Function 9880
  ;; Initial table slot: 2571
  (func $fn_9880 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    f64.ceil)
  ;; Function 9881
  ;; Initial table slot: 2570
  (func $fn_9881 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    f64.floor)
  ;; Function 9882
  ;; Initial table slot: 2569
  (func $fn_9882 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    f64.abs)
  ;; Function 9883
  ;; Initial table slot: 27
  (func $fn_9883 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=16
    i32.sub)
  ;; Function 9884
  ;; Initial table slot: 2568
  (func $fn_9884 (type 26) (param f64 f64 f64) (result f64)
    f64.const 0x1p+0 (;=1;)
    local.get 0
    f64.sqrt
    f64.div)
  ;; Function 9885
  ;; Initial table slot: 2567
  (func $fn_9885 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    f64.sqrt)
  ;; Function 9886
  ;; Initial table slot: 2566
  (func $fn_9886 (type 26) (param f64 f64 f64) (result f64)
    (local i32 i64 i64 f64 f64 f64 f64 f64)
    block (result f64)  ;; label = @1
      local.get 0
      i64.reinterpret_f64
      local.tee 4
      i64.const 48
      i64.shr_u
      i32.wrap_i64
      local.set 3
      local.get 4
      i64.const 4606800540372828160
      i64.sub
      i64.const 581272283906047
      i64.le_u
      if  ;; label = @2
        f64.const 0x0p+0 (;=0;)
        local.get 4
        i64.const 4607182418800017408
        i64.eq
        br_if 1 (;@1;)
        drop
        i32.const 881744
        f64.load
        local.tee 2
        local.get 0
        f64.const -0x1p+0 (;=-1;)
        f64.add
        local.tee 0
        i64.reinterpret_f64
        i64.const -4294967296
        i64.and
        f64.reinterpret_i64
        local.tee 6
        f64.mul
        local.tee 7
        local.get 0
        local.get 0
        f64.mul
        local.tee 1
        local.get 0
        i32.const 881816
        f64.load
        f64.mul
        i32.const 881808
        f64.load
        f64.add
        f64.mul
        local.tee 8
        f64.add
        local.tee 9
        local.get 1
        local.get 1
        f64.mul
        local.tee 10
        local.get 10
        local.get 1
        local.get 0
        i32.const 881880
        f64.load
        f64.mul
        i32.const 881872
        f64.load
        f64.add
        f64.mul
        local.get 0
        i32.const 881864
        f64.load
        f64.mul
        i32.const 881856
        f64.load
        f64.add
        f64.add
        f64.mul
        local.get 1
        local.get 0
        i32.const 881848
        f64.load
        f64.mul
        i32.const 881840
        f64.load
        f64.add
        f64.mul
        local.get 0
        i32.const 881832
        f64.load
        f64.mul
        i32.const 881824
        f64.load
        f64.add
        f64.add
        f64.add
        f64.mul
        local.get 0
        local.get 6
        f64.sub
        local.get 2
        f64.mul
        local.get 0
        i32.const 881752
        f64.load
        f64.mul
        f64.add
        local.get 8
        local.get 7
        local.get 9
        f64.sub
        f64.add
        f64.add
        f64.add
        f64.add
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 3
        i32.const 32752
        i32.sub
        i32.const -32737
        i32.le_u
        if  ;; label = @3
          local.get 0
          f64.const 0x0p+0 (;=0;)
          f64.eq
          if  ;; label = @4
            global.get 0
            i32.const 16
            i32.sub
            local.tee 3
            f64.const -0x1p+0 (;=-1;)
            f64.store offset=8
            local.get 3
            f64.load offset=8
            f64.const 0x0p+0 (;=0;)
            f64.div
            br 3 (;@1;)
          end
          local.get 4
          i64.const 9218868437227405312
          i64.eq
          br_if 1 (;@2;)
          local.get 3
          i32.const 32752
          i32.and
          i32.const 32752
          i32.ne
          local.get 3
          i32.const 32767
          i32.le_u
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 0
            f64.sub
            local.tee 0
            local.get 0
            f64.div
            br 3 (;@1;)
          end
          local.get 0
          f64.const 0x1p+52 (;=4.5036e+15;)
          f64.mul
          i64.reinterpret_f64
          i64.const 234187180623265792
          i64.sub
          local.set 4
        end
        local.get 4
        i64.const 4604367669032910848
        i64.sub
        local.tee 5
        i64.const 46
        i64.shr_u
        i32.wrap_i64
        i32.const 63
        i32.and
        i32.const 4
        i32.shl
        local.tee 3
        f64.load offset=881896
        local.get 5
        i64.const 52
        i64.shr_s
        f64.convert_i64_s
        f64.add
        local.tee 2
        i32.const 881744
        f64.load
        local.tee 6
        local.get 3
        f64.load offset=881888
        local.get 4
        local.get 5
        i64.const -4503599627370496
        i64.and
        i64.sub
        f64.reinterpret_i64
        local.get 3
        f64.load offset=882912
        f64.sub
        local.get 3
        f64.load offset=882920
        f64.sub
        f64.mul
        local.tee 0
        i64.reinterpret_f64
        i64.const -4294967296
        i64.and
        f64.reinterpret_i64
        local.tee 7
        f64.mul
        local.tee 8
        f64.add
        local.tee 9
        local.get 0
        local.get 0
        f64.mul
        local.tee 1
        local.get 1
        local.get 1
        f64.mul
        local.get 0
        i32.const 881800
        f64.load
        f64.mul
        i32.const 881792
        f64.load
        f64.add
        f64.mul
        local.get 1
        local.get 0
        i32.const 881784
        f64.load
        f64.mul
        i32.const 881776
        f64.load
        f64.add
        f64.mul
        local.get 0
        i32.const 881768
        f64.load
        f64.mul
        i32.const 881760
        f64.load
        f64.add
        f64.add
        f64.add
        f64.mul
        local.get 0
        local.get 7
        f64.sub
        local.get 6
        f64.mul
        i32.const 881752
        f64.load
        local.get 0
        f64.mul
        f64.add
        local.get 8
        local.get 2
        local.get 9
        f64.sub
        f64.add
        f64.add
        f64.add
        f64.add
        local.set 0
      end
      local.get 0
    end)
  ;; Function 9887
  ;; Initial table slot: 2565
  (func $fn_9887 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    call $fn_3674)
  ;; Function 9888
  ;; Initial table slot: 2564
  (func $fn_9888 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    call $fn_1580)
  ;; Function 9889
  ;; Initial table slot: 2563
  (func $fn_9889 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    call $fn_2714)
  ;; Function 9890
  ;; Initial table slot: 2562
  (func $fn_9890 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    local.get 1
    call $via_image_encode_to_bytes_334)
  ;; Function 9891
  ;; Public source: SkSL::Intrinsics::(anonymous namespace)::evaluate_atanh(double, double, double) | src/sksl/ir/SkSLFunctionCall.cpp | match: exact
  ;; Initial table slot: 2561
  (func $fn_9891 (type 26) (param f64 f64 f64) (result f64)
    (local i64 i32)
    local.get 0
    f64.abs
    local.set 1
    block  ;; label = @1
      block (result f64)  ;; label = @2
        local.get 0
        i64.reinterpret_f64
        local.tee 3
        i64.const 52
        i64.shr_u
        i32.wrap_i64
        i32.const 2047
        i32.and
        local.tee 4
        i32.const 1021
        i32.le_u
        if  ;; label = @3
          local.get 4
          i32.const 991
          i32.lt_u
          br_if 2 (;@1;)
          local.get 1
          local.get 1
          f64.add
          local.tee 0
          local.get 1
          local.get 0
          f64.mul
          f64.const 0x1p+0 (;=1;)
          local.get 1
          f64.sub
          f64.div
          f64.add
          br 1 (;@2;)
        end
        local.get 1
        f64.const 0x1p+0 (;=1;)
        local.get 1
        f64.sub
        f64.div
        local.tee 0
        local.get 0
        f64.add
      end
      call $fn_3666
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      local.set 1
    end
    local.get 1
    f64.neg
    local.get 1
    local.get 3
    i64.const 0
    i64.lt_s
    select)
  ;; Function 9892
  ;; Public source: SkSL::Intrinsics::(anonymous namespace)::evaluate_acosh(double, double, double) | src/sksl/ir/SkSLFunctionCall.cpp | match: exact
  ;; Initial table slot: 2560
  (func $fn_9892 (type 26) (param f64 f64 f64) (result f64)
    (local i32)
    block (result f64)  ;; label = @1
      local.get 0
      i64.reinterpret_f64
      i64.const 52
      i64.shr_u
      i32.wrap_i64
      i32.const 2047
      i32.and
      local.tee 3
      i32.const 1023
      i32.le_u
      if  ;; label = @2
        local.get 0
        f64.const -0x1p+0 (;=-1;)
        f64.add
        local.tee 0
        local.get 0
        local.get 0
        f64.mul
        local.get 0
        local.get 0
        f64.add
        f64.add
        f64.sqrt
        f64.add
        call $fn_3666
        br 1 (;@1;)
      end
      local.get 3
      i32.const 1048
      i32.le_u
      if  ;; label = @2
        local.get 0
        local.get 0
        f64.add
        f64.const -0x1p+0 (;=-1;)
        local.get 0
        local.get 0
        local.get 0
        f64.mul
        f64.const -0x1p+0 (;=-1;)
        f64.add
        f64.sqrt
        f64.add
        f64.div
        f64.add
        call $fn_1580
        br 1 (;@1;)
      end
      local.get 0
      call $fn_1580
      f64.const 0x1.62e42fefa39efp-1 (;=0.693147;)
      f64.add
    end)
  ;; Function 9893
  ;; Public source: SkSL::Intrinsics::(anonymous namespace)::evaluate_asinh(double, double, double) | src/sksl/ir/SkSLFunctionCall.cpp | match: exact
  ;; Initial table slot: 2559
  (func $fn_9893 (type 26) (param f64 f64 f64) (result f64)
    (local i32 i64)
    local.get 0
    f64.abs
    local.set 1
    block  ;; label = @1
      local.get 0
      i64.reinterpret_f64
      local.tee 4
      i64.const 52
      i64.shr_u
      i32.wrap_i64
      i32.const 2047
      i32.and
      local.tee 3
      i32.const 1049
      i32.ge_u
      if  ;; label = @2
        local.get 1
        call $fn_1580
        f64.const 0x1.62e42fefa39efp-1 (;=0.693147;)
        f64.add
        local.set 1
        br 1 (;@1;)
      end
      local.get 3
      i32.const 1024
      i32.ge_u
      if  ;; label = @2
        local.get 1
        local.get 1
        f64.add
        f64.const 0x1p+0 (;=1;)
        local.get 1
        local.get 0
        local.get 0
        f64.mul
        f64.const 0x1p+0 (;=1;)
        f64.add
        f64.sqrt
        f64.add
        f64.div
        f64.add
        call $fn_1580
        local.set 1
        br 1 (;@1;)
      end
      local.get 3
      i32.const 997
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      local.get 0
      f64.mul
      local.tee 0
      local.get 0
      f64.const 0x1p+0 (;=1;)
      f64.add
      f64.sqrt
      f64.const 0x1p+0 (;=1;)
      f64.add
      f64.div
      f64.add
      call $fn_3666
      local.set 1
    end
    local.get 1
    f64.neg
    local.get 1
    local.get 4
    i64.const 0
    i64.lt_s
    select)
  ;; Function 9894
  ;; Initial table slot: 31
  (func $fn_9894 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    i32.const 24
    call $allocate_or_abort_207
    local.set 1
    local.get 0
    i32.load offset=4
    local.set 5
    local.get 0
    i32.load offset=8
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    i32.load offset=20
    local.set 3
    local.get 0
    i32.load offset=16
    local.set 2
    local.get 1
    local.get 0
    i32.load offset=12
    local.tee 0
    i32.store offset=12
    local.get 1
    local.get 4
    i32.store offset=8
    local.get 1
    local.get 5
    i32.store offset=4
    local.get 1
    i32.const 908724
    i32.store
    local.get 1
    local.get 0
    local.get 2
    local.get 0
    local.get 2
    i32.lt_u
    select
    i32.store offset=16
    local.get 1
    local.get 3
    local.get 2
    local.get 2
    local.get 0
    local.get 3
    local.get 0
    local.get 3
    i32.lt_u
    select
    i32.lt_u
    select
    local.tee 2
    local.get 0
    local.get 0
    local.get 2
    i32.gt_u
    select
    i32.store offset=20
    local.get 1)
  ;; Function 9895
  ;; Initial table slot: 2558
  (func $fn_9895 (type 26) (param f64 f64 f64) (result f64)
    (local i32 i32 i32 i32 i32 i64)
    block (result f64)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i64.reinterpret_f64
        i64.const 9223372036854775807
        i64.and
        i64.const 9218868437227405312
        i64.le_u
        if  ;; label = @3
          local.get 0
          i64.reinterpret_f64
          i64.const 9223372036854775807
          i64.and
          i64.const 9218868437227405313
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 1
        f64.add
        br 1 (;@1;)
      end
      local.get 1
      i64.reinterpret_f64
      local.tee 8
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.tee 3
      i32.const 1072693248
      i32.sub
      local.get 8
      i32.wrap_i64
      local.tee 6
      i32.or
      i32.eqz
      if  ;; label = @2
        local.get 0
        call $fn_3665
        br 1 (;@1;)
      end
      local.get 3
      i32.const 30
      i32.shr_u
      i32.const 2
      i32.and
      local.tee 7
      local.get 0
      i64.reinterpret_f64
      local.tee 8
      i64.const 63
      i64.shr_u
      i32.wrap_i64
      i32.or
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 8
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                i32.const 2147483647
                i32.and
                local.tee 5
                local.get 8
                i32.wrap_i64
                i32.or
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  i32.const 2
                  i32.sub
                  br_table 1 (;@6;) 2 (;@5;) 5 (;@2;)
                end
                f64.const 0x1.921fb54442d18p+0 (;=1.5708;)
                local.get 0
                f64.copysign
                local.get 3
                i32.const 2147483647
                i32.and
                local.tee 3
                local.get 6
                i32.or
                i32.eqz
                br_if 5 (;@1;)
                drop
                local.get 3
                i32.const 2146435072
                i32.ne
                br_if 2 (;@4;)
                local.get 5
                i32.const 2146435072
                i32.ne
                br_if 3 (;@3;)
                local.get 4
                i32.const 3
                i32.shl
                f64.load offset=893680
                br 5 (;@1;)
              end
              f64.const 0x1.921fb54442d18p+1 (;=3.14159;)
              br 4 (;@1;)
            end
            f64.const -0x1.921fb54442d18p+1 (;=-3.14159;)
            br 3 (;@1;)
          end
          f64.const 0x1.921fb54442d18p+0 (;=1.5708;)
          local.get 0
          f64.copysign
          local.get 5
          i32.const 2146435072
          i32.ne
          local.get 3
          i32.const 67108864
          i32.add
          local.get 5
          i32.ge_u
          i32.and
          i32.eqz
          br_if 2 (;@1;)
          drop
          block (result f64)  ;; label = @4
            local.get 7
            if  ;; label = @5
              f64.const 0x0p+0 (;=0;)
              local.get 5
              i32.const 67108864
              i32.add
              local.get 3
              i32.lt_u
              br_if 1 (;@4;)
              drop
            end
            local.get 0
            local.get 1
            f64.div
            f64.abs
            call $fn_3665
          end
          local.set 0
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.const 1
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;) 4 (;@2;)
              end
              local.get 0
              f64.neg
              br 4 (;@1;)
            end
            f64.const 0x1.921fb54442d18p+1 (;=3.14159;)
            local.get 0
            f64.const -0x1.1a62633145c07p-53 (;=-1.22465e-16;)
            f64.add
            f64.sub
            br 3 (;@1;)
          end
          local.get 0
          f64.const -0x1.1a62633145c07p-53 (;=-1.22465e-16;)
          f64.add
          f64.const -0x1.921fb54442d18p+1 (;=-3.14159;)
          f64.add
          br 2 (;@1;)
        end
        local.get 4
        i32.const 3
        i32.shl
        f64.load offset=893712
        local.set 0
      end
      local.get 0
    end)
  ;; Function 9896
  ;; Initial table slot: 2557
  (func $fn_9896 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    call $fn_3665)
  ;; Function 9897
  ;; Initial table slot: 2556
  (func $fn_9897 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    call $fn_3667)
  ;; Function 9898
  ;; Public source: SkSL::Intrinsics::(anonymous namespace)::evaluate_asin(double, double, double) | src/sksl/ir/SkSLFunctionCall.cpp | match: exact
  ;; Initial table slot: 2555
  (func $fn_9898 (type 26) (param f64 f64 f64) (result f64)
    (local i32 i64 f64)
    block (result f64)  ;; label = @1
      local.get 0
      i64.reinterpret_f64
      local.tee 4
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 2147483647
      i32.and
      local.tee 3
      i32.const 1072693248
      i32.ge_u
      if  ;; label = @2
        local.get 0
        f64.const 0x1.921fb54442d18p+0 (;=1.5708;)
        f64.mul
        f64.const 0x1p-120 (;=7.52316e-37;)
        f64.add
        local.get 4
        i32.wrap_i64
        local.get 3
        i32.const 1072693248
        i32.sub
        i32.or
        i32.eqz
        br_if 1 (;@1;)
        drop
        f64.const 0x0p+0 (;=0;)
        local.get 0
        local.get 0
        f64.sub
        f64.div
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 3
        i32.const 1071644671
        i32.le_u
        if  ;; label = @3
          local.get 3
          i32.const -1048576
          i32.add
          i32.const 1044381696
          i32.lt_u
          br_if 1 (;@2;)
          local.get 0
          local.get 0
          local.get 0
          f64.mul
          call $fn_2156
          f64.mul
          local.get 0
          f64.add
          br 2 (;@1;)
        end
        f64.const 0x1p+0 (;=1;)
        local.get 0
        f64.abs
        f64.sub
        f64.const 0x1p-1 (;=0.5;)
        f64.mul
        local.tee 2
        f64.sqrt
        local.set 0
        local.get 2
        call $fn_2156
        local.set 5
        block (result f64)  ;; label = @3
          local.get 3
          i32.const 1072640819
          i32.ge_u
          if  ;; label = @4
            f64.const 0x1.921fb54442d18p+0 (;=1.5708;)
            local.get 0
            local.get 5
            f64.mul
            local.get 0
            f64.add
            local.tee 0
            local.get 0
            f64.add
            f64.const -0x1.1a62633145c07p-54 (;=-6.12323e-17;)
            f64.add
            f64.sub
            br 1 (;@3;)
          end
          f64.const 0x1.921fb54442d18p-1 (;=0.785398;)
          local.get 0
          i64.reinterpret_f64
          i64.const -4294967296
          i64.and
          f64.reinterpret_i64
          local.tee 1
          local.get 1
          f64.add
          f64.sub
          local.get 0
          local.get 0
          f64.add
          local.get 5
          f64.mul
          f64.const 0x1.1a62633145c07p-54 (;=6.12323e-17;)
          local.get 2
          local.get 1
          local.get 1
          f64.mul
          f64.sub
          local.get 0
          local.get 1
          f64.add
          f64.div
          local.tee 0
          local.get 0
          f64.add
          f64.sub
          f64.sub
          f64.sub
          f64.const 0x1.921fb54442d18p-1 (;=0.785398;)
          f64.add
        end
        local.tee 0
        f64.neg
        local.get 0
        local.get 4
        i64.const 0
        i64.lt_s
        select
        local.set 0
      end
      local.get 0
    end)
  ;; Function 9899
  ;; Public source: SkSL::Intrinsics::(anonymous namespace)::evaluate_tanh(double, double, double) | src/sksl/ir/SkSLFunctionCall.cpp | match: exact
  ;; Initial table slot: 2554
  (func $fn_9899 (type 26) (param f64 f64 f64) (result f64)
    (local i64)
    block  ;; label = @1
      local.get 0
      f64.abs
      local.tee 1
      i64.reinterpret_f64
      local.tee 3
      i64.const 4603122931675955200
      i64.ge_u
      if  ;; label = @2
        local.get 3
        i64.const 4626322721511309312
        i64.ge_u
        if  ;; label = @3
          f64.const -0x0p+0 (;=-0;)
          local.get 1
          f64.div
          f64.const 0x1p+0 (;=1;)
          f64.add
          local.set 1
          br 2 (;@1;)
        end
        f64.const 0x1p+0 (;=1;)
        f64.const 0x1p+1 (;=2;)
        local.get 1
        local.get 1
        f64.add
        call $fn_2150
        f64.const 0x1p+1 (;=2;)
        f64.add
        f64.div
        f64.sub
        local.set 1
        br 1 (;@1;)
      end
      local.get 3
      i64.const 4598272728187797504
      i64.ge_u
      if  ;; label = @2
        local.get 1
        local.get 1
        f64.add
        call $fn_2150
        local.tee 1
        local.get 1
        f64.const 0x1p+1 (;=2;)
        f64.add
        f64.div
        local.set 1
        br 1 (;@1;)
      end
      local.get 3
      i64.const 4503599627370496
      i64.lt_u
      br_if 0 (;@1;)
      local.get 1
      f64.const -0x1p+1 (;=-2;)
      f64.mul
      call $fn_2150
      local.tee 1
      f64.neg
      local.get 1
      f64.const 0x1p+1 (;=2;)
      f64.add
      f64.div
      local.set 1
    end
    local.get 1
    f64.neg
    local.get 1
    local.get 0
    i64.reinterpret_f64
    i64.const 0
    i64.lt_s
    select)
