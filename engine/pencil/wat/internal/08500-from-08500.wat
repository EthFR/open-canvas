  ;; Function 8500
  ;; Public source: icu::ICUBreakIteratorService::handleDefault(icu::ICUServiceKey const&, icu::UnicodeString*, UErrorCode&) const | third_party/externals/icu/source/common/brkiter.cpp | match: exact
  ;; Initial table slot: 4365
  (func $fn_8500 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 0
    global.set 0
    local.get 1
    local.get 1
    i32.load
    i32.load offset=40
    call_indirect (type 1)
    local.set 4
    local.get 1
    local.get 0
    i32.const 12
    i32.add
    call $fn_1194
    local.tee 2
    local.get 1
    i32.load
    i32.load offset=48
    call_indirect (type 3)
    drop
    local.get 2
    local.get 4
    local.get 3
    call $fn_3177
    local.get 2
    call $fn_539
    drop
    local.get 0
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 8501
  ;; Initial table slot: 4364
  (func $fn_8501 (type 3) (param i32 i32) (result i32)
    local.get 1
    local.get 1
    i32.load
    i32.load offset=16
    call_indirect (type 1))
  ;; Function 8502
  ;; Public source: icu::ICUBreakIteratorService::isDefault() const | third_party/externals/icu/source/common/brkiter.cpp | match: exact
  ;; Initial table slot: 4363
  (func $fn_8502 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=76
    local.tee 0
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=4
    else
      i32.const 0
    end
    i32.const 1
    i32.eq)
  ;; Function 8503
  ;; Initial table slot: 4360
  (func $fn_8503 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    local.get 1
    local.get 2
    local.get 4
    call $fn_3177)
  ;; Function 8504
  ;; Public source: icu::BreakIterator::getRuleStatusVec(int*, int, UErrorCode&) | third_party/externals/icu/source/common/brkiter.cpp | match: exact
  ;; Initial table slot: 4345
  (func $fn_8504 (type 8) (param i32 i32 i32 i32) (result i32)
    i32.const 0
    local.set 0
    local.get 3
    i32.load
    i32.const 0
    i32.le_s
    if (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.le_s
        if  ;; label = @3
          local.get 3
          i32.const 15
          i32.store
          br 1 (;@2;)
        end
        local.get 1
        i32.const 0
        i32.store
      end
      i32.const 1
    else
      i32.const 0
    end)
  ;; Function 8505
  ;; Initial table slot: 4362
  (func $fn_8505 (type 0) (param i32)
    local.get 0
    call $fn_3183
    call $fn_222)
  ;; Function 8506
  ;; Initial table slot: 4361
  (func $fn_8506 (type 1) (param i32) (result i32)
    local.get 0
    call $fn_3183)
  ;; Function 8507
  ;; Initial table slot: 4359
  (func $fn_8507 (type 0) (param i32)
    local.get 0
    call $fn_3182
    call $fn_222)
  ;; Function 8508
  ;; Initial table slot: 4358
  (func $fn_8508 (type 1) (param i32) (result i32)
    local.get 0
    call $fn_3182)
  ;; Function 8509
  ;; Initial table slot: 4355
  (func $fn_8509 (type 19) (result i32)
    (local i32)
    i32.const 1858348
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
      i32.const 1858348
      i32.const 0
      i32.store
    end
    i32.const 1858352
    i32.const 0
    i32.atomic.store
    i32.const 1)
  ;; Function 8510
  ;; Initial table slot: 4347
  (func $fn_8510 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=116
    local.tee 3
    local.get 1
    local.get 2
    local.get 3
    i32.load
    i32.load offset=88
    call_indirect (type 5)
    drop
    local.get 0)
  ;; Function 8511
  ;; Initial table slot: 4346
  (func $fn_8511 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 3
    i32.const -126
    i32.store
    local.get 0
    local.get 0
    i32.load
    i32.load offset=16
    call_indirect (type 1))
  ;; Function 8512
  ;; Initial table slot: 4339
  (func $fn_8512 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=116
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=56
    call_indirect (type 1))
  ;; Function 8513
  ;; Initial table slot: 4334
  (func $fn_8513 (type 2) (param i32 i32)
    local.get 0
    i32.load offset=116
    local.tee 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=36
    call_indirect (type 2))
  ;; Function 8514
  ;; Initial table slot: 4333
  (func $fn_8514 (type 4) (param i32 i32 i32)
    local.get 0
    i32.load offset=116
    local.tee 0
    local.get 1
    local.get 2
    local.get 0
    i32.load
    i32.load offset=32
    call_indirect (type 4))
  ;; Function 8515
  ;; Initial table slot: 4332
  (func $fn_8515 (type 2) (param i32 i32)
    local.get 0
    i32.load offset=116
    local.tee 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=28
    call_indirect (type 2))
  ;; Function 8516
  ;; Initial table slot: 4331
  (func $fn_8516 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    i32.load offset=116
    local.tee 0
    local.get 1
    local.get 2
    local.get 0
    i32.load
    i32.load offset=24
    call_indirect (type 5))
  ;; Function 8517
  ;; Initial table slot: 4330
  (func $fn_8517 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=116
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 1))
  ;; Function 8518
  ;; Initial table slot: 4329
  (func $fn_8518 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 124
    call $fn_228
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1824000
      i32.store
      local.get 1
      i32.const 4
      i32.add
      local.get 0
      i32.const 4
      i32.add
      call $fn_901
      local.get 1
      i32.const 40
      i32.add
      local.get 0
      i32.const 40
      i32.add
      call $fn_901
      local.get 1
      i32.const 76
      i32.add
      local.get 0
      i32.const 76
      i32.add
      call $fn_901
      local.get 1
      i32.const 1823788
      i32.store
      local.get 0
      i32.load offset=112
      local.tee 2
      i32.const 1
      i32.atomic.rmw.add offset=12
      drop
      local.get 1
      local.get 2
      i32.store offset=112
      local.get 0
      i32.load offset=116
      local.tee 0
      local.get 0
      i32.load
      i32.load offset=16
      call_indirect (type 1)
      local.set 0
      local.get 1
      i32.const 0
      i32.store offset=120
      local.get 1
      local.get 0
      i32.store offset=116
    end
    local.get 1)
  ;; Function 8519
  ;; Initial table slot: 4328
  (func $fn_8519 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.eq)
  ;; Function 8520
  ;; Public source: icu::SimpleFilteredBreakIteratorBuilder::build(icu::BreakIterator*, UErrorCode&) | third_party/externals/icu/source/common/filteredbrk.cpp | match: likely
  ;; Initial table slot: 4352
  (func $fn_8520 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 8
    global.set 0
    block  ;; label = @1
      i32.const 96
      call $fn_228
      local.tee 12
      if  ;; label = @2
        local.get 12
        call $fn_4891
        drop
        br 1 (;@1;)
      end
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 7
      i32.store
    end
    block  ;; label = @1
      i32.const 96
      call $fn_228
      local.tee 3
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.load
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
        local.get 2
        i32.const 7
        i32.store
        br 1 (;@1;)
      end
      local.get 3
      call $fn_4891
      local.set 14
      block  ;; label = @2
        local.get 2
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        block  ;; label = @3
          i32.const -1
          i32.const 1
          local.get 0
          i32.load offset=8
          local.tee 10
          local.get 10
          i32.const 1
          i32.le_u
          select
          local.tee 6
          i32.const 6
          i32.shl
          local.tee 11
          i32.const 4
          i32.or
          local.get 10
          i32.const 67108863
          i32.gt_u
          select
          call $fn_228
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 6
          i32.store
          local.get 3
          i32.const 4
          i32.add
          local.tee 9
          local.set 3
          local.get 6
          i32.const 7
          i32.and
          local.tee 5
          if  ;; label = @4
            loop  ;; label = @5
              local.get 3
              i32.const 2
              i32.store16 offset=4
              local.get 3
              i32.const 943520
              i32.store
              local.get 3
              i32.const -64
              i32.sub
              local.set 3
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 6
          i32.const 1
          i32.sub
          i32.const 67108863
          i32.and
          i32.const 7
          i32.lt_u
          br_if 0 (;@3;)
          local.get 9
          local.get 11
          i32.add
          local.set 4
          loop  ;; label = @4
            local.get 3
            i32.const 2
            i32.store16 offset=452
            local.get 3
            i32.const 2
            i32.store16 offset=388
            local.get 3
            i32.const 2
            i32.store16 offset=324
            local.get 3
            i32.const 2
            i32.store16 offset=260
            local.get 3
            i32.const 2
            i32.store16 offset=196
            local.get 3
            i32.const 2
            i32.store16 offset=132
            local.get 3
            i32.const 2
            i32.store16 offset=68
            local.get 3
            i32.const 2
            i32.store16 offset=4
            local.get 3
            i32.const 943520
            i32.store offset=448
            local.get 3
            i32.const 943520
            i32.store offset=384
            local.get 3
            i32.const 943520
            i32.store offset=320
            local.get 3
            i32.const 943520
            i32.store offset=256
            local.get 3
            i32.const 943520
            i32.store offset=192
            local.get 3
            i32.const 943520
            i32.store offset=128
            local.get 3
            i32.const 943520
            i32.store offset=64
            local.get 3
            i32.const 943520
            i32.store
            local.get 3
            i32.const 512
            i32.add
            local.tee 3
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          local.get 10
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 10
          i32.const 2
          i32.shl
          local.tee 4
          call $fn_228
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          if  ;; label = @4
            local.get 3
            i32.const 0
            local.get 4
            memory.fill
          end
          i32.const 0
          call $fn_214
          local.get 3
          local.set 13
        end
        i32.const 0
        local.set 3
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=8
                    i32.const 0
                    i32.gt_s
                    if  ;; label = @9
                      loop  ;; label = @10
                        i32.const 0
                        local.set 4
                        block  ;; label = @11
                          local.get 3
                          i32.const 0
                          i32.lt_s
                          br_if 0 (;@11;)
                          local.get 3
                          local.get 0
                          i32.load offset=8
                          i32.ge_s
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load offset=16
                          local.get 3
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.set 4
                        end
                        local.get 4
                        i32.eqz
                        br_if 2 (;@8;)
                        local.get 9
                        local.get 3
                        i32.const 6
                        i32.shl
                        i32.add
                        local.get 4
                        call $fn_904
                        local.get 13
                        local.get 3
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.const 0
                        i32.store
                        local.get 3
                        i32.const 1
                        i32.add
                        local.tee 3
                        local.get 0
                        i32.load offset=8
                        i32.lt_s
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 10
                    i32.const 0
                    i32.gt_s
                    br_if 1 (;@7;)
                    i32.const 0
                    local.set 3
                    i32.const 0
                    local.set 4
                    br 2 (;@6;)
                  end
                  local.get 2
                  i32.const 7
                  i32.store
                  i32.const 0
                  local.set 4
                  br 4 (;@3;)
                end
                i32.const 0
                local.set 4
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 9
                    local.get 4
                    i32.const 6
                    i32.shl
                    i32.add
                    local.tee 7
                    i32.const 46
                    i32.const 0
                    local.get 7
                    i32.load offset=8
                    local.get 7
                    i32.load16_s offset=4
                    local.tee 0
                    i32.const 5
                    i32.shr_s
                    local.get 0
                    i32.const 0
                    i32.lt_s
                    select
                    call $fn_1107
                    local.tee 0
                    i32.const 0
                    i32.lt_s
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 3
                    i32.const -1
                    local.set 11
                    local.get 0
                    i32.const 1
                    i32.add
                    local.tee 6
                    local.get 7
                    i32.load offset=8
                    local.get 7
                    i32.load16_s offset=4
                    local.tee 0
                    i32.const 5
                    i32.shr_s
                    local.get 0
                    i32.const 0
                    i32.lt_s
                    select
                    i32.eq
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 3
                        local.get 4
                        i32.eq
                        br_if 0 (;@10;)
                        block (result i32)  ;; label = @11
                          local.get 9
                          local.get 3
                          i32.const 6
                          i32.shl
                          i32.add
                          local.tee 5
                          i32.load16_u offset=4
                          local.tee 0
                          i32.const 1
                          i32.and
                          if  ;; label = @12
                            local.get 7
                            i32.load8_u offset=4
                            i32.const -1
                            i32.xor
                            i32.const 1
                            i32.and
                            br 1 (;@11;)
                          end
                          local.get 7
                          local.get 6
                          local.get 5
                          i32.const 6
                          i32.add
                          local.get 5
                          i32.load offset=16
                          local.get 0
                          i32.extend16_s
                          local.tee 0
                          i32.const 2
                          i32.and
                          select
                          local.get 5
                          i32.load offset=8
                          local.get 0
                          i32.const 5
                          i32.shr_s
                          local.get 0
                          i32.const 0
                          i32.lt_s
                          select
                          local.tee 5
                          i32.const 31
                          i32.shr_s
                          local.get 5
                          i32.and
                          local.tee 0
                          local.get 6
                          local.get 5
                          local.get 0
                          i32.sub
                          local.tee 0
                          local.get 0
                          local.get 6
                          i32.gt_s
                          select
                          call $fn_3262
                        end
                        br_if 0 (;@10;)
                        local.get 13
                        local.get 3
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 5
                        i32.load
                        local.tee 0
                        i32.eqz
                        if  ;; label = @11
                          local.get 5
                          i32.const 3
                          i32.store
                          br 1 (;@10;)
                        end
                        local.get 3
                        local.get 11
                        local.get 0
                        i32.const 1
                        i32.and
                        select
                        local.set 11
                      end
                      local.get 3
                      i32.const 1
                      i32.add
                      local.tee 3
                      local.get 10
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 8
                    i32.const 2
                    i32.store16 offset=4
                    local.get 8
                    i32.const 943520
                    i32.store
                    local.get 8
                    i32.const 0
                    i32.const 0
                    local.get 7
                    i32.const 6
                    i32.add
                    local.get 7
                    i32.load offset=16
                    local.get 7
                    i32.load16_u offset=4
                    local.tee 0
                    i32.const 2
                    i32.and
                    select
                    local.get 7
                    i32.load offset=8
                    local.get 0
                    i32.extend16_s
                    local.tee 0
                    i32.const 5
                    i32.shr_s
                    local.get 0
                    i32.const 0
                    i32.lt_s
                    select
                    local.tee 3
                    i32.const 0
                    local.get 3
                    i32.const 0
                    i32.le_s
                    select
                    local.tee 0
                    local.get 6
                    local.get 3
                    local.get 0
                    i32.sub
                    local.tee 0
                    local.get 0
                    local.get 6
                    i32.gt_s
                    select
                    i32.const 0
                    local.get 6
                    i32.const 0
                    i32.ge_s
                    select
                    call $fn_854
                    drop
                    block  ;; label = @9
                      local.get 11
                      i32.const -1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 13
                      local.get 4
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee 3
                      i32.load
                      br_if 0 (;@9;)
                      local.get 8
                      local.get 8
                      i32.load offset=8
                      local.get 8
                      i32.load16_s offset=4
                      local.tee 0
                      i32.const 5
                      i32.shr_s
                      local.get 0
                      i32.const 0
                      i32.lt_s
                      select
                      call $fn_5060
                      local.get 12
                      local.get 8
                      i32.const 1
                      local.get 2
                      call $fn_3180
                      local.get 3
                      i32.const 3
                      i32.store
                      local.get 15
                      i32.const 1
                      i32.add
                      local.set 15
                    end
                    local.get 8
                    call $fn_268
                    drop
                  end
                  local.get 4
                  i32.const 1
                  i32.add
                  local.tee 4
                  local.get 10
                  i32.ne
                  br_if 0 (;@7;)
                end
                i32.const 0
                local.set 3
                i32.const 0
                local.set 0
                loop  ;; label = @7
                  local.get 9
                  local.get 3
                  i32.const 6
                  i32.shl
                  i32.add
                  local.set 5
                  block  ;; label = @8
                    local.get 13
                    local.get 3
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    i32.eqz
                    if  ;; label = @9
                      local.get 5
                      local.get 5
                      i32.load offset=8
                      local.get 5
                      i32.load16_s offset=4
                      local.tee 4
                      i32.const 5
                      i32.shr_s
                      local.get 4
                      i32.const 0
                      i32.lt_s
                      select
                      call $fn_5060
                      local.get 12
                      local.get 5
                      i32.const 2
                      local.get 2
                      call $fn_3180
                      local.get 15
                      i32.const 1
                      i32.add
                      local.set 15
                      br 1 (;@8;)
                    end
                    local.get 14
                    local.get 5
                    i32.const 2
                    local.get 2
                    call $fn_3180
                    local.get 0
                    i32.const 1
                    i32.add
                    local.set 0
                  end
                  local.get 3
                  i32.const 1
                  i32.add
                  local.tee 3
                  local.get 10
                  i32.ne
                  br_if 0 (;@7;)
                end
                i32.const 0
                local.set 4
                i32.const 0
                local.set 3
                local.get 15
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  local.get 12
                  local.get 2
                  call $fn_4890
                  local.set 3
                  local.get 2
                  i32.load
                  i32.const 0
                  i32.gt_s
                  br_if 3 (;@4;)
                end
                local.get 0
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 14
                local.get 2
                call $fn_4890
                local.set 4
                local.get 2
                i32.load
                i32.const 0
                i32.gt_s
                br_if 1 (;@5;)
              end
              i32.const 124
              call $fn_228
              local.tee 0
              i32.eqz
              br_if 0 (;@5;)
              global.get 0
              i32.const 80
              i32.sub
              local.tee 6
              global.set 0
              local.get 6
              i32.const 44
              i32.add
              local.tee 11
              local.get 1
              i32.const 1
              local.get 2
              call $fn_4888
              local.get 6
              i32.const 8
              i32.add
              local.tee 5
              local.get 1
              i32.const 0
              local.get 2
              call $fn_4888
              local.get 0
              i32.const 1824000
              i32.store
              local.get 0
              i32.const 4
              i32.add
              local.get 5
              call $fn_901
              local.get 0
              i32.const 40
              i32.add
              local.get 11
              call $fn_901
              local.get 0
              i32.const 76
              i32.add
              call $fn_1327
              call $fn_901
              local.get 5
              call $fn_539
              drop
              local.get 11
              call $fn_539
              drop
              local.get 0
              i32.const 1823788
              i32.store
              block  ;; label = @6
                i32.const 16
                call $fn_228
                local.tee 5
                if  ;; label = @7
                  local.get 5
                  i32.const 1
                  i32.store offset=12
                  local.get 5
                  local.get 3
                  i32.store offset=8
                  local.get 5
                  local.get 4
                  i32.store offset=4
                  local.get 5
                  i32.const 1823772
                  i32.store
                  local.get 0
                  i32.const 0
                  i32.store offset=120
                  local.get 0
                  local.get 1
                  i32.store offset=116
                  local.get 0
                  local.get 5
                  i32.store offset=112
                  br 1 (;@6;)
                end
                local.get 0
                i32.const 0
                i32.store offset=120
                local.get 0
                local.get 1
                i32.store offset=116
                local.get 0
                i32.const 0
                i32.store offset=112
                local.get 4
                if  ;; label = @7
                  local.get 4
                  call $fn_818
                  call $fn_222
                end
                local.get 3
                if  ;; label = @7
                  local.get 3
                  call $fn_818
                  call $fn_222
                end
                local.get 2
                i32.load
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
                local.get 2
                i32.const 7
                i32.store
              end
              local.get 6
              i32.const 80
              i32.add
              global.set 0
              local.get 0
              local.set 4
              i32.const 0
              local.set 1
              br 2 (;@3;)
            end
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            call $fn_818
            call $fn_222
          end
          i32.const 0
          local.set 4
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          call $fn_818
          call $fn_222
        end
        local.get 13
        call $fn_214
        local.get 9
        i32.eqz
        br_if 0 (;@2;)
        local.get 9
        i32.const 4
        i32.sub
        local.tee 2
        i32.load
        local.tee 0
        if  ;; label = @3
          local.get 9
          local.get 0
          i32.const 6
          i32.shl
          i32.add
          local.set 3
          loop  ;; label = @4
            local.get 3
            i32.const -64
            i32.add
            call $fn_268
            local.tee 3
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 2
        call $fn_222
      end
      local.get 14
      local.get 14
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 12
    if  ;; label = @1
      local.get 12
      local.get 12
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 8
    i32.const -64
    i32.sub
    global.set 0
    local.get 4)
  ;; Function 8521
  ;; Public source: icu::SimpleFilteredBreakIteratorBuilder::unsuppressBreakAfter(icu::UnicodeString const&, UErrorCode&) | third_party/externals/icu/source/common/filteredbrk.cpp | match: exact
  ;; Initial table slot: 4351
  (func $fn_8521 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 2
    i32.load
    i32.const 0
    i32.le_s
    if (result i32)  ;; label = @1
      local.get 0
      i32.const 4
      i32.add
      local.get 1
      call $fn_5031
    else
      i32.const 0
    end)
  ;; Function 8522
  ;; Public source: icu::SimpleFilteredBreakIteratorBuilder::suppressBreakAfter(icu::UnicodeString const&, UErrorCode&) | third_party/externals/icu/source/common/filteredbrk.cpp | match: close
  ;; Initial table slot: 4350
  (func $fn_8522 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 2
    i32.load
    i32.const 0
    i32.le_s
    if (result i32)  ;; label = @1
      i32.const 64
      call $fn_228
      local.tee 3
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 7
        i32.store
        i32.const 0
        return
      end
      local.get 3
      local.get 1
      call $fn_622
      local.set 1
      block  ;; label = @2
        local.get 2
        i32.load
        i32.const 0
        i32.le_s
        if  ;; label = @3
          local.get 0
          i32.const 4
          i32.add
          local.tee 0
          local.get 1
          call $fn_1331
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
        end
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        i32.const 0
        return
      end
      local.get 0
      local.get 1
      i32.const 4322
      local.get 2
      call $fn_5030
      local.get 2
      i32.load
      i32.const 0
      i32.le_s
    else
      i32.const 0
    end)
  ;; Function 8523
  ;; Public source: icu::SimpleFilteredBreakIteratorBuilder::~SimpleFilteredBreakIteratorBuilder() | match: exact
  ;; Initial table slot: 4349
  (func $fn_8523 (type 0) (param i32)
    local.get 0
    i32.const 1823888
    i32.store
    local.get 0
    i32.const 4
    i32.add
    call $fn_819
    drop
    local.get 0
    call $fn_222)
  ;; Function 8524
  ;; Public source: icu::SimpleFilteredBreakIteratorBuilder::~SimpleFilteredBreakIteratorBuilder() | third_party/externals/icu/source/common/filteredbrk.cpp | match: exact
  ;; Initial table slot: 4348
  (func $fn_8524 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1823888
    i32.store
    local.get 0
    i32.const 4
    i32.add
    call $fn_819
    drop
    local.get 0)
  ;; Function 8525
  ;; Initial table slot: 4336
  (func $fn_8525 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=116
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=44
    call_indirect (type 1))
  ;; Function 8526
  ;; Public source: icu::SimpleFilteredSentenceBreakIterator::following(int) | third_party/externals/icu/source/common/filteredbrk.cpp | match: exact
  ;; Initial table slot: 4340
  (func $fn_8526 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 0
    i32.load offset=116
    local.tee 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=60
    call_indirect (type 3)
    call $fn_3178)
  ;; Function 8527
  ;; Public source: icu::SimpleFilteredSentenceBreakIterator::next(int) | third_party/externals/icu/source/common/filteredbrk.cpp | match: exact
  ;; Initial table slot: 4343
  (func $fn_8527 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 0
    i32.load offset=116
    local.tee 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=72
    call_indirect (type 3)
    call $fn_3178)
  ;; Function 8528
  ;; Public source: icu::SimpleFilteredSentenceBreakIterator::isBoundary(int) | third_party/externals/icu/source/common/filteredbrk.cpp | match: exact
  ;; Initial table slot: 4342
  (func $fn_8528 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 0
      i32.load offset=116
      local.tee 2
      local.get 1
      local.get 2
      i32.load
      i32.load offset=68
      call_indirect (type 3)
      i32.eqz
      br_if 0 (;@1;)
      drop
      i32.const 1
      local.get 0
      i32.load offset=112
      i32.load offset=8
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 3
      i32.const 0
      i32.store offset=12
      local.get 0
      i32.load offset=120
      local.set 2
      local.get 0
      i32.const 0
      i32.store offset=120
      local.get 0
      i32.load offset=116
      local.tee 4
      local.get 2
      local.get 3
      i32.const 12
      i32.add
      local.get 4
      i32.load
      i32.load offset=24
      call_indirect (type 5)
      local.set 2
      local.get 0
      i32.load offset=120
      local.tee 4
      if  ;; label = @2
        local.get 4
        call $fn_1198
        drop
      end
      local.get 0
      local.get 2
      i32.store offset=120
      local.get 0
      local.get 1
      call $fn_2409
      i32.const 1
      i32.xor
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8529
  ;; Public source: icu::SimpleFilteredSentenceBreakIterator::previous() | third_party/externals/icu/source/common/filteredbrk.cpp | match: exact
  ;; Initial table slot: 4337
  (func $fn_8529 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=116
      local.tee 2
      local.get 2
      i32.load
      i32.load offset=48
      call_indirect (type 1)
      local.tee 2
      i32.const 1
      i32.add
      i32.const 2
      i32.lt_u
      if  ;; label = @2
        local.get 2
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=112
      i32.load offset=8
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.set 1
        br 1 (;@1;)
      end
      local.get 3
      i32.const 0
      i32.store offset=12
      local.get 0
      i32.load offset=120
      local.set 4
      local.get 0
      i32.const 0
      i32.store offset=120
      local.get 0
      i32.load offset=116
      local.tee 1
      local.get 4
      local.get 3
      i32.const 12
      i32.add
      local.get 1
      i32.load
      i32.load offset=24
      call_indirect (type 5)
      local.set 4
      local.get 0
      i32.load offset=120
      local.tee 1
      if  ;; label = @2
        local.get 1
        call $fn_1198
        drop
      end
      local.get 0
      local.get 4
      i32.store offset=120
      i32.const -1
      local.set 1
      local.get 3
      i32.load offset=12
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 2
      local.set 1
      loop  ;; label = @2
        local.get 0
        local.get 1
        call $fn_2409
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=116
        local.tee 2
        local.get 2
        i32.load
        i32.load offset=48
        call_indirect (type 1)
        local.tee 1
        i32.const 1
        i32.sub
        i32.const -2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 8530
  ;; Public source: icu::SimpleFilteredSentenceBreakIterator::preceding(int) | third_party/externals/icu/source/common/filteredbrk.cpp | match: exact
  ;; Initial table slot: 4341
  (func $fn_8530 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=116
      local.tee 2
      local.get 1
      local.get 2
      i32.load
      i32.load offset=64
      call_indirect (type 3)
      local.tee 2
      i32.const 1
      i32.add
      i32.const 2
      i32.lt_u
      if  ;; label = @2
        local.get 2
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=112
      i32.load offset=8
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.set 1
        br 1 (;@1;)
      end
      local.get 3
      i32.const 0
      i32.store offset=12
      local.get 0
      i32.load offset=120
      local.set 1
      local.get 0
      i32.const 0
      i32.store offset=120
      local.get 0
      i32.load offset=116
      local.tee 4
      local.get 1
      local.get 3
      i32.const 12
      i32.add
      local.get 4
      i32.load
      i32.load offset=24
      call_indirect (type 5)
      local.set 1
      local.get 0
      i32.load offset=120
      local.tee 4
      if  ;; label = @2
        local.get 4
        call $fn_1198
        drop
      end
      local.get 0
      local.get 1
      i32.store offset=120
      i32.const -1
      local.set 1
      local.get 3
      i32.load offset=12
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 2
      local.set 1
      loop  ;; label = @2
        local.get 0
        local.get 1
        call $fn_2409
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=116
        local.tee 1
        local.get 1
        i32.load
        i32.load offset=48
        call_indirect (type 1)
        local.tee 1
        i32.const 1
        i32.sub
        i32.const -2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 8531
  ;; Initial table slot: 4335
  (func $fn_8531 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=116
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=40
    call_indirect (type 1))
  ;; Function 8532
  ;; Public source: icu::SimpleFilteredSentenceBreakIterator::next() | third_party/externals/icu/source/common/filteredbrk.cpp | match: exact
  ;; Initial table slot: 4338
  (func $fn_8532 (type 1) (param i32) (result i32)
    local.get 0
    local.get 0
    i32.load offset=116
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=52
    call_indirect (type 1)
    call $fn_3178)
  ;; Function 8533
  ;; Initial table slot: 4326
  (func $fn_8533 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1823788
    i32.store
    local.get 0
    i32.load offset=112
    local.tee 1
    i32.const 1
    i32.atomic.rmw.sub offset=12
    i32.const 1
    i32.le_s
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 0
    i32.store offset=112
    local.get 0
    i32.load offset=120
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $fn_1198
      drop
    end
    local.get 0
    i32.load offset=116
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $fn_2408
    call $fn_222)
  ;; Function 8534
  ;; Initial table slot: 4325
  (func $fn_8534 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1823788
    i32.store
    local.get 0
    i32.load offset=112
    local.tee 1
    i32.const 1
    i32.atomic.rmw.sub offset=12
    i32.const 1
    i32.le_s
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 0
    i32.store offset=112
    local.get 0
    i32.load offset=120
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $fn_1198
      drop
    end
    local.get 0
    i32.load offset=116
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $fn_2408)
  ;; Function 8535
  ;; Public source: icu::SimpleFilteredSentenceBreakData::~SimpleFilteredSentenceBreakData() | match: exact
  ;; Initial table slot: 4324
  (func $fn_8535 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1823772
    i32.store
    local.get 0
    i32.load offset=8
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $fn_818
      call $fn_222
    end
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $fn_818
      call $fn_222
    end
    local.get 0
    call $fn_222)
  ;; Function 8536
  ;; Public source: icu::SimpleFilteredSentenceBreakData::~SimpleFilteredSentenceBreakData() | third_party/externals/icu/source/common/filteredbrk.cpp | match: exact
  ;; Initial table slot: 4323
  (func $fn_8536 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1823772
    i32.store
    local.get 0
    i32.load offset=8
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $fn_818
      call $fn_222
    end
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $fn_818
      call $fn_222
    end
    local.get 0)
  ;; Function 8537
  ;; Public source: icu::BytesTrieBuilder::getMinLinearMatch() const | third_party/externals/icu/source/common/bytestriebuilder.cpp | match: exact
  ;; Initial table slot: 4311
  (func $fn_8537 (type 1) (param i32) (result i32)
    i32.const 16)
  ;; Function 8538
  ;; Public source: icu::UCharsTrieBuilder::getMinLinearMatch() const | third_party/externals/icu/source/common/ucharstriebuilder.cpp | match: exact
  ;; Initial table slot: 4310
  (func $fn_8538 (type 1) (param i32) (result i32)
    i32.const 48)
  ;; Function 8539
  ;; Public source: icu::UCharsTrieBuilder::writeDeltaTo(int) | third_party/externals/icu/source/common/ucharstriebuilder.cpp | match: close
  ;; Initial table slot: 4317
  (func $fn_8539 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=92
      local.get 1
      i32.sub
      local.tee 1
      i32.const 64511
      i32.le_s
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 0
        i32.load
        i32.load offset=60
        call_indirect (type 3)
        br 1 (;@1;)
      end
      local.get 1
      i32.const 16
      i32.shr_u
      local.set 3
      local.get 2
      block (result i32)  ;; label = @2
        local.get 1
        i32.const 67043327
        i32.le_u
        if  ;; label = @3
          local.get 2
          i32.const 12
          i32.add
          local.set 4
          i32.const 2
          local.set 5
          local.get 3
          i32.const -1024
          i32.or
          br 1 (;@2;)
        end
        local.get 2
        i32.const 14
        i32.add
        local.set 4
        local.get 2
        local.get 3
        i32.store16 offset=12
        i32.const 3
        local.set 5
        i32.const 65535
      end
      i32.store16 offset=10
      local.get 4
      local.get 1
      i32.store16
      local.get 0
      local.get 2
      i32.const 10
      i32.add
      local.get 5
      call $fn_1971
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8540
  ;; Public source: icu::UCharsTrieBuilder::writeValueAndType(signed char, int, int) | third_party/externals/icu/source/common/ucharstriebuilder.cpp | match: likely
  ;; Initial table slot: 4316
  (func $fn_8540 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block (result i32)  ;; label = @1
      local.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 3
        local.get 0
        i32.load
        i32.load offset=60
        call_indirect (type 3)
        br 1 (;@1;)
      end
      block (result i32)  ;; label = @2
        local.get 2
        i32.const 16646144
        i32.ge_u
        if  ;; label = @3
          local.get 4
          local.get 2
          i32.const 16
          i32.rotr
          i32.store offset=12 align=2
          i32.const 32704
          local.set 1
          i32.const 3
          br 1 (;@2;)
        end
        local.get 2
        i32.const 255
        i32.le_u
        if  ;; label = @3
          local.get 2
          i32.const 6
          i32.shl
          i32.const -64
          i32.sub
          local.set 1
          i32.const 1
          br 1 (;@2;)
        end
        local.get 4
        local.get 2
        i32.store16 offset=12
        local.get 2
        i32.const 10
        i32.shr_u
        i32.const 16320
        i32.and
        i32.const 16448
        i32.add
        local.set 1
        i32.const 2
      end
      local.set 2
      local.get 4
      local.get 1
      local.get 3
      i32.or
      i32.store16 offset=10
      local.get 0
      local.get 4
      i32.const 10
      i32.add
      local.get 2
      call $fn_1971
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8541
  ;; Public source: icu::UCharsTrieBuilder::writeValueAndFinal(int, signed char) | third_party/externals/icu/source/common/ucharstriebuilder.cpp | match: likely
  ;; Initial table slot: 4315
  (func $fn_8541 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 16383
      i32.le_u
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.const 15
        i32.shl
        local.get 1
        i32.or
        local.get 0
        i32.load
        i32.load offset=60
        call_indirect (type 3)
        br 1 (;@1;)
      end
      local.get 1
      i32.const 16
      i32.shr_u
      local.set 4
      block (result i32)  ;; label = @2
        local.get 1
        i32.const 1073676288
        i32.ge_u
        if  ;; label = @3
          local.get 3
          local.get 1
          i32.store16 offset=14
          i32.const 32767
          local.set 5
          i32.const 3
          br 1 (;@2;)
        end
        local.get 4
        i32.const 16384
        i32.or
        local.set 5
        local.get 1
        local.set 4
        i32.const 2
      end
      local.set 1
      local.get 3
      local.get 4
      i32.store16 offset=12
      local.get 3
      local.get 5
      local.get 2
      i32.const 15
      i32.shl
      i32.or
      i32.store16 offset=10
      local.get 0
      local.get 3
      i32.const 10
      i32.add
      local.get 1
      call $fn_1971
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8542
  ;; Public source: icu::UCharsTrieBuilder::writeElementUnits(int, int, int) | third_party/externals/icu/source/common/ucharstriebuilder.cpp | match: exact
  ;; Initial table slot: 4314
  (func $fn_8542 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    i32.const 65535
    local.set 6
    local.get 0
    i32.load offset=72
    local.get 1
    i32.const 3
    i32.shl
    i32.add
    i32.load
    local.tee 1
    local.get 0
    i32.load offset=16
    local.get 0
    i32.load16_s offset=12
    local.tee 7
    i32.const 5
    i32.shr_s
    local.get 7
    i32.const 0
    i32.lt_s
    select
    i32.lt_u
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.shl
      local.get 0
      i32.const 14
      i32.add
      local.get 0
      i32.load offset=24
      local.get 7
      i32.const 2
      i32.and
      select
      i32.add
      i32.load16_u
      local.set 6
    end
    local.get 4
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    i32.const 1
    i32.add
    local.get 6
    call $fn_1199
    block  ;; label = @1
      local.get 4
      i32.load16_u offset=4
      local.tee 1
      i32.const 17
      i32.and
      br_if 0 (;@1;)
      local.get 1
      i32.const 2
      i32.and
      if  ;; label = @2
        local.get 4
        i32.const 6
        i32.add
        local.set 5
        br 1 (;@1;)
      end
      local.get 4
      i32.load offset=16
      local.set 5
    end
    local.get 0
    local.get 5
    local.get 2
    i32.const 1
    i32.shl
    i32.add
    local.get 3
    call $fn_1971
    local.get 4
    call $fn_268
    drop
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 8543
  ;; Public source: icu::UCharsTrieBuilder::write(int) | third_party/externals/icu/source/common/ucharstriebuilder.cpp | match: exact
  ;; Initial table slot: 4313
  (func $fn_8543 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=92
    local.set 2
    local.get 0
    i32.load offset=84
    local.tee 4
    i32.eqz
    if  ;; label = @1
      local.get 2
      return
    end
    local.get 2
    i32.const 1
    i32.add
    local.set 5
    block  ;; label = @1
      local.get 0
      i32.load offset=88
      local.tee 3
      local.get 2
      i32.le_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 3
          local.tee 2
          i32.const 1
          i32.shl
          local.tee 3
          local.get 5
          i32.le_s
          br_if 0 (;@3;)
        end
        local.get 2
        i32.const 2
        i32.shl
        call $fn_228
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 4
        local.get 3
        local.get 0
        i32.load offset=92
        local.tee 2
        i32.sub
        i32.const 1
        i32.shl
        i32.add
        local.set 6
        local.get 0
        i32.load offset=84
        local.get 0
        i32.load offset=88
        local.get 2
        i32.sub
        i32.const 1
        i32.shl
        i32.add
        local.set 7
        block  ;; label = @3
          local.get 2
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 2
          i32.const 1
          i32.shl
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 7
          local.get 2
          memory.copy
        end
        local.get 0
        i32.load offset=84
        call $fn_214
        local.get 0
        local.get 3
        i32.store offset=88
        local.get 0
        local.get 4
        i32.store offset=84
      end
      local.get 0
      local.get 5
      i32.store offset=92
      local.get 4
      local.get 3
      local.get 5
      i32.sub
      i32.const 1
      i32.shl
      i32.add
      local.get 1
      i32.store16
      local.get 5
      return
    end
    local.get 0
    i32.load offset=84
    call $fn_214
    local.get 0
    i64.const 0
    i64.store offset=84 align=4
    local.get 0
    i32.load offset=92)
  ;; Function 8544
  ;; Public source: icu::UCharsTrieBuilder::createLinearMatchNode(int, int, int, icu::StringTrieBuilder::Node*) const | third_party/externals/icu/source/common/ucharstriebuilder.cpp | match: exact
  ;; Initial table slot: 4312
  (func $fn_8544 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 6
    global.set 0
    i32.const 32
    call $fn_228
    local.tee 5
    if  ;; label = @1
      i32.const 65535
      local.set 7
      local.get 0
      i32.load offset=72
      local.get 1
      i32.const 3
      i32.shl
      i32.add
      i32.load
      local.tee 1
      local.get 0
      i32.load offset=16
      local.get 0
      i32.load16_s offset=12
      local.tee 8
      i32.const 5
      i32.shr_s
      local.get 8
      i32.const 0
      i32.lt_s
      select
      i32.lt_u
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.shl
        local.get 0
        i32.const 14
        i32.add
        local.get 0
        i32.load offset=24
        local.get 8
        i32.const 2
        i32.and
        select
        i32.add
        i32.load16_u
        local.set 7
      end
      local.get 6
      local.get 0
      i32.const 8
      i32.add
      local.get 1
      i32.const 1
      i32.add
      local.get 7
      call $fn_1199
      block  ;; label = @2
        local.get 6
        i32.load16_u offset=4
        local.tee 0
        i32.const 17
        i32.and
        br_if 0 (;@2;)
        local.get 0
        i32.const 2
        i32.and
        if  ;; label = @3
          local.get 6
          i32.const 6
          i32.add
          local.set 9
          br 1 (;@2;)
        end
        local.get 6
        i32.load offset=16
        local.set 9
      end
      local.get 9
      local.get 2
      i32.const 1
      i32.shl
      i32.add
      local.set 0
      i32.const 0
      local.set 2
      local.get 4
      if  ;; label = @2
        local.get 4
        i32.load offset=4
        local.set 2
      end
      local.get 5
      local.get 4
      i32.store offset=24
      local.get 5
      local.get 3
      i32.store offset=20
      local.get 5
      i32.const 0
      i32.store offset=16
      local.get 5
      i32.const 0
      i32.store8 offset=12
      local.get 5
      i32.const 0
      i32.store offset=8
      local.get 5
      local.get 0
      i32.store offset=28
      local.get 5
      i32.const 1823716
      i32.store
      local.get 5
      local.get 3
      i32.const 37
      i32.mul
      local.get 2
      i32.add
      i32.const 298634171
      i32.add
      local.tee 1
      i32.store offset=4
      local.get 5
      local.get 0
      local.get 3
      call $fn_2455
      local.get 1
      i32.const 37
      i32.mul
      i32.add
      i32.store offset=4
      local.get 6
      call $fn_268
      drop
    end
    local.get 6
    i32.const -64
    i32.sub
    global.set 0
    local.get 5)
  ;; Function 8545
  ;; Public source: icu::UCharsTrieBuilder::UCTLinearMatchNode::write(icu::StringTrieBuilder&) | third_party/externals/icu/source/common/ucharstriebuilder.cpp | match: exact
  ;; Initial table slot: 4321
  (func $fn_8545 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=24
    local.tee 2
    local.get 1
    local.get 2
    i32.load
    i32.load offset=20
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load offset=28
    local.get 0
    i32.load offset=20
    call $fn_1971
    drop
    local.get 0
    local.get 1
    local.get 0
    i32.load8_s offset=12
    local.get 0
    i32.load offset=16
    local.get 1
    local.get 1
    i32.load
    i32.load offset=48
    call_indirect (type 1)
    local.get 0
    i32.load offset=20
    i32.add
    i32.const 1
    i32.sub
    local.get 1
    i32.load
    i32.load offset=72
    call_indirect (type 8)
    i32.store offset=8)
  ;; Function 8546
  ;; Public source: icu::UCharsTrieBuilder::UCTLinearMatchNode::operator==(icu::StringTrieBuilder::Node const&) const | third_party/externals/icu/source/common/ucharstriebuilder.cpp | match: exact
  ;; Initial table slot: 4319
  (func $fn_8546 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.eq
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    local.get 1
    call $fn_4893
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load offset=28
    local.get 1
    i32.load offset=28
    local.get 0
    i32.load offset=20
    call $fn_5065
    i32.eqz)
  ;; Function 8547
  ;; Public source: icu::UCharsTrieBuilder::indexOfElementWithNextUnit(int, int, char16_t) const | third_party/externals/icu/source/common/ucharstriebuilder.cpp | match: exact
  ;; Initial table slot: 4307
  (func $fn_8547 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.const 14
    i32.add
    local.get 0
    i32.load offset=24
    local.get 0
    i32.load16_u offset=12
    local.tee 4
    i32.const 2
    i32.and
    select
    local.set 5
    local.get 0
    i32.load offset=16
    local.get 4
    i32.extend16_s
    local.tee 4
    i32.const 5
    i32.shr_s
    local.get 4
    i32.const 0
    i32.lt_s
    select
    local.set 4
    local.get 2
    i32.const 1
    i32.add
    local.set 6
    local.get 0
    i32.load offset=72
    local.set 7
    loop  ;; label = @1
      i32.const 65535
      local.set 0
      local.get 4
      local.get 6
      local.get 7
      local.get 1
      local.tee 2
      i32.const 3
      i32.shl
      i32.add
      i32.load
      i32.add
      local.tee 1
      i32.gt_u
      if  ;; label = @2
        local.get 5
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.set 0
      end
      local.get 2
      i32.const 1
      i32.add
      local.set 1
      local.get 3
      local.get 0
      i32.const 65535
      i32.and
      i32.eq
      br_if 0 (;@1;)
    end
    local.get 2)
  ;; Function 8548
  ;; Public source: icu::UCharsTrieBuilder::skipElementsBySomeUnits(int, int, int) const | third_party/externals/icu/source/common/ucharstriebuilder.cpp | match: exact
  ;; Initial table slot: 4306
  (func $fn_8548 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 14
    i32.add
    local.get 0
    i32.load offset=24
    local.get 0
    i32.load16_u offset=12
    local.tee 4
    i32.const 2
    i32.and
    select
    local.set 6
    local.get 0
    i32.load offset=16
    local.get 4
    i32.extend16_s
    local.tee 4
    i32.const 5
    i32.shr_s
    local.get 4
    i32.const 0
    i32.lt_s
    select
    local.set 4
    local.get 2
    i32.const 1
    i32.add
    local.set 2
    local.get 0
    i32.load offset=72
    local.tee 7
    local.get 1
    i32.const 3
    i32.shl
    i32.add
    i32.load
    local.set 5
    loop  ;; label = @1
      i32.const 65535
      local.set 0
      local.get 4
      local.get 2
      local.get 5
      i32.add
      local.tee 5
      i32.gt_u
      if (result i32)  ;; label = @2
        local.get 6
        local.get 5
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
      else
        i32.const 65535
      end
      i32.const 65535
      i32.and
      local.set 8
      loop  ;; label = @2
        local.get 8
        local.get 4
        local.get 7
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        i32.const 3
        i32.shl
        i32.add
        i32.load
        local.tee 5
        local.get 2
        i32.add
        local.tee 9
        i32.gt_u
        if (result i32)  ;; label = @3
          local.get 6
          local.get 9
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
        else
          i32.const 65535
        end
        i32.const 65535
        i32.and
        i32.eq
        br_if 0 (;@2;)
      end
      local.get 3
      i32.const 1
      i32.gt_s
      local.get 3
      i32.const 1
      i32.sub
      local.set 3
      br_if 0 (;@1;)
    end
    local.get 1)
  ;; Function 8549
  ;; Public source: icu::UCharsTrieBuilder::countElementUnits(int, int, int) const | third_party/externals/icu/source/common/ucharstriebuilder.cpp | match: exact
  ;; Initial table slot: 4305
  (func $fn_8549 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 14
    i32.add
    local.get 0
    i32.load offset=24
    local.get 0
    i32.load16_u offset=12
    local.tee 4
    i32.const 2
    i32.and
    select
    local.set 7
    local.get 0
    i32.load offset=16
    local.get 4
    i32.extend16_s
    local.tee 4
    i32.const 5
    i32.shr_s
    local.get 4
    i32.const 0
    i32.lt_s
    select
    local.set 4
    local.get 3
    i32.const 1
    i32.add
    local.set 3
    local.get 0
    i32.load offset=72
    local.tee 8
    local.get 1
    i32.const 3
    i32.shl
    i32.add
    i32.load
    local.set 5
    loop  ;; label = @1
      i32.const 65535
      local.set 0
      local.get 4
      local.get 3
      local.get 5
      i32.add
      local.tee 5
      i32.gt_u
      if (result i32)  ;; label = @2
        local.get 7
        local.get 5
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
      else
        i32.const 65535
      end
      i32.const 65535
      i32.and
      local.set 9
      block  ;; label = @2
        loop  ;; label = @3
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 2
          i32.ge_s
          br_if 1 (;@2;)
          local.get 9
          local.get 4
          local.get 8
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          i32.load
          local.tee 5
          local.get 3
          i32.add
          local.tee 10
          i32.gt_u
          if (result i32)  ;; label = @4
            local.get 7
            local.get 10
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
          else
            i32.const 65535
          end
          i32.const 65535
          i32.and
          i32.eq
          br_if 0 (;@3;)
        end
        local.get 6
        i32.const 1
        i32.add
        local.set 6
        br 1 (;@1;)
      end
    end
    local.get 6
    i32.const 1
    i32.add)
  ;; Function 8550
  ;; Public source: icu::UCharsTrieBuilder::getLimitOfLinearMatch(int, int, int) const | third_party/externals/icu/source/common/ucharstriebuilder.cpp | match: exact
  ;; Initial table slot: 4304
  (func $fn_8550 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 2
    i32.const 3
    i32.shl
    local.set 6
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=72
      local.tee 4
      local.get 1
      i32.const 3
      i32.shl
      i32.add
      i32.load
      local.tee 2
      local.get 0
      i32.load offset=16
      local.get 0
      i32.load16_s offset=12
      local.tee 1
      i32.const 5
      i32.shr_s
      local.get 1
      i32.const 0
      i32.lt_s
      select
      local.tee 8
      i32.ge_u
      if  ;; label = @2
        local.get 1
        i32.const 2
        i32.and
        local.set 1
        local.get 0
        i32.load offset=24
        local.set 5
        i32.const 65535
        br 1 (;@1;)
      end
      local.get 2
      i32.const 1
      i32.shl
      local.get 0
      i32.const 14
      i32.add
      local.get 0
      i32.load offset=24
      local.tee 5
      local.get 1
      i32.const 2
      i32.and
      local.tee 1
      select
      i32.add
      i32.load16_u
    end
    local.set 7
    local.get 4
    local.get 6
    i32.add
    local.set 6
    local.get 7
    local.get 3
    i32.const 1
    i32.add
    local.tee 4
    local.get 4
    local.get 7
    i32.lt_s
    select
    local.set 4
    local.get 0
    i32.const 14
    i32.add
    local.get 5
    local.get 1
    select
    local.set 5
    local.get 2
    i32.const 2
    i32.add
    local.set 9
    loop  ;; label = @1
      local.get 7
      local.get 3
      i32.const 1
      i32.add
      local.tee 2
      i32.le_s
      if  ;; label = @2
        local.get 4
        return
      end
      i32.const 65535
      local.set 0
      i32.const 65535
      local.set 1
      local.get 8
      local.get 3
      local.get 9
      i32.add
      local.tee 10
      i32.gt_u
      if  ;; label = @2
        local.get 5
        local.get 10
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.set 1
      end
      local.get 8
      local.get 6
      i32.load
      local.get 3
      i32.const 2
      i32.add
      i32.add
      local.tee 3
      i32.gt_u
      if  ;; label = @2
        local.get 5
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.set 0
      end
      local.get 2
      local.set 3
      local.get 1
      i32.const 65535
      i32.and
      local.get 0
      i32.const 65535
      i32.and
      i32.eq
      br_if 0 (;@1;)
    end
    local.get 3)
  ;; Function 8551
  ;; Public source: icu::UCharsTrieBuilder::getElementValue(int) const | third_party/externals/icu/source/common/ucharstriebuilder.cpp | match: exact
  ;; Initial table slot: 4303
  (func $fn_8551 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=72
    local.get 1
    i32.const 3
    i32.shl
    i32.add
    i32.load offset=4)
  ;; Function 8552
  ;; Public source: icu::UCharsTrieBuilder::getElementUnit(int, int) const | third_party/externals/icu/source/common/ucharstriebuilder.cpp | match: exact
  ;; Initial table slot: 4302
  (func $fn_8552 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    i32.const 65535
    local.set 3
    local.get 2
    local.get 0
    i32.load offset=72
    local.get 1
    i32.const 3
    i32.shl
    i32.add
    i32.load
    i32.add
    i32.const 1
    i32.add
    local.tee 2
    local.get 0
    i32.load offset=16
    local.get 0
    i32.load16_s offset=12
    local.tee 1
    i32.const 5
    i32.shr_s
    local.get 1
    i32.const 0
    i32.lt_s
    select
    i32.lt_u
    if (result i32)  ;; label = @1
      local.get 2
      i32.const 1
      i32.shl
      local.get 0
      i32.const 14
      i32.add
      local.get 0
      i32.load offset=24
      local.get 1
      i32.const 2
      i32.and
      select
      i32.add
      i32.load16_u
    else
      i32.const 65535
    end)
  ;; Function 8553
  ;; Public source: icu::UCharsTrieBuilder::getElementStringLength(int) const | third_party/externals/icu/source/common/ucharstriebuilder.cpp | match: exact
  ;; Initial table slot: 4301
  (func $fn_8553 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    i32.const 65535
    local.set 2
    local.get 0
    i32.load offset=72
    local.get 1
    i32.const 3
    i32.shl
    i32.add
    i32.load
    local.tee 3
    local.get 0
    i32.load offset=16
    local.get 0
    i32.load16_s offset=12
    local.tee 1
    i32.const 5
    i32.shr_s
    local.get 1
    i32.const 0
    i32.lt_s
    select
    i32.lt_u
    if (result i32)  ;; label = @1
      local.get 3
      i32.const 1
      i32.shl
      local.get 0
      i32.const 14
      i32.add
      local.get 0
      i32.load offset=24
      local.get 1
      i32.const 2
      i32.and
      select
      i32.add
      i32.load16_u
    else
      i32.const 65535
    end)
  ;; Function 8554
  ;; Initial table slot: 4298
  (func $fn_8554 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 3
    global.set 0
    i32.const 65535
    local.set 4
    i32.const 65535
    local.set 5
    local.get 1
    i32.load
    local.tee 1
    local.get 0
    i32.load offset=8
    local.get 0
    i32.load16_s offset=4
    local.tee 6
    i32.const 5
    i32.shr_s
    local.get 6
    i32.const 0
    i32.lt_s
    select
    i32.lt_u
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.shl
      local.get 0
      i32.const 6
      i32.add
      local.get 0
      i32.load offset=16
      local.get 6
      i32.const 2
      i32.and
      select
      i32.add
      i32.load16_u
      local.set 5
    end
    local.get 3
    i32.const -64
    i32.sub
    local.get 0
    local.get 1
    i32.const 1
    i32.add
    local.get 5
    call $fn_1199
    local.get 2
    i32.load
    local.tee 1
    local.get 0
    i32.load offset=8
    local.get 0
    i32.load16_s offset=4
    local.tee 2
    i32.const 5
    i32.shr_s
    local.get 2
    i32.const 0
    i32.lt_s
    select
    i32.lt_u
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.shl
      local.get 0
      i32.const 6
      i32.add
      local.get 0
      i32.load offset=16
      local.get 2
      i32.const 2
      i32.and
      select
      i32.add
      i32.load16_u
      local.set 4
    end
    local.get 3
    local.get 0
    local.get 1
    i32.const 1
    i32.add
    local.get 4
    call $fn_1199
    local.get 3
    i32.load16_s offset=68
    local.set 0
    local.get 3
    i32.load16_u offset=4
    local.tee 1
    i32.const 1
    i32.and
    if (result i32)  ;; label = @1
      local.get 0
      i32.const -1
      i32.xor
      i32.const 1
      i32.and
    else
      local.get 3
      i32.const -64
      i32.sub
      local.get 3
      i32.load offset=72
      local.get 0
      i32.const 5
      i32.shr_s
      local.get 0
      i32.const 0
      i32.lt_s
      select
      local.get 3
      i32.const 6
      i32.add
      local.get 3
      i32.load offset=16
      local.get 1
      i32.extend16_s
      local.tee 0
      i32.const 2
      i32.and
      select
      local.get 3
      i32.load offset=8
      local.get 0
      i32.const 5
      i32.shr_s
      local.get 0
      i32.const 0
      i32.lt_s
      select
      local.tee 0
      i32.const 31
      i32.shr_s
      local.get 0
      i32.and
      local.get 0
      i32.const 0
      local.get 0
      i32.const 0
      i32.gt_s
      select
      call $fn_3262
    end
    local.get 3
    call $fn_268
    drop
    local.get 3
    i32.const -64
    i32.sub
    call $fn_268
    drop
    local.get 3
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 8555
  ;; Public source: icu::UCharsTrieBuilder::~UCharsTrieBuilder() | match: exact
  ;; Initial table slot: 4300
  (func $fn_8555 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1823628
    i32.store
    local.get 0
    i32.load offset=72
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $fn_222
    end
    local.get 0
    i32.load offset=84
    call $fn_214
    local.get 0
    i32.const 8
    i32.add
    call $fn_268
    drop
    local.get 0
    call $fn_3181
    call $fn_222)
  ;; Function 8556
  ;; Public source: icu::UCharsTrieBuilder::~UCharsTrieBuilder() | third_party/externals/icu/source/common/ucharstriebuilder.cpp | match: exact
  ;; Initial table slot: 4299
  (func $fn_8556 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1823628
    i32.store
    local.get 0
    i32.load offset=72
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $fn_222
    end
    local.get 0
    i32.load offset=84
    call $fn_214
    local.get 0
    i32.const 8
    i32.add
    call $fn_268
    drop
    local.get 0
    call $fn_3181)
  ;; Function 8557
  ;; Public source: icu::StringTrieBuilder::BranchHeadNode::write(icu::StringTrieBuilder&) | third_party/externals/icu/source/common/stringtriebuilder.cpp | match: exact
  ;; Initial table slot: 4297
  (func $fn_8557 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=24
    local.tee 2
    local.get 1
    local.get 2
    i32.load
    i32.load offset=20
    call_indirect (type 2)
    local.get 0
    i32.load offset=20
    local.get 1
    local.get 1
    i32.load
    i32.load offset=48
    call_indirect (type 1)
    i32.le_s
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 0
      i32.load8_s offset=12
      local.get 0
      i32.load offset=16
      local.get 0
      i32.load offset=20
      i32.const 1
      i32.sub
      local.get 1
      i32.load
      i32.load offset=72
      call_indirect (type 8)
      i32.store offset=8
      return
    end
    local.get 1
    local.get 0
    i32.load offset=20
    i32.const 1
    i32.sub
    local.get 1
    i32.load
    i32.load offset=60
    call_indirect (type 3)
    drop
    local.get 0
    local.get 1
    local.get 0
    i32.load8_s offset=12
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 1
    i32.load
    i32.load offset=72
    call_indirect (type 8)
    i32.store offset=8)
  ;; Function 8558
  ;; Public source: icu::StringTrieBuilder::SplitBranchNode::write(icu::StringTrieBuilder&) | third_party/externals/icu/source/common/stringtriebuilder.cpp | match: exact
  ;; Initial table slot: 4293
  (func $fn_8558 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=24
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      local.tee 3
      i32.load offset=8
      local.tee 4
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=8
      local.get 4
      i32.le_s
      if  ;; label = @2
        local.get 0
        i32.load offset=12
        local.get 4
        i32.ge_s
        br_if 1 (;@1;)
      end
      local.get 3
      local.get 1
      local.get 3
      i32.load
      i32.load offset=20
      call_indirect (type 2)
      local.get 0
      i32.load offset=24
      local.set 2
    end
    local.get 2
    local.get 1
    local.get 2
    i32.load
    i32.load offset=20
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load offset=20
    i32.load offset=8
    local.get 1
    i32.load
    i32.load offset=76
    call_indirect (type 3)
    drop
    local.get 0
    local.get 1
    local.get 0
    i32.load16_u offset=16
    local.get 1
    i32.load
    i32.load offset=60
    call_indirect (type 3)
    i32.store offset=8)
  ;; Function 8559
  ;; Public source: icu::StringTrieBuilder::SplitBranchNode::markRightEdgesFirst(int) | third_party/externals/icu/source/common/stringtriebuilder.cpp | match: exact
  ;; Initial table slot: 4292
  (func $fn_8559 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=8
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=12
      local.get 0
      i32.load offset=24
      local.tee 2
      local.get 1
      local.get 2
      i32.load
      i32.load offset=16
      call_indirect (type 3)
      local.set 1
      local.get 0
      local.get 0
      i32.load offset=20
      local.tee 0
      local.get 1
      i32.const 1
      i32.sub
      local.get 0
      i32.load
      i32.load offset=16
      call_indirect (type 3)
      local.tee 1
      i32.store offset=8
    end
    local.get 1)
  ;; Function 8560
  ;; Public source: icu::StringTrieBuilder::SplitBranchNode::operator==(icu::StringTrieBuilder::Node const&) const | third_party/externals/icu/source/common/stringtriebuilder.cpp | match: exact
  ;; Initial table slot: 4291
  (func $fn_8560 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    local.get 1
    i32.eq
    if  ;; label = @1
      i32.const 1
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load
      i32.const 4
      i32.sub
      i32.load
      i32.load offset=4
      local.get 1
      i32.load
      i32.const 4
      i32.sub
      i32.load
      i32.load offset=4
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.load offset=4
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u offset=16
      local.get 1
      i32.load16_u offset=16
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      local.get 1
      i32.load offset=20
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.get 1
      i32.load offset=24
      i32.eq
      local.set 2
    end
    local.get 2)
  ;; Function 8561
  ;; Public source: icu::StringTrieBuilder::ListBranchNode::write(icu::StringTrieBuilder&) | third_party/externals/icu/source/common/stringtriebuilder.cpp | match: exact
  ;; Initial table slot: 4289
  (func $fn_8561 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 16
    i32.add
    local.tee 8
    local.get 0
    i32.load offset=36
    i32.const 1
    i32.sub
    local.tee 2
    i32.const 2
    i32.shl
    i32.add
    i32.load
    local.tee 4
    i32.const 8
    i32.add
    local.get 0
    i32.const 12
    i32.add
    local.get 4
    select
    i32.load
    local.set 7
    loop  ;; label = @1
      block  ;; label = @2
        local.get 8
        local.get 2
        local.tee 3
        i32.const 1
        i32.sub
        local.tee 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=8
        local.tee 6
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 6
        local.get 7
        i32.ge_s
        if  ;; label = @3
          local.get 0
          i32.load offset=12
          local.get 6
          i32.ge_s
          br_if 1 (;@2;)
        end
        local.get 5
        local.get 1
        local.get 5
        i32.load
        i32.load offset=20
        call_indirect (type 2)
      end
      local.get 3
      i32.const 1
      i32.gt_s
      br_if 0 (;@1;)
    end
    local.get 0
    i32.load offset=36
    local.tee 2
    i32.const 1
    i32.sub
    local.set 3
    block  ;; label = @1
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.load offset=40
        i32.const 1
        local.get 1
        i32.load
        i32.load offset=68
        call_indirect (type 5)
        drop
        br 1 (;@1;)
      end
      local.get 4
      local.get 1
      local.get 4
      i32.load
      i32.load offset=20
      call_indirect (type 2)
    end
    local.get 0
    local.get 1
    local.get 0
    i32.const 60
    i32.add
    local.tee 5
    local.get 3
    i32.const 1
    i32.shl
    i32.add
    i32.load16_u
    local.get 1
    i32.load
    i32.load offset=60
    call_indirect (type 3)
    local.tee 4
    i32.store offset=8
    local.get 2
    i32.const 2
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.const 40
      i32.add
      local.set 6
      local.get 2
      i32.const 2
      i32.sub
      local.set 2
      loop  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 8
          local.get 2
          i32.const 2
          i32.shl
          local.tee 7
          i32.add
          i32.load
          local.tee 3
          i32.eqz
          if  ;; label = @4
            local.get 6
            local.get 7
            i32.add
            i32.load
            local.set 3
            i32.const 1
            br 1 (;@3;)
          end
          local.get 4
          local.get 3
          i32.load offset=8
          i32.sub
          local.set 3
          i32.const 0
        end
        local.set 4
        local.get 1
        local.get 3
        local.get 4
        local.get 1
        i32.load
        i32.load offset=68
        call_indirect (type 5)
        drop
        local.get 0
        local.get 1
        local.get 5
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.get 1
        i32.load
        i32.load offset=60
        call_indirect (type 3)
        local.tee 4
        i32.store offset=8
        local.get 2
        i32.const 0
        i32.gt_s
        local.get 2
        i32.const 1
        i32.sub
        local.set 2
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8562
  ;; Public source: icu::StringTrieBuilder::ListBranchNode::markRightEdgesFirst(int) | third_party/externals/icu/source/common/stringtriebuilder.cpp | match: exact
  ;; Initial table slot: 4288
  (func $fn_8562 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=8
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=12
      local.get 0
      i32.const 16
      i32.add
      local.tee 5
      local.get 0
      i32.load offset=36
      local.tee 2
      i32.const 1
      i32.sub
      local.tee 4
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 3
      if  ;; label = @2
        local.get 3
        local.get 1
        local.get 3
        i32.load
        i32.load offset=16
        call_indirect (type 3)
        local.set 1
      end
      block  ;; label = @2
        local.get 2
        i32.const 2
        i32.lt_s
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 4
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          local.get 2
          i32.const 2
          i32.sub
          local.tee 4
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 1
          i32.const 1
          i32.sub
          local.get 3
          i32.load
          i32.load offset=16
          call_indirect (type 3)
          local.set 1
        end
        local.get 2
        i32.const 2
        i32.eq
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 5
          local.get 4
          i32.const 1
          i32.sub
          local.tee 3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 2
          if  ;; label = @4
            local.get 2
            local.get 1
            i32.const 1
            i32.sub
            local.get 2
            i32.load
            i32.load offset=16
            call_indirect (type 3)
            local.set 1
          end
          local.get 5
          local.get 4
          i32.const 2
          i32.sub
          local.tee 4
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 2
          if  ;; label = @4
            local.get 2
            local.get 1
            i32.const 1
            i32.sub
            local.get 2
            i32.load
            i32.load offset=16
            call_indirect (type 3)
            local.set 1
          end
          local.get 3
          i32.const 1
          i32.gt_u
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 1
      i32.store offset=8
    end
    local.get 1)
  ;; Function 8563
  ;; Public source: icu::StringTrieBuilder::ListBranchNode::operator==(icu::StringTrieBuilder::Node const&) const | third_party/externals/icu/source/common/stringtriebuilder.cpp | match: exact
  ;; Initial table slot: 4287
  (func $fn_8563 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.eq
    if  ;; label = @1
      i32.const 1
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load
      i32.const 4
      i32.sub
      i32.load
      i32.load offset=4
      local.get 1
      i32.load
      i32.const 4
      i32.sub
      i32.load
      i32.load offset=4
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.load offset=4
      i32.ne
      br_if 0 (;@1;)
      i32.const 1
      local.set 2
      local.get 0
      i32.load offset=36
      local.tee 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 16
      i32.add
      local.set 4
      local.get 0
      i32.const 40
      i32.add
      local.set 5
      local.get 0
      i32.const 60
      i32.add
      local.set 6
      local.get 1
      i32.const 16
      i32.add
      local.set 7
      local.get 1
      i32.const 40
      i32.add
      local.set 8
      local.get 1
      i32.const 60
      i32.add
      local.set 9
      i32.const 0
      local.set 0
      loop  ;; label = @2
        block  ;; label = @3
          local.get 6
          local.get 0
          i32.const 1
          i32.shl
          local.tee 1
          i32.add
          i32.load16_u
          local.get 1
          local.get 9
          i32.add
          i32.load16_u
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          local.get 0
          i32.const 2
          i32.shl
          local.tee 1
          i32.add
          i32.load
          local.get 1
          local.get 8
          i32.add
          i32.load
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 4
          i32.add
          i32.load
          local.get 1
          local.get 7
          i32.add
          i32.load
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      i32.const 0
      local.set 2
    end
    local.get 2)
  ;; Function 8564
  ;; Public source: icu::StringTrieBuilder::IntermediateValueNode::write(icu::StringTrieBuilder&) | third_party/externals/icu/source/common/stringtriebuilder.cpp | match: exact
  ;; Initial table slot: 4285
  (func $fn_8564 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=20
    local.tee 2
    local.get 1
    local.get 2
    i32.load
    i32.load offset=20
    call_indirect (type 2)
    local.get 0
    local.get 1
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 1
    i32.load
    i32.load offset=68
    call_indirect (type 5)
    i32.store offset=8)
  ;; Function 8565
  ;; Public source: icu::StringTrieBuilder::IntermediateValueNode::markRightEdgesFirst(int) | third_party/externals/icu/source/common/stringtriebuilder.cpp | match: exact
  ;; Initial table slot: 4284
  (func $fn_8565 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=8
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load offset=20
      local.tee 0
      local.get 1
      local.get 0
      i32.load
      i32.load offset=16
      call_indirect (type 3)
      local.tee 1
      i32.store offset=8
    end
    local.get 1)
  ;; Function 8566
  ;; Public source: icu::StringTrieBuilder::IntermediateValueNode::operator==(icu::StringTrieBuilder::Node const&) const | third_party/externals/icu/source/common/stringtriebuilder.cpp | match: exact
  ;; Initial table slot: 4283
  (func $fn_8566 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    local.get 1
    i32.eq
    if  ;; label = @1
      i32.const 1
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load
      i32.const 4
      i32.sub
      i32.load
      i32.load offset=4
      local.get 1
      i32.load
      i32.const 4
      i32.sub
      i32.load
      i32.load offset=4
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.load offset=4
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=12
      local.tee 3
      local.get 1
      i32.load8_u offset=12
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.get 1
        i32.load offset=16
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=20
      local.get 1
      i32.load offset=20
      i32.eq
      local.set 2
    end
    local.get 2)
  ;; Function 8567
  ;; Initial table slot: 4281
  (func $fn_8567 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    local.get 0
    i32.load offset=12
    i32.const 1
    local.get 1
    i32.load
    i32.load offset=68
    call_indirect (type 5)
    i32.store offset=8)
  ;; Function 8568
  ;; Public source: icu::StringTrieBuilder::FinalValueNode::operator==(icu::StringTrieBuilder::Node const&) const | third_party/externals/icu/source/common/stringtriebuilder.cpp | match: exact
  ;; Initial table slot: 4279
  (func $fn_8568 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    local.get 1
    i32.eq
    if  ;; label = @1
      i32.const 1
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load
      i32.const 4
      i32.sub
      i32.load
      i32.load offset=4
      local.get 1
      i32.load
      i32.const 4
      i32.sub
      i32.load
      i32.load offset=4
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.load offset=4
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.get 1
      i32.load offset=12
      i32.eq
      local.set 2
    end
    local.get 2)
  ;; Function 8569
  ;; Initial table slot: 4280
  (func $fn_8569 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=8
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=8
    end
    local.get 1)
  ;; Function 8570
  ;; Initial table slot: 4274
  (func $fn_8570 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load
    local.tee 0
    local.get 1
    i32.load
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 3))
  ;; Function 8571
  ;; Initial table slot: 4273
  (func $fn_8571 (type 1) (param i32) (result i32)
    local.get 0
    i32.load
    i32.load offset=4)
  ;; Function 8572
  ;; Public source: icu::ICUResourceBundleFactory::getDynamicClassID() const | third_party/externals/icu/source/common/servrbf.cpp | match: exact
  ;; Initial table slot: 4270
  (func $fn_8572 (type 1) (param i32) (result i32)
    i32.const 1858344)
  ;; Function 8573
  ;; Public source: icu::ICUResourceBundleFactory::handleCreate(icu::Locale const&, int, icu::ICUService const*, UErrorCode&) const | third_party/externals/icu/source/common/servrbf.cpp | match: likely
  ;; Initial table slot: 4271
  (func $fn_8573 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    i32.const 0
    local.set 3
    block  ;; label = @1
      local.get 4
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 72
      i32.add
      i32.const 2147483647
      local.get 2
      i32.const 20
      call $fn_3261
      i32.const 19
      i32.gt_s
      br_if 0 (;@1;)
      i32.const 12
      call $fn_228
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      local.get 1
      local.get 4
      call $fn_4917
      local.set 3
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 3)
  ;; Function 8574
  ;; Initial table slot: 4272
  (func $fn_8574 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load
    i32.const 0
    i32.le_s
    if (result i32)  ;; label = @1
      local.get 0
      i32.const 72
      i32.add
      local.set 6
      global.get 0
      i32.const 144
      i32.sub
      local.tee 2
      global.set 0
      local.get 2
      i32.const 0
      i32.store offset=132
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              i32.const 1858300
              i32.atomic.load
              i32.const 2
              i32.eq
              br_if 0 (;@5;)
              i32.const 1858300
              call $fn_467
              i32.eqz
              br_if 0 (;@5;)
              i32.const 4
              i32.const 4224
              call $fn_490
              block  ;; label = @6
                i32.const 56
                call $fn_228
                local.tee 0
                if  ;; label = @7
                  local.get 0
                  i32.const 0
                  i32.store
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.load offset=132
                      i32.const 0
                      i32.le_s
                      if  ;; label = @10
                        local.get 0
                        i32.const 4
                        i32.add
                        local.tee 1
                        i32.const 4091
                        i32.const 3849
                        i32.const 0
                        local.get 2
                        i32.const 132
                        i32.add
                        call $fn_1483
                        local.get 2
                        i32.load offset=132
                        i32.const 0
                        i32.le_s
                        br_if 1 (;@9;)
                        local.get 0
                        i32.load
                        local.set 3
                      end
                      i32.const 1858296
                      local.get 0
                      i32.store
                      br 1 (;@8;)
                    end
                    local.get 0
                    local.get 1
                    i32.store
                    local.get 0
                    i32.load offset=20
                    drop
                    local.get 0
                    i32.const 3850
                    i32.store offset=20
                    i32.const 1858296
                    local.get 0
                    i32.store
                    local.get 0
                    i32.load
                    local.set 3
                    local.get 2
                    i32.load offset=132
                    i32.const 0
                    i32.le_s
                    br_if 2 (;@6;)
                  end
                  local.get 3
                  if  ;; label = @8
                    local.get 3
                    call $fn_367
                  end
                  local.get 0
                  call $fn_222
                  br 3 (;@4;)
                end
                i32.const 1858296
                i32.const 0
                i32.store
                local.get 2
                i32.load offset=132
                i32.const 0
                i32.gt_s
                br_if 2 (;@4;)
                local.get 2
                i32.const 7
                i32.store offset=132
                br 3 (;@3;)
              end
              local.get 3
              i32.load offset=20
              drop
              local.get 3
              i32.const 4225
              i32.store offset=20
              br 2 (;@3;)
            end
            i32.const 1858304
            i32.load
            local.tee 0
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            local.get 2
            local.get 0
            i32.store offset=132
            br 2 (;@2;)
          end
          i32.const 1858296
          i32.const 0
          i32.store
        end
        i32.const 1858304
        local.get 2
        i32.load offset=132
        i32.store
        i32.const 1856424
        i32.load
        drop
        i32.const 1858300
        i32.const 2
        i32.atomic.store
        i32.const 1856432
        i32.load
        drop
      end
      block  ;; label = @2
        i32.const 1858296
        i32.load
        local.tee 7
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 0
          br 1 (;@2;)
        end
        i32.const 0
        call $fn_409
        local.get 7
        i32.load
        local.get 6
        call $fn_483
        local.set 0
        i32.const 1856536
        i32.atomic.load
        drop
        local.get 0
        br_if 0 (;@2;)
        i32.const 0
        local.set 0
        i32.const 56
        call $fn_228
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 0
        i32.store
        local.get 2
        i32.load offset=132
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 1
          local.set 0
          br 1 (;@2;)
        end
        local.get 1
        i32.const 4
        i32.add
        local.tee 0
        i32.const 4091
        i32.const 3849
        i32.const 0
        local.get 2
        i32.const 132
        i32.add
        call $fn_1483
        local.get 2
        i32.load offset=132
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 1
          local.set 0
          br 1 (;@2;)
        end
        local.get 1
        local.get 0
        i32.store
        local.get 1
        i32.load offset=20
        drop
        local.get 1
        i32.const 3850
        i32.store offset=20
        local.get 2
        i32.load offset=132
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 1
          local.set 0
          br 1 (;@2;)
        end
        local.get 2
        i32.const 0
        i32.store offset=128
        local.get 2
        i32.const 40
        i32.store offset=80
        local.get 2
        i32.const 0
        i32.store16 offset=84
        local.get 2
        local.get 2
        i32.const 85
        i32.add
        i32.store offset=76
        local.get 2
        i32.const 76
        i32.add
        local.get 6
        local.get 2
        i32.const 132
        i32.add
        local.tee 0
        call $fn_1337
        drop
        block (result i32)  ;; label = @3
          local.get 2
          i32.load offset=76
          i32.const 0
          local.get 2
          i32.load offset=128
          select
          local.set 5
          local.get 0
          i32.load
          i32.const 0
          i32.le_s
          if  ;; label = @4
            i32.const 224
            call $fn_228
            local.tee 3
            i32.const 0
            i32.const 28
            call $fn_228
            local.tee 4
            select
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 7
              i32.store
              local.get 4
              call $fn_214
              local.get 3
              call $fn_214
              i32.const 0
              br 2 (;@3;)
            end
            local.get 4
            i32.const 1809536
            v128.load align=4
            v128.store align=4
            local.get 4
            i32.const 1809560
            i32.load
            i32.store offset=24
            local.get 4
            i32.const 1809552
            i64.load align=4
            i64.store offset=16 align=4
            local.get 3
            i32.const 0
            i32.const 224
            memory.fill
            local.get 5
            i32.const 25995
            i32.const 2
            local.get 0
            call $fn_779
            local.tee 5
            i32.const 36355
            local.get 3
            local.get 0
            call $fn_641
            drop
            block  ;; label = @5
              local.get 0
              i32.load
              i32.const 0
              i32.le_s
              if  ;; label = @6
                local.get 4
                local.get 3
                i32.store offset=4
                br 1 (;@5;)
              end
              local.get 3
              call $fn_305
              local.get 3
              call $fn_214
              local.get 4
              call $fn_214
              i32.const 0
              local.set 4
            end
            local.get 5
            call $fn_305
          end
          local.get 4
        end
        local.tee 5
        local.get 0
        call $fn_5046
        local.tee 4
        if  ;; label = @3
          loop  ;; label = @4
            local.get 2
            i32.const 2
            i32.store16 offset=16
            local.get 2
            i32.const 943520
            i32.store offset=12
            i32.const 0
            local.set 3
            local.get 4
            local.tee 0
            i32.load16_u
            if  ;; label = @5
              loop  ;; label = @6
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                local.get 0
                i32.load16_u offset=2
                local.get 0
                i32.const 2
                i32.add
                local.set 0
                br_if 0 (;@6;)
              end
            end
            local.get 2
            local.get 3
            i32.store offset=140
            local.get 2
            local.get 4
            i32.store offset=136
            local.get 2
            local.get 2
            i64.load offset=136 align=4
            i64.store
            local.get 2
            i32.const 12
            i32.add
            local.tee 4
            local.get 2
            call $fn_685
            local.get 1
            i32.load
            i32.const 64
            call $fn_228
            local.tee 0
            if  ;; label = @5
              local.get 0
              local.get 4
              call $fn_622
              drop
            end
            local.get 0
            local.get 1
            local.get 2
            i32.const 132
            i32.add
            local.tee 0
            call $fn_621
            local.get 2
            i32.const 12
            i32.add
            call $fn_268
            drop
            local.get 5
            local.get 0
            call $fn_5046
            local.tee 4
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          local.get 2
          i32.load offset=132
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 1
            i32.load
            local.tee 0
            if  ;; label = @5
              local.get 0
              call $fn_367
            end
            local.get 1
            call $fn_222
            i32.const 0
            local.set 0
            br 1 (;@3;)
          end
          i32.const 0
          call $fn_409
          local.get 7
          i32.load
          local.get 6
          call $fn_483
          local.tee 0
          if  ;; label = @4
            i32.const 1856536
            i32.atomic.load
            drop
            local.get 1
            i32.load
            local.tee 4
            if  ;; label = @5
              local.get 4
              call $fn_367
            end
            local.get 1
            call $fn_222
            br 1 (;@3;)
          end
          local.get 7
          local.get 6
          local.get 1
          local.get 2
          i32.const 132
          i32.add
          call $fn_4904
          i32.const 1856536
          i32.atomic.load
          drop
          local.get 1
          local.set 0
        end
        local.get 5
        if  ;; label = @3
          local.get 5
          call $fn_1716
        end
        local.get 2
        i32.load8_u offset=84
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=76
        call $fn_214
      end
      local.get 2
      i32.const 144
      i32.add
      global.set 0
      local.get 0
    else
      i32.const 0
    end)
  ;; Function 8575
  ;; Public source: icu::ICUResourceBundleFactory::~ICUResourceBundleFactory() | match: exact
  ;; Initial table slot: 4269
  (func $fn_8575 (type 0) (param i32)
    local.get 0
    i32.const 1823204
    i32.store
    local.get 0
    i32.const 72
    i32.add
    call $fn_268
    drop
    local.get 0
    call $fn_1975
    call $fn_222)
  ;; Function 8576
  ;; Public source: SkArenaAlloc::NextBlock(char*) | src/core/SkArenaAlloc.cpp | match: exact
  ;; Initial table slot: 180
  (func $fn_8576 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 9
    i32.sub
    local.tee 1
    i32.load align=1
    local.tee 0
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.const 1
        i32.sub
        i32.load8_u
        local.set 2
        local.get 0
        local.get 0
        i32.const 5
        i32.sub
        i32.load align=1
        call_indirect (type 1)
        local.tee 3
        local.get 2
        i32.sub
        local.set 0
        local.get 3
        br_if 0 (;@2;)
      end
    end
    local.get 1
    call $free_if_nonzero_208
    i32.const 0)
  ;; Function 8577
  ;; Initial table slot: 4398
  (func $fn_8577 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 31
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 2
      i32.shl
      i32.const 1822528
      i32.add
      i32.load
      return
    end
    local.get 0
    i32.const 128
    i32.add
    local.tee 1
    i32.const 8
    i32.le_u
    if  ;; label = @1
      local.get 1
      i32.const 2
      i32.shl
      i32.const 1822656
      i32.add
      i32.load
      return
    end
    local.get 0
    i32.const 65536
    i32.sub
    local.tee 1
    i32.const 34
    i32.le_u
    if  ;; label = @1
      local.get 1
      i32.const 2
      i32.shl
      i32.const 1822704
      i32.add
      i32.load
      return
    end
    local.get 0
    i32.const 65792
    i32.sub
    local.tee 1
    i32.const 32
    i32.le_u
    if  ;; label = @1
      local.get 1
      i32.const 2
      i32.shl
      i32.const 1822848
      i32.add
      i32.load
      return
    end
    local.get 0
    i32.const 66048
    i32.sub
    local.tee 1
    i32.const 13
    i32.le_u
    if  ;; label = @1
      local.get 1
      i32.const 2
      i32.shl
      i32.const 1822992
      i32.add
      i32.load
      return
    end
    local.get 0
    i32.const 66304
    i32.sub
    local.tee 1
    i32.const 21
    i32.le_u
    if  ;; label = @1
      local.get 1
      i32.const 2
      i32.shl
      i32.const 1823056
      i32.add
      i32.load
      return
    end
    local.get 0
    i32.const 66560
    i32.sub
    local.tee 1
    i32.const 8
    i32.le_u
    if  ;; label = @1
      local.get 1
      i32.const 2
      i32.shl
      i32.const 1823152
      i32.add
      i32.load
      return
    end
    local.get 0
    i32.const -2
    i32.and
    i32.const 66816
    i32.ne
    if  ;; label = @1
      i32.const 70231
      return
    end
    local.get 0
    i32.const 2
    i32.shl
    i32.const 1555924
    i32.add
    i32.load)
  ;; Function 8578
  ;; Public source: icu::ServiceEnumeration::reset(UErrorCode&) | third_party/externals/icu/source/common/servls.cpp | match: likely
  ;; Initial table slot: 4267
  (func $fn_8578 (type 2) (param i32 i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load
        local.tee 2
        i32.const 25
        i32.eq
        if  ;; label = @3
          local.get 1
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=108
      i32.load offset=72
      local.set 2
      local.get 0
      i32.const 0
      i32.store offset=140
      local.get 0
      local.get 2
      i32.store offset=112
      local.get 0
      i32.load offset=108
      local.get 0
      i32.const 116
      i32.add
      local.get 1
      call $fn_4902
    end)
  ;; Function 8579
  ;; Public source: icu::ServiceEnumeration::snext(UErrorCode&) | third_party/externals/icu/source/common/servls.cpp | match: exact
  ;; Initial table slot: 4266
  (func $fn_8579 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=108
      i32.load offset=72
      local.get 0
      i32.load offset=112
      i32.ne
      if  ;; label = @2
        local.get 1
        i32.const 25
        i32.store
        i32.const 0
        return
      end
      local.get 0
      i32.load offset=140
      local.tee 1
      local.get 0
      i32.load offset=120
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 1
      i32.add
      i32.store offset=140
      block  ;; label = @2
        local.get 1
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        i32.load offset=120
        i32.ge_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=128
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.set 2
      end
    end
    local.get 2)
  ;; Function 8580
  ;; Public source: icu::ServiceEnumeration::count(UErrorCode&) const | third_party/externals/icu/source/common/servls.cpp | match: exact
  ;; Initial table slot: 4265
  (func $fn_8580 (type 3) (param i32 i32) (result i32)
    local.get 1
    i32.load
    i32.const 0
    i32.le_s
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=108
      i32.load offset=72
      local.get 0
      i32.load offset=112
      i32.ne
      if  ;; label = @2
        local.get 1
        i32.const 25
        i32.store
        i32.const 0
        return
      end
      local.get 0
      i32.load offset=120
    else
      i32.const 0
    end)
  ;; Function 8581
  ;; Initial table slot: 4264
  (func $fn_8581 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 0
    i32.store offset=12
    block  ;; label = @1
      i32.const 144
      call $fn_228
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 32
      i32.store offset=104
      local.get 1
      i32.const 2
      i32.store16 offset=8
      local.get 1
      local.get 1
      i32.const 68
      i32.add
      i32.store offset=100
      local.get 1
      i32.const 943520
      i32.store offset=4
      local.get 1
      i32.const 1809672
      i32.store
      local.get 1
      local.tee 5
      i32.const 1822460
      i32.store
      local.get 1
      local.get 0
      i32.load offset=108
      i32.store offset=108
      local.get 1
      local.get 0
      i32.load offset=112
      i32.store offset=112
      local.get 1
      i32.const 116
      i32.add
      i32.const 3850
      i32.const 0
      local.get 4
      i32.const 12
      i32.add
      local.tee 2
      call $fn_1481
      local.set 7
      local.get 1
      i32.const 0
      i32.store offset=140
      block  ;; label = @2
        local.get 2
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=120
        local.tee 8
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 0
          i32.const 116
          i32.add
          local.set 1
          loop  ;; label = @4
            i32.const 0
            local.set 3
            block  ;; label = @5
              local.get 6
              i32.const 0
              i32.lt_s
              br_if 0 (;@5;)
              local.get 6
              local.get 1
              i32.load offset=4
              i32.ge_s
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=12
              local.get 6
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.set 3
            end
            block  ;; label = @5
              local.get 3
              local.get 3
              i32.load
              i32.load offset=28
              call_indirect (type 1)
              local.tee 3
              br_if 0 (;@5;)
              local.get 2
              i32.load
              i32.const 0
              i32.gt_s
              br_if 0 (;@5;)
              local.get 2
              i32.const 7
              i32.store
            end
            local.get 7
            local.get 3
            local.get 2
            call $fn_902
            local.get 6
            i32.const 1
            i32.add
            local.tee 6
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 2
          i32.load
          i32.const 0
          i32.gt_s
          br_if 1 (;@2;)
        end
        local.get 5
        local.get 0
        i32.load offset=140
        i32.store offset=140
      end
      local.get 4
      i32.load offset=12
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 5
        local.set 9
        br 1 (;@1;)
      end
      local.get 5
      local.get 5
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 9)
  ;; Function 8582
  ;; Initial table slot: 4260
  (func $fn_8582 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    call $fn_3219
    local.set 4
    i32.const 1858312
    call $fn_409
    local.get 4
    local.get 0
    i32.const 92
    i32.add
    local.tee 5
    call $fn_3217
    i32.eqz
    if  ;; label = @1
      local.get 5
      local.get 4
      call $fn_1328
      local.get 4
      local.get 0
      i32.const 128
      i32.add
      call $fn_3184
      local.get 0
      call $fn_4900
    end
    i32.const 1858336
    i32.atomic.load
    drop
    local.get 0
    i32.const 128
    i32.add
    local.set 5
    i32.const 0
    local.set 4
    global.get 0
    i32.const -64
    i32.add
    local.tee 0
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 2
      i32.store16 offset=4
      local.get 0
      i32.const 943520
      i32.store
      local.get 1
      local.get 0
      call $fn_4898
      i32.const 264
      call $fn_228
      local.tee 4
      if  ;; label = @2
        local.get 4
        local.get 1
        local.get 0
        local.get 5
        local.get 2
        call $fn_4895
      end
      local.get 0
      call $fn_268
      drop
    end
    local.get 0
    i32.const -64
    i32.sub
    global.set 0
    local.get 4)
  ;; Function 8583
  ;; Initial table slot: 4255
  (func $fn_8583 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    call $fn_3219
    local.set 3
    i32.const 1858312
    call $fn_409
    local.get 3
    local.get 0
    i32.const 92
    i32.add
    local.tee 4
    call $fn_3217
    i32.eqz
    if  ;; label = @1
      local.get 4
      local.get 3
      call $fn_1328
      local.get 3
      local.get 0
      i32.const 128
      i32.add
      call $fn_3184
      local.get 0
      call $fn_4900
    end
    i32.const 1858336
    i32.atomic.load
    drop
    local.get 0
    i32.const 128
    i32.add
    local.set 4
    i32.const 0
    local.set 3
    global.get 0
    i32.const -64
    i32.add
    local.tee 0
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 2
      i32.store16 offset=4
      local.get 0
      i32.const 943520
      i32.store
      local.get 1
      local.get 0
      call $fn_4898
      i32.const 264
      call $fn_228
      local.tee 3
      if  ;; label = @2
        local.get 3
        local.get 1
        local.get 0
        local.get 4
        i32.const -1
        call $fn_4895
      end
      local.get 0
      call $fn_268
      drop
    end
    local.get 0
    i32.const -64
    i32.sub
    global.set 0
    local.get 3)
  ;; Function 8584
  ;; Public source: icu::ICULocaleService::getAvailableLocales() const | third_party/externals/icu/source/common/servls.cpp | match: close
  ;; Initial table slot: 4259
  (func $fn_8584 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store offset=12
    block  ;; label = @1
      i32.const 144
      call $fn_228
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 32
      i32.store offset=104
      local.get 1
      i32.const 2
      i32.store16 offset=8
      local.get 1
      local.get 1
      i32.const 68
      i32.add
      i32.store offset=100
      local.get 1
      i32.const 943520
      i32.store offset=4
      local.get 1
      i32.const 1809672
      i32.store
      local.get 1
      local.get 0
      i32.store offset=108
      local.get 1
      i32.const 1822460
      i32.store
      local.get 1
      local.get 0
      i32.load offset=72
      i32.store offset=112
      local.get 1
      i32.const 116
      i32.add
      i32.const 3850
      i32.const 0
      local.get 2
      i32.const 12
      i32.add
      local.tee 3
      call $fn_1481
      local.set 0
      local.get 1
      i32.const 0
      i32.store offset=140
      local.get 1
      i32.load offset=108
      local.get 0
      local.get 3
      call $fn_4902
      local.get 2
      i32.load offset=12
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 1
        local.set 4
        br 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 8585
  ;; Public source: icu::ServiceEnumeration::getDynamicClassID() const | third_party/externals/icu/source/common/servls.cpp | match: exact
  ;; Initial table slot: 4263
  (func $fn_8585 (type 1) (param i32) (result i32)
    i32.const 1858311)
  ;; Function 8586
  ;; Public source: icu::ServiceEnumeration::~ServiceEnumeration() | match: exact
  ;; Initial table slot: 4262
  (func $fn_8586 (type 0) (param i32)
    local.get 0
    i32.const 1822460
    i32.store
    local.get 0
    i32.const 116
    i32.add
    call $fn_819
    drop
    local.get 0
    call $fn_1996
    call $fn_222)
  ;; Function 8587
  ;; Initial table slot: 181
  (func $fn_8587 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 9
    i32.sub
    local.tee 0
    local.get 0
    i32.load align=1
    i32.sub)
  ;; Function 8588
  ;; Public source: icu::ServiceEnumeration::~ServiceEnumeration() | third_party/externals/icu/source/common/servls.cpp | match: exact
  ;; Initial table slot: 4261
  (func $fn_8588 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1822460
    i32.store
    local.get 0
    i32.const 116
    i32.add
    call $fn_819
    drop
    local.get 0
    call $fn_1996)
  ;; Function 8589
  ;; Public source: icu::ICULocaleService::registerInstance(icu::UObject*, icu::Locale const&, int, int, UErrorCode&) | third_party/externals/icu/source/common/servls.cpp | match: likely
  ;; Initial table slot: 4258
  (func $fn_8589 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    i32.const 144
    call $fn_228
    local.tee 6
    if  ;; label = @1
      local.get 6
      local.get 4
      i32.store offset=68
      local.get 6
      i32.const 2
      i32.store16 offset=8
      local.get 6
      i32.const 943520
      i32.store offset=4
      local.get 6
      i32.const 1822172
      i32.store
      local.get 6
      local.get 3
      i32.store offset=140
      local.get 6
      i32.const 2
      i32.store16 offset=80
      local.get 6
      i32.const 943520
      i32.store offset=76
      local.get 6
      local.get 1
      i32.store offset=72
      local.get 6
      i32.const 1822228
      i32.store
      local.get 2
      local.get 6
      i32.const 76
      i32.add
      call $fn_3184
      local.get 0
      local.get 6
      local.get 5
      local.get 0
      i32.load
      i32.load offset=36
      call_indirect (type 5)
      return
    end
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    i32.const 0)
  ;; Function 8590
  ;; Public source: icu::ICULocaleService::registerInstance(icu::UObject*, icu::Locale const&, int, UErrorCode&) | third_party/externals/icu/source/common/servls.cpp | match: exact
  ;; Initial table slot: 4257
  (func $fn_8590 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    i32.const 0
    local.get 4
    local.get 0
    i32.load
    i32.load offset=84
    call_indirect (type 12))
  ;; Function 8591
  ;; Public source: icu::ICULocaleService::registerInstance(icu::UObject*, icu::Locale const&, UErrorCode&) | third_party/externals/icu/source/common/servls.cpp | match: exact
  ;; Initial table slot: 4256
  (func $fn_8591 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    i32.const -1
    i32.const 0
    local.get 3
    local.get 0
    i32.load
    i32.load offset=84
    call_indirect (type 12))
  ;; Function 8592
  ;; Public source: icu::ICULocaleService::registerInstance(icu::UObject*, icu::UnicodeString const&, signed char, UErrorCode&) | third_party/externals/icu/source/common/servls.cpp | match: exact
  ;; Initial table slot: 4254
  (func $fn_8592 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    local.get 2
    local.get 5
    i32.const 12
    i32.add
    call $fn_1194
    local.tee 2
    call $fn_1976
    drop
    local.get 0
    local.get 1
    local.get 2
    i32.const -1
    local.get 3
    i32.eqz
    local.get 4
    local.get 0
    i32.load
    i32.load offset=84
    call_indirect (type 12)
    local.get 2
    call $fn_539
    drop
    local.get 5
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 8593
  ;; Public source: icu::LocaleKey::getDynamicClassID() const | third_party/externals/icu/source/common/servlk.cpp | match: exact
  ;; Initial table slot: 4242
  (func $fn_8593 (type 1) (param i32) (result i32)
    i32.const 1858310)
  ;; Function 8594
  ;; Public source: icu::LocaleKey::isFallbackOf(icu::UnicodeString const&) const | third_party/externals/icu/source/common/servlk.cpp | match: close
  ;; Initial table slot: 4247
  (func $fn_8594 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    local.get 5
    local.get 1
    call $fn_622
    local.tee 1
    call $fn_4905
    block  ;; label = @1
      local.get 0
      i32.load16_u offset=76
      local.tee 2
      i32.const 1
      i32.and
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=80
      local.get 2
      i32.extend16_s
      local.tee 4
      i32.const 5
      i32.shr_s
      local.get 4
      i32.const 0
      i32.lt_s
      select
      local.tee 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      local.get 2
      i32.const 31
      i32.shr_s
      local.get 2
      i32.and
      local.tee 6
      i32.sub
      local.tee 7
      local.get 2
      local.get 7
      i32.lt_u
      select
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.const 78
      i32.add
      local.get 0
      i32.load offset=88
      local.get 4
      i32.const 2
      i32.and
      select
      local.get 6
      local.get 2
      i32.const 0
      local.get 1
      i32.load offset=8
      local.get 1
      i32.load16_s offset=4
      local.tee 2
      i32.const 5
      i32.shr_s
      local.get 2
      i32.const 0
      i32.lt_s
      select
      call $fn_5062
      br_if 0 (;@1;)
      i32.const 1
      local.set 3
      local.get 1
      i32.load offset=8
      local.get 1
      i32.load16_s offset=4
      local.tee 2
      i32.const 5
      i32.shr_s
      local.get 2
      i32.const 0
      i32.lt_s
      select
      local.tee 4
      local.get 0
      i32.load offset=80
      local.get 0
      i32.load16_s offset=76
      local.tee 0
      i32.const 5
      i32.shr_s
      local.get 0
      i32.const 0
      i32.lt_s
      select
      local.tee 0
      i32.eq
      br_if 0 (;@1;)
      i32.const 0
      local.set 3
      local.get 0
      local.get 4
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.shl
      local.get 1
      i32.const 6
      i32.add
      local.get 1
      i32.load offset=16
      local.get 2
      i32.const 2
      i32.and
      select
      i32.add
      i32.load16_u
      i32.const 95
      i32.eq
      local.set 3
    end
    local.get 1
    call $fn_268
    drop
    local.get 5
    i32.const -64
    i32.sub
    global.set 0
    local.get 3)
  ;; Function 8595
  ;; Public source: icu::LocaleKey::fallback() | third_party/externals/icu/source/common/servlk.cpp | match: likely
  ;; Initial table slot: 4246
  (func $fn_8595 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load16_u offset=204
    local.tee 1
    i32.const 1
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=208
      local.get 1
      i32.extend16_s
      local.tee 1
      i32.const 5
      i32.shr_s
      local.get 1
      i32.const 0
      i32.lt_s
      select
      local.set 1
      local.get 0
      i32.const 200
      i32.add
      local.tee 3
      i32.load16_u offset=4
      local.tee 2
      i32.const 1
      i32.and
      if (result i32)  ;; label = @2
        i32.const -1
      else
        local.get 3
        i32.const 6
        i32.add
        local.get 3
        i32.load offset=16
        local.get 2
        i32.extend16_s
        local.tee 2
        i32.const 2
        i32.and
        select
        local.tee 4
        local.get 3
        i32.load offset=8
        local.get 2
        i32.const 5
        i32.shr_s
        local.get 2
        i32.const 0
        i32.lt_s
        select
        local.tee 2
        i32.const 0
        local.get 2
        i32.const 0
        i32.le_s
        select
        local.tee 5
        i32.const 1
        i32.shl
        i32.add
        i32.const 95
        local.get 1
        local.get 2
        local.get 5
        i32.sub
        local.tee 2
        local.get 1
        local.get 2
        i32.lt_s
        select
        i32.const 0
        local.get 1
        i32.const 0
        i32.ge_s
        select
        call $fn_5066
        local.tee 1
        local.get 4
        i32.sub
        i32.const 1
        i32.shr_s
        i32.const -1
        local.get 1
        select
      end
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.le_s
        if  ;; label = @3
          local.get 0
          i32.const 2
          local.get 0
          i32.load16_u offset=204
          local.tee 0
          i32.const 30
          i32.and
          local.get 0
          i32.const 1
          i32.and
          select
          i32.store16 offset=204
          i32.const 1
          return
        end
        local.get 3
        local.get 1
        i32.const 2147483647
        i32.const 0
        i32.const 0
        i32.const 0
        call $fn_854
        drop
        i32.const 1
        return
      end
      local.get 0
      i32.load8_u offset=140
      i32.const 1
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.get 0
        i32.const 136
        i32.add
        local.tee 0
        call $fn_904
        local.get 0
        call $fn_856
        i32.const 1
        return
      end
      local.get 0
      i32.load offset=208
      local.get 0
      i32.load16_s offset=204
      local.tee 1
      i32.const 5
      i32.shr_s
      local.get 1
      i32.const 0
      i32.lt_s
      select
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 0
        i32.const 2
        local.get 1
        i32.const 30
        i32.and
        local.get 1
        i32.const 1
        i32.and
        select
        i32.store16 offset=204
        i32.const 1
        return
      end
      local.get 3
      call $fn_856
    end
    i32.const 0)
  ;; Function 8596
  ;; Public source: icu::LocaleKey::currentLocale(icu::Locale&) const | third_party/externals/icu/source/common/servlk.cpp | match: exact
  ;; Initial table slot: 4251
  (func $fn_8596 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.const 200
    i32.add
    local.get 1
    call $fn_1976)
  ;; Function 8597
  ;; Public source: icu::LocaleKey::canonicalLocale(icu::Locale&) const | third_party/externals/icu/source/common/servlk.cpp | match: exact
  ;; Initial table slot: 4250
  (func $fn_8597 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.const 72
    i32.add
    local.get 1
    call $fn_1976)
  ;; Function 8598
  ;; Public source: icu::LocaleKey::currentDescriptor(icu::UnicodeString&) const | third_party/externals/icu/source/common/servlk.cpp | match: exact
  ;; Initial table slot: 4245
  (func $fn_8598 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=204
      i32.const 1
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 0
        i32.load
        i32.load offset=36
        call_indirect (type 3)
        local.get 2
        i32.const 701674
        i32.load16_u
        i32.store16 offset=14
        local.get 2
        i32.const 14
        i32.add
        i32.const 0
        i32.const 1
        call $fn_372
        local.get 0
        i32.const 200
        i32.add
        i32.const 0
        local.get 0
        i32.load offset=208
        local.get 0
        i32.load16_s offset=204
        local.tee 0
        i32.const 5
        i32.shr_s
        local.get 0
        i32.const 0
        i32.lt_s
        select
        call $fn_957
        drop
        br 1 (;@1;)
      end
      local.get 1
      call $fn_856
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 8599
  ;; Public source: icu::LocaleKey::currentID(icu::UnicodeString&) const | third_party/externals/icu/source/common/servlk.cpp | match: exact
  ;; Initial table slot: 4244
  (func $fn_8599 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load16_u offset=204
    local.tee 2
    i32.const 1
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.const 200
      i32.add
      i32.const 0
      local.get 0
      i32.load offset=208
      local.get 2
      i32.extend16_s
      local.tee 0
      i32.const 5
      i32.shr_s
      local.get 0
      i32.const 0
      i32.lt_s
      select
      call $fn_957
      drop
    end
    local.get 1)
