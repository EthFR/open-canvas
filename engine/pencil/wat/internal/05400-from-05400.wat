  ;; Function 5400
  ;; Public source: SkSL::SwitchCase::Make(SkSL::Position, long long, std::__2::unique_ptr<SkSL::Statement, std::__2::default_delete<SkSL::Statement>>) | src/sksl/ir/SkSLSwitchCase.cpp | match: exact
  (func $fn_5400 (type 35) (param i32 i64 i32) (result i32)
    (local i32)
    i32.const 32
    call $fn_245
    local.set 3
    local.get 0
    i32.load
    local.set 0
    local.get 3
    i32.const 23
    i32.store offset=8
    local.get 3
    local.get 0
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=24
    local.get 3
    local.get 1
    i64.store offset=16
    local.get 3
    i32.const 0
    i32.store8 offset=12
    local.get 3
    i32.const 934764
    i32.store
    local.get 3)
  ;; Function 5401
  ;; Public source: SkSL::DoStatement::~DoStatement() | match: likely
  ;; Initial table slot: 2511, 2524
  (func $fn_5401 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=16
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=12
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $fn_606)
  ;; Function 5402
  ;; Public source: SkSL::DoStatement::~DoStatement() | src/sksl/ir/SkSLDoStatement.cpp | match: exact
  ;; Initial table slot: 2510, 2523
  (func $fn_5402 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=16
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=12
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 5403
  ;; Public source: SkSL::ForStatement::Convert(SkSL::Context const&, SkSL::Position, SkSL::ForLoopPositions, std::__2::unique_ptr<SkSL::Statement, std::__2::default_delete<SkSL::Statement>>, std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>, std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>, std::__2::unique_ptr<SkSL::Statement, std::__2::default_delete<SkSL::Statement>>, std::__2::unique_ptr<SkSL::SymbolTable, std::__2::default_delete<SkSL::SymbolTable>>) | src/sksl/ir/SkSLForStatement.cpp | match: exact
  (func $fn_5403 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    local.get 4
    i32.store offset=132
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.load offset=8
              i32.const 12
              i32.sub
              br_table 0 (;@5;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 2 (;@3;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 2 (;@3;) 1 (;@4;)
            end
            i32.const 1
            local.set 11
            local.get 3
            i32.load offset=36
            i32.const 1
            i32.eq
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=28
            local.tee 10
            i32.eqz
            br_if 1 (;@3;)
            local.get 3
            i32.load offset=24
            local.tee 9
            local.get 10
            i32.const 2
            i32.shl
            i32.add
            local.set 10
            loop  ;; label = @5
              local.get 9
              i32.load
              i32.load offset=8
              i32.const 24
              i32.ne
              br_if 1 (;@4;)
              local.get 10
              local.get 9
              i32.const 4
              i32.add
              local.tee 9
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=8
          local.get 3
          i32.load offset=4
          local.set 0
          local.get 8
          i32.const 28
          i32.store offset=124
          local.get 8
          i32.const 39704
          i32.store offset=120
          local.get 8
          local.get 0
          i32.store offset=128
          local.get 8
          local.get 0
          i32.store offset=56
          local.get 8
          local.get 8
          i64.load offset=120 align=4
          i64.store offset=48
          local.get 8
          i32.const 56
          i32.add
          local.get 8
          i32.const 48
          i32.add
          call $fn_233
          br 1 (;@2;)
        end
        local.get 4
        if  ;; label = @3
          local.get 8
          local.get 0
          i32.load
          i32.load offset=96
          local.get 4
          local.get 0
          call $fn_688
          local.tee 4
          i32.store offset=132
          local.get 4
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 5
        if  ;; label = @3
          local.get 5
          local.get 0
          call $fn_3431
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=4
            local.tee 4
            i32.load offset=40
            local.get 4
            i32.load offset=48
            i32.or
            br_if 0 (;@4;)
            local.get 4
            i32.load8_u offset=1
            i32.const 5
            i32.sub
            i32.const 255
            i32.and
            i32.const 7
            i32.gt_u
            br_if 0 (;@4;)
            local.get 8
            local.get 1
            i32.load
            local.tee 4
            i32.store offset=116
            local.get 0
            i32.load offset=8
            local.set 1
            local.get 8
            local.get 4
            i32.store offset=40
            local.get 0
            local.get 8
            i32.const 40
            i32.add
            local.get 2
            local.get 3
            local.get 8
            i32.const 132
            i32.add
            local.get 5
            local.get 6
            local.get 1
            call $fn_5404
            local.tee 1
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 8
          local.get 1
          i32.load
          local.tee 4
          i32.store offset=44
          local.get 8
          local.get 4
          i32.store offset=112
          local.get 0
          local.get 8
          i32.const 44
          i32.add
          local.get 2
          local.get 3
          local.get 8
          i32.const 132
          i32.add
          local.get 5
          local.get 6
          i32.const 0
          call $fn_5404
          local.set 1
        end
        local.get 6
        local.get 0
        i32.load offset=8
        call $fn_2548
        i32.eqz
        if  ;; label = @3
          local.get 11
          if  ;; label = @4
            local.get 8
            local.get 7
            call $fn_5450
            local.tee 9
            i32.store offset=104
            local.get 8
            local.get 7
            i32.store offset=100
            local.get 8
            local.get 0
            i32.store offset=96
            local.get 8
            i32.const 934704
            i32.store offset=92
            block  ;; label = @5
              local.get 3
              i32.load offset=8
              i32.const 24
              i32.eq
              if  ;; label = @6
                local.get 7
                local.get 9
                local.get 3
                i32.load offset=12
                local.get 0
                call $fn_3414
                br 1 (;@5;)
              end
              local.get 8
              i32.const 92
              i32.add
              local.get 3
              call $fn_451
              drop
            end
            local.get 8
            local.get 4
            i32.store offset=88
            local.get 8
            i32.load offset=132
            local.set 0
            local.get 8
            i32.const 0
            i32.store offset=132
            local.get 8
            local.get 4
            i32.store offset=20
            local.get 8
            i64.const 17179869185
            i64.store offset=104 align=4
            local.get 8
            local.get 3
            i32.store offset=92
            local.get 8
            local.get 8
            i32.const 92
            i32.add
            i32.store offset=100
            local.get 8
            local.get 2
            i32.load offset=8
            i32.store offset=16
            local.get 8
            local.get 2
            i64.load align=4
            i64.store offset=8
            local.get 8
            i32.const 20
            i32.add
            local.get 8
            i32.const 8
            i32.add
            i32.const 0
            local.get 0
            local.get 5
            local.get 6
            local.get 1
            local.get 7
            call $fn_3397
            local.set 0
            local.get 8
            i32.const 100
            i32.add
            local.set 2
            block  ;; label = @5
              local.get 8
              i32.load offset=104
              local.tee 3
              local.get 8
              i32.load offset=108
              i32.const 1
              i32.shr_u
              i32.lt_s
              if  ;; label = @6
                local.get 8
                i32.load offset=100
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                local.get 0
                i32.store
                br 1 (;@5;)
              end
              local.get 3
              i32.const 1073741823
              i32.ge_u
              if  ;; label = @6
                call $fn_230
                local.get 8
                i32.load offset=104
                local.set 3
              end
              local.get 8
              i64.const 1073741823
              i64.store offset=152
              local.get 8
              i32.const 4
              i32.store offset=144
              local.get 8
              i32.const 136
              i32.add
              local.get 8
              i32.const 144
              i32.add
              local.get 3
              i32.const 1
              i32.add
              f64.const 0x1.8p+0 (;=1.5;)
              call $fn_220
              local.get 8
              i32.load offset=104
              i32.const 2
              i32.shl
              local.tee 1
              local.get 8
              i32.load offset=136
              i32.add
              local.get 0
              i32.store
              local.get 8
              i64.load offset=136
              local.set 12
              block  ;; label = @6
                local.get 1
                i32.eqz
                local.tee 0
                br_if 0 (;@6;)
                local.get 0
                br_if 0 (;@6;)
                local.get 12
                i32.wrap_i64
                local.get 8
                i32.load offset=100
                local.get 1
                memory.copy
              end
              local.get 8
              i32.load8_u offset=108
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 8
                i32.load offset=100
                call $free_if_nonzero_208
              end
              local.get 8
              local.get 12
              i64.store32 offset=100
              local.get 8
              local.get 12
              i64.const 33
              i64.shr_u
              i32.wrap_i64
              i32.const 1
              i32.or
              i32.store offset=108
              local.get 8
              i32.load offset=104
              local.set 3
            end
            local.get 8
            local.get 4
            i32.store offset=84
            local.get 8
            i64.const 17179869184
            i64.store offset=76 align=4
            local.get 8
            local.get 3
            i32.const 1
            i32.add
            i32.store offset=104
            local.get 8
            local.get 8
            i32.const -64
            i32.sub
            local.tee 0
            i32.store offset=72
            local.get 8
            i32.const 72
            i32.add
            local.get 2
            call $fn_342
            local.get 8
            local.get 8
            i32.load offset=84
            i32.store offset=4
            local.get 8
            i32.const 4
            i32.add
            local.get 0
            i32.const 1
            local.get 9
            call $fn_2547
            local.set 6
            local.get 8
            i32.load offset=76
            local.tee 0
            if  ;; label = @5
              local.get 8
              i32.load offset=72
              local.tee 3
              local.get 0
              i32.const 2
              i32.shl
              i32.add
              local.set 1
              loop  ;; label = @6
                local.get 3
                i32.load
                local.set 0
                local.get 3
                i32.const 0
                i32.store
                local.get 0
                if  ;; label = @7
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
                br_if 0 (;@6;)
              end
            end
            local.get 8
            i32.load8_u offset=80
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 8
              i32.load offset=72
              call $free_if_nonzero_208
            end
            local.get 8
            i32.load offset=104
            local.tee 0
            if  ;; label = @5
              local.get 8
              i32.load offset=100
              local.tee 3
              local.get 0
              i32.const 2
              i32.shl
              i32.add
              local.set 1
              loop  ;; label = @6
                local.get 3
                i32.load
                local.set 0
                local.get 3
                i32.const 0
                i32.store
                local.get 0
                if  ;; label = @7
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
                br_if 0 (;@6;)
              end
            end
            local.get 8
            i32.load8_u offset=108
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 8
              i32.load offset=100
              call $free_if_nonzero_208
            end
            i32.const 0
            br 3 (;@1;)
          end
          local.get 8
          local.get 4
          i32.store offset=60
          local.get 8
          i32.load offset=132
          local.set 0
          local.get 8
          i32.const 0
          i32.store offset=132
          local.get 8
          local.get 4
          i32.store offset=36
          local.get 8
          local.get 2
          i32.load offset=8
          i32.store offset=32
          local.get 8
          local.get 2
          i64.load align=4
          i64.store offset=24
          local.get 8
          i32.const 36
          i32.add
          local.get 8
          i32.const 24
          i32.add
          local.get 3
          local.get 0
          local.get 5
          local.get 6
          local.get 1
          local.get 7
          call $fn_3397
          local.set 6
          i32.const 0
          br 2 (;@1;)
        end
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        call $free
      end
      local.get 7
      if  ;; label = @2
        local.get 7
        call $fn_646
        call $free
      end
      local.get 6
      if  ;; label = @2
        local.get 6
        local.get 6
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      i32.const 0
      local.set 6
      local.get 5
      if  ;; label = @2
        local.get 5
        local.get 5
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 3
    end
    local.set 0
    local.get 8
    i32.load offset=132
    local.set 1
    local.get 8
    i32.const 0
    i32.store offset=132
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 8
    i32.const 160
    i32.add
    global.set 0
    local.get 6)
  ;; Function 5404
  ;; Public source: SkSL::Analysis::GetLoopUnrollInfo(SkSL::Context const&, SkSL::Position, SkSL::ForLoopPositions const&, SkSL::Statement const*, std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>*, SkSL::Expression const*, SkSL::Statement const*, SkSL::ErrorReporter*) | src/sksl/analysis/SkSLGetLoopUnrollInfo.cpp | match: close
  (func $fn_5404 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 f64 f64 f64 i64 i64)
    global.get 0
    i32.const 656
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    i32.const 0
    i32.store offset=648
    local.get 8
    i64.const 0
    i64.store offset=640 align=4
    local.get 8
    i32.const 934292
    i32.store offset=636
    i32.const 32
    call $allocate_or_abort_207
    local.tee 9
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 9
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 7
    local.get 8
    i32.const 636
    i32.add
    local.get 7
    select
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.load
          local.set 1
          local.get 2
          i32.load
          local.set 0
          local.get 8
          i32.const 24
          i32.store offset=628
          local.get 8
          i32.const 47933
          i32.store offset=624
          local.get 8
          local.get 8
          i64.load offset=624 align=4
          i64.store
          local.get 8
          local.get 1
          local.get 0
          local.get 0
          i32.const 16777215
          i32.and
          i32.const 16777215
          i32.eq
          select
          local.tee 0
          i32.store offset=632
          local.get 8
          local.get 0
          i32.store offset=12
          local.get 7
          local.get 8
          i32.const 12
          i32.add
          local.get 8
          call $fn_233
          br 1 (;@2;)
        end
        local.get 3
        i32.load offset=8
        i32.const 24
        i32.ne
        if  ;; label = @3
          local.get 3
          i32.load offset=4
          local.set 0
          local.get 8
          i32.const 24
          i32.store offset=616
          local.get 8
          i32.const 47958
          i32.store offset=612
          local.get 8
          local.get 0
          i32.store offset=620
          local.get 8
          local.get 0
          i32.store offset=352
          local.get 8
          local.get 8
          i64.load offset=612 align=4
          i64.store offset=344
          local.get 7
          local.get 8
          i32.const 352
          i32.add
          local.get 8
          i32.const 344
          i32.add
          call $fn_233
          br 1 (;@2;)
        end
        local.get 3
        i32.load offset=16
        local.tee 10
        local.get 10
        i32.load
        i32.load offset=32
        call_indirect (type 1)
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 3
          i32.load offset=4
          local.set 0
          local.get 8
          i32.const 27
          i32.store offset=604
          local.get 8
          i32.const 26005
          i32.store offset=600
          local.get 8
          local.get 0
          i32.store offset=608
          local.get 8
          local.get 0
          i32.store offset=340
          local.get 8
          local.get 8
          i64.load offset=600 align=4
          i64.store offset=328
          local.get 7
          local.get 8
          i32.const 340
          i32.add
          local.get 8
          i32.const 328
          i32.add
          call $fn_233
          br 1 (;@2;)
        end
        local.get 3
        i32.load offset=20
        if  ;; label = @3
          local.get 3
          i32.load offset=4
          local.set 0
          local.get 8
          i32.const 27
          i32.store offset=592
          local.get 8
          i32.const 26005
          i32.store offset=588
          local.get 8
          local.get 0
          i32.store offset=596
          local.get 8
          local.get 0
          i32.store offset=324
          local.get 8
          local.get 8
          i64.load offset=588 align=4
          i64.store offset=312
          local.get 7
          local.get 8
          i32.const 324
          i32.add
          local.get 8
          i32.const 312
          i32.add
          call $fn_233
          br 1 (;@2;)
        end
        local.get 3
        i32.load offset=24
        local.tee 10
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.load offset=4
          local.set 0
          local.get 8
          i32.const 30
          i32.store offset=580
          local.get 8
          i32.const 39673
          i32.store offset=576
          local.get 8
          local.get 0
          i32.store offset=584
          local.get 8
          local.get 0
          i32.store offset=28
          local.get 8
          local.get 8
          i64.load offset=576 align=4
          i64.store offset=16
          local.get 7
          local.get 8
          i32.const 28
          i32.add
          local.get 8
          i32.const 16
          i32.add
          call $fn_233
          br 1 (;@2;)
        end
        local.get 10
        local.get 9
        i32.const 8
        i32.add
        call $fn_2056
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.load offset=4
          local.set 0
          local.get 8
          i32.const 52
          i32.store offset=568
          local.get 8
          i32.const 48365
          i32.store offset=564
          local.get 8
          local.get 0
          i32.store offset=572
          local.get 8
          local.get 0
          i32.store offset=308
          local.get 8
          local.get 8
          i64.load offset=564 align=4
          i64.store offset=296
          local.get 7
          local.get 8
          i32.const 308
          i32.add
          local.get 8
          i32.const 296
          i32.add
          call $fn_233
          br 1 (;@2;)
        end
        local.get 9
        local.get 3
        i32.load offset=12
        local.tee 11
        i32.store
        block  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 4
            i32.load
            local.tee 10
            br_if 1 (;@3;)
          end
          local.get 1
          i32.load
          local.set 1
          local.get 2
          i32.load offset=4
          local.set 0
          local.get 8
          i32.const 17
          i32.store offset=556
          local.get 8
          i32.const 47385
          i32.store offset=552
          local.get 8
          local.get 8
          i64.load offset=552 align=4
          i64.store offset=32
          local.get 8
          local.get 1
          local.get 0
          local.get 0
          i32.const 16777215
          i32.and
          i32.const 16777215
          i32.eq
          select
          local.tee 0
          i32.store offset=560
          local.get 8
          local.get 0
          i32.store offset=44
          local.get 7
          local.get 8
          i32.const 44
          i32.add
          local.get 8
          i32.const 32
          i32.add
          call $fn_233
          br 1 (;@2;)
        end
        local.get 10
        i32.load offset=8
        i32.const 25
        i32.ne
        if  ;; label = @3
          local.get 10
          i32.load offset=4
          local.set 0
          local.get 8
          i32.const 17
          i32.store offset=544
          local.get 8
          i32.const 47454
          i32.store offset=540
          local.get 8
          local.get 0
          i32.store offset=548
          local.get 8
          local.get 0
          i32.store offset=292
          local.get 8
          local.get 8
          i64.load offset=540 align=4
          i64.store offset=280
          local.get 7
          local.get 8
          i32.const 292
          i32.add
          local.get 8
          i32.const 280
          i32.add
          call $fn_233
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 10
          i32.load offset=16
          local.tee 12
          i32.load offset=8
          i32.const 50
          i32.eq
          if  ;; label = @4
            local.get 11
            local.get 12
            i32.load offset=16
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 10
          i32.load offset=4
          local.set 0
          local.get 8
          i32.const 50
          i32.store offset=532
          local.get 8
          i32.const 47403
          i32.store offset=528
          local.get 8
          local.get 0
          i32.store offset=536
          local.get 8
          local.get 0
          i32.store offset=276
          local.get 8
          local.get 8
          i64.load offset=528 align=4
          i64.store offset=264
          local.get 7
          local.get 8
          i32.const 276
          i32.add
          local.get 8
          i32.const 264
          i32.add
          call $fn_233
          br 1 (;@2;)
        end
        local.get 10
        i32.load8_u offset=20
        i32.const 16
        i32.sub
        i32.const 255
        i32.and
        i32.const 6
        i32.ge_u
        if  ;; label = @3
          local.get 10
          i32.load offset=4
          local.set 0
          local.get 8
          i32.const 27
          i32.store offset=520
          local.get 8
          i32.const 38540
          i32.store offset=516
          local.get 8
          local.get 0
          i32.store offset=524
          local.get 8
          local.get 0
          i32.store offset=260
          local.get 8
          local.get 8
          i64.load offset=516 align=4
          i64.store offset=248
          local.get 7
          local.get 8
          i32.const 260
          i32.add
          local.get 8
          i32.const 248
          i32.add
          call $fn_233
          br 1 (;@2;)
        end
        local.get 8
        i64.const 0
        i64.store offset=504
        local.get 10
        i32.load offset=24
        local.get 8
        i32.const 504
        i32.add
        call $fn_2056
        i32.eqz
        if  ;; label = @3
          local.get 10
          i32.load offset=4
          local.set 0
          local.get 8
          i32.const 54
          i32.store offset=496
          local.get 8
          i32.const 48310
          i32.store offset=492
          local.get 8
          local.get 0
          i32.store offset=500
          local.get 8
          local.get 0
          i32.store offset=244
          local.get 8
          local.get 8
          i64.load offset=492 align=4
          i64.store offset=232
          local.get 7
          local.get 8
          i32.const 244
          i32.add
          local.get 8
          i32.const 232
          i32.add
          call $fn_233
          br 1 (;@2;)
        end
        local.get 5
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.load
          local.set 1
          local.get 2
          i32.load offset=8
          local.set 0
          local.get 8
          i32.const 23
          i32.store offset=484
          local.get 8
          i32.const 48734
          i32.store offset=480
          local.get 8
          local.get 8
          i64.load offset=480 align=4
          i64.store offset=48
          local.get 8
          local.get 1
          local.get 0
          local.get 0
          i32.const 16777215
          i32.and
          i32.const 16777215
          i32.eq
          select
          local.tee 0
          i32.store offset=488
          local.get 8
          local.get 0
          i32.store offset=60
          local.get 7
          local.get 8
          i32.const 60
          i32.add
          local.get 8
          i32.const 48
          i32.add
          call $fn_233
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 5
                      i32.load offset=8
                      i32.const 25
                      i32.sub
                      br_table 0 (;@9;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 2 (;@7;) 1 (;@8;) 3 (;@6;)
                    end
                    block  ;; label = @9
                      local.get 5
                      i32.load offset=16
                      local.tee 2
                      i32.load offset=8
                      i32.const 50
                      i32.eq
                      if  ;; label = @10
                        local.get 9
                        i32.load
                        local.get 2
                        i32.load offset=16
                        i32.eq
                        br_if 1 (;@9;)
                      end
                      local.get 5
                      i32.load offset=4
                      local.set 0
                      local.get 8
                      i32.const 38
                      i32.store offset=472
                      local.get 8
                      i32.const 48659
                      i32.store offset=468
                      local.get 8
                      local.get 0
                      i32.store offset=476
                      local.get 8
                      local.get 0
                      i32.store offset=164
                      local.get 8
                      local.get 8
                      i64.load offset=468 align=4
                      i64.store offset=152
                      local.get 7
                      local.get 8
                      i32.const 164
                      i32.add
                      local.get 8
                      i32.const 152
                      i32.add
                      call $fn_233
                      br 7 (;@2;)
                    end
                    local.get 5
                    i32.load offset=24
                    local.get 9
                    i32.const 16
                    i32.add
                    call $fn_2056
                    i32.eqz
                    if  ;; label = @9
                      local.get 5
                      i32.load offset=4
                      local.set 0
                      local.get 8
                      i32.const 52
                      i32.store offset=460
                      local.get 8
                      i32.const 48257
                      i32.store offset=456
                      local.get 8
                      local.get 0
                      i32.store offset=464
                      local.get 8
                      local.get 0
                      i32.store offset=148
                      local.get 8
                      local.get 8
                      i64.load offset=456 align=4
                      i64.store offset=136
                      local.get 7
                      local.get 8
                      i32.const 148
                      i32.add
                      local.get 8
                      i32.const 136
                      i32.add
                      call $fn_233
                      br 7 (;@2;)
                    end
                    local.get 5
                    i32.load8_u offset=20
                    i32.const 22
                    i32.sub
                    br_table 4 (;@4;) 3 (;@5;) 5 (;@3;)
                  end
                  block  ;; label = @8
                    local.get 5
                    i32.load offset=20
                    local.tee 2
                    i32.load offset=8
                    i32.const 50
                    i32.eq
                    if  ;; label = @9
                      local.get 9
                      i32.load
                      local.get 2
                      i32.load offset=16
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    local.get 5
                    i32.load offset=4
                    local.set 0
                    local.get 8
                    i32.const 38
                    i32.store offset=436
                    local.get 8
                    i32.const 48659
                    i32.store offset=432
                    local.get 8
                    local.get 0
                    i32.store offset=440
                    local.get 8
                    local.get 0
                    i32.store offset=196
                    local.get 8
                    local.get 8
                    i64.load offset=432 align=4
                    i64.store offset=184
                    local.get 7
                    local.get 8
                    i32.const 196
                    i32.add
                    local.get 8
                    i32.const 184
                    i32.add
                    call $fn_233
                    br 6 (;@2;)
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 5
                        i32.load8_u offset=16
                        i32.const 32
                        i32.sub
                        br_table 0 (;@10;) 1 (;@9;) 2 (;@8;)
                      end
                      local.get 9
                      i64.const 4607182418800017408
                      i64.store offset=16
                      br 5 (;@4;)
                    end
                    local.get 9
                    i64.const -4616189618054758400
                    i64.store offset=16
                    br 4 (;@4;)
                  end
                  local.get 5
                  i32.load offset=4
                  local.set 0
                  local.get 8
                  i32.const 35
                  i32.store offset=424
                  local.get 8
                  i32.const 48698
                  i32.store offset=420
                  local.get 8
                  local.get 0
                  i32.store offset=428
                  local.get 8
                  local.get 0
                  i32.store offset=180
                  local.get 8
                  local.get 8
                  i64.load offset=420 align=4
                  i64.store offset=168
                  local.get 7
                  local.get 8
                  i32.const 180
                  i32.add
                  local.get 8
                  i32.const 168
                  i32.add
                  call $fn_233
                  br 5 (;@2;)
                end
                block  ;; label = @7
                  local.get 5
                  i32.load offset=16
                  local.tee 2
                  i32.load offset=8
                  i32.const 50
                  i32.eq
                  if  ;; label = @8
                    local.get 9
                    i32.load
                    local.get 2
                    i32.load offset=16
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  local.get 5
                  i32.load offset=4
                  local.set 0
                  local.get 8
                  i32.const 38
                  i32.store offset=412
                  local.get 8
                  i32.const 48659
                  i32.store offset=408
                  local.get 8
                  local.get 0
                  i32.store offset=416
                  local.get 8
                  local.get 0
                  i32.store offset=228
                  local.get 8
                  local.get 8
                  i64.load offset=408 align=4
                  i64.store offset=216
                  local.get 7
                  local.get 8
                  i32.const 228
                  i32.add
                  local.get 8
                  i32.const 216
                  i32.add
                  call $fn_233
                  br 5 (;@2;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 5
                      i32.load8_u offset=20
                      i32.const 32
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 2 (;@7;)
                    end
                    local.get 9
                    i64.const 4607182418800017408
                    i64.store offset=16
                    br 4 (;@4;)
                  end
                  local.get 9
                  i64.const -4616189618054758400
                  i64.store offset=16
                  br 3 (;@4;)
                end
                local.get 5
                i32.load offset=4
                local.set 0
                local.get 8
                i32.const 35
                i32.store offset=400
                local.get 8
                i32.const 48698
                i32.store offset=396
                local.get 8
                local.get 0
                i32.store offset=404
                local.get 8
                local.get 0
                i32.store offset=212
                local.get 8
                local.get 8
                i64.load offset=396 align=4
                i64.store offset=200
                local.get 7
                local.get 8
                i32.const 212
                i32.add
                local.get 8
                i32.const 200
                i32.add
                call $fn_233
                br 4 (;@2;)
              end
              local.get 5
              i32.load offset=4
              local.set 0
              local.get 8
              i32.const 23
              i32.store offset=388
              local.get 8
              i32.const 48758
              i32.store offset=384
              local.get 8
              local.get 0
              i32.store offset=392
              local.get 8
              local.get 0
              i32.store offset=76
              local.get 8
              local.get 8
              i64.load offset=384 align=4
              i64.store offset=64
              local.get 7
              local.get 8
              i32.const 76
              i32.add
              local.get 8
              i32.const -64
              i32.sub
              call $fn_233
              br 3 (;@2;)
            end
            local.get 9
            local.get 9
            f64.load offset=16
            f64.neg
            f64.store offset=16
          end
          local.get 3
          i32.load offset=12
          local.set 5
          global.get 0
          i32.const 16
          i32.sub
          local.tee 2
          global.set 0
          local.get 2
          local.get 5
          i32.store offset=12
          local.get 2
          i32.const 934256
          i32.store offset=8
          local.get 2
          i32.const 8
          i32.add
          local.get 6
          call $fn_451
          local.get 2
          i32.const 16
          i32.add
          global.set 0
          if  ;; label = @4
            local.get 6
            i32.load offset=4
            local.set 0
            local.get 8
            i32.const 55
            i32.store offset=376
            local.get 8
            i32.const 45252
            i32.store offset=372
            local.get 8
            local.get 0
            i32.store offset=380
            local.get 8
            local.get 0
            i32.store offset=108
            local.get 8
            local.get 8
            i64.load offset=372 align=4
            i64.store offset=96
            local.get 7
            local.get 8
            i32.const 108
            i32.add
            local.get 8
            i32.const 96
            i32.add
            call $fn_233
            br 2 (;@2;)
          end
          i32.const 0
          local.set 2
          local.get 9
          i32.const 0
          i32.store offset=24
          local.get 3
          i32.load offset=16
          local.tee 3
          local.get 3
          i32.load
          i32.load offset=32
          call_indirect (type 1)
          i32.const 1
          i32.sub
          i32.const 255
          i32.and
          i32.const 2
          i32.lt_u
          local.set 3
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
                              local.get 10
                              i32.load8_u offset=20
                              i32.const 16
                              i32.sub
                              br_table 6 (;@7;) 4 (;@9;) 0 (;@13;) 1 (;@12;) 2 (;@11;) 3 (;@10;) 8 (;@5;)
                            end
                            local.get 9
                            local.get 9
                            f64.load offset=8
                            local.get 8
                            f64.load offset=504
                            local.get 9
                            f64.load offset=16
                            i32.const 1
                            i32.const 0
                            local.get 3
                            call $fn_2544
                            local.tee 3
                            i32.store offset=24
                            br 4 (;@8;)
                          end
                          local.get 9
                          local.get 9
                          f64.load offset=8
                          local.get 8
                          f64.load offset=504
                          local.get 9
                          f64.load offset=16
                          i32.const 0
                          i32.const 0
                          local.get 3
                          call $fn_2544
                          local.tee 3
                          i32.store offset=24
                          br 3 (;@8;)
                        end
                        local.get 9
                        local.get 9
                        f64.load offset=8
                        local.get 8
                        f64.load offset=504
                        local.get 9
                        f64.load offset=16
                        i32.const 1
                        i32.const 1
                        local.get 3
                        call $fn_2544
                        local.tee 3
                        i32.store offset=24
                        br 2 (;@8;)
                      end
                      local.get 9
                      local.get 9
                      f64.load offset=8
                      local.get 8
                      f64.load offset=504
                      local.get 9
                      f64.load offset=16
                      i32.const 0
                      i32.const 1
                      local.get 3
                      call $fn_2544
                      local.tee 3
                      i32.store offset=24
                      br 1 (;@8;)
                    end
                    local.get 9
                    block (result i32)  ;; label = @9
                      local.get 9
                      f64.load offset=8
                      local.set 14
                      local.get 8
                      f64.load offset=504
                      local.set 15
                      local.get 9
                      f64.load offset=16
                      local.set 13
                      i32.const 0
                      local.set 5
                      local.get 3
                      if  ;; label = @10
                        i32.const 100000
                        local.get 13
                        i32.trunc_sat_f64_s
                        local.tee 2
                        i32.eqz
                        br_if 1 (;@9;)
                        drop
                        local.get 15
                        i32.trunc_sat_f64_s
                        local.tee 6
                        i64.extend_i32_s
                        local.get 14
                        i32.trunc_sat_f64_s
                        i64.extend_i32_s
                        local.tee 16
                        i64.sub
                        local.tee 17
                        i32.wrap_i64
                        local.set 3
                        i32.const 100000
                        i32.const 100000
                        i32.const 100000
                        i32.const 100000
                        block (result i32)  ;; label = @11
                          block  ;; label = @12
                            local.get 2
                            i32.const -1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 3
                            i32.const -2147483648
                            i32.ne
                            br_if 0 (;@12;)
                            i32.const -2147483648
                            br 1 (;@11;)
                          end
                          local.get 17
                          i64.const 2147483648
                          i64.add
                          i64.const 4294967296
                          i64.lt_u
                          local.set 5
                          local.get 3
                          local.get 2
                          i32.div_s
                        end
                        local.tee 3
                        local.get 3
                        i32.const 100000
                        i32.ge_u
                        select
                        local.get 6
                        local.get 16
                        local.get 3
                        i64.extend_i32_s
                        local.get 2
                        i64.extend_i32_s
                        i64.mul
                        local.tee 17
                        i64.extend32_s
                        i64.add
                        local.tee 16
                        i32.wrap_i64
                        i32.ne
                        select
                        i32.const 100000
                        local.get 5
                        select
                        local.get 17
                        i64.const 2147483648
                        i64.add
                        i64.const 4294967296
                        i64.ge_u
                        select
                        local.get 16
                        i64.const 2147483648
                        i64.add
                        i64.const 4294967296
                        i64.ge_u
                        select
                        br 1 (;@9;)
                      end
                      i32.const 100000
                      local.set 2
                      block  ;; label = @10
                        local.get 13
                        f64.const 0x0p+0 (;=0;)
                        f64.eq
                        br_if 0 (;@10;)
                        local.get 15
                        local.get 14
                        f64.sub
                        local.get 13
                        f64.div
                        local.tee 14
                        i64.reinterpret_f64
                        i64.const 9223372036854775807
                        i64.and
                        i64.const 9218868437227405311
                        i64.gt_u
                        br_if 0 (;@10;)
                        local.get 14
                        f64.ceil
                        local.tee 13
                        f64.const 0x0p+0 (;=0;)
                        f64.lt
                        br_if 0 (;@10;)
                        local.get 13
                        local.get 14
                        f64.ne
                        br_if 0 (;@10;)
                        local.get 13
                        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                        local.get 13
                        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                        f64.lt
                        select
                        local.tee 13
                        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
                        local.get 13
                        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
                        f64.gt
                        select
                        i32.trunc_sat_f64_s
                        local.set 2
                      end
                      local.get 2
                    end
                    i32.store offset=24
                    block  ;; label = @9
                      local.get 9
                      i32.load
                      i32.load offset=20
                      local.tee 2
                      local.get 2
                      i32.load
                      i32.load offset=40
                      call_indirect (type 1)
                      local.tee 2
                      local.get 2
                      i32.load
                      i32.load offset=32
                      call_indirect (type 1)
                      br_if 0 (;@9;)
                      local.get 9
                      f64.load offset=16
                      local.set 13
                      local.get 8
                      local.get 10
                      i32.load offset=4
                      i32.store offset=368
                      local.get 8
                      local.get 10
                      i32.load offset=16
                      local.tee 2
                      i32.load offset=4
                      local.tee 3
                      i32.store offset=652
                      local.get 2
                      i32.load
                      i32.load offset=24
                      local.set 5
                      local.get 8
                      local.get 3
                      i32.store offset=132
                      local.get 2
                      local.get 8
                      i32.const 132
                      i32.add
                      local.get 5
                      call_indirect (type 3)
                      local.set 3
                      local.get 8
                      local.get 10
                      i32.load offset=24
                      local.tee 2
                      i32.load offset=4
                      local.tee 5
                      i32.store offset=652
                      local.get 2
                      i32.load
                      i32.load offset=24
                      local.set 6
                      local.get 8
                      local.get 5
                      i32.store offset=128
                      local.get 2
                      local.get 8
                      i32.const 128
                      i32.add
                      local.get 6
                      call_indirect (type 3)
                      local.set 2
                      local.get 8
                      local.get 8
                      i32.load offset=368
                      i32.store offset=124
                      local.get 0
                      local.get 8
                      i32.const 124
                      i32.add
                      local.get 3
                      i32.const 18
                      i32.const 19
                      local.get 13
                      f64.const 0x0p+0 (;=0;)
                      f64.gt
                      select
                      local.get 2
                      call $fn_828
                      local.set 2
                      local.get 4
                      i32.load
                      local.set 0
                      local.get 4
                      local.get 2
                      i32.store
                      local.get 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 0
                      i32.load
                      i32.load offset=4
                      call_indirect (type 0)
                    end
                    local.get 9
                    i32.load offset=24
                    local.set 3
                  end
                  local.get 3
                  i32.const 100000
                  i32.ge_s
                  br_if 1 (;@6;)
                  br 6 (;@1;)
                end
                local.get 9
                f64.load offset=8
                local.get 8
                f64.load offset=504
                f64.ne
                br_if 2 (;@4;)
                i32.const 1
                local.set 2
                local.get 9
                f64.load offset=16
                f64.const 0x0p+0 (;=0;)
                f64.ne
                br_if 2 (;@4;)
                local.get 9
                i32.const 100000
                i32.store offset=24
              end
              local.get 1
              i32.load
              local.set 0
              local.get 8
              i32.const 51
              i32.store offset=360
              local.get 8
              i32.const 34365
              i32.store offset=356
              local.get 8
              local.get 0
              i32.store offset=364
              local.get 8
              local.get 0
              i32.store offset=120
              local.get 8
              local.get 8
              i64.load offset=356 align=4
              i64.store offset=112
              local.get 7
              local.get 8
              i32.const 120
              i32.add
              local.get 8
              i32.const 112
              i32.add
              call $fn_233
              br 3 (;@2;)
            end
            unreachable
          end
          local.get 9
          local.get 2
          i32.store offset=24
          br 2 (;@1;)
        end
        local.get 5
        i32.load offset=4
        local.set 0
        local.get 8
        i32.const 35
        i32.store offset=448
        local.get 8
        i32.const 48698
        i32.store offset=444
        local.get 8
        local.get 0
        i32.store offset=452
        local.get 8
        local.get 0
        i32.store offset=92
        local.get 8
        local.get 8
        i64.load offset=444 align=4
        i64.store offset=80
        local.get 7
        local.get 8
        i32.const 92
        i32.add
        local.get 8
        i32.const 80
        i32.add
        call $fn_233
      end
      local.get 9
      call $free
      i32.const 0
      local.set 9
    end
    local.get 8
    i32.const 656
    i32.add
    global.set 0
    local.get 9)
  ;; Function 5405
  ;; Public source: SkSL::IfStatement::Make(SkSL::Context const&, SkSL::Position, std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>, std::__2::unique_ptr<SkSL::Statement, std::__2::default_delete<SkSL::Statement>>, std::__2::unique_ptr<SkSL::Statement, std::__2::default_delete<SkSL::Statement>>) | src/sksl/ir/SkSLIfStatement.cpp | match: exact
  (func $fn_5405 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    i32.const 1
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=4
                    i32.load8_u offset=28
                    i32.const 1
                    i32.ne
                    if  ;; label = @9
                      local.get 4
                      local.set 7
                      local.get 3
                      local.set 6
                      br 1 (;@8;)
                    end
                    local.get 3
                    local.get 3
                    i32.load
                    i32.load offset=12
                    call_indirect (type 1)
                    local.set 6
                    local.get 4
                    if  ;; label = @9
                      local.get 4
                      local.get 4
                      i32.load
                      i32.load offset=12
                      call_indirect (type 1)
                      local.set 5
                    end
                    local.get 5
                    local.get 6
                    i32.and
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 0
                      local.get 2
                      call $fn_1361
                      local.set 0
                      local.get 3
                      local.set 1
                      i32.const 0
                      br 5 (;@4;)
                    end
                    block  ;; label = @9
                      local.get 2
                      call $fn_690
                      local.tee 0
                      i32.load offset=8
                      i32.const 41
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=12
                      local.tee 7
                      local.get 7
                      i32.load
                      i32.load offset=32
                      call_indirect (type 1)
                      i32.const 3
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      f64.load offset=16
                      f64.const 0x0p+0 (;=0;)
                      f64.ne
                      if  ;; label = @10
                        i32.const 0
                        local.set 1
                        local.get 6
                        i32.eqz
                        br_if 5 (;@5;)
                        local.get 3
                        i32.load offset=8
                        i32.const 20
                        i32.eq
                        br_if 5 (;@5;)
                        i32.const 12
                        call $fn_245
                        local.tee 0
                        i64.const 85916123135
                        i64.store offset=4 align=4
                        local.get 0
                        i32.const 935440
                        i32.store
                        local.get 3
                        local.get 3
                        i32.load
                        i32.load offset=4
                        call_indirect (type 0)
                        local.get 2
                        br 6 (;@4;)
                      end
                      local.get 4
                      if  ;; label = @10
                        local.get 5
                        i32.eqz
                        br_if 4 (;@6;)
                        local.get 4
                        i32.load offset=8
                        i32.const 20
                        i32.eq
                        br_if 4 (;@6;)
                      end
                      i32.const 12
                      call $fn_245
                      local.tee 0
                      i64.const 85916123135
                      i64.store offset=4 align=4
                      local.get 0
                      i32.const 935440
                      i32.store
                      local.get 4
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 4
                      local.get 4
                      i32.load
                      i32.load offset=4
                      call_indirect (type 0)
                      br 2 (;@7;)
                    end
                    block  ;; label = @9
                      local.get 6
                      i32.eqz
                      if  ;; label = @10
                        local.get 3
                        local.set 6
                        br 1 (;@9;)
                      end
                      local.get 3
                      i32.load offset=8
                      i32.const 20
                      i32.eq
                      if  ;; label = @10
                        local.get 3
                        local.set 6
                        br 1 (;@9;)
                      end
                      i32.const 12
                      call $fn_245
                      local.tee 6
                      i64.const 85916123135
                      i64.store offset=4 align=4
                      local.get 6
                      i32.const 935440
                      i32.store
                      local.get 3
                      local.get 3
                      i32.load
                      i32.load offset=4
                      call_indirect (type 0)
                    end
                    i32.const 0
                    local.set 7
                    local.get 4
                    i32.eqz
                    local.get 5
                    i32.const 1
                    i32.xor
                    i32.or
                    if  ;; label = @9
                      i32.const 0
                      local.get 4
                      local.get 5
                      select
                      local.set 7
                      br 1 (;@8;)
                    end
                    local.get 4
                    local.get 4
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  i32.const 24
                  call $fn_245
                  local.set 0
                  local.get 1
                  i32.load
                  local.set 1
                  local.get 0
                  i32.const 19
                  i32.store offset=8
                  local.get 0
                  local.get 1
                  i32.store offset=4
                  local.get 0
                  local.get 7
                  i32.store offset=20
                  local.get 0
                  local.get 6
                  i32.store offset=16
                  local.get 0
                  local.get 2
                  i32.store offset=12
                  local.get 0
                  i32.const 934656
                  i32.store
                  br 6 (;@1;)
                end
                local.get 3
                local.set 1
                local.get 2
                local.set 5
                br 3 (;@3;)
              end
              local.get 3
              local.set 1
              local.get 2
              local.set 5
              local.get 4
              local.set 0
              br 2 (;@3;)
            end
            local.get 3
            local.set 0
            local.get 2
          end
          local.set 5
          local.get 4
          if  ;; label = @4
            local.get 4
            local.get 4
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 5
      i32.load
      i32.load offset=4
      call_indirect (type 0)
      local.get 0
      return
    end
    local.get 0)
  ;; Function 5406
  ;; Public source: SkSL::FunctionDefinition::Convert(SkSL::Context const&, SkSL::Position, SkSL::FunctionDeclaration const&, std::__2::unique_ptr<SkSL::Statement, std::__2::default_delete<SkSL::Statement>>)::Finalizer::visitStatementPtr(std::__2::unique_ptr<SkSL::Statement, std::__2::default_delete<SkSL::Statement>>&) | src/sksl/ir/SkSLFunctionDefinition.cpp | match: exact
  ;; Initial table slot: 2491
  (func $fn_5406 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      i32.load offset=4
      i32.load8_u offset=28
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load
            local.tee 3
            i32.load offset=8
            i32.const 12
            i32.sub
            br_table 3 (;@1;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 2 (;@2;) 1 (;@3;) 1 (;@3;) 3 (;@1;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 0 (;@4;) 1 (;@3;)
          end
          local.get 3
          i32.load offset=24
          br_if 0 (;@3;)
          local.get 0
          local.get 3
          i32.store offset=24
          br 2 (;@1;)
        end
        local.get 0
        i32.const 0
        i32.store offset=24
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=24
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=24
      local.get 3
      i32.load offset=12
      local.tee 3
      i32.load offset=8
      i32.const 25
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=20
      i32.const 15
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=16
      local.tee 4
      i32.load offset=8
      i32.const 50
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=16
      local.tee 7
      local.get 5
      i32.load offset=12
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=24
      local.set 6
      global.get 0
      i32.const 16
      i32.sub
      local.tee 4
      global.set 0
      local.get 4
      local.get 7
      i32.store offset=12
      local.get 4
      i32.const 934148
      i32.store offset=8
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 6
          i32.load offset=8
          i32.const 50
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=16
          local.get 7
          i32.ne
          br_if 0 (;@3;)
          i32.const 1
          br 1 (;@2;)
        end
        local.get 4
        i32.const 8
        i32.add
        local.get 6
        call $fn_585
      end
      local.get 4
      i32.const 16
      i32.add
      global.set 0
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=24
      local.set 4
      local.get 3
      i32.const 0
      i32.store offset=24
      local.get 5
      i32.load offset=24
      local.set 3
      local.get 5
      local.get 4
      i32.store offset=24
      local.get 3
      if  ;; label = @2
        local.get 3
        local.get 3
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      i32.const 12
      call $fn_245
      local.tee 4
      i64.const 85916123135
      i64.store offset=4 align=4
      local.get 4
      i32.const 935440
      i32.store
      local.get 1
      i32.load
      local.set 3
      local.get 1
      local.get 4
      i32.store
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 3
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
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
                        local.get 1
                        i32.load
                        local.tee 3
                        i32.load offset=8
                        i32.const 13
                        i32.sub
                        br_table 4 (;@6;) 5 (;@5;) 8 (;@2;) 2 (;@8;) 8 (;@2;) 2 (;@8;) 8 (;@2;) 8 (;@2;) 1 (;@9;) 3 (;@7;) 8 (;@2;) 0 (;@10;) 8 (;@2;)
                      end
                      local.get 0
                      local.get 3
                      i32.load offset=12
                      local.get 3
                      i32.load offset=4
                      call $fn_5407
                      br 7 (;@2;)
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 0
                        i32.load offset=4
                        local.tee 4
                        i32.load offset=4
                        i32.load8_u offset=1
                        i32.const 1
                        i32.sub
                        br_table 0 (;@10;) 1 (;@9;) 1 (;@9;) 0 (;@10;) 1 (;@9;)
                      end
                      local.get 0
                      i32.load offset=8
                      i32.load8_u offset=54
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 4
                      i32.load offset=8
                      local.get 3
                      i32.load offset=4
                      local.set 3
                      local.get 2
                      i32.const 52
                      i32.store offset=200
                      local.get 2
                      i32.const 65016
                      i32.store offset=196
                      local.get 2
                      local.get 3
                      i32.store offset=204
                      local.get 2
                      local.get 3
                      i32.store offset=44
                      local.get 2
                      local.get 2
                      i64.load offset=196 align=4
                      i64.store offset=32
                      local.get 2
                      i32.const 44
                      i32.add
                      local.get 2
                      i32.const 32
                      i32.add
                      call $fn_233
                      local.get 1
                      i32.load
                      local.set 3
                    end
                    local.get 0
                    i32.load offset=8
                    i32.load offset=44
                    local.tee 4
                    i32.load8_u offset=28
                    local.set 5
                    local.get 3
                    i32.load offset=12
                    local.tee 6
                    if  ;; label = @9
                      local.get 5
                      i32.const 12
                      i32.ne
                      if  ;; label = @10
                        local.get 3
                        i32.const 0
                        i32.store offset=12
                        local.get 4
                        local.get 6
                        local.get 0
                        i32.load offset=4
                        call $fn_688
                        local.set 5
                        local.get 3
                        i32.load offset=12
                        local.set 4
                        local.get 3
                        local.get 5
                        i32.store offset=12
                        local.get 4
                        i32.eqz
                        br_if 8 (;@2;)
                        local.get 4
                        local.get 4
                        i32.load
                        i32.load offset=4
                        call_indirect (type 0)
                        br 8 (;@2;)
                      end
                      local.get 0
                      i32.load offset=4
                      i32.load offset=8
                      local.get 6
                      i32.load offset=4
                      local.set 4
                      local.get 2
                      i32.const 43
                      i32.store offset=188
                      local.get 2
                      i32.const 47500
                      i32.store offset=184
                      local.get 2
                      local.get 4
                      i32.store offset=192
                      local.get 2
                      local.get 4
                      i32.store offset=28
                      local.get 2
                      local.get 2
                      i64.load offset=184 align=4
                      i64.store offset=16
                      local.get 2
                      i32.const 28
                      i32.add
                      local.get 2
                      i32.const 16
                      i32.add
                      call $fn_233
                      local.get 3
                      i32.load offset=12
                      local.set 4
                      local.get 3
                      i32.const 0
                      i32.store offset=12
                      local.get 4
                      i32.eqz
                      br_if 7 (;@2;)
                      local.get 4
                      local.get 4
                      i32.load
                      i32.load offset=4
                      call_indirect (type 0)
                      br 7 (;@2;)
                    end
                    local.get 5
                    i32.const 12
                    i32.eq
                    br_if 6 (;@2;)
                    local.get 0
                    i32.load offset=4
                    i32.load offset=8
                    local.get 2
                    local.get 3
                    i32.load offset=4
                    i32.store offset=180
                    local.get 4
                    local.get 4
                    i32.load
                    i32.load offset=100
                    call_indirect (type 1)
                    i64.load offset=12 align=4
                    local.tee 8
                    i64.const 9223372002495037440
                    i64.ge_u
                    br_if 4 (;@4;)
                    local.get 8
                    i64.const 32
                    i64.shr_u
                    local.tee 9
                    i32.wrap_i64
                    local.set 4
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 8
                        i64.const 47244640256
                        i64.ge_u
                        if  ;; label = @11
                          local.get 4
                          i32.const 7
                          i32.or
                          local.tee 6
                          i32.const 1
                          i32.add
                          call $allocate_or_abort_207
                          local.set 3
                          local.get 2
                          local.get 6
                          i32.const 2147483647
                          i32.sub
                          i32.store offset=140
                          local.get 2
                          local.get 3
                          i32.store offset=132
                          local.get 2
                          local.get 4
                          i32.store offset=136
                          br 1 (;@10;)
                        end
                        local.get 2
                        local.get 9
                        i64.store8 offset=143
                        local.get 2
                        i32.const 132
                        i32.add
                        local.set 3
                        local.get 8
                        i64.const 4294967296
                        i64.lt_u
                        br_if 1 (;@9;)
                      end
                      local.get 4
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      local.get 8
                      i32.wrap_i64
                      local.get 4
                      memory.copy
                    end
                    local.get 3
                    local.get 4
                    i32.add
                    i32.const 0
                    i32.store8
                    local.get 2
                    local.get 2
                    i32.const 132
                    i32.add
                    i32.const 112909
                    i32.const 29
                    call $fn_260
                    local.tee 3
                    i32.load offset=8
                    i32.store offset=152
                    local.get 2
                    local.get 3
                    i64.load align=4
                    i64.store offset=144
                    local.get 3
                    i64.const 0
                    i64.store align=4
                    local.get 3
                    i32.const 0
                    i32.store offset=8
                    local.get 2
                    local.get 2
                    i32.const 144
                    i32.add
                    i32.const 113991
                    i32.const 1
                    call $fn_212
                    local.tee 3
                    i32.load offset=8
                    i32.store offset=168
                    local.get 2
                    local.get 3
                    i64.load align=4
                    i64.store offset=160
                    local.get 3
                    i64.const 0
                    i64.store align=4
                    local.get 3
                    i32.const 0
                    i32.store offset=8
                    local.get 2
                    local.get 2
                    i32.load offset=164
                    local.get 2
                    i32.load8_s offset=171
                    local.tee 3
                    local.get 3
                    i32.const 0
                    i32.lt_s
                    local.tee 3
                    select
                    i32.store offset=176
                    local.get 2
                    local.get 2
                    i32.load offset=160
                    local.get 2
                    i32.const 160
                    i32.add
                    local.get 3
                    select
                    i32.store offset=172
                    local.get 2
                    local.get 2
                    i32.load offset=180
                    i32.store offset=12
                    local.get 2
                    local.get 2
                    i64.load offset=172 align=4
                    i64.store
                    local.get 2
                    i32.const 12
                    i32.add
                    local.get 2
                    call $fn_233
                    local.get 2
                    i32.load8_s offset=171
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 2
                      i32.load offset=168
                      drop
                      local.get 2
                      i32.load offset=160
                      call $free
                    end
                    local.get 2
                    i32.load8_s offset=155
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 2
                      i32.load offset=152
                      drop
                      local.get 2
                      i32.load offset=144
                      call $free
                    end
                    local.get 2
                    i32.load8_s offset=143
                    i32.const 0
                    i32.ge_s
                    br_if 6 (;@2;)
                    local.get 2
                    i32.load offset=140
                    drop
                    local.get 2
                    i32.load offset=132
                    call $free
                    br 6 (;@2;)
                  end
                  local.get 0
                  local.get 0
                  i32.load offset=12
                  i32.const 1
                  i32.add
                  i32.store offset=12
                  local.get 0
                  i32.load offset=20
                  local.tee 1
                  local.get 1
                  i32.load offset=4
                  i32.const 1
                  i32.add
                  i32.store offset=4
                  local.get 0
                  local.get 3
                  local.get 0
                  i32.load
                  i32.load offset=12
                  call_indirect (type 3)
                  local.set 1
                  local.get 0
                  i32.load offset=20
                  local.tee 3
                  local.get 3
                  i32.load offset=4
                  i32.const 1
                  i32.sub
                  i32.store offset=4
                  local.get 0
                  local.get 0
                  i32.load offset=12
                  i32.const 1
                  i32.sub
                  i32.store offset=12
                  br 6 (;@1;)
                end
                local.get 0
                local.get 0
                i32.load offset=12
                i32.const 1
                i32.add
                i32.store offset=12
                local.get 0
                i32.load offset=20
                local.set 4
                i32.const 8
                call $allocate_or_abort_207
                local.tee 1
                i32.const 0
                i32.store offset=4
                local.get 1
                local.get 4
                i32.store
                local.get 0
                local.get 1
                i32.store offset=20
                local.get 0
                local.get 3
                local.get 0
                i32.load
                i32.load offset=12
                call_indirect (type 3)
                local.set 1
                local.get 0
                local.get 0
                i32.load offset=20
                local.tee 3
                i32.load
                i32.store offset=20
                local.get 3
                call $free
                local.get 0
                local.get 0
                i32.load offset=12
                i32.const 1
                i32.sub
                i32.store offset=12
                br 5 (;@1;)
              end
              local.get 0
              i32.load offset=12
              br_if 3 (;@2;)
              local.get 0
              i32.load offset=4
              i32.load offset=8
              local.get 3
              i32.load offset=4
              local.set 3
              local.get 2
              i32.const 47
              i32.store offset=124
              local.get 2
              i32.const 55558
              i32.store offset=120
              local.get 2
              local.get 3
              i32.store offset=128
              local.get 2
              local.get 3
              i32.store offset=60
              local.get 2
              local.get 2
              i64.load offset=120 align=4
              i64.store offset=48
              local.get 2
              i32.const 60
              i32.add
              local.get 2
              i32.const 48
              i32.add
              call $fn_233
              br 3 (;@2;)
            end
            local.get 0
            i32.load offset=20
            local.tee 4
            i32.load offset=4
            br_if 2 (;@2;)
            loop  ;; label = @5
              local.get 4
              i32.load offset=4
              i32.const 0
              i32.gt_s
              br_if 2 (;@3;)
              local.get 4
              i32.load
              local.tee 4
              br_if 0 (;@5;)
            end
            local.get 0
            i32.load offset=4
            i32.load offset=8
            local.get 3
            i32.load offset=4
            local.set 3
            local.get 2
            i32.const 40
            i32.store offset=100
            local.get 2
            i32.const 45308
            i32.store offset=96
            local.get 2
            local.get 3
            i32.store offset=104
            local.get 2
            local.get 3
            i32.store offset=92
            local.get 2
            local.get 2
            i64.load offset=96 align=4
            i64.store offset=80
            local.get 2
            i32.const 92
            i32.add
            local.get 2
            i32.const 80
            i32.add
            call $fn_233
            br 2 (;@2;)
          end
          call $fn_225
          unreachable
        end
        local.get 0
        i32.load offset=4
        i32.load offset=8
        local.get 3
        i32.load offset=4
        local.set 3
        local.get 2
        i32.const 45
        i32.store offset=112
        local.get 2
        i32.const 55606
        i32.store offset=108
        local.get 2
        local.get 3
        i32.store offset=116
        local.get 2
        local.get 3
        i32.store offset=76
        local.get 2
        local.get 2
        i64.load offset=108 align=4
        i64.store offset=64
        local.get 2
        i32.const 76
        i32.add
        local.get 2
        i32.const -64
        i32.sub
        call $fn_233
      end
      local.get 0
      local.get 1
      i32.load
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 3)
      local.set 1
    end
    local.get 2
    i32.const 208
    i32.add
    global.set 0
    local.get 1)
  ;; Function 5407
  ;; Public source: SkSL::FunctionDefinition::Convert(SkSL::Context const&, SkSL::Position, SkSL::FunctionDeclaration const&, std::__2::unique_ptr<SkSL::Statement, std::__2::default_delete<SkSL::Statement>>)::Finalizer::addLocalVariable(SkSL::Variable const*, SkSL::Position) | src/sksl/ir/SkSLFunctionDefinition.cpp | match: close
  (func $fn_5407 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i64 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=20
        local.tee 4
        local.get 4
        i32.load
        i32.load offset=144
        call_indirect (type 1)
        if  ;; label = @3
          local.get 1
          i32.load8_u offset=36
          i32.const 3
          i32.eq
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=4
          i32.load offset=8
          local.get 3
          i32.const 37
          i32.store offset=88
          local.get 3
          i32.const 59510
          i32.store offset=84
          local.get 3
          local.get 2
          i32.store offset=92
          local.get 3
          local.get 2
          i32.store offset=12
          local.get 3
          local.get 3
          i64.load offset=84 align=4
          i64.store
          local.get 3
          i32.const 12
          i32.add
          local.get 3
          call $fn_233
          br 1 (;@2;)
        end
        local.get 0
        i32.const -1
        local.get 0
        i32.load offset=16
        local.tee 4
        local.get 1
        i32.load offset=20
        local.tee 5
        local.get 5
        i32.load
        i32.load offset=64
        call_indirect (type 1)
        i32.add
        local.tee 5
        local.get 4
        local.get 5
        i32.gt_u
        select
        local.tee 5
        i32.store offset=16
        local.get 4
        i32.const 99999
        i32.gt_u
        br_if 0 (;@2;)
        local.get 5
        i32.const 100000
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=4
        i32.load offset=8
        local.get 3
        local.get 2
        i32.store offset=80
        local.get 1
        i64.load offset=12 align=4
        local.tee 6
        i64.const 9223372002495037440
        i64.ge_u
        br_if 1 (;@1;)
        local.get 6
        i64.const 32
        i64.shr_u
        local.tee 7
        i32.wrap_i64
        local.set 1
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            i64.const 47244640256
            i64.ge_u
            if  ;; label = @5
              local.get 1
              i32.const 7
              i32.or
              local.tee 2
              i32.const 1
              i32.add
              call $allocate_or_abort_207
              local.set 0
              local.get 3
              local.get 2
              i32.const 2147483647
              i32.sub
              i32.store offset=36
              local.get 3
              local.get 0
              i32.store offset=28
              local.get 3
              local.get 1
              i32.store offset=32
              br 1 (;@4;)
            end
            local.get 3
            local.get 7
            i64.store8 offset=39
            local.get 3
            i32.const 28
            i32.add
            local.set 0
            local.get 6
            i64.const 4294967296
            i64.lt_u
            br_if 1 (;@3;)
          end
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 6
          i32.wrap_i64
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
        i32.const 28
        i32.add
        i32.const 113641
        i32.const 10
        call $fn_260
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
        local.get 3
        i32.const -64
        i32.sub
        local.get 3
        i32.const 40
        i32.add
        i32.const 30452
        i32.const 30
        call $fn_212
        local.tee 0
        i32.load offset=8
        i32.store
        local.get 3
        local.get 0
        i64.load align=4
        i64.store offset=56
        local.get 0
        i64.const 0
        i64.store align=4
        local.get 0
        i32.const 0
        i32.store offset=8
        local.get 3
        local.get 3
        i32.load offset=60
        local.get 3
        i32.load8_s offset=67
        local.tee 0
        local.get 0
        i32.const 0
        i32.lt_s
        local.tee 0
        select
        i32.store offset=76
        local.get 3
        local.get 3
        i32.load offset=56
        local.get 3
        i32.const 56
        i32.add
        local.get 0
        select
        i32.store offset=72
        local.get 3
        local.get 3
        i32.load offset=80
        i32.store offset=24
        local.get 3
        local.get 3
        i64.load offset=72 align=4
        i64.store offset=16
        local.get 3
        i32.const 24
        i32.add
        local.get 3
        i32.const 16
        i32.add
        call $fn_233
        local.get 3
        i32.load8_s offset=67
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 3
          i32.load offset=64
          drop
          local.get 3
          i32.load offset=56
          call $free
        end
        local.get 3
        i32.load8_s offset=51
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 3
          i32.load offset=48
          drop
          local.get 3
          i32.load offset=40
          call $free
        end
        local.get 3
        i32.load8_s offset=39
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=36
        drop
        local.get 3
        i32.load offset=28
        call $free
      end
      local.get 3
      i32.const 96
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 5408
  ;; Public source: SkSL::ExpressionStatement::Convert(SkSL::Context const&, std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>) | src/sksl/ir/SkSLExpressionStatement.cpp | match: exact
  (func $fn_5408 (type 3) (param i32 i32) (result i32)
    local.get 1
    local.get 0
    call $fn_3431
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_1361
      return
    end
    local.get 1
    local.get 1
    i32.load
    i32.load offset=4
    call_indirect (type 0)
    i32.const 0)
  ;; Function 5409
  ;; Public source: skia_private::TArray<SkSL::optimize_constructor_swizzle(SkSL::Context const&, SkSL::Position, SkSL::ConstructorCompound const&, skia_private::FixedArray<4, signed char>)::ReorderedArgument, false>::push_back(SkSL::optimize_constructor_swizzle(SkSL::Context const&, SkSL::Position, SkSL::ConstructorCompound const&, skia_private::FixedArray<4, signed char>)::ReorderedArgument&&) | src/sksl/ir/SkSLSwizzle.cpp | match: exact
  (func $fn_5409 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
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
        local.get 1
        i32.load8_u
        local.set 3
        local.get 0
        i32.load
        local.get 2
        i32.const 6
        i32.mul
        i32.add
        local.tee 2
        i32.const 0
        i32.store8 offset=5
        local.get 2
        local.get 3
        i32.store8
        local.get 2
        local.get 1
        i32.load8_u offset=5
        local.tee 3
        i32.store8 offset=5
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.const 1
        i32.add
        local.get 1
        i32.const 1
        i32.add
        local.get 3
        memory.copy
        br 1 (;@1;)
      end
      local.get 2
      i32.const 715827882
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=4
        local.set 2
      end
      local.get 4
      i64.const 715827882
      i64.store offset=24
      local.get 4
      i32.const 6
      i32.store offset=16
      local.get 4
      i32.const 8
      i32.add
      local.get 4
      i32.const 16
      i32.add
      local.get 2
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 1
      i32.load8_u
      local.set 5
      i32.const 0
      local.set 2
      local.get 4
      i32.load offset=8
      local.get 0
      i32.load offset=4
      i32.const 6
      i32.mul
      i32.add
      local.tee 3
      i32.const 0
      i32.store8 offset=5
      local.get 3
      local.get 5
      i32.store8
      local.get 3
      local.get 1
      i32.load8_u offset=5
      local.tee 5
      i32.store8 offset=5
      local.get 5
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.add
        local.get 1
        i32.const 1
        i32.add
        local.get 5
        memory.copy
      end
      local.get 4
      i64.load offset=8
      local.tee 7
      i64.const 32
      i64.shr_u
      local.set 8
      local.get 7
      i32.wrap_i64
      local.set 3
      local.get 0
      i32.load offset=4
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.const 6
          i32.mul
          local.tee 1
          local.get 0
          i32.load
          i32.add
          local.tee 5
          i32.load8_u
          local.set 6
          local.get 1
          local.get 3
          i32.add
          local.tee 1
          i32.const 0
          i32.store8 offset=5
          local.get 1
          local.get 6
          i32.store8
          local.get 1
          local.get 5
          i32.load8_u offset=5
          local.tee 6
          i32.store8 offset=5
          local.get 6
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.add
            local.get 5
            i32.const 1
            i32.add
            local.get 6
            memory.copy
          end
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 0
          i32.load offset=4
          i32.lt_s
          br_if 0 (;@3;)
        end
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
      local.get 3
      i32.store
      local.get 0
      local.get 8
      i32.wrap_i64
      i32.const 6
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
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 5410
  ;; Public source: SkSL::Swizzle::MaskString(skia_private::FixedArray<4, signed char> const&) | src/sksl/ir/SkSLSwizzle.cpp | match: close
  (func $fn_5410 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    i64.const 0
    i64.store align=4
    local.get 0
    i32.const 0
    i32.store offset=8
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=4
      local.tee 2
      if  ;; label = @2
        local.get 1
        local.get 2
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 1
          i32.load8_u
          local.tee 3
          i32.const 18
          i32.ge_u
          br_if 2 (;@1;)
          local.get 0
          local.get 3
          i32.const 358644
          i32.add
          i32.load8_s
          call $fn_442
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      return
    end
    unreachable)
  ;; Function 5411
  ;; Public source: SkSL::FunctionDeclaration::determineFinalTypes(SkSL::ExpressionArray const&, skia_private::STArray<8, SkSL::Type const*, true>*, SkSL::Type const**) const | src/sksl/ir/SkSLFunctionDeclaration.cpp | match: exact
  (func $fn_5411 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 2
    i32.const 32
    i32.add
    local.set 8
    local.get 0
    i32.load offset=36
    local.set 9
    local.get 0
    i32.load offset=32
    local.set 10
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 5
      local.get 2
      i32.load offset=36
      local.tee 6
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=40
      i32.const 1
      i32.shr_u
      local.get 5
      i32.ge_s
      br_if 0 (;@1;)
      local.get 5
      local.get 6
      i32.sub
      local.set 7
      local.get 5
      i32.const 1073741824
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 2
        i32.load offset=36
        local.set 6
      end
      local.get 4
      i64.const 1073741823
      i64.store offset=16
      local.get 4
      i32.const 4
      i32.store offset=8
      local.get 4
      i32.const 24
      i32.add
      local.get 4
      i32.const 8
      i32.add
      local.get 6
      local.get 7
      i32.add
      f64.const 0x1p+0 (;=1;)
      call $fn_220
      local.get 4
      i32.load offset=28
      local.set 7
      local.get 4
      i32.load offset=24
      local.set 5
      block  ;; label = @2
        local.get 2
        i32.load offset=36
        i32.const 2
        i32.shl
        local.tee 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 8
        i32.load
        local.get 6
        memory.copy
      end
      local.get 2
      i32.load8_u offset=40
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 8
        i32.load
        call $free_if_nonzero_208
      end
      local.get 2
      local.get 5
      i32.store offset=32
      local.get 2
      local.get 7
      i32.const 1
      i32.shr_u
      i32.const 1
      i32.or
      i32.store offset=40
      local.get 1
      i32.load offset=12
      local.set 5
    end
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                i32.const 0
                local.set 5
                i32.const -1
                local.set 2
                loop  ;; label = @7
                  local.get 5
                  local.get 9
                  i32.eq
                  br_if 6 (;@1;)
                  block  ;; label = @8
                    local.get 10
                    local.get 5
                    i32.const 2
                    i32.shl
                    local.tee 7
                    i32.add
                    i32.load
                    i32.load offset=20
                    local.tee 6
                    i32.load8_u offset=28
                    i32.const 2
                    i32.ne
                    if  ;; label = @9
                      local.get 4
                      local.get 6
                      i32.store offset=8
                      local.get 8
                      local.get 4
                      i32.const 8
                      i32.add
                      call $fn_403
                      br 1 (;@8;)
                    end
                    block  ;; label = @9
                      local.get 2
                      i32.const -1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load offset=8
                      local.get 7
                      i32.add
                      i32.load
                      i32.load offset=12
                      local.set 7
                      local.get 4
                      i32.const 24
                      i32.add
                      local.get 6
                      local.get 6
                      i32.load
                      i32.load offset=76
                      call_indirect (type 2)
                      i32.const 0
                      local.set 2
                      i32.const 0
                      local.get 4
                      i32.load offset=28
                      i32.eqz
                      br_if 7 (;@2;)
                      drop
                      loop  ;; label = @10
                        local.get 4
                        i32.const 8
                        i32.add
                        local.get 7
                        local.get 4
                        i32.load offset=24
                        local.get 2
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        call $fn_923
                        local.get 4
                        i32.load8_u offset=16
                        i32.const 1
                        i32.ne
                        br_if 1 (;@9;)
                        local.get 2
                        i32.const 1
                        i32.add
                        local.tee 2
                        local.get 4
                        i32.load offset=28
                        i32.lt_u
                        br_if 0 (;@10;)
                      end
                      i32.const 0
                      br 7 (;@2;)
                    end
                    local.get 4
                    i32.const 8
                    i32.add
                    local.get 6
                    local.get 6
                    i32.load
                    i32.load offset=76
                    call_indirect (type 2)
                    local.get 2
                    local.get 4
                    i32.load offset=12
                    i32.ge_u
                    br_if 7 (;@1;)
                    local.get 8
                    local.get 4
                    i32.load offset=8
                    local.get 2
                    i32.const 2
                    i32.shl
                    i32.add
                    call $fn_403
                  end
                  local.get 5
                  i32.const 1
                  i32.add
                  local.tee 5
                  local.get 1
                  i32.load offset=12
                  i32.lt_s
                  br_if 0 (;@7;)
                end
                local.get 0
                i32.load offset=44
                local.tee 5
                i32.load8_u offset=28
                i32.const 2
                i32.ne
                br_if 2 (;@4;)
                local.get 2
                i32.const -1
                i32.ne
                br_if 1 (;@5;)
                i32.const 0
                br 4 (;@2;)
              end
              local.get 0
              i32.load offset=44
              local.tee 5
              i32.load8_u offset=28
              i32.const 2
              i32.ne
              br_if 1 (;@4;)
              i32.const 0
              br 3 (;@2;)
            end
            local.get 4
            i32.const 8
            i32.add
            local.get 5
            local.get 5
            i32.load
            i32.load offset=76
            call_indirect (type 2)
            local.get 2
            local.get 4
            i32.load offset=12
            i32.ge_u
            br_if 3 (;@1;)
            local.get 3
            local.get 4
            i32.load offset=8
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.store
            br 1 (;@3;)
          end
          local.get 3
          local.get 5
          i32.store
        end
        i32.const 1
      end
      local.get 4
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 5412
  ;; Public source: SkSL::FunctionDeclaration::mangledName() const | src/sksl/ir/SkSLFunctionDeclaration.cpp | match: exact
  (func $fn_5412 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=24
              i32.eqz
              local.get 1
              i32.load8_u offset=53
              i32.const 0
              i32.ne
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.load8_u offset=54
                i32.const 1
                i32.and
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 1
              i64.load offset=12 align=4
              local.tee 9
              i64.const 9223372002495037440
              i64.ge_u
              br_if 1 (;@4;)
              local.get 9
              i64.const 32
              i64.shr_u
              local.tee 10
              i32.wrap_i64
              local.set 2
              block  ;; label = @6
                block  ;; label = @7
                  local.get 9
                  i64.const 47244640256
                  i64.ge_u
                  if  ;; label = @8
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
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.get 10
                  i64.store8 offset=11
                  local.get 9
                  i64.const 4294967296
                  i64.lt_u
                  br_if 1 (;@6;)
                end
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                local.get 9
                i32.wrap_i64
                local.get 2
                memory.copy
              end
              local.get 0
              local.get 2
              i32.add
              i32.const 0
              i32.store8
              br 4 (;@1;)
            end
            local.get 1
            i32.load offset=16
            local.tee 2
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 2
              local.get 3
              i32.const 0
              i32.store8 offset=15
              i32.const 126303
              local.set 5
              local.get 3
              i32.const 4
              i32.add
              local.set 4
              br 3 (;@2;)
            end
            local.get 2
            local.get 1
            i32.load offset=12
            local.tee 7
            i32.load8_u
            i32.const 36
            i32.eq
            local.tee 6
            i32.sub
            local.tee 2
            i32.const 2147483640
            i32.ge_u
            br_if 0 (;@4;)
            i32.const 74848
            i32.const 126303
            local.get 6
            select
            local.set 5
            local.get 2
            i32.const 11
            i32.ge_u
            if  ;; label = @5
              local.get 2
              i32.const 7
              i32.or
              local.tee 8
              i32.const 1
              i32.add
              call $allocate_or_abort_207
              local.set 4
              local.get 3
              local.get 8
              i32.const 2147483647
              i32.sub
              i32.store offset=12
              local.get 3
              local.get 4
              i32.store offset=4
              local.get 3
              local.get 2
              i32.store offset=8
              br 2 (;@3;)
            end
            local.get 3
            local.get 2
            i32.store8 offset=15
            local.get 3
            i32.const 4
            i32.add
            local.set 4
            local.get 2
            br_if 1 (;@3;)
            i32.const 0
            local.set 2
            br 2 (;@2;)
          end
          call $fn_225
          unreachable
        end
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 6
        local.get 7
        i32.add
        local.get 2
        memory.copy
      end
      local.get 2
      local.get 4
      i32.add
      i32.const 0
      i32.store8
      local.get 3
      local.get 3
      i32.const 4
      i32.add
      i32.const 70224
      i32.const 1
      call $fn_212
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
      local.get 3
      i32.const 16
      i32.add
      local.get 5
      local.get 5
      call $fn_218
      call $fn_212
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
      local.get 0
      local.get 3
      i32.const 32
      i32.add
      local.get 1
      i32.load offset=44
      i32.const 24
      i32.add
      local.tee 2
      local.get 2
      call $fn_218
      call $fn_212
      local.tee 2
      i64.load align=4
      i64.store align=4
      local.get 0
      local.get 2
      i32.load offset=8
      i32.store offset=8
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
      if  ;; label = @2
        local.get 3
        i32.load offset=40
        drop
        local.get 3
        i32.load offset=32
        call $free
      end
      local.get 3
      i32.load8_s offset=27
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=24
        drop
        local.get 3
        i32.load offset=16
        call $free
      end
      local.get 3
      i32.load8_s offset=15
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=12
        drop
        local.get 3
        i32.load offset=4
        call $free
      end
      local.get 1
      i32.load offset=36
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=32
      local.tee 1
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.load
        i32.load offset=20
        i32.const 24
        i32.add
        local.tee 4
        local.get 4
        call $fn_218
        call $fn_212
        drop
        local.get 1
        i32.const 4
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 5413
  ;; Public source: SkSL::find_existing_declaration(SkSL::Context const&, SkSL::Position, SkSL::ModifierFlags, SkSL::IntrinsicKind, std::__2::basic_string_view<char, std::__2::char_traits<char>>, skia_private::TArray<std::__2::unique_ptr<SkSL::Variable, std::__2::default_delete<SkSL::Variable>>, true>&, SkSL::Position, SkSL::Type const*, SkSL::FunctionDeclaration**)::$_0::operator()() const | src/sksl/ir/SkSLFunctionDeclaration.cpp | match: exact
  (func $fn_5413 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 2
    global.set 0
    i32.const 1
    local.set 8
    block  ;; label = @1
      block  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 1
          i32.load
          local.tee 3
          i32.load offset=4
          local.tee 4
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 4
            i32.const 1073741824
            i32.ge_u
            if  ;; label = @5
              call $fn_230
            end
            local.get 2
            i64.const 1073741823
            i64.store offset=48
            local.get 2
            i32.const 4
            i32.store offset=40
            local.get 2
            i32.const 104
            i32.add
            local.get 2
            i32.const 40
            i32.add
            local.get 4
            f64.const 0x1p+0 (;=1;)
            call $fn_220
            local.get 2
            i32.load offset=104
            local.set 5
            local.get 2
            i32.load offset=108
            local.set 7
            i32.const 0
            local.set 3
            i32.const 0
            call $free_if_nonzero_208
            local.get 7
            i32.const 1
            i32.shr_u
            i32.const 1
            i32.or
            local.set 8
            local.get 1
            i32.load
            local.tee 6
            i32.load offset=4
            local.tee 4
            i32.eqz
            br_if 3 (;@1;)
            local.get 6
            i32.load
            local.tee 6
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            local.set 9
            local.get 6
            i32.load
            local.tee 3
            local.get 7
            i32.const 3
            i32.le_u
            br_if 1 (;@3;)
            drop
            local.get 5
            local.get 3
            i32.store
            br 2 (;@2;)
          end
          local.get 4
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 3
            br 3 (;@1;)
          end
          local.get 3
          i32.load
          local.tee 6
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.set 9
          local.get 6
          i32.load
        end
        local.set 3
        local.get 2
        i64.const 1073741823
        i64.store offset=48
        local.get 2
        i32.const 4
        i32.store offset=40
        local.get 2
        i32.const 104
        i32.add
        local.get 2
        i32.const 40
        i32.add
        i32.const 1
        f64.const 0x1.8p+0 (;=1.5;)
        call $fn_220
        local.get 2
        i32.load offset=104
        local.get 3
        i32.store
        local.get 2
        i64.load offset=104
        local.set 10
        local.get 5
        call $free_if_nonzero_208
        local.get 10
        i64.const 33
        i64.shr_u
        i32.wrap_i64
        i32.const 1
        i32.or
        local.set 8
        local.get 10
        i32.wrap_i64
        local.set 5
      end
      i32.const 1
      local.set 3
      local.get 4
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      local.get 6
      i32.const 4
      i32.add
      local.set 4
      loop  ;; label = @2
        local.get 4
        i32.load
        local.set 7
        block (result i32)  ;; label = @3
          local.get 3
          local.get 8
          i32.const 1
          i32.shr_u
          i32.lt_u
          if  ;; label = @4
            local.get 5
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            local.get 7
            i32.store
            local.get 3
            i32.const 1
            i32.add
            br 1 (;@3;)
          end
          local.get 3
          i32.const 1073741823
          i32.ge_u
          if  ;; label = @4
            call $fn_230
          end
          local.get 2
          i64.const 1073741823
          i64.store offset=48
          local.get 2
          i32.const 4
          i32.store offset=40
          local.get 2
          i32.const 104
          i32.add
          local.get 2
          i32.const 40
          i32.add
          local.get 3
          i32.const 1
          i32.add
          local.tee 6
          f64.const 0x1.8p+0 (;=1.5;)
          call $fn_220
          local.get 3
          i32.const 2
          i32.shl
          local.tee 3
          local.get 2
          i32.load offset=104
          i32.add
          local.get 7
          i32.store
          local.get 2
          i64.load offset=104
          local.set 10
          block  ;; label = @4
            local.get 3
            i32.eqz
            local.tee 7
            br_if 0 (;@4;)
            local.get 7
            br_if 0 (;@4;)
            local.get 10
            i32.wrap_i64
            local.get 5
            local.get 3
            memory.copy
          end
          local.get 8
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 5
            call $free_if_nonzero_208
          end
          local.get 10
          i64.const 33
          i64.shr_u
          i32.wrap_i64
          i32.const 1
          i32.or
          local.set 8
          local.get 10
          i32.wrap_i64
          local.set 5
          local.get 6
        end
        local.set 3
        local.get 4
        i32.const 4
        i32.add
        local.tee 4
        local.get 9
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.load offset=4
    local.set 4
    local.get 2
    local.get 1
    i32.load offset=8
    i32.load
    i32.store offset=36
    local.get 1
    i32.load offset=12
    i32.load
    local.set 7
    local.get 2
    local.get 1
    i32.load offset=16
    i64.load align=4
    i64.store offset=24
    block  ;; label = @1
      local.get 8
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        local.get 5
        i32.store offset=12
        local.get 2
        local.get 3
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=20
        i32.const 0
        local.set 5
        i32.const 1
        local.set 8
        br 1 (;@1;)
      end
      local.get 2
      i64.const 1073741823
      i64.store offset=48
      local.get 2
      i32.const 4
      i32.store offset=40
      local.get 2
      i32.const 104
      i32.add
      local.get 2
      i32.const 40
      i32.add
      local.get 3
      f64.const 0x1p+0 (;=1;)
      call $fn_220
      local.get 2
      local.get 3
      i32.store offset=16
      local.get 2
      local.get 2
      i32.load offset=104
      local.tee 9
      i32.store offset=12
      local.get 2
      local.get 2
      i32.load offset=108
      i32.const 1
      i32.shr_u
      i32.const 1
      i32.or
      i32.store offset=20
      local.get 3
      i32.const 2
      i32.shl
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 9
      local.get 5
      local.get 6
      memory.copy
    end
    local.get 2
    local.get 3
    i32.store offset=16
    local.get 1
    i32.load offset=24
    i32.load8_s
    local.set 3
    local.get 1
    i32.load offset=20
    i32.load
    local.set 1
    local.get 2
    local.get 2
    i32.load offset=36
    i32.store offset=8
    local.get 2
    local.get 2
    i64.load offset=24
    i64.store
    local.get 0
    local.get 2
    i32.const 40
    i32.add
    local.get 4
    local.get 2
    i32.const 8
    i32.add
    local.get 7
    local.get 2
    local.get 2
    i32.const 12
    i32.add
    local.get 1
    local.get 3
    call $fn_5415
    local.tee 0
    call $fn_461
    local.get 0
    i32.load8_u offset=40
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=32
      call $free_if_nonzero_208
    end
    local.get 2
    i32.load8_u offset=20
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load offset=12
      call $free_if_nonzero_208
    end
    local.get 8
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 5
      call $free_if_nonzero_208
    end
    local.get 2
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 5414
  ;; Public source: SkSL::check_main_signature(SkSL::Context const&, SkSL::Position, SkSL::Type const&, skia_private::TArray<std::__2::unique_ptr<SkSL::Variable, std::__2::default_delete<SkSL::Variable>>, true>&)::$_4::operator()(int) const | src/sksl/ir/SkSLFunctionDeclaration.cpp | match: exact
  (func $fn_5414 (type 1) (param i32) (result i32)
    (local i32 i32 i64)
    local.get 0
    i32.load offset=4
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load
        i32.load
        local.tee 2
        i32.load offset=20
        local.tee 0
        local.get 0
        i32.load
        i32.load offset=120
        call_indirect (type 1)
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i64.load offset=12 align=4
        local.tee 3
        i64.const -4294967296
        i64.and
        i64.const 34359738368
        i64.ne
        br_if 0 (;@2;)
        local.get 3
        i32.wrap_i64
        i64.load align=1
        i64.const 8315736636251070806
        i64.ne
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=28
        i32.const 4
        i32.eq
        local.set 1
      end
      local.get 1
      return
    end
    unreachable)
  ;; Function 5415
  ;; Public source: SkSL::FunctionDeclaration::FunctionDeclaration(SkSL::Context const&, SkSL::Position, SkSL::ModifierFlags, std::__2::basic_string_view<char, std::__2::char_traits<char>>, skia_private::TArray<SkSL::Variable*, true>, SkSL::Type const*, SkSL::IntrinsicKind) | src/sksl/ir/SkSLFunctionDeclaration.cpp | match: exact
  (func $fn_5415 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 8
    global.set 0
    local.get 2
    i32.load
    local.set 2
    local.get 4
    i64.load align=4
    local.set 10
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    local.get 10
    i64.store offset=12 align=4
    local.get 0
    i32.const 9
    i32.store offset=8
    local.get 0
    local.get 2
    i32.store offset=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=4
    local.get 0
    i32.const 934436
    i32.store
    block  ;; label = @1
      local.get 5
      i32.load8_u offset=8
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 5
        i32.load offset=4
        local.set 2
        local.get 0
        local.get 5
        i32.load
        i32.store offset=32
        local.get 0
        local.get 2
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=40
        local.get 5
        i32.const 1
        i32.store offset=8
        local.get 5
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 5
      i32.load offset=4
      local.set 2
      local.get 8
      i64.const 1073741823
      i64.store offset=24
      local.get 8
      i32.const 4
      i32.store offset=16
      local.get 8
      i32.const 8
      i32.add
      local.get 8
      i32.const 16
      i32.add
      local.get 2
      f64.const 0x1p+0 (;=1;)
      call $fn_220
      local.get 8
      i32.load offset=12
      local.set 4
      local.get 0
      local.get 8
      i32.load offset=8
      local.tee 9
      i32.store offset=32
      local.get 0
      local.get 2
      i32.store offset=36
      local.get 0
      local.get 4
      i32.const 1
      i32.shr_u
      i32.const 1
      i32.or
      i32.store offset=40
      local.get 5
      i32.load offset=4
      i32.const 2
      i32.shl
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 9
      local.get 5
      i32.load
      local.get 2
      memory.copy
    end
    local.get 0
    local.get 5
    i32.load offset=4
    i32.store offset=36
    i32.const 0
    local.set 2
    local.get 5
    i32.const 0
    i32.store offset=4
    local.get 0
    local.get 7
    i32.store8 offset=52
    local.get 0
    local.get 3
    i32.store offset=48
    local.get 0
    local.get 6
    i32.store offset=44
    local.get 0
    local.get 1
    i32.load offset=4
    i32.load8_u
    i32.store8 offset=53
    i32.const 0
    local.set 5
    local.get 10
    i64.const -4294967296
    i64.and
    i64.const 17179869184
    i64.eq
    if  ;; label = @1
      local.get 10
      i32.wrap_i64
      i32.load align=1
      i32.const 1852399981
      i32.eq
      local.set 5
    end
    local.get 0
    i32.const 0
    i32.store8 offset=57
    local.get 0
    i32.const 0
    i32.store16 offset=55 align=1
    local.get 0
    local.get 5
    i32.store8 offset=54
    block  ;; label = @1
      local.get 0
      i32.load offset=36
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=32
      local.tee 5
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      local.set 4
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=54
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          i32.load8_u offset=1
          local.tee 6
          i32.const 10
          i32.gt_u
          br_if 0 (;@3;)
          local.get 5
          i32.load
          local.set 3
          block  ;; label = @4
            block  ;; label = @5
              i32.const 1
              local.get 6
              i32.shl
              local.tee 6
              i32.const 585
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 6
                i32.const 1440
                i32.and
                i32.eqz
                br_if 3 (;@3;)
                local.get 3
                i32.load offset=20
                local.tee 3
                local.get 3
                i32.load
                i32.load offset=104
                call_indirect (type 1)
                i32.eqz
                br_if 3 (;@3;)
                local.get 3
                local.get 3
                i32.load
                i32.load offset=48
                call_indirect (type 1)
                i32.const 4
                i32.ne
                br_if 3 (;@3;)
                local.get 3
                local.get 3
                i32.load
                i32.load offset=40
                call_indirect (type 1)
                local.tee 3
                local.get 3
                i32.load
                i32.load offset=32
                call_indirect (type 1)
                br_if 3 (;@3;)
                local.get 2
                local.tee 3
                i32.const 1
                i32.add
                local.set 2
                local.get 3
                br_table 1 (;@5;) 2 (;@4;) 3 (;@3;)
              end
              local.get 3
              i32.load offset=20
              local.tee 3
              local.get 3
              i32.load
              i32.load offset=104
              call_indirect (type 1)
              i32.eqz
              br_if 2 (;@3;)
              local.get 3
              local.get 3
              i32.load
              i32.load offset=136
              call_indirect (type 1)
              i32.const 32
              i32.lt_s
              br_if 2 (;@3;)
              local.get 3
              local.get 3
              i32.load
              i32.load offset=48
              call_indirect (type 1)
              i32.const 2
              i32.ne
              br_if 2 (;@3;)
              local.get 3
              local.get 3
              i32.load
              i32.load offset=40
              call_indirect (type 1)
              local.tee 3
              local.get 3
              i32.load
              i32.load offset=32
              call_indirect (type 1)
              br_if 2 (;@3;)
              local.get 0
              i32.const 1
              i32.store8 offset=55
              br 2 (;@3;)
            end
            i32.const 1
            local.set 2
            local.get 0
            i32.const 1
            i32.store8 offset=56
            br 1 (;@3;)
          end
          local.get 0
          i32.const 1
          i32.store8 offset=57
          i32.const 2
          local.set 2
        end
        local.get 5
        i32.const 4
        i32.add
        local.tee 5
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 8
    i32.const 32
    i32.add
    global.set 0
    local.get 0)
  ;; Function 5416
  ;; Public source: SkWStream::writeStream(SkStream*, unsigned long) | src/core/SkStream.cpp | match: exact
  ;; Direct call path from pencil_picture_serialize
  (func $via_picture_serialize_5416 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 1024
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.eqz
      if  ;; label = @2
        i32.const 1
        local.set 3
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=48
        call_indirect (type 1)
        local.tee 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=24
        call_indirect (type 1)
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=40
        call_indirect (type 1)
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 1)
        local.tee 4
        local.get 1
        local.get 1
        i32.load
        i32.load offset=44
        call_indirect (type 1)
        local.tee 7
        i32.gt_u
        br_if 1 (;@1;)
        local.get 7
        local.get 4
        i32.sub
        local.get 2
        i32.lt_u
        br_if 1 (;@1;)
        local.get 1
        i32.const 0
        local.get 2
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        local.get 2
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        local.get 4
        local.get 6
        i32.add
        local.get 2
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        local.set 3
        br 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 1
        local.get 5
        i32.const 1024
        local.get 2
        local.get 2
        i32.const 1024
        i32.ge_u
        select
        local.tee 4
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        local.get 4
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        local.get 5
        local.get 4
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        local.get 4
        i32.sub
        local.tee 2
        br_if 0 (;@2;)
      end
      i32.const 1
      local.set 3
    end
    local.get 5
    i32.const 1024
    i32.add
    global.set 0
    local.get 3)
  ;; Function 5417
  ;; Public source: SkSL::ModuleLoader::loadVertexModule(SkSL::Compiler*) | src/sksl/SkSLModuleLoader.cpp | match: close
  (func $fn_5417 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      i32.load offset=24
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      call $fn_3400
      local.set 3
      local.get 2
      i32.const 4
      i32.add
      local.tee 4
      i32.const 8
      call $fn_1122
      local.get 1
      i32.const 1
      i32.const 8
      local.get 4
      local.get 3
      call $fn_1121
      local.set 1
      local.get 0
      i32.load offset=4
      i32.const 24
      i32.add
      local.get 1
      call $fn_647
      local.get 2
      i32.load8_s offset=15
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=12
      drop
      local.get 2
      i32.load offset=4
      call $free
    end
    local.get 0
    i32.load offset=4
    i32.load offset=24
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5418
  ;; Public source: SkSL::ModuleLoader::loadFragmentModule(SkSL::Compiler*) | src/sksl/SkSLModuleLoader.cpp | match: close
  (func $fn_5418 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      i32.load offset=28
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      call $fn_3400
      local.set 3
      local.get 2
      i32.const 4
      i32.add
      local.tee 4
      i32.const 4
      call $fn_1122
      local.get 1
      i32.const 0
      i32.const 4
      local.get 4
      local.get 3
      call $fn_1121
      local.set 1
      local.get 0
      i32.load offset=4
      i32.const 28
      i32.add
      local.get 1
      call $fn_647
      local.get 2
      i32.load8_s offset=15
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=12
      drop
      local.get 2
      i32.load offset=4
      call $free
    end
    local.get 0
    i32.load offset=4
    i32.load offset=28
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5419
  ;; Public source: SkSL::ModuleLoader::loadPublicModule(SkSL::Compiler*) | src/sksl/SkSLModuleLoader.cpp | match: close
  (func $fn_5419 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.load offset=44
    local.tee 3
    i32.eqz
    if  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load offset=16
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=12
        local.set 2
        local.get 5
        i32.const 20
        i32.add
        local.tee 3
        i32.const 2
        call $fn_1122
        local.get 1
        i32.const 0
        i32.const 2
        local.get 3
        local.get 2
        call $fn_1121
        local.set 2
        local.get 0
        i32.load offset=4
        i32.const 16
        i32.add
        local.get 2
        call $fn_647
        local.get 5
        i32.load8_s offset=31
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=28
        drop
        local.get 5
        i32.load offset=20
        call $free
      end
      local.get 0
      i32.load offset=4
      i32.load offset=16
      local.set 2
      local.get 5
      i32.const 8
      i32.add
      local.tee 3
      i32.const 6
      call $fn_1122
      local.get 1
      i32.const 0
      i32.const 6
      local.get 3
      local.get 2
      call $fn_1121
      local.set 1
      local.get 0
      i32.load offset=4
      i32.const 44
      i32.add
      local.get 1
      call $fn_647
      local.get 5
      i32.load8_s offset=19
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 5
        i32.load offset=16
        drop
        local.get 5
        i32.load offset=8
        call $free
      end
      local.get 0
      i32.load offset=4
      i32.load offset=44
      global.get 0
      i32.const 128
      i32.sub
      local.tee 3
      global.set 0
      call $fn_3401
      local.set 1
      i32.load offset=4
      local.tee 2
      local.get 1
      i32.load offset=204
      call $fn_416
      local.get 2
      local.get 1
      i32.load offset=208
      call $fn_416
      local.get 2
      local.get 1
      i32.load offset=212
      call $fn_416
      local.get 2
      local.get 1
      i32.load offset=216
      call $fn_416
      local.get 2
      local.get 1
      i32.load offset=220
      call $fn_416
      local.get 2
      local.get 1
      i32.load offset=224
      call $fn_416
      local.get 2
      local.get 1
      i32.load offset=228
      call $fn_416
      local.get 2
      local.get 1
      i32.load offset=232
      call $fn_416
      local.get 2
      local.get 1
      i32.load offset=236
      call $fn_416
      local.get 2
      local.get 1
      i32.load offset=240
      call $fn_416
      local.get 2
      local.get 1
      i32.load offset=244
      call $fn_416
      local.get 2
      local.get 1
      i32.load offset=248
      call $fn_416
      local.get 2
      local.get 1
      i32.load offset=252
      call $fn_416
      local.get 2
      local.get 1
      i32.load offset=256
      call $fn_416
      local.get 2
      local.get 1
      i32.load offset=260
      call $fn_416
      local.get 2
      local.get 1
      i32.load offset=264
      call $fn_416
      local.get 2
      local.get 1
      i32.load offset=268
      call $fn_416
      local.get 2
      local.get 1
      i32.load offset=272
      call $fn_416
      local.get 2
      local.get 1
      i32.load offset=276
      call $fn_416
      local.get 2
      local.get 1
      i32.load offset=280
      call $fn_416
      local.get 2
      local.get 1
      i32.load offset=284
      call $fn_416
      local.get 2
      local.get 1
      i32.load offset=288
      call $fn_416
      local.get 2
      local.get 1
      i32.load offset=292
      call $fn_416
      local.get 2
      local.get 1
      i32.load offset=296
      call $fn_416
      local.get 3
      local.get 1
      i32.load offset=336
      i64.load offset=12 align=4
      local.tee 6
      i64.store offset=120
      local.get 1
      i32.load offset=112
      local.set 4
      local.get 3
      local.get 6
      i64.store offset=112
      local.get 2
      local.get 2
      local.get 3
      i32.const 112
      i32.add
      local.get 4
      call $fn_420
      call $fn_531
      call $fn_827
      local.get 3
      local.get 1
      i32.load offset=340
      i64.load offset=12 align=4
      local.tee 6
      i64.store offset=120
      local.get 1
      i32.load offset=112
      local.set 4
      local.get 3
      local.get 6
      i64.store offset=104
      local.get 2
      local.get 2
      local.get 3
      i32.const 104
      i32.add
      local.get 4
      call $fn_420
      call $fn_531
      call $fn_827
      local.get 3
      local.get 1
      i32.load offset=344
      i64.load offset=12 align=4
      local.tee 6
      i64.store offset=120
      local.get 1
      i32.load offset=112
      local.set 4
      local.get 3
      local.get 6
      i64.store offset=96
      local.get 2
      local.get 2
      local.get 3
      i32.const 96
      i32.add
      local.get 4
      call $fn_420
      call $fn_531
      call $fn_827
      local.get 3
      local.get 1
      i32.load offset=352
      i64.load offset=12 align=4
      local.tee 6
      i64.store offset=120
      local.get 1
      i32.load offset=112
      local.set 4
      local.get 3
      local.get 6
      i64.store offset=88
      local.get 2
      local.get 2
      local.get 3
      i32.const 88
      i32.add
      local.get 4
      call $fn_420
      call $fn_531
      call $fn_827
      local.get 3
      local.get 1
      i32.load offset=356
      i64.load offset=12 align=4
      local.tee 6
      i64.store offset=120
      local.get 1
      i32.load offset=112
      local.set 4
      local.get 3
      local.get 6
      i64.store offset=80
      local.get 2
      local.get 2
      local.get 3
      i32.const 80
      i32.add
      local.get 4
      call $fn_420
      call $fn_531
      call $fn_827
      local.get 3
      local.get 1
      i32.load offset=348
      i64.load offset=12 align=4
      local.tee 6
      i64.store offset=120
      local.get 1
      i32.load offset=112
      local.set 4
      local.get 3
      local.get 6
      i64.store offset=72
      local.get 2
      local.get 2
      local.get 3
      i32.const 72
      i32.add
      local.get 4
      call $fn_420
      call $fn_531
      call $fn_827
      local.get 3
      local.get 1
      i32.load offset=300
      i64.load offset=12 align=4
      local.tee 6
      i64.store offset=120
      local.get 1
      i32.load offset=112
      local.set 4
      local.get 3
      local.get 6
      i64.store offset=64
      local.get 2
      local.get 2
      local.get 3
      i32.const -64
      i32.sub
      local.get 4
      call $fn_420
      call $fn_531
      call $fn_827
      local.get 3
      local.get 1
      i32.load offset=312
      i64.load offset=12 align=4
      local.tee 6
      i64.store offset=120
      local.get 1
      i32.load offset=112
      local.set 4
      local.get 3
      local.get 6
      i64.store offset=56
      local.get 2
      local.get 2
      local.get 3
      i32.const 56
      i32.add
      local.get 4
      call $fn_420
      call $fn_531
      call $fn_827
      local.get 3
      local.get 1
      i32.load offset=316
      i64.load offset=12 align=4
      local.tee 6
      i64.store offset=120
      local.get 1
      i32.load offset=112
      local.set 4
      local.get 3
      local.get 6
      i64.store offset=48
      local.get 2
      local.get 2
      local.get 3
      i32.const 48
      i32.add
      local.get 4
      call $fn_420
      call $fn_531
      call $fn_827
      local.get 3
      local.get 1
      i32.load offset=320
      i64.load offset=12 align=4
      local.tee 6
      i64.store offset=120
      local.get 1
      i32.load offset=112
      local.set 4
      local.get 3
      local.get 6
      i64.store offset=40
      local.get 2
      local.get 2
      local.get 3
      i32.const 40
      i32.add
      local.get 4
      call $fn_420
      call $fn_531
      call $fn_827
      local.get 3
      local.get 1
      i32.load offset=324
      i64.load offset=12 align=4
      local.tee 6
      i64.store offset=120
      local.get 1
      i32.load offset=112
      local.set 4
      local.get 3
      local.get 6
      i64.store offset=32
      local.get 2
      local.get 2
      local.get 3
      i32.const 32
      i32.add
      local.get 4
      call $fn_420
      call $fn_531
      call $fn_827
      local.get 3
      local.get 1
      i32.load offset=328
      i64.load offset=12 align=4
      local.tee 6
      i64.store offset=120
      local.get 1
      i32.load offset=112
      local.set 4
      local.get 3
      local.get 6
      i64.store offset=24
      local.get 2
      local.get 2
      local.get 3
      i32.const 24
      i32.add
      local.get 4
      call $fn_420
      call $fn_531
      call $fn_827
      local.get 3
      local.get 1
      i32.load offset=332
      i64.load offset=12 align=4
      local.tee 6
      i64.store offset=120
      local.get 1
      i32.load offset=112
      local.set 4
      local.get 3
      local.get 6
      i64.store offset=16
      local.get 2
      local.get 2
      local.get 3
      i32.const 16
      i32.add
      local.get 4
      call $fn_420
      call $fn_531
      call $fn_827
      local.get 3
      local.get 1
      i32.load offset=452
      i64.load offset=12 align=4
      local.tee 6
      i64.store offset=120
      local.get 1
      i32.load offset=112
      local.set 4
      local.get 3
      local.get 6
      i64.store offset=8
      local.get 2
      local.get 2
      local.get 3
      i32.const 8
      i32.add
      local.get 4
      call $fn_420
      call $fn_531
      call $fn_827
      local.get 3
      local.get 1
      i32.load offset=456
      i64.load offset=12 align=4
      local.tee 6
      i64.store offset=120
      local.get 1
      i32.load offset=112
      local.set 1
      local.get 3
      local.get 6
      i64.store
      local.get 2
      local.get 2
      local.get 3
      local.get 1
      call $fn_420
      call $fn_531
      call $fn_827
      local.get 3
      i32.const 128
      i32.add
      global.set 0
      local.get 0
      i32.load offset=4
      i32.load offset=44
      local.set 3
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 3)
  ;; Function 5420
  ;; Public source: SkSL::Analysis::IsAssignable(SkSL::Expression&, SkSL::Analysis::AssignmentInfo*, SkSL::ErrorReporter*) | src/sksl/SkSLAnalysis.cpp | match: exact
  (func $fn_5420 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 0
    i32.store offset=72
    local.get 3
    i64.const 0
    i64.store offset=64 align=4
    local.get 3
    i32.const 934292
    i32.store offset=60
    local.get 2
    local.get 3
    i32.const 60
    i32.add
    local.get 2
    select
    local.tee 5
    i32.load offset=12
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        loop  ;; label = @3
          local.get 0
          local.set 4
          loop  ;; label = @4
            block  ;; label = @5
              i32.const 0
              local.set 2
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      i32.load offset=8
                      i32.const 37
                      i32.sub
                      br_table 1 (;@8;) 4 (;@5;) 4 (;@5;) 3 (;@6;) 4 (;@5;) 4 (;@5;) 7 (;@2;) 4 (;@5;) 4 (;@5;) 4 (;@5;) 2 (;@7;) 4 (;@5;) 4 (;@5;) 0 (;@9;) 4 (;@5;)
                    end
                    local.get 4
                    i32.load offset=16
                    local.tee 0
                    i32.load offset=28
                    local.tee 2
                    i32.const 12
                    i32.and
                    if  ;; label = @9
                      local.get 3
                      local.get 4
                      i32.load offset=4
                      i32.store offset=124
                      block  ;; label = @10
                        local.get 6
                        if  ;; label = @11
                          local.get 3
                          i32.const 76
                          i32.add
                          local.get 6
                          i32.const 17
                          call $fn_3418
                          br 1 (;@10;)
                        end
                        local.get 0
                        i64.load offset=12 align=4
                        local.tee 10
                        i64.const 9223372002495037440
                        i64.ge_u
                        br_if 9 (;@1;)
                        local.get 10
                        i64.const 32
                        i64.shr_u
                        local.tee 11
                        i32.wrap_i64
                        local.set 2
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 10
                            i64.const 47244640256
                            i64.ge_u
                            if  ;; label = @13
                              local.get 2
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
                              i32.store offset=84
                              local.get 3
                              local.get 0
                              i32.store offset=76
                              local.get 3
                              local.get 2
                              i32.store offset=80
                              br 1 (;@12;)
                            end
                            local.get 3
                            local.get 11
                            i64.store8 offset=87
                            local.get 3
                            i32.const 76
                            i32.add
                            local.set 0
                            local.get 10
                            i64.const 4294967296
                            i64.lt_u
                            br_if 1 (;@11;)
                          end
                          local.get 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          local.get 10
                          i32.wrap_i64
                          local.get 2
                          memory.copy
                        end
                        local.get 0
                        local.get 2
                        i32.add
                        i32.const 0
                        i32.store8
                      end
                      local.get 3
                      local.get 3
                      i32.const 76
                      i32.add
                      i32.const 113617
                      i32.const 34
                      call $fn_260
                      local.tee 0
                      i32.load offset=8
                      i32.store offset=96
                      local.get 3
                      local.get 0
                      i64.load align=4
                      i64.store offset=88
                      local.get 0
                      i64.const 0
                      i64.store align=4
                      local.get 0
                      i32.const 0
                      i32.store offset=8
                      local.get 3
                      local.get 3
                      i32.const 88
                      i32.add
                      i32.const 113991
                      i32.const 1
                      call $fn_212
                      local.tee 0
                      i32.load offset=8
                      i32.store offset=112
                      local.get 3
                      local.get 0
                      i64.load align=4
                      i64.store offset=104
                      local.get 0
                      i64.const 0
                      i64.store align=4
                      local.get 0
                      i32.const 0
                      i32.store offset=8
                      local.get 3
                      local.get 3
                      i32.load offset=108
                      local.get 3
                      i32.load8_s offset=115
                      local.tee 0
                      local.get 0
                      i32.const 0
                      i32.lt_s
                      local.tee 0
                      select
                      i32.store offset=120
                      local.get 3
                      local.get 3
                      i32.load offset=104
                      local.get 3
                      i32.const 104
                      i32.add
                      local.get 0
                      select
                      i32.store offset=116
                      local.get 3
                      local.get 3
                      i32.load offset=124
                      i32.store offset=44
                      local.get 3
                      local.get 3
                      i64.load offset=116 align=4
                      i64.store offset=32
                      local.get 5
                      local.get 3
                      i32.const 44
                      i32.add
                      local.get 3
                      i32.const 32
                      i32.add
                      call $fn_233
                      local.get 3
                      i32.load8_s offset=115
                      i32.const 0
                      i32.lt_s
                      if  ;; label = @10
                        local.get 3
                        i32.load offset=112
                        drop
                        local.get 3
                        i32.load offset=104
                        call $free
                      end
                      local.get 3
                      i32.load8_s offset=99
                      i32.const 0
                      i32.lt_s
                      if  ;; label = @10
                        local.get 3
                        i32.load offset=96
                        drop
                        local.get 3
                        i32.load offset=88
                        call $free
                      end
                      local.get 3
                      i32.load8_s offset=87
                      i32.const 0
                      i32.lt_s
                      if  ;; label = @10
                        local.get 3
                        i32.load offset=84
                        drop
                        local.get 3
                        i32.load offset=76
                        call $free
                      end
                      i32.const 0
                      local.set 2
                      br 7 (;@2;)
                    end
                    local.get 2
                    i32.const 16
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      local.get 4
                      local.set 2
                      br 7 (;@2;)
                    end
                    local.get 0
                    i32.load8_u offset=36
                    if  ;; label = @9
                      local.get 4
                      local.set 2
                      br 7 (;@2;)
                    end
                    local.get 3
                    local.get 4
                    i32.load offset=4
                    i32.store offset=124
                    block  ;; label = @9
                      local.get 6
                      if  ;; label = @10
                        local.get 3
                        i32.const 76
                        i32.add
                        local.get 6
                        i32.const 17
                        call $fn_3418
                        br 1 (;@9;)
                      end
                      local.get 0
                      i64.load offset=12 align=4
                      local.tee 10
                      i64.const 9223372002495037440
                      i64.ge_u
                      br_if 8 (;@1;)
                      local.get 10
                      i64.const 32
                      i64.shr_u
                      local.tee 11
                      i32.wrap_i64
                      local.set 2
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 10
                          i64.const 47244640256
                          i64.ge_u
                          if  ;; label = @12
                            local.get 2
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
                            i32.store offset=84
                            local.get 3
                            local.get 0
                            i32.store offset=76
                            local.get 3
                            local.get 2
                            i32.store offset=80
                            br 1 (;@11;)
                          end
                          local.get 3
                          local.get 11
                          i64.store8 offset=87
                          local.get 3
                          i32.const 76
                          i32.add
                          local.set 0
                          local.get 10
                          i64.const 4294967296
                          i64.lt_u
                          br_if 1 (;@10;)
                        end
                        local.get 2
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        local.get 10
                        i32.wrap_i64
                        local.get 2
                        memory.copy
                      end
                      local.get 0
                      local.get 2
                      i32.add
                      i32.const 0
                      i32.store8
                    end
                    local.get 3
                    local.get 3
                    i32.const 76
                    i32.add
                    i32.const 113559
                    i32.const 39
                    call $fn_260
                    local.tee 0
                    i32.load offset=8
                    i32.store offset=96
                    local.get 3
                    local.get 0
                    i64.load align=4
                    i64.store offset=88
                    local.get 0
                    i64.const 0
                    i64.store align=4
                    local.get 0
                    i32.const 0
                    i32.store offset=8
                    local.get 3
                    local.get 3
                    i32.const 88
                    i32.add
                    i32.const 113991
                    i32.const 1
                    call $fn_212
                    local.tee 0
                    i32.load offset=8
                    i32.store offset=112
                    local.get 3
                    local.get 0
                    i64.load align=4
                    i64.store offset=104
                    local.get 0
                    i64.const 0
                    i64.store align=4
                    local.get 0
                    i32.const 0
                    i32.store offset=8
                    local.get 3
                    local.get 3
                    i32.load offset=108
                    local.get 3
                    i32.load8_s offset=115
                    local.tee 0
                    local.get 0
                    i32.const 0
                    i32.lt_s
                    local.tee 0
                    select
                    i32.store offset=120
                    local.get 3
                    local.get 3
                    i32.load offset=104
                    local.get 3
                    i32.const 104
                    i32.add
                    local.get 0
                    select
                    i32.store offset=116
                    local.get 3
                    local.get 3
                    i32.load offset=124
                    i32.store offset=28
                    local.get 3
                    local.get 3
                    i64.load offset=116 align=4
                    i64.store offset=16
                    local.get 5
                    local.get 3
                    i32.const 28
                    i32.add
                    local.get 3
                    i32.const 16
                    i32.add
                    call $fn_233
                    local.get 3
                    i32.load8_s offset=115
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 3
                      i32.load offset=112
                      drop
                      local.get 3
                      i32.load offset=104
                      call $free
                    end
                    local.get 3
                    i32.load8_s offset=99
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 3
                      i32.load offset=96
                      drop
                      local.get 3
                      i32.load offset=88
                      call $free
                    end
                    local.get 3
                    i32.load8_s offset=87
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 3
                      i32.load offset=84
                      drop
                      local.get 3
                      i32.load offset=76
                      call $free
                    end
                    i32.const 0
                    local.set 2
                    br 6 (;@2;)
                  end
                  local.get 4
                  i32.load offset=24
                  local.set 0
                  local.get 4
                  local.set 6
                  br 4 (;@3;)
                end
                local.get 4
                i32.load8_u offset=24
                local.tee 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                local.get 4
                i32.add
                i32.const 20
                i32.add
                local.set 8
                local.get 4
                i32.const 20
                i32.add
                local.set 2
                i32.const 0
                local.set 0
                loop  ;; label = @7
                  i32.const 1
                  local.get 2
                  i32.load8_u
                  i32.shl
                  local.tee 9
                  local.get 0
                  i32.and
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=4
                    local.set 0
                    local.get 3
                    i32.const 53
                    i32.store offset=108
                    local.get 3
                    i32.const 62858
                    i32.store offset=104
                    local.get 3
                    local.get 0
                    i32.store offset=88
                    local.get 3
                    local.get 0
                    i32.store offset=56
                    local.get 3
                    local.get 3
                    i64.load offset=104 align=4
                    i64.store offset=48
                    local.get 5
                    local.get 3
                    i32.const 56
                    i32.add
                    local.get 3
                    i32.const 48
                    i32.add
                    call $fn_233
                    local.get 4
                    i32.load offset=16
                    local.set 4
                    br 4 (;@4;)
                  end
                  local.get 0
                  local.get 9
                  i32.or
                  local.set 0
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 2
                  local.get 8
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 4
              i32.load offset=16
              local.set 4
              br 1 (;@4;)
            end
          end
        end
        local.get 4
        i32.load offset=4
        local.set 0
        local.get 3
        i32.const 32
        i32.store offset=108
        local.get 3
        i32.const 48626
        i32.store offset=104
        local.get 3
        local.get 0
        i32.store offset=88
        local.get 3
        local.get 0
        i32.store offset=12
        local.get 3
        local.get 3
        i64.load offset=104 align=4
        i64.store
        local.get 5
        local.get 3
        i32.const 12
        i32.add
        local.get 3
        call $fn_233
      end
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 2
        i32.store
      end
      local.get 5
      i32.load offset=12
      local.get 3
      i32.const 128
      i32.add
      global.set 0
      local.get 7
      i32.eq
      return
    end
    call $fn_225
    unreachable)
  ;; Function 5421
  ;; Public source: SkSL::ProgramVisitor::visit(SkSL::Program const&) | src/sksl/SkSLAnalysis.cpp | match: exact
  (func $fn_5421 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    local.get 1
    i32.load offset=44
    local.set 3
    local.get 1
    i32.load offset=40
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.load offset=28
      local.tee 4
      local.get 1
      i32.load offset=32
      local.tee 5
      i32.eq
      local.get 2
      local.get 3
      i32.eq
      i32.and
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 4
        local.get 2
        local.get 2
        local.get 3
        i32.eq
        local.tee 1
        select
        i32.load
        local.get 0
        i32.load
        i32.load offset=16
        call_indirect (type 3)
        br_if 1 (;@1;)
        local.get 2
        i32.const 0
        i32.const 4
        local.get 1
        select
        i32.add
        local.set 2
        local.get 4
        i32.const 4
        i32.const 0
        local.get 1
        select
        i32.add
        local.tee 4
        local.get 5
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 5422
  ;; Public source: SkSL::ProgramUsage::remove(SkSL::Expression const*) | src/sksl/analysis/SkSLProgramUsage.cpp | match: exact
  (func $fn_5422 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const -1
    i32.store offset=12
    local.get 2
    local.get 0
    i32.store offset=8
    local.get 2
    i32.const 933968
    i32.store offset=4
    local.get 2
    i32.const 4
    i32.add
    local.get 1
    call $fn_3404
    drop
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5423
  ;; Public source: SkSL::ProgramUsage::add(SkSL::Statement const*) | src/sksl/analysis/SkSLProgramUsage.cpp | match: exact
  (func $fn_5423 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 1
    i32.store offset=8
    local.get 2
    local.get 0
    i32.store offset=4
    local.get 2
    i32.const 933968
    i32.store
    local.get 1
    i32.load offset=8
    i32.const 24
    i32.eq
    if  ;; label = @1
      local.get 2
      local.get 1
      i32.load offset=12
      i32.store offset=12
      local.get 0
      i32.const 24
      i32.add
      local.get 2
      i32.const 12
      i32.add
      call $fn_1761
      local.tee 0
      local.get 0
      i32.load
      i32.const 1
      i32.add
      i32.store
      local.get 1
      i32.load offset=24
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=8
        i32.const 1
        i32.add
        i32.store offset=8
      end
      local.get 2
      local.get 2
      i32.load offset=12
      i32.load offset=20
      call $fn_1037
    end
    local.get 2
    local.get 1
    call $fn_451
    drop
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5424
  ;; Public source: SkSL::ProgramUsage::add(SkSL::Expression const*) | src/sksl/analysis/SkSLProgramUsage.cpp | match: exact
  (func $fn_5424 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 1
    i32.store offset=12
    local.get 2
    local.get 0
    i32.store offset=8
    local.get 2
    i32.const 933968
    i32.store offset=4
    local.get 2
    i32.const 4
    i32.add
    local.get 1
    call $fn_3404
    drop
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5425
  (func $fn_5425 (type 45) (param i32 i64 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 2
    local.set 5
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    i32.const 20
    i32.add
    local.tee 7
    local.set 3
    loop  ;; label = @1
      local.get 3
      i32.const 1
      i32.sub
      local.tee 3
      local.get 1
      local.get 1
      i64.const 10
      i64.div_u
      local.tee 10
      i64.const 10
      i64.mul
      i64.sub
      i32.wrap_i64
      i32.const 48
      i32.or
      i32.store8
      local.get 2
      local.tee 8
      i32.const 1
      i32.sub
      local.set 2
      local.get 1
      i64.const 9
      i64.gt_u
      local.get 10
      local.set 1
      br_if 0 (;@1;)
    end
    block  ;; label = @1
      local.get 8
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 6
      local.get 5
      i32.sub
      i32.const 20
      i32.add
      local.set 3
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 48
      local.get 2
      memory.fill
    end
    local.get 7
    local.get 3
    i32.sub
    local.tee 2
    if  ;; label = @1
      local.get 4
      local.get 3
      local.get 2
      memory.copy
    end
    local.get 0
    local.get 4
    local.get 2
    local.get 4
    i32.add
    local.get 4
    i32.sub
    local.get 0
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 5426
  (func $fn_5426 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 384
    i32.sub
    local.tee 4
    global.set 0
    local.get 3
    i32.const 8
    i32.add
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load offset=12
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 7
            i32.load
            i32.load
            i32.load offset=12
            local.tee 6
            local.get 2
            local.get 6
            i32.load
            i32.load offset=28
            call_indirect (type 3)
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.get 2
            i32.load
            i32.load offset=40
            call_indirect (type 1)
            i32.load8_u offset=28
            local.tee 6
            i32.const 15
            i32.le_u
            i32.const 0
            i32.const 1
            local.get 6
            i32.shl
            i32.const 58562
            i32.and
            select
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=12
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            local.get 3
            i32.load offset=8
            i32.load
            local.get 1
            i32.load
            i32.store offset=4
            local.get 3
            i32.load offset=12
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            local.get 7
            i32.load
            local.tee 0
            i32.load
            local.set 1
            local.get 0
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 2
          local.get 2
          i32.load
          i32.load offset=92
          call_indirect (type 1)
          if  ;; label = @4
            local.get 4
            local.get 1
            i32.load
            i32.store offset=204
            local.get 4
            i64.const 17179869184
            i64.store offset=196 align=4
            local.get 4
            local.get 4
            i32.const 184
            i32.add
            local.tee 1
            i32.store offset=192
            local.get 4
            i32.const 192
            i32.add
            local.get 7
            call $fn_342
            local.get 4
            local.get 4
            i32.load offset=204
            i32.store offset=4
            local.get 0
            local.get 4
            i32.const 4
            i32.add
            local.get 2
            local.get 1
            call $fn_5429
            local.set 1
            local.get 4
            i32.load offset=196
            local.tee 0
            if  ;; label = @5
              local.get 4
              i32.load offset=192
              local.tee 3
              local.get 0
              i32.const 2
              i32.shl
              i32.add
              local.set 0
              loop  ;; label = @6
                local.get 3
                i32.load
                local.set 2
                local.get 3
                i32.const 0
                i32.store
                local.get 2
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                end
                local.get 3
                i32.const 4
                i32.add
                local.tee 3
                local.get 0
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 4
            i32.load8_u offset=200
            i32.const 1
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            local.get 4
            i32.load offset=192
            call $free_if_nonzero_208
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=104
            call_indirect (type 1)
            i32.eqz
            if  ;; label = @5
              local.get 2
              local.get 2
              i32.load
              i32.load offset=108
              call_indirect (type 1)
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 1
            i32.load
            local.set 9
            local.get 4
            i64.const 17179869184
            i64.store offset=176 align=4
            local.get 4
            local.get 4
            i32.const 164
            i32.add
            i32.store offset=172
            local.get 4
            i32.const 172
            i32.add
            local.tee 13
            local.get 7
            call $fn_342
            block  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.load offset=176
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 4
                i32.load offset=172
                local.set 7
                block  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=104
                  call_indirect (type 1)
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 7
                  i32.load
                  i32.load offset=12
                  local.tee 1
                  local.get 1
                  i32.load
                  i32.load offset=104
                  call_indirect (type 1)
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 7
                  i32.load
                  i32.load offset=12
                  local.tee 1
                  local.get 1
                  i32.load
                  i32.load offset=40
                  call_indirect (type 1)
                  local.tee 1
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=40
                  call_indirect (type 1)
                  local.get 1
                  i32.load
                  i32.load offset=28
                  call_indirect (type 3)
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 7
                  i32.load
                  i32.load offset=12
                  local.tee 1
                  local.get 1
                  i32.load
                  i32.load offset=64
                  call_indirect (type 1)
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=64
                  call_indirect (type 1)
                  i32.le_u
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=64
                  call_indirect (type 1)
                  local.set 6
                  local.get 0
                  i32.load offset=8
                  local.get 4
                  local.get 9
                  i32.store offset=220
                  local.get 4
                  i32.const 320
                  i32.add
                  local.tee 1
                  local.get 7
                  i32.load
                  i32.load offset=12
                  call $fn_2053
                  local.get 4
                  i32.const 336
                  i32.add
                  local.tee 0
                  i32.const 113991
                  local.get 1
                  call $fn_1762
                  local.get 4
                  i32.const 352
                  i32.add
                  local.tee 1
                  local.get 0
                  i32.const 112867
                  call $fn_1124
                  local.get 4
                  i32.const 304
                  i32.add
                  local.tee 0
                  local.get 2
                  call $fn_2053
                  local.get 4
                  local.get 1
                  local.get 4
                  i32.load offset=304
                  local.get 0
                  local.get 4
                  i32.load8_s offset=315
                  local.tee 1
                  i32.const 0
                  i32.lt_s
                  local.tee 0
                  select
                  local.get 4
                  i32.load offset=308
                  local.get 1
                  local.get 0
                  select
                  call $fn_212
                  local.tee 0
                  i32.load offset=8
                  i32.store offset=376
                  local.get 4
                  local.get 0
                  i64.load align=4
                  i64.store offset=368
                  local.get 0
                  i64.const 0
                  i64.store align=4
                  local.get 0
                  i32.const 0
                  i32.store offset=8
                  local.get 4
                  i32.const 256
                  i32.add
                  local.tee 0
                  local.get 4
                  i32.const 368
                  i32.add
                  i32.const 38483
                  call $fn_1124
                  local.get 4
                  i32.const 280
                  i32.add
                  local.tee 1
                  local.get 0
                  i32.const 66771
                  i32.const 66750
                  i32.const 126303
                  local.get 6
                  i32.const 3
                  i32.eq
                  select
                  local.get 6
                  i32.const 2
                  i32.eq
                  select
                  call $fn_1124
                  local.get 4
                  local.get 4
                  i32.load offset=284
                  local.get 4
                  i32.load8_s offset=291
                  local.tee 0
                  local.get 0
                  i32.const 0
                  i32.lt_s
                  local.tee 0
                  select
                  i32.store offset=236
                  local.get 4
                  local.get 4
                  i32.load offset=280
                  local.get 1
                  local.get 0
                  select
                  i32.store offset=232
                  local.get 4
                  local.get 4
                  i32.load offset=220
                  i32.store offset=16
                  local.get 4
                  local.get 4
                  i64.load offset=232 align=4
                  i64.store offset=8
                  local.get 4
                  i32.const 16
                  i32.add
                  local.get 4
                  i32.const 8
                  i32.add
                  call $fn_233
                  local.get 4
                  i32.load8_s offset=291
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=288
                    drop
                    local.get 4
                    i32.load offset=280
                    call $free
                  end
                  local.get 4
                  i32.load8_s offset=267
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=264
                    drop
                    local.get 4
                    i32.load offset=256
                    call $free
                  end
                  local.get 4
                  i32.load8_s offset=379
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=376
                    drop
                    local.get 4
                    i32.load offset=368
                    call $free
                  end
                  local.get 4
                  i32.load8_s offset=315
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=312
                    drop
                    local.get 4
                    i32.load offset=304
                    call $free
                  end
                  local.get 4
                  i32.load8_s offset=363
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=360
                    drop
                    local.get 4
                    i32.load offset=352
                    call $free
                  end
                  local.get 4
                  i32.load8_s offset=347
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=344
                    drop
                    local.get 4
                    i32.load offset=336
                    call $free
                  end
                  local.get 4
                  i32.load8_s offset=331
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=328
                    drop
                    local.get 4
                    i32.load offset=320
                    call $free
                  end
                  i32.const 0
                  local.set 1
                  br 2 (;@5;)
                end
                local.get 7
                i32.load
                i32.load offset=12
                local.tee 1
                local.get 1
                i32.load
                i32.load offset=92
                call_indirect (type 1)
                if  ;; label = @7
                  local.get 4
                  local.get 9
                  i32.store offset=256
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=40
                  call_indirect (type 1)
                  local.set 3
                  local.get 4
                  i64.const 17179869184
                  i64.store offset=292 align=4
                  local.get 4
                  local.get 4
                  i32.const 280
                  i32.add
                  local.tee 1
                  i32.store offset=288
                  local.get 4
                  i32.const 288
                  i32.add
                  local.get 13
                  call $fn_342
                  local.get 4
                  local.get 4
                  i32.load offset=256
                  i32.store offset=28
                  local.get 0
                  local.get 4
                  i32.const 28
                  i32.add
                  local.get 3
                  local.get 1
                  call $fn_5429
                  local.set 6
                  local.get 4
                  i32.load offset=292
                  local.tee 0
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=288
                    local.tee 3
                    local.get 0
                    i32.const 2
                    i32.shl
                    i32.add
                    local.set 0
                    loop  ;; label = @9
                      local.get 3
                      i32.load
                      local.set 1
                      local.get 3
                      i32.const 0
                      i32.store
                      local.get 1
                      if  ;; label = @10
                        local.get 1
                        local.get 1
                        i32.load
                        i32.load offset=4
                        call_indirect (type 0)
                      end
                      local.get 3
                      i32.const 4
                      i32.add
                      local.tee 3
                      local.get 0
                      i32.lt_u
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 4
                  i32.load8_u offset=296
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=288
                    call $free_if_nonzero_208
                  end
                  local.get 6
                  i32.eqz
                  if  ;; label = @8
                    i32.const 0
                    local.set 1
                    br 3 (;@5;)
                  end
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=108
                  call_indirect (type 1)
                  if  ;; label = @8
                    local.get 4
                    local.get 9
                    i32.store offset=20
                    local.get 4
                    local.get 9
                    i32.store offset=368
                    local.get 4
                    i32.const 20
                    i32.add
                    local.get 2
                    local.get 6
                    call $fn_1768
                    local.set 1
                    br 3 (;@5;)
                  end
                  local.get 4
                  local.get 9
                  i32.store offset=24
                  local.get 4
                  local.get 9
                  i32.store offset=368
                  local.get 4
                  i32.const 24
                  i32.add
                  local.get 2
                  local.get 6
                  call $fn_1225
                  local.set 1
                  br 2 (;@5;)
                end
                local.get 7
                i32.load
                i32.load offset=12
                local.tee 1
                local.get 1
                i32.load
                i32.load offset=104
                call_indirect (type 1)
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=104
                  call_indirect (type 1)
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 7
                  i32.load
                  i32.load offset=12
                  local.tee 1
                  local.get 1
                  i32.load
                  i32.load offset=48
                  call_indirect (type 1)
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=48
                  call_indirect (type 1)
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 4
                  local.get 9
                  i32.store offset=280
                  local.get 7
                  i32.load
                  local.set 1
                  local.get 7
                  i32.const 0
                  i32.store
                  local.get 4
                  local.get 4
                  i32.load offset=280
                  i32.store offset=32
                  local.get 0
                  local.get 4
                  i32.const 32
                  i32.add
                  local.get 2
                  local.get 1
                  call $fn_1528
                  local.set 1
                  br 2 (;@5;)
                end
                local.get 7
                i32.load
                i32.load offset=12
                local.tee 1
                local.get 1
                i32.load
                i32.load offset=108
                call_indirect (type 1)
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                local.get 2
                i32.load
                i32.load offset=108
                call_indirect (type 1)
                local.get 2
                i32.load
                local.set 3
                if  ;; label = @7
                  local.get 2
                  local.get 3
                  i32.load offset=40
                  call_indirect (type 1)
                  local.get 0
                  local.get 7
                  i32.load
                  i32.load offset=12
                  local.tee 1
                  local.get 1
                  i32.load
                  i32.load offset=48
                  call_indirect (type 1)
                  local.get 7
                  i32.load
                  i32.load offset=12
                  local.tee 1
                  local.get 1
                  i32.load
                  i32.load offset=52
                  call_indirect (type 1)
                  call $fn_605
                  local.set 3
                  local.get 4
                  local.get 9
                  i32.store offset=280
                  local.get 7
                  i32.load
                  local.set 1
                  local.get 7
                  i32.const 0
                  i32.store
                  local.get 4
                  local.get 4
                  i32.load offset=280
                  i32.store offset=72
                  local.get 0
                  local.get 4
                  i32.const 72
                  i32.add
                  local.get 3
                  local.get 1
                  call $fn_1528
                  local.set 3
                  local.get 7
                  i32.load
                  local.set 0
                  local.get 7
                  local.get 3
                  i32.store
                  local.get 0
                  if  ;; label = @8
                    local.get 0
                    local.get 0
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                    local.get 7
                    i32.load
                    local.set 3
                  end
                  local.get 4
                  local.get 9
                  i32.store offset=256
                  local.get 7
                  i32.const 0
                  i32.store
                  local.get 4
                  local.get 4
                  i32.load offset=256
                  i32.store offset=68
                  local.get 4
                  i32.const 68
                  i32.add
                  local.get 2
                  local.get 3
                  call $fn_5427
                  local.set 1
                  br 2 (;@5;)
                end
                local.get 2
                local.get 3
                i32.load offset=104
                call_indirect (type 1)
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                local.get 2
                i32.load
                i32.load offset=48
                call_indirect (type 1)
                i32.const 4
                i32.ne
                br_if 0 (;@6;)
                local.get 7
                i32.load
                i32.load offset=12
                local.tee 1
                local.get 1
                i32.load
                i32.load offset=64
                call_indirect (type 1)
                i32.const 4
                i32.ne
                br_if 0 (;@6;)
                local.get 7
                i32.load
                i32.load offset=12
                local.tee 1
                local.get 1
                i32.load
                i32.load offset=40
                call_indirect (type 1)
                local.get 0
                i32.const 4
                i32.const 1
                call $fn_605
                local.set 1
                local.get 4
                local.get 9
                i32.store offset=256
                local.get 4
                i64.const 17179869184
                i64.store offset=292 align=4
                local.get 4
                local.get 4
                i32.const 280
                i32.add
                local.tee 3
                i32.store offset=288
                local.get 4
                i32.const 288
                i32.add
                local.get 13
                call $fn_342
                local.get 4
                local.get 4
                i32.load offset=256
                i32.store offset=80
                local.get 0
                local.get 4
                i32.const 80
                i32.add
                local.get 1
                local.get 3
                call $fn_1369
                local.set 1
                local.get 3
                call $fn_1523
                local.get 4
                local.get 9
                i32.store offset=76
                local.get 4
                local.get 9
                i32.store offset=368
                local.get 0
                local.get 4
                i32.const 76
                i32.add
                local.get 2
                local.get 1
                call $fn_1528
                local.set 1
                br 1 (;@5;)
              end
              local.get 2
              local.get 2
              i32.load
              i32.load offset=52
              call_indirect (type 1)
              local.get 2
              local.get 2
              i32.load
              i32.load offset=48
              call_indirect (type 1)
              block  ;; label = @6
                local.get 4
                i32.load offset=176
                local.tee 3
                i32.eqz
                if  ;; label = @7
                  br 1 (;@6;)
                end
                local.get 4
                i32.load offset=172
                local.tee 1
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                local.set 5
                local.get 4
                i32.const 264
                i32.add
                local.set 8
                local.get 4
                i32.const 288
                i32.add
                local.set 10
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load
                    i32.load offset=12
                    local.tee 3
                    local.get 3
                    i32.load
                    i32.load offset=92
                    call_indirect (type 1)
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load
                    i32.load offset=12
                    local.tee 3
                    local.get 3
                    i32.load
                    i32.load offset=104
                    call_indirect (type 1)
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=8
                    local.get 4
                    local.get 9
                    i32.store offset=220
                    local.get 1
                    i32.load
                    i32.load offset=12
                    local.tee 0
                    local.get 0
                    i32.load
                    i32.load offset=100
                    call_indirect (type 1)
                    i64.load offset=12 align=4
                    local.tee 16
                    i64.const 9223372002495037440
                    i64.ge_u
                    br_if 7 (;@1;)
                    local.get 16
                    i64.const 32
                    i64.shr_u
                    local.tee 17
                    i32.wrap_i64
                    local.set 1
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 16
                        i64.const 47244640256
                        i64.ge_u
                        if  ;; label = @11
                          local.get 1
                          i32.const 7
                          i32.or
                          local.tee 0
                          i32.const 1
                          i32.add
                          call $allocate_or_abort_207
                          local.set 3
                          local.get 4
                          local.get 0
                          i32.const 2147483647
                          i32.sub
                          i32.store offset=328
                          local.get 4
                          local.get 3
                          i32.store offset=320
                          local.get 4
                          local.get 1
                          i32.store offset=324
                          br 1 (;@10;)
                        end
                        local.get 4
                        local.get 17
                        i64.store8 offset=331
                        local.get 4
                        i32.const 320
                        i32.add
                        local.set 3
                        local.get 16
                        i64.const 4294967296
                        i64.lt_u
                        br_if 1 (;@9;)
                      end
                      local.get 1
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      local.get 16
                      i32.wrap_i64
                      local.get 1
                      memory.copy
                    end
                    local.get 1
                    local.get 3
                    i32.add
                    i32.const 0
                    i32.store8
                    local.get 4
                    local.get 4
                    i32.const 320
                    i32.add
                    i32.const 113991
                    i32.const 1
                    call $fn_260
                    local.tee 0
                    i32.load offset=8
                    i32.store offset=344
                    local.get 4
                    local.get 0
                    i64.load align=4
                    i64.store offset=336
                    local.get 0
                    i64.const 0
                    i64.store align=4
                    local.get 0
                    i32.const 0
                    i32.store offset=8
                    local.get 4
                    local.get 4
                    i32.const 336
                    i32.add
                    i32.const 112867
                    i32.const 31
                    call $fn_212
                    local.tee 0
                    i32.load offset=8
                    i32.store offset=360
                    local.get 4
                    local.get 0
                    i64.load align=4
                    i64.store offset=352
                    local.get 0
                    i64.const 0
                    i64.store align=4
                    local.get 0
                    i32.const 0
                    i32.store offset=8
                    local.get 2
                    local.get 2
                    i32.load
                    i32.load offset=100
                    call_indirect (type 1)
                    i64.load offset=12 align=4
                    local.tee 16
                    i64.const 9223372002495037440
                    i64.ge_u
                    br_if 7 (;@1;)
                    local.get 16
                    i64.const 32
                    i64.shr_u
                    local.tee 17
                    i32.wrap_i64
                    local.set 1
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 16
                        i64.const 47244640256
                        i64.ge_u
                        if  ;; label = @11
                          local.get 1
                          i32.const 7
                          i32.or
                          local.tee 0
                          i32.const 1
                          i32.add
                          call $allocate_or_abort_207
                          local.set 3
                          local.get 4
                          local.get 0
                          i32.const 2147483647
                          i32.sub
                          i32.store offset=312
                          local.get 4
                          local.get 3
                          i32.store offset=304
                          local.get 4
                          local.get 1
                          i32.store offset=308
                          br 1 (;@10;)
                        end
                        local.get 4
                        local.get 17
                        i64.store8 offset=315
                        local.get 4
                        i32.const 304
                        i32.add
                        local.set 3
                        local.get 16
                        i64.const 4294967296
                        i64.lt_u
                        br_if 1 (;@9;)
                      end
                      local.get 1
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      local.get 16
                      i32.wrap_i64
                      local.get 1
                      memory.copy
                    end
                    local.get 1
                    local.get 3
                    i32.add
                    i32.const 0
                    i32.store8
                    local.get 4
                    local.get 4
                    i32.const 352
                    i32.add
                    local.get 4
                    i32.load offset=304
                    local.get 4
                    i32.const 304
                    i32.add
                    local.get 4
                    i32.load8_s offset=315
                    local.tee 1
                    i32.const 0
                    i32.lt_s
                    local.tee 0
                    select
                    local.get 4
                    i32.load offset=308
                    local.get 1
                    local.get 0
                    select
                    call $fn_212
                    local.tee 0
                    i32.load offset=8
                    i32.store offset=376
                    local.get 4
                    local.get 0
                    i64.load align=4
                    i64.store offset=368
                    local.get 0
                    i64.const 0
                    i64.store align=4
                    local.get 0
                    i32.const 0
                    i32.store offset=8
                    local.get 4
                    local.get 4
                    i32.const 368
                    i32.add
                    i32.const 38483
                    i32.const 13
                    call $fn_212
                    local.tee 0
                    i32.load offset=8
                    i32.store offset=288
                    local.get 4
                    local.get 0
                    i64.load align=4
                    i64.store offset=280
                    local.get 0
                    i64.const 0
                    i64.store align=4
                    local.get 0
                    i32.const 0
                    i32.store offset=8
                    local.get 4
                    local.get 4
                    i32.load offset=284
                    local.get 4
                    i32.load8_s offset=291
                    local.tee 0
                    local.get 0
                    i32.const 0
                    i32.lt_s
                    local.tee 0
                    select
                    i32.store offset=236
                    local.get 4
                    local.get 4
                    i32.load offset=280
                    local.get 4
                    i32.const 280
                    i32.add
                    local.get 0
                    select
                    i32.store offset=232
                    local.get 4
                    local.get 4
                    i32.load offset=220
                    i32.store offset=64
                    local.get 4
                    local.get 4
                    i64.load offset=232 align=4
                    i64.store offset=56
                    local.get 4
                    i32.const -64
                    i32.sub
                    local.get 4
                    i32.const 56
                    i32.add
                    call $fn_233
                    local.get 4
                    i32.load8_s offset=291
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 4
                      i32.load offset=288
                      drop
                      local.get 4
                      i32.load offset=280
                      call $free
                    end
                    local.get 4
                    i32.load8_s offset=379
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 4
                      i32.load offset=376
                      drop
                      local.get 4
                      i32.load offset=368
                      call $free
                    end
                    local.get 4
                    i32.load8_s offset=315
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 4
                      i32.load offset=312
                      drop
                      local.get 4
                      i32.load offset=304
                      call $free
                    end
                    local.get 4
                    i32.load8_s offset=363
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 4
                      i32.load offset=360
                      drop
                      local.get 4
                      i32.load offset=352
                      call $free
                    end
                    local.get 4
                    i32.load8_s offset=347
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 4
                      i32.load offset=344
                      drop
                      local.get 4
                      i32.load offset=336
                      call $free
                    end
                    local.get 4
                    i32.load8_s offset=331
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 4
                      i32.load offset=328
                      drop
                      local.get 4
                      i32.load offset=320
                      call $free
                    end
                    i32.const 0
                    local.set 1
                    br 3 (;@5;)
                  end
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=40
                  call_indirect (type 1)
                  local.get 0
                  local.get 1
                  i32.load
                  i32.load offset=12
                  local.tee 3
                  local.get 3
                  i32.load
                  i32.load offset=48
                  call_indirect (type 1)
                  i32.const 1
                  call $fn_605
                  local.set 11
                  local.get 4
                  i32.const 4
                  i32.store offset=296
                  local.get 4
                  local.get 4
                  i32.const 280
                  i32.add
                  i32.store offset=288
                  local.get 1
                  i32.load
                  local.set 3
                  local.get 1
                  i32.const 0
                  i32.store
                  local.get 4
                  i32.const 1
                  i32.store offset=292
                  local.get 4
                  local.get 3
                  i32.store offset=280
                  local.get 4
                  local.get 9
                  i32.store offset=276
                  local.get 4
                  i64.const 17179869184
                  i64.store offset=268 align=4
                  local.get 4
                  local.get 4
                  i32.const 256
                  i32.add
                  local.tee 3
                  i32.store offset=264
                  local.get 8
                  local.get 10
                  call $fn_342
                  local.get 4
                  local.get 4
                  i32.load offset=276
                  i32.store offset=52
                  local.get 0
                  local.get 4
                  i32.const 52
                  i32.add
                  local.get 11
                  local.get 3
                  call $fn_5426
                  local.set 3
                  local.get 1
                  i32.load
                  local.set 6
                  local.get 1
                  local.get 3
                  i32.store
                  local.get 6
                  if  ;; label = @8
                    local.get 6
                    local.get 6
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  local.get 4
                  i32.load offset=268
                  local.tee 6
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=264
                    local.tee 3
                    local.get 6
                    i32.const 2
                    i32.shl
                    i32.add
                    local.set 6
                    loop  ;; label = @9
                      local.get 3
                      i32.load
                      local.set 7
                      local.get 3
                      i32.const 0
                      i32.store
                      local.get 7
                      if  ;; label = @10
                        local.get 7
                        local.get 7
                        i32.load
                        i32.load offset=4
                        call_indirect (type 0)
                      end
                      local.get 3
                      i32.const 4
                      i32.add
                      local.tee 3
                      local.get 6
                      i32.lt_u
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 4
                  i32.load8_u offset=272
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=264
                    call $free_if_nonzero_208
                  end
                  local.get 1
                  i32.load
                  local.tee 7
                  if  ;; label = @8
                    local.get 11
                    local.get 11
                    i32.load
                    i32.load offset=48
                    call_indirect (type 1)
                    local.get 12
                    i32.add
                    local.set 12
                  end
                  local.get 4
                  i32.load offset=292
                  local.tee 6
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=288
                    local.tee 3
                    local.get 6
                    i32.const 2
                    i32.shl
                    i32.add
                    local.set 6
                    loop  ;; label = @9
                      local.get 3
                      i32.load
                      local.set 11
                      local.get 3
                      i32.const 0
                      i32.store
                      local.get 11
                      if  ;; label = @10
                        local.get 11
                        local.get 11
                        i32.load
                        i32.load offset=4
                        call_indirect (type 0)
                      end
                      local.get 3
                      i32.const 4
                      i32.add
                      local.tee 3
                      local.get 6
                      i32.lt_u
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 4
                  i32.load8_u offset=296
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=288
                    call $free_if_nonzero_208
                  end
                  local.get 7
                  i32.eqz
                  if  ;; label = @8
                    i32.const 0
                    local.set 1
                    br 3 (;@5;)
                  end
                  local.get 1
                  i32.const 4
                  i32.add
                  local.tee 1
                  local.get 5
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              i32.mul
              local.tee 6
              local.get 12
              i32.ne
              if  ;; label = @6
                local.get 0
                i32.load offset=8
                local.get 4
                local.get 9
                i32.store offset=252
                local.get 2
                local.get 2
                i32.load
                i32.load offset=100
                call_indirect (type 1)
                i64.load offset=12 align=4
                local.tee 16
                i64.const 9223372002495037440
                i64.ge_u
                br_if 5 (;@1;)
                local.get 16
                i64.const 32
                i64.shr_u
                local.tee 17
                i32.wrap_i64
                local.set 2
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 16
                    i64.const 47244640256
                    i64.ge_u
                    if  ;; label = @9
                      local.get 2
                      i32.const 7
                      i32.or
                      local.tee 0
                      i32.const 1
                      i32.add
                      call $allocate_or_abort_207
                      local.set 1
                      local.get 4
                      local.get 0
                      i32.const 2147483647
                      i32.sub
                      i32.store offset=240
                      local.get 4
                      local.get 1
                      i32.store offset=232
                      local.get 4
                      local.get 2
                      i32.store offset=236
                      br 1 (;@8;)
                    end
                    local.get 4
                    local.get 17
                    i64.store8 offset=243
                    local.get 4
                    i32.const 232
                    i32.add
                    local.set 1
                    local.get 16
                    i64.const 4294967296
                    i64.lt_u
                    br_if 1 (;@7;)
                  end
                  local.get 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 16
                  i32.wrap_i64
                  local.get 2
                  memory.copy
                end
                local.get 1
                local.get 2
                i32.add
                i32.const 0
                i32.store8
                local.get 4
                local.get 4
                i32.const 232
                i32.add
                i32.const 112844
                i32.const 22
                call $fn_260
                local.tee 0
                i32.load offset=8
                i32.store offset=312
                local.get 4
                local.get 0
                i64.load align=4
                i64.store offset=304
                local.get 0
                i64.const 0
                i64.store align=4
                local.get 0
                i32.const 0
                i32.store offset=8
                local.get 4
                local.get 4
                i32.const 304
                i32.add
                i32.const 114844
                i32.const 24
                call $fn_212
                local.tee 0
                i32.load offset=8
                i32.store offset=328
                local.get 4
                local.get 0
                i64.load align=4
                i64.store offset=320
                local.get 0
                i64.const 0
                i64.store align=4
                local.get 0
                i32.const 0
                i32.store offset=8
                local.get 4
                i32.const 220
                i32.add
                local.tee 0
                local.get 6
                call $fn_383
                local.get 4
                local.get 4
                i32.const 320
                i32.add
                local.get 4
                i32.load offset=220
                local.get 0
                local.get 4
                i32.load8_s offset=231
                local.tee 1
                i32.const 0
                i32.lt_s
                local.tee 0
                select
                local.get 4
                i32.load offset=224
                local.get 1
                local.get 0
                select
                call $fn_212
                local.tee 0
                i32.load offset=8
                i32.store offset=344
                local.get 4
                local.get 0
                i64.load align=4
                i64.store offset=336
                local.get 0
                i64.const 0
                i64.store align=4
                local.get 0
                i32.const 0
                i32.store offset=8
                local.get 4
                local.get 4
                i32.const 336
                i32.add
                i32.const 114823
                i32.const 20
                call $fn_212
                local.tee 0
                i32.load offset=8
                i32.store offset=360
                local.get 4
                local.get 0
                i64.load align=4
                i64.store offset=352
                local.get 0
                i64.const 0
                i64.store align=4
                local.get 0
                i32.const 0
                i32.store offset=8
                local.get 4
                i32.const 208
                i32.add
                local.tee 0
                local.get 12
                call $fn_383
                local.get 4
                local.get 4
                i32.const 352
                i32.add
                local.get 4
                i32.load offset=208
                local.get 0
                local.get 4
                i32.load8_s offset=219
                local.tee 1
                i32.const 0
                i32.lt_s
                local.tee 0
                select
                local.get 4
                i32.load offset=212
                local.get 1
                local.get 0
                select
                call $fn_212
                local.tee 0
                i32.load offset=8
                i32.store offset=376
                local.get 4
                local.get 0
                i64.load align=4
                i64.store offset=368
                local.get 0
                i64.const 0
                i64.store align=4
                local.get 0
                i32.const 0
                i32.store offset=8
                local.get 4
                local.get 4
                i32.const 368
                i32.add
                i32.const 111313
                i32.const 1
                call $fn_212
                local.tee 0
                i32.load offset=8
                i32.store offset=288
                local.get 4
                local.get 0
                i64.load align=4
                i64.store offset=280
                local.get 0
                i64.const 0
                i64.store align=4
                local.get 0
                i32.const 0
                i32.store offset=8
                local.get 4
                local.get 4
                i32.load offset=284
                local.get 4
                i32.load8_s offset=291
                local.tee 0
                local.get 0
                i32.const 0
                i32.lt_s
                local.tee 0
                select
                i32.store offset=248
                local.get 4
                local.get 4
                i32.load offset=280
                local.get 4
                i32.const 280
                i32.add
                local.get 0
                select
                i32.store offset=244
                local.get 4
                local.get 4
                i32.load offset=252
                i32.store offset=48
                local.get 4
                local.get 4
                i64.load offset=244 align=4
                i64.store offset=40
                local.get 4
                i32.const 48
                i32.add
                local.get 4
                i32.const 40
                i32.add
                call $fn_233
                local.get 4
                i32.load8_s offset=291
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 4
                  i32.load offset=288
                  drop
                  local.get 4
                  i32.load offset=280
                  call $free
                end
                local.get 4
                i32.load8_s offset=379
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 4
                  i32.load offset=376
                  drop
                  local.get 4
                  i32.load offset=368
                  call $free
                end
                local.get 4
                i32.load8_s offset=219
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 4
                  i32.load offset=216
                  drop
                  local.get 4
                  i32.load offset=208
                  call $free
                end
                local.get 4
                i32.load8_s offset=363
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 4
                  i32.load offset=360
                  drop
                  local.get 4
                  i32.load offset=352
                  call $free
                end
                local.get 4
                i32.load8_s offset=347
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 4
                  i32.load offset=344
                  drop
                  local.get 4
                  i32.load offset=336
                  call $free
                end
                local.get 4
                i32.load8_s offset=231
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 4
                  i32.load offset=228
                  drop
                  local.get 4
                  i32.load offset=220
                  call $free
                end
                local.get 4
                i32.load8_s offset=331
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 4
                  i32.load offset=328
                  drop
                  local.get 4
                  i32.load offset=320
                  call $free
                end
                local.get 4
                i32.load8_s offset=315
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 4
                  i32.load offset=312
                  drop
                  local.get 4
                  i32.load offset=304
                  call $free
                end
                local.get 4
                i32.load8_s offset=243
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 4
                  i32.load offset=240
                  drop
                  local.get 4
                  i32.load offset=232
                  call $free
                end
                i32.const 0
                local.set 1
                br 1 (;@5;)
              end
              local.get 4
              local.get 9
              i32.store offset=368
              local.get 4
              i64.const 17179869184
              i64.store offset=292 align=4
              local.get 4
              local.get 4
              i32.const 280
              i32.add
              local.tee 1
              i32.store offset=288
              local.get 4
              i32.const 288
              i32.add
              local.get 13
              call $fn_342
              local.get 4
              local.get 4
              i32.load offset=368
              i32.store offset=36
              local.get 0
              local.get 4
              i32.const 36
              i32.add
              local.get 2
              local.get 1
              call $fn_1369
              local.set 1
              local.get 4
              i32.load offset=292
              local.tee 0
              if  ;; label = @6
                local.get 4
                i32.load offset=288
                local.tee 3
                local.get 0
                i32.const 2
                i32.shl
                i32.add
                local.set 0
                loop  ;; label = @7
                  local.get 3
                  i32.load
                  local.set 2
                  local.get 3
                  i32.const 0
                  i32.store
                  local.get 2
                  if  ;; label = @8
                    local.get 2
                    local.get 2
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  local.get 3
                  i32.const 4
                  i32.add
                  local.tee 3
                  local.get 0
                  i32.lt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 4
              i32.load8_u offset=296
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.load offset=288
              call $free_if_nonzero_208
            end
            local.get 4
            i32.load offset=176
            local.tee 0
            if  ;; label = @5
              local.get 4
              i32.load offset=172
              local.tee 3
              local.get 0
              i32.const 2
              i32.shl
              i32.add
              local.set 0
              loop  ;; label = @6
                local.get 3
                i32.load
                local.set 2
                local.get 3
                i32.const 0
                i32.store
                local.get 2
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                end
                local.get 3
                i32.const 4
                i32.add
                local.tee 3
                local.get 0
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 4
            i32.load8_u offset=180
            i32.const 1
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            local.get 4
            i32.load offset=172
            call $free_if_nonzero_208
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=112
            call_indirect (type 1)
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.get 2
            i32.load
            i32.load offset=48
            call_indirect (type 1)
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 4
            local.get 1
            i32.load
            i32.store offset=160
            local.get 4
            i64.const 17179869184
            i64.store offset=152 align=4
            local.get 4
            local.get 4
            i32.const 140
            i32.add
            local.tee 1
            i32.store offset=148
            local.get 4
            i32.const 148
            i32.add
            local.get 7
            call $fn_342
            local.get 4
            local.get 4
            i32.load offset=160
            i32.store offset=84
            block (result i32)  ;; label = @5
              global.get 0
              i32.const 192
              i32.sub
              local.tee 5
              global.set 0
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i32.load offset=4
                      local.tee 3
                      i32.load offset=40
                      local.get 3
                      i32.load offset=48
                      i32.or
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load8_u offset=1
                      i32.const 5
                      i32.sub
                      i32.const 255
                      i32.and
                      i32.const 7
                      i32.gt_u
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=8
                      local.get 5
                      local.get 4
                      i32.load offset=84
                      i32.store offset=172
                      local.get 2
                      local.get 2
                      i32.load
                      i32.load offset=100
                      call_indirect (type 1)
                      i64.load offset=12 align=4
                      local.tee 16
                      i64.const 9223372002495037440
                      i64.ge_u
                      br_if 2 (;@7;)
                      local.get 16
                      i64.const 32
                      i64.shr_u
                      local.tee 17
                      i32.wrap_i64
                      local.set 2
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 16
                          i64.const 47244640256
                          i64.ge_u
                          if  ;; label = @12
                            local.get 2
                            i32.const 7
                            i32.or
                            local.tee 0
                            i32.const 1
                            i32.add
                            call $allocate_or_abort_207
                            local.set 6
                            local.get 5
                            local.get 0
                            i32.const 2147483647
                            i32.sub
                            i32.store offset=148
                            local.get 5
                            local.get 6
                            i32.store offset=140
                            local.get 5
                            local.get 2
                            i32.store offset=144
                            br 1 (;@11;)
                          end
                          local.get 5
                          local.get 17
                          i64.store8 offset=151
                          local.get 5
                          i32.const 140
                          i32.add
                          local.set 6
                          local.get 16
                          i64.const 4294967296
                          i64.lt_u
                          br_if 1 (;@10;)
                        end
                        local.get 2
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 6
                        local.get 16
                        i32.wrap_i64
                        local.get 2
                        memory.copy
                      end
                      local.get 2
                      local.get 6
                      i32.add
                      i32.const 0
                      i32.store8
                      local.get 5
                      local.get 5
                      i32.const 140
                      i32.add
                      i32.const 113200
                      i32.const 28
                      call $fn_260
                      local.tee 0
                      i32.load offset=8
                      i32.store offset=160
                      local.get 5
                      local.get 0
                      i64.load align=4
                      i64.store offset=152
                      local.get 0
                      i64.const 0
                      i64.store align=4
                      local.get 0
                      i32.const 0
                      i32.store offset=8
                      local.get 5
                      local.get 5
                      i32.const 152
                      i32.add
                      i32.const 64921
                      i32.const 18
                      call $fn_212
                      local.tee 0
                      i32.load offset=8
                      i32.store offset=184
                      local.get 5
                      local.get 0
                      i64.load align=4
                      i64.store offset=176
                      local.get 0
                      i64.const 0
                      i64.store align=4
                      local.get 0
                      i32.const 0
                      i32.store offset=8
                      local.get 5
                      local.get 5
                      i32.load offset=180
                      local.get 5
                      i32.load8_s offset=187
                      local.tee 0
                      local.get 0
                      i32.const 0
                      i32.lt_s
                      local.tee 0
                      select
                      i32.store offset=168
                      local.get 5
                      local.get 5
                      i32.load offset=176
                      local.get 5
                      i32.const 176
                      i32.add
                      local.get 0
                      select
                      i32.store offset=164
                      local.get 5
                      local.get 5
                      i32.load offset=172
                      i32.store offset=12
                      local.get 5
                      local.get 5
                      i64.load offset=164 align=4
                      i64.store
                      local.get 5
                      i32.const 12
                      i32.add
                      local.get 5
                      call $fn_233
                      local.get 5
                      i32.load8_s offset=187
                      i32.const 0
                      i32.lt_s
                      if  ;; label = @10
                        local.get 5
                        i32.load offset=184
                        drop
                        local.get 5
                        i32.load offset=176
                        call $free
                      end
                      local.get 5
                      i32.load8_s offset=163
                      i32.const 0
                      i32.lt_s
                      if  ;; label = @10
                        local.get 5
                        i32.load offset=160
                        drop
                        local.get 5
                        i32.load offset=152
                        call $free
                      end
                      local.get 5
                      i32.load8_s offset=151
                      i32.const 0
                      i32.lt_s
                      if  ;; label = @10
                        local.get 5
                        i32.load offset=148
                        drop
                        local.get 5
                        i32.load offset=140
                        call $free
                      end
                      i32.const 0
                      local.set 6
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.get 2
                    i32.load
                    i32.load offset=148
                    call_indirect (type 1)
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=8
                      local.get 5
                      local.get 4
                      i32.load offset=84
                      i32.store offset=136
                      local.get 2
                      local.get 2
                      i32.load
                      i32.load offset=100
                      call_indirect (type 1)
                      i64.load offset=12 align=4
                      local.tee 16
                      i64.const 9223372002495037440
                      i64.ge_u
                      br_if 2 (;@7;)
                      local.get 16
                      i64.const 32
                      i64.shr_u
                      local.tee 17
                      i32.wrap_i64
                      local.set 1
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 16
                          i64.const 47244640256
                          i64.ge_u
                          if  ;; label = @12
                            local.get 1
                            i32.const 7
                            i32.or
                            local.tee 0
                            i32.const 1
                            i32.add
                            call $allocate_or_abort_207
                            local.set 6
                            local.get 5
                            local.get 0
                            i32.const 2147483647
                            i32.sub
                            i32.store offset=160
                            local.get 5
                            local.get 6
                            i32.store offset=152
                            local.get 5
                            local.get 1
                            i32.store offset=156
                            br 1 (;@11;)
                          end
                          local.get 5
                          local.get 17
                          i64.store8 offset=163
                          local.get 5
                          i32.const 152
                          i32.add
                          local.set 6
                          local.get 16
                          i64.const 4294967296
                          i64.lt_u
                          br_if 1 (;@10;)
                        end
                        local.get 1
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 6
                        local.get 16
                        i32.wrap_i64
                        local.get 1
                        memory.copy
                      end
                      local.get 1
                      local.get 6
                      i32.add
                      i32.const 0
                      i32.store8
                      local.get 5
                      local.get 5
                      i32.load offset=152
                      local.get 5
                      i32.const 152
                      i32.add
                      local.get 5
                      i32.load8_s offset=163
                      i32.const 0
                      i32.lt_s
                      select
                      i32.store offset=32
                      local.get 5
                      i32.const 176
                      i32.add
                      local.tee 1
                      i32.const 64435
                      local.get 5
                      i32.const 32
                      i32.add
                      call $fn_421
                      local.get 5
                      local.get 5
                      i32.load offset=180
                      local.get 5
                      i32.load8_s offset=187
                      local.tee 0
                      local.get 0
                      i32.const 0
                      i32.lt_s
                      local.tee 0
                      select
                      i32.store offset=132
                      local.get 5
                      local.get 5
                      i32.load offset=176
                      local.get 1
                      local.get 0
                      select
                      i32.store offset=128
                      local.get 5
                      local.get 5
                      i32.load offset=136
                      i32.store offset=28
                      local.get 5
                      local.get 5
                      i64.load offset=128 align=4
                      i64.store offset=16
                      local.get 5
                      i32.const 28
                      i32.add
                      local.get 5
                      i32.const 16
                      i32.add
                      call $fn_233
                      local.get 5
                      i32.load8_s offset=187
                      i32.const 0
                      i32.lt_s
                      if  ;; label = @10
                        local.get 5
                        i32.load offset=184
                        drop
                        local.get 5
                        i32.load offset=176
                        call $free
                      end
                      local.get 5
                      i32.load8_s offset=163
                      i32.const 0
                      i32.lt_s
                      if  ;; label = @10
                        local.get 5
                        i32.load offset=160
                        drop
                        local.get 5
                        i32.load offset=152
                        call $free
                      end
                      i32.const 0
                      local.set 6
                      br 1 (;@8;)
                    end
                    local.get 1
                    i32.const 8
                    i32.add
                    local.set 10
                    block  ;; label = @9
                      local.get 1
                      i32.load offset=12
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 10
                      i32.load
                      i32.load
                      i32.load offset=12
                      local.tee 3
                      local.get 3
                      i32.load
                      i32.load offset=112
                      call_indirect (type 1)
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 5
                      i32.const 176
                      i32.add
                      local.get 3
                      local.get 2
                      call $fn_923
                      local.get 5
                      i32.load8_u offset=184
                      br_if 0 (;@9;)
                      local.get 5
                      local.get 4
                      i32.load offset=84
                      i32.store offset=124
                      local.get 1
                      i32.load offset=12
                      i32.eqz
                      br_if 3 (;@6;)
                      local.get 10
                      i32.load
                      local.tee 3
                      i32.load
                      local.set 1
                      local.get 3
                      i32.const 0
                      i32.store
                      local.get 5
                      local.get 5
                      i32.load offset=124
                      i32.store offset=88
                      local.get 0
                      local.get 5
                      i32.const 88
                      i32.add
                      local.get 2
                      local.get 1
                      call $fn_3422
                      local.set 6
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.get 2
                    i32.load
                    i32.load offset=48
                    call_indirect (type 1)
                    local.get 1
                    i32.load offset=12
                    i32.ne
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=8
                      local.get 5
                      local.get 4
                      i32.load offset=84
                      i32.store offset=120
                      local.get 2
                      local.get 2
                      i32.load
                      i32.load offset=100
                      call_indirect (type 1)
                      i64.load offset=12 align=4
                      local.tee 16
                      i64.const 9223372002495037440
                      i64.ge_u
                      br_if 2 (;@7;)
                      local.get 16
                      i64.const 32
                      i64.shr_u
                      local.tee 17
                      i32.wrap_i64
                      local.set 3
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 16
                          i64.const 47244640256
                          i64.ge_u
                          if  ;; label = @12
                            local.get 3
                            i32.const 7
                            i32.or
                            local.tee 0
                            i32.const 1
                            i32.add
                            call $allocate_or_abort_207
                            local.set 6
                            local.get 5
                            local.get 0
                            i32.const 2147483647
                            i32.sub
                            i32.store offset=160
                            local.get 5
                            local.get 6
                            i32.store offset=152
                            local.get 5
                            local.get 3
                            i32.store offset=156
                            br 1 (;@11;)
                          end
                          local.get 5
                          local.get 17
                          i64.store8 offset=163
                          local.get 5
                          i32.const 152
                          i32.add
                          local.set 6
                          local.get 16
                          i64.const 4294967296
                          i64.lt_u
                          br_if 1 (;@10;)
                        end
                        local.get 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 6
                        local.get 16
                        i32.wrap_i64
                        local.get 3
                        memory.copy
                      end
                      local.get 3
                      local.get 6
                      i32.add
                      i32.const 0
                      i32.store8
                      local.get 5
                      i32.load offset=152
                      local.set 6
                      local.get 5
                      i32.load8_s offset=163
                      local.set 3
                      local.get 2
                      local.get 2
                      i32.load
                      i32.load offset=48
                      call_indirect (type 1)
                      local.set 0
                      local.get 5
                      local.get 1
                      i32.load offset=12
                      i32.store offset=72
                      local.get 5
                      local.get 0
                      i32.store offset=68
                      local.get 5
                      local.get 6
                      local.get 5
                      i32.const 152
                      i32.add
                      local.get 3
                      i32.const 0
                      i32.lt_s
                      select
                      i32.store offset=64
                      local.get 5
                      i32.const 176
                      i32.add
                      local.tee 1
                      i32.const 109872
                      local.get 5
                      i32.const -64
                      i32.sub
                      call $fn_421
                      local.get 5
                      local.get 5
                      i32.load offset=180
                      local.get 5
                      i32.load8_s offset=187
                      local.tee 0
                      local.get 0
                      i32.const 0
                      i32.lt_s
                      local.tee 0
                      select
                      i32.store offset=116
                      local.get 5
                      local.get 5
                      i32.load offset=176
                      local.get 1
                      local.get 0
                      select
                      i32.store offset=112
                      local.get 5
                      local.get 5
                      i32.load offset=120
                      i32.store offset=60
                      local.get 5
                      local.get 5
                      i64.load offset=112 align=4
                      i64.store offset=48
                      local.get 5
                      i32.const 60
                      i32.add
                      local.get 5
                      i32.const 48
                      i32.add
                      call $fn_233
                      local.get 5
                      i32.load8_s offset=187
                      i32.const 0
                      i32.lt_s
                      if  ;; label = @10
                        local.get 5
                        i32.load offset=184
                        drop
                        local.get 5
                        i32.load offset=176
                        call $free
                      end
                      local.get 5
                      i32.load8_s offset=163
                      i32.const 0
                      i32.lt_s
                      if  ;; label = @10
                        local.get 5
                        i32.load offset=160
                        drop
                        local.get 5
                        i32.load offset=152
                        call $free
                      end
                      i32.const 0
                      local.set 6
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.get 2
                    i32.load
                    i32.load offset=40
                    call_indirect (type 1)
                    local.set 6
                    block  ;; label = @9
                      local.get 1
                      i32.load offset=12
                      local.tee 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load offset=8
                      local.tee 8
                      local.get 3
                      i32.const 2
                      i32.shl
                      i32.add
                      local.set 3
                      loop  ;; label = @10
                        local.get 8
                        i32.load
                        local.set 1
                        local.get 8
                        i32.const 0
                        i32.store
                        local.get 6
                        local.get 1
                        local.get 0
                        call $fn_688
                        local.set 1
                        local.get 8
                        i32.load
                        local.set 7
                        local.get 8
                        local.get 1
                        i32.store
                        local.get 7
                        if (result i32)  ;; label = @11
                          local.get 7
                          local.get 7
                          i32.load
                          i32.load offset=4
                          call_indirect (type 0)
                          local.get 8
                          i32.load
                        else
                          local.get 1
                        end
                        if  ;; label = @11
                          local.get 8
                          i32.const 4
                          i32.add
                          local.tee 8
                          local.get 3
                          i32.eq
                          br_if 2 (;@9;)
                          br 1 (;@10;)
                        end
                      end
                      i32.const 0
                      local.set 6
                      br 1 (;@8;)
                    end
                    local.get 4
                    i32.load offset=84
                    local.set 1
                    local.get 5
                    i64.const 17179869184
                    i64.store offset=104 align=4
                    local.get 5
                    local.get 5
                    i32.const 92
                    i32.add
                    local.tee 0
                    i32.store offset=100
                    local.get 5
                    i32.const 100
                    i32.add
                    local.get 10
                    call $fn_342
                    local.get 5
                    local.get 1
                    i32.store offset=176
                    local.get 5
                    i32.const 176
                    i32.add
                    local.get 2
                    local.get 0
                    call $fn_2058
                    local.set 6
                    local.get 5
                    i32.load offset=104
                    local.tee 0
                    if  ;; label = @9
                      local.get 5
                      i32.load offset=100
                      local.tee 8
                      local.get 0
                      i32.const 2
                      i32.shl
                      i32.add
                      local.set 0
                      loop  ;; label = @10
                        local.get 8
                        i32.load
                        local.set 1
                        local.get 8
                        i32.const 0
                        i32.store
                        local.get 1
                        if  ;; label = @11
                          local.get 1
                          local.get 1
                          i32.load
                          i32.load offset=4
                          call_indirect (type 0)
                        end
                        local.get 8
                        i32.const 4
                        i32.add
                        local.tee 8
                        local.get 0
                        i32.lt_u
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 5
                    i32.load8_u offset=108
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 5
                    i32.load offset=100
                    call $free_if_nonzero_208
                  end
                  local.get 5
                  i32.const 192
                  i32.add
                  global.set 0
                  local.get 6
                  br 2 (;@5;)
                end
                call $fn_225
              end
              unreachable
            end
            local.set 1
            local.get 4
            i32.load offset=152
            local.tee 0
            if  ;; label = @5
              local.get 4
              i32.load offset=148
              local.tee 3
              local.get 0
              i32.const 2
              i32.shl
              i32.add
              local.set 0
              loop  ;; label = @6
                local.get 3
                i32.load
                local.set 2
                local.get 3
                i32.const 0
                i32.store
                local.get 2
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                end
                local.get 3
                i32.const 4
                i32.add
                local.tee 3
                local.get 0
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 4
            i32.load8_u offset=156
            i32.const 1
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            local.get 4
            i32.load offset=148
            call $free_if_nonzero_208
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=120
            call_indirect (type 1)
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.const 280
            i32.add
            local.get 2
            local.get 2
            i32.load
            i32.load offset=72
            call_indirect (type 2)
            local.get 4
            i32.load offset=284
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            local.get 1
            i32.load
            i32.store offset=136
            local.get 4
            i64.const 17179869184
            i64.store offset=128 align=4
            local.get 4
            local.get 4
            i32.const 116
            i32.add
            local.tee 1
            i32.store offset=124
            local.get 4
            i32.const 124
            i32.add
            local.get 7
            call $fn_342
            local.get 4
            local.get 4
            i32.load offset=136
            i32.store offset=100
            block (result i32)  ;; label = @5
              i32.const 0
              local.set 6
              global.get 0
              i32.const 144
              i32.sub
              local.tee 5
              global.set 0
              local.get 5
              i32.const 120
              i32.add
              local.get 2
              local.get 2
              i32.load
              i32.load offset=72
              call_indirect (type 2)
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    i32.load offset=124
                    local.get 1
                    i32.load offset=12
                    i32.ne
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=8
                      local.get 5
                      local.get 4
                      i32.load offset=100
                      i32.store offset=140
                      local.get 2
                      local.get 2
                      i32.load
                      i32.load offset=100
                      call_indirect (type 1)
                      i64.load offset=12 align=4
                      local.tee 16
                      i64.const 9223372002495037440
                      i64.ge_u
                      br_if 2 (;@7;)
                      local.get 16
                      i64.const 32
                      i64.shr_u
                      local.tee 17
                      i32.wrap_i64
                      local.set 6
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 16
                          i64.const 47244640256
                          i64.ge_u
                          if  ;; label = @12
                            local.get 6
                            i32.const 7
                            i32.or
                            local.tee 0
                            i32.const 1
                            i32.add
                            call $allocate_or_abort_207
                            local.set 3
                            local.get 5
                            local.get 0
                            i32.const 2147483647
                            i32.sub
                            i32.store offset=116
                            local.get 5
                            local.get 3
                            i32.store offset=108
                            local.get 5
                            local.get 6
                            i32.store offset=112
                            br 1 (;@11;)
                          end
                          local.get 5
                          local.get 17
                          i64.store8 offset=119
                          local.get 5
                          i32.const 108
                          i32.add
                          local.set 3
                          local.get 16
                          i64.const 4294967296
                          i64.lt_u
                          br_if 1 (;@10;)
                        end
                        local.get 6
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 3
                        local.get 16
                        i32.wrap_i64
                        local.get 6
                        memory.copy
                      end
                      local.get 3
                      local.get 6
                      i32.add
                      i32.const 0
                      i32.store8
                      local.get 5
                      i32.load offset=108
                      local.set 6
                      local.get 5
                      i32.load8_s offset=119
                      local.set 3
                      local.get 5
                      i32.const 100
                      i32.add
                      local.get 2
                      local.get 2
                      i32.load
                      i32.load offset=72
                      call_indirect (type 2)
                      local.get 1
                      i32.load offset=12
                      local.set 0
                      local.get 5
                      local.get 6
                      local.get 5
                      i32.const 108
                      i32.add
                      local.get 3
                      i32.const 0
                      i32.lt_s
                      select
                      i32.store offset=48
                      local.get 5
                      local.get 5
                      i32.load offset=104
                      i32.store offset=52
                      local.get 5
                      local.get 0
                      i32.store offset=56
                      local.get 5
                      i32.const 120
                      i32.add
                      local.tee 1
                      i32.const 109796
                      local.get 5
                      i32.const 48
                      i32.add
                      call $fn_421
                      local.get 5
                      local.get 5
                      i32.load offset=124
                      local.get 5
                      i32.load8_s offset=131
                      local.tee 0
                      local.get 0
                      i32.const 0
                      i32.lt_s
                      local.tee 0
                      select
                      i32.store offset=136
                      local.get 5
                      local.get 5
                      i32.load offset=120
                      local.get 1
                      local.get 0
                      select
                      i32.store offset=132
                      local.get 5
                      local.get 5
                      i32.load offset=140
                      i32.store offset=44
                      local.get 5
                      local.get 5
                      i64.load offset=132 align=4
                      i64.store offset=32
                      local.get 5
                      i32.const 44
                      i32.add
                      local.get 5
                      i32.const 32
                      i32.add
                      call $fn_233
                      local.get 5
                      i32.load8_s offset=131
                      i32.const 0
                      i32.lt_s
                      if  ;; label = @10
                        local.get 5
                        i32.load offset=128
                        drop
                        local.get 5
                        i32.load offset=120
                        call $free
                      end
                      local.get 5
                      i32.load8_s offset=119
                      i32.const 0
                      i32.lt_s
                      if  ;; label = @10
                        local.get 5
                        i32.load offset=116
                        drop
                        local.get 5
                        i32.load offset=108
                        call $free
                      end
                      i32.const 0
                      local.set 6
                      br 1 (;@8;)
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        local.get 2
                        i32.load
                        i32.load offset=148
                        call_indirect (type 1)
                        i32.eqz
                        if  ;; label = @11
                          local.get 1
                          i32.const 8
                          i32.add
                          local.set 7
                          local.get 1
                          i32.load offset=12
                          i32.const 0
                          i32.le_s
                          br_if 2 (;@9;)
                          br 1 (;@10;)
                        end
                        local.get 0
                        i32.load offset=8
                        local.get 5
                        local.get 4
                        i32.load offset=100
                        i32.store offset=96
                        local.get 2
                        local.get 2
                        i32.load
                        i32.load offset=100
                        call_indirect (type 1)
                        i64.load offset=12 align=4
                        local.tee 16
                        i64.const 9223372002495037440
                        i64.ge_u
                        br_if 3 (;@7;)
                        local.get 16
                        i64.const 32
                        i64.shr_u
                        local.tee 17
                        i32.wrap_i64
                        local.set 2
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 16
                            i64.const 47244640256
                            i64.ge_u
                            if  ;; label = @13
                              local.get 2
                              i32.const 7
                              i32.or
                              local.tee 0
                              i32.const 1
                              i32.add
                              call $allocate_or_abort_207
                              local.set 1
                              local.get 5
                              local.get 0
                              i32.const 2147483647
                              i32.sub
                              i32.store offset=116
                              local.get 5
                              local.get 1
                              i32.store offset=108
                              local.get 5
                              local.get 2
                              i32.store offset=112
                              br 1 (;@12;)
                            end
                            local.get 5
                            local.get 17
                            i64.store8 offset=119
                            local.get 5
                            i32.const 108
                            i32.add
                            local.set 1
                            local.get 16
                            i64.const 4294967296
                            i64.lt_u
                            br_if 1 (;@11;)
                          end
                          local.get 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 1
                          local.get 16
                          i32.wrap_i64
                          local.get 2
                          memory.copy
                        end
                        local.get 1
                        local.get 2
                        i32.add
                        i32.const 0
                        i32.store8
                        local.get 5
                        local.get 5
                        i32.load offset=108
                        local.get 5
                        i32.const 108
                        i32.add
                        local.get 5
                        i32.load8_s offset=119
                        i32.const 0
                        i32.lt_s
                        select
                        i32.store offset=16
                        local.get 5
                        i32.const 120
                        i32.add
                        local.tee 1
                        i32.const 64501
                        local.get 5
                        i32.const 16
                        i32.add
                        call $fn_421
                        local.get 5
                        local.get 5
                        i32.load offset=124
                        local.get 5
                        i32.load8_s offset=131
                        local.tee 0
                        local.get 0
                        i32.const 0
                        i32.lt_s
                        local.tee 0
                        select
                        i32.store offset=92
                        local.get 5
                        local.get 5
                        i32.load offset=120
                        local.get 1
                        local.get 0
                        select
                        i32.store offset=88
                        local.get 5
                        local.get 5
                        i32.load offset=96
                        i32.store offset=12
                        local.get 5
                        local.get 5
                        i64.load offset=88 align=4
                        i64.store
                        local.get 5
                        i32.const 12
                        i32.add
                        local.get 5
                        call $fn_233
                        local.get 5
                        i32.load8_s offset=131
                        i32.const 0
                        i32.lt_s
                        if  ;; label = @11
                          local.get 5
                          i32.load offset=128
                          drop
                          local.get 5
                          i32.load offset=120
                          call $free
                        end
                        local.get 5
                        i32.load8_s offset=119
                        i32.const 0
                        i32.lt_s
                        if  ;; label = @11
                          local.get 5
                          i32.load offset=116
                          drop
                          local.get 5
                          i32.load offset=108
                          call $free
                        end
                        br 2 (;@8;)
                      end
                      loop  ;; label = @10
                        local.get 7
                        i32.load
                        local.get 5
                        i32.const 120
                        i32.add
                        local.get 2
                        local.get 2
                        i32.load
                        i32.load offset=72
                        call_indirect (type 2)
                        local.get 8
                        local.get 5
                        i32.load offset=124
                        i32.ge_u
                        br_if 4 (;@6;)
                        local.get 5
                        i32.load offset=120
                        local.get 8
                        i32.const 72
                        i32.mul
                        i32.add
                        i32.load offset=68
                        local.set 6
                        local.get 8
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 10
                        i32.load
                        local.set 3
                        local.get 10
                        i32.const 0
                        i32.store
                        local.get 6
                        local.get 3
                        local.get 0
                        call $fn_688
                        local.set 3
                        local.get 10
                        i32.load
                        local.set 6
                        local.get 10
                        local.get 3
                        i32.store
                        local.get 6
                        if (result i32)  ;; label = @11
                          local.get 6
                          local.get 6
                          i32.load
                          i32.load offset=4
                          call_indirect (type 0)
                          local.get 10
                          i32.load
                        else
                          local.get 3
                        end
                        if  ;; label = @11
                          local.get 8
                          i32.const 1
                          i32.add
                          local.tee 8
                          local.get 1
                          i32.load offset=12
                          i32.ge_s
                          br_if 2 (;@9;)
                          br 1 (;@10;)
                        end
                      end
                      i32.const 0
                      local.set 6
                      br 1 (;@8;)
                    end
                    local.get 4
                    i32.load offset=100
                    local.set 1
                    local.get 5
                    i64.const 17179869184
                    i64.store offset=80 align=4
                    local.get 5
                    local.get 5
                    i32.const 68
                    i32.add
                    local.tee 0
                    i32.store offset=76
                    local.get 5
                    i32.const 76
                    i32.add
                    local.get 7
                    call $fn_342
                    local.get 5
                    local.get 1
                    i32.store offset=120
                    local.get 5
                    i32.const 120
                    i32.add
                    local.get 2
                    local.get 0
                    call $fn_3406
                    local.set 6
                    local.get 5
                    i32.load offset=80
                    local.tee 0
                    if  ;; label = @9
                      local.get 5
                      i32.load offset=76
                      local.tee 8
                      local.get 0
                      i32.const 2
                      i32.shl
                      i32.add
                      local.set 0
                      loop  ;; label = @10
                        local.get 8
                        i32.load
                        local.set 1
                        local.get 8
                        i32.const 0
                        i32.store
                        local.get 1
                        if  ;; label = @11
                          local.get 1
                          local.get 1
                          i32.load
                          i32.load offset=4
                          call_indirect (type 0)
                        end
                        local.get 8
                        i32.const 4
                        i32.add
                        local.tee 8
                        local.get 0
                        i32.lt_u
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 5
                    i32.load8_u offset=84
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 5
                    i32.load offset=76
                    call $free_if_nonzero_208
                  end
                  local.get 5
                  i32.const 144
                  i32.add
                  global.set 0
                  local.get 6
                  br 2 (;@5;)
                end
                call $fn_225
              end
              unreachable
            end
            local.set 1
            local.get 4
            i32.load offset=128
            local.tee 0
            if  ;; label = @5
              local.get 4
              i32.load offset=124
              local.tee 3
              local.get 0
              i32.const 2
              i32.shl
              i32.add
              local.set 0
              loop  ;; label = @6
                local.get 3
                i32.load
                local.set 2
                local.get 3
                i32.const 0
                i32.store
                local.get 2
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                end
                local.get 3
                i32.const 4
                i32.add
                local.tee 3
                local.get 0
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 4
            i32.load8_u offset=132
            i32.const 1
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            local.get 4
            i32.load offset=124
            call $free_if_nonzero_208
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=8
          local.get 4
          local.get 1
          i32.load
          i32.store offset=112
          local.get 2
          local.get 2
          i32.load
          i32.load offset=100
          call_indirect (type 1)
          i64.load offset=12 align=4
          local.tee 16
          i64.const 9223372002495037440
          i64.ge_u
          br_if 2 (;@1;)
          local.get 16
          i64.const 32
          i64.shr_u
          local.tee 17
          i32.wrap_i64
          local.set 1
          block  ;; label = @4
            block  ;; label = @5
              local.get 16
              i64.const 47244640256
              i64.ge_u
              if  ;; label = @6
                local.get 1
                i32.const 7
                i32.or
                local.tee 0
                i32.const 1
                i32.add
                call $allocate_or_abort_207
                local.set 3
                local.get 4
                local.get 0
                i32.const 2147483647
                i32.sub
                i32.store offset=376
                local.get 4
                local.get 3
                i32.store offset=368
                local.get 4
                local.get 1
                i32.store offset=372
                br 1 (;@5;)
              end
              local.get 4
              local.get 17
              i64.store8 offset=379
              local.get 4
              i32.const 368
              i32.add
              local.set 3
              local.get 16
              i64.const 4294967296
              i64.lt_u
              br_if 1 (;@4;)
            end
            local.get 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 16
            i32.wrap_i64
            local.get 1
            memory.copy
          end
          local.get 1
          local.get 3
          i32.add
          i32.const 0
          i32.store8
          local.get 4
          local.get 4
          i32.const 368
          i32.add
          i32.const 112657
          i32.const 18
          call $fn_260
          local.tee 0
          i32.load offset=8
          i32.store offset=264
          local.get 4
          local.get 0
          i64.load align=4
          i64.store offset=256
          local.get 0
          i64.const 0
          i64.store align=4
          local.get 0
          i32.const 0
          i32.store offset=8
          local.get 4
          local.get 4
          i32.const 256
          i32.add
          i32.const 113991
          i32.const 1
          call $fn_212
          local.tee 0
          i32.load offset=8
          i32.store offset=288
          local.get 4
          local.get 0
          i64.load align=4
          i64.store offset=280
          local.get 0
          i64.const 0
          i64.store align=4
          local.get 0
          i32.const 0
          i32.store offset=8
          local.get 4
          local.get 4
          i32.load offset=284
          local.get 4
          i32.load8_s offset=291
          local.tee 0
          local.get 0
          i32.const 0
          i32.lt_s
          local.tee 0
          select
          i32.store offset=108
          local.get 4
          local.get 4
          i32.load offset=280
          local.get 4
          i32.const 280
          i32.add
          local.get 0
          select
          i32.store offset=104
          local.get 4
          local.get 4
          i32.load offset=112
          i32.store offset=96
          local.get 4
          local.get 4
          i64.load offset=104 align=4
          i64.store offset=88
          local.get 4
          i32.const 96
          i32.add
          local.get 4
          i32.const 88
          i32.add
          call $fn_233
          local.get 4
          i32.load8_s offset=291
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 4
            i32.load offset=288
            drop
            local.get 4
            i32.load offset=280
            call $free
          end
          local.get 4
          i32.load8_s offset=267
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 4
            i32.load offset=264
            drop
            local.get 4
            i32.load offset=256
            call $free
          end
          local.get 4
          i32.load8_s offset=379
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 4
            i32.load offset=376
            drop
            local.get 4
            i32.load offset=368
            call $free
          end
          i32.const 0
          local.set 1
        end
        local.get 4
        i32.const 384
        i32.add
        global.set 0
        local.get 1
        return
      end
      unreachable
    end
    call $fn_225
    unreachable)
  ;; Function 5427
  ;; Public source: SkSL::ConstructorMatrixResize::Make(SkSL::Context const&, SkSL::Position, SkSL::Type const&, std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>) | src/sksl/ir/SkSLConstructorMatrixResize.cpp | match: exact
  (func $fn_5427 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=52
      call_indirect (type 1)
      local.get 2
      i32.load offset=12
      local.tee 3
      local.get 3
      i32.load
      i32.load offset=52
      call_indirect (type 1)
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=48
      call_indirect (type 1)
      local.get 2
      i32.load offset=12
      local.tee 3
      local.get 3
      i32.load
      i32.load offset=48
      call_indirect (type 1)
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      return
    end
    i32.const 20
    call $fn_245
    local.set 3
    local.get 0
    i32.load
    local.set 0
    local.get 3
    local.get 2
    i32.store offset=16
    local.get 3
    local.get 1
    i32.store offset=12
    local.get 3
    i32.const 32
    i32.store offset=8
    local.get 3
    local.get 0
    i32.store offset=4
    local.get 3
    i32.const 933872
    i32.store
    local.get 3)
  ;; Function 5428
  ;; Public source: SkSL::SingleArgumentConstructor::argumentSpan() | src/sksl/ir/SkSLConstructorArrayCast.cpp (shared by several files) | match: exact
  ;; Initial table slot: 2216, 2217
  (func $fn_5428 (type 2) (param i32 i32)
    local.get 0
    i32.const 1
    i32.store offset=4
    local.get 0
    local.get 1
    i32.const 16
    i32.add
    i32.store)
  ;; Function 5429
  ;; Public source: SkSL::ConstructorScalarCast::Convert(SkSL::Context const&, SkSL::Position, SkSL::Type const&, SkSL::ExpressionArray) | src/sksl/ir/SkSLConstructorScalarCast.cpp | match: exact
  (func $fn_5429 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i64 i64)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 4
    global.set 0
    local.get 2
    local.get 2
    i32.load
    i32.load offset=100
    call_indirect (type 1)
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load offset=12
          i32.const 1
          i32.ne
          if  ;; label = @4
            local.get 0
            i32.load offset=8
            local.get 4
            local.get 1
            i32.load
            i32.store offset=172
            local.get 5
            local.get 5
            i32.load
            i32.load offset=100
            call_indirect (type 1)
            i64.load offset=12 align=4
            local.tee 7
            i64.const 9223372002495037440
            i64.ge_u
            br_if 2 (;@2;)
            local.get 7
            i64.const 32
            i64.shr_u
            local.tee 8
            i32.wrap_i64
            local.set 0
            block  ;; label = @5
              block  ;; label = @6
                local.get 7
                i64.const 47244640256
                i64.ge_u
                if  ;; label = @7
                  local.get 0
                  i32.const 7
                  i32.or
                  local.tee 1
                  i32.const 1
                  i32.add
                  call $allocate_or_abort_207
                  local.set 2
                  local.get 4
                  local.get 1
                  i32.const 2147483647
                  i32.sub
                  i32.store offset=96
                  local.get 4
                  local.get 2
                  i32.store offset=88
                  local.get 4
                  local.get 0
                  i32.store offset=92
                  br 1 (;@6;)
                end
                local.get 4
                local.get 8
                i64.store8 offset=99
                local.get 4
                i32.const 88
                i32.add
                local.set 2
                local.get 7
                i64.const 4294967296
                i64.lt_u
                br_if 1 (;@5;)
              end
              local.get 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              local.get 7
              i32.wrap_i64
              local.get 0
              memory.copy
            end
            local.get 0
            local.get 2
            i32.add
            i32.const 0
            i32.store8
            local.get 4
            local.get 4
            i32.const 88
            i32.add
            i32.const 112844
            i32.const 22
            call $fn_260
            local.tee 0
            i32.load offset=8
            i32.store offset=112
            local.get 4
            local.get 0
            i64.load align=4
            i64.store offset=104
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 0
            i32.store offset=8
            local.get 4
            local.get 4
            i32.const 104
            i32.add
            i32.const 114767
            i32.const 55
            call $fn_212
            local.tee 0
            i32.load offset=8
            i32.store offset=128
            local.get 4
            local.get 0
            i64.load align=4
            i64.store offset=120
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 0
            i32.store offset=8
            local.get 4
            i32.const 76
            i32.add
            local.tee 0
            local.get 3
            i32.load offset=12
            call $fn_383
            local.get 4
            local.get 4
            i32.const 120
            i32.add
            local.get 4
            i32.load offset=76
            local.get 0
            local.get 4
            i32.load8_s offset=87
            local.tee 0
            i32.const 0
            i32.lt_s
            local.tee 1
            select
            local.get 4
            i32.load offset=80
            local.get 0
            local.get 1
            select
            call $fn_212
            local.tee 0
            i32.load offset=8
            i32.store offset=144
            local.get 4
            local.get 0
            i64.load align=4
            i64.store offset=136
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 0
            i32.store offset=8
            local.get 4
            local.get 4
            i32.const 136
            i32.add
            i32.const 111313
            i32.const 1
            call $fn_212
            local.tee 0
            i32.load offset=8
            i32.store offset=160
            local.get 4
            local.get 0
            i64.load align=4
            i64.store offset=152
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 0
            i32.store offset=8
            local.get 4
            local.get 4
            i32.load offset=156
            local.get 4
            i32.load8_s offset=163
            local.tee 0
            local.get 0
            i32.const 0
            i32.lt_s
            local.tee 0
            select
            i32.store offset=168
            local.get 4
            local.get 4
            i32.load offset=152
            local.get 4
            i32.const 152
            i32.add
            local.get 0
            select
            i32.store offset=164
            local.get 4
            local.get 4
            i32.load offset=172
            i32.store offset=44
            local.get 4
            local.get 4
            i64.load offset=164 align=4
            i64.store offset=32
            local.get 4
            i32.const 44
            i32.add
            local.get 4
            i32.const 32
            i32.add
            call $fn_233
            local.get 4
            i32.load8_s offset=163
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 4
              i32.load offset=160
              drop
              local.get 4
              i32.load offset=152
              call $free
            end
            local.get 4
            i32.load8_s offset=147
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 4
              i32.load offset=144
              drop
              local.get 4
              i32.load offset=136
              call $free
            end
            local.get 4
            i32.load8_s offset=87
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 4
              i32.load offset=84
              drop
              local.get 4
              i32.load offset=76
              call $free
            end
            local.get 4
            i32.load8_s offset=131
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 4
              i32.load offset=128
              drop
              local.get 4
              i32.load offset=120
              call $free
            end
            local.get 4
            i32.load8_s offset=115
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 4
              i32.load offset=112
              drop
              local.get 4
              i32.load offset=104
              call $free
            end
            local.get 4
            i32.load8_s offset=99
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 4
              i32.load offset=96
              drop
              local.get 4
              i32.load offset=88
              call $free
            end
            i32.const 0
            local.set 2
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=8
          i32.load
          i32.load offset=12
          local.tee 2
          local.get 2
          i32.load
          i32.load offset=92
          call_indirect (type 1)
          i32.eqz
          if  ;; label = @4
            block (result i32)  ;; label = @5
              i32.const 126303
              local.get 2
              local.get 2
              i32.load
              i32.load offset=40
              call_indirect (type 1)
              local.tee 3
              local.get 5
              local.get 3
              i32.load
              i32.load offset=28
              call_indirect (type 3)
              i32.eqz
              br_if 0 (;@5;)
              drop
              i32.const 66791
              local.get 2
              local.get 2
              i32.load
              i32.load offset=104
              call_indirect (type 1)
              br_if 0 (;@5;)
              drop
              i32.const 66810
              i32.const 126303
              local.get 2
              local.get 2
              i32.load
              i32.load offset=108
              call_indirect (type 1)
              select
            end
            local.set 3
            local.get 0
            i32.load offset=8
            local.get 4
            local.get 1
            i32.load
            i32.store offset=72
            local.get 2
            local.get 2
            i32.load
            i32.load offset=100
            call_indirect (type 1)
            i64.load offset=12 align=4
            local.tee 7
            i64.const 9223372002495037440
            i64.ge_u
            br_if 2 (;@2;)
            local.get 7
            i64.const 32
            i64.shr_u
            local.tee 8
            i32.wrap_i64
            local.set 0
            block  ;; label = @5
              block  ;; label = @6
                local.get 7
                i64.const 47244640256
                i64.ge_u
                if  ;; label = @7
                  local.get 0
                  i32.const 7
                  i32.or
                  local.tee 1
                  i32.const 1
                  i32.add
                  call $allocate_or_abort_207
                  local.set 2
                  local.get 4
                  local.get 1
                  i32.const 2147483647
                  i32.sub
                  i32.store offset=84
                  local.get 4
                  local.get 2
                  i32.store offset=76
                  local.get 4
                  local.get 0
                  i32.store offset=80
                  br 1 (;@6;)
                end
                local.get 4
                local.get 8
                i64.store8 offset=87
                local.get 4
                i32.const 76
                i32.add
                local.set 2
                local.get 7
                i64.const 4294967296
                i64.lt_u
                br_if 1 (;@5;)
              end
              local.get 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              local.get 7
              i32.wrap_i64
              local.get 0
              memory.copy
            end
            local.get 0
            local.get 2
            i32.add
            i32.const 0
            i32.store8
            local.get 4
            local.get 4
            i32.const 76
            i32.add
            i32.const 113991
            i32.const 1
            call $fn_260
            local.tee 0
            i32.load offset=8
            i32.store offset=96
            local.get 4
            local.get 0
            i64.load align=4
            i64.store offset=88
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 0
            i32.store offset=8
            local.get 4
            local.get 4
            i32.const 88
            i32.add
            i32.const 112867
            i32.const 31
            call $fn_212
            local.tee 0
            i32.load offset=8
            i32.store offset=112
            local.get 4
            local.get 0
            i64.load align=4
            i64.store offset=104
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 0
            i32.store offset=8
            local.get 5
            local.get 5
            i32.load
            i32.load offset=100
            call_indirect (type 1)
            i64.load offset=12 align=4
            local.tee 7
            i64.const 9223372002495037440
            i64.ge_u
            br_if 2 (;@2;)
            local.get 7
            i64.const 32
            i64.shr_u
            local.tee 8
            i32.wrap_i64
            local.set 0
            block  ;; label = @5
              block  ;; label = @6
                local.get 7
                i64.const 47244640256
                i64.ge_u
                if  ;; label = @7
                  local.get 0
                  i32.const 7
                  i32.or
                  local.tee 1
                  i32.const 1
                  i32.add
                  call $allocate_or_abort_207
                  local.set 2
                  local.get 4
                  local.get 1
                  i32.const 2147483647
                  i32.sub
                  i32.store offset=60
                  local.get 4
                  local.get 2
                  i32.store offset=52
                  local.get 4
                  local.get 0
                  i32.store offset=56
                  br 1 (;@6;)
                end
                local.get 4
                local.get 8
                i64.store8 offset=63
                local.get 4
                i32.const 52
                i32.add
                local.set 2
                local.get 7
                i64.const 4294967296
                i64.lt_u
                br_if 1 (;@5;)
              end
              local.get 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              local.get 7
              i32.wrap_i64
              local.get 0
              memory.copy
            end
            local.get 0
            local.get 2
            i32.add
            i32.const 0
            i32.store8
            local.get 4
            local.get 4
            i32.const 104
            i32.add
            local.get 4
            i32.load offset=52
            local.get 4
            i32.const 52
            i32.add
            local.get 4
            i32.load8_s offset=63
            local.tee 0
            i32.const 0
            i32.lt_s
            local.tee 1
            select
            local.get 4
            i32.load offset=56
            local.get 0
            local.get 1
            select
            call $fn_212
            local.tee 0
            i32.load offset=8
            i32.store offset=128
            local.get 4
            local.get 0
            i64.load align=4
            i64.store offset=120
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 0
            i32.store offset=8
            local.get 4
            local.get 4
            i32.const 120
            i32.add
            i32.const 38483
            i32.const 13
            call $fn_212
            local.tee 0
            i32.load offset=8
            i32.store offset=144
            local.get 4
            local.get 0
            i64.load align=4
            i64.store offset=136
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 0
            i32.store offset=8
            local.get 4
            local.get 4
            i32.const 136
            i32.add
            local.get 3
            local.get 3
            call $fn_218
            call $fn_212
            local.tee 0
            i32.load offset=8
            i32.store offset=160
            local.get 4
            local.get 0
            i64.load align=4
            i64.store offset=152
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 0
            i32.store offset=8
            local.get 4
            local.get 4
            i32.load offset=156
            local.get 4
            i32.load8_s offset=163
            local.tee 0
            local.get 0
            i32.const 0
            i32.lt_s
            local.tee 0
            select
            i32.store offset=68
            local.get 4
            local.get 4
            i32.load offset=152
            local.get 4
            i32.const 152
            i32.add
            local.get 0
            select
            i32.store offset=64
            local.get 4
            local.get 4
            i32.load offset=72
            i32.store offset=28
            local.get 4
            local.get 4
            i64.load offset=64 align=4
            i64.store offset=16
            local.get 4
            i32.const 28
            i32.add
            local.get 4
            i32.const 16
            i32.add
            call $fn_233
            local.get 4
            i32.load8_s offset=163
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 4
              i32.load offset=160
              drop
              local.get 4
              i32.load offset=152
              call $free
            end
            local.get 4
            i32.load8_s offset=147
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 4
              i32.load offset=144
              drop
              local.get 4
              i32.load offset=136
              call $free
            end
            local.get 4
            i32.load8_s offset=131
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 4
              i32.load offset=128
              drop
              local.get 4
              i32.load offset=120
              call $free
            end
            local.get 4
            i32.load8_s offset=63
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 4
              i32.load offset=60
              drop
              local.get 4
              i32.load offset=52
              call $free
            end
            local.get 4
            i32.load8_s offset=115
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 4
              i32.load offset=112
              drop
              local.get 4
              i32.load offset=104
              call $free
            end
            local.get 4
            i32.load8_s offset=99
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 4
              i32.load offset=96
              drop
              local.get 4
              i32.load offset=88
              call $free
            end
            local.get 4
            i32.load8_s offset=87
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 4
              i32.load offset=84
              drop
              local.get 4
              i32.load offset=76
              call $free
            end
            i32.const 0
            local.set 2
            br 1 (;@3;)
          end
          i32.const 0
          local.set 2
          local.get 3
          i32.load offset=12
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 5
          local.get 0
          local.get 3
          i32.load offset=8
          i32.load
          call $fn_3410
          br_if 0 (;@3;)
          local.get 4
          local.get 1
          i32.load
          i32.store offset=48
          local.get 3
          i32.load offset=12
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 3
          i32.load offset=8
          local.tee 1
          i32.load
          local.set 2
          local.get 1
          i32.const 0
          i32.store
          local.get 4
          local.get 4
          i32.load offset=48
          i32.store offset=12
          local.get 0
          local.get 4
          i32.const 12
          i32.add
          local.get 5
          local.get 2
          call $fn_1224
          local.set 2
        end
        local.get 4
        i32.const 176
        i32.add
        global.set 0
        local.get 2
        return
      end
      call $fn_225
    end
    unreachable)
  ;; Function 5430
  ;; Public source: SkSL::StructType::structNestingDepth() const | src/sksl/ir/SkSLType.cpp | match: likely
  ;; Initial table slot: 2407, 7033
  (func $fn_5430 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=48)
  ;; Function 5431
  ;; Initial table slot: 15
  (func $fn_5431 (type 0) (param i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      call $fn_3662
    end)
  ;; Function 5432
  ;; Public source: sk_fgetsize(_IO_FILE*) | src/ports/SkOSFile_stdio.cpp | match: exact
  (func $fn_5432 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    call $fn_2711
    local.tee 2
    i32.const 0
    i32.ge_s
    if (result i32)  ;; label = @1
      local.get 0
      i32.const 0
      i32.const 2
      call $fn_2148
      local.get 0
      call $fn_2711
      local.set 1
      local.get 0
      local.get 2
      i32.const 0
      call $fn_2148
      local.get 1
      i32.const 0
      local.get 1
      i32.const 0
      i32.gt_s
      select
    else
      i32.const 0
    end)
  ;; Function 5433
  ;; Public source: SkSL::FunctionDeclaration::~FunctionDeclaration() | match: likely
  ;; Initial table slot: 2394, 2473
  (func $fn_5433 (type 0) (param i32)
    local.get 0
    i32.load8_u offset=40
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=32
      call $free_if_nonzero_208
    end
    local.get 0
    call $fn_606)
  ;; Function 5434
  ;; Public source: SkSL::FunctionDeclaration::~FunctionDeclaration() | src/sksl/ir/SkSLFunctionDeclaration.cpp | match: exact
  ;; Initial table slot: 2393, 2472
  (func $fn_5434 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=40
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=32
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 5435
  ;; Public source: skia_private::THashTable<std::__2::basic_string_view<char, std::__2::char_traits<char>>, std::__2::basic_string_view<char, std::__2::char_traits<char>>, skia_private::THashSet<std::__2::basic_string_view<char, std::__2::char_traits<char>>, SkGoodHash>::Traits>::resize(int) | src/sksl/codegen/SkSLGLSLCodeGenerator.cpp (shared by several files) | match: exact
  (func $fn_5435 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 v128)
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=4
    local.set 12
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.load offset=8
    local.set 5
    i32.const -1
    i32.const -1
    local.get 1
    i64.extend_i32_u
    i64.const 12
    i64.mul
    local.tee 14
    i32.wrap_i64
    local.tee 2
    i32.const 4
    i32.add
    local.tee 3
    local.get 2
    local.get 3
    i32.gt_u
    select
    local.get 14
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    select
    call $allocate_or_abort_207
    local.tee 3
    local.get 1
    i32.store
    local.get 3
    i32.const 4
    i32.add
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.set 2
      local.get 1
      i32.const 12
      i32.mul
      local.tee 6
      i32.const 12
      i32.sub
      local.tee 7
      i32.const 12
      i32.div_u
      local.tee 1
      i32.const 7
      i32.and
      i32.const 7
      i32.ne
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.add
        i32.const 7
        i32.and
        local.set 1
        loop  ;; label = @3
          local.get 2
          i32.const 0
          i32.store
          local.get 2
          i32.const 12
          i32.add
          local.set 2
          local.get 8
          i32.const 1
          i32.add
          local.tee 8
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 7
      i32.const 84
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 6
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 2
        i32.const 0
        i32.store offset=84
        local.get 2
        i32.const 0
        i32.store offset=72
        local.get 2
        i32.const 0
        i32.store offset=60
        local.get 2
        i32.const 0
        i32.store offset=48
        local.get 2
        i32.const 0
        i32.store offset=36
        local.get 2
        i32.const 0
        i32.store offset=24
        local.get 2
        i32.const 0
        i32.store offset=12
        local.get 2
        i32.const 0
        i32.store
        local.get 2
        i32.const 96
        i32.add
        local.tee 2
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 3
    i32.store offset=8
    local.get 12
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 5
          local.get 13
          i32.const 12
          i32.mul
          i32.add
          local.tee 9
          i32.load
          i32.eqz
          br_if 0 (;@3;)
          local.get 9
          i64.load offset=4 align=4
          local.tee 14
          i32.wrap_i64
          local.get 14
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          i32.const 0
          call $fn_250
          local.set 1
          local.get 0
          i32.load offset=4
          local.tee 10
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 1
          local.get 1
          local.get 1
          i32.const 1
          i32.le_u
          select
          local.tee 11
          local.get 10
          i32.const 1
          i32.sub
          i32.and
          local.set 2
          local.get 9
          i64.load offset=4 align=4
          local.tee 15
          i64.const 32
          i64.shr_u
          local.tee 16
          i32.wrap_i64
          local.set 6
          local.get 0
          i32.load offset=8
          local.set 7
          local.get 15
          i32.wrap_i64
          local.set 8
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 7
            local.get 2
            i32.const 12
            i32.mul
            i32.add
            local.tee 4
            i32.load
            local.tee 3
            i32.eqz
            if  ;; label = @5
              local.get 4
              local.get 11
              i32.store
              local.get 4
              local.get 15
              i64.store offset=4 align=4
              local.get 0
              local.get 0
              i32.load
              i32.const 1
              i32.add
              i32.store
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 3
              local.get 11
              i32.ne
              br_if 0 (;@5;)
              local.get 16
              local.get 4
              i64.load offset=4 align=4
              local.tee 14
              i64.const 32
              i64.shr_u
              i64.ne
              br_if 0 (;@5;)
              local.get 8
              local.get 14
              i32.wrap_i64
              local.get 6
              call $fn_219
              br_if 0 (;@5;)
              local.get 4
              i32.const 0
              i32.store
              local.get 9
              i64.load offset=4 align=4
              local.set 14
              local.get 4
              local.get 11
              i32.store
              local.get 4
              local.get 14
              i64.store offset=4 align=4
              br 2 (;@3;)
            end
            local.get 2
            local.get 10
            i32.const 0
            local.get 2
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 2
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 13
        i32.const 1
        i32.add
        local.tee 13
        local.get 12
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 5
    if  ;; label = @1
      block  ;; label = @2
        local.get 5
        i32.const 4
        i32.sub
        local.tee 9
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 0
        i32.const 12
        i32.mul
        local.tee 0
        i32.add
        local.set 2
        local.get 0
        i32.const 12
        i32.sub
        local.tee 1
        i32.const 12
        i32.div_u
        local.set 0
        local.get 1
        i32.const 36
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const 48
          i32.sub
          local.set 10
          local.get 2
          i32.const 36
          i32.sub
          local.set 11
          local.get 2
          i32.const 24
          i32.sub
          local.set 12
          local.get 2
          i32.const 12
          i32.sub
          local.set 13
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          local.tee 6
          i32.const 1073741820
          i32.and
          local.tee 4
          i32.const -12
          i32.mul
          i32.add
          local.set 2
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 10
            local.get 1
            i32.const -12
            i32.mul
            local.tee 0
            i32.add
            local.tee 7
            local.get 0
            local.get 11
            i32.add
            local.tee 8
            local.get 0
            local.get 12
            i32.add
            local.tee 3
            local.get 0
            local.get 13
            i32.add
            local.tee 0
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 17
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 0
              i32.const 0
              i32.store
            end
            local.get 17
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 17
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 8
              i32.const 0
              i32.store
            end
            local.get 17
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 7
              i32.const 0
              i32.store
            end
            local.get 1
            i32.const 4
            i32.add
            local.tee 1
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 4
          local.get 6
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 2
          i32.const 12
          i32.sub
          local.tee 2
          i32.load
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.store
          end
          local.get 2
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 9
      call $free
    end)
  ;; Function 5436
  (func $fn_5436 (type 1) (param i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 0
    i32.store offset=12
    local.get 1
    i32.const 114
    i32.store8 offset=12
    local.get 1
    i32.const 12
    i32.add
    local.tee 2
    i32.const 1
    i32.or
    i32.const 98
    i32.store8
    local.get 0
    local.get 2
    call $fn_6017
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5437
  ;; Public source: SkSL::MatrixType::bitWidth() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2365, 2424
  (func $fn_5437 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    i32.load8_s offset=31)
  ;; Function 5438
  ;; Public source: SkSL::AliasType::isOrContainsBool() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2323, 2339
  (func $fn_5438 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=152
    call_indirect (type 1))
  ;; Function 5439
  ;; Public source: SkRegion::Spanerator::Spanerator(SkRegion const&, int, int, int) | src/core/SkRegion.cpp | match: exact
  (func $fn_5439 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 1
    i32.store8 offset=12
    block  ;; label = @1
      local.get 1
      i32.load offset=16
      local.tee 5
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      i32.load offset=4
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      i32.load offset=12
      i32.ge_s
      br_if 0 (;@1;)
      local.get 4
      local.get 1
      i32.load
      local.tee 6
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      i32.load offset=8
      local.tee 1
      i32.ge_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 5
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          local.get 0
          local.get 4
          local.get 1
          local.get 1
          local.get 4
          i32.gt_s
          select
          i32.store offset=8
          local.get 0
          local.get 3
          local.get 6
          local.get 3
          local.get 6
          i32.gt_s
          select
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 5
        i32.const 20
        i32.add
        local.set 1
        local.get 5
        i32.load offset=20
        local.get 2
        i32.le_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 2
            local.get 1
            local.get 1
            i32.load offset=4
            i32.const 3
            i32.shl
            i32.add
            i32.const 12
            i32.add
            local.tee 1
            i32.load
            i32.ge_s
            br_if 0 (;@4;)
          end
        end
        loop  ;; label = @3
          local.get 1
          i32.load offset=8
          local.get 4
          i32.ge_s
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=12
          local.get 1
          i32.const 8
          i32.add
          local.set 1
          local.get 3
          i32.le_s
          br_if 0 (;@3;)
        end
        local.get 0
        local.get 4
        i32.store offset=8
        local.get 0
        local.get 3
        i32.store offset=4
        local.get 0
        local.get 1
        i32.store
      end
      local.get 0
      i32.const 0
      i32.store8 offset=12
    end
    local.get 0)
  ;; Function 5440
  ;; Public source: SkSL::AliasType::isOrContainsAtomic() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2322, 2338
  (func $fn_5440 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=148
    call_indirect (type 1))
  ;; Function 5441
  ;; Public source: SkSL::AliasType::numberKind() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2300, 2344
  (func $fn_5441 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=32
    call_indirect (type 1))
  ;; Function 5442
  ;; Public source: SkSL::AliasType::isAllowedInES2() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2298, 2326
  (func $fn_5442 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=16
    call_indirect (type 1))
  ;; Function 5443
  ;; Public source: SkSL::RP::LValue::swizzle() | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  ;; Initial table slot: 2276, 2686
  (func $fn_5443 (type 2) (param i32 i32)
    local.get 0
    i64.const 0
    i64.store align=4)
  ;; Function 5444
  ;; Public source: SkSL::StructType::StructType(SkSL::Position, std::__2::basic_string_view<char, std::__2::char_traits<char>>, skia_private::TArray<SkSL::Field, false>, int, bool, bool) | src/sksl/ir/SkSLType.cpp | match: exact
  (func $fn_5444 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    local.get 1
    i32.load
    local.set 1
    local.get 2
    i64.load align=4
    local.set 10
    local.get 0
    i32.const 9
    i32.store8 offset=28
    local.get 0
    i64.const 356482285568
    i64.store offset=20 align=4
    local.get 0
    local.get 10
    i64.store offset=12 align=4
    local.get 0
    i32.const 10
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i64.const 0
    i64.store offset=32 align=4
    local.get 0
    i32.const 933272
    i32.store
    block  ;; label = @1
      local.get 3
      i32.load8_u offset=8
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 3
        i32.load offset=4
        local.set 1
        local.get 0
        local.get 3
        i32.load
        i32.store offset=32
        local.get 0
        local.get 1
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=40
        local.get 3
        i32.const 1
        i32.store offset=8
        local.get 3
        i32.const 0
        i32.store
        local.get 3
        i32.load offset=4
        local.set 1
        br 1 (;@1;)
      end
      local.get 3
      i32.load offset=4
      local.set 1
      local.get 7
      i64.const 59652323
      i64.store offset=24
      local.get 7
      i32.const 72
      i32.store offset=16
      local.get 7
      i32.const 8
      i32.add
      local.get 7
      i32.const 16
      i32.add
      local.get 1
      f64.const 0x1p+0 (;=1;)
      call $fn_220
      local.get 7
      i32.load offset=12
      local.set 2
      local.get 0
      local.get 7
      i32.load offset=8
      local.tee 9
      i32.store offset=32
      local.get 0
      local.get 1
      i32.store offset=36
      local.get 0
      local.get 2
      i32.const 72
      i32.div_u
      i32.const 1
      i32.shl
      i32.const 1
      i32.or
      i32.store offset=40
      local.get 3
      i32.load offset=4
      local.tee 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 2
        i32.const 72
        i32.mul
        local.tee 8
        local.get 3
        i32.load
        i32.add
        local.set 1
        local.get 8
        local.get 9
        i32.add
        local.tee 8
        local.get 1
        i32.const 68
        memory.copy
        local.get 8
        local.get 1
        i32.load offset=68
        i32.store offset=68
        local.get 1
        i32.const 0
        i32.store offset=68
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 3
        i32.load offset=4
        local.tee 1
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 1
    i32.store offset=36
    local.get 3
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 1
    i32.store8 offset=62
    local.get 0
    local.get 6
    i32.store8 offset=61
    local.get 0
    i32.const 0
    i32.store offset=57 align=1
    local.get 0
    local.get 5
    i32.store8 offset=56
    local.get 0
    i32.const 16777215
    i32.store offset=52
    local.get 0
    local.get 4
    i32.store offset=48
    local.get 0
    i32.const 0
    i32.store offset=44
    block  ;; label = @1
      local.get 0
      i32.load offset=36
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=32
      local.tee 1
      local.get 2
      i32.const 72
      i32.mul
      i32.add
      local.set 4
      loop  ;; label = @2
        i32.const 1
        local.set 2
        i32.const 1
        local.set 3
        local.get 0
        local.get 0
        i32.load8_u offset=57
        if (result i32)  ;; label = @3
          i32.const 1
        else
          local.get 1
          i32.load offset=68
          local.tee 3
          local.get 3
          i32.load
          i32.load offset=140
          call_indirect (type 1)
        end
        i32.store8 offset=57
        local.get 0
        local.get 0
        i32.load8_u offset=58
        if (result i32)  ;; label = @3
          i32.const 1
        else
          local.get 1
          i32.load offset=68
          local.tee 2
          local.get 2
          i32.load
          i32.load offset=144
          call_indirect (type 1)
        end
        i32.store8 offset=58
        i32.const 1
        local.set 2
        i32.const 1
        local.set 3
        local.get 0
        local.get 0
        i32.load8_u offset=59
        if (result i32)  ;; label = @3
          i32.const 1
        else
          local.get 1
          i32.load offset=68
          local.tee 3
          local.get 3
          i32.load
          i32.load offset=148
          call_indirect (type 1)
        end
        i32.store8 offset=59
        local.get 0
        local.get 0
        i32.load8_u offset=60
        if (result i32)  ;; label = @3
          i32.const 1
        else
          local.get 1
          i32.load offset=68
          local.tee 2
          local.get 2
          i32.load
          i32.load offset=152
          call_indirect (type 1)
        end
        i32.store8 offset=60
        i32.const 0
        local.set 2
        local.get 0
        local.get 0
        i32.load8_u offset=62
        i32.const 1
        i32.eq
        if (result i32)  ;; label = @3
          local.get 1
          i32.load offset=68
          local.tee 2
          local.get 2
          i32.load
          i32.load offset=16
          call_indirect (type 1)
        else
          i32.const 0
        end
        i32.store8 offset=62
        local.get 1
        i32.const 72
        i32.add
        local.tee 1
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 0
      i32.load offset=36
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=32
      local.tee 1
      local.get 2
      i32.const 72
      i32.mul
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 7
        local.get 1
        i32.load
        i32.store offset=16
        local.get 1
        i32.load offset=68
        local.tee 3
        local.get 7
        i32.const 16
        i32.add
        local.get 3
        i32.load
        i32.load offset=20
        call_indirect (type 3)
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 7
          i32.load offset=16
          i32.store offset=52
          br 2 (;@1;)
        end
        local.get 1
        i32.const 72
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=58
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=36
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=32
      local.tee 3
      local.set 1
      local.get 2
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.load offset=68
        local.tee 1
        local.get 1
        i32.load
        i32.load offset=64
        call_indirect (type 1)
        local.get 0
        i32.load offset=44
        i32.add
        i32.store offset=44
        local.get 3
        i32.const 72
        i32.add
        local.set 1
      end
      local.get 2
      i32.const 536870911
      i32.and
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      local.get 3
      local.get 2
      i32.const 72
      i32.mul
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.load offset=68
        local.tee 3
        local.get 3
        i32.load
        i32.load offset=64
        call_indirect (type 1)
        local.get 0
        i32.load offset=44
        i32.add
        i32.store offset=44
        local.get 0
        local.get 1
        i32.load offset=140
        local.tee 3
        local.get 3
        i32.load
        i32.load offset=64
        call_indirect (type 1)
        local.get 0
        i32.load offset=44
        i32.add
        i32.store offset=44
        local.get 1
        i32.const 144
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 7
    i32.const 32
    i32.add
    global.set 0
    local.get 0)
  ;; Function 5445
  ;; Public source: skia_private::THashTable<std::__2::basic_string_view<char, std::__2::char_traits<char>>, std::__2::basic_string_view<char, std::__2::char_traits<char>>, skia_private::THashSet<std::__2::basic_string_view<char, std::__2::char_traits<char>>, SkGoodHash>::Traits>::set(std::__2::basic_string_view<char, std::__2::char_traits<char>>) | src/sksl/codegen/SkSLGLSLCodeGenerator.cpp (shared by several files) | match: exact
  (func $fn_5445 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.const 3
    i32.mul
    local.get 0
    i32.load
    i32.const 2
    i32.shl
    i32.le_s
    if  ;; label = @1
      local.get 0
      i32.const 4
      local.get 2
      i32.const 1
      i32.shl
      local.get 2
      i32.const 0
      i32.le_s
      select
      call $fn_5435
    end
    local.get 1
    i64.load align=4
    local.tee 10
    i32.wrap_i64
    local.tee 5
    local.get 10
    i64.const 32
    i64.shr_u
    local.tee 11
    i32.wrap_i64
    local.tee 6
    i32.const 0
    call $fn_250
    local.set 1
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 1
      local.get 1
      local.get 1
      i32.const 1
      i32.le_u
      select
      local.tee 4
      local.get 3
      i32.const 1
      i32.sub
      i32.and
      local.set 1
      local.get 0
      i32.load offset=8
      local.set 7
      loop  ;; label = @2
        local.get 7
        local.get 1
        i32.const 12
        i32.mul
        i32.add
        local.tee 2
        i32.load
        local.tee 8
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 4
          i32.store
          local.get 2
          local.get 10
          i64.store offset=4 align=4
          local.get 0
          local.get 0
          i32.load
          i32.const 1
          i32.add
          i32.store
          return
        end
        block  ;; label = @3
          local.get 4
          local.get 8
          i32.ne
          br_if 0 (;@3;)
          local.get 11
          local.get 2
          i64.load offset=4 align=4
          local.tee 12
          i64.const 32
          i64.shr_u
          i64.ne
          br_if 0 (;@3;)
          local.get 5
          local.get 12
          i32.wrap_i64
          local.get 6
          call $fn_219
          br_if 0 (;@3;)
          local.get 2
          local.get 4
          i32.store
          local.get 2
          local.get 10
          i64.store offset=4 align=4
          return
        end
        local.get 1
        local.get 3
        i32.const 0
        local.get 1
        i32.const 0
        i32.le_s
        select
        i32.add
        i32.const 1
        i32.sub
        local.set 1
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 5446
  (func $fn_5446 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 v128)
    global.get 0
    i32.const 464
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 4
    i32.store8 offset=463
    i32.const 53563
    i32.const 31230
    local.get 4
    select
    local.set 17
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load offset=4
          local.tee 6
          if  ;; label = @4
            local.get 5
            i32.const 0
            i32.store offset=440
            local.get 5
            i64.const 0
            i64.store offset=432 align=4
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=8
          local.get 5
          local.get 1
          i32.load
          i32.store offset=456
          i32.const 15
          local.set 8
          i32.const 15
          i32.const 6
          local.get 4
          select
          local.set 9
          block  ;; label = @4
            local.get 4
            if  ;; label = @5
              local.get 5
              i32.const 16
              call $allocate_or_abort_207
              local.tee 6
              i32.store offset=384
              local.get 5
              i64.const -9223371968135299057
              i64.store offset=388 align=4
              br 1 (;@4;)
            end
            local.get 5
            i32.const 6
            i32.store8 offset=395
            local.get 5
            i32.const 384
            i32.add
            local.set 6
            i32.const 6
            local.set 8
          end
          local.get 9
          if  ;; label = @4
            local.get 6
            local.get 17
            local.get 9
            memory.copy
          end
          local.get 6
          local.get 8
          i32.add
          i32.const 0
          i32.store8
          local.get 5
          local.get 5
          i32.const 384
          i32.add
          i32.const 113990
          i32.const 2
          call $fn_212
          local.tee 6
          i32.load offset=8
          i32.store offset=408
          local.get 5
          local.get 6
          i64.load align=4
          i64.store offset=400
          local.get 6
          i64.const 0
          i64.store align=4
          local.get 6
          i32.const 0
          i32.store offset=8
          local.get 2
          i32.load offset=4
          local.tee 6
          i32.const 2147483640
          i32.ge_u
          br_if 2 (;@1;)
          local.get 2
          i32.load
          local.set 8
          block  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.const 11
              i32.ge_u
              if  ;; label = @6
                local.get 6
                i32.const 7
                i32.or
                local.tee 10
                i32.const 1
                i32.add
                call $allocate_or_abort_207
                local.set 9
                local.get 5
                local.get 10
                i32.const 2147483647
                i32.sub
                i32.store offset=376
                local.get 5
                local.get 9
                i32.store offset=368
                local.get 5
                local.get 6
                i32.store offset=372
                br 1 (;@5;)
              end
              local.get 5
              local.get 6
              i32.store8 offset=379
              local.get 5
              i32.const 368
              i32.add
              local.set 9
              local.get 6
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            local.get 8
            local.get 6
            memory.copy
          end
          local.get 6
          local.get 9
          i32.add
          i32.const 0
          i32.store8
          local.get 5
          local.get 5
          i32.const 400
          i32.add
          local.get 5
          i32.load offset=368
          local.get 5
          i32.const 368
          i32.add
          local.get 5
          i32.load8_s offset=379
          local.tee 6
          i32.const 0
          i32.lt_s
          local.tee 9
          select
          local.get 5
          i32.load offset=372
          local.get 6
          local.get 9
          select
          call $fn_212
          local.tee 6
          i32.load offset=8
          i32.store offset=424
          local.get 5
          local.get 6
          i64.load align=4
          i64.store offset=416
          local.get 6
          i64.const 0
          i64.store align=4
          local.get 6
          i32.const 0
          i32.store offset=8
          local.get 5
          local.get 5
          i32.const 416
          i32.add
          i32.const 64309
          i32.const 33
          call $fn_212
          local.tee 6
          i32.load offset=8
          i32.store offset=440
          local.get 5
          local.get 6
          i64.load align=4
          i64.store offset=432
          local.get 6
          i64.const 0
          i64.store align=4
          local.get 6
          i32.const 0
          i32.store offset=8
          local.get 5
          local.get 5
          i32.load offset=436
          local.get 5
          i32.load8_s offset=443
          local.tee 6
          local.get 6
          i32.const 0
          i32.lt_s
          local.tee 6
          select
          i32.store offset=452
          local.get 5
          local.get 5
          i32.load offset=432
          local.get 5
          i32.const 432
          i32.add
          local.get 6
          select
          i32.store offset=448
          local.get 5
          local.get 5
          i32.load offset=456
          i32.store offset=180
          local.get 5
          local.get 5
          i64.load offset=448 align=4
          i64.store offset=168
          local.get 5
          i32.const 180
          i32.add
          local.get 5
          i32.const 168
          i32.add
          call $fn_233
          local.get 5
          i32.load8_s offset=443
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 5
            i32.load offset=440
            drop
            local.get 5
            i32.load offset=432
            call $free
          end
          local.get 5
          i32.load8_s offset=427
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 5
            i32.load offset=424
            drop
            local.get 5
            i32.load offset=416
            call $free
          end
          local.get 5
          i32.load8_s offset=379
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 5
            i32.load offset=376
            drop
            local.get 5
            i32.load offset=368
            call $free
          end
          local.get 5
          i32.load8_s offset=411
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 5
            i32.load offset=408
            drop
            local.get 5
            i32.load offset=400
            call $free
          end
          local.get 5
          i32.load8_s offset=395
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 5
            i32.load offset=392
            drop
            local.get 5
            i32.load offset=384
            call $free
          end
          local.get 3
          i32.load offset=4
          local.set 6
          i32.const 0
          local.set 9
          local.get 5
          i32.const 0
          i32.store offset=440
          local.get 5
          i64.const 0
          i64.store offset=432 align=4
          local.get 6
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 3
        i32.load
        local.tee 8
        local.get 6
        i32.const 72
        i32.mul
        i32.add
        local.set 22
        i32.const 53560
        i32.const 31228
        local.get 4
        select
        local.set 11
        i32.const 18
        i32.const 8
        local.get 4
        select
        local.tee 10
        i32.const 7
        i32.or
        local.tee 6
        i32.const 2147483647
        i32.sub
        local.set 14
        local.get 6
        i32.const 1
        i32.add
        local.set 15
        i32.const 15
        i32.const 6
        local.get 4
        select
        local.tee 13
        i32.const 7
        i32.or
        local.tee 6
        i32.const 2147483647
        i32.sub
        local.set 20
        local.get 6
        i32.const 1
        i32.add
        local.set 21
        local.get 5
        i32.const 354
        i32.add
        local.set 9
        loop  ;; label = @3
          local.get 5
          local.get 8
          i64.load offset=60 align=4
          local.tee 24
          i64.store offset=160
          local.get 5
          i32.load offset=432
          local.set 6
          local.get 5
          local.get 24
          i64.store offset=416
          local.get 5
          i32.const 432
          i32.add
          local.get 5
          i32.const 160
          i32.add
          call $fn_5445
          block  ;; label = @4
            local.get 6
            local.get 5
            i32.load offset=432
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=8
            local.get 5
            local.get 8
            i32.load
            i32.store offset=364
            local.get 8
            i32.load offset=64
            local.tee 7
            i32.const 2147483640
            i32.ge_u
            br_if 3 (;@1;)
            local.get 8
            i32.load offset=60
            local.set 16
            block  ;; label = @5
              block  ;; label = @6
                local.get 7
                i32.const 11
                i32.ge_u
                if  ;; label = @7
                  local.get 7
                  i32.const 7
                  i32.or
                  local.tee 18
                  i32.const 1
                  i32.add
                  call $allocate_or_abort_207
                  local.set 6
                  local.get 5
                  local.get 18
                  i32.const 2147483647
                  i32.sub
                  i32.store offset=324
                  local.get 5
                  local.get 6
                  i32.store offset=316
                  local.get 5
                  local.get 7
                  i32.store offset=320
                  br 1 (;@6;)
                end
                local.get 5
                local.get 7
                i32.store8 offset=327
                local.get 5
                i32.const 316
                i32.add
                local.set 6
                local.get 7
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 7
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              local.get 16
              local.get 7
              memory.copy
            end
            local.get 6
            local.get 7
            i32.add
            i32.const 0
            i32.store8
            local.get 5
            local.get 5
            i32.const 316
            i32.add
            i32.const 113826
            i32.const 7
            call $fn_260
            local.tee 6
            i32.load offset=8
            i32.store offset=336
            local.get 5
            local.get 6
            i64.load align=4
            i64.store offset=328
            local.get 6
            i64.const 0
            i64.store align=4
            local.get 6
            i32.const 0
            i32.store offset=8
            local.get 5
            local.get 5
            i32.const 328
            i32.add
            i32.const 114732
            i32.const 34
            call $fn_212
            local.tee 6
            i32.load offset=8
            i32.store offset=352
            local.get 5
            local.get 6
            i64.load align=4
            i64.store offset=344
            local.get 6
            i64.const 0
            i64.store align=4
            local.get 6
            i32.const 0
            i32.store offset=8
            block (result i32)  ;; label = @5
              local.get 4
              if  ;; label = @6
                local.get 21
                call $allocate_or_abort_207
                local.set 7
                local.get 5
                local.get 20
                i32.store offset=312
                local.get 5
                local.get 7
                i32.store offset=304
                local.get 5
                i32.const 15
                i32.store offset=308
                i32.const 15
                br 1 (;@5;)
              end
              local.get 5
              local.get 13
              i32.store8 offset=315
              local.get 5
              i32.const 304
              i32.add
              local.set 7
              i32.const 6
            end
            local.get 13
            if  ;; label = @5
              local.get 7
              local.get 17
              local.get 13
              memory.copy
            end
            local.get 7
            i32.add
            i32.const 0
            i32.store8
            local.get 5
            local.get 5
            i32.const 344
            i32.add
            local.get 5
            i32.load offset=304
            local.get 5
            i32.const 304
            i32.add
            local.get 5
            i32.load8_s offset=315
            local.tee 6
            i32.const 0
            i32.lt_s
            local.tee 7
            select
            local.get 5
            i32.load offset=308
            local.get 6
            local.get 7
            select
            call $fn_212
            local.tee 6
            i32.load offset=8
            i32.store offset=376
            local.get 5
            local.get 6
            i64.load align=4
            i64.store offset=368
            local.get 6
            i64.const 0
            i64.store align=4
            local.get 6
            i32.const 0
            i32.store offset=8
            local.get 5
            local.get 5
            i32.const 368
            i32.add
            i32.const 112637
            i32.const 3
            call $fn_212
            local.tee 6
            i32.load offset=8
            i32.store offset=392
            local.get 5
            local.get 6
            i64.load align=4
            i64.store offset=384
            local.get 6
            i64.const 0
            i64.store align=4
            local.get 6
            i32.const 0
            i32.store offset=8
            local.get 2
            i32.load offset=4
            local.tee 7
            i32.const 2147483640
            i32.ge_u
            br_if 3 (;@1;)
            local.get 2
            i32.load
            local.set 16
            block  ;; label = @5
              block  ;; label = @6
                local.get 7
                i32.const 11
                i32.ge_u
                if  ;; label = @7
                  local.get 7
                  i32.const 7
                  i32.or
                  local.tee 18
                  i32.const 1
                  i32.add
                  call $allocate_or_abort_207
                  local.set 6
                  local.get 5
                  local.get 18
                  i32.const 2147483647
                  i32.sub
                  i32.store offset=300
                  local.get 5
                  local.get 6
                  i32.store offset=292
                  local.get 5
                  local.get 7
                  i32.store offset=296
                  br 1 (;@6;)
                end
                local.get 5
                local.get 7
                i32.store8 offset=303
                local.get 5
                i32.const 292
                i32.add
                local.set 6
                local.get 7
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 7
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              local.get 16
              local.get 7
              memory.copy
            end
            local.get 6
            local.get 7
            i32.add
            i32.const 0
            i32.store8
            local.get 5
            local.get 5
            i32.const 384
            i32.add
            local.get 5
            i32.load offset=292
            local.get 5
            i32.const 292
            i32.add
            local.get 5
            i32.load8_s offset=303
            local.tee 6
            i32.const 0
            i32.lt_s
            local.tee 7
            select
            local.get 5
            i32.load offset=296
            local.get 6
            local.get 7
            select
            call $fn_212
            local.tee 6
            i32.load offset=8
            i32.store offset=408
            local.get 5
            local.get 6
            i64.load align=4
            i64.store offset=400
            local.get 6
            i64.const 0
            i64.store align=4
            local.get 6
            i32.const 0
            i32.store offset=8
            local.get 5
            local.get 5
            i32.const 400
            i32.add
            i32.const 111275
            i32.const 2
            call $fn_212
            local.tee 6
            i32.load offset=8
            i32.store offset=424
            local.get 5
            local.get 6
            i64.load align=4
            i64.store offset=416
            local.get 6
            i64.const 0
            i64.store align=4
            local.get 6
            i32.const 0
            i32.store offset=8
            local.get 5
            local.get 5
            i32.load offset=420
            local.get 5
            i32.load8_s offset=427
            local.tee 6
            local.get 6
            i32.const 0
            i32.lt_s
            local.tee 6
            select
            i32.store offset=360
            local.get 5
            local.get 5
            i32.load offset=416
            local.get 5
            i32.const 416
            i32.add
            local.get 6
            select
            i32.store offset=356
            local.get 5
            local.get 5
            i32.load offset=364
            i32.store offset=156
            local.get 5
            local.get 5
            i64.load offset=356 align=4
            i64.store offset=144
            local.get 5
            i32.const 156
            i32.add
            local.get 5
            i32.const 144
            i32.add
            call $fn_233
            local.get 5
            i32.load8_s offset=427
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 5
              i32.load offset=424
              drop
              local.get 5
              i32.load offset=416
              call $free
            end
            local.get 5
            i32.load8_s offset=411
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 5
              i32.load offset=408
              drop
              local.get 5
              i32.load offset=400
              call $free
            end
            local.get 5
            i32.load8_s offset=303
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 5
              i32.load offset=300
              drop
              local.get 5
              i32.load offset=292
              call $free
            end
            local.get 5
            i32.load8_s offset=395
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 5
              i32.load offset=392
              drop
              local.get 5
              i32.load offset=384
              call $free
            end
            local.get 5
            i32.load8_s offset=379
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 5
              i32.load offset=376
              drop
              local.get 5
              i32.load offset=368
              call $free
            end
            local.get 5
            i32.load8_s offset=315
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 5
              i32.load offset=312
              drop
              local.get 5
              i32.load offset=304
              call $free
            end
            local.get 5
            i32.load8_s offset=355
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 5
              i32.load offset=352
              drop
              local.get 5
              i32.load offset=344
              call $free
            end
            local.get 5
            i32.load8_s offset=339
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 5
              i32.load offset=336
              drop
              local.get 5
              i32.load offset=328
              call $free
            end
            local.get 5
            i32.load8_s offset=327
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
            local.get 5
            i32.load offset=324
            drop
            local.get 5
            i32.load offset=316
            call $free
          end
          block  ;; label = @4
            local.get 8
            i32.load offset=56
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.const 416
            i32.add
            local.get 8
            i32.const 56
            i32.add
            call $fn_1533
            local.get 0
            i32.load offset=8
            local.get 5
            local.get 8
            i32.load
            i32.store offset=288
            local.get 5
            i32.load offset=420
            local.get 5
            i32.load8_s offset=427
            local.tee 6
            local.get 6
            i32.const 0
            i32.lt_s
            local.tee 18
            select
            local.tee 7
            i32.const 10
            i32.add
            local.tee 6
            i32.const 2147483640
            i32.ge_u
            br_if 3 (;@1;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.const 11
                i32.ge_u
                if  ;; label = @7
                  local.get 6
                  i32.const 7
                  i32.or
                  local.tee 23
                  i32.const 1
                  i32.add
                  call $allocate_or_abort_207
                  local.set 12
                  local.get 5
                  local.get 6
                  i32.store offset=348
                  local.get 5
                  local.get 12
                  i32.store offset=344
                  local.get 5
                  local.get 23
                  i32.const 2147483647
                  i32.sub
                  i32.store offset=352
                  local.get 12
                  i32.const 112841
                  i32.load16_u align=1
                  i32.store16 offset=8 align=1
                  local.get 12
                  i32.const 112833
                  i64.load align=1
                  i64.store align=1
                  local.get 12
                  i32.const 10
                  i32.add
                  local.set 6
                  br 1 (;@6;)
                end
                local.get 5
                i32.const 0
                i32.store offset=352
                local.get 5
                i32.const 112841
                i32.load16_u align=1
                i32.store16 offset=352
                local.get 5
                local.get 6
                i32.store8 offset=355
                local.get 5
                i32.const 112833
                i64.load align=1
                i64.store offset=344
                local.get 9
                local.set 6
                local.get 7
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 7
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              local.get 5
              i32.load offset=416
              local.get 5
              i32.const 416
              i32.add
              local.get 18
              select
              local.get 7
              memory.copy
            end
            local.get 6
            local.get 7
            i32.add
            i32.const 0
            i32.store8
            local.get 5
            local.get 5
            i32.const 344
            i32.add
            i32.const 114445
            i32.const 22
            call $fn_212
            local.tee 6
            i32.load offset=8
            i32.store offset=376
            local.get 5
            local.get 6
            i64.load align=4
            i64.store offset=368
            local.get 6
            i64.const 0
            i64.store align=4
            local.get 6
            i32.const 0
            i32.store offset=8
            block (result i32)  ;; label = @5
              local.get 4
              if  ;; label = @6
                local.get 15
                call $allocate_or_abort_207
                local.set 7
                local.get 5
                local.get 14
                i32.store offset=336
                local.get 5
                local.get 7
                i32.store offset=328
                local.get 5
                i32.const 18
                i32.store offset=332
                i32.const 18
                br 1 (;@5;)
              end
              local.get 5
              local.get 10
              i32.store8 offset=339
              local.get 5
              i32.const 328
              i32.add
              local.set 7
              i32.const 8
            end
            local.get 10
            if  ;; label = @5
              local.get 7
              local.get 11
              local.get 10
              memory.copy
            end
            local.get 7
            i32.add
            i32.const 0
            i32.store8
            local.get 5
            local.get 5
            i32.const 368
            i32.add
            local.get 5
            i32.load offset=328
            local.get 5
            i32.const 328
            i32.add
            local.get 5
            i32.load8_s offset=339
            local.tee 6
            i32.const 0
            i32.lt_s
            local.tee 7
            select
            local.get 5
            i32.load offset=332
            local.get 6
            local.get 7
            select
            call $fn_212
            local.tee 6
            i32.load offset=8
            i32.store offset=392
            local.get 5
            local.get 6
            i64.load align=4
            i64.store offset=384
            local.get 6
            i64.const 0
            i64.store align=4
            local.get 6
            i32.const 0
            i32.store offset=8
            local.get 5
            local.get 5
            i32.const 384
            i32.add
            i32.const 64336
            i32.const 6
            call $fn_212
            local.tee 6
            i32.load offset=8
            i32.store offset=408
            local.get 5
            local.get 6
            i64.load align=4
            i64.store offset=400
            local.get 6
            i64.const 0
            i64.store align=4
            local.get 6
            i32.const 0
            i32.store offset=8
            local.get 5
            local.get 5
            i32.load offset=404
            local.get 5
            i32.load8_s offset=411
            local.tee 6
            local.get 6
            i32.const 0
            i32.lt_s
            local.tee 6
            select
            i32.store offset=284
            local.get 5
            local.get 5
            i32.load offset=400
            local.get 5
            i32.const 400
            i32.add
            local.get 6
            select
            i32.store offset=280
            local.get 5
            local.get 5
            i32.load offset=288
            i32.store offset=140
            local.get 5
            local.get 5
            i64.load offset=280 align=4
            i64.store offset=128
            local.get 5
            i32.const 140
            i32.add
            local.get 5
            i32.const 128
            i32.add
            call $fn_233
            local.get 5
            i32.load8_s offset=411
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 5
              i32.load offset=408
              drop
              local.get 5
              i32.load offset=400
              call $free
            end
            local.get 5
            i32.load8_s offset=395
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 5
              i32.load offset=392
              drop
              local.get 5
              i32.load offset=384
              call $free
            end
            local.get 5
            i32.load8_s offset=339
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 5
              i32.load offset=336
              drop
              local.get 5
              i32.load offset=328
              call $free
            end
            local.get 5
            i32.load8_s offset=379
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 5
              i32.load offset=376
              drop
              local.get 5
              i32.load offset=368
              call $free
            end
            local.get 5
            i32.load8_s offset=355
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 5
              i32.load offset=352
              drop
              local.get 5
              i32.load offset=344
              call $free
            end
            local.get 5
            i32.load8_s offset=427
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
            local.get 5
            i32.load offset=424
            drop
            local.get 5
            i32.load offset=416
            call $free
          end
          block  ;; label = @4
            local.get 8
            i32.load offset=4
            local.tee 6
            i32.const 64
            i32.and
            if (result i32)  ;; label = @5
              local.get 0
              i32.load offset=8
              local.get 5
              local.get 8
              i32.load
              i32.store offset=276
              block (result i32)  ;; label = @6
                local.get 4
                if  ;; label = @7
                  local.get 15
                  call $allocate_or_abort_207
                  local.set 7
                  local.get 5
                  local.get 14
                  i32.store offset=392
                  local.get 5
                  local.get 7
                  i32.store offset=384
                  local.get 5
                  i32.const 18
                  i32.store offset=388
                  i32.const 18
                  br 1 (;@6;)
                end
                local.get 5
                local.get 10
                i32.store8 offset=395
                local.get 5
                i32.const 384
                i32.add
                local.set 7
                i32.const 8
              end
              local.get 10
              if  ;; label = @6
                local.get 7
                local.get 11
                local.get 10
                memory.copy
              end
              local.get 7
              i32.add
              i32.const 0
              i32.store8
              local.get 5
              local.get 5
              i32.const 384
              i32.add
              i32.const 114420
              i32.const 47
              call $fn_260
              local.tee 6
              i32.load offset=8
              i32.store offset=408
              local.get 5
              local.get 6
              i64.load align=4
              i64.store offset=400
              local.get 6
              i64.const 0
              i64.store align=4
              local.get 6
              i32.const 0
              i32.store offset=8
              local.get 5
              local.get 5
              i32.const 400
              i32.add
              i32.const 64336
              i32.const 6
              call $fn_212
              local.tee 6
              i32.load offset=8
              i32.store offset=424
              local.get 5
              local.get 6
              i64.load align=4
              i64.store offset=416
              local.get 6
              i64.const 0
              i64.store align=4
              local.get 6
              i32.const 0
              i32.store offset=8
              local.get 5
              local.get 5
              i32.load offset=420
              local.get 5
              i32.load8_s offset=427
              local.tee 6
              local.get 6
              i32.const 0
              i32.lt_s
              local.tee 6
              select
              i32.store offset=272
              local.get 5
              local.get 5
              i32.load offset=416
              local.get 5
              i32.const 416
              i32.add
              local.get 6
              select
              i32.store offset=268
              local.get 5
              local.get 5
              i32.load offset=276
              i32.store offset=124
              local.get 5
              local.get 5
              i64.load offset=268 align=4
              i64.store offset=112
              local.get 5
              i32.const 124
              i32.add
              local.get 5
              i32.const 112
              i32.add
              call $fn_233
              local.get 5
              i32.load8_s offset=427
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 5
                i32.load offset=424
                drop
                local.get 5
                i32.load offset=416
                call $free
              end
              local.get 5
              i32.load8_s offset=411
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 5
                i32.load offset=408
                drop
                local.get 5
                i32.load offset=400
                call $free
              end
              local.get 5
              i32.load8_s offset=395
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 5
                i32.load offset=392
                drop
                local.get 5
                i32.load offset=384
                call $free
              end
              local.get 8
              i32.load offset=4
            else
              local.get 6
            end
            i32.const 1024
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=8
            local.get 5
            local.get 8
            i32.load
            i32.store offset=264
            block (result i32)  ;; label = @5
              local.get 4
              if  ;; label = @6
                local.get 15
                call $allocate_or_abort_207
                local.set 7
                local.get 5
                local.get 14
                i32.store offset=392
                local.get 5
                local.get 7
                i32.store offset=384
                local.get 5
                i32.const 18
                i32.store offset=388
                i32.const 18
                br 1 (;@5;)
              end
              local.get 5
              local.get 10
              i32.store8 offset=395
              local.get 5
              i32.const 384
              i32.add
              local.set 7
              i32.const 8
            end
            local.get 10
            if  ;; label = @5
              local.get 7
              local.get 11
              local.get 10
              memory.copy
            end
            local.get 7
            i32.add
            i32.const 0
            i32.store8
            local.get 5
            local.get 5
            i32.const 384
            i32.add
            i32.const 114376
            i32.const 43
            call $fn_260
            local.tee 6
            i32.load offset=8
            i32.store offset=408
            local.get 5
            local.get 6
            i64.load align=4
            i64.store offset=400
            local.get 6
            i64.const 0
            i64.store align=4
            local.get 6
            i32.const 0
            i32.store offset=8
            local.get 5
            local.get 5
            i32.const 400
            i32.add
            i32.const 64336
            i32.const 6
            call $fn_212
            local.tee 6
            i32.load offset=8
            i32.store offset=424
            local.get 5
            local.get 6
            i64.load align=4
            i64.store offset=416
            local.get 6
            i64.const 0
            i64.store align=4
            local.get 6
            i32.const 0
            i32.store offset=8
            local.get 5
            local.get 5
            i32.load offset=420
            local.get 5
            i32.load8_s offset=427
            local.tee 6
            local.get 6
            i32.const 0
            i32.lt_s
            local.tee 6
            select
            i32.store offset=260
            local.get 5
            local.get 5
            i32.load offset=416
            local.get 5
            i32.const 416
            i32.add
            local.get 6
            select
            i32.store offset=256
            local.get 5
            local.get 5
            i32.load offset=264
            i32.store offset=108
            local.get 5
            local.get 5
            i64.load offset=256 align=4
            i64.store offset=96
            local.get 5
            i32.const 108
            i32.add
            local.get 5
            i32.const 96
            i32.add
            call $fn_233
            local.get 5
            i32.load8_s offset=427
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 5
              i32.load offset=424
              drop
              local.get 5
              i32.load offset=416
              call $free
            end
            local.get 5
            i32.load8_s offset=411
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 5
              i32.load offset=408
              drop
              local.get 5
              i32.load offset=400
              call $free
            end
            local.get 5
            i32.load8_s offset=395
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
            local.get 5
            i32.load offset=392
            drop
            local.get 5
            i32.load offset=384
            call $free
          end
          block  ;; label = @4
            local.get 8
            i32.load offset=68
            local.tee 7
            i32.load8_u offset=28
            local.tee 6
            i32.const 12
            i32.eq
            if (result i32)  ;; label = @5
              local.get 0
              i32.load offset=8
              local.get 5
              local.get 8
              i32.load
              i32.store offset=252
              block (result i32)  ;; label = @6
                local.get 4
                if  ;; label = @7
                  local.get 15
                  call $allocate_or_abort_207
                  local.set 7
                  local.get 5
                  local.get 14
                  i32.store offset=408
                  local.get 5
                  local.get 7
                  i32.store offset=400
                  local.get 5
                  i32.const 18
                  i32.store offset=404
                  i32.const 18
                  br 1 (;@6;)
                end
                local.get 5
                local.get 10
                i32.store8 offset=411
                local.get 5
                i32.const 400
                i32.add
                local.set 7
                i32.const 8
              end
              local.get 10
              if  ;; label = @6
                local.get 7
                local.get 11
                local.get 10
                memory.copy
              end
              local.get 7
              i32.add
              i32.const 0
              i32.store8
              local.get 5
              local.get 5
              i32.const 400
              i32.add
              i32.const 114468
              i32.const 32
              call $fn_260
              local.tee 6
              i32.load offset=8
              i32.store offset=424
              local.get 5
              local.get 6
              i64.load align=4
              i64.store offset=416
              local.get 6
              i64.const 0
              i64.store align=4
              local.get 6
              i32.const 0
              i32.store offset=8
              local.get 5
              local.get 5
              i32.load offset=420
              local.get 5
              i32.load8_s offset=427
              local.tee 6
              local.get 6
              i32.const 0
              i32.lt_s
              local.tee 6
              select
              i32.store offset=248
              local.get 5
              local.get 5
              i32.load offset=416
              local.get 5
              i32.const 416
              i32.add
              local.get 6
              select
              i32.store offset=244
              local.get 5
              local.get 5
              i32.load offset=252
              i32.store offset=92
              local.get 5
              local.get 5
              i64.load offset=244 align=4
              i64.store offset=80
              local.get 5
              i32.const 92
              i32.add
              local.get 5
              i32.const 80
              i32.add
              call $fn_233
              local.get 5
              i32.load8_s offset=427
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 5
                i32.load offset=424
                drop
                local.get 5
                i32.load offset=416
                call $free
              end
              local.get 5
              i32.load8_s offset=411
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 5
                i32.load offset=408
                drop
                local.get 5
                i32.load offset=400
                call $free
              end
              local.get 8
              i32.load offset=68
              local.tee 7
              i32.load8_u offset=28
            else
              local.get 6
            end
            i32.const 255
            i32.and
            local.tee 6
            i32.const 15
            i32.gt_u
            br_if 0 (;@4;)
            i32.const 1
            local.get 6
            i32.shl
            i32.const 58560
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=8
            local.get 5
            local.get 8
            i32.load
            i32.store offset=240
            local.get 7
            local.get 7
            i32.load
            i32.load offset=100
            call_indirect (type 1)
            i64.load offset=12 align=4
            local.tee 24
            i64.const 9223372002495037440
            i64.ge_u
            br_if 3 (;@1;)
            local.get 24
            i64.const 32
            i64.shr_u
            local.tee 25
            i32.wrap_i64
            local.set 7
            block  ;; label = @5
              block  ;; label = @6
                local.get 24
                i64.const 47244640256
                i64.ge_u
                if  ;; label = @7
                  local.get 7
                  i32.const 7
                  i32.or
                  local.tee 16
                  i32.const 1
                  i32.add
                  call $allocate_or_abort_207
                  local.set 6
                  local.get 5
                  local.get 16
                  i32.const 2147483647
                  i32.sub
                  i32.store offset=376
                  local.get 5
                  local.get 6
                  i32.store offset=368
                  local.get 5
                  local.get 7
                  i32.store offset=372
                  br 1 (;@6;)
                end
                local.get 5
                local.get 25
                i64.store8 offset=379
                local.get 5
                i32.const 368
                i32.add
                local.set 6
                local.get 24
                i64.const 4294967296
                i64.lt_u
                br_if 1 (;@5;)
              end
              local.get 7
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              local.get 24
              i32.wrap_i64
              local.get 7
              memory.copy
            end
            local.get 6
            local.get 7
            i32.add
            i32.const 0
            i32.store8
            local.get 5
            local.get 5
            i32.const 368
            i32.add
            i32.const 113487
            i32.const 13
            call $fn_260
            local.tee 6
            i32.load offset=8
            i32.store offset=392
            local.get 5
            local.get 6
            i64.load align=4
            i64.store offset=384
            local.get 6
            i64.const 0
            i64.store align=4
            local.get 6
            i32.const 0
            i32.store offset=8
            local.get 5
            local.get 5
            i32.const 384
            i32.add
            i32.const 114478
            i32.const 22
            call $fn_212
            local.tee 6
            i32.load offset=8
            i32.store offset=408
            local.get 5
            local.get 6
            i64.load align=4
            i64.store offset=400
            local.get 6
            i64.const 0
            i64.store align=4
            local.get 6
            i32.const 0
            i32.store offset=8
            block (result i32)  ;; label = @5
              local.get 4
              if  ;; label = @6
                local.get 15
                call $allocate_or_abort_207
                local.set 7
                local.get 5
                local.get 14
                i32.store offset=352
                local.get 5
                local.get 7
                i32.store offset=344
                local.get 5
                i32.const 18
                i32.store offset=348
                i32.const 18
                br 1 (;@5;)
              end
              local.get 5
              local.get 10
              i32.store8 offset=355
              local.get 5
              i32.const 344
              i32.add
              local.set 7
              i32.const 8
            end
            local.get 10
            if  ;; label = @5
              local.get 7
              local.get 11
              local.get 10
              memory.copy
            end
            local.get 7
            i32.add
            i32.const 0
            i32.store8
            local.get 5
            local.get 5
            i32.const 400
            i32.add
            local.get 5
            i32.load offset=344
            local.get 5
            i32.const 344
            i32.add
            local.get 5
            i32.load8_s offset=355
            local.tee 6
            i32.const 0
            i32.lt_s
            local.tee 7
            select
            local.get 5
            i32.load offset=348
            local.get 6
            local.get 7
            select
            call $fn_212
            local.tee 6
            i32.load offset=8
            i32.store offset=424
            local.get 5
            local.get 6
            i64.load align=4
            i64.store offset=416
            local.get 6
            i64.const 0
            i64.store align=4
            local.get 6
            i32.const 0
            i32.store offset=8
            local.get 5
            local.get 5
            i32.load offset=420
            local.get 5
            i32.load8_s offset=427
            local.tee 6
            local.get 6
            i32.const 0
            i32.lt_s
            local.tee 6
            select
            i32.store offset=236
            local.get 5
            local.get 5
            i32.load offset=416
            local.get 5
            i32.const 416
            i32.add
            local.get 6
            select
            i32.store offset=232
            local.get 5
            local.get 5
            i32.load offset=240
            i32.store offset=76
            local.get 5
            local.get 5
            i64.load offset=232 align=4
            i64.store offset=64
            local.get 5
            i32.const 76
            i32.add
            local.get 5
            i32.const -64
            i32.sub
            call $fn_233
            local.get 5
            i32.load8_s offset=427
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 5
              i32.load offset=424
              drop
              local.get 5
              i32.load offset=416
              call $free
            end
            local.get 5
            i32.load8_s offset=355
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 5
              i32.load offset=352
              drop
              local.get 5
              i32.load offset=344
              call $free
            end
            local.get 5
            i32.load8_s offset=411
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 5
              i32.load offset=408
              drop
              local.get 5
              i32.load offset=400
              call $free
            end
            local.get 5
            i32.load8_s offset=395
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 5
              i32.load offset=392
              drop
              local.get 5
              i32.load offset=384
              call $free
            end
            local.get 5
            i32.load8_s offset=379
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
            local.get 5
            i32.load offset=376
            drop
            local.get 5
            i32.load offset=368
            call $free
          end
          block  ;; label = @4
            local.get 5
            i32.load8_u offset=463
            local.tee 7
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 8
            i32.load offset=68
            local.tee 6
            local.get 6
            i32.load
            i32.load offset=152
            call_indirect (type 1)
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=8
            local.get 8
            i32.load
            local.set 6
            local.get 5
            i32.const 50
            i32.store offset=224
            local.get 5
            i32.const 53528
            i32.store offset=220
            local.get 5
            local.get 6
            i32.store offset=228
            local.get 5
            local.get 6
            i32.store offset=60
            local.get 5
            local.get 5
            i64.load offset=220 align=4
            i64.store offset=48
            local.get 5
            i32.const 60
            i32.add
            local.get 5
            i32.const 48
            i32.add
            call $fn_233
          end
          block  ;; label = @4
            local.get 8
            i32.load offset=68
            local.tee 6
            local.get 6
            i32.load
            i32.load offset=144
            call_indirect (type 1)
            if  ;; label = @5
              local.get 7
              br_if 1 (;@4;)
              local.get 0
              i32.load offset=8
              local.get 8
              i32.load
              local.set 6
              local.get 5
              i32.const 37
              i32.store offset=212
              local.get 5
              i32.const 59510
              i32.store offset=208
              local.get 5
              local.get 6
              i32.store offset=216
              local.get 5
              local.get 6
              i32.store offset=28
              local.get 5
              local.get 5
              i64.load offset=208 align=4
              i64.store offset=16
              local.get 5
              i32.const 28
              i32.add
              local.get 5
              i32.const 16
              i32.add
              call $fn_233
              br 1 (;@4;)
            end
            local.get 19
            i32.const 99999
            i32.gt_u
            br_if 0 (;@4;)
            i32.const -1
            local.get 8
            i32.load offset=68
            local.tee 6
            local.get 6
            i32.load
            i32.load offset=64
            call_indirect (type 1)
            local.get 19
            i32.add
            local.tee 6
            local.get 6
            local.get 19
            i32.lt_u
            select
            local.tee 19
            i32.const 100000
            i32.lt_u
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=8
            local.get 5
            local.get 1
            i32.load
            i32.store offset=204
            block (result i32)  ;; label = @5
              local.get 4
              if  ;; label = @6
                local.get 21
                call $allocate_or_abort_207
                local.set 7
                local.get 5
                local.get 20
                i32.store offset=408
                local.get 5
                local.get 7
                i32.store offset=400
                local.get 5
                i32.const 15
                i32.store offset=404
                i32.const 15
                br 1 (;@5;)
              end
              local.get 5
              local.get 13
              i32.store8 offset=411
              local.get 5
              i32.const 400
              i32.add
              local.set 7
              i32.const 6
            end
            local.get 13
            if  ;; label = @5
              local.get 7
              local.get 17
              local.get 13
              memory.copy
            end
            local.get 7
            i32.add
            i32.const 0
            i32.store8
            local.get 5
            local.get 5
            i32.const 400
            i32.add
            i32.const 61495
            i32.const 13
            call $fn_212
            local.tee 6
            i32.load offset=8
            i32.store offset=424
            local.get 5
            local.get 6
            i64.load align=4
            i64.store offset=416
            local.get 6
            i64.const 0
            i64.store align=4
            local.get 6
            i32.const 0
            i32.store offset=8
            local.get 5
            local.get 5
            i32.load offset=420
            local.get 5
            i32.load8_s offset=427
            local.tee 6
            local.get 6
            i32.const 0
            i32.lt_s
            local.tee 6
            select
            i32.store offset=200
            local.get 5
            local.get 5
            i32.load offset=416
            local.get 5
            i32.const 416
            i32.add
            local.get 6
            select
            i32.store offset=196
            local.get 5
            local.get 5
            i32.load offset=204
            i32.store offset=44
            local.get 5
            local.get 5
            i64.load offset=196 align=4
            i64.store offset=32
            local.get 5
            i32.const 44
            i32.add
            local.get 5
            i32.const 32
            i32.add
            call $fn_233
            local.get 5
            i32.load8_s offset=427
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 5
              i32.load offset=424
              drop
              local.get 5
              i32.load offset=416
              call $free
            end
            local.get 5
            i32.load8_s offset=411
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
            local.get 5
            i32.load offset=408
            drop
            local.get 5
            i32.load offset=400
            call $free
          end
          local.get 8
          i32.const 72
          i32.add
          local.tee 8
          local.get 22
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        i32.load offset=4
        local.tee 6
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 9
          br 1 (;@2;)
        end
        local.get 3
        i32.load
        local.set 8
        local.get 6
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 6
        i32.const 1
        i32.add
        local.tee 9
        i32.const 3
        i32.and
        local.set 10
        i32.const 0
        local.set 7
        block  ;; label = @3
          local.get 6
          i32.const 3
          i32.lt_u
          if  ;; label = @4
            i32.const 0
            local.set 9
            br 1 (;@3;)
          end
          local.get 9
          i32.const 1073741820
          i32.and
          local.set 13
          i32.const 0
          local.set 9
          i32.const 0
          local.set 6
          loop  ;; label = @4
            local.get 9
            local.get 8
            i32.load offset=68
            local.tee 11
            local.get 11
            i32.load
            i32.load offset=156
            call_indirect (type 1)
            local.tee 11
            local.get 9
            local.get 11
            i32.gt_s
            select
            local.tee 9
            local.get 8
            i32.load offset=140
            local.tee 11
            local.get 11
            i32.load
            i32.load offset=156
            call_indirect (type 1)
            local.tee 11
            local.get 9
            local.get 11
            i32.gt_s
            select
            local.tee 9
            local.get 8
            i32.load offset=212
            local.tee 11
            local.get 11
            i32.load
            i32.load offset=156
            call_indirect (type 1)
            local.tee 11
            local.get 9
            local.get 11
            i32.gt_s
            select
            local.tee 9
            local.get 8
            i32.load offset=284
            local.tee 11
            local.get 11
            i32.load
            i32.load offset=156
            call_indirect (type 1)
            local.tee 11
            local.get 9
            local.get 11
            i32.gt_s
            select
            local.set 9
            local.get 8
            i32.const 288
            i32.add
            local.set 8
            local.get 6
            i32.const 4
            i32.add
            local.tee 6
            local.get 13
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 10
        if  ;; label = @3
          loop  ;; label = @4
            local.get 9
            local.get 8
            i32.load offset=68
            local.tee 6
            local.get 6
            i32.load
            i32.load offset=156
            call_indirect (type 1)
            local.tee 6
            local.get 6
            local.get 9
            i32.lt_s
            select
            local.set 9
            local.get 8
            i32.const 72
            i32.add
            local.set 8
            local.get 7
            i32.const 1
            i32.add
            local.tee 7
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 9
        i32.const 7
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        local.get 5
        local.get 1
        i32.load
        i32.store offset=192
        i32.const 15
        local.set 8
        i32.const 15
        i32.const 6
        local.get 4
        select
        local.set 6
        block  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 5
            i32.const 16
            call $allocate_or_abort_207
            local.tee 4
            i32.store offset=368
            local.get 5
            i64.const -9223371968135299057
            i64.store offset=372 align=4
            br 1 (;@3;)
          end
          local.get 5
          i32.const 6
          i32.store8 offset=379
          local.get 5
          i32.const 368
          i32.add
          local.set 4
          i32.const 6
          local.set 8
        end
        local.get 6
        if  ;; label = @3
          local.get 4
          local.get 17
          local.get 6
          memory.copy
        end
        local.get 4
        local.get 8
        i32.add
        i32.const 0
        i32.store8
        local.get 5
        local.get 5
        i32.const 368
        i32.add
        i32.const 113990
        i32.const 2
        call $fn_212
        local.tee 4
        i32.load offset=8
        i32.store offset=392
        local.get 5
        local.get 4
        i64.load align=4
        i64.store offset=384
        local.get 4
        i64.const 0
        i64.store align=4
        local.get 4
        i32.const 0
        i32.store offset=8
        local.get 2
        i32.load offset=4
        local.tee 6
        i32.const 2147483640
        i32.ge_u
        br_if 1 (;@1;)
        local.get 2
        i32.load
        local.set 8
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.const 11
            i32.ge_u
            if  ;; label = @5
              local.get 6
              i32.const 7
              i32.or
              local.tee 10
              i32.const 1
              i32.add
              call $allocate_or_abort_207
              local.set 4
              local.get 5
              local.get 10
              i32.const 2147483647
              i32.sub
              i32.store offset=352
              local.get 5
              local.get 4
              i32.store offset=344
              local.get 5
              local.get 6
              i32.store offset=348
              br 1 (;@4;)
            end
            local.get 5
            local.get 6
            i32.store8 offset=355
            local.get 5
            i32.const 344
            i32.add
            local.set 4
            local.get 6
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          local.get 8
          local.get 6
          memory.copy
        end
        local.get 4
        local.get 6
        i32.add
        i32.const 0
        i32.store8
        local.get 5
        local.get 5
        i32.const 384
        i32.add
        local.get 5
        i32.load offset=344
        local.get 5
        i32.const 344
        i32.add
        local.get 5
        i32.load8_s offset=355
        local.tee 4
        i32.const 0
        i32.lt_s
        local.tee 6
        select
        local.get 5
        i32.load offset=348
        local.get 4
        local.get 6
        select
        call $fn_212
        local.tee 4
        i32.load offset=8
        i32.store offset=408
        local.get 5
        local.get 4
        i64.load align=4
        i64.store offset=400
        local.get 4
        i64.const 0
        i64.store align=4
        local.get 4
        i32.const 0
        i32.store offset=8
        local.get 5
        local.get 5
        i32.const 400
        i32.add
        i32.const 64898
        i32.const 22
        call $fn_212
        local.tee 4
        i32.load offset=8
        i32.store offset=424
        local.get 5
        local.get 4
        i64.load align=4
        i64.store offset=416
        local.get 4
        i64.const 0
        i64.store align=4
        local.get 4
        i32.const 0
        i32.store offset=8
        local.get 5
        local.get 5
        i32.load offset=420
        local.get 5
        i32.load8_s offset=427
        local.tee 4
        local.get 4
        i32.const 0
        i32.lt_s
        local.tee 4
        select
        i32.store offset=188
        local.get 5
        local.get 5
        i32.load offset=416
        local.get 5
        i32.const 416
        i32.add
        local.get 4
        select
        i32.store offset=184
        local.get 5
        local.get 5
        i32.load offset=192
        i32.store offset=12
        local.get 5
        local.get 5
        i64.load offset=184 align=4
        i64.store
        local.get 5
        i32.const 12
        i32.add
        local.get 5
        call $fn_233
        local.get 5
        i32.load8_s offset=427
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 5
          i32.load offset=424
          drop
          local.get 5
          i32.load offset=416
          call $free
        end
        local.get 5
        i32.load8_s offset=411
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 5
          i32.load offset=408
          drop
          local.get 5
          i32.load offset=400
          call $free
        end
        local.get 5
        i32.load8_s offset=355
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 5
          i32.load offset=352
          drop
          local.get 5
          i32.load offset=344
          call $free
        end
        local.get 5
        i32.load8_s offset=395
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 5
          i32.load offset=392
          drop
          local.get 5
          i32.load offset=384
          call $free
        end
        local.get 5
        i32.load8_s offset=379
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=376
        drop
        local.get 5
        i32.load offset=368
        call $free
      end
      local.get 5
      local.get 9
      i32.const 1
      i32.add
      i32.store offset=416
      local.get 5
      local.get 0
      i32.load offset=4
      i32.load8_u
      i32.const 0
      i32.ne
      i32.store8 offset=400
      global.get 0
      i32.const -64
      i32.add
      local.tee 0
      global.set 0
      i32.const 64
      call $fn_245
      local.get 0
      local.get 1
      i32.load
      i32.store offset=36
      local.get 0
      local.get 2
      i64.load align=4
      i64.store offset=24
      block  ;; label = @2
        local.get 3
        i32.load8_u offset=8
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 3
          i32.load offset=4
          local.set 1
          local.get 0
          local.get 3
          i32.load
          i32.store offset=12
          local.get 0
          local.get 1
          i32.const 1
          i32.shl
          i32.const 1
          i32.or
          i32.store offset=20
          local.get 3
          i32.const 1
          i32.store offset=8
          local.get 3
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 3
        i32.load offset=4
        local.set 1
        local.get 0
        i64.const 59652323
        i64.store offset=56
        local.get 0
        i32.const 72
        i32.store offset=48
        local.get 0
        i32.const 40
        i32.add
        local.get 0
        i32.const 48
        i32.add
        local.get 1
        f64.const 0x1p+0 (;=1;)
        call $fn_220
        local.get 0
        local.get 0
        i32.load offset=40
        local.tee 6
        i32.store offset=12
        local.get 0
        local.get 0
        i32.load offset=44
        i32.const 72
        i32.div_u
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=20
        local.get 3
        i32.load offset=4
        local.tee 1
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 2
          i32.const 72
          i32.mul
          local.tee 9
          local.get 3
          i32.load
          i32.add
          local.set 1
          local.get 6
          local.get 9
          i32.add
          local.tee 9
          local.get 1
          i32.const 68
          memory.copy
          local.get 9
          local.get 1
          i32.load offset=68
          i32.store offset=68
          local.get 1
          i32.const 0
          i32.store offset=68
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 3
          i32.load offset=4
          local.tee 1
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 1
      i32.store offset=16
      local.get 3
      i32.const 0
      i32.store offset=4
      local.get 5
      i32.load8_u offset=400
      local.set 1
      local.get 5
      i32.load8_u offset=463
      local.set 2
      local.get 5
      i32.load offset=416
      local.set 3
      local.get 0
      local.get 0
      i32.load offset=36
      i32.store offset=8
      local.get 0
      local.get 0
      i64.load offset=24
      i64.store
      local.get 0
      i32.const 8
      i32.add
      local.get 0
      local.get 0
      i32.const 12
      i32.add
      local.get 3
      local.get 2
      local.get 1
      call $fn_5444
      local.get 0
      i32.load8_u offset=20
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load offset=12
        call $free_if_nonzero_208
      end
      local.get 0
      i32.const -64
      i32.sub
      global.set 0
      local.get 5
      i32.load offset=440
      local.set 1
      local.get 5
      i32.const 0
      i32.store offset=440
      local.get 1
      if  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 4
          i32.sub
          local.tee 6
          i32.load
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          i32.const 12
          i32.mul
          local.tee 0
          i32.add
          local.set 8
          local.get 0
          i32.const 12
          i32.sub
          local.tee 0
          i32.const 12
          i32.div_u
          local.set 2
          local.get 0
          i32.const 36
          i32.ge_u
          if  ;; label = @4
            local.get 8
            i32.const 48
            i32.sub
            local.set 9
            local.get 8
            i32.const 36
            i32.sub
            local.set 7
            local.get 8
            i32.const 24
            i32.sub
            local.set 10
            local.get 8
            i32.const 12
            i32.sub
            local.set 13
            local.get 8
            local.get 2
            i32.const 1
            i32.add
            local.tee 11
            i32.const 1073741820
            i32.and
            local.tee 3
            i32.const -12
            i32.mul
            i32.add
            local.set 8
            i32.const 0
            local.set 0
            loop  ;; label = @5
              local.get 9
              local.get 0
              i32.const -12
              i32.mul
              local.tee 2
              i32.add
              local.tee 14
              local.get 2
              local.get 7
              i32.add
              local.tee 15
              local.get 2
              local.get 10
              i32.add
              local.tee 17
              local.get 2
              local.get 13
              i32.add
              local.tee 2
              v128.load32_zero
              v128.load32_lane 1
              v128.load32_lane 2
              v128.load32_lane 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i32x4.ne
              local.tee 26
              i32x4.extract_lane 0
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 2
                i32.const 0
                i32.store
              end
              local.get 26
              i32x4.extract_lane 1
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 17
                i32.const 0
                i32.store
              end
              local.get 26
              i32x4.extract_lane 2
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 15
                i32.const 0
                i32.store
              end
              local.get 26
              i32x4.extract_lane 3
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 14
                i32.const 0
                i32.store
              end
              local.get 0
              i32.const 4
              i32.add
              local.tee 0
              local.get 3
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 3
            local.get 11
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 8
            i32.const 12
            i32.sub
            local.tee 8
            i32.load
            if  ;; label = @5
              local.get 8
              i32.const 0
              i32.store
            end
            local.get 1
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 6
        call $free
      end
      local.get 5
      i32.const 464
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 5447
  ;; Public source: SkSL::Type::MakeLiteralType(char const*, SkSL::Type const&, signed char) | src/sksl/ir/SkSLType.cpp | match: exact
  (func $fn_5447 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    i32.const 40
    call $fn_245
    local.set 3
    local.get 0
    call $fn_218
    local.set 4
    local.get 3
    i32.const 3
    i32.store8 offset=28
    local.get 3
    i64.const 326417514496
    i64.store offset=20 align=4
    local.get 3
    local.get 4
    i32.store offset=16
    local.get 3
    local.get 0
    i32.store offset=12
    local.get 3
    i64.const 42966450175
    i64.store offset=4 align=4
    local.get 3
    local.get 2
    i32.store8 offset=36
    local.get 3
    local.get 1
    i32.store offset=32
    local.get 3
    i32.const 932432
    i32.store
    local.get 3)
  ;; Function 5448
  ;; Public source: skia_private::THashTable<skia_private::THashMap<SkSL::SymbolTable::SymbolKey, SkSL::Symbol*, SkSL::SymbolTable::SymbolKey::Hash>::Pair, SkSL::SymbolTable::SymbolKey, skia_private::THashMap<SkSL::SymbolTable::SymbolKey, SkSL::Symbol*, SkSL::SymbolTable::SymbolKey::Hash>::Pair>::resize(int) | src/sksl/ir/SkSLSymbolTable.cpp | match: exact
  (func $fn_5448 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 v128)
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=4
    local.set 12
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.load offset=8
    local.set 6
    i32.const -1
    i32.const -1
    local.get 1
    i64.extend_i32_u
    i64.const 20
    i64.mul
    local.tee 14
    i32.wrap_i64
    local.tee 2
    i32.const 4
    i32.add
    local.tee 3
    local.get 2
    local.get 3
    i32.gt_u
    select
    local.get 14
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    select
    call $allocate_or_abort_207
    local.tee 3
    local.get 1
    i32.store
    local.get 3
    i32.const 4
    i32.add
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.set 2
      local.get 1
      i32.const 20
      i32.mul
      local.tee 7
      i32.const 20
      i32.sub
      local.tee 8
      i32.const 20
      i32.div_u
      local.tee 1
      i32.const 7
      i32.and
      i32.const 7
      i32.ne
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.add
        i32.const 7
        i32.and
        local.set 1
        loop  ;; label = @3
          local.get 2
          i32.const 0
          i32.store
          local.get 2
          i32.const 20
          i32.add
          local.set 2
          local.get 9
          i32.const 1
          i32.add
          local.tee 9
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 8
      i32.const 140
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 7
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 2
        i32.const 0
        i32.store offset=140
        local.get 2
        i32.const 0
        i32.store offset=120
        local.get 2
        i32.const 0
        i32.store offset=100
        local.get 2
        i32.const 0
        i32.store offset=80
        local.get 2
        i32.const 0
        i32.store offset=60
        local.get 2
        i32.const 0
        i32.store offset=40
        local.get 2
        i32.const 0
        i32.store offset=20
        local.get 2
        i32.const 0
        i32.store
        local.get 2
        i32.const 160
        i32.add
        local.tee 2
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 3
    i32.store offset=8
    local.get 12
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 6
          local.get 13
          i32.const 20
          i32.mul
          i32.add
          local.tee 5
          i32.load
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 10
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 1
          local.get 5
          i32.load offset=12
          local.tee 1
          local.get 1
          i32.const 1
          i32.le_u
          select
          local.tee 11
          local.get 10
          i32.const 1
          i32.sub
          i32.and
          local.set 2
          local.get 5
          i64.load offset=4 align=4
          local.tee 14
          i64.const 32
          i64.shr_u
          local.tee 15
          i32.wrap_i64
          local.set 7
          local.get 0
          i32.load offset=8
          local.set 8
          local.get 14
          i32.wrap_i64
          local.set 9
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 8
            local.get 2
            i32.const 20
            i32.mul
            i32.add
            local.tee 4
            i32.load
            local.tee 3
            i32.eqz
            if  ;; label = @5
              local.get 4
              local.get 5
              v128.load offset=4 align=4
              v128.store offset=4 align=4
              local.get 4
              local.get 11
              i32.store
              local.get 0
              local.get 0
              i32.load
              i32.const 1
              i32.add
              i32.store
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 3
              local.get 11
              i32.ne
              br_if 0 (;@5;)
              local.get 15
              local.get 4
              i64.load offset=4 align=4
              local.tee 14
              i64.const 32
              i64.shr_u
              i64.ne
              br_if 0 (;@5;)
              local.get 9
              local.get 14
              i32.wrap_i64
              local.get 7
              call $fn_219
              br_if 0 (;@5;)
              local.get 4
              i32.const 0
              i32.store
              local.get 4
              local.get 5
              v128.load offset=4 align=4
              v128.store offset=4 align=4
              local.get 4
              local.get 11
              i32.store
              br 2 (;@3;)
            end
            local.get 2
            local.get 10
            i32.const 0
            local.get 2
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 2
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 13
        i32.const 1
        i32.add
        local.tee 13
        local.get 12
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 6
    if  ;; label = @1
      block  ;; label = @2
        local.get 6
        i32.const 4
        i32.sub
        local.tee 5
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        local.get 0
        i32.const 20
        i32.mul
        local.tee 0
        i32.add
        local.set 2
        local.get 0
        i32.const 20
        i32.sub
        local.tee 1
        i32.const 20
        i32.div_u
        local.set 0
        local.get 1
        i32.const 60
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const 80
          i32.sub
          local.set 10
          local.get 2
          i32.const 60
          i32.sub
          local.set 11
          local.get 2
          i32.const 40
          i32.sub
          local.set 12
          local.get 2
          i32.const 20
          i32.sub
          local.set 13
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          local.tee 7
          i32.const 536870908
          i32.and
          local.tee 4
          i32.const -20
          i32.mul
          i32.add
          local.set 2
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 10
            local.get 1
            i32.const -20
            i32.mul
            local.tee 0
            i32.add
            local.tee 8
            local.get 0
            local.get 11
            i32.add
            local.tee 9
            local.get 0
            local.get 12
            i32.add
            local.tee 3
            local.get 0
            local.get 13
            i32.add
            local.tee 0
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 16
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 0
              i32.const 0
              i32.store
            end
            local.get 16
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 16
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 9
              i32.const 0
              i32.store
            end
            local.get 16
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 8
              i32.const 0
              i32.store
            end
            local.get 1
            i32.const 4
            i32.add
            local.tee 1
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 4
          local.get 7
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 2
          i32.const 20
          i32.sub
          local.tee 2
          i32.load
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.store
          end
          local.get 2
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      call $free
    end)
  ;; Function 5449
  ;; Public source: SkSL::SymbolTable::addWithoutOwnership(SkSL::Symbol*) | src/sksl/ir/SkSLSymbolTable.cpp | match: exact
  (func $fn_5449 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    block (result i32)  ;; label = @1
      i32.const 1
      local.get 1
      i64.load offset=12 align=4
      local.tee 14
      i64.const 4294967296
      i64.lt_u
      br_if 0 (;@1;)
      drop
      local.get 4
      local.get 14
      i64.store offset=32
      local.get 4
      local.get 14
      i32.wrap_i64
      local.tee 10
      local.get 14
      i64.const 32
      i64.shr_u
      local.tee 14
      i32.wrap_i64
      local.tee 11
      i32.const 0
      call $fn_250
      local.tee 5
      i32.store offset=40
      block  ;; label = @2
        local.get 1
        i32.load offset=8
        i32.const 9
        i32.ne
        br_if 0 (;@2;)
        i32.const 1
        local.get 5
        local.get 5
        i32.const 1
        i32.le_u
        select
        local.set 7
        local.get 0
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.load offset=28
              local.tee 8
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 8
              i32.const 1
              i32.sub
              local.get 7
              i32.and
              local.set 2
              local.get 3
              i32.load offset=32
              local.set 12
              i32.const 0
              local.set 6
              loop  ;; label = @6
                local.get 12
                local.get 2
                i32.const 20
                i32.mul
                i32.add
                local.tee 9
                i32.load
                local.tee 13
                i32.eqz
                br_if 1 (;@5;)
                block  ;; label = @7
                  local.get 7
                  local.get 13
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 14
                  local.get 9
                  i64.load offset=4 align=4
                  local.tee 15
                  i64.const 32
                  i64.shr_u
                  i64.ne
                  br_if 0 (;@7;)
                  local.get 10
                  local.get 15
                  i32.wrap_i64
                  local.get 11
                  call $fn_219
                  i32.eqz
                  br_if 3 (;@4;)
                end
                local.get 2
                local.get 8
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
                local.get 8
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 3
            i32.load
            local.tee 3
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        local.get 9
        i32.load offset=16
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=8
        i32.const 9
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        i32.store offset=28
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=28
              local.tee 3
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 3
              i32.const 1
              i32.sub
              local.get 7
              i32.and
              local.set 2
              local.get 0
              i32.load offset=32
              local.set 8
              i32.const 0
              local.set 6
              loop  ;; label = @6
                local.get 8
                local.get 2
                i32.const 20
                i32.mul
                i32.add
                local.tee 5
                i32.load
                local.tee 9
                i32.eqz
                br_if 1 (;@5;)
                block  ;; label = @7
                  local.get 7
                  local.get 9
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 14
                  local.get 5
                  i64.load offset=4 align=4
                  local.tee 15
                  i64.const 32
                  i64.shr_u
                  i64.ne
                  br_if 0 (;@7;)
                  local.get 10
                  local.get 15
                  i32.wrap_i64
                  local.get 11
                  call $fn_219
                  i32.eqz
                  br_if 3 (;@4;)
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
                local.get 6
                i32.const 1
                i32.add
                local.tee 6
                local.get 3
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 4
            local.get 4
            i32.load offset=40
            i32.store offset=24
            local.get 4
            local.get 4
            i64.load offset=32
            i64.store offset=16
            local.get 0
            i32.const 24
            i32.add
            local.get 4
            i32.const 16
            i32.add
            call $fn_3412
            br 1 (;@3;)
          end
          local.get 5
          i32.const 16
          i32.add
        end
        local.get 1
        i32.store
        i32.const 1
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=17
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1
        local.get 5
        local.get 5
        i32.const 1
        i32.le_u
        select
        local.set 8
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.load offset=28
              local.tee 7
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 7
              i32.const 1
              i32.sub
              local.get 8
              i32.and
              local.set 2
              local.get 3
              i32.load offset=32
              local.set 12
              i32.const 0
              local.set 6
              loop  ;; label = @6
                local.get 12
                local.get 2
                i32.const 20
                i32.mul
                i32.add
                local.tee 9
                i32.load
                local.tee 13
                i32.eqz
                br_if 1 (;@5;)
                block  ;; label = @7
                  local.get 8
                  local.get 13
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 14
                  local.get 9
                  i64.load offset=4 align=4
                  local.tee 15
                  i64.const 32
                  i64.shr_u
                  i64.ne
                  br_if 0 (;@7;)
                  local.get 10
                  local.get 15
                  i32.wrap_i64
                  local.get 11
                  call $fn_219
                  i32.eqz
                  br_if 3 (;@4;)
                end
                local.get 2
                local.get 7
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
                local.get 7
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 3
            i32.load
            local.tee 3
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        i32.const 0
        local.get 9
        i32.load offset=16
        br_if 1 (;@1;)
        drop
      end
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=28
            local.tee 3
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            i32.const 1
            local.get 5
            local.get 5
            i32.const 1
            i32.le_u
            select
            local.tee 7
            local.get 3
            i32.const 1
            i32.sub
            i32.and
            local.set 2
            local.get 0
            i32.load offset=32
            local.set 8
            i32.const 0
            local.set 6
            loop  ;; label = @5
              local.get 8
              local.get 2
              i32.const 20
              i32.mul
              i32.add
              local.tee 5
              i32.load
              local.tee 9
              i32.eqz
              br_if 1 (;@4;)
              block  ;; label = @6
                local.get 7
                local.get 9
                i32.ne
                br_if 0 (;@6;)
                local.get 14
                local.get 5
                i64.load offset=4 align=4
                local.tee 15
                i64.const 32
                i64.shr_u
                i64.ne
                br_if 0 (;@6;)
                local.get 10
                local.get 15
                i32.wrap_i64
                local.get 11
                call $fn_219
                i32.eqz
                br_if 3 (;@3;)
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
              local.get 6
              i32.const 1
              i32.add
              local.tee 6
              local.get 3
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 4
          local.get 4
          i32.load offset=40
          i32.store offset=8
          local.get 4
          local.get 4
          i64.load offset=32
          i64.store
          local.get 0
          i32.const 24
          i32.add
          local.get 4
          call $fn_3412
          br 1 (;@2;)
        end
        local.get 5
        i32.const 16
        i32.add
      end
      local.tee 2
      i32.load
      local.get 2
      local.get 1
      i32.store
      i32.eqz
    end
    local.get 4
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 5450
  ;; Public source: SkSL::SymbolTable::insertNewParent() | src/sksl/ir/SkSLSymbolTable.cpp | match: exact
  (func $fn_5450 (type 1) (param i32) (result i32)
    (local i32 i32 v128)
    i32.const 36
    call $allocate_or_abort_207
    local.set 1
    local.get 0
    v128.load32_zero
    local.set 3
    local.get 0
    i32.load8_u offset=16
    local.set 2
    local.get 1
    i32.const 0
    i32.store8 offset=17
    local.get 1
    local.get 2
    i32.store8 offset=16
    local.get 1
    local.get 3
    v128.store align=4
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=20 align=4
    local.get 0
    local.get 1
    i32.store
    local.get 1)
  ;; Function 5451
  ;; Public source: RgnOper::addSpan(int, int const*, int const*) | src/core/SkRegion.cpp | match: close
  (func $fn_5451 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            local.get 2
            i32.const 4
            i32.sub
            i32.load
            local.tee 5
            i32.const 3
            i32.shl
            i32.add
            i32.load
            i32.const 2147483647
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            local.get 3
            i32.const 4
            i32.sub
            i32.load
            local.tee 4
            i32.const 3
            i32.shl
            i32.add
            i32.load
            i32.const 2147483647
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=16
            local.get 0
            i32.load offset=12
            i32.add
            local.tee 15
            i32.const 2
            i32.add
            local.set 12
            local.get 0
            i32.load8_u offset=1
            local.set 7
            local.get 0
            i32.load8_u
            local.set 16
            local.get 15
            local.get 5
            i32.const 1
            i32.shl
            i32.add
            local.get 4
            i32.const 1
            i32.shl
            i32.add
            i32.const 4
            i32.add
            local.tee 4
            local.get 0
            i32.load offset=4
            local.tee 6
            i32.load offset=1028
            i32.le_s
            if  ;; label = @5
              local.get 6
              i32.load offset=1032
              local.set 8
              br 4 (;@1;)
            end
            block (result i32)  ;; label = @5
              local.get 4
              i32.const 1
              i32.shr_s
              i64.extend_i32_s
              local.get 4
              i64.extend_i32_s
              i64.add
              local.tee 18
              i64.const 2147483648
              i64.add
              i64.const 4294967296
              i64.ge_u
              if  ;; label = @6
                local.get 6
                i32.const 1024
                i32.add
                local.set 5
                i32.const 2147483647
                br 1 (;@5;)
              end
              local.get 6
              i32.const 1024
              i32.add
              local.set 5
              local.get 18
              i64.eqz
              br_if 2 (;@3;)
              local.get 18
              i32.wrap_i64
            end
            local.set 9
            local.get 5
            i32.load
            local.get 5
            i32.const 0
            i32.store
            local.get 9
            i32.const 2
            i32.shl
            call $fn_588
            br 2 (;@2;)
          end
          global.get 0
          i32.const 16
          i32.sub
          local.tee 0
          global.set 0
          local.get 0
          i32.const 820
          i32.store offset=4
          local.get 0
          i32.const 52100
          i32.store offset=8
          local.get 0
          i32.const 44253
          i32.store
          i32.const 125774
          local.get 0
          call $fn_231
          unreachable
        end
        i32.const 0
      end
      local.set 8
      local.get 5
      i32.load
      local.set 4
      local.get 5
      local.get 8
      i32.store
      local.get 4
      if  ;; label = @2
        local.get 4
        call $free_if_nonzero_208
        local.get 5
        i32.load
        local.set 8
      end
      local.get 6
      local.get 6
      i32.load offset=1032
      i32.eq
      if  ;; label = @2
        local.get 6
        i32.load offset=1028
        i32.const 2
        i32.shl
        local.tee 4
        if  ;; label = @3
          local.get 8
          local.get 6
          local.get 4
          memory.copy
        end
        local.get 6
        i32.load offset=1024
        local.set 8
      end
      local.get 6
      local.get 9
      i32.store offset=1028
      local.get 6
      local.get 8
      i32.store offset=1032
    end
    local.get 8
    local.get 12
    i32.const 2
    i32.shl
    i32.add
    local.set 11
    local.get 2
    i32.load
    local.tee 5
    i32.const 2147483647
    i32.eq
    local.get 3
    i32.load
    local.tee 4
    i32.const 2147483647
    i32.eq
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 7
      local.get 16
      i32.sub
      local.set 17
      local.get 2
      i32.const 8
      i32.add
      local.set 10
      local.get 3
      i32.const 8
      i32.add
      local.set 13
      local.get 2
      i32.load offset=4
      local.set 7
      local.get 3
      i32.load offset=4
      local.set 2
      i32.const 1
      local.set 6
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    local.get 4
                    local.get 5
                    local.tee 3
                    i32.gt_s
                    if  ;; label = @9
                      i32.const 1
                      local.set 14
                      local.get 7
                      local.get 4
                      local.get 4
                      local.get 7
                      i32.gt_s
                      select
                      local.tee 9
                      local.get 4
                      local.get 7
                      i32.ge_s
                      br_if 1 (;@8;)
                      drop
                      local.get 4
                      local.set 5
                      br 6 (;@3;)
                    end
                    local.get 3
                    local.get 4
                    i32.gt_s
                    br_if 2 (;@6;)
                    i32.const 3
                    local.set 14
                    local.get 2
                    local.get 7
                    i32.le_s
                    br_if 1 (;@7;)
                    local.get 7
                    local.tee 4
                  end
                  local.set 9
                  local.get 10
                  i32.load offset=4
                  local.set 7
                  local.get 10
                  i32.load
                  local.set 5
                  local.get 10
                  i32.const 8
                  i32.add
                  local.set 10
                  br 4 (;@3;)
                end
                local.get 2
                local.get 7
                i32.lt_s
                if  ;; label = @7
                  local.get 2
                  local.set 5
                  br 2 (;@5;)
                end
                local.get 10
                i32.load offset=4
                local.set 7
                local.get 10
                i32.load
                local.set 5
                local.get 10
                i32.const 8
                i32.add
                local.set 10
                br 1 (;@5;)
              end
              local.get 2
              local.get 3
              local.get 2
              local.get 3
              i32.lt_s
              select
              local.set 9
              i32.const 2
              local.set 14
              local.get 4
              local.set 3
              local.get 2
              local.get 5
              i32.le_s
              br_if 1 (;@4;)
              local.get 5
              local.set 4
              br 2 (;@3;)
            end
            local.get 2
            local.set 9
          end
          local.get 13
          i32.load offset=4
          local.set 2
          local.get 13
          i32.load
          local.set 4
          local.get 13
          i32.const 8
          i32.add
          local.set 13
        end
        block  ;; label = @3
          local.get 14
          local.get 16
          i32.sub
          local.get 17
          i32.gt_u
          br_if 0 (;@3;)
          local.get 3
          local.get 9
          i32.ge_s
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.eqz
              if  ;; label = @6
                local.get 11
                i32.const 4
                i32.sub
                local.tee 6
                i32.load
                local.get 3
                i32.ge_s
                br_if 1 (;@5;)
              end
              local.get 11
              local.get 9
              i32.store offset=4
              local.get 11
              local.get 3
              i32.store
              local.get 11
              i32.const 8
              i32.add
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 9
            i32.store
          end
          i32.const 0
          local.set 6
        end
        local.get 5
        i32.const 2147483647
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        i32.const 2147483647
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 11
    i32.const 2147483647
    i32.store
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 2
        local.get 11
        local.get 8
        i32.sub
        i32.const 4
        i32.add
        i32.const 2
        i32.shr_s
        local.get 12
        i32.sub
        local.tee 4
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.load offset=12
          local.set 3
          local.get 0
          i32.load offset=4
          i32.load offset=1032
          local.set 2
          local.get 4
          i32.const 1
          i32.ne
          if  ;; label = @4
            local.get 2
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            local.get 2
            local.get 12
            i32.const 2
            i32.shl
            i32.add
            local.get 4
            i32.const 2
            i32.shl
            i32.const 4
            i32.sub
            call $fn_219
            br_if 2 (;@2;)
          end
          local.get 2
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.const 8
          i32.sub
          local.get 1
          i32.store
          return
        end
        local.get 2
        i32.eqz
        local.get 4
        i32.const 1
        i32.eq
        i32.and
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=4
        i32.load offset=1032
        local.set 2
      end
      local.get 2
      local.get 15
      i32.const 2
      i32.shl
      i32.add
      local.tee 2
      local.get 1
      i32.store
      local.get 2
      local.get 4
      i32.const 1
      i32.shr_u
      i32.store offset=4
      local.get 0
      local.get 4
      i32.store offset=16
      local.get 0
      local.get 12
      i32.store offset=12
      return
    end
    local.get 0
    local.get 1
    i32.store offset=20)
  ;; Function 5452
  ;; Public source: SkSL::TypeReference::Convert(SkSL::Context const&, SkSL::Position, SkSL::Type const*) | src/sksl/ir/SkSLTypeReference.cpp | match: exact
  (func $fn_5452 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    i32.load
    local.tee 4
    i32.store offset=8
    local.get 3
    local.get 4
    i32.store offset=12
    i32.const 0
    local.set 1
    local.get 0
    local.get 2
    local.get 3
    i32.const 8
    i32.add
    call $fn_5453
    if  ;; label = @1
      i32.const 20
      call $fn_245
      local.tee 1
      local.get 0
      i32.load
      i32.load offset=112
      i32.store offset=12
      local.get 1
      i32.const 49
      i32.store offset=8
      local.get 1
      local.get 4
      i32.store offset=4
      local.get 1
      local.get 2
      i32.store offset=16
      local.get 1
      i32.const 931680
      i32.store
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 5453
  ;; Public source: SkSL::TypeReference::VerifyType(SkSL::Context const&, SkSL::Type const*, SkSL::Position) | src/sksl/ir/SkSLTypeReference.cpp | match: close
  (func $fn_5453 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    i32.const 1
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=4
        i32.load8_u
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load8_u offset=28
            i32.const 2
            i32.ne
            if  ;; label = @5
              local.get 1
              local.get 1
              i32.load
              i32.load offset=96
              call_indirect (type 1)
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 0
            i32.load offset=8
            local.get 3
            local.get 2
            i32.load
            i32.store offset=92
            local.get 1
            i64.load offset=12 align=4
            local.tee 7
            i64.const 9223372002495037440
            i64.ge_u
            br_if 3 (;@1;)
            local.get 7
            i64.const 32
            i64.shr_u
            local.tee 8
            i32.wrap_i64
            local.set 0
            block  ;; label = @5
              block  ;; label = @6
                local.get 7
                i64.const 47244640256
                i64.ge_u
                if  ;; label = @7
                  local.get 0
                  i32.const 7
                  i32.or
                  local.tee 1
                  i32.const 1
                  i32.add
                  call $allocate_or_abort_207
                  local.set 4
                  local.get 3
                  local.get 1
                  i32.const 2147483647
                  i32.sub
                  i32.store offset=52
                  local.get 3
                  local.get 4
                  i32.store offset=44
                  local.get 3
                  local.get 0
                  i32.store offset=48
                  br 1 (;@6;)
                end
                local.get 3
                local.get 8
                i64.store8 offset=55
                local.get 3
                i32.const 44
                i32.add
                local.set 4
                local.get 7
                i64.const 4294967296
                i64.lt_u
                br_if 1 (;@5;)
              end
              local.get 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              local.get 7
              i32.wrap_i64
              local.get 0
              memory.copy
            end
            local.get 0
            local.get 4
            i32.add
            i32.const 0
            i32.store8
            local.get 3
            i32.const -64
            i32.sub
            local.get 3
            i32.const 44
            i32.add
            i32.const 113535
            i32.const 6
            call $fn_260
            local.tee 0
            i32.load offset=8
            i32.store
            local.get 3
            local.get 0
            i64.load align=4
            i64.store offset=56
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 0
            i32.store offset=8
            local.get 3
            local.get 3
            i32.const 56
            i32.add
            i32.const 68829
            i32.const 12
            call $fn_212
            local.tee 0
            i32.load offset=8
            i32.store offset=80
            local.get 3
            local.get 0
            i64.load align=4
            i64.store offset=72
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 0
            i32.store offset=8
            local.get 3
            local.get 3
            i32.load offset=76
            local.get 3
            i32.load8_s offset=83
            local.tee 0
            local.get 0
            i32.const 0
            i32.lt_s
            local.tee 0
            select
            i32.store offset=88
            local.get 3
            local.get 3
            i32.load offset=72
            local.get 3
            i32.const 72
            i32.add
            local.get 0
            select
            i32.store offset=84
            local.get 3
            local.get 3
            i32.load offset=92
            i32.store offset=12
            local.get 3
            local.get 3
            i64.load offset=84 align=4
            i64.store
            local.get 3
            i32.const 12
            i32.add
            local.get 3
            call $fn_233
            local.get 3
            i32.load8_s offset=83
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 3
              i32.load offset=80
              drop
              local.get 3
              i32.load offset=72
              call $free
            end
            local.get 3
            i32.load8_s offset=67
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 3
              i32.load offset=64
              drop
              local.get 3
              i32.load offset=56
              call $free
            end
            local.get 3
            i32.load8_s offset=55
            i32.const 0
            i32.ge_s
            br_if 1 (;@3;)
            local.get 3
            i32.load offset=52
            drop
            local.get 3
            i32.load offset=44
            call $free
            br 1 (;@3;)
          end
          i32.const 1
          local.set 5
          block  ;; label = @4
            local.get 0
            i32.load offset=4
            local.tee 6
            i32.load offset=40
            local.get 6
            i32.load offset=48
            i32.or
            br_if 0 (;@4;)
            local.get 6
            i32.load8_u offset=1
            i32.const 5
            i32.sub
            i32.const 255
            i32.and
            i32.const 7
            i32.gt_u
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.load
            i32.load offset=16
            call_indirect (type 1)
            local.set 5
          end
          local.get 5
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=8
          local.get 3
          local.get 2
          i32.load
          i32.store offset=40
          local.get 1
          i64.load offset=12 align=4
          local.tee 7
          i64.const 9223372002495037440
          i64.ge_u
          br_if 2 (;@1;)
          local.get 7
          i64.const 32
          i64.shr_u
          local.tee 8
          i32.wrap_i64
          local.set 0
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              i64.const 47244640256
              i64.ge_u
              if  ;; label = @6
                local.get 0
                i32.const 7
                i32.or
                local.tee 1
                i32.const 1
                i32.add
                call $allocate_or_abort_207
                local.set 4
                local.get 3
                local.get 1
                i32.const 2147483647
                i32.sub
                i32.store offset=52
                local.get 3
                local.get 4
                i32.store offset=44
                local.get 3
                local.get 0
                i32.store offset=48
                br 1 (;@5;)
              end
              local.get 3
              local.get 8
              i64.store8 offset=55
              local.get 3
              i32.const 44
              i32.add
              local.set 4
              local.get 7
              i64.const 4294967296
              i64.lt_u
              br_if 1 (;@4;)
            end
            local.get 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            local.get 7
            i32.wrap_i64
            local.get 0
            memory.copy
          end
          local.get 0
          local.get 4
          i32.add
          i32.const 0
          i32.store8
          local.get 3
          i32.const -64
          i32.sub
          local.get 3
          i32.const 44
          i32.add
          i32.const 113535
          i32.const 6
          call $fn_260
          local.tee 0
          i32.load offset=8
          i32.store
          local.get 3
          local.get 0
          i64.load align=4
          i64.store offset=56
          local.get 0
          i64.const 0
          i64.store align=4
          local.get 0
          i32.const 0
          i32.store offset=8
          local.get 3
          local.get 3
          i32.const 56
          i32.add
          i32.const 64921
          i32.const 18
          call $fn_212
          local.tee 0
          i32.load offset=8
          i32.store offset=80
          local.get 3
          local.get 0
          i64.load align=4
          i64.store offset=72
          local.get 0
          i64.const 0
          i64.store align=4
          local.get 0
          i32.const 0
          i32.store offset=8
          local.get 3
          local.get 3
          i32.load offset=76
          local.get 3
          i32.load8_s offset=83
          local.tee 0
          local.get 0
          i32.const 0
          i32.lt_s
          local.tee 0
          select
          i32.store offset=36
          local.get 3
          local.get 3
          i32.load offset=72
          local.get 3
          i32.const 72
          i32.add
          local.get 0
          select
          i32.store offset=32
          local.get 3
          local.get 3
          i32.load offset=40
          i32.store offset=28
          local.get 3
          local.get 3
          i64.load offset=32 align=4
          i64.store offset=16
          local.get 3
          i32.const 28
          i32.add
          local.get 3
          i32.const 16
          i32.add
          call $fn_233
          local.get 3
          i32.load8_s offset=83
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 3
            i32.load offset=80
            drop
            local.get 3
            i32.load offset=72
            call $free
          end
          local.get 3
          i32.load8_s offset=67
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 3
            i32.load offset=64
            drop
            local.get 3
            i32.load offset=56
            call $free
          end
          local.get 3
          i32.load8_s offset=55
          i32.const 0
          i32.ge_s
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=52
          drop
          local.get 3
          i32.load offset=44
          call $free
        end
        i32.const 0
        local.set 4
      end
      local.get 3
      i32.const 96
      i32.add
      global.set 0
      local.get 4
      return
    end
    call $fn_225
    unreachable)
  ;; Function 5454
  ;; Public source: SkSL::FieldAccess::~FieldAccess() | match: likely
  ;; Initial table slot: 2245, 2514
  (func $fn_5454 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=24
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $fn_606)
  ;; Function 5455
  ;; Public source: SkSL::FieldAccess::~FieldAccess() | src/sksl/ir/SkSLFieldAccess.cpp | match: exact
  ;; Initial table slot: 2244, 2513
  (func $fn_5455 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=24
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 5456
  ;; Public source: SkSL::make_reciprocal_expression(SkSL::Context const&, SkSL::Expression const&) | src/sksl/SkSLConstantFolder.cpp | match: exact
  (func $fn_5456 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 f64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 4
      local.get 4
      i32.load
      i32.load offset=108
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=12
      local.tee 4
      local.get 4
      i32.load
      i32.load offset=40
      call_indirect (type 1)
      local.tee 4
      local.get 4
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.load offset=12
        local.tee 2
        local.get 2
        i32.load
        i32.load offset=64
        call_indirect (type 1)
        local.tee 4
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 3
            i32.const 16
            i32.add
            local.get 1
            local.get 2
            local.get 1
            i32.load
            i32.load offset=20
            call_indirect (type 4)
            local.get 3
            i32.load8_u offset=24
            i32.const 1
            i32.ne
            br_if 2 (;@2;)
            f64.const 0x1p+0 (;=1;)
            local.get 3
            f64.load offset=16
            f64.div
            local.tee 5
            f64.const 0x0p+0 (;=0;)
            f64.eq
            br_if 2 (;@2;)
            local.get 5
            f64.abs
            f64.const 0x1.fffffep+127 (;=3.40282e+38;)
            f64.le
            i32.eqz
            br_if 2 (;@2;)
            local.get 3
            i32.const 32
            i32.add
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            local.get 5
            f64.store
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        local.get 1
        i32.load offset=4
        local.tee 2
        i32.store offset=12
        local.get 1
        i32.load offset=12
        local.set 1
        local.get 3
        local.get 2
        i32.store offset=8
        local.get 0
        local.get 3
        i32.const 8
        i32.add
        local.get 1
        local.get 3
        i32.const 32
        i32.add
        call $fn_523
        local.set 2
        br 1 (;@1;)
      end
      i32.const 0
      local.set 2
    end
    local.get 3
    i32.const -64
    i32.sub
    global.set 0
    local.get 2)
  ;; Function 5457
  ;; Public source: SkSL::negate_expression(SkSL::Context const&, SkSL::Position, SkSL::Expression const&, SkSL::Type const&) | src/sksl/SkSLConstantFolder.cpp | match: exact
  (func $fn_5457 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    local.get 2
    local.get 3
    call $fn_1039
    local.tee 2
    if (result i32)  ;; label = @1
      local.get 4
      local.get 1
      i32.store offset=8
      local.get 4
      local.get 1
      i32.store offset=12
      local.get 0
      local.get 4
      i32.const 8
      i32.add
      i32.const 1
      local.get 2
      call $fn_2057
    else
      i32.const 0
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5458
  ;; Public source: SkSL::zero_expression(SkSL::Context const&, SkSL::Position, SkSL::Type const&) | src/sksl/SkSLConstantFolder.cpp | match: exact
  (func $fn_5458 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    local.get 1
    i32.load
    i32.load offset=40
    call_indirect (type 1)
    local.tee 4
    local.get 4
    i32.load
    i32.load offset=32
    call_indirect (type 1)
    if  ;; label = @1
      local.get 4
      local.get 4
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      drop
    end
    i32.const 24
    call $fn_245
    local.tee 2
    local.get 4
    i32.store offset=12
    local.get 2
    i32.const 41
    i32.store offset=8
    local.get 2
    local.get 0
    i32.store offset=4
    local.get 2
    i64.const 0
    i64.store offset=16
    local.get 2
    i32.const 929048
    i32.store
    block  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=92
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=104
      call_indirect (type 1)
      if  ;; label = @2
        local.get 3
        local.get 0
        i32.store
        local.get 3
        local.get 0
        i32.store offset=12
        local.get 3
        local.get 1
        local.get 2
        call $fn_1225
        local.set 2
        br 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.load
      i32.load offset=108
      call_indirect (type 1)
      if  ;; label = @2
        local.get 3
        local.get 0
        i32.store offset=4
        local.get 3
        local.get 0
        i32.store offset=8
        local.get 3
        i32.const 4
        i32.add
        local.get 1
        local.get 2
        call $fn_1768
        local.set 2
        br 1 (;@1;)
      end
      local.get 2
      local.get 2
      i32.load
      i32.load offset=4
      call_indirect (type 0)
      i32.const 0
      local.set 2
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 5459
  ;; Public source: SkSL::splat_scalar(SkSL::Context const&, SkSL::Expression const&, SkSL::Type const&) | src/sksl/SkSLConstantFolder.cpp | match: exact
  (func $fn_5459 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 2
      local.get 2
      i32.load
      i32.load offset=104
      call_indirect (type 1)
      if  ;; label = @2
        local.get 3
        local.get 1
        i32.load offset=4
        local.tee 4
        i32.store offset=68
        local.get 3
        local.get 4
        i32.store offset=48
        local.get 1
        i32.load
        i32.load offset=24
        local.set 5
        local.get 3
        local.get 4
        i32.store offset=12
        local.get 1
        local.get 3
        i32.const 12
        i32.add
        local.get 5
        call_indirect (type 3)
        local.set 1
        local.get 3
        local.get 3
        i32.load offset=68
        i32.store offset=8
        local.get 3
        i32.const 8
        i32.add
        local.get 2
        local.get 1
        call $fn_1225
        local.set 5
        br 1 (;@1;)
      end
      local.get 2
      local.get 2
      i32.load
      i32.load offset=108
      call_indirect (type 1)
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load offset=64
      call_indirect (type 1)
      local.set 5
      local.get 3
      i64.const 17179869184
      i64.store offset=60 align=4
      local.get 3
      local.get 3
      i32.const 48
      i32.add
      i32.store offset=56
      local.get 5
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 5
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 5
          i32.const 1073741824
          i32.ge_u
          if  ;; label = @4
            call $fn_230
            local.get 3
            i32.load offset=60
            local.set 4
          end
          local.get 3
          i64.const 1073741823
          i64.store offset=88
          local.get 3
          i32.const 4
          i32.store offset=80
          local.get 3
          i32.const 72
          i32.add
          local.get 3
          i32.const 80
          i32.add
          local.get 4
          local.get 5
          i32.add
          f64.const 0x1p+0 (;=1;)
          call $fn_220
          local.get 3
          i32.load offset=76
          local.set 6
          local.get 3
          i32.load offset=72
          local.set 4
          block  ;; label = @4
            local.get 3
            i32.load offset=60
            i32.const 2
            i32.shl
            local.tee 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            local.get 3
            i32.load offset=56
            local.get 7
            memory.copy
          end
          local.get 3
          i32.load8_u offset=64
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 3
            i32.load offset=56
            call $free_if_nonzero_208
          end
          local.get 3
          local.get 4
          i32.store offset=56
          local.get 3
          local.get 6
          i32.const 1
          i32.shr_u
          i32.const 1
          i32.or
          i32.store offset=64
        end
        i32.const 0
        local.set 7
        loop  ;; label = @3
          local.get 3
          local.get 1
          i32.load offset=4
          local.tee 4
          i32.store offset=80
          local.get 1
          i32.load
          i32.load offset=24
          local.set 6
          local.get 3
          local.get 4
          i32.store offset=20
          local.get 1
          local.get 3
          i32.const 20
          i32.add
          local.get 6
          call_indirect (type 3)
          local.set 6
          block  ;; label = @4
            local.get 3
            i32.load offset=60
            local.tee 4
            local.get 3
            i32.load offset=64
            i32.const 1
            i32.shr_u
            i32.lt_s
            if  ;; label = @5
              local.get 3
              i32.load offset=56
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              local.get 6
              i32.store
              br 1 (;@4;)
            end
            local.get 4
            i32.const 1073741823
            i32.ge_u
            if  ;; label = @5
              call $fn_230
              local.get 3
              i32.load offset=60
              local.set 4
            end
            local.get 3
            i64.const 1073741823
            i64.store offset=88
            local.get 3
            i32.const 4
            i32.store offset=80
            local.get 3
            i32.const 72
            i32.add
            local.get 3
            i32.const 80
            i32.add
            local.get 4
            i32.const 1
            i32.add
            f64.const 0x1.8p+0 (;=1.5;)
            call $fn_220
            local.get 3
            i32.load offset=60
            i32.const 2
            i32.shl
            local.tee 4
            local.get 3
            i32.load offset=72
            i32.add
            local.get 6
            i32.store
            local.get 3
            i64.load offset=72
            local.set 8
            block  ;; label = @5
              local.get 4
              i32.eqz
              local.tee 6
              br_if 0 (;@5;)
              local.get 6
              br_if 0 (;@5;)
              local.get 8
              i32.wrap_i64
              local.get 3
              i32.load offset=56
              local.get 4
              memory.copy
            end
            local.get 3
            i32.load8_u offset=64
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.load offset=56
              call $free_if_nonzero_208
            end
            local.get 3
            local.get 8
            i64.store32 offset=56
            local.get 3
            local.get 8
            i64.const 33
            i64.shr_u
            i32.wrap_i64
            i32.const 1
            i32.or
            i32.store offset=64
            local.get 3
            i32.load offset=60
            local.set 4
          end
          local.get 3
          local.get 4
          i32.const 1
          i32.add
          i32.store offset=60
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      local.get 1
      i32.load offset=4
      i32.store offset=44
      local.get 3
      i64.const 17179869184
      i64.store offset=36 align=4
      local.get 3
      local.get 3
      i32.const 24
      i32.add
      local.tee 1
      i32.store offset=32
      local.get 3
      i32.const 32
      i32.add
      local.get 3
      i32.const 56
      i32.add
      call $fn_342
      local.get 3
      local.get 3
      i32.load offset=44
      i32.store offset=16
      local.get 0
      local.get 3
      i32.const 16
      i32.add
      local.get 2
      local.get 1
      call $fn_1369
      local.set 5
      local.get 3
      i32.load offset=36
      local.tee 0
      if  ;; label = @2
        local.get 3
        i32.load offset=32
        local.tee 4
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 4
          i32.load
          local.set 0
          local.get 4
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
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 1
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.load8_u offset=40
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 3
        i32.load offset=32
        call $free_if_nonzero_208
      end
      local.get 3
      i32.load offset=60
      local.tee 0
      if  ;; label = @2
        local.get 3
        i32.load offset=56
        local.tee 4
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 4
          i32.load
          local.set 0
          local.get 4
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
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 1
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.load8_u offset=64
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=56
      call $free_if_nonzero_208
    end
    local.get 3
    i32.const 96
    i32.add
    global.set 0
    local.get 5)
  ;; Function 5460
  ;; Public source: SkSL::ConstantFolder::Simplify(SkSL::Context const&, SkSL::Position, SkSL::Expression const&, SkSL::Operator, SkSL::Expression const&, SkSL::Type const&) | src/sksl/SkSLConstantFolder.cpp | match: exact
  (func $fn_5460 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64 i64 f64 f64 f32 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 10
    global.set 0
    local.get 2
    local.set 7
    block  ;; label = @1
      loop  ;; label = @2
        local.get 7
        i32.load offset=8
        i32.const 50
        i32.eq
        if  ;; label = @3
          local.get 7
          i32.load8_u offset=20
          br_if 2 (;@1;)
          local.get 7
          i32.load offset=16
          local.tee 7
          i32.load8_u offset=28
          i32.const 4
          i32.and
          i32.eqz
          br_if 2 (;@1;)
          local.get 7
          call $fn_1040
          local.tee 7
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 7
      i32.const 0
      local.get 7
      call $fn_785
      select
      local.set 6
    end
    local.get 6
    local.get 2
    local.get 6
    select
    local.set 8
    local.get 4
    local.set 7
    block  ;; label = @1
      loop  ;; label = @2
        local.get 7
        i32.load offset=8
        i32.const 50
        i32.eq
        if  ;; label = @3
          i32.const 0
          local.set 6
          local.get 7
          i32.load8_u offset=20
          br_if 2 (;@1;)
          local.get 7
          i32.load offset=16
          local.tee 2
          i32.load8_u offset=28
          i32.const 4
          i32.and
          i32.eqz
          br_if 2 (;@1;)
          local.get 2
          call $fn_1040
          local.tee 7
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 7
      i32.const 0
      local.get 7
      call $fn_785
      select
      local.set 6
    end
    local.get 6
    local.get 4
    local.get 6
    select
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 255
        i32.and
        i32.const 15
        i32.ne
        br_if 0 (;@2;)
        local.get 8
        local.get 7
        call $fn_1370
        i32.eqz
        br_if 0 (;@2;)
        local.get 10
        local.get 1
        i32.load
        local.tee 0
        i32.store offset=48
        local.get 7
        i32.load
        i32.load offset=24
        local.set 1
        local.get 10
        local.get 0
        i32.store offset=8
        local.get 7
        local.get 10
        i32.const 8
        i32.add
        local.get 1
        call_indirect (type 3)
        local.set 6
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 8
        i32.load offset=8
        i32.const 41
        i32.ne
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 8
          i32.load offset=12
          local.tee 2
          local.get 2
          i32.load
          i32.load offset=32
          call_indirect (type 1)
          i32.const 3
          i32.ne
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=8
          i32.const 41
          i32.ne
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=12
          local.tee 2
          local.get 2
          i32.load
          i32.load offset=32
          call_indirect (type 1)
          i32.const 3
          i32.ne
          br_if 0 (;@3;)
          local.get 7
          f64.load offset=16
          local.set 13
          local.get 8
          f64.load offset=16
          local.set 14
          i32.const 0
          local.set 6
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      i32.const 255
                      i32.and
                      i32.const 8
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 2 (;@7;) 8 (;@1;) 8 (;@1;) 8 (;@1;) 8 (;@1;) 8 (;@1;) 3 (;@6;) 4 (;@5;) 8 (;@1;)
                    end
                    local.get 14
                    f64.const 0x0p+0 (;=0;)
                    f64.ne
                    local.get 13
                    f64.const 0x0p+0 (;=0;)
                    f64.ne
                    i32.and
                    br 4 (;@4;)
                  end
                  local.get 14
                  f64.const 0x0p+0 (;=0;)
                  f64.ne
                  local.get 13
                  f64.const 0x0p+0 (;=0;)
                  f64.ne
                  i32.or
                  br 3 (;@4;)
                end
                local.get 14
                f64.const 0x0p+0 (;=0;)
                f64.ne
                local.get 13
                f64.const 0x0p+0 (;=0;)
                f64.ne
                i32.xor
                br 2 (;@4;)
              end
              local.get 14
              f64.const 0x0p+0 (;=0;)
              f64.ne
              local.get 13
              f64.const 0x0p+0 (;=0;)
              f64.ne
              i32.xor
              i32.eqz
              br 1 (;@4;)
            end
            local.get 14
            f64.const 0x0p+0 (;=0;)
            f64.ne
            local.get 13
            f64.const 0x0p+0 (;=0;)
            f64.ne
            i32.xor
          end
          local.set 2
          local.get 1
          i32.load
          local.set 1
          local.get 0
          i32.load
          i32.load offset=96
          local.set 0
          i32.const 24
          call $fn_245
          local.tee 6
          local.get 0
          i32.store offset=12
          local.get 6
          i32.const 41
          i32.store offset=8
          local.get 6
          local.get 1
          i32.store offset=4
          local.get 6
          local.get 2
          f64.convert_i32_u
          f64.store offset=16
          local.get 6
          i32.const 929048
          i32.store
          br 2 (;@1;)
        end
        local.get 8
        i32.load offset=8
        i32.const 41
        i32.ne
        br_if 0 (;@2;)
        local.get 8
        i32.load offset=12
        local.tee 2
        local.get 2
        i32.load
        i32.load offset=32
        call_indirect (type 1)
        i32.const 3
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        i32.load
        local.set 0
        local.get 3
        i32.const 255
        i32.and
        local.tee 1
        i32.const 9
        i32.const 8
        local.get 8
        f64.load offset=16
        local.tee 13
        f64.const 0x0p+0 (;=0;)
        f64.ne
        local.tee 2
        select
        i32.eq
        if  ;; label = @3
          local.get 10
          local.get 0
          i32.store offset=52
          local.get 8
          i32.load
          i32.load offset=24
          local.set 1
          local.get 10
          local.get 0
          i32.store offset=12
          local.get 8
          local.get 10
          i32.const 12
          i32.add
          local.get 1
          call_indirect (type 3)
          local.set 6
          br 2 (;@1;)
        end
        local.get 1
        i32.const 17
        i32.eq
        local.get 13
        f64.const 0x0p+0 (;=0;)
        f64.eq
        i32.and
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 6
          local.get 1
          i32.const 16
          i32.eq
          local.get 2
          i32.and
          local.get 1
          i32.const 10
          i32.ne
          local.get 2
          i32.or
          local.get 1
          i32.const 8
          i32.const 9
          local.get 2
          select
          i32.ne
          i32.and
          i32.xor
          br_if 2 (;@1;)
        end
        local.get 10
        local.get 0
        i32.store offset=64
        local.get 7
        i32.load
        i32.load offset=24
        local.set 1
        local.get 10
        local.get 0
        i32.store offset=16
        local.get 7
        local.get 10
        i32.const 16
        i32.add
        local.get 1
        call_indirect (type 3)
        local.set 6
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 7
        i32.load offset=8
        i32.const 41
        i32.ne
        br_if 0 (;@2;)
        local.get 7
        i32.load offset=12
        local.tee 2
        local.get 2
        i32.load
        i32.load offset=32
        call_indirect (type 1)
        i32.const 3
        i32.ne
        br_if 0 (;@2;)
        local.get 8
        call $fn_691
        local.get 1
        i32.load
        local.set 0
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.const 255
          i32.and
          local.tee 1
          i32.const 9
          i32.const 8
          local.get 7
          f64.load offset=16
          local.tee 13
          f64.const 0x0p+0 (;=0;)
          f64.ne
          local.tee 2
          select
          i32.eq
          if  ;; label = @4
            local.get 10
            local.get 0
            i32.store offset=52
            local.get 7
            i32.load
            i32.load offset=24
            local.set 1
            local.get 10
            local.get 0
            i32.store offset=24
            local.get 7
            local.get 10
            i32.const 24
            i32.add
            local.get 1
            call_indirect (type 3)
            local.set 6
            br 3 (;@1;)
          end
          local.get 1
          i32.const 17
          i32.eq
          local.get 13
          f64.const 0x0p+0 (;=0;)
          f64.eq
          i32.and
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 6
            local.get 1
            i32.const 16
            i32.eq
            local.get 2
            i32.and
            local.get 1
            i32.const 10
            i32.ne
            local.get 2
            i32.or
            local.get 1
            i32.const 8
            i32.const 9
            local.get 2
            select
            i32.ne
            i32.and
            i32.xor
            br_if 3 (;@1;)
          end
          local.get 10
          local.get 0
          i32.store offset=64
          local.get 8
          i32.load
          i32.load offset=24
          local.set 1
          local.get 10
          local.get 0
          i32.store offset=28
          local.get 8
          local.get 10
          i32.const 28
          i32.add
          local.get 1
          call_indirect (type 3)
          local.set 6
          br 2 (;@1;)
        end
        local.get 3
        i32.const 255
        i32.and
        local.tee 1
        i32.const 17
        i32.eq
        local.get 7
        f64.load offset=16
        local.tee 13
        f64.const 0x0p+0 (;=0;)
        f64.eq
        i32.and
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 6
          local.get 13
          f64.const 0x0p+0 (;=0;)
          f64.ne
          local.tee 2
          local.get 1
          i32.const 16
          i32.eq
          i32.and
          local.get 1
          i32.const 10
          i32.ne
          local.get 2
          i32.or
          local.get 1
          i32.const 8
          i32.const 9
          local.get 2
          select
          i32.ne
          i32.and
          i32.xor
          br_if 2 (;@1;)
        end
        local.get 10
        local.get 0
        i32.store offset=64
        local.get 8
        i32.load
        i32.load offset=24
        local.set 1
        local.get 10
        local.get 0
        i32.store offset=20
        local.get 8
        local.get 10
        i32.const 20
        i32.add
        local.get 1
        call_indirect (type 3)
        local.set 6
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.const 255
                  i32.and
                  local.tee 2
                  i32.const 16
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;)
                end
                local.get 8
                local.get 7
                call $fn_1370
                i32.eqz
                br_if 2 (;@4;)
                local.get 1
                i32.load
                local.set 1
                local.get 0
                i32.load
                i32.load offset=96
                local.set 0
                i32.const 24
                call $fn_245
                local.tee 6
                local.get 0
                i32.store offset=12
                local.get 6
                i32.const 41
                i32.store offset=8
                local.get 6
                local.get 1
                i32.store offset=4
                local.get 6
                i64.const 4607182418800017408
                i64.store offset=16
                local.get 6
                i32.const 929048
                i32.store
                br 5 (;@1;)
              end
              local.get 8
              local.get 7
              call $fn_1370
              i32.eqz
              br_if 1 (;@4;)
              local.get 1
              i32.load
              local.set 1
              local.get 0
              i32.load
              i32.load offset=96
              local.set 0
              i32.const 24
              call $fn_245
              local.tee 6
              local.get 0
              i32.store offset=12
              local.get 6
              i32.const 41
              i32.store offset=8
              local.get 6
              local.get 1
              i32.store offset=4
              local.get 6
              i64.const 0
              i64.store offset=16
              local.get 6
              i32.const 929048
              i32.store
              br 4 (;@1;)
            end
            local.get 1
            i32.load
            local.set 1
            local.get 2
            i32.const 26
            i32.gt_u
            br_if 1 (;@3;)
            i32.const 1
            local.get 2
            i32.shl
            i32.const 100663320
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            local.get 7
            i32.load offset=12
            local.tee 2
            local.get 2
            i32.load
            i32.load offset=64
            call_indirect (type 1)
            local.tee 2
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            i32.const 0
            local.set 6
            loop  ;; label = @5
              block  ;; label = @6
                local.get 10
                i32.const -64
                i32.sub
                local.get 7
                local.get 6
                local.get 7
                i32.load
                i32.load offset=20
                call_indirect (type 4)
                local.get 10
                i32.load8_u offset=72
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 10
                  f64.load offset=64
                  f64.const 0x0p+0 (;=0;)
                  f64.eq
                  br_if 1 (;@6;)
                end
                local.get 6
                i32.const 1
                i32.add
                local.tee 6
                local.get 2
                i32.ne
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
            end
            local.get 0
            i32.load offset=8
            local.get 10
            i32.const 16
            i32.store offset=56
            local.get 10
            i32.const 46312
            i32.store offset=52
            local.get 10
            local.get 1
            i32.store offset=60
            local.get 10
            local.get 1
            i32.store offset=44
            local.get 10
            local.get 10
            i64.load offset=52 align=4
            i64.store offset=32
            local.get 10
            i32.const 44
            i32.add
            local.get 10
            i32.const 32
            i32.add
            call $fn_233
            br 2 (;@2;)
          end
          local.get 1
          i32.load
          local.set 1
        end
        local.get 8
        call $fn_785
        local.set 2
        local.get 7
        call $fn_785
        local.set 4
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          global.get 0
          i32.const 112
          i32.sub
          local.tee 2
          global.set 0
          local.get 7
          i32.load offset=12
          local.set 9
          local.get 8
          i32.load offset=12
          local.set 6
          block  ;; label = @4
            block  ;; label = @5
              local.get 8
              i32.load offset=8
              i32.const 41
              i32.ne
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 6
                local.get 6
                i32.load
                i32.load offset=32
                call_indirect (type 1)
                i32.const 1
                i32.sub
                i32.const 255
                i32.and
                i32.const 1
                i32.gt_u
                br_if 0 (;@6;)
                local.get 7
                i32.load offset=8
                i32.const 41
                i32.ne
                br_if 0 (;@6;)
                local.get 7
                i32.load offset=12
                local.tee 4
                local.get 4
                i32.load
                i32.load offset=32
                call_indirect (type 1)
                i32.const 1
                i32.sub
                i32.const 255
                i32.and
                i32.const 1
                i32.gt_u
                br_if 0 (;@6;)
                local.get 7
                f64.load offset=16
                i64.trunc_sat_f64_s
                local.set 11
                local.get 8
                f64.load offset=16
                i64.trunc_sat_f64_s
                local.set 12
                i32.const 0
                local.set 4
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
                                                local.get 3
                                                i32.const 255
                                                i32.and
                                                br_table 0 (;@22;) 1 (;@21;) 2 (;@20;) 3 (;@19;) 4 (;@18;) 14 (;@8;) 15 (;@7;) 18 (;@4;) 18 (;@4;) 18 (;@4;) 18 (;@4;) 18 (;@4;) 5 (;@17;) 6 (;@16;) 7 (;@15;) 18 (;@4;) 8 (;@14;) 9 (;@13;) 12 (;@10;) 10 (;@12;) 13 (;@9;) 11 (;@11;) 18 (;@4;)
                                              end
                                              local.get 1
                                              local.get 11
                                              local.get 12
                                              i64.add
                                              f64.convert_i64_s
                                              local.get 5
                                              call $fn_549
                                              local.set 4
                                              br 17 (;@4;)
                                            end
                                            local.get 1
                                            local.get 12
                                            local.get 11
                                            i64.sub
                                            f64.convert_i64_s
                                            local.get 5
                                            call $fn_549
                                            local.set 4
                                            br 16 (;@4;)
                                          end
                                          local.get 1
                                          local.get 11
                                          local.get 12
                                          i64.mul
                                          f64.convert_i64_s
                                          local.get 5
                                          call $fn_549
                                          local.set 4
                                          br 15 (;@4;)
                                        end
                                        block  ;; label = @19
                                          local.get 12
                                          i64.const -9223372036854775808
                                          i64.ne
                                          br_if 0 (;@19;)
                                          local.get 11
                                          i64.const -1
                                          i64.ne
                                          br_if 0 (;@19;)
                                          local.get 0
                                          i32.load offset=8
                                          local.get 2
                                          i32.const 19
                                          i32.store offset=104
                                          local.get 2
                                          i32.const 26728
                                          i32.store offset=100
                                          local.get 2
                                          local.get 1
                                          i32.store offset=108
                                          local.get 2
                                          local.get 1
                                          i32.store offset=12
                                          local.get 2
                                          local.get 2
                                          i64.load offset=100 align=4
                                          i64.store
                                          local.get 2
                                          i32.const 12
                                          i32.add
                                          local.get 2
                                          call $fn_233
                                          br 15 (;@4;)
                                        end
                                        local.get 1
                                        local.get 12
                                        local.get 11
                                        i64.div_s
                                        f64.convert_i64_s
                                        local.get 5
                                        call $fn_549
                                        local.set 4
                                        br 14 (;@4;)
                                      end
                                      block  ;; label = @18
                                        local.get 12
                                        i64.const -9223372036854775808
                                        i64.ne
                                        br_if 0 (;@18;)
                                        local.get 11
                                        i64.const -1
                                        i64.ne
                                        br_if 0 (;@18;)
                                        local.get 0
                                        i32.load offset=8
                                        local.get 2
                                        i32.const 19
                                        i32.store offset=92
                                        local.get 2
                                        i32.const 26728
                                        i32.store offset=88
                                        local.get 2
                                        local.get 1
                                        i32.store offset=96
                                        local.get 2
                                        local.get 1
                                        i32.store offset=28
                                        local.get 2
                                        local.get 2
                                        i64.load offset=88 align=4
                                        i64.store offset=16
                                        local.get 2
                                        i32.const 28
                                        i32.add
                                        local.get 2
                                        i32.const 16
                                        i32.add
                                        call $fn_233
                                        br 14 (;@4;)
                                      end
                                      local.get 1
                                      local.get 12
                                      local.get 11
                                      i64.rem_s
                                      f64.convert_i64_s
                                      local.get 5
                                      call $fn_549
                                      local.set 4
                                      br 13 (;@4;)
                                    end
                                    local.get 1
                                    local.get 11
                                    local.get 12
                                    i64.and
                                    f64.convert_i64_s
                                    local.get 5
                                    call $fn_549
                                    local.set 4
                                    br 12 (;@4;)
                                  end
                                  local.get 1
                                  local.get 11
                                  local.get 12
                                  i64.or
                                  f64.convert_i64_s
                                  local.get 5
                                  call $fn_549
                                  local.set 4
                                  br 11 (;@4;)
                                end
                                local.get 1
                                local.get 11
                                local.get 12
                                i64.xor
                                f64.convert_i64_s
                                local.get 5
                                call $fn_549
                                local.set 4
                                br 10 (;@4;)
                              end
                              local.get 1
                              f64.const 0x1p+0 (;=1;)
                              f64.const 0x0p+0 (;=0;)
                              local.get 11
                              local.get 12
                              i64.eq
                              select
                              local.get 5
                              call $fn_549
                              local.set 4
                              br 9 (;@4;)
                            end
                            local.get 1
                            f64.const 0x1p+0 (;=1;)
                            f64.const 0x0p+0 (;=0;)
                            local.get 11
                            local.get 12
                            i64.ne
                            select
                            local.get 5
                            call $fn_549
                            local.set 4
                            br 8 (;@4;)
                          end
                          local.get 1
                          f64.const 0x1p+0 (;=1;)
                          f64.const 0x0p+0 (;=0;)
                          local.get 11
                          local.get 12
                          i64.lt_s
                          select
                          local.get 5
                          call $fn_549
                          local.set 4
                          br 7 (;@4;)
                        end
                        local.get 1
                        f64.const 0x1p+0 (;=1;)
                        f64.const 0x0p+0 (;=0;)
                        local.get 11
                        local.get 12
                        i64.le_s
                        select
                        local.get 5
                        call $fn_549
                        local.set 4
                        br 6 (;@4;)
                      end
                      local.get 1
                      f64.const 0x1p+0 (;=1;)
                      f64.const 0x0p+0 (;=0;)
                      local.get 11
                      local.get 12
                      i64.gt_s
                      select
                      local.get 5
                      call $fn_549
                      local.set 4
                      br 5 (;@4;)
                    end
                    local.get 1
                    f64.const 0x1p+0 (;=1;)
                    f64.const 0x0p+0 (;=0;)
                    local.get 11
                    local.get 12
                    i64.ge_s
                    select
                    local.get 5
                    call $fn_549
                    local.set 4
                    br 4 (;@4;)
                  end
                  local.get 11
                  i64.const 31
                  i64.le_u
                  if  ;; label = @8
                    local.get 1
                    local.get 12
                    local.get 11
                    i64.shl
                    f64.convert_i64_s
                    local.get 5
                    call $fn_549
                    local.set 4
                    br 4 (;@4;)
                  end
                  local.get 0
                  i32.load offset=8
                  local.get 2
                  i32.const 24
                  i32.store offset=80
                  local.get 2
                  i32.const 61581
                  i32.store offset=76
                  local.get 2
                  local.get 1
                  i32.store offset=84
                  local.get 2
                  local.get 1
                  i32.store offset=44
                  local.get 2
                  local.get 2
                  i64.load offset=76 align=4
                  i64.store offset=32
                  local.get 2
                  i32.const 44
                  i32.add
                  local.get 2
                  i32.const 32
                  i32.add
                  call $fn_233
                  br 3 (;@4;)
                end
                local.get 11
                i64.const 31
                i64.le_u
                if  ;; label = @7
                  local.get 1
                  local.get 12
                  local.get 11
                  i64.shr_s
                  f64.convert_i64_s
                  local.get 5
                  call $fn_549
                  local.set 4
                  br 3 (;@4;)
                end
                local.get 0
                i32.load offset=8
                local.get 2
                i32.const 24
                i32.store offset=68
                local.get 2
                i32.const 61581
                i32.store offset=64
                local.get 2
                local.get 1
                i32.store offset=72
                local.get 2
                local.get 1
                i32.store offset=60
                local.get 2
                local.get 2
                i64.load offset=64 align=4
                i64.store offset=48
                local.get 2
                i32.const 60
                i32.add
                local.get 2
                i32.const 48
                i32.add
                call $fn_233
                br 2 (;@4;)
              end
              local.get 8
              i32.load offset=8
              i32.const 41
              i32.ne
              br_if 0 (;@5;)
              local.get 8
              i32.load offset=12
              local.tee 4
              local.get 4
              i32.load
              i32.load offset=32
              call_indirect (type 1)
              br_if 0 (;@5;)
              local.get 7
              i32.load offset=8
              i32.const 41
              i32.ne
              br_if 0 (;@5;)
              local.get 7
              i32.load offset=12
              local.tee 4
              local.get 4
              i32.load
              i32.load offset=32
              call_indirect (type 1)
              br_if 0 (;@5;)
              local.get 7
              f64.load offset=16
              f32.demote_f64
              local.set 15
              local.get 8
              f64.load offset=16
              f32.demote_f64
              local.set 16
              i32.const 0
              local.set 4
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
                                  local.get 3
                                  i32.const 255
                                  i32.and
                                  br_table 0 (;@15;) 1 (;@14;) 2 (;@13;) 3 (;@12;) 11 (;@4;) 11 (;@4;) 11 (;@4;) 11 (;@4;) 11 (;@4;) 11 (;@4;) 11 (;@4;) 11 (;@4;) 11 (;@4;) 11 (;@4;) 11 (;@4;) 11 (;@4;) 4 (;@11;) 5 (;@10;) 8 (;@7;) 6 (;@9;) 9 (;@6;) 7 (;@8;) 11 (;@4;)
                                end
                                local.get 1
                                local.get 16
                                local.get 15
                                f32.add
                                f64.promote_f32
                                local.get 5
                                call $fn_549
                                local.set 4
                                br 10 (;@4;)
                              end
                              local.get 1
                              local.get 16
                              local.get 15
                              f32.sub
                              f64.promote_f32
                              local.get 5
                              call $fn_549
                              local.set 4
                              br 9 (;@4;)
                            end
                            local.get 1
                            local.get 16
                            local.get 15
                            f32.mul
                            f64.promote_f32
                            local.get 5
                            call $fn_549
                            local.set 4
                            br 8 (;@4;)
                          end
                          local.get 1
                          local.get 16
                          local.get 15
                          f32.div
                          f64.promote_f32
                          local.get 5
                          call $fn_549
                          local.set 4
                          br 7 (;@4;)
                        end
                        local.get 1
                        f64.const 0x1p+0 (;=1;)
                        f64.const 0x0p+0 (;=0;)
                        local.get 15
                        local.get 16
                        f32.eq
                        select
                        local.get 5
                        call $fn_549
                        local.set 4
                        br 6 (;@4;)
                      end
                      local.get 1
                      f64.const 0x1p+0 (;=1;)
                      f64.const 0x0p+0 (;=0;)
                      local.get 15
                      local.get 16
                      f32.ne
                      select
                      local.get 5
                      call $fn_549
                      local.set 4
                      br 5 (;@4;)
                    end
                    local.get 1
                    f64.const 0x1p+0 (;=1;)
                    f64.const 0x0p+0 (;=0;)
                    local.get 15
                    local.get 16
                    f32.lt
                    select
                    local.get 5
                    call $fn_549
                    local.set 4
                    br 4 (;@4;)
                  end
                  local.get 1
                  f64.const 0x1p+0 (;=1;)
                  f64.const 0x0p+0 (;=0;)
                  local.get 15
                  local.get 16
                  f32.le
                  select
                  local.get 5
                  call $fn_549
                  local.set 4
                  br 3 (;@4;)
                end
                local.get 1
                f64.const 0x1p+0 (;=1;)
                f64.const 0x0p+0 (;=0;)
                local.get 15
                local.get 16
                f32.gt
                select
                local.get 5
                call $fn_549
                local.set 4
                br 2 (;@4;)
              end
              local.get 1
              f64.const 0x1p+0 (;=1;)
              f64.const 0x0p+0 (;=0;)
              local.get 15
              local.get 16
              f32.ge
              select
              local.get 5
              call $fn_549
              local.set 4
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 3
              i32.const 255
              i32.and
              i32.const 2
              i32.ne
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 6
                local.get 6
                i32.load
                i32.load offset=108
                call_indirect (type 1)
                i32.eqz
                br_if 0 (;@6;)
                local.get 9
                local.get 9
                i32.load
                i32.load offset=108
                call_indirect (type 1)
                i32.eqz
                br_if 0 (;@6;)
                local.get 7
                i32.load offset=12
                local.set 3
                local.get 0
                local.get 1
                local.get 8
                local.get 7
                local.get 8
                i32.load offset=12
                local.tee 0
                local.get 0
                i32.load
                i32.load offset=48
                call_indirect (type 1)
                local.get 0
                local.get 0
                i32.load
                i32.load offset=52
                call_indirect (type 1)
                local.get 3
                local.get 3
                i32.load
                i32.load offset=48
                call_indirect (type 1)
                local.get 3
                local.get 3
                i32.load
                i32.load offset=52
                call_indirect (type 1)
                call $fn_3420
                local.set 4
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 6
                local.get 6
                i32.load
                i32.load offset=104
                call_indirect (type 1)
                i32.eqz
                br_if 0 (;@6;)
                local.get 9
                local.get 9
                i32.load
                i32.load offset=108
                call_indirect (type 1)
                i32.eqz
                br_if 0 (;@6;)
                local.get 7
                i32.load offset=12
                local.set 3
                local.get 0
                local.get 1
                local.get 8
                local.get 7
                local.get 8
                i32.load offset=12
                local.tee 0
                local.get 0
                i32.load
                i32.load offset=48
                call_indirect (type 1)
                i32.const 1
                local.get 3
                local.get 3
                i32.load
                i32.load offset=48
                call_indirect (type 1)
                local.get 3
                local.get 3
                i32.load
                i32.load offset=52
                call_indirect (type 1)
                call $fn_3420
                local.set 4
                br 2 (;@4;)
              end
              local.get 6
              local.get 6
              i32.load
              i32.load offset=108
              call_indirect (type 1)
              i32.eqz
              br_if 0 (;@5;)
              local.get 9
              local.get 9
              i32.load
              i32.load offset=104
              call_indirect (type 1)
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              i32.load offset=12
              local.set 3
              local.get 0
              local.get 1
              local.get 8
              local.get 7
              local.get 8
              i32.load offset=12
              local.tee 0
              local.get 0
              i32.load
              i32.load offset=48
              call_indirect (type 1)
              local.get 0
              local.get 0
              i32.load
              i32.load offset=52
              call_indirect (type 1)
              i32.const 1
              local.get 3
              local.get 3
              i32.load
              i32.load offset=48
              call_indirect (type 1)
              call $fn_3420
              local.set 4
              br 1 (;@4;)
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.load8_u offset=28
                i32.const 4
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 0 (;@6;) 1 (;@5;)
              end
              local.get 6
              local.get 9
              local.get 6
              i32.load
              i32.load offset=28
              call_indirect (type 3)
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 1
              local.get 8
              local.get 3
              local.get 7
              call $fn_3419
              local.set 4
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 9
              local.get 9
              i32.load
              i32.load offset=92
              call_indirect (type 1)
              i32.eqz
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 6
                i32.load8_u offset=28
                i32.const 4
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 0 (;@6;) 1 (;@5;)
              end
              local.get 6
              local.get 6
              i32.load
              i32.load offset=40
              call_indirect (type 1)
              local.tee 4
              local.get 9
              local.get 4
              i32.load
              i32.load offset=28
              call_indirect (type 3)
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 1
              local.get 8
              local.get 3
              local.get 0
              local.get 7
              local.get 8
              i32.load offset=12
              call $fn_5459
              local.tee 0
              call $fn_3419
              local.set 4
              local.get 0
              local.get 0
              i32.load
              i32.load offset=4
              call_indirect (type 0)
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 6
              local.get 6
              i32.load
              i32.load offset=92
              call_indirect (type 1)
              i32.eqz
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 9
                i32.load8_u offset=28
                i32.const 4
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 0 (;@6;) 1 (;@5;)
              end
              local.get 9
              local.get 9
              i32.load
              i32.load offset=40
              call_indirect (type 1)
              local.tee 4
              local.get 6
              local.get 4
              i32.load
              i32.load offset=28
              call_indirect (type 3)
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 1
              local.get 0
              local.get 8
              local.get 7
              i32.load offset=12
              call $fn_5459
              local.tee 0
              local.get 3
              local.get 7
              call $fn_3419
              local.set 4
              local.get 0
              local.get 0
              i32.load
              i32.load offset=4
              call_indirect (type 0)
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 6
              local.get 6
              i32.load
              i32.load offset=108
              call_indirect (type 1)
              if  ;; label = @6
                local.get 9
                local.get 9
                i32.load
                i32.load offset=108
                call_indirect (type 1)
                br_if 1 (;@5;)
              end
              local.get 6
              local.get 6
              i32.load
              i32.load offset=112
              call_indirect (type 1)
              if  ;; label = @6
                local.get 9
                local.get 9
                i32.load
                i32.load offset=112
                call_indirect (type 1)
                br_if 1 (;@5;)
              end
              i32.const 0
              local.set 4
              local.get 6
              local.get 6
              i32.load
              i32.load offset=120
              call_indirect (type 1)
              i32.eqz
              br_if 1 (;@4;)
              local.get 9
              local.get 9
              i32.load
              i32.load offset=120
              call_indirect (type 1)
              i32.eqz
              br_if 1 (;@4;)
            end
            i32.const 0
            local.set 4
            local.get 3
            i32.const 254
            i32.and
            i32.const 16
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.const 255
            i32.and
            i32.const 16
            i32.eq
            local.set 5
            block  ;; label = @5
              block  ;; label = @6
                local.get 8
                local.get 7
                local.get 8
                i32.load
                i32.load offset=12
                call_indirect (type 3)
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;)
              end
              local.get 3
              i32.const 255
              i32.and
              i32.const 16
              i32.ne
              local.set 5
            end
            local.get 0
            i32.load
            i32.load offset=96
            local.set 0
            i32.const 24
            call $fn_245
            local.tee 4
            local.get 0
            i32.store offset=12
            local.get 4
            i32.const 41
            i32.store offset=8
            local.get 4
            local.get 1
            i32.store offset=4
            local.get 4
            local.get 5
            f64.convert_i32_u
            f64.store offset=16
            local.get 4
            i32.const 929048
            i32.store
          end
          local.get 2
          i32.const 112
          i32.add
          global.set 0
          local.get 4
          local.set 6
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=4
        i32.load8_u offset=28
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        local.get 4
        i32.or
        i32.const 1
        i32.eq
        if  ;; label = @3
          i32.const 0
          local.set 4
          global.get 0
          i32.const 48
          i32.sub
          local.tee 9
          global.set 0
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 3
                          i32.const 255
                          i32.and
                          br_table 0 (;@11;) 2 (;@9;) 1 (;@10;) 3 (;@8;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 4 (;@7;) 4 (;@7;) 5 (;@6;) 6 (;@5;) 7 (;@4;)
                        end
                        block  ;; label = @11
                          local.get 8
                          i32.load offset=12
                          local.tee 2
                          local.get 2
                          i32.load
                          i32.load offset=92
                          call_indirect (type 1)
                          if  ;; label = @12
                            local.get 7
                            i32.load offset=12
                            local.tee 2
                            local.get 2
                            i32.load
                            i32.load offset=108
                            call_indirect (type 1)
                            br_if 1 (;@11;)
                          end
                          local.get 7
                          i32.load offset=12
                          local.tee 2
                          local.get 2
                          i32.load
                          i32.load offset=64
                          call_indirect (type 1)
                          local.tee 2
                          i32.const 0
                          i32.gt_s
                          if  ;; label = @12
                            i32.const 0
                            local.set 6
                            loop  ;; label = @13
                              local.get 9
                              i32.const 32
                              i32.add
                              local.get 7
                              local.get 6
                              local.get 7
                              i32.load
                              i32.load offset=20
                              call_indirect (type 4)
                              local.get 9
                              i32.load8_u offset=40
                              i32.const 1
                              i32.ne
                              br_if 2 (;@11;)
                              local.get 9
                              f64.load offset=32
                              f64.const 0x0p+0 (;=0;)
                              f64.ne
                              br_if 2 (;@11;)
                              local.get 6
                              i32.const 1
                              i32.add
                              local.tee 6
                              local.get 2
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 1
                          local.get 8
                          local.get 5
                          call $fn_1039
                          local.tee 4
                          br_if 7 (;@4;)
                        end
                        local.get 7
                        i32.load offset=12
                        local.tee 2
                        local.get 2
                        i32.load
                        i32.load offset=92
                        call_indirect (type 1)
                        if  ;; label = @11
                          i32.const 0
                          local.set 4
                          local.get 8
                          i32.load offset=12
                          local.tee 2
                          local.get 2
                          i32.load
                          i32.load offset=108
                          call_indirect (type 1)
                          br_if 7 (;@4;)
                        end
                        local.get 8
                        i32.load offset=12
                        local.tee 2
                        local.get 2
                        i32.load
                        i32.load offset=64
                        call_indirect (type 1)
                        local.tee 2
                        i32.const 0
                        i32.gt_s
                        if  ;; label = @11
                          i32.const 0
                          local.set 4
                          i32.const 0
                          local.set 6
                          loop  ;; label = @12
                            local.get 9
                            i32.const 32
                            i32.add
                            local.get 8
                            local.get 6
                            local.get 8
                            i32.load
                            i32.load offset=20
                            call_indirect (type 4)
                            local.get 9
                            i32.load8_u offset=40
                            i32.const 1
                            i32.ne
                            br_if 8 (;@4;)
                            local.get 9
                            f64.load offset=32
                            f64.const 0x0p+0 (;=0;)
                            f64.ne
                            br_if 8 (;@4;)
                            local.get 6
                            i32.const 1
                            i32.add
                            local.tee 6
                            local.get 2
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 1
                        local.get 7
                        local.get 5
                        call $fn_1039
                        local.set 4
                        br 6 (;@4;)
                      end
                      local.get 7
                      f64.const 0x1p+0 (;=1;)
                      call $fn_1527
                      if  ;; label = @10
                        local.get 1
                        local.get 8
                        local.get 5
                        call $fn_1039
                        local.tee 4
                        br_if 6 (;@4;)
                      end
                      local.get 8
                      f64.const 0x1p+0 (;=1;)
                      call $fn_1527
                      if  ;; label = @10
                        local.get 1
                        local.get 7
                        local.get 5
                        call $fn_1039
                        local.tee 4
                        br_if 6 (;@4;)
                      end
                      block  ;; label = @10
                        local.get 7
                        f64.const 0x0p+0 (;=0;)
                        call $fn_1527
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 8
                        call $fn_691
                        br_if 0 (;@10;)
                        local.get 1
                        local.get 5
                        call $fn_5458
                        local.set 4
                        br 6 (;@4;)
                      end
                      block  ;; label = @10
                        local.get 8
                        f64.const 0x0p+0 (;=0;)
                        call $fn_1527
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 7
                        call $fn_691
                        br_if 0 (;@10;)
                        local.get 1
                        local.get 5
                        call $fn_5458
                        local.set 4
                        br 6 (;@4;)
                      end
                      local.get 7
                      f64.const -0x1p+0 (;=-1;)
                      call $fn_1527
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        local.get 8
                        local.get 5
                        call $fn_5457
                        local.tee 4
                        br_if 6 (;@4;)
                      end
                      i32.const 0
                      local.set 4
                      local.get 8
                      f64.const -0x1p+0 (;=-1;)
                      call $fn_1527
                      i32.eqz
                      br_if 5 (;@4;)
                      local.get 0
                      local.get 1
                      local.get 7
                      local.get 5
                      call $fn_5457
                      local.set 4
                      br 5 (;@4;)
                    end
                    block  ;; label = @9
                      local.get 8
                      i32.load offset=12
                      local.tee 2
                      local.get 2
                      i32.load
                      i32.load offset=92
                      call_indirect (type 1)
                      if  ;; label = @10
                        local.get 7
                        i32.load offset=12
                        local.tee 2
                        local.get 2
                        i32.load
                        i32.load offset=108
                        call_indirect (type 1)
                        br_if 1 (;@9;)
                      end
                      local.get 7
                      i32.load offset=12
                      local.tee 2
                      local.get 2
                      i32.load
                      i32.load offset=64
                      call_indirect (type 1)
                      local.tee 2
                      i32.const 0
                      i32.gt_s
                      if  ;; label = @10
                        i32.const 0
                        local.set 6
                        loop  ;; label = @11
                          local.get 9
                          i32.const 32
                          i32.add
                          local.get 7
                          local.get 6
                          local.get 7
                          i32.load
                          i32.load offset=20
                          call_indirect (type 4)
                          local.get 9
                          i32.load8_u offset=40
                          i32.const 1
                          i32.ne
                          br_if 2 (;@9;)
                          local.get 9
                          f64.load offset=32
                          f64.const 0x0p+0 (;=0;)
                          f64.ne
                          br_if 2 (;@9;)
                          local.get 6
                          i32.const 1
                          i32.add
                          local.tee 6
                          local.get 2
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 1
                      local.get 8
                      local.get 5
                      call $fn_1039
                      local.tee 4
                      br_if 5 (;@4;)
                    end
                    block  ;; label = @9
                      local.get 7
                      i32.load offset=12
                      local.tee 2
                      local.get 2
                      i32.load
                      i32.load offset=92
                      call_indirect (type 1)
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 8
                      i32.load offset=12
                      local.tee 2
                      local.get 2
                      i32.load
                      i32.load offset=108
                      call_indirect (type 1)
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 0
                      local.set 4
                      br 5 (;@4;)
                    end
                    local.get 8
                    i32.load offset=12
                    local.tee 2
                    local.get 2
                    i32.load
                    i32.load offset=64
                    call_indirect (type 1)
                    local.tee 2
                    i32.const 0
                    i32.gt_s
                    if  ;; label = @9
                      i32.const 0
                      local.set 4
                      i32.const 0
                      local.set 6
                      loop  ;; label = @10
                        local.get 9
                        i32.const 32
                        i32.add
                        local.get 8
                        local.get 6
                        local.get 8
                        i32.load
                        i32.load offset=20
                        call_indirect (type 4)
                        local.get 9
                        i32.load8_u offset=40
                        i32.const 1
                        i32.ne
                        br_if 6 (;@4;)
                        local.get 9
                        f64.load offset=32
                        f64.const 0x0p+0 (;=0;)
                        f64.ne
                        br_if 6 (;@4;)
                        local.get 6
                        i32.const 1
                        i32.add
                        local.tee 6
                        local.get 2
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 1
                    local.get 7
                    local.get 5
                    call $fn_1039
                    local.tee 2
                    if  ;; label = @9
                      local.get 9
                      local.get 1
                      i32.store offset=4
                      local.get 9
                      local.get 1
                      i32.store offset=32
                      local.get 0
                      local.get 9
                      i32.const 4
                      i32.add
                      i32.const 1
                      local.get 2
                      call $fn_2057
                      local.tee 4
                      br_if 5 (;@4;)
                    end
                    i32.const 0
                    local.set 4
                    br 4 (;@4;)
                  end
                  block  ;; label = @8
                    local.get 8
                    i32.load offset=12
                    local.tee 2
                    local.get 2
                    i32.load
                    i32.load offset=92
                    call_indirect (type 1)
                    if  ;; label = @9
                      local.get 7
                      i32.load offset=12
                      local.tee 2
                      local.get 2
                      i32.load
                      i32.load offset=108
                      call_indirect (type 1)
                      br_if 1 (;@8;)
                    end
                    local.get 7
                    i32.load offset=12
                    local.tee 2
                    local.get 2
                    i32.load
                    i32.load offset=64
                    call_indirect (type 1)
                    local.tee 2
                    i32.const 0
                    i32.gt_s
                    if  ;; label = @9
                      i32.const 0
                      local.set 6
                      loop  ;; label = @10
                        local.get 9
                        i32.const 32
                        i32.add
                        local.get 7
                        local.get 6
                        local.get 7
                        i32.load
                        i32.load offset=20
                        call_indirect (type 4)
                        local.get 9
                        i32.load8_u offset=40
                        i32.const 1
                        i32.ne
                        br_if 2 (;@8;)
                        local.get 9
                        f64.load offset=32
                        f64.const 0x1p+0 (;=1;)
                        f64.ne
                        br_if 2 (;@8;)
                        local.get 6
                        i32.const 1
                        i32.add
                        local.tee 6
                        local.get 2
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 1
                    local.get 8
                    local.get 5
                    call $fn_1039
                    local.tee 4
                    br_if 4 (;@4;)
                  end
                  local.get 8
                  i32.load offset=12
                  local.tee 2
                  local.get 2
                  i32.load
                  i32.load offset=108
                  call_indirect (type 1)
                  if  ;; label = @8
                    i32.const 0
                    local.set 4
                    br 4 (;@4;)
                  end
                  i32.const 0
                  local.set 4
                  local.get 0
                  local.get 7
                  call $fn_5456
                  local.tee 2
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 9
                  local.get 1
                  i32.store offset=28
                  local.get 9
                  local.get 8
                  i32.load offset=4
                  local.tee 4
                  i32.store offset=32
                  local.get 8
                  i32.load
                  i32.load offset=24
                  local.set 5
                  local.get 9
                  local.get 4
                  i32.store offset=12
                  local.get 8
                  local.get 9
                  i32.const 12
                  i32.add
                  local.get 5
                  call_indirect (type 3)
                  local.set 4
                  local.get 9
                  local.get 9
                  i32.load offset=28
                  i32.store offset=8
                  local.get 0
                  local.get 9
                  i32.const 8
                  i32.add
                  local.get 4
                  i32.const 2
                  local.get 2
                  call $fn_828
                  local.set 4
                  br 3 (;@4;)
                end
                local.get 7
                i32.load offset=12
                local.tee 2
                local.get 2
                i32.load
                i32.load offset=64
                call_indirect (type 1)
                local.tee 2
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  i32.const 0
                  local.set 6
                  loop  ;; label = @8
                    local.get 9
                    i32.const 32
                    i32.add
                    local.get 7
                    local.get 6
                    local.get 7
                    i32.load
                    i32.load offset=20
                    call_indirect (type 4)
                    local.get 9
                    i32.load8_u offset=40
                    i32.const 1
                    i32.ne
                    br_if 4 (;@4;)
                    local.get 9
                    f64.load offset=32
                    f64.const 0x0p+0 (;=0;)
                    f64.ne
                    br_if 4 (;@4;)
                    local.get 6
                    i32.const 1
                    i32.add
                    local.tee 6
                    local.get 2
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 1
                local.get 8
                local.get 5
                call $fn_1039
                local.tee 2
                i32.eqz
                br_if 2 (;@4;)
                local.get 2
                i32.const 0
                i32.const 0
                call $fn_1036
                drop
                local.get 2
                local.set 4
                br 2 (;@4;)
              end
              local.get 7
              f64.const 0x1p+0 (;=1;)
              call $fn_1527
              i32.eqz
              br_if 1 (;@4;)
              local.get 1
              local.get 8
              local.get 5
              call $fn_1039
              local.tee 2
              i32.eqz
              br_if 1 (;@4;)
              local.get 2
              i32.const 0
              i32.const 0
              call $fn_1036
              drop
              local.get 2
              local.set 4
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 7
              i32.load offset=12
              local.tee 2
              local.get 2
              i32.load
              i32.load offset=64
              call_indirect (type 1)
              local.tee 2
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                i32.const 0
                local.set 6
                loop  ;; label = @7
                  local.get 9
                  i32.const 32
                  i32.add
                  local.get 7
                  local.get 6
                  local.get 7
                  i32.load
                  i32.load offset=20
                  call_indirect (type 4)
                  local.get 9
                  i32.load8_u offset=40
                  i32.const 1
                  i32.ne
                  br_if 2 (;@5;)
                  local.get 9
                  f64.load offset=32
                  f64.const 0x1p+0 (;=1;)
                  f64.ne
                  br_if 2 (;@5;)
                  local.get 6
                  i32.const 1
                  i32.add
                  local.tee 6
                  local.get 2
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 1
              local.get 8
              local.get 5
              call $fn_1039
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.const 0
              i32.const 0
              call $fn_1036
              drop
              br 1 (;@4;)
            end
            i32.const 0
            local.set 4
            local.get 0
            local.get 7
            call $fn_5456
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            local.get 1
            i32.store offset=24
            local.get 9
            local.get 8
            i32.load offset=4
            local.tee 4
            i32.store offset=32
            local.get 8
            i32.load
            i32.load offset=24
            local.set 5
            local.get 9
            local.get 4
            i32.store offset=20
            local.get 8
            local.get 9
            i32.const 20
            i32.add
            local.get 5
            call_indirect (type 3)
            local.set 4
            local.get 9
            local.get 9
            i32.load offset=24
            i32.store offset=16
            local.get 0
            local.get 9
            i32.const 16
            i32.add
            local.get 4
            i32.const 24
            local.get 2
            call $fn_828
            local.set 4
          end
          local.get 9
          i32.const 48
          i32.add
          global.set 0
          local.get 4
          local.tee 6
          br_if 2 (;@1;)
        end
        i32.const 0
        local.set 5
        global.get 0
        i32.const 32
        i32.sub
        local.tee 2
        global.set 0
        local.get 2
        local.get 3
        i32.store8 offset=23
        block  ;; label = @3
          local.get 3
          i32.const 255
          i32.and
          local.tee 3
          i32.const 25
          i32.ne
          local.get 3
          i32.const 3
          i32.ne
          i32.and
          br_if 0 (;@3;)
          local.get 8
          i32.load offset=12
          local.tee 3
          local.get 3
          i32.load
          i32.load offset=108
          call_indirect (type 1)
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=12
          local.tee 3
          local.get 3
          i32.load
          i32.load offset=92
          call_indirect (type 1)
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load8_u offset=23
          local.tee 3
          i32.const 32
          i32.lt_u
          i32.const -4161536
          local.get 3
          i32.shr_u
          i32.and
          local.set 4
          local.get 2
          local.get 1
          i32.store offset=16
          local.get 2
          local.get 8
          i32.load offset=4
          local.tee 1
          i32.store offset=28
          local.get 8
          i32.load
          i32.load offset=24
          local.set 3
          local.get 2
          local.get 1
          i32.store offset=12
          local.get 8
          local.get 2
          i32.const 12
          i32.add
          local.get 3
          call_indirect (type 3)
          local.set 5
          local.get 2
          local.get 7
          i32.load offset=4
          local.tee 6
          i32.store offset=24
          local.get 7
          i32.load offset=12
          local.tee 3
          local.get 3
          i32.load
          i32.load offset=32
          call_indirect (type 1)
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load
            i32.load offset=32
            call_indirect (type 1)
            drop
          end
          i32.const 24
          call $fn_245
          local.tee 1
          local.get 3
          i32.store offset=12
          local.get 1
          i32.const 41
          i32.store offset=8
          local.get 1
          local.get 6
          i32.store offset=4
          local.get 1
          i64.const 4607182418800017408
          i64.store offset=16
          local.get 1
          i32.const 929048
          i32.store
          local.get 2
          local.get 7
          i32.load offset=4
          local.tee 3
          i32.store offset=28
          local.get 7
          i32.load
          i32.load offset=24
          local.set 6
          local.get 2
          local.get 3
          i32.store offset=8
          local.get 7
          local.get 2
          i32.const 8
          i32.add
          local.get 6
          call_indirect (type 3)
          local.set 3
          local.get 2
          local.get 2
          i32.load offset=24
          i32.store offset=4
          local.get 0
          local.get 2
          i32.const 4
          i32.add
          local.get 1
          i32.const 3
          local.get 3
          call $fn_828
          local.set 1
          local.get 2
          local.get 2
          i32.load offset=16
          i32.store
          local.get 0
          local.get 2
          local.get 5
          i32.const 24
          i32.const 2
          local.get 4
          select
          local.get 1
          call $fn_828
          local.set 5
        end
        local.get 2
        i32.const 32
        i32.add
        global.set 0
        local.get 5
        local.tee 6
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 6
    end
    local.get 10
    i32.const 80
    i32.add
    global.set 0
    local.get 6)
  ;; Function 5461
  ;; Public source: SkRegion::RunHead::ensureWritable() | src/core/SkRegion.cpp | match: likely
  (func $fn_5461 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.atomic.load
        i32.const 2
        i32.lt_s
        if  ;; label = @3
          local.get 0
          local.set 2
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          local.tee 1
          i32.const 7
          i32.lt_s
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=8
          local.tee 4
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=12
          local.tee 5
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          local.get 1
          i32.const 536870908
          i32.ge_u
          br_if 2 (;@1;)
          local.get 1
          i32.const 2
          i32.shl
          i32.const 16
          i32.add
          i32.const 2
          call $fn_313
          local.tee 2
          i32.const 1
          i32.atomic.store
          local.get 2
          local.get 5
          i32.store offset=12
          local.get 2
          local.get 4
          i32.store offset=8
          local.get 2
          local.get 1
          i32.store offset=4
          local.get 0
          i32.load offset=4
          local.set 1
        end
        local.get 1
        i32.const 2
        i32.shl
        local.tee 1
        if  ;; label = @3
          local.get 2
          i32.const 16
          i32.add
          local.get 0
          i32.const 16
          i32.add
          local.get 1
          memory.copy
        end
        local.get 0
        i32.const 1
        i32.atomic.rmw.sub
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        call $free_if_nonzero_208
      end
      local.get 3
      i32.const 16
      i32.add
      global.set 0
      local.get 2
      return
    end
    local.get 3
    i32.const 88
    i32.store offset=4
    local.get 3
    i32.const 56146
    i32.store
    i32.const 122359
    local.get 3
    call $fn_231
    unreachable)
  ;; Function 5462
  ;; Public source: SkSL::MultiArgumentConstructor::argumentSpan() | src/sksl/codegen/SkSLSPIRVCodeGenerator.cpp (shared by several files) | match: exact
  ;; Initial table slot: 2223, 2224
  (func $fn_5462 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    i32.load offset=28
    local.tee 2
    i32.eqz
    if  ;; label = @1
      unreachable
    end
    local.get 1
    i32.load offset=24
    local.set 1
    local.get 0
    local.get 2
    i32.store offset=4
    local.get 0
    local.get 1
    i32.store)
  ;; Function 5463
  ;; Public source: std::__2::__unique_if<SkSL::ConstructorCompound>::__unique_single std::__2::make_unique[abi:nn190106]<SkSL::ConstructorCompound, SkSL::Position&, SkSL::Type const&, SkSL::ExpressionArray>(SkSL::Position&, SkSL::Type const&, SkSL::ExpressionArray&&) | src/sksl/codegen/SkSLSPIRVCodeGenerator.cpp (shared by several files) | match: likely
  (func $fn_5463 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    i32.const 36
    call $fn_245
    local.set 4
    local.get 0
    i32.load
    local.set 0
    local.get 3
    i64.const 17179869184
    i64.store offset=20 align=4
    local.get 3
    local.get 3
    i32.const 8
    i32.add
    i32.store offset=16
    local.get 3
    i32.const 16
    i32.add
    local.tee 5
    local.get 2
    i32.const 8
    i32.add
    call $fn_342
    local.get 3
    i64.const 17179869184
    i64.store offset=40 align=4
    local.get 3
    local.get 3
    i32.const 28
    i32.add
    i32.store offset=36
    local.get 3
    i32.const 36
    i32.add
    local.tee 2
    local.get 5
    call $fn_342
    local.get 4
    local.get 1
    i32.store offset=12
    local.get 4
    i32.const 29
    i32.store offset=8
    local.get 4
    local.get 0
    i32.store offset=4
    local.get 4
    local.get 4
    i32.const 16
    i32.add
    i32.store offset=24
    local.get 4
    i32.const 931304
    i32.store
    local.get 4
    i64.const 17179869184
    i64.store offset=28 align=4
    local.get 4
    i32.const 24
    i32.add
    local.get 2
    call $fn_342
    local.get 3
    i32.load offset=40
    local.tee 1
    if  ;; label = @1
      local.get 3
      i32.load offset=36
      local.tee 0
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 0
        i32.load
        local.set 1
        local.get 0
        i32.const 0
        i32.store
        local.get 1
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 0
        i32.const 4
        i32.add
        local.tee 0
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.load8_u offset=44
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 3
      i32.load offset=36
      call $free_if_nonzero_208
    end
    local.get 4
    i32.const 931256
    i32.store
    local.get 3
    i32.load offset=20
    local.tee 1
    if  ;; label = @1
      local.get 3
      i32.load offset=16
      local.tee 0
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 0
        i32.load
        local.set 1
        local.get 0
        i32.const 0
        i32.store
        local.get 1
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 0
        i32.const 4
        i32.add
        local.tee 0
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.load8_u offset=24
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 3
      i32.load offset=16
      call $free_if_nonzero_208
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0
    local.get 4)
  ;; Function 5464
  ;; Public source: SkSL::BinaryExpression::isAssignmentIntoVariable() | src/sksl/ir/SkSLBinaryExpression.cpp | match: exact
  (func $fn_5464 (type 1) (param i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    local.get 0
    i32.load8_u offset=20
    i32.store8 offset=15
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=15
        local.tee 2
        i32.const 32
        i32.lt_u
        i32.const -4161536
        local.get 2
        i32.shr_u
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 0
        i32.store offset=8
        local.get 0
        i32.load offset=16
        local.get 1
        i32.const 8
        i32.add
        i32.const 0
        call $fn_5420
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=8
        br 1 (;@1;)
      end
      i32.const 0
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5465
  ;; Public source: SkSL::BinaryExpression::Make(SkSL::Context const&, SkSL::Position, std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>, SkSL::Operator, std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>, SkSL::Type const*) | src/sksl/ir/SkSLBinaryExpression.cpp | match: exact
  (func $fn_5465 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 3
    i32.const 255
    i32.and
    i32.const 15
    i32.eq
    if  ;; label = @1
      local.get 2
      i32.load offset=12
      local.get 0
      local.get 4
      call $fn_3410
      drop
    end
    local.get 6
    local.get 1
    i32.load
    local.tee 1
    i32.store offset=8
    local.get 6
    local.get 1
    i32.store offset=12
    block  ;; label = @1
      local.get 0
      local.get 6
      i32.const 8
      i32.add
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      call $fn_5460
      local.tee 0
      i32.eqz
      if  ;; label = @2
        i32.const 28
        call $fn_245
        local.tee 0
        local.get 5
        i32.store offset=12
        local.get 0
        i32.const 25
        i32.store offset=8
        local.get 0
        local.get 1
        i32.store offset=4
        local.get 0
        local.get 4
        i32.store offset=24
        local.get 0
        local.get 3
        i32.store8 offset=20
        local.get 0
        local.get 2
        i32.store offset=16
        local.get 0
        i32.const 931168
        i32.store
        br 1 (;@1;)
      end
      local.get 4
      local.get 4
      i32.load
      i32.load offset=4
      call_indirect (type 0)
      local.get 2
      local.get 2
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 5466
  ;; Public source: SkSL::Variable::MakeScratchVariable(SkSL::Context const&, SkSL::Mangler&, std::__2::basic_string_view<char, std::__2::char_traits<char>>, SkSL::Type const*, SkSL::SymbolTable*, std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>) | src/sksl/ir/SkSLVariable.cpp | match: exact
  (func $fn_5466 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    local.get 4
    local.get 4
    i32.load
    i32.load offset=96
    call_indirect (type 1)
    if  ;; label = @1
      local.get 4
      local.get 4
      i32.load
      i32.load offset=100
      call_indirect (type 1)
      local.set 4
    end
    local.get 7
    local.get 3
    i64.load align=4
    local.tee 13
    i64.store
    local.get 7
    local.get 13
    i64.store offset=8
    local.get 7
    i32.const 20
    i32.add
    local.tee 3
    local.get 2
    local.get 7
    local.get 5
    call $fn_3430
    local.get 5
    local.get 3
    call $fn_2555
    local.set 3
    local.get 7
    i32.load8_s offset=31
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 7
      i32.load offset=28
      drop
      local.get 7
      i32.load offset=20
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=4
    i32.const 16777215
    local.set 8
    local.get 6
    if  ;; label = @1
      local.get 6
      i32.load offset=4
      local.set 8
    end
    local.get 3
    i32.load8_s offset=11
    local.set 9
    local.get 3
    i32.load
    local.get 5
    i32.load8_u offset=16
    local.set 11
    i32.const 40
    call $fn_245
    local.set 2
    local.get 3
    local.get 9
    i32.const 0
    i32.lt_s
    select
    local.tee 3
    call $fn_218
    local.set 9
    local.get 2
    local.get 4
    i32.store offset=20
    local.get 2
    local.get 9
    i32.store offset=16
    local.get 2
    local.get 3
    i32.store offset=12
    local.get 2
    i32.const 11
    i32.store offset=8
    local.get 2
    local.get 8
    i32.store offset=4
    local.get 2
    local.get 11
    i32.store8 offset=37
    local.get 2
    i32.const 2
    i32.store8 offset=36
    local.get 2
    i32.const 16777215
    i32.store offset=32
    local.get 2
    i64.const 0
    i64.store offset=24 align=4
    local.get 2
    i32.const 930912
    i32.store
    local.get 2
    local.get 4
    local.get 4
    i32.load
    i32.load offset=112
    call_indirect (type 1)
    if (result i32)  ;; label = @1
      local.get 4
      local.get 4
      i32.load
      i32.load offset=48
      call_indirect (type 1)
      local.set 12
      local.get 4
      local.get 4
      i32.load
      i32.load offset=40
      call_indirect (type 1)
    else
      local.get 4
    end
    local.get 12
    local.get 6
    call $fn_5468
    local.set 4
    local.get 0
    i32.load offset=4
    local.set 3
    local.get 0
    local.get 4
    i32.store offset=4
    local.get 3
    if  ;; label = @1
      local.get 3
      local.get 3
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 5
    local.get 1
    local.get 5
    local.get 2
    call $fn_531
    call $fn_969
    local.get 0
    local.get 2
    i32.store
    local.get 7
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 5467
  ;; Public source: SkSL::Variable::Make(SkSL::Position, SkSL::Position, SkSL::Layout const&, SkSL::ModifierFlags, SkSL::Type const*, std::__2::basic_string_view<char, std::__2::char_traits<char>>, std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>, bool, SkSL::VariableStorage) | src/sksl/ir/SkSLVariable.cpp | match: exact
  (func $fn_5467 (type 33) (param i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i64 i64)
    block  ;; label = @1
      block  ;; label = @2
        local.get 4
        local.get 4
        i32.load
        i32.load offset=40
        call_indirect (type 1)
        local.tee 9
        local.get 9
        i32.load
        i32.load offset=124
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 6
        i32.load offset=4
        local.get 6
        i32.load8_s offset=11
        local.tee 9
        local.get 9
        i32.const 0
        i32.lt_s
        select
        br_if 0 (;@2;)
        local.get 2
        i32.const 316448
        call $fn_3428
        br_if 1 (;@1;)
      end
      i32.const 108
      call $fn_245
      local.set 9
      local.get 6
      i32.load offset=8
      local.set 10
      local.get 0
      i32.load
      local.set 0
      local.get 5
      i64.load align=4
      local.set 11
      local.get 1
      i32.load
      local.set 1
      local.get 6
      i32.const 0
      i32.store offset=8
      local.get 6
      i64.load align=4
      local.set 12
      local.get 6
      i64.const 0
      i64.store align=4
      local.get 9
      local.get 7
      i32.store8 offset=37
      local.get 9
      local.get 1
      i32.store offset=32
      local.get 9
      local.get 3
      i32.store offset=28
      local.get 9
      i32.const 0
      i32.store offset=24
      local.get 9
      local.get 4
      i32.store offset=20
      local.get 9
      local.get 11
      i64.store offset=12 align=4
      local.get 9
      i32.const 11
      i32.store offset=8
      local.get 9
      i32.const 0
      i32.store offset=40
      local.get 9
      i32.const 930952
      i32.store
      local.get 9
      local.get 0
      i32.store offset=4
      local.get 9
      local.get 8
      i32.store8 offset=36
      local.get 9
      local.get 2
      v128.load align=4
      v128.store offset=44 align=4
      local.get 9
      local.get 2
      v128.load offset=16 align=4
      v128.store offset=60 align=4
      local.get 9
      local.get 2
      v128.load offset=32 align=4
      v128.store offset=76 align=4
      local.get 9
      local.get 2
      i32.load offset=48
      i32.store offset=92
      local.get 9
      local.get 10
      i32.store offset=104
      local.get 9
      local.get 12
      i64.store offset=96 align=4
      local.get 9
      return
    end
    i32.const 40
    call $fn_245
    local.set 2
    local.get 1
    i32.load
    local.set 1
    local.get 0
    i32.load
    local.set 0
    local.get 5
    i64.load align=4
    local.set 11
    local.get 2
    local.get 4
    i32.store offset=20
    local.get 2
    local.get 11
    i64.store offset=12 align=4
    local.get 2
    i32.const 11
    i32.store offset=8
    local.get 2
    local.get 0
    i32.store offset=4
    local.get 2
    local.get 7
    i32.store8 offset=37
    local.get 2
    local.get 8
    i32.store8 offset=36
    local.get 2
    local.get 1
    i32.store offset=32
    local.get 2
    local.get 3
    i32.store offset=28
    local.get 2
    i32.const 0
    i32.store offset=24
    local.get 2
    i32.const 930912
    i32.store
    local.get 2)
  ;; Function 5468
  ;; Public source: SkSL::VarDeclaration::Make(SkSL::Context const&, SkSL::Variable*, SkSL::Type const*, int, std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>) | src/sksl/ir/SkSLVarDeclarations.cpp | match: exact
  (func $fn_5468 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    i32.const 28
    call $fn_245
    local.set 4
    local.get 0
    i32.load offset=4
    local.set 5
    local.get 4
    i32.const 24
    i32.store offset=8
    local.get 4
    local.get 5
    i32.store offset=4
    local.get 4
    local.get 3
    i32.store offset=24
    local.get 4
    local.get 2
    i32.store offset=20
    local.get 4
    local.get 1
    i32.store offset=16
    local.get 4
    local.get 0
    i32.store offset=12
    local.get 4
    i32.const 930888
    i32.store
    local.get 0
    i32.load offset=24
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 4
      i32.store offset=24
    end
    local.get 4)
  ;; Function 5469
  ;; Public source: SkSL::(anonymous namespace)::check_valid_uniform_type(SkSL::Position, SkSL::Type const*, SkSL::Context const&, bool)::$_0::operator()() const | src/sksl/ir/SkSLVarDeclarations.cpp | match: exact
  (func $fn_5469 (type 0) (param i32)
    (local i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 1
    global.set 0
    local.get 0
    i32.load
    i32.load offset=8
    local.set 3
    local.get 1
    local.get 0
    i32.load offset=4
    i32.load
    i32.store offset=60
    local.get 0
    i32.load offset=8
    i32.load
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=100
    call_indirect (type 1)
    i64.load offset=12 align=4
    local.tee 5
    i64.const 9223372002495037440
    i64.lt_u
    if  ;; label = @1
      local.get 5
      i64.const 32
      i64.shr_u
      local.tee 6
      i32.wrap_i64
      local.set 0
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          i64.const 47244640256
          i64.ge_u
          if  ;; label = @4
            local.get 0
            i32.const 7
            i32.or
            local.tee 4
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 2
            local.get 1
            local.get 4
            i32.const 2147483647
            i32.sub
            i32.store offset=20
            local.get 1
            local.get 2
            i32.store offset=12
            local.get 1
            local.get 0
            i32.store offset=16
            br 1 (;@3;)
          end
          local.get 1
          local.get 6
          i64.store8 offset=23
          local.get 1
          i32.const 12
          i32.add
          local.set 2
          local.get 5
          i64.const 4294967296
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 5
        i32.wrap_i64
        local.get 0
        memory.copy
      end
      local.get 0
      local.get 2
      i32.add
      i32.const 0
      i32.store8
      local.get 1
      local.get 1
      i32.const 12
      i32.add
      i32.const 113346
      i32.const 19
      call $fn_260
      local.tee 0
      i32.load offset=8
      i32.store offset=32
      local.get 1
      local.get 0
      i64.load align=4
      i64.store offset=24
      local.get 0
      i64.const 0
      i64.store align=4
      local.get 0
      i32.const 0
      i32.store offset=8
      local.get 1
      local.get 1
      i32.const 24
      i32.add
      i32.const 49929
      i32.const 20
      call $fn_212
      local.tee 0
      i32.load offset=8
      i32.store offset=48
      local.get 1
      local.get 0
      i64.load align=4
      i64.store offset=40
      local.get 0
      i64.const 0
      i64.store align=4
      local.get 0
      i32.const 0
      i32.store offset=8
      local.get 1
      local.get 1
      i32.load offset=44
      local.get 1
      i32.load8_s offset=51
      local.tee 0
      local.get 0
      i32.const 0
      i32.lt_s
      local.tee 0
      select
      i32.store offset=56
      local.get 1
      local.get 1
      i32.load offset=40
      local.get 1
      i32.const 40
      i32.add
      local.get 0
      select
      i32.store offset=52
      local.get 1
      local.get 1
      i32.load offset=60
      i32.store offset=8
      local.get 1
      local.get 1
      i64.load offset=52 align=4
      i64.store
      local.get 3
      local.get 1
      i32.const 8
      i32.add
      local.get 1
      call $fn_233
      local.get 1
      i32.load8_s offset=51
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 1
        i32.load offset=48
        drop
        local.get 1
        i32.load offset=40
        call $free
      end
      local.get 1
      i32.load8_s offset=35
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 1
        i32.load offset=32
        drop
        local.get 1
        i32.load offset=24
        call $free
      end
      local.get 1
      i32.load8_s offset=23
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 1
        i32.load offset=20
        drop
        local.get 1
        i32.load offset=12
        call $free
      end
      local.get 1
      i32.const -64
      i32.sub
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 5470
  ;; Public source: SkSL::VarDeclaration::ErrorCheck(SkSL::Context const&, SkSL::Position, SkSL::Position, SkSL::Layout const&, SkSL::ModifierFlags, SkSL::Type const*, SkSL::Type const*, SkSL::VariableStorage) | src/sksl/ir/SkSLVarDeclarations.cpp | match: close
  (func $fn_5470 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 544
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    local.get 4
    i32.store offset=508
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 6
          local.get 6
          i32.load
          i32.load offset=40
          call_indirect (type 1)
          i32.load8_u offset=28
          local.tee 9
          i32.const 15
          i32.gt_u
          br_if 0 (;@3;)
          i32.const 1
          local.get 9
          i32.shl
          i32.const 58562
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 6
          i32.load
          i32.load offset=40
          call_indirect (type 1)
          local.get 7
          i32.eqz
          br_if 0 (;@3;)
          i32.load8_u offset=28
          i32.const 1
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=8
          local.get 8
          local.get 1
          i32.load
          i32.store offset=504
          local.get 6
          local.get 6
          i32.load
          i32.load offset=100
          call_indirect (type 1)
          i64.load offset=12 align=4
          local.tee 13
          i64.const 9223372002495037440
          i64.ge_u
          br_if 1 (;@2;)
          local.get 13
          i64.const 32
          i64.shr_u
          local.tee 14
          i32.wrap_i64
          local.set 4
          block  ;; label = @4
            block  ;; label = @5
              local.get 13
              i64.const 47244640256
              i64.ge_u
              if  ;; label = @6
                local.get 4
                i32.const 7
                i32.or
                local.tee 11
                i32.const 1
                i32.add
                call $allocate_or_abort_207
                local.set 9
                local.get 8
                local.get 11
                i32.const 2147483647
                i32.sub
                i32.store offset=476
                local.get 8
                local.get 9
                i32.store offset=468
                local.get 8
                local.get 4
                i32.store offset=472
                br 1 (;@5;)
              end
              local.get 8
              local.get 14
              i64.store8 offset=479
              local.get 8
              i32.const 468
              i32.add
              local.set 9
              local.get 13
              i64.const 4294967296
              i64.lt_u
              br_if 1 (;@4;)
            end
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            local.get 13
            i32.wrap_i64
            local.get 4
            memory.copy
          end
          local.get 4
          local.get 9
          i32.add
          i32.const 0
          i32.store8
          local.get 8
          local.get 8
          i32.const 468
          i32.add
          i32.const 113346
          i32.const 19
          call $fn_260
          local.tee 4
          i32.load offset=8
          i32.store offset=488
          local.get 8
          local.get 4
          i64.load align=4
          i64.store offset=480
          local.get 4
          i64.const 0
          i64.store align=4
          local.get 4
          i32.const 0
          i32.store offset=8
          local.get 8
          local.get 8
          i32.const 480
          i32.add
          i32.const 52581
          i32.const 16
          call $fn_212
          local.tee 4
          i32.load offset=8
          i32.store offset=536
          local.get 8
          local.get 4
          i64.load align=4
          i64.store offset=528
          local.get 4
          i64.const 0
          i64.store align=4
          local.get 4
          i32.const 0
          i32.store offset=8
          local.get 8
          local.get 8
          i32.load offset=532
          local.get 8
          i32.load8_s offset=539
          local.tee 4
          local.get 4
          i32.const 0
          i32.lt_s
          local.tee 4
          select
          i32.store offset=500
          local.get 8
          local.get 8
          i32.load offset=528
          local.get 8
          i32.const 528
          i32.add
          local.get 4
          select
          i32.store offset=496
          local.get 8
          local.get 8
          i32.load offset=504
          i32.store offset=276
          local.get 8
          local.get 8
          i64.load offset=496 align=4
          i64.store offset=264
          local.get 8
          i32.const 276
          i32.add
          local.get 8
          i32.const 264
          i32.add
          call $fn_233
          local.get 8
          i32.load8_s offset=539
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 8
            i32.load offset=536
            drop
            local.get 8
            i32.load offset=528
            call $free
          end
          local.get 8
          i32.load8_s offset=491
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 8
            i32.load offset=488
            drop
            local.get 8
            i32.load offset=480
            call $free
          end
          local.get 8
          i32.load8_s offset=479
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 8
            i32.load offset=476
            drop
            local.get 8
            i32.load offset=468
            call $free
          end
          local.get 8
          i32.load offset=508
          local.set 4
        end
        block  ;; label = @3
          local.get 4
          i32.const 16
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 6
          i32.load
          i32.load offset=108
          call_indirect (type 1)
          if  ;; label = @4
            local.get 0
            i32.load offset=8
            local.get 1
            i32.load
            local.set 9
            local.get 8
            i32.const 39
            i32.store offset=460
            local.get 8
            i32.const 59689
            i32.store offset=456
            local.get 8
            local.get 9
            i32.store offset=464
            local.get 8
            local.get 9
            i32.store offset=260
            local.get 8
            local.get 8
            i64.load offset=456 align=4
            i64.store offset=248
            local.get 8
            i32.const 260
            i32.add
            local.get 8
            i32.const 248
            i32.add
            call $fn_233
          end
          local.get 5
          local.get 5
          i32.load
          i32.load offset=116
          call_indirect (type 1)
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=8
          local.get 1
          i32.load
          local.set 9
          local.get 8
          i32.const 46
          i32.store offset=448
          local.get 8
          i32.const 59642
          i32.store offset=444
          local.get 8
          local.get 9
          i32.store offset=452
          local.get 8
          local.get 9
          i32.store offset=244
          local.get 8
          local.get 8
          i64.load offset=444 align=4
          i64.store offset=232
          local.get 8
          i32.const 244
          i32.add
          local.get 8
          i32.const 232
          i32.add
          call $fn_233
        end
        block  ;; label = @3
          local.get 4
          i32.const 32
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          local.get 5
          i32.load
          i32.load offset=116
          call_indirect (type 1)
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=8
          local.get 1
          i32.load
          local.set 5
          local.get 8
          i32.const 47
          i32.store offset=436
          local.get 8
          i32.const 59594
          i32.store offset=432
          local.get 8
          local.get 5
          i32.store offset=440
          local.get 8
          local.get 5
          i32.store offset=228
          local.get 8
          local.get 8
          i64.load offset=432 align=4
          i64.store offset=216
          local.get 8
          i32.const 228
          i32.add
          local.get 8
          i32.const 216
          i32.add
          call $fn_233
        end
        local.get 4
        i32.const 24
        i32.and
        i32.const 24
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.load offset=8
          local.get 1
          i32.load
          local.set 5
          local.get 8
          i32.const 36
          i32.store offset=424
          local.get 8
          i32.const 64829
          i32.store offset=420
          local.get 8
          local.get 5
          i32.store offset=428
          local.get 8
          local.get 5
          i32.store offset=212
          local.get 8
          local.get 8
          i64.load offset=420 align=4
          i64.store offset=200
          local.get 8
          i32.const 212
          i32.add
          local.get 8
          i32.const 200
          i32.add
          call $fn_233
        end
        local.get 4
        i32.const 1536
        i32.and
        i32.const 1536
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.load offset=8
          local.get 1
          i32.load
          local.set 5
          local.get 8
          i32.const 56
          i32.store offset=412
          local.get 8
          i32.const 65744
          i32.store offset=408
          local.get 8
          local.get 5
          i32.store offset=416
          local.get 8
          local.get 5
          i32.store offset=196
          local.get 8
          local.get 8
          i64.load offset=408 align=4
          i64.store offset=184
          local.get 8
          i32.const 196
          i32.add
          local.get 8
          i32.const 184
          i32.add
          call $fn_233
        end
        local.get 4
        i32.const 2056
        i32.and
        i32.const 2056
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.load offset=8
          local.get 1
          i32.load
          local.set 5
          local.get 8
          i32.const 40
          i32.store offset=400
          local.get 8
          i32.const 64788
          i32.store offset=396
          local.get 8
          local.get 5
          i32.store offset=404
          local.get 8
          local.get 5
          i32.store offset=180
          local.get 8
          local.get 8
          i64.load offset=396 align=4
          i64.store offset=168
          local.get 8
          i32.const 180
          i32.add
          local.get 8
          i32.const 168
          i32.add
          call $fn_233
        end
        block  ;; label = @3
          local.get 4
          i32.const 8192
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const 48
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=8
          local.get 1
          i32.load
          local.set 5
          local.get 8
          i32.const 48
          i32.store offset=388
          local.get 8
          i32.const 42767
          i32.store offset=384
          local.get 8
          local.get 5
          i32.store offset=392
          local.get 8
          local.get 5
          i32.store offset=164
          local.get 8
          local.get 8
          i64.load offset=384 align=4
          i64.store offset=152
          local.get 8
          i32.const 164
          i32.add
          local.get 8
          i32.const 152
          i32.add
          call $fn_233
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.const 8
              i32.and
              if  ;; label = @6
                local.get 8
                local.get 1
                i32.load
                i32.store offset=512
                local.get 8
                local.get 6
                i32.store offset=468
                local.get 8
                local.get 8
                i32.const 468
                i32.add
                i32.store offset=536
                local.get 8
                local.get 8
                i32.const 512
                i32.add
                i32.store offset=532
                local.get 8
                local.get 0
                i32.store offset=528
                local.get 0
                i32.load offset=4
                i32.load8_u offset=1
                i32.const 5
                i32.sub
                i32.const 255
                i32.and
                i32.const 7
                i32.le_u
                if  ;; label = @7
                  local.get 6
                  i32.load8_u offset=28
                  i32.const 13
                  i32.sub
                  i32.const 255
                  i32.and
                  i32.const 3
                  i32.lt_u
                  br_if 2 (;@5;)
                  block  ;; label = @8
                    local.get 6
                    local.get 6
                    i32.load
                    i32.load offset=40
                    call_indirect (type 1)
                    local.tee 4
                    local.get 4
                    i32.load
                    i32.load offset=32
                    call_indirect (type 1)
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 4
                    local.get 4
                    i32.load
                    i32.load offset=136
                    call_indirect (type 1)
                    i32.const 32
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 8
                    i32.load offset=468
                    local.tee 5
                    local.get 5
                    i32.load
                    i32.load offset=92
                    call_indirect (type 1)
                    br_if 3 (;@5;)
                    local.get 8
                    i32.load offset=468
                    local.tee 5
                    local.get 5
                    i32.load
                    i32.load offset=104
                    call_indirect (type 1)
                    br_if 3 (;@5;)
                  end
                  block  ;; label = @8
                    local.get 4
                    local.get 4
                    i32.load
                    i32.load offset=32
                    call_indirect (type 1)
                    br_if 0 (;@8;)
                    local.get 8
                    i32.load offset=468
                    local.tee 4
                    local.get 4
                    i32.load
                    i32.load offset=92
                    call_indirect (type 1)
                    br_if 3 (;@5;)
                    local.get 8
                    i32.load offset=468
                    local.tee 4
                    local.get 4
                    i32.load
                    i32.load offset=104
                    call_indirect (type 1)
                    br_if 3 (;@5;)
                    local.get 8
                    i32.load offset=468
                    local.tee 4
                    local.get 4
                    i32.load
                    i32.load offset=108
                    call_indirect (type 1)
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 8
                    i32.load offset=468
                    local.tee 4
                    local.get 4
                    i32.load
                    i32.load offset=52
                    call_indirect (type 1)
                    local.get 8
                    i32.load offset=468
                    local.tee 4
                    local.get 4
                    i32.load
                    i32.load offset=48
                    call_indirect (type 1)
                    i32.eq
                    br_if 3 (;@5;)
                  end
                  local.get 8
                  i32.const 528
                  i32.add
                  call $fn_5469
                  br 2 (;@5;)
                end
                local.get 8
                i32.const 16777215
                i32.store offset=524
                local.get 6
                local.get 8
                i32.const 524
                i32.add
                local.get 6
                i32.load
                i32.load offset=20
                call_indirect (type 3)
                br_if 1 (;@5;)
                local.get 8
                i32.const 528
                i32.add
                call $fn_5469
                local.get 8
                i32.load offset=524
                local.tee 4
                i32.const 16777215
                i32.and
                i32.const 16777215
                i32.eq
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=8
                local.get 8
                i32.const 10
                i32.store offset=484
                local.get 8
                i32.const 104769
                i32.store offset=480
                local.get 8
                local.get 4
                i32.store offset=520
                local.get 8
                local.get 4
                i32.store offset=148
                local.get 8
                local.get 8
                i64.load offset=480 align=4
                i64.store offset=136
                local.get 8
                i32.const 148
                i32.add
                local.get 8
                i32.const 136
                i32.add
                call $fn_233
                br 1 (;@5;)
              end
              local.get 6
              i32.const 28
              i32.add
              local.set 5
              local.get 6
              i32.load8_u offset=28
              i32.const 13
              i32.sub
              i32.const 255
              i32.and
              i32.const 3
              i32.ge_u
              br_if 2 (;@3;)
              local.get 0
              i32.load offset=8
              local.get 8
              local.get 1
              i32.load
              i32.store offset=380
              local.get 6
              local.get 6
              i32.load
              i32.load offset=100
              call_indirect (type 1)
              i64.load offset=12 align=4
              local.tee 13
              i64.const 9223372002495037440
              i64.ge_u
              br_if 3 (;@2;)
              local.get 13
              i64.const 32
              i64.shr_u
              local.tee 14
              i32.wrap_i64
              local.set 4
              block  ;; label = @6
                block  ;; label = @7
                  local.get 13
                  i64.const 47244640256
                  i64.ge_u
                  if  ;; label = @8
                    local.get 4
                    i32.const 7
                    i32.or
                    local.tee 11
                    i32.const 1
                    i32.add
                    call $allocate_or_abort_207
                    local.set 9
                    local.get 8
                    local.get 11
                    i32.const 2147483647
                    i32.sub
                    i32.store offset=476
                    local.get 8
                    local.get 9
                    i32.store offset=468
                    local.get 8
                    local.get 4
                    i32.store offset=472
                    br 1 (;@7;)
                  end
                  local.get 8
                  local.get 14
                  i64.store8 offset=479
                  local.get 8
                  i32.const 468
                  i32.add
                  local.set 9
                  local.get 13
                  i64.const 4294967296
                  i64.lt_u
                  br_if 1 (;@6;)
                end
                local.get 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 9
                local.get 13
                i32.wrap_i64
                local.get 4
                memory.copy
              end
              local.get 4
              local.get 9
              i32.add
              i32.const 0
              i32.store8
              local.get 8
              local.get 8
              i32.const 468
              i32.add
              i32.const 113346
              i32.const 19
              call $fn_260
              local.tee 4
              i32.load offset=8
              i32.store offset=488
              local.get 8
              local.get 4
              i64.load align=4
              i64.store offset=480
              local.get 4
              i64.const 0
              i64.store align=4
              local.get 4
              i32.const 0
              i32.store offset=8
              local.get 8
              local.get 8
              i32.const 480
              i32.add
              i32.const 49911
              i32.const 17
              call $fn_212
              local.tee 4
              i32.load offset=8
              i32.store offset=536
              local.get 8
              local.get 4
              i64.load align=4
              i64.store offset=528
              local.get 4
              i64.const 0
              i64.store align=4
              local.get 4
              i32.const 0
              i32.store offset=8
              local.get 8
              local.get 8
              i32.load offset=532
              local.get 8
              i32.load8_s offset=539
              local.tee 4
              local.get 4
              i32.const 0
              i32.lt_s
              local.tee 4
              select
              i32.store offset=376
              local.get 8
              local.get 8
              i32.load offset=528
              local.get 8
              i32.const 528
              i32.add
              local.get 4
              select
              i32.store offset=372
              local.get 8
              local.get 8
              i32.load offset=380
              i32.store offset=132
              local.get 8
              local.get 8
              i64.load offset=372 align=4
              i64.store offset=120
              local.get 8
              i32.const 132
              i32.add
              local.get 8
              i32.const 120
              i32.add
              call $fn_233
              local.get 8
              i32.load8_s offset=539
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 8
                i32.load offset=536
                drop
                local.get 8
                i32.load offset=528
                call $free
              end
              local.get 8
              i32.load8_s offset=491
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 8
                i32.load offset=488
                drop
                local.get 8
                i32.load offset=480
                call $free
              end
              local.get 8
              i32.load8_s offset=479
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 8
                i32.load offset=476
                drop
                local.get 8
                i32.load offset=468
                call $free
              end
              local.get 6
              i32.load8_u offset=28
              i32.const 13
              i32.sub
              i32.const 255
              i32.and
              i32.const 2
              i32.gt_u
              br_if 2 (;@3;)
              br 1 (;@4;)
            end
            local.get 6
            i32.const 28
            i32.add
            local.set 5
            local.get 6
            i32.load8_u offset=28
            i32.const 13
            i32.sub
            i32.const 255
            i32.and
            i32.const 3
            i32.ge_u
            br_if 1 (;@3;)
          end
          local.get 0
          i32.load offset=4
          i32.load8_u offset=1
          i32.const 11
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=8
          local.get 1
          i32.load
          local.set 4
          local.get 8
          i32.const 48
          i32.store offset=364
          local.get 8
          i32.const 33853
          i32.store offset=360
          local.get 8
          local.get 4
          i32.store offset=368
          local.get 8
          local.get 4
          i32.store offset=116
          local.get 8
          local.get 8
          i64.load offset=360 align=4
          i64.store offset=104
          local.get 8
          i32.const 116
          i32.add
          local.get 8
          i32.const 104
          i32.add
          call $fn_233
        end
        block  ;; label = @3
          local.get 6
          local.get 6
          i32.load
          i32.load offset=148
          call_indirect (type 1)
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          i32.load offset=508
          local.tee 4
          i32.const 8192
          i32.and
          br_if 0 (;@3;)
          local.get 4
          i32.const 2560
          i32.and
          i32.const 2048
          i32.eq
          local.get 7
          i32.const 1
          i32.eq
          local.get 6
          local.get 6
          i32.load
          i32.load offset=124
          call_indirect (type 1)
          select
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=8
          local.get 1
          i32.load
          local.set 4
          local.get 8
          i32.const 77
          i32.store offset=352
          local.get 8
          i32.const 35398
          i32.store offset=348
          local.get 8
          local.get 4
          i32.store offset=356
          local.get 8
          local.get 4
          i32.store offset=100
          local.get 8
          local.get 8
          i64.load offset=348 align=4
          i64.store offset=88
          local.get 8
          i32.const 100
          i32.add
          local.get 8
          i32.const 88
          i32.add
          call $fn_233
        end
        block  ;; label = @3
          local.get 3
          i32.load8_u
          i32.const 8
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          i32.load8_u offset=1
          i32.const 5
          i32.sub
          i32.const 255
          i32.and
          i32.const 8
          i32.ge_u
          if  ;; label = @4
            local.get 0
            i32.load offset=8
            local.get 1
            i32.load
            local.set 4
            local.get 8
            i32.const 52
            i32.store offset=340
            local.get 8
            i32.const 33013
            i32.store offset=336
            local.get 8
            local.get 4
            i32.store offset=344
            local.get 8
            local.get 4
            i32.store offset=84
            local.get 8
            local.get 8
            i64.load offset=336 align=4
            i64.store offset=72
            local.get 8
            i32.const 84
            i32.add
            local.get 8
            i32.const 72
            i32.add
            call $fn_233
          end
          local.get 8
          i32.load8_u offset=508
          i32.const 8
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=8
            local.get 1
            i32.load
            local.set 4
            local.get 8
            i32.const 56
            i32.store offset=328
            local.get 8
            i32.const 36298
            i32.store offset=324
            local.get 8
            local.get 4
            i32.store offset=332
            local.get 8
            local.get 4
            i32.store offset=68
            local.get 8
            local.get 8
            i64.load offset=324 align=4
            i64.store offset=56
            local.get 8
            i32.const 68
            i32.add
            local.get 8
            i32.const 56
            i32.add
            call $fn_233
          end
          block  ;; label = @4
            local.get 6
            local.get 6
            i32.load
            i32.load offset=104
            call_indirect (type 1)
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            local.get 6
            i32.load
            i32.load offset=40
            call_indirect (type 1)
            local.tee 4
            local.get 4
            i32.load
            i32.load offset=32
            call_indirect (type 1)
            br_if 0 (;@4;)
            local.get 6
            local.get 6
            i32.load
            i32.load offset=48
            call_indirect (type 1)
            i32.const 3
            i32.eq
            br_if 1 (;@3;)
            local.get 6
            local.get 6
            i32.load
            i32.load offset=48
            call_indirect (type 1)
            i32.const 4
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 0
          i32.load offset=8
          local.get 8
          local.get 1
          i32.load
          i32.store offset=320
          local.get 6
          local.get 6
          i32.load
          i32.load offset=100
          call_indirect (type 1)
          i64.load offset=12 align=4
          local.tee 13
          i64.const 9223372002495037440
          i64.ge_u
          br_if 1 (;@2;)
          local.get 13
          i64.const 32
          i64.shr_u
          local.tee 14
          i32.wrap_i64
          local.set 4
          block  ;; label = @4
            block  ;; label = @5
              local.get 13
              i64.const 47244640256
              i64.ge_u
              if  ;; label = @6
                local.get 4
                i32.const 7
                i32.or
                local.tee 11
                i32.const 1
                i32.add
                call $allocate_or_abort_207
                local.set 9
                local.get 8
                local.get 11
                i32.const 2147483647
                i32.sub
                i32.store offset=476
                local.get 8
                local.get 9
                i32.store offset=468
                local.get 8
                local.get 4
                i32.store offset=472
                br 1 (;@5;)
              end
              local.get 8
              local.get 14
              i64.store8 offset=479
              local.get 8
              i32.const 468
              i32.add
              local.set 9
              local.get 13
              i64.const 4294967296
              i64.lt_u
              br_if 1 (;@4;)
            end
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            local.get 13
            i32.wrap_i64
            local.get 4
            memory.copy
          end
          local.get 4
          local.get 9
          i32.add
          i32.const 0
          i32.store8
          local.get 8
          local.get 8
          i32.const 468
          i32.add
          i32.const 113310
          i32.const 55
          call $fn_260
          local.tee 4
          i32.load offset=8
          i32.store offset=488
          local.get 8
          local.get 4
          i64.load align=4
          i64.store offset=480
          local.get 4
          i64.const 0
          i64.store align=4
          local.get 4
          i32.const 0
          i32.store offset=8
          local.get 8
          local.get 8
          i32.const 480
          i32.add
          i32.const 113991
          i32.const 1
          call $fn_212
          local.tee 4
          i32.load offset=8
          i32.store offset=536
          local.get 8
          local.get 4
          i64.load align=4
          i64.store offset=528
          local.get 4
          i64.const 0
          i64.store align=4
          local.get 4
          i32.const 0
          i32.store offset=8
          local.get 8
          local.get 8
          i32.load offset=532
          local.get 8
          i32.load8_s offset=539
          local.tee 4
          local.get 4
          i32.const 0
          i32.lt_s
          local.tee 4
          select
          i32.store offset=316
          local.get 8
          local.get 8
          i32.load offset=528
          local.get 8
          i32.const 528
          i32.add
          local.get 4
          select
          i32.store offset=312
          local.get 8
          local.get 8
          i32.load offset=320
          i32.store offset=52
          local.get 8
          local.get 8
          i64.load offset=312 align=4
          i64.store offset=40
          local.get 8
          i32.const 52
          i32.add
          local.get 8
          i32.const 40
          i32.add
          call $fn_233
          local.get 8
          i32.load8_s offset=539
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 8
            i32.load offset=536
            drop
            local.get 8
            i32.load offset=528
            call $free
          end
          local.get 8
          i32.load8_s offset=491
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 8
            i32.load offset=488
            drop
            local.get 8
            i32.load offset=480
            call $free
          end
          local.get 8
          i32.load8_s offset=479
          i32.const 0
          i32.ge_s
          br_if 0 (;@3;)
          local.get 8
          i32.load offset=476
          drop
          local.get 8
          i32.load offset=468
          call $free
        end
        block  ;; label = @3
          block (result i32)  ;; label = @4
            i32.const 452
            local.get 7
            br_if 0 (;@4;)
            drop
            i32.const 460
            local.get 0
            i32.load offset=4
            i32.load8_u offset=1
            i32.const 5
            i32.sub
            i32.const 255
            i32.and
            i32.const 8
            i32.lt_u
            br_if 0 (;@4;)
            drop
            i32.const 460
            local.set 9
            local.get 6
            local.get 6
            i32.load
            i32.load offset=124
            call_indirect (type 1)
            if  ;; label = @5
              local.get 8
              i32.load offset=508
              local.set 9
              local.get 8
              i32.const 528
              i32.add
              local.get 6
              local.get 6
              i32.load
              i32.load offset=72
              call_indirect (type 2)
              local.get 8
              i32.load offset=532
              local.get 9
              i32.const 20
              i32.shl
              i32.const 31
              i32.shr_s
              i32.add
              local.tee 11
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                i32.const 0
                local.set 4
                loop  ;; label = @7
                  local.get 4
                  local.get 8
                  i32.load offset=532
                  i32.ge_u
                  br_if 6 (;@1;)
                  local.get 4
                  i32.const 72
                  i32.mul
                  local.tee 10
                  local.get 8
                  i32.load offset=528
                  i32.add
                  i32.load offset=68
                  local.tee 12
                  local.get 12
                  i32.load
                  i32.load offset=116
                  call_indirect (type 1)
                  if  ;; label = @8
                    local.get 4
                    local.get 8
                    i32.load offset=532
                    i32.ge_u
                    br_if 7 (;@1;)
                    local.get 8
                    i32.load offset=528
                    local.get 10
                    i32.add
                    i32.load
                    local.set 10
                    local.get 0
                    i32.load offset=8
                    local.get 8
                    i32.const 56
                    i32.store offset=304
                    local.get 8
                    i32.const 53471
                    i32.store offset=300
                    local.get 8
                    local.get 10
                    i32.store offset=308
                    local.get 8
                    local.get 10
                    i32.store offset=36
                    local.get 8
                    local.get 8
                    i64.load offset=300 align=4
                    i64.store offset=24
                    local.get 8
                    i32.const 36
                    i32.add
                    local.get 8
                    i32.const 24
                    i32.add
                    call $fn_233
                  end
                  local.get 4
                  i32.const 1
                  i32.add
                  local.tee 4
                  local.get 11
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              i32.const 4044
              i32.const 2508
              local.get 9
              i32.const 2048
              i32.and
              select
              local.set 9
            end
            local.get 9
            local.get 9
            i32.const 48
            i32.or
            local.get 5
            i32.load8_u
            local.tee 4
            i32.const 15
            i32.le_u
            i32.const 0
            i32.const 1
            local.get 4
            i32.shl
            i32.const 58562
            i32.and
            select
            select
            local.set 9
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=4
                i32.load8_u offset=1
                br_table 0 (;@6;) 1 (;@5;) 1 (;@5;) 0 (;@6;) 1 (;@5;)
              end
              local.get 6
              local.get 6
              i32.load
              i32.load offset=120
              call_indirect (type 1)
              i32.eqz
              br_if 0 (;@5;)
              local.get 9
              local.get 9
              i32.const 4096
              i32.or
              local.get 6
              local.get 6
              i32.load
              i32.load offset=124
              call_indirect (type 1)
              select
              local.set 9
            end
            local.get 0
            i32.load offset=4
            i32.load8_u offset=1
            i32.const 2
            i32.eq
            if  ;; label = @5
              local.get 5
              i32.load8_u
              local.tee 4
              i32.const 15
              i32.le_u
              i32.const 0
              i32.const 1
              local.get 4
              i32.shl
              i32.const 58560
              i32.and
              select
              br_if 2 (;@3;)
              local.get 9
              i32.const 8192
              i32.or
              local.set 9
              br 2 (;@3;)
            end
            local.get 9
            i32.const 3
            i32.or
          end
          local.set 9
          local.get 5
          i32.load8_u
          local.set 4
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.const 255
            i32.and
            i32.const 10
            i32.ne
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 6
              local.get 6
              i32.load
              i32.load offset=80
              call_indirect (type 1)
              i32.const 6
              i32.eq
              br_if 0 (;@5;)
              local.get 6
              local.get 6
              i32.load
              i32.load offset=132
              call_indirect (type 1)
              i32.const 2
              i32.ne
              if  ;; label = @6
                local.get 6
                local.get 6
                i32.load
                i32.load offset=132
                call_indirect (type 1)
                i32.const 3
                i32.ne
                br_if 1 (;@5;)
              end
              i32.const -1
              local.set 4
              local.get 3
              i32.load8_u offset=2
              i32.const 14
              i32.and
              br_if 2 (;@3;)
              local.get 0
              i32.load offset=8
              local.get 1
              i32.load
              local.set 1
              local.get 8
              i32.const 44
              i32.store offset=292
              local.get 8
              i32.const 32074
              i32.store offset=288
              local.get 8
              local.get 1
              i32.store offset=296
              local.get 8
              local.get 1
              i32.store offset=20
              local.get 8
              local.get 8
              i64.load offset=288 align=4
              i64.store offset=8
              local.get 8
              i32.const 20
              i32.add
              local.get 8
              i32.const 8
              i32.add
              call $fn_233
              br 2 (;@3;)
            end
            local.get 5
            i32.load8_u
            i32.const 10
            i32.ne
            br_if 0 (;@4;)
            local.get 6
            local.get 6
            i32.load
            i32.load offset=80
            call_indirect (type 1)
            i32.const 6
            i32.eq
            br_if 0 (;@4;)
            i32.const -1
            local.set 4
            local.get 6
            local.get 6
            i32.load
            i32.load offset=132
            call_indirect (type 1)
            i32.const 1
            i32.eq
            br_if 1 (;@3;)
          end
          i32.const -917505
          local.set 4
        end
        i32.const 1
        local.set 1
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                i32.load8_u
                i32.const 6
                i32.sub
                br_table 3 (;@3;) 0 (;@6;) 1 (;@5;) 1 (;@5;) 2 (;@4;) 1 (;@5;)
              end
              local.get 4
              i32.const -129
              i32.and
              local.set 4
              br 2 (;@3;)
            end
            local.get 4
            i32.const -385
            i32.and
            local.set 4
            local.get 6
            local.get 6
            i32.load
            i32.load offset=124
            call_indirect (type 1)
            local.set 1
            br 1 (;@3;)
          end
          local.get 4
          i32.const -257
          i32.and
          local.set 4
        end
        block  ;; label = @3
          local.get 7
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 8
            i32.load8_u offset=508
            i32.const 8
            i32.and
            i32.eqz
            i32.or
            br_if 1 (;@3;)
          end
          local.get 4
          i32.const -123969
          i32.and
          local.set 4
        end
        local.get 4
        i32.const 8
        i32.and
        local.get 4
        local.get 0
        i32.load offset=4
        local.tee 1
        i32.load8_u offset=1
        i32.const 5
        i32.sub
        i32.const 255
        i32.and
        i32.const 8
        i32.lt_u
        select
        local.set 6
        block  ;; label = @3
          local.get 3
          i32.load16_u
          i32.const 1088
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 8
            i32.load8_u offset=508
            i32.const 48
            i32.and
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 6
          i32.const -3
          i32.and
          local.set 6
        end
        local.get 1
        i32.load8_u
        local.set 4
        local.get 8
        local.get 2
        i32.load
        local.tee 1
        i32.store offset=4
        local.get 8
        local.get 1
        i32.store offset=284
        local.get 8
        i32.const 508
        i32.add
        local.get 0
        local.get 8
        i32.const 4
        i32.add
        local.get 9
        call $fn_3432
        local.get 8
        local.get 1
        i32.store
        local.get 8
        local.get 1
        i32.store offset=280
        local.get 3
        local.get 0
        local.get 8
        local.get 6
        local.get 6
        i32.const -2049
        i32.and
        local.get 4
        select
        call $fn_3429
        local.get 8
        i32.const 544
        i32.add
        global.set 0
        return
      end
      call $fn_225
    end
    unreachable)
  ;; Function 5471
  ;; Public source: SkSL::Analysis::IsConstantExpression(SkSL::Expression const&) | src/sksl/analysis/SkSLIsConstantExpression.cpp | match: exact
  (func $fn_5471 (type 1) (param i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 0
    i32.store offset=12
    local.get 1
    i32.const 930816
    i32.store offset=8
    local.get 1
    i32.const 8
    i32.add
    local.get 0
    call $fn_3427
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    i32.const 1
    i32.xor)
  ;; Function 5472
  ;; Public source: SkSL::Layout::description() const | src/sksl/ir/SkSLLayout.cpp | match: exact
  (func $fn_5472 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    local.get 1
    call $fn_1532
    local.get 0
    i32.load offset=4
    local.get 0
    i32.load8_s offset=11
    local.tee 1
    local.get 1
    i32.const 0
    i32.lt_s
    local.tee 2
    select
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.sub
      local.set 1
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.store offset=4
          local.get 0
          i32.load
          local.set 0
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.const 127
        i32.and
        i32.store8 offset=11
      end
      local.get 0
      local.get 1
      i32.add
      i32.const 0
      i32.store8
    end)
  ;; Function 5473
  ;; Public source: SkSL::FindIntrinsicKind(std::__2::basic_string_view<char, std::__2::char_traits<char>>) | src/sksl/SkSLIntrinsicList.cpp | match: close
  (func $fn_5473 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 1440
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i64.load align=4
      local.tee 11
      i64.const 4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 11
      i32.wrap_i64
      local.tee 1
      i32.load8_u
      i32.const 36
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 11
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 0
      local.get 1
      i32.const 1
      i32.add
      i32.store
    end
    block  ;; label = @1
      i32.const 1853616
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853616
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 16
      i32.add
      local.tee 1
      i32.const 929216
      i32.const 1404
      memory.copy
      local.get 2
      i32.const 117
      i32.store offset=1424
      local.get 2
      local.get 1
      i32.store offset=1420
      local.get 2
      local.get 2
      i64.load offset=1420 align=4
      i64.store offset=8
      i32.const 1853604
      local.get 2
      i32.const 1428
      i32.add
      local.get 2
      i32.const 8
      i32.add
      call $fn_2564
      local.tee 1
      call $fn_2563
      local.get 1
      call $fn_2562
      i32.const 1853616
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i64.load align=4
    local.tee 11
    i32.wrap_i64
    local.tee 5
    local.get 11
    i64.const 32
    i64.shr_u
    local.tee 11
    i32.wrap_i64
    local.tee 6
    i32.const 0
    call $fn_250
    local.set 0
    i32.const 255
    local.set 3
    block  ;; label = @1
      i32.const 1853608
      i32.load
      local.tee 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 1
      local.get 0
      local.get 0
      i32.const 1
      i32.le_u
      select
      local.tee 7
      local.get 1
      i32.const 1
      i32.sub
      i32.and
      local.set 0
      i32.const 1853612
      i32.load
      local.set 8
      loop  ;; label = @2
        local.get 8
        local.get 0
        i32.const 4
        i32.shl
        i32.add
        local.tee 4
        i32.load
        local.tee 9
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 7
            local.get 9
            i32.ne
            br_if 0 (;@4;)
            local.get 11
            local.get 4
            i64.load offset=4 align=4
            local.tee 12
            i64.const 32
            i64.shr_u
            i64.ne
            br_if 0 (;@4;)
            local.get 5
            local.get 12
            i32.wrap_i64
            local.get 6
            call $fn_219
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 1
          i32.const 0
          local.get 0
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.set 0
          local.get 10
          i32.const 1
          i32.add
          local.tee 10
          local.get 1
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 4
      i32.load8_s offset=12
      local.set 3
    end
    local.get 2
    i32.const 1440
    i32.add
    global.set 0
    local.get 3
    i32.extend8_s)
  ;; Function 5474
  ;; Public source: skia_private::THashTable<skia_private::THashMap<std::__2::basic_string_view<char, std::__2::char_traits<char>>, SkSL::IntrinsicKind, SkGoodHash>::Pair, std::__2::basic_string_view<char, std::__2::char_traits<char>>, skia_private::THashMap<std::__2::basic_string_view<char, std::__2::char_traits<char>>, SkSL::IntrinsicKind, SkGoodHash>::Pair>::resize(int) | src/sksl/SkSLIntrinsicList.cpp | match: exact
  (func $fn_5474 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 v128)
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=4
    local.set 12
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.load offset=8
    local.set 6
    i32.const -1
    local.get 1
    i32.const 4
    i32.shl
    local.tee 7
    i32.const 4
    i32.or
    local.get 1
    i32.const 268435455
    i32.gt_u
    select
    call $allocate_or_abort_207
    local.tee 4
    local.get 1
    i32.store
    local.get 4
    i32.const 4
    i32.add
    local.set 4
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.set 2
      local.get 1
      i32.const 7
      i32.and
      local.tee 8
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.const 0
          i32.store
          local.get 2
          i32.const 16
          i32.add
          local.set 2
          local.get 9
          i32.const 1
          i32.add
          local.tee 9
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.const 1
      i32.sub
      i32.const 268435455
      i32.and
      i32.const 7
      i32.lt_u
      br_if 0 (;@1;)
      local.get 4
      local.get 7
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 2
        i32.const 0
        i32.store offset=112
        local.get 2
        i32.const 0
        i32.store offset=96
        local.get 2
        i32.const 0
        i32.store offset=80
        local.get 2
        i32.const 0
        i32.store offset=64
        local.get 2
        i32.const 0
        i32.store offset=48
        local.get 2
        i32.const 0
        i32.store offset=32
        local.get 2
        i32.const 0
        i32.store offset=16
        local.get 2
        i32.const 0
        i32.store
        local.get 2
        i32.const 128
        i32.add
        local.tee 2
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 4
    i32.store offset=8
    local.get 12
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 6
          local.get 13
          i32.const 4
          i32.shl
          i32.add
          local.tee 5
          i32.load
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i64.load offset=4 align=4
          local.tee 14
          i32.wrap_i64
          local.get 14
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          i32.const 0
          call $fn_250
          local.set 1
          local.get 0
          i32.load offset=4
          local.tee 10
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 1
          local.get 1
          local.get 1
          i32.const 1
          i32.le_u
          select
          local.tee 11
          local.get 10
          i32.const 1
          i32.sub
          i32.and
          local.set 2
          local.get 5
          i64.load offset=4 align=4
          local.tee 14
          i64.const 32
          i64.shr_u
          local.tee 15
          i32.wrap_i64
          local.set 7
          local.get 0
          i32.load offset=8
          local.set 8
          local.get 14
          i32.wrap_i64
          local.set 9
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 8
            local.get 2
            i32.const 4
            i32.shl
            i32.add
            local.tee 3
            i32.load
            local.tee 4
            i32.eqz
            if  ;; label = @5
              local.get 3
              local.get 5
              i64.load offset=4 align=4
              i64.store offset=4 align=4
              local.get 3
              local.get 5
              i32.load offset=12
              i32.store offset=12
              local.get 3
              local.get 11
              i32.store
              local.get 0
              local.get 0
              i32.load
              i32.const 1
              i32.add
              i32.store
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 4
              local.get 11
              i32.ne
              br_if 0 (;@5;)
              local.get 15
              local.get 3
              i64.load offset=4 align=4
              local.tee 14
              i64.const 32
              i64.shr_u
              i64.ne
              br_if 0 (;@5;)
              local.get 9
              local.get 14
              i32.wrap_i64
              local.get 7
              call $fn_219
              br_if 0 (;@5;)
              local.get 3
              i32.const 0
              i32.store
              local.get 3
              local.get 5
              i64.load offset=4 align=4
              i64.store offset=4 align=4
              local.get 3
              local.get 5
              i32.load offset=12
              i32.store offset=12
              local.get 3
              local.get 11
              i32.store
              br 2 (;@3;)
            end
            local.get 2
            local.get 10
            i32.const 0
            local.get 2
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 2
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 13
        i32.const 1
        i32.add
        local.tee 13
        local.get 12
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 6
    if  ;; label = @1
      block  ;; label = @2
        local.get 6
        i32.const 4
        i32.sub
        local.tee 5
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        local.get 0
        i32.const 4
        i32.shl
        i32.add
        local.set 2
        local.get 0
        i32.const 1
        i32.sub
        i32.const 268435455
        i32.and
        local.tee 0
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const -64
          i32.add
          local.set 10
          local.get 2
          i32.const 48
          i32.sub
          local.set 11
          local.get 2
          i32.const 32
          i32.sub
          local.set 12
          local.get 2
          i32.const 16
          i32.sub
          local.set 13
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          local.tee 7
          i32.const 536870908
          i32.and
          local.tee 3
          i32.const 4
          i32.shl
          i32.sub
          local.set 2
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 10
            local.get 1
            i32.const 4
            i32.shl
            local.tee 0
            i32.sub
            local.tee 8
            local.get 11
            local.get 0
            i32.sub
            local.tee 9
            local.get 12
            local.get 0
            i32.sub
            local.tee 4
            local.get 13
            local.get 0
            i32.sub
            local.tee 0
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 16
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 0
              i32.const 0
              i32.store
            end
            local.get 16
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 4
              i32.const 0
              i32.store
            end
            local.get 16
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 9
              i32.const 0
              i32.store
            end
            local.get 16
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 8
              i32.const 0
              i32.store
            end
            local.get 1
            i32.const 4
            i32.add
            local.tee 1
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 7
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 2
          i32.const 16
          i32.sub
          local.tee 2
          i32.load
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.store
          end
          local.get 2
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      call $free
    end)
  ;; Function 5475
  ;; Public source: SkSL::TypeReference::description(SkSL::OperatorPrecedence) const | src/sksl/ir/SkSLTypeReference.cpp | match: exact
  ;; Initial table slot: 2163, 2254
  (func $fn_5475 (type 4) (param i32 i32 i32)
    (local i64 i64 i32)
    local.get 1
    i32.load offset=16
    i64.load offset=12 align=4
    local.tee 3
    i64.const 9223372002495037440
    i64.lt_u
    if  ;; label = @1
      local.get 3
      i64.const 32
      i64.shr_u
      local.tee 4
      i32.wrap_i64
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i64.const 47244640256
          i64.ge_u
          if  ;; label = @4
            local.get 2
            i32.const 7
            i32.or
            local.tee 5
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 1
            local.get 0
            local.get 5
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
          local.get 4
          i64.store8 offset=11
          local.get 3
          i64.const 4294967296
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i32.wrap_i64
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
    call $fn_225
    unreachable)
  ;; Function 5476
  ;; Public source: SkTreatAsSprite(SkMatrix const&, SkISize const&, SkSamplingOptions const&, bool) | src/core/SkMatrix.cpp | match: exact
  (func $fn_5476 (type 8) (param i32 i32 i32 i32) (result i32)
    (local f32 f32 f32 i32 i32 i32 i64 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.load8_u offset=4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 2
        f32.load offset=8
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=36
      local.tee 8
      i32.const 128
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 0
        call $fn_252
        local.tee 8
        i32.store offset=36
      end
      local.get 8
      i32.const 12
      i32.and
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=16
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        f32.load offset=8
        local.tee 4
        local.get 4
        i32.trunc_sat_f32_s
        f32.convert_i32_s
        f32.ne
        br_if 1 (;@1;)
        local.get 0
        f32.load offset=20
        local.tee 4
        local.get 4
        i32.trunc_sat_f32_s
        f32.convert_i32_s
        f32.ne
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 3
        br_if 0 (;@2;)
        local.get 8
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 0
          local.get 0
          call $fn_252
          local.tee 8
          i32.store offset=36
        end
        local.get 8
        i32.const 14
        i32.and
        br_if 0 (;@2;)
        i32.const 1
        local.set 9
        br 1 (;@1;)
      end
      local.get 0
      f32.load
      f32.const 0x0p+0 (;=0;)
      f32.lt
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=16
      f32.const 0x0p+0 (;=0;)
      f32.lt
      br_if 0 (;@1;)
      local.get 7
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=8
      local.get 1
      i32.load
      local.set 2
      local.get 7
      local.get 1
      i32.load offset=4
      local.tee 1
      f32.convert_i32_s
      f32.store offset=12
      local.get 7
      local.get 2
      f32.convert_i32_s
      f32.store offset=8
      local.get 7
      i64.const 0
      i64.store
      local.get 0
      local.get 7
      i32.const 16
      i32.add
      local.get 7
      call $fn_259
      drop
      i64.const -2147483647
      i64.const 2147483647
      local.get 0
      f32.load offset=20
      f64.promote_f32
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.tee 4
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 4
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 4
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 4
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i64.extend_i32_s
      local.tee 12
      local.get 1
      i64.extend_i32_s
      i64.add
      local.tee 10
      local.get 10
      i64.const 2147483647
      i64.ge_s
      select
      local.tee 10
      local.get 10
      i64.const -2147483647
      i64.le_s
      select
      i32.wrap_i64
      local.set 1
      i64.const -2147483647
      i64.const 2147483647
      local.get 0
      f32.load offset=8
      f64.promote_f32
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.tee 4
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 4
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 4
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 4
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i64.extend_i32_s
      local.tee 10
      local.get 2
      i64.extend_i32_s
      i64.add
      local.tee 11
      local.get 11
      i64.const 2147483647
      i64.ge_s
      select
      local.tee 11
      local.get 11
      i64.const -2147483647
      i64.le_s
      select
      i32.wrap_i64
      local.set 8
      i64.const -2147483647
      local.get 12
      local.get 12
      i64.const -2147483647
      i64.le_s
      select
      i32.wrap_i64
      local.set 0
      i64.const -2147483647
      local.get 10
      local.get 10
      i64.const -2147483647
      i64.le_s
      select
      i32.wrap_i64
      local.set 2
      local.get 7
      f32.load offset=16
      local.set 4
      block (result f32)  ;; label = @2
        local.get 3
        i32.eqz
        if  ;; label = @3
          local.get 7
          f32.load offset=20
          local.set 5
          local.get 7
          f32.load offset=24
          br 1 (;@2;)
        end
        local.get 7
        local.get 7
        f32.load offset=28
        f32.const 0x1p+4 (;=16;)
        f32.mul
        f32.store offset=28
        local.get 7
        f32.load offset=20
        f32.const 0x1p+4 (;=16;)
        f32.mul
        local.set 5
        local.get 4
        f32.const 0x1p+4 (;=16;)
        f32.mul
        local.set 4
        local.get 1
        i32.const 4
        i32.shl
        local.set 1
        local.get 8
        i32.const 4
        i32.shl
        local.set 8
        local.get 0
        i32.const 4
        i32.shl
        local.set 0
        local.get 2
        i32.const 4
        i32.shl
        local.set 2
        local.get 7
        f32.load offset=24
        f32.const 0x1p+4 (;=16;)
        f32.mul
      end
      local.set 6
      local.get 2
      local.get 4
      f64.promote_f32
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.tee 4
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 4
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 4
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 4
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 5
      f64.promote_f32
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.tee 4
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 4
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 4
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 4
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.ne
      br_if 0 (;@1;)
      local.get 8
      local.get 6
      f64.promote_f32
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.tee 4
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 4
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 4
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 4
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 7
      f32.load offset=28
      f64.promote_f32
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.tee 4
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 4
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 4
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 4
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.eq
      local.set 9
    end
    local.get 7
    i32.const 32
    i32.add
    global.set 0
    local.get 9)
  ;; Function 5477
  ;; Public source: SkSL::String::vappendf(std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>*, char const*, void*) | src/sksl/SkSLString.cpp | match: exact
  (func $fn_5477 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 288
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 2
    i32.store offset=284
    local.get 3
    local.get 2
    i32.store offset=12
    block  ;; label = @1
      local.get 3
      i32.const 16
      i32.add
      local.tee 4
      i32.const 256
      local.get 1
      local.get 2
      call $fn_1256
      local.tee 2
      i32.const 1
      i32.add
      local.tee 5
      i32.const 256
      i32.le_u
      if  ;; label = @2
        local.get 0
        local.get 4
        local.get 2
        call $fn_212
        drop
        br 1 (;@1;)
      end
      local.get 5
      call $allocate_or_abort_207
      local.tee 4
      local.get 5
      local.get 1
      local.get 3
      i32.load offset=12
      call $fn_1256
      drop
      local.get 0
      local.get 4
      local.get 2
      call $fn_212
      drop
      local.get 4
      call $free
    end
    local.get 3
    i32.const 288
    i32.add
    global.set 0)
  ;; Function 5478
  ;; Public source: SkSL::stoi(std::__2::basic_string_view<char, std::__2::char_traits<char>>, long long*) | src/sksl/SkSLString.cpp | match: exact
  (func $fn_5478 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.load
        local.tee 4
        local.get 3
        i32.add
        i32.const 1
        i32.sub
        i32.load8_u
        i32.const 223
        i32.and
        i32.const 85
        i32.eq
        i32.sub
        local.tee 0
        i32.const 2147483640
        i32.ge_u
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.const 11
            i32.ge_u
            if  ;; label = @5
              local.get 0
              i32.const 7
              i32.or
              local.tee 5
              i32.const 1
              i32.add
              call $allocate_or_abort_207
              local.set 3
              local.get 2
              local.get 5
              i32.const 2147483647
              i32.sub
              i32.store offset=12
              local.get 2
              local.get 3
              i32.store offset=4
              local.get 2
              local.get 0
              i32.store offset=8
              br 1 (;@4;)
            end
            local.get 2
            local.get 0
            i32.store8 offset=15
            local.get 2
            i32.const 4
            i32.add
            local.set 3
            local.get 0
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 4
          local.get 0
          memory.copy
        end
        i32.const 0
        local.set 4
        local.get 0
        local.get 3
        i32.add
        i32.const 0
        i32.store8
        local.get 2
        i32.load offset=8
        local.set 5
        local.get 2
        i32.load offset=4
        local.set 3
        local.get 2
        i32.load8_s offset=15
        local.set 0
        i32.const 1870720
        i32.const 0
        i32.store
        local.get 1
        local.get 3
        local.get 2
        i32.const 4
        i32.add
        local.get 0
        i32.const 0
        i32.lt_s
        local.tee 1
        select
        local.tee 6
        local.get 2
        i32.const 0
        i64.const -1
        call $fn_1401
        local.tee 7
        i64.store
        local.get 2
        i32.load
        local.get 6
        local.get 5
        local.get 0
        local.get 1
        select
        i32.add
        i32.eq
        if  ;; label = @3
          i32.const 1870720
          i32.load
          i32.eqz
          local.get 7
          i64.const 4294967296
          i64.lt_u
          i32.and
          local.set 4
        end
        local.get 0
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=12
        drop
        local.get 3
        call $free
      end
      local.get 2
      i32.const 16
      i32.add
      global.set 0
      local.get 4
      return
    end
    call $fn_225
    unreachable)
  ;; Function 5479
  ;; Public source: std::__2::basic_stringstream<char, std::__2::char_traits<char>, std::__2::allocator<char>>::basic_stringstream[abi:nn190106](std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>> const&, unsigned int) | src/sksl/SkSLString.cpp (shared by several files) | match: exact
  (func $fn_5479 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 0
    i32.store offset=92
    local.get 0
    i32.const 899208
    i32.store offset=64
    local.get 0
    i32.const 899188
    i32.store offset=8
    local.get 0
    i32.const 899224
    i32.load
    local.tee 2
    i32.store
    local.get 0
    local.get 2
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 899228
    i32.load
    i32.store
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.tee 2
    local.get 0
    i32.const 12
    i32.add
    local.tee 3
    call $fn_5970
    local.get 2
    i32.const 0
    i32.store8 offset=80
    local.get 2
    i32.const 0
    i32.store offset=72
    local.get 0
    i32.const 899232
    i32.load
    local.tee 2
    i32.store offset=8
    local.get 2
    i32.const 12
    i32.sub
    i32.load
    local.get 0
    i32.const 8
    i32.add
    i32.add
    i32.const 899236
    i32.load
    i32.store
    local.get 0
    i32.const 899220
    i32.load
    local.tee 2
    i32.store
    local.get 0
    local.get 2
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 899240
    i32.load
    i32.store
    local.get 0
    i32.const 899208
    i32.store offset=64
    local.get 0
    i32.const 899168
    i32.store
    local.get 0
    i32.const 899188
    i32.store offset=8
    local.get 3
    call $fn_5985
    local.tee 3
    i32.const 898680
    i32.store
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=44 align=4
    local.get 0
    i32.const 24
    i32.store offset=60
    local.get 1
    local.get 0
    i32.const 44
    i32.add
    local.tee 2
    i32.ne
    if  ;; label = @1
      local.get 1
      i32.load8_s offset=11
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 2
        local.get 1
        i64.load align=4
        i64.store align=4
        local.get 2
        local.get 1
        i32.load offset=8
        i32.store offset=8
        local.get 3
        call $fn_3433
        local.get 0
        return
      end
      local.get 2
      local.get 1
      i32.load
      local.get 1
      i32.load offset=4
      call $fn_2686
    end
    local.get 3
    call $fn_3433
    local.get 0)
  ;; Function 5480
  ;; Public source: skstd::to_string(float) | src/sksl/SkSLString.cpp | match: close
  (func $fn_5480 (type 20) (param i32 f32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 899208
    i32.store offset=92
    local.get 3
    i32.const 0
    i32.store offset=120
    local.get 3
    i32.const 899188
    i32.store offset=36
    local.get 3
    i32.const 899224
    i32.load
    local.tee 4
    i32.store offset=28
    local.get 3
    i32.const 28
    i32.add
    local.tee 2
    local.get 4
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 899228
    i32.load
    i32.store
    local.get 3
    i32.const 0
    i32.store offset=32
    local.get 2
    local.get 3
    i32.load offset=28
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.tee 4
    local.get 3
    i32.const 40
    i32.add
    local.tee 5
    call $fn_5970
    local.get 4
    i32.const 0
    i32.store8 offset=80
    local.get 4
    i32.const 0
    i32.store offset=72
    local.get 3
    i32.const 899232
    i32.load
    local.tee 4
    i32.store offset=36
    local.get 3
    i32.const 36
    i32.add
    local.tee 7
    local.get 4
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 899236
    i32.load
    i32.store
    local.get 3
    i32.const 899220
    i32.load
    local.tee 4
    i32.store offset=28
    local.get 2
    local.get 4
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 899240
    i32.load
    i32.store
    local.get 3
    i32.const 899208
    i32.store offset=92
    local.get 3
    i32.const 899168
    i32.store offset=28
    local.get 3
    i32.const 899188
    i32.store offset=36
    local.get 5
    call $fn_5985
    local.tee 8
    i32.const 898680
    i32.store
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=72 align=4
    local.get 3
    i32.const 24
    i32.store offset=88
    local.get 3
    i32.load offset=28
    i32.const 12
    i32.sub
    i32.load
    local.set 5
    call $fn_2134
    local.set 4
    local.get 3
    local.get 2
    local.get 5
    i32.add
    local.tee 5
    i32.load offset=28
    local.tee 2
    i32.store offset=24
    local.get 2
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 2
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 3
    i32.const 4
    i32.add
    local.tee 2
    local.get 5
    local.get 4
    call $fn_5971
    local.get 2
    call $fn_1255
    local.get 5
    i32.load offset=24
    local.tee 2
    if  ;; label = @1
      local.get 2
      local.get 4
      local.get 2
      i32.load
      i32.load offset=8
      call_indirect (type 2)
      local.get 3
      i32.const 16
      i32.add
      local.tee 5
      local.get 2
      i32.const 4
      i32.add
      local.tee 6
      i32.load
      local.tee 2
      i32.store
      local.get 2
      i32.const 1871928
      i32.ne
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load offset=4
        i32.const 1
        i32.add
        i32.store offset=4
      end
      local.get 6
      local.get 4
      call $fn_3642
      local.get 5
      call $fn_1255
    end
    local.get 3
    i32.const 24
    i32.add
    call $fn_1255
    local.get 3
    i32.load offset=28
    i32.const 12
    i32.sub
    i32.load
    local.get 3
    i32.const 28
    i32.add
    i32.add
    i32.const 7
    i32.store offset=8
    local.get 7
    local.get 1
    call $fn_5977
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    local.get 3
                    i32.load offset=88
                    local.tee 2
                    i32.const 16
                    i32.and
                    if  ;; label = @9
                      local.get 3
                      i32.load offset=84
                      local.tee 2
                      local.get 3
                      i32.load offset=64
                      local.tee 4
                      i32.lt_u
                      if  ;; label = @10
                        local.get 3
                        local.get 4
                        i32.store offset=84
                        local.get 4
                        local.set 2
                      end
                      local.get 3
                      i32.const 60
                      i32.add
                      br 1 (;@8;)
                    end
                    local.get 2
                    i32.const 8
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.const 0
                      i32.store8 offset=11
                      br 2 (;@7;)
                    end
                    local.get 3
                    i32.load offset=56
                    local.set 2
                    local.get 3
                    i32.const 48
                    i32.add
                  end
                  local.set 4
                  local.get 2
                  local.get 4
                  i32.load
                  local.tee 5
                  i32.sub
                  local.tee 2
                  i32.const 2147483640
                  i32.ge_u
                  br_if 3 (;@4;)
                  local.get 2
                  i32.const 11
                  i32.ge_u
                  if  ;; label = @8
                    local.get 2
                    i32.const 7
                    i32.or
                    local.tee 6
                    i32.const 1
                    i32.add
                    call $allocate_or_abort_207
                    local.set 4
                    local.get 0
                    local.get 6
                    i32.const 2147483647
                    i32.sub
                    i32.store offset=8
                    local.get 0
                    local.get 4
                    i32.store
                    local.get 0
                    local.get 2
                    i32.store offset=4
                    br 2 (;@6;)
                  end
                  local.get 0
                  local.get 2
                  i32.store8 offset=11
                  local.get 0
                  local.set 4
                  local.get 2
                  br_if 1 (;@6;)
                end
                i32.const 0
                local.set 2
                local.get 0
                local.set 4
                br 1 (;@5;)
              end
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              local.get 5
              local.get 2
              memory.copy
            end
            local.get 2
            local.get 4
            i32.add
            i32.const 0
            i32.store8
            global.get 0
            i32.const 16
            i32.sub
            local.tee 2
            global.set 0
            local.get 2
            i32.const 0
            i32.store offset=12
            local.get 2
            i32.const 11
            i32.add
            local.get 3
            i32.const 28
            i32.add
            local.tee 5
            i32.const 0
            call $fn_3649
            drop
            local.get 2
            i32.load8_u offset=11
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 3
              i32.const 16
              i32.add
              local.set 6
              local.get 2
              local.get 5
              local.get 5
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
              i32.load offset=28
              local.tee 4
              i32.store offset=4
              local.get 4
              i32.const 1871928
              i32.ne
              if  ;; label = @6
                local.get 4
                local.get 4
                i32.load offset=4
                i32.const 1
                i32.add
                i32.store offset=4
              end
              local.get 2
              i32.const 4
              i32.add
              i32.const 1871776
              call $fn_350
              local.tee 9
              local.get 5
              local.get 5
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
              local.tee 10
              i32.load offset=24
              i32.const 0
              local.get 10
              local.get 2
              i32.const 12
              i32.add
              local.get 6
              local.get 9
              i32.load
              i32.load offset=44
              call_indirect (type 12)
              drop
              block  ;; label = @6
                local.get 4
                i32.const 1871928
                i32.eq
                br_if 0 (;@6;)
                local.get 4
                local.get 4
                i32.load offset=4
                local.tee 6
                i32.const 1
                i32.sub
                i32.store offset=4
                local.get 6
                br_if 0 (;@6;)
                local.get 4
                local.get 4
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 5
              local.get 5
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
              local.get 2
              i32.load offset=12
              call $fn_1574
            end
            local.get 2
            i32.const 16
            i32.add
            global.set 0
            local.get 1
            i32.reinterpret_f32
            i32.const 2147483647
            i32.and
            i32.const 2139095039
            i32.gt_u
            br_if 3 (;@1;)
            local.get 1
            local.get 3
            f64.load offset=16
            f32.demote_f64
            f32.eq
            br_if 3 (;@1;)
            local.get 3
            i32.load8_s offset=83
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 3
              i32.load offset=80
              drop
              local.get 3
              i32.load offset=72
              call $free
            end
            local.get 3
            i32.const 0
            i32.store offset=80
            local.get 3
            i64.const 0
            i64.store offset=72 align=4
            local.get 8
            call $fn_3433
            local.get 3
            i32.load offset=28
            i32.const 12
            i32.sub
            i32.load
            local.get 3
            i32.const 28
            i32.add
            i32.add
            i32.const 0
            call $fn_3648
            local.get 3
            i32.load offset=28
            i32.const 12
            i32.sub
            i32.load
            local.get 3
            i32.const 28
            i32.add
            i32.add
            i32.const 9
            i32.store offset=8
            local.get 7
            local.get 1
            call $fn_5977
            block (result i32)  ;; label = @5
              local.get 3
              i32.load offset=88
              local.tee 2
              i32.const 16
              i32.and
              if  ;; label = @6
                local.get 3
                i32.load offset=84
                local.tee 2
                local.get 3
                i32.load offset=64
                local.tee 4
                i32.lt_u
                if  ;; label = @7
                  local.get 3
                  local.get 4
                  i32.store offset=84
                  local.get 4
                  local.set 2
                end
                local.get 3
                i32.const 60
                i32.add
                br 1 (;@5;)
              end
              local.get 2
              i32.const 8
              i32.and
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 2
                local.get 3
                i32.const 0
                i32.store8 offset=15
                local.get 3
                i32.const 4
                i32.add
                local.set 4
                br 4 (;@2;)
              end
              local.get 3
              i32.load offset=56
              local.set 2
              local.get 3
              i32.const 48
              i32.add
            end
            local.set 4
            local.get 2
            local.get 4
            i32.load
            local.tee 5
            i32.sub
            local.tee 2
            i32.const 2147483640
            i32.ge_u
            br_if 0 (;@4;)
            local.get 2
            i32.const 11
            i32.ge_u
            if  ;; label = @5
              local.get 2
              i32.const 7
              i32.or
              local.tee 7
              i32.const 1
              i32.add
              call $allocate_or_abort_207
              local.set 4
              local.get 3
              local.get 7
              i32.const 2147483647
              i32.sub
              i32.store offset=12
              local.get 3
              local.get 4
              i32.store offset=4
              local.get 3
              local.get 2
              i32.store offset=8
              br 2 (;@3;)
            end
            local.get 3
            local.get 2
            i32.store8 offset=15
            local.get 3
            i32.const 4
            i32.add
            local.set 4
            local.get 2
            br_if 1 (;@3;)
            i32.const 0
            local.set 2
            br 2 (;@2;)
          end
          call $fn_225
          unreachable
        end
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 5
        local.get 2
        memory.copy
      end
      local.get 2
      local.get 4
      i32.add
      i32.const 0
      i32.store8
      local.get 0
      i32.load8_s offset=11
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 0
        i32.load offset=8
        drop
        local.get 0
        i32.load
        call $free
      end
      local.get 0
      local.get 3
      i64.load offset=4 align=4
      i64.store align=4
      local.get 0
      local.get 3
      i32.load offset=12
      i32.store offset=8
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.get 0
        i32.load8_s offset=11
        local.tee 2
        local.get 2
        i32.const 0
        i32.lt_s
        local.tee 2
        select
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.get 0
        local.get 2
        select
        local.tee 2
        i32.const 46
        local.get 4
        call $fn_471
        local.tee 5
        i32.const 0
        local.get 5
        local.get 2
        i32.sub
        i32.const -1
        i32.ne
        select
        br_if 1 (;@1;)
        local.get 2
        i32.const 101
        local.get 4
        call $fn_471
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 2
        i32.sub
        i32.const -1
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 106705
      i32.const 2
      call $fn_212
      drop
    end
    local.get 3
    i32.const 899216
    i32.load
    local.tee 0
    i32.store offset=28
    local.get 0
    i32.const 12
    i32.sub
    i32.load
    local.get 3
    i32.const 28
    i32.add
    i32.add
    i32.const 899248
    i32.load
    i32.store
    local.get 3
    i32.const 899252
    i32.load
    i32.store offset=36
    local.get 8
    i32.const 898680
    i32.store
    local.get 3
    i32.load8_s offset=83
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=80
      drop
      local.get 3
      i32.load offset=72
      call $free
    end
    local.get 8
    call $fn_1819
    drop
    local.get 3
    i32.const 92
    i32.add
    call $fn_3651
    local.get 3
    i32.const 176
    i32.add
    global.set 0)
  ;; Function 5481
  (func $fn_5481 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load
    local.tee 4
    if  ;; label = @1
      local.get 4
      local.set 3
      local.get 1
      if  ;; label = @2
        block  ;; label = @3
          local.get 1
          local.get 3
          i32.eq
          br_if 0 (;@3;)
          local.get 3
          i32.load
          local.tee 3
          if  ;; label = @4
            local.get 3
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 1
          i32.load
          local.set 2
          local.get 1
          local.get 3
          i32.store
          local.get 2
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
        local.get 1
        local.get 4
        i64.load offset=4 align=4
        i64.store offset=4 align=4
        local.get 1
        local.get 4
        i64.load offset=11 align=1
        i64.store offset=11 align=1
        local.get 0
        i32.load
        local.tee 3
        i32.load offset=20
        local.set 5
        local.get 1
        local.get 3
        i32.const 36
        i32.add
        local.tee 2
        i32.store offset=24
        local.get 1
        local.get 5
        i32.store offset=20
        local.get 1
        local.get 2
        local.get 5
        i32.const 1
        i32.shl
        i32.const 3
        i32.add
        i32.const -4
        i32.and
        i32.add
        i32.store offset=28
      end
      i32.const 0
      local.set 1
      local.get 0
      local.get 3
      i32.load offset=32
      local.tee 2
      i32.const 4
      i32.and
      if (result i32)  ;; label = @2
        i32.const 0
      else
        local.get 3
        i32.load offset=20
        local.tee 1
        i32.const 1
        i32.shl
        i32.const 3
        i32.add
        i32.const -4
        i32.and
        local.set 0
        block (result i32)  ;; label = @3
          local.get 2
          i32.const 8
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.const 3
            i32.and
            i32.const 316432
            i32.add
            i32.load8_u
            i32.mul
            i32.const 2
            i32.shl
            br 1 (;@3;)
          end
          local.get 1
          i32.const 2
          i32.shl
          local.tee 5
          local.get 0
          local.get 3
          i32.add
          local.get 1
          local.get 2
          i32.const 3
          i32.and
          i32.const 316432
          i32.add
          i32.load8_u
          local.tee 2
          i32.mul
          i32.const 2
          i32.shl
          i32.add
          i32.load offset=36
          local.tee 1
          i32.add
          i32.const 4
          i32.add
          i32.const 0
          local.get 1
          select
          local.set 6
          local.get 2
          local.get 5
          i32.mul
        end
        local.set 1
        local.get 3
        local.get 0
        local.get 1
        i32.add
        local.get 6
        i32.add
        i32.const 39
        i32.add
        i32.const -4
        i32.and
        i32.add
      end
      i32.store
    end
    local.get 4
    i32.const 0
    i32.ne)
  ;; Function 5482
  (func $fn_5482 (type 8) (param i32 i32 i32 i32) (result i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 19
    global.set 0
    local.get 19
    i32.const 0
    i32.store8 offset=172
    local.get 19
    i32.const 0
    i32.store8 offset=120
    local.get 3
    i32.eqz
    if  ;; label = @1
      local.get 19
      i32.const 120
      i32.add
      local.tee 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 3
      i32.const 0
      i32.store offset=48
      local.get 3
      i64.const 4647714815446351872
      i64.store offset=40 align=4
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
      local.get 3
      i64.const 4575657221408423936
      i64.store offset=32 align=4
      local.get 19
      i32.const 1
      i32.store8 offset=172
    end
    local.get 19
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=40 align=8
    local.get 19
    i64.const 0
    i64.store offset=53 align=1
    local.get 19
    i32.const 0
    i32.store offset=112
    local.get 19
    i64.const 0
    i64.store offset=104
    local.get 19
    i32.const 0
    i32.store8 offset=100
    local.get 19
    i64.const 0
    i64.store offset=32
    local.get 19
    i64.const 0
    i64.store offset=24 align=4
    local.get 19
    i64.const 0
    i64.store offset=8
    local.get 19
    i32.const 32
    i32.add
    local.get 0
    local.get 19
    i32.const 8
    i32.add
    call $fn_5486
    local.tee 16
    i32.load
    local.set 0
    local.get 16
    i32.load offset=4
    local.set 16
    local.get 19
    i32.const 0
    i32.store offset=20
    local.get 16
    if  ;; label = @1
      local.get 0
      local.get 16
      i32.const 56
      i32.mul
      i32.add
      local.set 33
      loop  ;; label = @2
        local.get 0
        i64.load offset=28 align=4
        i64.const 4294967295
        i64.le_u
        if  ;; label = @3
          global.get 0
          i32.const 352
          i32.sub
          local.tee 18
          global.set 0
          local.get 18
          i32.const 300
          i32.add
          local.get 3
          call $fn_286
          local.set 26
          local.get 0
          i32.load offset=36
          local.tee 16
          if  ;; label = @4
            local.get 16
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 19
          i32.const 20
          i32.add
          local.set 28
          local.get 18
          local.get 16
          i32.store offset=280
          local.get 18
          local.get 0
          i64.load offset=47 align=1
          i64.store offset=291 align=1
          local.get 18
          local.get 0
          i64.load offset=40 align=4
          i64.store offset=284 align=4
          local.get 18
          i32.const 0
          i32.store offset=276
          local.get 26
          local.get 18
          i32.const 276
          i32.add
          call $fn_602
          block  ;; label = @4
            local.get 18
            i32.load offset=276
            local.tee 16
            i32.eqz
            br_if 0 (;@4;)
            local.get 16
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 16
            local.get 16
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          f32.const 0x1p+0 (;=1;)
          local.set 13
          block  ;; label = @4
            local.get 26
            i32.load
            br_if 0 (;@4;)
            local.get 18
            i32.const 0
            i32.store8 offset=298
            local.get 18
            local.get 18
            i32.load8_u offset=296
            i32.const 251
            i32.and
            i32.const 4
            i32.or
            i32.store8 offset=296
            local.get 18
            f32.load offset=284
            local.get 18
            f32.const 0x1p+6 (;=64;)
            f32.store offset=284
            f32.const 0x1p-6 (;=0.015625;)
            f32.mul
            local.set 13
            local.get 26
            f32.load offset=40
            local.tee 4
            f32.const 0x0p+0 (;=0;)
            f32.gt
            i32.eqz
            br_if 0 (;@4;)
            local.get 26
            i32.load8_u offset=48
            i32.const 192
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            local.get 13
            f32.div
            local.tee 4
            f32.const 0x0p+0 (;=0;)
            f32.ge
            if  ;; label = @5
              local.get 26
              local.get 4
              f32.store offset=40
            end
          end
          local.get 26
          local.get 26
          i32.load offset=48
          i32.const -193
          i32.and
          i32.store offset=48
          local.get 18
          i32.const 0
          i32.store offset=272
          local.get 26
          local.get 18
          i32.const 272
          i32.add
          call $fn_626
          block  ;; label = @4
            local.get 18
            i32.load offset=272
            local.tee 16
            i32.eqz
            br_if 0 (;@4;)
            local.get 16
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 16
            local.get 16
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 18
          i32.const 136
          i32.add
          local.tee 16
          local.get 18
          i32.const 280
          i32.add
          local.get 26
          i32.const 3
          call $via_canvas_draw_simple_text_1796
          local.get 18
          i32.const 40
          i32.add
          local.get 16
          call $fn_980
          local.set 29
          local.get 0
          i32.load offset=4
          local.set 27
          local.get 0
          i32.load
          local.set 16
          local.get 18
          local.get 0
          i32.load offset=8
          i32.store offset=28
          local.get 18
          local.get 16
          i32.store offset=24
          local.get 18
          local.get 18
          i64.load offset=24 align=4
          i64.store offset=8
          local.get 18
          i32.const 32
          i32.add
          local.get 29
          local.get 18
          i32.const 8
          i32.add
          call $fn_2637
          local.get 18
          i32.load offset=36
          local.tee 16
          if  ;; label = @4
            local.get 18
            i32.load offset=32
            local.tee 30
            local.get 16
            i32.const 2
            i32.shl
            i32.add
            local.set 34
            loop  ;; label = @5
              local.get 27
              f32.load offset=4
              local.set 7
              local.get 27
              f32.load
              local.set 4
              local.get 30
              i32.load
              local.tee 16
              i32.load offset=12
              local.tee 15
              i32.const 4
              i32.add
              i32.const 0
              local.get 15
              i32.load8_u offset=12
              select
              if  ;; label = @6
                local.get 18
                local.get 1
                f32.load
                local.get 7
                f32.sub
                local.get 13
                f32.div
                f32.store offset=16
                local.get 18
                local.get 1
                f32.load offset=4
                local.get 7
                f32.sub
                local.get 13
                f32.div
                f32.store offset=20
                local.get 4
                local.set 14
                local.get 29
                i32.load offset=92
                local.tee 31
                i32.const 236
                i32.add
                local.set 32
                local.get 31
                i32.const 1
                i32.atomic.rmw.sub offset=236
                i32.const 0
                i32.le_s
                if  ;; label = @7
                  local.get 32
                  call $fn_253
                end
                local.get 31
                i32.const 280
                i32.add
                local.set 23
                global.get 0
                i32.const 160
                i32.sub
                local.tee 17
                global.set 0
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 16
                      i32.load offset=12
                      local.tee 15
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 15
                      i32.load
                      local.tee 15
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 18
                      f32.load offset=16
                      local.set 4
                      loop  ;; label = @10
                        local.get 15
                        f32.load offset=4
                        local.get 4
                        f32.eq
                        if  ;; label = @11
                          local.get 18
                          f32.load offset=20
                          local.get 15
                          f32.load offset=8
                          f32.eq
                          br_if 3 (;@8;)
                        end
                        local.get 15
                        i32.load
                        local.tee 15
                        br_if 0 (;@10;)
                      end
                    end
                    i32.const 0
                    local.get 23
                    i32.load offset=4
                    local.tee 15
                    i32.sub
                    i32.const 3
                    i32.and
                    local.tee 20
                    i32.const 20
                    i32.or
                    local.get 23
                    i32.load offset=8
                    local.get 15
                    i32.sub
                    i32.gt_u
                    if  ;; label = @9
                      local.get 23
                      i32.const 20
                      i32.const 4
                      call $fn_232
                      i32.const 0
                      local.get 23
                      i32.load offset=4
                      local.tee 15
                      i32.sub
                      i32.const 3
                      i32.and
                      local.set 20
                    end
                    local.get 23
                    local.get 15
                    local.get 20
                    i32.add
                    local.tee 25
                    i32.const 20
                    i32.add
                    i32.store offset=4
                    local.get 25
                    i32.const 0
                    i32.store offset=16
                    local.get 25
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store align=4
                    local.get 25
                    local.get 16
                    i32.load offset=12
                    local.tee 16
                    i32.load
                    i32.store
                    local.get 25
                    local.get 18
                    f32.load offset=16
                    f32.store offset=4
                    local.get 18
                    f32.load offset=20
                    local.set 4
                    local.get 25
                    i64.const -36028799174836225
                    i64.store offset=12 align=4
                    local.get 25
                    local.get 4
                    f32.store offset=8
                    local.get 16
                    local.get 25
                    i32.store
                    local.get 18
                    f32.load offset=16
                    local.tee 10
                    local.get 16
                    i32.const 4
                    i32.add
                    local.tee 15
                    i32.load
                    local.tee 16
                    f32.load offset=72
                    f32.gt
                    br_if 1 (;@7;)
                    local.get 18
                    f32.load offset=20
                    local.tee 11
                    local.get 16
                    f32.load offset=64
                    f32.lt
                    br_if 1 (;@7;)
                    local.get 17
                    i32.const 40
                    i32.add
                    local.get 17
                    i32.const 60
                    i32.add
                    local.get 15
                    i32.const 0
                    call $fn_651
                    local.tee 35
                    call $fn_392
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 17
                        i32.load8_u offset=56
                        if  ;; label = @11
                          f32.const 0x1.fffffep+127 (;=3.40282e+38;)
                          local.set 5
                          f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
                          local.set 6
                          loop  ;; label = @12
                            local.get 17
                            i32.load offset=48
                            local.set 21
                            local.get 17
                            i32.load offset=44
                            local.set 16
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 17
                                    i32.load8_u offset=40
                                    i32.const 1
                                    i32.sub
                                    br_table 0 (;@16;) 1 (;@15;) 3 (;@13;) 2 (;@14;) 3 (;@13;)
                                  end
                                  local.get 21
                                  i32.eqz
                                  br_if 6 (;@9;)
                                  local.get 21
                                  i32.const 1
                                  i32.eq
                                  br_if 6 (;@9;)
                                  local.get 10
                                  local.get 16
                                  f32.load offset=4
                                  local.tee 8
                                  local.get 16
                                  f32.load offset=12
                                  local.tee 4
                                  local.get 4
                                  local.get 8
                                  f32.lt
                                  local.tee 15
                                  select
                                  f32.le
                                  i32.eqz
                                  br_if 2 (;@13;)
                                  local.get 4
                                  local.get 8
                                  local.get 15
                                  select
                                  local.get 11
                                  f32.le
                                  i32.eqz
                                  br_if 2 (;@13;)
                                  block  ;; label = @16
                                    local.get 10
                                    local.get 8
                                    f32.sub
                                    local.get 4
                                    local.get 8
                                    f32.sub
                                    local.tee 7
                                    f32.div
                                    local.tee 9
                                    f32.const 0x0p+0 (;=0;)
                                    f32.ge
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 9
                                    f32.const 0x1p+0 (;=1;)
                                    f32.lt
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 16
                                    f32.load
                                    local.tee 4
                                    local.get 9
                                    local.get 16
                                    f32.load offset=8
                                    local.get 4
                                    f32.sub
                                    f32.mul
                                    f32.add
                                    local.tee 4
                                    local.get 6
                                    local.get 4
                                    local.get 6
                                    f32.gt
                                    select
                                    local.set 6
                                    local.get 4
                                    local.get 5
                                    local.get 4
                                    local.get 5
                                    f32.lt
                                    select
                                    local.set 5
                                  end
                                  block  ;; label = @16
                                    local.get 11
                                    local.get 8
                                    f32.sub
                                    local.get 7
                                    f32.div
                                    local.tee 7
                                    f32.const 0x0p+0 (;=0;)
                                    f32.ge
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 7
                                    f32.const 0x1p+0 (;=1;)
                                    f32.lt
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 16
                                    f32.load
                                    local.tee 4
                                    local.get 7
                                    local.get 16
                                    f32.load offset=8
                                    local.get 4
                                    f32.sub
                                    f32.mul
                                    f32.add
                                    local.tee 4
                                    local.get 6
                                    local.get 4
                                    local.get 6
                                    f32.gt
                                    select
                                    local.set 6
                                    local.get 4
                                    local.get 5
                                    local.get 4
                                    local.get 5
                                    f32.lt
                                    select
                                    local.set 5
                                  end
                                  local.get 21
                                  i32.const 1
                                  i32.and
                                  if (result i32)  ;; label = @16
                                    block  ;; label = @17
                                      local.get 10
                                      local.get 16
                                      f32.load offset=4
                                      local.tee 4
                                      f32.lt
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 4
                                      local.get 11
                                      f32.lt
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 16
                                      f32.load
                                      local.tee 4
                                      local.get 6
                                      local.get 4
                                      local.get 6
                                      f32.gt
                                      select
                                      local.set 6
                                      local.get 4
                                      local.get 5
                                      local.get 4
                                      local.get 5
                                      f32.lt
                                      select
                                      local.set 5
                                    end
                                    local.get 16
                                    i32.const 8
                                    i32.add
                                  else
                                    local.get 16
                                  end
                                  local.set 15
                                  local.get 21
                                  i32.const 536870911
                                  i32.and
                                  i32.const 1
                                  i32.eq
                                  br_if 2 (;@13;)
                                  local.get 16
                                  local.get 21
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  local.set 16
                                  loop  ;; label = @16
                                    block  ;; label = @17
                                      local.get 10
                                      local.get 15
                                      f32.load offset=4
                                      local.tee 4
                                      f32.lt
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 4
                                      local.get 11
                                      f32.lt
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 15
                                      f32.load
                                      local.tee 4
                                      local.get 6
                                      local.get 4
                                      local.get 6
                                      f32.gt
                                      select
                                      local.set 6
                                      local.get 4
                                      local.get 5
                                      local.get 4
                                      local.get 5
                                      f32.lt
                                      select
                                      local.set 5
                                    end
                                    block  ;; label = @17
                                      local.get 10
                                      local.get 15
                                      f32.load offset=12
                                      local.tee 4
                                      f32.lt
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 4
                                      local.get 11
                                      f32.lt
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 15
                                      f32.load offset=8
                                      local.tee 4
                                      local.get 6
                                      local.get 4
                                      local.get 6
                                      f32.gt
                                      select
                                      local.set 6
                                      local.get 4
                                      local.get 5
                                      local.get 4
                                      local.get 5
                                      f32.lt
                                      select
                                      local.set 5
                                    end
                                    local.get 15
                                    i32.const 16
                                    i32.add
                                    local.tee 15
                                    local.get 16
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                  br 2 (;@13;)
                                end
                                local.get 21
                                i32.eqz
                                br_if 5 (;@9;)
                                local.get 21
                                i32.const 1
                                i32.eq
                                br_if 5 (;@9;)
                                local.get 21
                                i32.const 2
                                i32.le_u
                                br_if 5 (;@9;)
                                local.get 16
                                f32.load offset=4
                                local.tee 8
                                local.get 16
                                f32.load offset=12
                                local.tee 7
                                local.get 7
                                local.get 8
                                f32.lt
                                local.tee 15
                                select
                                local.set 9
                                block  ;; label = @15
                                  local.get 16
                                  f32.load offset=20
                                  local.tee 4
                                  local.get 7
                                  local.get 8
                                  local.get 15
                                  select
                                  local.tee 7
                                  f32.lt
                                  if  ;; label = @16
                                    local.get 4
                                    local.set 7
                                    br 1 (;@15;)
                                  end
                                  local.get 4
                                  local.get 9
                                  f32.lt
                                  br_if 0 (;@15;)
                                  local.get 4
                                  local.set 9
                                end
                                local.get 9
                                local.get 10
                                f32.ge
                                i32.eqz
                                br_if 1 (;@13;)
                                local.get 7
                                local.get 11
                                f32.le
                                i32.eqz
                                br_if 1 (;@13;)
                                local.get 17
                                local.get 16
                                i64.extend_i32_u
                                local.get 21
                                i64.extend_i32_u
                                i64.const 32
                                i64.shl
                                i64.or
                                local.tee 36
                                i64.store offset=128
                                local.get 17
                                local.get 36
                                i64.store offset=24
                                local.get 17
                                i32.const 140
                                i32.add
                                local.get 17
                                i32.const 24
                                i32.add
                                local.get 10
                                local.get 17
                                i32.const 148
                                i32.add
                                call $fn_4889
                                block  ;; label = @15
                                  local.get 17
                                  i32.load offset=144
                                  local.tee 22
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  i32.const 0
                                  local.set 24
                                  local.get 17
                                  i32.load offset=140
                                  local.tee 23
                                  local.set 15
                                  local.get 22
                                  i32.const 3
                                  i32.and
                                  local.tee 20
                                  if  ;; label = @16
                                    loop  ;; label = @17
                                      local.get 15
                                      f32.load
                                      local.tee 4
                                      local.get 6
                                      local.get 4
                                      local.get 6
                                      f32.gt
                                      select
                                      local.set 6
                                      local.get 4
                                      local.get 5
                                      local.get 4
                                      local.get 5
                                      f32.lt
                                      select
                                      local.set 5
                                      local.get 15
                                      i32.const 4
                                      i32.add
                                      local.set 15
                                      local.get 24
                                      i32.const 1
                                      i32.add
                                      local.tee 24
                                      local.get 20
                                      i32.ne
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  local.get 22
                                  i32.const 1
                                  i32.sub
                                  i32.const 1073741823
                                  i32.and
                                  i32.const 3
                                  i32.lt_u
                                  br_if 0 (;@15;)
                                  local.get 23
                                  local.get 22
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  local.set 20
                                  loop  ;; label = @16
                                    local.get 15
                                    f32.load offset=12
                                    local.tee 12
                                    local.get 15
                                    f32.load offset=8
                                    local.tee 8
                                    local.get 15
                                    f32.load offset=4
                                    local.tee 9
                                    local.get 15
                                    f32.load
                                    local.tee 7
                                    local.get 6
                                    local.get 6
                                    local.get 7
                                    f32.lt
                                    select
                                    local.tee 4
                                    local.get 4
                                    local.get 9
                                    f32.lt
                                    select
                                    local.tee 4
                                    local.get 4
                                    local.get 8
                                    f32.lt
                                    select
                                    local.tee 4
                                    local.get 4
                                    local.get 12
                                    f32.lt
                                    select
                                    local.set 6
                                    local.get 12
                                    local.get 8
                                    local.get 9
                                    local.get 7
                                    local.get 5
                                    local.get 5
                                    local.get 7
                                    f32.gt
                                    select
                                    local.tee 4
                                    local.get 4
                                    local.get 9
                                    f32.gt
                                    select
                                    local.tee 4
                                    local.get 4
                                    local.get 8
                                    f32.gt
                                    select
                                    local.tee 4
                                    local.get 4
                                    local.get 12
                                    f32.gt
                                    select
                                    local.set 5
                                    local.get 15
                                    i32.const 16
                                    i32.add
                                    local.tee 15
                                    local.get 20
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 17
                                local.get 36
                                i64.store offset=16
                                local.get 17
                                local.get 36
                                i64.store offset=128
                                local.get 17
                                i32.const 140
                                i32.add
                                local.get 17
                                i32.const 16
                                i32.add
                                local.get 11
                                local.get 17
                                i32.const 148
                                i32.add
                                call $fn_4889
                                block  ;; label = @15
                                  local.get 17
                                  i32.load offset=144
                                  local.tee 22
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  i32.const 0
                                  local.set 24
                                  local.get 17
                                  i32.load offset=140
                                  local.tee 23
                                  local.set 15
                                  local.get 22
                                  i32.const 3
                                  i32.and
                                  local.tee 20
                                  if  ;; label = @16
                                    loop  ;; label = @17
                                      local.get 15
                                      f32.load
                                      local.tee 4
                                      local.get 6
                                      local.get 4
                                      local.get 6
                                      f32.gt
                                      select
                                      local.set 6
                                      local.get 4
                                      local.get 5
                                      local.get 4
                                      local.get 5
                                      f32.lt
                                      select
                                      local.set 5
                                      local.get 15
                                      i32.const 4
                                      i32.add
                                      local.set 15
                                      local.get 24
                                      i32.const 1
                                      i32.add
                                      local.tee 24
                                      local.get 20
                                      i32.ne
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  local.get 22
                                  i32.const 1
                                  i32.sub
                                  i32.const 1073741823
                                  i32.and
                                  i32.const 3
                                  i32.lt_u
                                  br_if 0 (;@15;)
                                  local.get 23
                                  local.get 22
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  local.set 20
                                  loop  ;; label = @16
                                    local.get 15
                                    f32.load offset=12
                                    local.tee 12
                                    local.get 15
                                    f32.load offset=8
                                    local.tee 8
                                    local.get 15
                                    f32.load offset=4
                                    local.tee 9
                                    local.get 15
                                    f32.load
                                    local.tee 7
                                    local.get 6
                                    local.get 6
                                    local.get 7
                                    f32.lt
                                    select
                                    local.tee 4
                                    local.get 4
                                    local.get 9
                                    f32.lt
                                    select
                                    local.tee 4
                                    local.get 4
                                    local.get 8
                                    f32.lt
                                    select
                                    local.tee 4
                                    local.get 4
                                    local.get 12
                                    f32.lt
                                    select
                                    local.set 6
                                    local.get 12
                                    local.get 8
                                    local.get 9
                                    local.get 7
                                    local.get 5
                                    local.get 5
                                    local.get 7
                                    f32.gt
                                    select
                                    local.tee 4
                                    local.get 4
                                    local.get 9
                                    f32.gt
                                    select
                                    local.tee 4
                                    local.get 4
                                    local.get 8
                                    f32.gt
                                    select
                                    local.tee 4
                                    local.get 4
                                    local.get 12
                                    f32.gt
                                    select
                                    local.set 5
                                    local.get 15
                                    i32.const 16
                                    i32.add
                                    local.tee 15
                                    local.get 20
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 21
                                i32.const 1
                                i32.and
                                if (result i32)  ;; label = @15
                                  block  ;; label = @16
                                    local.get 10
                                    local.get 16
                                    f32.load offset=4
                                    local.tee 4
                                    f32.lt
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 4
                                    local.get 11
                                    f32.lt
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 16
                                    f32.load
                                    local.tee 4
                                    local.get 6
                                    local.get 4
                                    local.get 6
                                    f32.gt
                                    select
                                    local.set 6
                                    local.get 4
                                    local.get 5
                                    local.get 4
                                    local.get 5
                                    f32.lt
                                    select
                                    local.set 5
                                  end
                                  local.get 16
                                  i32.const 8
                                  i32.add
                                else
                                  local.get 16
                                end
                                local.set 15
                                local.get 21
                                i32.const 536870911
                                i32.and
                                i32.const 1
                                i32.eq
                                br_if 1 (;@13;)
                                local.get 16
                                local.get 21
                                i32.const 3
                                i32.shl
                                i32.add
                                local.set 16
                                loop  ;; label = @15
                                  block  ;; label = @16
                                    local.get 10
                                    local.get 15
                                    f32.load offset=4
                                    local.tee 4
                                    f32.lt
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 4
                                    local.get 11
                                    f32.lt
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 15
                                    f32.load
                                    local.tee 4
                                    local.get 6
                                    local.get 4
                                    local.get 6
                                    f32.gt
                                    select
                                    local.set 6
                                    local.get 4
                                    local.get 5
                                    local.get 4
                                    local.get 5
                                    f32.lt
                                    select
                                    local.set 5
                                  end
                                  block  ;; label = @16
                                    local.get 10
                                    local.get 15
                                    f32.load offset=12
                                    local.tee 4
                                    f32.lt
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 4
                                    local.get 11
                                    f32.lt
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 15
                                    f32.load offset=8
                                    local.tee 4
                                    local.get 6
                                    local.get 4
                                    local.get 6
                                    f32.gt
                                    select
                                    local.set 6
                                    local.get 4
                                    local.get 5
                                    local.get 4
                                    local.get 5
                                    f32.lt
                                    select
                                    local.set 5
                                  end
                                  local.get 15
                                  i32.const 16
                                  i32.add
                                  local.tee 15
                                  local.get 16
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                                br 1 (;@13;)
                              end
                              local.get 21
                              i32.eqz
                              br_if 4 (;@9;)
                              local.get 17
                              local.get 16
                              f32.load offset=4
                              local.tee 7
                              f32.store offset=148
                              local.get 21
                              i32.const 1
                              i32.eq
                              br_if 4 (;@9;)
                              local.get 17
                              local.get 16
                              f32.load offset=12
                              local.tee 4
                              f32.store offset=140
                              local.get 21
                              i32.const 2
                              i32.le_u
                              br_if 4 (;@9;)
                              local.get 17
                              local.get 16
                              f32.load offset=20
                              local.tee 8
                              f32.store offset=128
                              local.get 21
                              i32.const 3
                              i32.eq
                              br_if 4 (;@9;)
                              local.get 17
                              local.get 16
                              f32.load offset=28
                              local.tee 9
                              f32.store offset=36
                              local.get 4
                              local.get 7
                              local.get 4
                              local.get 7
                              f32.lt
                              local.tee 22
                              select
                              local.set 7
                              local.get 17
                              i32.const 140
                              i32.add
                              local.tee 20
                              local.get 17
                              i32.const 148
                              i32.add
                              local.tee 15
                              local.get 22
                              select
                              local.set 23
                              local.get 15
                              local.get 20
                              local.get 22
                              select
                              local.tee 15
                              f32.load
                              local.set 4
                              block  ;; label = @14
                                local.get 8
                                local.get 9
                                f32.gt
                                if  ;; label = @15
                                  local.get 17
                                  i32.const 36
                                  i32.add
                                  local.get 23
                                  local.get 7
                                  local.get 9
                                  f32.gt
                                  select
                                  local.set 24
                                  local.get 4
                                  local.get 8
                                  f32.gt
                                  br_if 1 (;@14;)
                                  local.get 17
                                  i32.const 128
                                  i32.add
                                  local.set 15
                                  br 1 (;@14;)
                                end
                                local.get 17
                                i32.const 128
                                i32.add
                                local.get 23
                                local.get 7
                                local.get 8
                                f32.gt
                                select
                                local.set 24
                                local.get 4
                                local.get 9
                                f32.gt
                                br_if 0 (;@14;)
                                local.get 17
                                i32.const 36
                                i32.add
                                local.set 15
                              end
                              local.get 10
                              local.get 15
                              f32.load
                              f32.le
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 24
                              f32.load
                              local.get 11
                              f32.le
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 17
                              local.get 16
                              i64.extend_i32_u
                              local.get 21
                              i64.extend_i32_u
                              i64.const 32
                              i64.shl
                              i64.or
                              local.tee 36
                              i64.store offset=128
                              local.get 17
                              local.get 36
                              i64.store offset=8
                              local.get 17
                              i32.const 140
                              i32.add
                              local.get 17
                              i32.const 8
                              i32.add
                              local.get 10
                              local.get 17
                              i32.const 148
                              i32.add
                              call $fn_4899
                              block  ;; label = @14
                                local.get 17
                                i32.load offset=144
                                local.tee 22
                                i32.eqz
                                br_if 0 (;@14;)
                                i32.const 0
                                local.set 24
                                local.get 17
                                i32.load offset=140
                                local.tee 23
                                local.set 15
                                local.get 22
                                i32.const 3
                                i32.and
                                local.tee 20
                                if  ;; label = @15
                                  loop  ;; label = @16
                                    local.get 15
                                    f32.load
                                    local.tee 4
                                    local.get 6
                                    local.get 4
                                    local.get 6
                                    f32.gt
                                    select
                                    local.set 6
                                    local.get 4
                                    local.get 5
                                    local.get 4
                                    local.get 5
                                    f32.lt
                                    select
                                    local.set 5
                                    local.get 15
                                    i32.const 4
                                    i32.add
                                    local.set 15
                                    local.get 24
                                    i32.const 1
                                    i32.add
                                    local.tee 24
                                    local.get 20
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 22
                                i32.const 1
                                i32.sub
                                i32.const 1073741823
                                i32.and
                                i32.const 3
                                i32.lt_u
                                br_if 0 (;@14;)
                                local.get 23
                                local.get 22
                                i32.const 2
                                i32.shl
                                i32.add
                                local.set 20
                                loop  ;; label = @15
                                  local.get 15
                                  f32.load offset=12
                                  local.tee 12
                                  local.get 15
                                  f32.load offset=8
                                  local.tee 8
                                  local.get 15
                                  f32.load offset=4
                                  local.tee 9
                                  local.get 15
                                  f32.load
                                  local.tee 7
                                  local.get 6
                                  local.get 6
                                  local.get 7
                                  f32.lt
                                  select
                                  local.tee 4
                                  local.get 4
                                  local.get 9
                                  f32.lt
                                  select
                                  local.tee 4
                                  local.get 4
                                  local.get 8
                                  f32.lt
                                  select
                                  local.tee 4
                                  local.get 4
                                  local.get 12
                                  f32.lt
                                  select
                                  local.set 6
                                  local.get 12
                                  local.get 8
                                  local.get 9
                                  local.get 7
                                  local.get 5
                                  local.get 5
                                  local.get 7
                                  f32.gt
                                  select
                                  local.tee 4
                                  local.get 4
                                  local.get 9
                                  f32.gt
                                  select
                                  local.tee 4
                                  local.get 4
                                  local.get 8
                                  f32.gt
                                  select
                                  local.tee 4
                                  local.get 4
                                  local.get 12
                                  f32.gt
                                  select
                                  local.set 5
                                  local.get 15
                                  i32.const 16
                                  i32.add
                                  local.tee 15
                                  local.get 20
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 17
                              local.get 36
                              i64.store
                              local.get 17
                              local.get 36
                              i64.store offset=128
                              local.get 17
                              i32.const 140
                              i32.add
                              local.get 17
                              local.get 11
                              local.get 17
                              i32.const 148
                              i32.add
                              call $fn_4899
                              block  ;; label = @14
                                local.get 17
                                i32.load offset=144
                                local.tee 22
                                i32.eqz
                                br_if 0 (;@14;)
                                i32.const 0
                                local.set 24
                                local.get 17
                                i32.load offset=140
                                local.tee 23
                                local.set 15
                                local.get 22
                                i32.const 3
                                i32.and
                                local.tee 20
                                if  ;; label = @15
                                  loop  ;; label = @16
                                    local.get 15
                                    f32.load
                                    local.tee 4
                                    local.get 6
                                    local.get 4
                                    local.get 6
                                    f32.gt
                                    select
                                    local.set 6
                                    local.get 4
                                    local.get 5
                                    local.get 4
                                    local.get 5
                                    f32.lt
                                    select
                                    local.set 5
                                    local.get 15
                                    i32.const 4
                                    i32.add
                                    local.set 15
                                    local.get 24
                                    i32.const 1
                                    i32.add
                                    local.tee 24
                                    local.get 20
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 22
                                i32.const 1
                                i32.sub
                                i32.const 1073741823
                                i32.and
                                i32.const 3
                                i32.lt_u
                                br_if 0 (;@14;)
                                local.get 23
                                local.get 22
                                i32.const 2
                                i32.shl
                                i32.add
                                local.set 20
                                loop  ;; label = @15
                                  local.get 15
                                  f32.load offset=12
                                  local.tee 12
                                  local.get 15
                                  f32.load offset=8
                                  local.tee 8
                                  local.get 15
                                  f32.load offset=4
                                  local.tee 9
                                  local.get 15
                                  f32.load
                                  local.tee 7
                                  local.get 6
                                  local.get 6
                                  local.get 7
                                  f32.lt
                                  select
                                  local.tee 4
                                  local.get 4
                                  local.get 9
                                  f32.lt
                                  select
                                  local.tee 4
                                  local.get 4
                                  local.get 8
                                  f32.lt
                                  select
                                  local.tee 4
                                  local.get 4
                                  local.get 12
                                  f32.lt
                                  select
                                  local.set 6
                                  local.get 12
                                  local.get 8
                                  local.get 9
                                  local.get 7
                                  local.get 5
                                  local.get 5
                                  local.get 7
                                  f32.gt
                                  select
                                  local.tee 4
                                  local.get 4
                                  local.get 9
                                  f32.gt
                                  select
                                  local.tee 4
                                  local.get 4
                                  local.get 8
                                  f32.gt
                                  select
                                  local.tee 4
                                  local.get 4
                                  local.get 12
                                  f32.gt
                                  select
                                  local.set 5
                                  local.get 15
                                  i32.const 16
                                  i32.add
                                  local.tee 15
                                  local.get 20
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 21
                              i32.const 1
                              i32.and
                              if (result i32)  ;; label = @14
                                block  ;; label = @15
                                  local.get 10
                                  local.get 16
                                  f32.load offset=4
                                  local.tee 4
                                  f32.lt
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 4
                                  local.get 11
                                  f32.lt
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 16
                                  f32.load
                                  local.tee 4
                                  local.get 6
                                  local.get 4
                                  local.get 6
                                  f32.gt
                                  select
                                  local.set 6
                                  local.get 4
                                  local.get 5
                                  local.get 4
                                  local.get 5
                                  f32.lt
                                  select
                                  local.set 5
                                end
                                local.get 16
                                i32.const 8
                                i32.add
                              else
                                local.get 16
                              end
                              local.set 15
                              local.get 21
                              i32.const 536870911
                              i32.and
                              i32.const 1
                              i32.eq
                              br_if 0 (;@13;)
                              local.get 16
                              local.get 21
                              i32.const 3
                              i32.shl
                              i32.add
                              local.set 16
                              loop  ;; label = @14
                                block  ;; label = @15
                                  local.get 10
                                  local.get 15
                                  f32.load offset=4
                                  local.tee 4
                                  f32.lt
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 4
                                  local.get 11
                                  f32.lt
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 15
                                  f32.load
                                  local.tee 4
                                  local.get 6
                                  local.get 4
                                  local.get 6
                                  f32.gt
                                  select
                                  local.set 6
                                  local.get 4
                                  local.get 5
                                  local.get 4
                                  local.get 5
                                  f32.lt
                                  select
                                  local.set 5
                                end
                                block  ;; label = @15
                                  local.get 10
                                  local.get 15
                                  f32.load offset=12
                                  local.tee 4
                                  f32.lt
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 4
                                  local.get 11
                                  f32.lt
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 15
                                  f32.load offset=8
                                  local.tee 4
                                  local.get 6
                                  local.get 4
                                  local.get 6
                                  f32.gt
                                  select
                                  local.set 6
                                  local.get 4
                                  local.get 5
                                  local.get 4
                                  local.get 5
                                  f32.lt
                                  select
                                  local.set 5
                                end
                                local.get 15
                                i32.const 16
                                i32.add
                                local.tee 15
                                local.get 16
                                i32.ne
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 17
                            i32.const 40
                            i32.add
                            local.get 35
                            call $fn_392
                            local.get 17
                            i32.load8_u offset=56
                            br_if 0 (;@12;)
                          end
                          local.get 25
                          local.get 6
                          f32.store offset=16
                          local.get 25
                          local.get 5
                          f32.store offset=12
                          local.get 5
                          local.get 6
                          f32.ge
                          i32.eqz
                          br_if 1 (;@10;)
                        end
                        local.get 25
                        i64.const -36028799174836225
                        i64.store offset=12 align=4
                        br 3 (;@7;)
                      end
                      local.get 28
                      i32.load
                      local.set 15
                      local.get 2
                      if  ;; label = @10
                        local.get 2
                        local.get 15
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 16
                        local.get 14
                        local.get 13
                        local.get 5
                        f32.mul
                        f32.add
                        f32.store
                        local.get 16
                        local.get 14
                        local.get 13
                        local.get 25
                        f32.load offset=16
                        f32.mul
                        f32.add
                        f32.store offset=4
                      end
                      local.get 28
                      local.get 15
                      i32.const 2
                      i32.add
                      i32.store
                      br 2 (;@7;)
                    end
                    unreachable
                  end
                  local.get 15
                  f32.load offset=12
                  local.tee 4
                  local.get 15
                  f32.load offset=16
                  f32.lt
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 28
                  i32.load
                  local.set 20
                  local.get 2
                  if  ;; label = @8
                    local.get 2
                    local.get 20
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee 16
                    local.get 14
                    local.get 13
                    local.get 4
                    f32.mul
                    f32.add
                    f32.store
                    local.get 16
                    local.get 14
                    local.get 13
                    local.get 15
                    f32.load offset=16
                    f32.mul
                    f32.add
                    f32.store offset=4
                  end
                  local.get 28
                  local.get 20
                  i32.const 2
                  i32.add
                  i32.store
                end
                local.get 17
                i32.const 160
                i32.add
                global.set 0
                local.get 31
                i32.const 1
                i32.atomic.rmw.add offset=236
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 32
                  i32.const 1
                  call $fn_255
                end
              end
              local.get 27
              i32.const 8
              i32.add
              local.set 27
              local.get 30
              i32.const 4
              i32.add
              local.tee 30
              local.get 34
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 28
          i32.load
          local.set 27
          local.get 29
          call $fn_871
          local.get 18
          i32.const 136
          i32.add
          call $fn_422
          drop
          block  ;; label = @4
            local.get 18
            i32.load offset=280
            local.tee 16
            i32.eqz
            br_if 0 (;@4;)
            local.get 16
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 16
            local.get 16
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 26
          call $fn_249
          drop
          local.get 18
          i32.const 352
          i32.add
          global.set 0
          local.get 19
          local.get 27
          i32.store offset=20
        end
        local.get 0
        i32.const 56
        i32.add
        local.tee 0
        local.get 33
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 19
    i32.load offset=104
    local.tee 0
    if  ;; label = @1
      local.get 19
      local.get 0
      i32.store offset=108
      local.get 19
      i32.load offset=112
      drop
      local.get 0
      call $free
    end
    local.get 19
    i32.load offset=48
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.tee 2
      local.get 19
      i32.load offset=52
      local.tee 0
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.const 20
            i32.sub
            i32.load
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
          local.get 1
          local.get 0
          i32.const 56
          i32.sub
          local.tee 0
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 19
        i32.load offset=48
        local.set 2
      end
      local.get 19
      local.get 1
      i32.store offset=52
      local.get 19
      i32.load offset=56
      drop
      local.get 2
      call $free
    end
    local.get 19
    i32.load offset=44
    local.set 0
    local.get 19
    i32.const 0
    i32.store offset=44
    local.get 0
    if  ;; label = @1
      local.get 0
      call $free_if_nonzero_208
    end
    local.get 19
    i32.load offset=36
    local.set 0
    local.get 19
    i32.const 0
    i32.store offset=36
    local.get 0
    if  ;; label = @1
      local.get 0
      call $free_if_nonzero_208
    end
    local.get 19
    i32.load8_u offset=172
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 19
      i32.const 120
      i32.add
      call $fn_249
      drop
    end
    local.get 19
    i32.const 176
    i32.add
    global.set 0
    local.get 27)
  ;; Function 5483
  ;; Direct callers in the API: pencil_text_blob_make_from_glyphs, pencil_text_blob_make_from_text
  (func $fn_5483 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 i64)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i64.const 0
    i64.store offset=48
    local.get 5
    i64.const 0
    i64.store offset=88 align=4
    block  ;; label = @1
      local.get 3
      local.get 1
      local.get 2
      local.get 4
      local.get 5
      i32.const 48
      i32.add
      call $fn_1128
      local.tee 6
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 5
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=104 align=8
      local.get 5
      i32.const 0
      i32.store8 offset=120
      local.get 5
      i32.const 0
      i32.store offset=124
      local.get 5
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=88 align=8
      local.get 5
      i64.const 0
      i64.store offset=40
      local.get 5
      i64.const 0
      i64.store offset=144 align=4
      local.get 5
      i32.const 88
      i32.add
      local.get 3
      i32.const 2
      local.get 6
      i32.const 0
      local.get 5
      i32.const 40
      i32.add
      i32.const 0
      call $fn_1226
      local.get 5
      local.get 6
      i32.store offset=84
      local.get 5
      local.get 5
      i32.load offset=128
      local.tee 9
      i32.store offset=80
      local.get 5
      local.get 5
      i64.load offset=80 align=4
      i64.store offset=32
      local.get 5
      i32.load offset=132
      local.set 10
      local.get 3
      local.get 1
      local.get 2
      local.get 4
      local.get 5
      i32.const 32
      i32.add
      call $fn_1128
      drop
      local.get 5
      local.get 6
      i32.store offset=76
      local.get 5
      local.get 9
      i32.store offset=72
      local.get 5
      local.get 6
      i32.store offset=68
      local.get 5
      local.get 10
      i32.store offset=64
      local.get 5
      i64.const 0
      i64.store offset=56 align=4
      local.get 5
      i64.const 0
      i64.store offset=8
      local.get 5
      local.get 5
      i64.load offset=72 align=4
      i64.store offset=24
      local.get 5
      local.get 5
      i64.load offset=64 align=4
      i64.store offset=16
      i32.const 0
      local.set 2
      global.get 0
      i32.const 272
      i32.sub
      local.tee 1
      global.set 0
      local.get 1
      i32.const 132
      i32.add
      local.tee 4
      local.get 3
      i32.const 0
      call $fn_2103
      local.get 1
      i32.const 36
      i32.add
      local.get 4
      call $fn_980
      local.set 6
      local.get 1
      local.get 5
      i64.load offset=24 align=4
      local.tee 18
      i64.store offset=8
      local.get 1
      local.get 18
      i64.store offset=16
      local.get 1
      i32.const 28
      i32.add
      local.get 6
      local.get 1
      i32.const 8
      i32.add
      call $fn_1384
      block  ;; label = @2
        local.get 1
        i32.load offset=32
        local.tee 3
        local.get 5
        i32.load offset=20
        local.tee 4
        local.get 3
        local.get 4
        i32.lt_u
        select
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=16
        local.set 4
        local.get 5
        f32.load offset=8
        local.set 14
        local.get 5
        f32.load offset=12
        local.set 15
        local.get 3
        i32.const 1
        i32.ne
        if  ;; label = @3
          local.get 1
          i32.load offset=28
          local.set 9
          local.get 3
          i32.const -2
          i32.and
          local.set 11
          i32.const 0
          local.set 10
          loop  ;; label = @4
            local.get 4
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            local.tee 7
            local.get 15
            f32.store offset=4
            local.get 7
            local.get 14
            f32.store
            local.get 9
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 7
            f32.load offset=20
            local.set 16
            local.get 4
            local.get 2
            i32.const 1
            i32.or
            local.tee 12
            i32.const 3
            i32.shl
            i32.add
            local.tee 13
            local.get 15
            local.get 7
            f32.load offset=24
            local.get 1
            f32.load offset=268
            local.tee 15
            f32.mul
            f32.add
            local.tee 17
            f32.store offset=4
            local.get 13
            local.get 14
            local.get 16
            local.get 15
            f32.mul
            f32.add
            local.tee 14
            f32.store
            local.get 17
            local.get 9
            local.get 12
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 7
            f32.load offset=24
            local.get 1
            f32.load offset=268
            local.tee 16
            f32.mul
            f32.add
            local.set 15
            local.get 14
            local.get 7
            f32.load offset=20
            local.get 16
            f32.mul
            f32.add
            local.set 14
            local.get 2
            i32.const 2
            i32.add
            local.set 2
            local.get 10
            i32.const 2
            i32.add
            local.tee 10
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.tee 2
        local.get 15
        f32.store offset=4
        local.get 2
        local.get 14
        f32.store
      end
      local.get 6
      call $fn_871
      local.get 1
      i32.const 132
      i32.add
      call $fn_422
      drop
      local.get 1
      i32.const 272
      i32.add
      global.set 0
      local.get 5
      i32.load offset=116
      if  ;; label = @2
        local.get 5
        i32.load8_u offset=120
        i32.const 1
        i32.eq
        if  ;; label = @3
          block  ;; label = @4
            local.get 5
            i32.load offset=88
            local.get 5
            i32.load offset=124
            i32.add
            local.tee 1
            i32.load8_u offset=32
            i32.const 3
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 5
              i32.const 144
              i32.add
              local.get 1
              call $fn_1371
              br 1 (;@4;)
            end
            local.get 5
            i32.const 144
            i32.add
            local.get 1
            call $fn_1535
          end
          local.get 5
          i32.const 100
          i32.add
          local.get 5
          i32.const 144
          i32.add
          call $fn_338
          local.get 5
          i32.const 0
          i32.store8 offset=120
        end
        local.get 5
        i32.load offset=88
        local.tee 8
        local.get 5
        i32.load offset=124
        i32.add
        local.tee 1
        local.get 1
        i32.load offset=32
        i32.const 4
        i32.or
        i32.store offset=32
        local.get 5
        i32.const 0
        i32.store offset=88
        local.get 8
        i32.const 1
        i32.store
        local.get 8
        local.get 5
        v128.load offset=100 align=4
        v128.store offset=4 align=4
        loop  ;; label = @3
          i32.const 928840
          i32.const 1
          i32.atomic.rmw.add
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
        end
        local.get 8
        i64.const 0
        i64.store offset=24 align=4
        local.get 8
        local.get 1
        i32.store offset=20
        local.get 5
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=100 align=4
        local.get 5
        i32.const 0
        i32.store offset=116
        local.get 5
        i64.const 0
        i64.store offset=92 align=4
        local.get 5
        i32.const 0
        i32.store offset=124
      end
      local.get 0
      local.get 8
      i32.store
      local.get 5
      i32.const 88
      i32.add
      call $fn_1536
    end
    local.get 5
    i32.const 160
    i32.add
    global.set 0)
  ;; Function 5484
  (func $fn_5484 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i64.const 0
    i64.store
    local.get 3
    i64.const 0
    i64.store offset=8 align=4
    local.get 0
    local.get 1
    i32.const 2
    local.get 2
    i32.const 0
    local.get 3
    i32.const 0
    call $fn_1226
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 0
    i32.const 40
    i32.add)
  ;; Function 5485
  (func $fn_5485 (type 5) (param i32 i32 i32) (result i32)
    (local i64 i32)
    local.get 2
    i32.load8_u
    local.get 0
    i32.const 0
    i32.ge_s
    i32.and
    local.get 1
    i32.const 316432
    i32.add
    i64.load8_u
    local.get 0
    i64.extend_i32_u
    i64.mul
    local.tee 3
    i32.wrap_i64
    local.tee 1
    i32.const 1073741824
    i32.lt_u
    local.get 3
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.const 0
    i32.ne
    i32.const -1
    i32.xor
    i32.and
    local.get 0
    i32.const 1
    i32.shl
    local.tee 0
    i32.const -39
    i32.lt_u
    i32.and
    local.get 0
    i32.const 3
    i32.add
    i32.const -4
    i32.and
    i32.const 36
    i32.add
    local.tee 4
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.tee 0
    local.get 4
    i32.ge_u
    i32.and
    i32.and
    local.set 1
    local.get 2
    local.get 1
    local.get 0
    i32.const -3
    i32.lt_u
    i32.and
    i32.store8
    local.get 0
    i32.const 3
    i32.add
    i32.const -4
    i32.and)
  ;; Function 5486
  (func $fn_5486 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 i64 i64 i64 v128)
    global.get 0
    i32.const 272
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    i32.const 112
    i32.add
    local.tee 3
    local.get 1
    i32.const 35
    i32.add
    i32.const -4
    i32.and
    i32.store
    local.get 3
    i32.load
    if  ;; label = @1
      loop  ;; label = @2
        local.get 3
        i32.load
        local.tee 4
        i32.load offset=32
        i32.const 3
        i32.and
        i32.const 2
        i32.ne
        if  ;; label = @3
          local.get 4
          i32.load offset=20
          local.get 9
          i32.add
          local.set 9
        end
        local.get 3
        i32.load
        local.tee 4
        i32.load offset=32
        i32.const 3
        i32.and
        i32.const 3
        i32.eq
        if  ;; label = @3
          local.get 4
          i32.load offset=20
          local.get 5
          i32.add
          local.set 5
        end
        local.get 3
        call $fn_2570
        local.get 3
        i32.load
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 9
      local.get 0
      local.tee 6
      i32.load
      i32.le_s
      br_if 0 (;@1;)
      local.get 6
      local.get 9
      i32.store
      local.get 9
      if (result i32)  ;; label = @2
        local.get 9
        i32.const 8
        call $fn_277
      else
        i32.const 0
      end
      local.set 9
      local.get 6
      i32.load offset=4
      local.set 0
      local.get 6
      local.get 9
      i32.store offset=4
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $free_if_nonzero_208
    end
    block  ;; label = @1
      local.get 5
      local.get 6
      i32.load offset=8
      i32.le_s
      br_if 0 (;@1;)
      local.get 6
      local.get 5
      i32.store offset=8
      local.get 5
      if (result i32)  ;; label = @2
        local.get 5
        i32.const 8
        call $fn_277
      else
        i32.const 0
      end
      local.set 9
      local.get 6
      i32.load offset=12
      local.set 0
      local.get 6
      local.get 9
      i32.store offset=12
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $free_if_nonzero_208
    end
    local.get 6
    i32.load offset=16
    local.tee 3
    local.get 6
    i32.load offset=20
    local.tee 0
    i32.ne
    if  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.const 20
          i32.sub
          i32.load
          local.tee 9
          i32.eqz
          br_if 0 (;@3;)
          local.get 9
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 9
          local.get 9
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 3
        local.get 0
        i32.const 56
        i32.sub
        local.tee 0
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 6
    local.get 3
    i32.store offset=20
    local.get 6
    i32.load offset=12
    local.set 14
    local.get 6
    i32.load offset=4
    local.set 9
    local.get 7
    i32.const 12
    i32.add
    local.tee 0
    local.get 1
    i32.const 35
    i32.add
    i32.const -4
    i32.and
    i32.store
    local.get 0
    local.tee 11
    i32.load
    local.tee 12
    if  ;; label = @1
      local.get 6
      i32.const 16
      i32.add
      local.set 17
      loop  ;; label = @2
        block  ;; label = @3
          local.get 12
          i32.load offset=20
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 12
          f32.load offset=4
          local.tee 20
          local.get 20
          f32.sub
          local.get 12
          f32.load offset=8
          f32.mul
          local.get 12
          f32.load offset=12
          f32.mul
          local.tee 20
          local.get 20
          f32.ne
          br_if 0 (;@3;)
          local.get 12
          i32.const 36
          i32.add
          local.set 15
          i32.const 0
          local.set 16
          i64.const 0
          local.set 24
          i64.const 0
          local.set 23
          i32.const 0
          local.set 10
          i32.const 0
          local.set 3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 11
                      i32.load
                      i32.load offset=32
                      i32.const 3
                      i32.and
                      br_table 0 (;@9;) 1 (;@8;) 2 (;@7;) 3 (;@6;) 5 (;@4;)
                    end
                    local.get 11
                    i32.load
                    i64.load offset=24 align=4
                    local.set 23
                    local.get 7
                    i32.const 112
                    i32.add
                    local.tee 3
                    local.get 12
                    i32.const 0
                    i32.const 3
                    call $via_canvas_draw_simple_text_1796
                    local.get 7
                    i32.const 16
                    i32.add
                    local.get 3
                    call $fn_980
                    local.set 8
                    local.get 7
                    local.get 15
                    i64.extend_i32_u
                    local.get 0
                    i64.extend_i32_u
                    i64.const 32
                    i64.shl
                    i64.or
                    local.tee 25
                    i64.store offset=256
                    local.get 7
                    local.get 25
                    i64.store
                    local.get 7
                    i32.const 264
                    i32.add
                    local.get 8
                    local.get 7
                    call $fn_1384
                    block  ;; label = @9
                      local.get 7
                      i32.load offset=268
                      local.tee 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 23
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      f32.reinterpret_i32
                      local.set 20
                      local.get 23
                      i32.wrap_i64
                      f32.reinterpret_i32
                      local.set 21
                      local.get 9
                      local.set 4
                      local.get 7
                      i32.load offset=264
                      local.tee 18
                      local.set 5
                      local.get 3
                      i32.const 3
                      i32.and
                      local.tee 19
                      if  ;; label = @10
                        loop  ;; label = @11
                          local.get 5
                          i32.load
                          local.set 13
                          local.get 4
                          local.get 20
                          f32.store offset=4
                          local.get 4
                          local.get 21
                          f32.store
                          local.get 5
                          i32.const 4
                          i32.add
                          local.set 5
                          local.get 4
                          i32.const 8
                          i32.add
                          local.set 4
                          local.get 20
                          local.get 13
                          f32.load offset=24
                          f32.add
                          local.set 20
                          local.get 21
                          local.get 13
                          f32.load offset=20
                          f32.add
                          local.set 21
                          local.get 10
                          i32.const 1
                          i32.add
                          local.tee 10
                          local.get 19
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 3
                      i32.const 1
                      i32.sub
                      i32.const 1073741823
                      i32.and
                      i32.const 3
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 18
                      local.get 3
                      i32.const 2
                      i32.shl
                      i32.add
                      local.set 13
                      loop  ;; label = @10
                        local.get 5
                        i32.load
                        local.set 3
                        local.get 4
                        local.get 20
                        f32.store offset=4
                        local.get 4
                        local.get 21
                        f32.store
                        local.get 5
                        i32.load offset=4
                        local.set 10
                        local.get 3
                        f32.load offset=20
                        local.set 22
                        local.get 4
                        local.get 20
                        local.get 3
                        f32.load offset=24
                        f32.add
                        local.tee 20
                        f32.store offset=12
                        local.get 4
                        local.get 21
                        local.get 22
                        f32.add
                        local.tee 21
                        f32.store offset=8
                        local.get 5
                        i32.load offset=8
                        local.set 3
                        local.get 10
                        f32.load offset=20
                        local.set 22
                        local.get 4
                        local.get 20
                        local.get 10
                        f32.load offset=24
                        f32.add
                        local.tee 20
                        f32.store offset=20
                        local.get 4
                        local.get 21
                        local.get 22
                        f32.add
                        local.tee 21
                        f32.store offset=16
                        local.get 5
                        i32.load offset=12
                        local.set 10
                        local.get 3
                        f32.load offset=20
                        local.set 22
                        local.get 4
                        local.get 20
                        local.get 3
                        f32.load offset=24
                        f32.add
                        local.tee 20
                        f32.store offset=28
                        local.get 4
                        local.get 21
                        local.get 22
                        f32.add
                        local.tee 21
                        f32.store offset=24
                        local.get 4
                        i32.const 32
                        i32.add
                        local.set 4
                        local.get 20
                        local.get 10
                        f32.load offset=24
                        f32.add
                        local.set 20
                        local.get 21
                        local.get 10
                        f32.load offset=20
                        f32.add
                        local.set 21
                        local.get 5
                        i32.const 16
                        i32.add
                        local.tee 5
                        local.get 13
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 8
                    call $fn_871
                    local.get 7
                    i32.const 112
                    i32.add
                    call $fn_422
                    drop
                    i64.const 0
                    local.set 23
                    local.get 9
                    local.tee 10
                    local.get 0
                    local.tee 3
                    i32.const 3
                    i32.shl
                    i32.add
                    local.set 9
                    br 4 (;@4;)
                  end
                  i32.const 0
                  local.set 8
                  local.get 9
                  local.set 4
                  local.get 11
                  i32.load
                  local.tee 3
                  local.get 3
                  i32.load offset=20
                  i32.const 1
                  i32.shl
                  i32.const 3
                  i32.add
                  i32.const -4
                  i32.and
                  i32.add
                  i32.const 36
                  i32.add
                  local.tee 3
                  local.set 5
                  local.get 0
                  i32.const 3
                  i32.and
                  local.tee 10
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 5
                      i32.load
                      local.set 13
                      local.get 4
                      local.get 11
                      i32.load
                      i32.load offset=28
                      i32.store offset=4
                      local.get 4
                      local.get 13
                      i32.store
                      local.get 5
                      i32.const 4
                      i32.add
                      local.set 5
                      local.get 4
                      i32.const 8
                      i32.add
                      local.set 4
                      local.get 8
                      i32.const 1
                      i32.add
                      local.tee 8
                      local.get 10
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 0
                  i32.const 1
                  i32.sub
                  i32.const 1073741823
                  i32.and
                  i32.const 3
                  i32.lt_u
                  br_if 2 (;@5;)
                  local.get 3
                  local.get 0
                  i32.const 2
                  i32.shl
                  i32.add
                  local.set 10
                  loop  ;; label = @8
                    local.get 5
                    i32.load
                    local.set 3
                    local.get 4
                    local.get 11
                    i32.load
                    i32.load offset=28
                    i32.store offset=4
                    local.get 4
                    local.get 3
                    i32.store
                    local.get 5
                    i32.load offset=4
                    local.set 8
                    local.get 4
                    local.get 11
                    i32.load
                    local.tee 3
                    i32.load offset=28
                    i32.store offset=12
                    local.get 4
                    local.get 8
                    i32.store offset=8
                    local.get 5
                    i32.load offset=8
                    local.set 8
                    local.get 4
                    local.get 3
                    i32.load offset=28
                    i32.store offset=20
                    local.get 4
                    local.get 8
                    i32.store offset=16
                    local.get 5
                    i32.load offset=12
                    local.set 8
                    local.get 4
                    local.get 3
                    i32.load offset=28
                    i32.store offset=28
                    local.get 4
                    local.get 8
                    i32.store offset=24
                    local.get 4
                    i32.const 32
                    i32.add
                    local.set 4
                    local.get 5
                    i32.const 16
                    i32.add
                    local.tee 5
                    local.get 10
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  br 2 (;@5;)
                end
                local.get 11
                i32.load
                local.tee 3
                local.get 3
                i32.load offset=20
                i32.const 1
                i32.shl
                i32.const 3
                i32.add
                i32.const -4
                i32.and
                i32.add
                i32.const 36
                i32.add
                local.set 10
                local.get 0
                local.set 3
                br 2 (;@4;)
              end
              local.get 9
              local.set 5
              local.get 14
              local.set 8
              local.get 11
              i32.load
              local.tee 3
              local.get 3
              i32.load offset=20
              i32.const 1
              i32.shl
              i32.const 3
              i32.add
              i32.const -4
              i32.and
              i32.add
              i32.const 36
              i32.add
              local.tee 3
              local.set 4
              local.get 0
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 5
                local.get 3
                i64.load offset=8 align=4
                i64.store align=4
                local.get 8
                local.get 3
                i64.load align=4
                i64.store align=4
                local.get 8
                i32.const 8
                i32.add
                local.set 8
                local.get 5
                i32.const 8
                i32.add
                local.set 5
                local.get 3
                i32.const 16
                i32.add
                local.set 4
              end
              local.get 0
              i32.const 268435455
              i32.and
              i32.const 1
              i32.ne
              if  ;; label = @6
                local.get 3
                local.get 0
                i32.const 4
                i32.shl
                i32.add
                local.set 3
                loop  ;; label = @7
                  local.get 5
                  local.get 4
                  i64.load offset=8 align=4
                  i64.store align=4
                  local.get 8
                  local.get 4
                  i64.load align=4
                  i64.store align=4
                  local.get 5
                  local.get 4
                  i64.load offset=24 align=4
                  i64.store offset=8 align=4
                  local.get 8
                  local.get 4
                  i64.load offset=16 align=4
                  i64.store offset=8 align=4
                  local.get 8
                  i32.const 16
                  i32.add
                  local.set 8
                  local.get 5
                  i32.const 16
                  i32.add
                  local.set 5
                  local.get 4
                  i32.const 32
                  i32.add
                  local.tee 4
                  local.get 3
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              i64.extend_i32_u
              i64.const 32
              i64.shl
              local.set 23
              local.get 14
              i64.extend_i32_u
              local.set 24
              local.get 9
              local.set 10
              local.get 0
              local.set 3
              local.get 8
              local.set 14
              local.get 5
              local.set 9
              br 1 (;@4;)
            end
            local.get 9
            local.set 10
            local.get 0
            local.set 3
            local.get 4
            local.set 9
          end
          i32.const 0
          local.set 4
          i32.const 0
          local.set 5
          block  ;; label = @4
            local.get 11
            i32.load
            local.tee 8
            i32.load8_u offset=32
            i32.const 8
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 8
            call $fn_2063
            i32.const 4
            i32.add
            local.set 4
            local.get 11
            i32.load
            local.tee 8
            i32.load8_u offset=32
            i32.const 8
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 8
            call $fn_2063
            local.get 8
            i32.load offset=20
            i32.const 2
            i32.shl
            i32.add
            i32.const 4
            i32.add
            local.set 16
            local.get 11
            i32.load
            local.tee 8
            i32.load8_u offset=32
            i32.const 8
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 8
            call $fn_2063
            i32.load
            local.set 5
          end
          local.get 7
          local.get 5
          i32.store offset=268
          local.get 7
          local.get 16
          i32.store offset=264
          local.get 7
          local.get 10
          i64.extend_i32_u
          local.get 3
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.or
          i64.store offset=256
          local.get 7
          local.get 15
          i64.extend_i32_u
          local.get 0
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.or
          i64.store offset=248
          local.get 7
          local.get 23
          local.get 24
          i64.or
          local.tee 23
          i64.store offset=112
          local.get 7
          local.get 4
          i32.store offset=16
          local.get 7
          local.get 0
          i32.const 0
          local.get 4
          select
          i32.store offset=20
          local.get 6
          block (result i32)  ;; label = @4
            local.get 6
            i32.load offset=20
            local.tee 3
            local.get 6
            i32.load offset=24
            i32.lt_u
            if  ;; label = @5
              local.get 7
              i64.load offset=264
              local.set 24
              local.get 7
              i64.load offset=16
              local.set 25
              local.get 3
              local.get 23
              i64.store offset=28 align=4
              local.get 3
              local.get 25
              i64.store offset=20 align=4
              local.get 3
              local.get 24
              i64.store offset=12 align=4
              local.get 3
              local.get 0
              i32.store offset=8
              local.get 3
              local.get 10
              i32.store offset=4
              local.get 3
              local.get 15
              i32.store
              local.get 12
              i32.load
              local.tee 0
              if  ;; label = @6
                local.get 0
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 3
              local.get 0
              i32.store offset=36
              local.get 3
              local.get 12
              i32.const 4
              i32.add
              i64.load align=4
              i64.store offset=40 align=4
              local.get 3
              local.get 12
              i64.load offset=11 align=1
              i64.store offset=47 align=1
              local.get 3
              i32.const 56
              i32.add
              br 1 (;@4;)
            end
            local.get 17
            local.get 12
            local.get 7
            i32.const 256
            i32.add
            local.get 7
            i32.const 248
            i32.add
            local.get 7
            i32.const 264
            i32.add
            local.get 7
            i32.const 16
            i32.add
            local.get 7
            i32.const 112
            i32.add
            call $via_canvas_draw_simple_text_5487
          end
          i32.store offset=20
        end
        local.get 11
        call $fn_2570
        local.get 11
        i32.load
        local.tee 12
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.load offset=20
    local.set 9
    local.get 6
    i32.load offset=16
    local.set 0
    local.get 2
    i64.load align=4
    local.set 23
    local.get 6
    i32.load8_u offset=68
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 6
      i32.const 0
      i32.store8 offset=68
    end
    local.get 7
    local.get 1
    v128.load offset=4 align=4
    v128.store offset=112 align=8
    local.get 6
    local.get 1
    i32.store offset=36
    local.get 6
    local.get 9
    local.get 0
    i32.sub
    i32.const 56
    i32.div_s
    i32.store offset=32
    local.get 6
    local.get 0
    i32.store offset=28
    local.get 7
    v128.load offset=112 align=8
    local.set 26
    local.get 6
    local.get 23
    i64.store offset=56 align=4
    local.get 6
    local.get 26
    v128.store offset=40 align=4
    local.get 6
    local.get 6
    i32.store offset=64
    local.get 6
    i32.const 1
    i32.store8 offset=68
    local.get 7
    i32.const 272
    i32.add
    global.set 0
    local.get 6
    i32.const 28
    i32.add)
  ;; Function 5487
  ;; Direct call path from pencil_canvas_draw_simple_text
  ;; Direct callers in the API: pencil_canvas_draw_simple_text
  (func $via_canvas_draw_simple_text_5487 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64 i64)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 9
      local.get 0
      i32.load
      local.tee 7
      i32.sub
      local.tee 10
      i32.const 56
      i32.div_s
      i32.const 1
      i32.add
      local.tee 8
      i32.const 76695845
      i32.lt_u
      if  ;; label = @2
        i32.const 76695844
        local.get 0
        i32.load offset=8
        local.get 7
        i32.sub
        i32.const 56
        i32.div_s
        local.tee 11
        i32.const 1
        i32.shl
        local.tee 12
        local.get 8
        local.get 8
        local.get 12
        i32.lt_u
        select
        local.get 11
        i32.const 38347922
        i32.ge_u
        select
        local.tee 8
        i32.const 76695845
        i32.ge_u
        br_if 1 (;@1;)
        local.get 8
        i32.const 56
        i32.mul
        local.tee 11
        call $allocate_or_abort_207
        local.set 8
        local.get 3
        i64.load align=4
        local.set 13
        local.get 2
        i64.load align=4
        local.set 14
        local.get 4
        i64.load align=4
        local.set 15
        local.get 5
        i64.load align=4
        local.set 16
        local.get 8
        local.get 10
        i32.add
        local.tee 4
        local.get 6
        i64.load align=4
        i64.store offset=28 align=4
        local.get 4
        local.get 16
        i64.store offset=20 align=4
        local.get 4
        local.get 15
        i64.store offset=12 align=4
        local.get 4
        local.get 14
        i64.store32 offset=4
        local.get 4
        local.get 13
        i64.store32
        local.get 4
        local.get 13
        i64.const 32
        i64.shr_u
        i64.store32 offset=8
        local.get 1
        i32.load
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 0
          i32.load offset=4
          local.tee 9
          local.get 0
          i32.load
          local.tee 7
          i32.sub
          local.set 10
        end
        local.get 4
        local.get 2
        i32.store offset=36
        local.get 4
        local.get 1
        i64.load offset=4 align=4
        i64.store offset=40 align=4
        local.get 4
        local.get 1
        i64.load offset=11 align=1
        i64.store offset=47 align=1
        local.get 4
        local.get 10
        i32.const -56
        i32.div_s
        i32.const 56
        i32.mul
        i32.add
        local.set 3
        local.get 7
        local.get 9
        i32.ne
        if  ;; label = @3
          local.get 7
          local.set 2
          local.get 3
          local.set 1
          loop  ;; label = @4
            local.get 1
            local.get 2
            v128.load align=4
            v128.store align=4
            local.get 1
            local.get 2
            i32.load offset=32
            i32.store offset=32
            local.get 1
            local.get 2
            v128.load offset=16 align=4
            v128.store offset=16 align=4
            local.get 2
            i32.load offset=36
            local.set 5
            local.get 2
            i32.const 0
            i32.store offset=36
            local.get 1
            local.get 5
            i32.store offset=36
            local.get 1
            local.get 2
            i64.load offset=40 align=4
            i64.store offset=40 align=4
            local.get 1
            local.get 2
            i64.load offset=47 align=1
            i64.store offset=47 align=1
            local.get 1
            i32.const 56
            i32.add
            local.set 1
            local.get 2
            i32.const 56
            i32.add
            local.tee 2
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
          loop  ;; label = @4
            block  ;; label = @5
              local.get 7
              i32.load offset=36
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 7
            i32.const 56
            i32.add
            local.tee 7
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 0
          i32.load
          local.set 7
        end
        local.get 0
        local.get 4
        i32.const 56
        i32.add
        local.tee 1
        i32.store offset=4
        local.get 0
        local.get 3
        i32.store
        local.get 0
        i32.load offset=8
        drop
        local.get 0
        local.get 8
        local.get 11
        i32.add
        i32.store offset=8
        local.get 7
        if  ;; label = @3
          local.get 7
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
  ;; Function 5488
  ;; Public source: sktext::glyphrun_source_bounds(SkFont const&, SkPaint const&, SkZip<unsigned short const, SkPoint const>, SkSpan<SkPoint const, 4294967295ul>) | src/text/GlyphRun.cpp | match: close
  ;; Direct callers in the API: pencil_canvas_draw_simple_text
  (func $fn_5488 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 i64 v128)
    global.get 0
    i32.const 384
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 368
    i32.add
    local.get 1
    call $fn_5491
    local.get 3
    i32.load offset=4
    local.set 9
    local.get 3
    i32.load offset=8
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        local.get 6
        f32.load offset=368
        local.get 6
        f32.load offset=376
        f32.lt
        if  ;; label = @3
          local.get 6
          f32.load offset=372
          local.get 6
          f32.load offset=380
          f32.lt
          br_if 1 (;@2;)
        end
        local.get 3
        i32.load
        local.set 3
        local.get 6
        i32.const 224
        i32.add
        local.tee 8
        local.get 1
        local.get 2
        call $fn_2103
        local.get 6
        i32.const 128
        i32.add
        local.get 8
        call $fn_980
        local.set 2
        local.get 6
        local.get 7
        i32.store offset=116
        local.get 6
        local.get 3
        i32.store offset=112
        local.get 6
        local.get 6
        i64.load offset=112 align=4
        i64.store
        local.get 6
        i32.const 120
        i32.add
        local.get 2
        local.get 6
        call $fn_1384
        block  ;; label = @3
          local.get 5
          i32.eqz
          if  ;; label = @4
            local.get 6
            f32.load offset=360
            local.set 15
            local.get 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            local.get 7
            i32.eqz
            br_if 1 (;@3;)
            local.get 6
            i32.load offset=120
            local.set 4
            i32.const 0
            local.set 3
            loop  ;; label = @5
              block  ;; label = @6
                local.get 4
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.tee 1
                i32.load16_s offset=6
                f32.convert_i32_s
                local.tee 17
                local.get 1
                i32.load16_u
                f32.convert_i32_u
                f32.add
                local.tee 16
                local.get 17
                f32.gt
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.load16_s offset=4
                f32.convert_i32_s
                local.tee 18
                local.get 1
                i32.load16_u offset=2
                f32.convert_i32_u
                f32.add
                local.tee 20
                local.get 18
                f32.gt
                i32.eqz
                br_if 0 (;@6;)
                local.get 9
                local.get 3
                i32.const 3
                i32.shl
                i32.add
                local.tee 1
                f32.load offset=4
                local.set 19
                local.get 6
                local.get 15
                local.get 16
                f32.mul
                local.get 1
                f32.load
                local.tee 16
                f32.add
                f32.store offset=80
                local.get 6
                local.get 16
                local.get 15
                local.get 17
                f32.mul
                f32.add
                f32.store offset=72
                local.get 6
                local.get 19
                local.get 15
                local.get 20
                f32.mul
                f32.add
                f32.store offset=84
                local.get 6
                local.get 19
                local.get 15
                local.get 18
                f32.mul
                f32.add
                f32.store offset=76
                local.get 0
                local.get 6
                i32.const 72
                i32.add
                call $fn_338
              end
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=120
          local.set 5
          i32.const 0
          local.set 3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 5
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              local.tee 8
              i32.load
              local.tee 1
              i32.load16_u
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load16_u offset=2
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              i64.const 69784829952
              i64.store offset=64
              local.get 6
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=48
              local.get 6
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=32
              local.get 6
              local.get 9
              local.get 3
              i32.const 3
              i32.shl
              local.tee 1
              i32.add
              local.tee 10
              f32.load
              f32.store offset=16
              local.get 6
              local.get 10
              f32.load offset=4
              f32.store offset=20
              local.get 6
              local.get 1
              local.get 4
              i32.add
              local.tee 1
              f32.load
              f32.store offset=24
              local.get 6
              local.get 1
              f32.load offset=4
              f32.store offset=28
              local.get 6
              local.get 6
              i32.const 32
              i32.add
              local.tee 11
              local.get 6
              i32.const 16
              i32.add
              local.tee 12
              call $fn_1774
              local.tee 1
              i64.load offset=32 align=4
              i64.store offset=104
              local.get 6
              local.get 1
              v128.load offset=16 align=4
              v128.store offset=88 align=8
              local.get 6
              local.get 1
              v128.load align=4
              v128.store offset=72 align=8
              local.get 6
              i32.const 72
              i32.add
              local.tee 13
              local.get 6
              f32.load offset=360
              local.tee 15
              local.get 15
              call $fn_972
              local.get 8
              i32.load
              local.tee 1
              i32.load16_s offset=6
              local.set 8
              local.get 1
              i32.load16_u
              local.set 10
              local.get 1
              i32.load16_s offset=4
              local.set 14
              local.get 1
              i32.load16_u offset=2
              local.set 1
              local.get 6
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=32 align=8
              local.get 6
              local.get 14
              f32.convert_i32_s
              local.tee 15
              f32.store offset=20
              local.get 6
              local.get 15
              local.get 1
              f32.convert_i32_u
              f32.add
              f32.store offset=28
              local.get 6
              local.get 8
              f32.convert_i32_s
              local.tee 15
              f32.store offset=16
              local.get 6
              local.get 15
              local.get 10
              f32.convert_i32_u
              f32.add
              f32.store offset=24
              local.get 13
              local.get 11
              local.get 12
              call $fn_259
              drop
              local.get 0
              local.get 11
              call $fn_338
            end
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 2
        call $fn_871
        local.get 6
        i32.const 224
        i32.add
        call $fn_422
        drop
        br 1 (;@1;)
      end
      local.get 5
      i32.eqz
      if  ;; label = @2
        local.get 6
        local.get 9
        i64.extend_i32_u
        local.get 7
        i64.extend_i32_u
        i64.const 32
        i64.shl
        i64.or
        local.tee 21
        i64.store offset=128
        local.get 6
        local.get 21
        i64.store offset=8
        local.get 6
        i32.const 224
        i32.add
        local.get 6
        i32.const 8
        i32.add
        call $fn_458
        local.get 6
        i32.load8_u offset=240
        i32.const 1
        i32.ne
        if (result v128)  ;; label = @3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        else
          local.get 0
          local.get 6
          v128.load offset=224 align=4
          v128.store align=4
          local.get 0
          v128.load align=4
        end
        local.set 22
        local.get 0
        local.get 6
        v128.load offset=368
        local.get 22
        f32x4.add
        v128.store align=4
        br 1 (;@1;)
      end
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 6
        local.get 9
        local.get 3
        i32.const 3
        i32.shl
        local.tee 1
        i32.add
        local.tee 2
        f32.load
        f32.store offset=128
        local.get 6
        local.get 2
        f32.load offset=4
        f32.store offset=132
        local.get 6
        local.get 1
        local.get 4
        i32.add
        local.tee 1
        f32.load
        f32.store offset=136
        local.get 6
        local.get 1
        f32.load offset=4
        f32.store offset=140
        local.get 6
        i64.const 69784829952
        i64.store offset=256
        local.get 6
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=240
        local.get 6
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=224
        local.get 6
        i32.const 224
        i32.add
        local.get 6
        i32.const 128
        i32.add
        call $fn_1774
        local.get 6
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=72 align=8
        local.get 6
        i32.const 72
        i32.add
        local.tee 1
        local.get 6
        i32.const 368
        i32.add
        call $fn_259
        drop
        local.get 0
        local.get 1
        call $fn_338
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 7
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 384
    i32.add
    global.set 0)
  ;; Function 5489
  (func $fn_5489 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 12
    global.set 0
    local.get 12
    i32.const 8
    i32.add
    local.tee 2
    i32.const 0
    i32.store offset=36
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 2
    i32.const 0
    i32.store8 offset=32
    local.get 2
    local.set 4
    local.get 1
    i32.load offset=4
    local.tee 3
    if  ;; label = @1
      local.get 1
      i32.load
      local.tee 2
      local.get 3
      i32.const 56
      i32.mul
      i32.add
      local.set 13
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i64.load offset=28 align=4
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            block  ;; label = @5
              local.get 2
              i64.load offset=12 align=4
              local.tee 15
              i64.const 4294967295
              i64.le_u
              if  ;; label = @6
                local.get 4
                local.get 2
                i32.const 36
                i32.add
                local.get 2
                i32.load offset=8
                call $fn_5484
                local.tee 1
                i32.load offset=4
                local.set 3
                local.get 1
                i32.load
                local.set 9
                br 1 (;@5;)
              end
              local.get 2
              i32.load offset=8
              local.set 3
              global.get 0
              i32.const 16
              i32.sub
              local.tee 1
              global.set 0
              local.get 1
              i64.const 0
              i64.store
              local.get 1
              i64.const 0
              i64.store offset=8 align=4
              local.get 4
              local.get 2
              i32.const 36
              i32.add
              i32.const 2
              local.get 3
              local.get 15
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              local.get 1
              i32.const 0
              call $fn_1226
              local.get 1
              i32.const 16
              i32.add
              global.set 0
              local.get 4
              i32.const 40
              i32.add
              local.tee 1
              i32.load offset=4
              local.set 3
              local.get 1
              i32.load
              local.set 9
              local.get 1
              i32.load offset=12
              local.get 2
              i32.load offset=16
              local.tee 6
              if  ;; label = @6
                local.get 1
                i32.load offset=8
                local.get 2
                i32.load offset=12
                local.get 6
                memory.copy
              end
              local.get 2
              i32.load offset=24
              i32.const 2
              i32.shl
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=20
              local.get 1
              memory.copy
            end
            local.get 2
            i32.load offset=8
            i32.const 3
            i32.shl
            local.tee 1
            if  ;; label = @5
              local.get 3
              local.get 2
              i32.load offset=4
              local.get 1
              memory.copy
            end
            local.get 2
            i32.load offset=8
            local.set 3
            br 1 (;@3;)
          end
          local.get 2
          i32.load offset=8
          local.set 3
          global.get 0
          i32.const 16
          i32.sub
          local.tee 1
          global.set 0
          local.get 1
          i64.const 0
          i64.store
          local.get 1
          i64.const 0
          i64.store offset=8 align=4
          local.get 4
          local.get 2
          i32.const 36
          i32.add
          i32.const 3
          local.get 3
          i32.const 0
          local.get 1
          i32.const 0
          call $fn_1226
          local.get 1
          i32.const 16
          i32.add
          global.set 0
          local.get 4
          i32.const 40
          i32.add
          local.tee 1
          i32.load
          local.set 9
          local.get 2
          i32.load offset=8
          local.tee 3
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 3
            br 1 (;@3;)
          end
          local.get 1
          i32.load offset=4
          local.set 5
          local.get 2
          i32.load offset=28
          local.set 6
          local.get 2
          i32.load offset=4
          local.set 10
          i32.const 0
          local.set 1
          local.get 3
          i32.const 1
          i32.ne
          if  ;; label = @4
            local.get 3
            i32.const -2
            i32.and
            local.set 14
            i32.const 0
            local.set 8
            loop  ;; label = @5
              local.get 6
              local.get 1
              i32.const 3
              i32.shl
              local.tee 7
              i32.add
              i64.load align=4
              local.set 15
              local.get 5
              local.get 1
              i32.const 4
              i32.shl
              i32.add
              local.tee 11
              local.get 7
              local.get 10
              i32.add
              i64.load align=4
              i64.store offset=8 align=4
              local.get 11
              local.get 15
              i64.store align=4
              local.get 6
              local.get 1
              i32.const 1
              i32.or
              local.tee 7
              i32.const 3
              i32.shl
              local.tee 11
              i32.add
              i64.load align=4
              local.set 15
              local.get 5
              local.get 7
              i32.const 4
              i32.shl
              i32.add
              local.tee 7
              local.get 10
              local.get 11
              i32.add
              i64.load align=4
              i64.store offset=8 align=4
              local.get 7
              local.get 15
              i64.store align=4
              local.get 1
              i32.const 2
              i32.add
              local.set 1
              local.get 8
              i32.const 2
              i32.add
              local.tee 8
              local.get 14
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 3
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 1
          i32.const 3
          i32.shl
          local.tee 8
          i32.add
          i64.load align=4
          local.set 15
          local.get 5
          local.get 1
          i32.const 4
          i32.shl
          i32.add
          local.tee 1
          local.get 8
          local.get 10
          i32.add
          i64.load align=4
          i64.store offset=8 align=4
          local.get 1
          local.get 15
          i64.store align=4
        end
        local.get 3
        i32.const 1
        i32.shl
        local.tee 1
        if  ;; label = @3
          local.get 9
          local.get 2
          i32.load
          local.get 1
          memory.copy
        end
        local.get 2
        i32.const 56
        i32.add
        local.tee 2
        local.get 13
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 4
    call $fn_2568
    local.get 4
    call $fn_1536
    local.get 12
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 5490
  ;; Direct call path from pencil_canvas_draw_glyphs
  ;; Direct callers in the API: pencil_canvas_draw_glyphs
  (func $via_canvas_draw_glyphs_5490 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    local.get 3
    i32.load
    local.set 7
    local.get 2
    i32.load
    local.set 2
    local.get 0
    local.get 3
    i32.load offset=4
    i32.store offset=8
    local.get 0
    local.get 2
    i32.store offset=4
    local.get 0
    local.get 7
    i32.store
    local.get 0
    local.get 4
    i64.load align=4
    i64.store offset=12 align=4
    local.get 0
    local.get 5
    i64.load align=4
    i64.store offset=20 align=4
    local.get 0
    local.get 6
    i64.load align=4
    i64.store offset=28 align=4
    local.get 1
    i32.load
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 2
    i32.store offset=36
    local.get 0
    local.get 1
    i64.load offset=4 align=4
    i64.store offset=40 align=4
    local.get 0
    local.get 1
    i64.load offset=11 align=1
    i64.store offset=47 align=1
    local.get 0)
  ;; Function 5491
  ;; Public source: SkFontPriv::GetFontBounds(SkFont const&) | src/core/SkFont.cpp | match: likely
  (func $fn_5491 (type 2) (param i32 i32)
    (local i32 i32 f32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 2
    i64.const 69784829952
    i64.store offset=48
    local.get 2
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=32
    local.get 2
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=16
    local.get 2
    i32.const 16
    i32.add
    local.tee 3
    local.get 1
    f32.load offset=4
    local.tee 4
    local.get 1
    f32.load offset=8
    f32.mul
    local.get 4
    call $fn_462
    local.get 3
    local.get 1
    f32.load offset=12
    call $fn_3453
    local.get 1
    i32.load
    local.set 1
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.atomic.load8_u offset=36
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;) 1 (;@2;)
        end
        local.get 1
        i32.const 0
        i32.const 1
        i32.atomic.rmw8.cmpxchg_u offset=36
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.const 20
        i32.add
        local.get 1
        i32.load
        i32.load offset=128
        call_indirect (type 3)
        i32.eqz
        if  ;; label = @3
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=20 align=4
        end
        local.get 1
        i32.const 2
        i32.atomic.store8 offset=36
        br 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 1
        i32.atomic.load8_u offset=36
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 2
    local.get 1
    v128.load offset=20 align=4
    v128.store align=4
    local.get 3
    local.get 0
    local.get 2
    call $fn_259
    drop
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 5492
  ;; Public source: SkFont::setupForAsPaths(SkPaint*) | src/core/SkFont.cpp | match: likely
  (func $fn_5492 (type 32) (param i32 i32) (result f32)
    (local i32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.const 0
    i32.store8 offset=18
    local.get 0
    local.get 0
    i32.load8_u offset=16
    i32.const 248
    i32.and
    i32.const 4
    i32.or
    i32.store8 offset=16
    local.get 0
    i32.load8_u offset=17
    i32.const 2
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.store8 offset=17
    end
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=48
      i32.const -193
      i32.and
      i32.store offset=48
      local.get 2
      i32.const 0
      i32.store offset=12
      local.get 1
      local.get 2
      i32.const 12
      i32.add
      call $fn_626
      local.get 2
      i32.load offset=12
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
    f32.load offset=4
    local.get 0
    i32.const 1115684864
    i32.store offset=4
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    f32.const 0x1p-6 (;=0.015625;)
    f32.mul)
  ;; Function 5493
  ;; Public source: SkFont::operator==(SkFont const&) const | src/core/SkFont.cpp | match: exact
  (func $fn_5493 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load
      local.get 1
      i32.load
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=4
      local.get 1
      f32.load offset=4
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=8
      local.get 1
      f32.load offset=8
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=12
      local.get 1
      f32.load offset=12
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=16
      local.get 1
      i32.load8_u offset=16
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=17
      local.get 1
      i32.load8_u offset=17
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=18
      local.get 1
      i32.load8_u offset=18
      i32.eq
      local.set 2
    end
    local.get 2)
  ;; Function 5494
  ;; Initial table slot: 2133, 4836
  (func $fn_5494 (type 4) (param i32 i32 i32)
    local.get 1
    i32.const 1
    i32.atomic.rmw.add offset=4
    drop
    local.get 0
    local.get 1
    i32.store)
  ;; Function 5495
  ;; Public source: SkSL::TextureType::isArrayedTexture() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2085, 2412
  (func $fn_5495 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=37)
  ;; Function 5496
  ;; Public source: SkTypeface::openExistingStream(int*) const | src/core/SkTypeface.cpp | match: exact
  (func $fn_5496 (type 3) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 1
    local.get 2
    i32.const 12
    i32.add
    local.get 1
    select
    local.get 0
    i32.load
    i32.load offset=56
    call_indirect (type 3)
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5497
  ;; Public source: SkTypeface::getVariationDesignParameters(SkSpan<SkFontParameters::Variation::Axis, 4294967295ul>) const | src/core/SkTypeface.cpp | match: exact
  ;; Direct callers in the API: pencil_typeface_get_variation_design_parameters, pencil_typeface_get_variation_design_parameters_count
  (func $fn_5497 (type 3) (param i32 i32) (result i32)
    (local i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    i64.load align=4
    local.tee 3
    i64.store offset=8
    local.get 0
    i32.load
    i32.load offset=68
    local.set 1
    local.get 2
    local.get 3
    i64.store
    local.get 0
    local.get 2
    local.get 1
    call_indirect (type 3)
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5498
  ;; Public source: SkTypeface::getVariationDesignPosition(SkSpan<SkFontArguments::VariationPosition::Coordinate, 4294967295ul>) const | src/core/SkTypeface.cpp | match: exact
  (func $fn_5498 (type 3) (param i32 i32) (result i32)
    (local i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    i64.load align=4
    local.tee 3
    i64.store offset=8
    local.get 0
    i32.load
    i32.load offset=64
    local.set 1
    local.get 2
    local.get 3
    i64.store
    local.get 0
    local.get 2
    local.get 1
    call_indirect (type 3)
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5499
  ;; Initial table slot: 2122, 4855
  (func $fn_5499 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64)
    local.get 0
    local.set 1
    global.get 0
    i32.const 208
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      i32.const 1853532
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853532
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1853528
      i32.const 0
      i32.store
      i32.const 1853524
      i32.const 0
      i32.store8
      i32.const 1853516
      i64.const 4294967296
      i64.store align=4
      i32.const 1853512
      i32.const 928248
      i32.store
      i32.const 1853516
      call $fn_3524
      i32.eqz
      if  ;; label = @2
        i32.const 1853516
        i32.load
        call $fn_3452
        i32.const 1853516
        i32.load
        call $fn_3451
      end
      i32.const 1853532
      i32.const 257
      i32.store16 align=1
    end
    local.get 4
    i32.const 328080
    i32.store offset=196
    local.get 4
    i32.const 192
    i32.add
    local.tee 7
    i32.const 1853300
    i32.store
    local.get 4
    i64.const 34359738368
    i64.store offset=184 align=4
    local.get 4
    local.get 4
    i32.const 100
    i32.add
    local.tee 0
    i32.store offset=180
    local.get 4
    i64.const 34359738368
    i64.store offset=92 align=4
    local.get 4
    local.get 4
    i32.const 56
    i32.add
    local.tee 5
    i32.store offset=88
    block  ;; label = @1
      i32.const 1853512
      local.get 2
      local.get 3
      i32.load
      i32.const 0
      local.get 7
      local.get 4
      i32.const 196
      i32.add
      local.get 4
      i32.const 203
      i32.add
      local.get 0
      local.get 5
      call $fn_5500
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 4
      block (result i32)  ;; label = @2
        local.get 4
        i32.load offset=184
        local.tee 0
        i32.const 5
        i32.ge_u
        if  ;; label = @3
          local.get 0
          i32.const 4
          call $fn_277
          br 1 (;@2;)
        end
        local.get 4
        i32.const 40
        i32.add
        i32.const 0
        local.get 0
        select
      end
      local.tee 0
      i32.store offset=36
      local.get 4
      local.get 4
      i64.load offset=88 align=4
      local.tee 11
      i64.store offset=28 align=4
      local.get 4
      local.get 3
      i64.load offset=4 align=4
      local.tee 12
      i64.store
      local.get 4
      local.get 12
      i64.store offset=16
      local.get 4
      local.get 11
      i64.store offset=8
      local.get 4
      i32.const 100
      i32.add
      local.get 4
      i32.const 8
      i32.add
      local.get 4
      local.get 0
      local.get 4
      i32.const 196
      i32.add
      call $fn_5505
      local.get 3
      i32.load offset=16
      local.set 6
      local.get 3
      i32.load
      local.set 8
      local.get 3
      i32.load offset=12
      local.set 9
      local.get 3
      i32.load offset=20
      local.set 5
      local.get 4
      i32.load offset=36
      local.set 10
      local.get 4
      i32.load offset=184
      local.set 0
      i32.const 76
      call $allocate_or_abort_207
      local.tee 3
      local.get 5
      i32.store offset=16
      local.get 3
      local.get 0
      i32.store offset=12
      local.get 3
      local.get 9
      i32.store offset=8
      local.get 3
      local.get 8
      i32.store offset=4
      local.get 3
      local.get 2
      i32.store
      local.get 3
      block (result i32)  ;; label = @2
        local.get 0
        i32.const 5
        i32.ge_u
        if  ;; label = @3
          local.get 0
          i32.const 4
          call $fn_277
          br 1 (;@2;)
        end
        local.get 3
        i32.const 24
        i32.add
        i32.const 0
        local.get 0
        select
      end
      i32.store offset=20
      block  ;; label = @2
        local.get 5
        i32.const 5
        i32.ge_u
        if  ;; label = @3
          local.get 5
          i32.const 8
          call $fn_277
          local.set 2
          local.get 3
          i32.load offset=12
          local.set 0
          br 1 (;@2;)
        end
        local.get 3
        i32.const 44
        i32.add
        i32.const 0
        local.get 5
        select
        local.set 2
      end
      local.get 3
      local.get 2
      i32.store offset=40
      local.get 0
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=20
        local.set 0
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 2
          i32.shl
          local.tee 5
          i32.add
          local.get 5
          local.get 10
          i32.add
          i32.load
          i32.store
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 3
          i32.load offset=12
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 2
      local.get 3
      i32.load offset=16
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.const 3
          i32.shl
          local.tee 0
          local.get 3
          i32.load offset=40
          i32.add
          local.get 0
          local.get 6
          i32.add
          i64.load align=4
          i64.store align=4
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 3
          i32.load offset=16
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 2
      i32.const 128
      call $allocate_or_abort_207
      local.get 4
      i32.const 204
      i32.add
      local.set 0
      block  ;; label = @2
        local.get 7
        i32.load
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const 1853300
        i32.eq
        br_if 0 (;@2;)
        local.get 5
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 0
      local.get 5
      i32.store
      local.get 4
      i32.const 196
      i32.add
      local.get 4
      i32.load8_u offset=203
      call $fn_2575
      local.tee 5
      i32.const 0
      i32.store offset=40
      local.get 5
      i32.const 0
      i32.store8 offset=38
      local.get 5
      i32.const 927952
      i32.store
      local.get 5
      i64.const 0
      i64.store offset=44 align=4
      local.get 5
      i32.const 0
      i32.store offset=68
      local.get 5
      i64.const 0
      i64.store offset=56 align=4
      local.get 5
      i32.const 0
      i32.store8 offset=52
      local.get 5
      i32.const 0
      i32.store8 offset=64
      local.get 5
      i32.const 72
      i32.add
      call $fn_2577
      local.get 5
      i32.const 928100
      i32.store
      local.get 5
      i32.const 0
      i32.store8 offset=112
      block  ;; label = @2
        local.get 0
        i32.load
        local.tee 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        i32.const 1853300
        i32.eq
        br_if 0 (;@2;)
        local.get 6
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 5
      local.get 6
      i32.store offset=116
      local.get 5
      local.get 3
      i32.store offset=120
      local.get 0
      call $fn_209
      drop
      local.get 1
      local.get 5
      i32.store
      local.get 4
      i32.load offset=36
      local.tee 0
      local.get 4
      i32.const 40
      i32.add
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      call $free_if_nonzero_208
    end
    local.get 4
    i32.load8_u offset=96
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 4
      i32.load offset=88
      call $free_if_nonzero_208
    end
    local.get 4
    i32.load8_u offset=188
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 4
      i32.load offset=180
      call $free_if_nonzero_208
    end
    local.get 7
    call $fn_209
    drop
    local.get 2
    if  ;; label = @1
      local.get 2
      local.get 2
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 4
    i32.const 208
    i32.add
    global.set 0)
